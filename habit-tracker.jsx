import React, { useState, useEffect } from 'react';
import { Check, Target, Flame, Zap, Menu, X, Home, TrendingUp, Award, Settings, User, Heart, Droplet, BookOpen, SmartphoneOff, Plus, Edit2, Trash2, Calendar } from 'lucide-react';

export default function HabitTracker() {
  const [habits, setHabits] = useState([
    { id: 1, name: 'Morning Meditation', icon: 'heart', streak: 7, completed: false, history: {} },
    { id: 2, name: 'Drink 8 Glasses of Water', icon: 'droplet', streak: 12, completed: true, history: {} },
    { id: 3, name: 'Exercise 30 Minutes', icon: 'flame', streak: 5, completed: false, history: {} },
    { id: 4, name: 'Read for 20 Minutes', icon: 'book', streak: 3, completed: true, history: {} },
    { id: 5, name: 'Practice Gratitude', icon: 'handheart', streak: 15, completed: false, history: {} },
    { id: 6, name: 'No Social Media', icon: 'phoneoff', streak: 2, completed: false, history: {} },
  ]);
  
  const [isSidebarOpen, setIsSidebarOpen] = useState(false);
  const [showAddModal, setShowAddModal] = useState(false);
  const [showEditModal, setShowEditModal] = useState(false);
  const [editingHabit, setEditingHabit] = useState(null);
  const [showCalendar, setShowCalendar] = useState(false);
  const [toast, setToast] = useState(null);
  const [isFirstVisit, setIsFirstVisit] = useState(true);
  const [onboardingStep, setOnboardingStep] = useState(0);
  
  const [newHabit, setNewHabit] = useState({
    name: '',
    icon: 'heart'
  });

  // Toast notification system
  const showToast = (message, type = 'success') => {
    setToast({ message, type });
    setTimeout(() => setToast(null), 3000);
  };

  // Onboarding flow
  const completeOnboarding = () => {
    setIsFirstVisit(false);
    setOnboardingStep(0);
    showToast('Welcome to your habit tracker! 🎉');
  };

  const toggleHabit = (id) => {
    setHabits(habits.map(habit => {
      if (habit.id === id) {
        const newCompleted = !habit.completed;
        if (newCompleted) {
          showToast('Great job! Habit completed! 🎉', 'success');
        }
        return { ...habit, completed: newCompleted };
      }
      return habit;
    }));
  };

  const addHabit = () => {
    if (!newHabit.name.trim()) {
      showToast('Please enter a habit name', 'error');
      return;
    }
    
    const habit = {
      id: Date.now(),
      name: newHabit.name,
      icon: newHabit.icon,
      streak: 0,
      completed: false,
      history: {}
    };
    
    setHabits([...habits, habit]);
    setNewHabit({ name: '', icon: 'heart' });
    setShowAddModal(false);
    showToast('New habit added successfully! 🌟', 'success');
  };

  const deleteHabit = (id) => {
    setHabits(habits.filter(h => h.id !== id));
    setShowEditModal(false);
    setEditingHabit(null);
    showToast('Habit deleted', 'info');
  };

  const updateHabit = () => {
    if (!editingHabit.name.trim()) {
      showToast('Please enter a habit name', 'error');
      return;
    }
    
    setHabits(habits.map(h => 
      h.id === editingHabit.id ? editingHabit : h
    ));
    setShowEditModal(false);
    setEditingHabit(null);
    showToast('Habit updated successfully! ✨', 'success');
  };

  const getIcon = (iconName) => {
    const iconProps = { size: 24, strokeWidth: 2 };
    switch(iconName) {
      case 'heart': return <Heart {...iconProps} />;
      case 'droplet': return <Droplet {...iconProps} />;
      case 'flame': return <Flame {...iconProps} />;
      case 'book': return <BookOpen {...iconProps} />;
      case 'handheart': return <Heart {...iconProps} className="text-pink-300" />;
      case 'phoneoff': return <SmartphoneOff {...iconProps} />;
      case 'target': return <Target {...iconProps} />;
      case 'zap': return <Zap {...iconProps} />;
      default: return <Check {...iconProps} />;
    }
  };

  const iconOptions = ['heart', 'droplet', 'flame', 'book', 'handheart', 'phoneoff', 'target', 'zap'];

  const menuItems = [
    { icon: <Home size={24} />, label: 'Dashboard', active: true },
    { icon: <TrendingUp size={24} />, label: 'Progress', active: false },
    { icon: <Award size={24} />, label: 'Achievements', active: false },
    { icon: <User size={24} />, label: 'Profile', active: false },
    { icon: <Settings size={24} />, label: 'Settings', active: false },
  ];

  // Generate calendar heat map data (last 12 weeks)
  const generateCalendarData = () => {
    const weeks = [];
    const today = new Date();
    
    for (let i = 11; i >= 0; i--) {
      const week = [];
      for (let j = 6; j >= 0; j--) {
        const date = new Date(today);
        date.setDate(date.getDate() - (i * 7 + j));
        const completionRate = Math.random(); // In real app, use actual data
        week.push({
          date: date.toISOString().split('T')[0],
          rate: completionRate
        });
      }
      weeks.push(week);
    }
    return weeks;
  };

  const calendarData = generateCalendarData();

  return (
    <div className="relative min-h-screen overflow-hidden" style={{ backgroundColor: '#0f172a' }}>
      {/* Onboarding Overlay */}
      {isFirstVisit && (
        <div className="fixed inset-0 z-50 bg-black bg-opacity-80 flex items-center justify-center p-8">
          <div 
            className="max-w-2xl w-full p-8 rounded-3xl text-center"
            style={{
              background: 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
              boxShadow: '0 20px 60px rgba(14, 165, 233, 0.5)'
            }}
          >
            {onboardingStep === 0 && (
              <>
                <div className="text-6xl mb-6">🎯</div>
                <h2 className="text-4xl font-bold text-white mb-4">Welcome to Habit Tracker!</h2>
                <p className="text-blue-100 text-lg mb-8">
                  Build better habits, track your progress, and achieve your goals with gamified tracking.
                </p>
                <button
                  onClick={() => setOnboardingStep(1)}
                  className="px-8 py-4 bg-white text-blue-600 rounded-xl font-semibold text-lg hover:scale-105 transition-all"
                >
                  Get Started →
                </button>
              </>
            )}
            
            {onboardingStep === 1 && (
              <>
                <div className="text-6xl mb-6">✅</div>
                <h2 className="text-3xl font-bold text-white mb-4">Track Your Habits</h2>
                <p className="text-blue-100 text-lg mb-8">
                  Click on any habit tile to mark it as complete. Build streaks and watch your progress grow!
                </p>
                <button
                  onClick={() => setOnboardingStep(2)}
                  className="px-8 py-4 bg-white text-blue-600 rounded-xl font-semibold text-lg hover:scale-105 transition-all"
                >
                  Next →
                </button>
              </>
            )}
            
            {onboardingStep === 2 && (
              <>
                <div className="text-6xl mb-6">🔥</div>
                <h2 className="text-3xl font-bold text-white mb-4">Build Streaks</h2>
                <p className="text-blue-100 text-lg mb-8">
                  Complete habits daily to build streaks. The longer your streak, the more motivated you'll be!
                </p>
                <button
                  onClick={() => setOnboardingStep(3)}
                  className="px-8 py-4 bg-white text-blue-600 rounded-xl font-semibold text-lg hover:scale-105 transition-all"
                >
                  Next →
                </button>
              </>
            )}
            
            {onboardingStep === 3 && (
              <>
                <div className="text-6xl mb-6">📊</div>
                <h2 className="text-3xl font-bold text-white mb-4">Visualize Progress</h2>
                <p className="text-blue-100 text-lg mb-8">
                  View your calendar heat map and track your consistency over time. Stay motivated with visual feedback!
                </p>
                <button
                  onClick={completeOnboarding}
                  className="px-8 py-4 bg-white text-blue-600 rounded-xl font-semibold text-lg hover:scale-105 transition-all"
                >
                  Start Tracking! 🚀
                </button>
              </>
            )}
          </div>
        </div>
      )}

      {/* Toast Notification */}
      {toast && (
        <div 
          className="fixed top-8 right-8 z-50 px-6 py-4 rounded-xl shadow-2xl animate-slide-in"
          style={{
            background: toast.type === 'success' 
              ? 'linear-gradient(135deg, #10b981 0%, #059669 100%)'
              : toast.type === 'error'
              ? 'linear-gradient(135deg, #ef4444 0%, #dc2626 100%)'
              : 'linear-gradient(135deg, #3b82f6 0%, #2563eb 100%)',
            animation: 'slideIn 0.3s ease-out'
          }}
        >
          <p className="text-white font-semibold">{toast.message}</p>
        </div>
      )}

      {/* Add Habit Modal */}
      {showAddModal && (
        <div className="fixed inset-0 z-40 bg-black bg-opacity-70 flex items-center justify-center p-8">
          <div 
            className="max-w-md w-full p-8 rounded-3xl"
            style={{
              background: 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
              boxShadow: '0 20px 60px rgba(14, 165, 233, 0.5)'
            }}
          >
            <h3 className="text-2xl font-bold text-white mb-6">Add New Habit</h3>
            
            <input
              type="text"
              placeholder="Habit name..."
              value={newHabit.name}
              onChange={(e) => setNewHabit({ ...newHabit, name: e.target.value })}
              className="w-full px-4 py-3 rounded-xl mb-4 bg-white bg-opacity-20 text-white placeholder-blue-200 border-2 border-white border-opacity-30 focus:outline-none focus:border-opacity-60"
            />
            
            <p className="text-blue-100 text-sm mb-3">Choose an icon:</p>
            <div className="grid grid-cols-4 gap-3 mb-6">
              {iconOptions.map(icon => (
                <button
                  key={icon}
                  onClick={() => setNewHabit({ ...newHabit, icon })}
                  className={`p-4 rounded-xl transition-all ${
                    newHabit.icon === icon 
                      ? 'bg-white text-blue-600' 
                      : 'bg-white bg-opacity-20 text-white hover:bg-opacity-30'
                  }`}
                >
                  {getIcon(icon)}
                </button>
              ))}
            </div>
            
            <div className="flex gap-3">
              <button
                onClick={() => setShowAddModal(false)}
                className="flex-1 px-6 py-3 rounded-xl bg-white bg-opacity-20 text-white font-semibold hover:bg-opacity-30 transition-all"
              >
                Cancel
              </button>
              <button
                onClick={addHabit}
                className="flex-1 px-6 py-3 rounded-xl bg-white text-blue-600 font-semibold hover:scale-105 transition-all"
              >
                Add Habit
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Edit Habit Modal */}
      {showEditModal && editingHabit && (
        <div className="fixed inset-0 z-40 bg-black bg-opacity-70 flex items-center justify-center p-8">
          <div 
            className="max-w-md w-full p-8 rounded-3xl"
            style={{
              background: 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
              boxShadow: '0 20px 60px rgba(14, 165, 233, 0.5)'
            }}
          >
            <h3 className="text-2xl font-bold text-white mb-6">Edit Habit</h3>
            
            <input
              type="text"
              placeholder="Habit name..."
              value={editingHabit.name}
              onChange={(e) => setEditingHabit({ ...editingHabit, name: e.target.value })}
              className="w-full px-4 py-3 rounded-xl mb-4 bg-white bg-opacity-20 text-white placeholder-blue-200 border-2 border-white border-opacity-30 focus:outline-none focus:border-opacity-60"
            />
            
            <p className="text-blue-100 text-sm mb-3">Choose an icon:</p>
            <div className="grid grid-cols-4 gap-3 mb-6">
              {iconOptions.map(icon => (
                <button
                  key={icon}
                  onClick={() => setEditingHabit({ ...editingHabit, icon })}
                  className={`p-4 rounded-xl transition-all ${
                    editingHabit.icon === icon 
                      ? 'bg-white text-blue-600' 
                      : 'bg-white bg-opacity-20 text-white hover:bg-opacity-30'
                  }`}
                >
                  {getIcon(icon)}
                </button>
              ))}
            </div>
            
            <div className="flex gap-3 mb-4">
              <button
                onClick={() => {
                  setShowEditModal(false);
                  setEditingHabit(null);
                }}
                className="flex-1 px-6 py-3 rounded-xl bg-white bg-opacity-20 text-white font-semibold hover:bg-opacity-30 transition-all"
              >
                Cancel
              </button>
              <button
                onClick={updateHabit}
                className="flex-1 px-6 py-3 rounded-xl bg-white text-blue-600 font-semibold hover:scale-105 transition-all"
              >
                Save
              </button>
            </div>
            
            <button
              onClick={() => deleteHabit(editingHabit.id)}
              className="w-full px-6 py-3 rounded-xl bg-red-500 text-white font-semibold hover:bg-red-600 transition-all flex items-center justify-center gap-2"
            >
              <Trash2 size={20} />
              Delete Habit
            </button>
          </div>
        </div>
      )}

      {/* Calendar Heat Map Modal */}
      {showCalendar && (
        <div className="fixed inset-0 z-40 bg-black bg-opacity-70 flex items-center justify-center p-8">
          <div 
            className="max-w-4xl w-full p-8 rounded-3xl max-h-[90vh] overflow-y-auto"
            style={{
              background: 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
              boxShadow: '0 20px 60px rgba(14, 165, 233, 0.5)'
            }}
          >
            <div className="flex items-center justify-between mb-6">
              <h3 className="text-2xl font-bold text-white">Your Progress Calendar</h3>
              <button
                onClick={() => setShowCalendar(false)}
                className="p-2 rounded-lg bg-white bg-opacity-20 hover:bg-opacity-30 transition-all"
              >
                <X size={24} className="text-white" />
              </button>
            </div>
            
            <p className="text-blue-100 mb-6">Last 12 weeks of habit tracking</p>
            
            <div className="bg-white bg-opacity-10 rounded-2xl p-6 backdrop-blur-sm">
              <div className="flex gap-1">
                {calendarData.map((week, weekIndex) => (
                  <div key={weekIndex} className="flex flex-col gap-1">
                    {week.map((day, dayIndex) => {
                      const intensity = day.rate;
                      const color = intensity > 0.75 ? '#10b981' 
                                  : intensity > 0.5 ? '#3b82f6'
                                  : intensity > 0.25 ? '#60a5fa'
                                  : '#1e3a8a';
                      
                      return (
                        <div
                          key={dayIndex}
                          className="w-3 h-3 rounded-sm transition-all hover:scale-150"
                          style={{ backgroundColor: color }}
                          title={day.date}
                        />
                      );
                    })}
                  </div>
                ))}
              </div>
              
              <div className="flex items-center gap-4 mt-6 text-blue-100 text-sm">
                <span>Less</span>
                <div className="flex gap-1">
                  <div className="w-4 h-4 rounded-sm" style={{ backgroundColor: '#1e3a8a' }} />
                  <div className="w-4 h-4 rounded-sm" style={{ backgroundColor: '#60a5fa' }} />
                  <div className="w-4 h-4 rounded-sm" style={{ backgroundColor: '#3b82f6' }} />
                  <div className="w-4 h-4 rounded-sm" style={{ backgroundColor: '#10b981' }} />
                </div>
                <span>More</span>
              </div>
            </div>
          </div>
        </div>
      )}

      {/* Sidebar Navigation */}
      <div 
        className={`fixed top-0 left-0 h-full w-80 z-30 transition-transform duration-300 ease-in-out ${
          isSidebarOpen ? 'translate-x-0' : '-translate-x-full'
        }`}
        style={{
          background: 'linear-gradient(180deg, #0ea5e9 0%, #1e3a8a 100%)',
          boxShadow: '4px 0 24px rgba(14, 165, 233, 0.3)'
        }}
      >
        <div className="p-8">
          <div className="flex items-center justify-between mb-12">
            <h2 className="text-2xl font-bold text-white">Menu</h2>
            <button 
              onClick={() => setIsSidebarOpen(false)}
              className="p-2 rounded-lg bg-white bg-opacity-20 hover:bg-opacity-30 transition-all"
            >
              <X size={24} className="text-white" />
            </button>
          </div>

          <nav className="space-y-2">
            {menuItems.map((item, index) => (
              <button
                key={index}
                onClick={() => {
                  if (item.label === 'Progress') {
                    setShowCalendar(true);
                    setIsSidebarOpen(false);
                  }
                }}
                className={`w-full flex items-center gap-4 p-4 rounded-xl transition-all ${
                  item.active 
                    ? 'bg-white bg-opacity-20 text-white' 
                    : 'text-blue-100 hover:bg-white hover:bg-opacity-10'
                }`}
              >
                {item.icon}
                <span className="text-lg font-medium">{item.label}</span>
              </button>
            ))}
          </nav>

          <div className="absolute bottom-8 left-8 right-8">
            <div className="p-4 rounded-xl bg-white bg-opacity-10 backdrop-blur-sm">
              <div className="flex items-center gap-3">
                <div className="w-12 h-12 rounded-full bg-white bg-opacity-20 flex items-center justify-center text-2xl">
                  👤
                </div>
                <div>
                  <p className="text-white font-semibold">John Doe</p>
                  <p className="text-blue-200 text-sm">Level 5 · 127 XP</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Main Content Area */}
      <div 
        className={`min-h-screen transition-all duration-300 ease-in-out ${
          isSidebarOpen ? 'translate-x-80 scale-95 rounded-3xl overflow-hidden' : 'translate-x-0 scale-100'
        }`}
        style={{ 
          background: `
            radial-gradient(circle at 0% 0%, rgba(80, 80, 80, 0.4) 0%, transparent 40%),
            radial-gradient(circle at 100% 100%, rgba(80, 80, 80, 0.4) 0%, transparent 40%),
            #1a1a1a
          `,
          border: isSidebarOpen ? '3px solid rgba(14, 165, 233, 0.6)' : 'none',
          boxShadow: isSidebarOpen ? '0 0 40px rgba(14, 165, 233, 0.4), inset 0 0 20px rgba(14, 165, 233, 0.1)' : 'none'
        }}
      >
        {isSidebarOpen && (
          <div 
            className="absolute inset-0 bg-black bg-opacity-50 z-20"
            onClick={() => setIsSidebarOpen(false)}
          />
        )}

        <div className="p-8 relative z-10">
          <div className="max-w-4xl mx-auto">
            <div className="mb-12 flex items-start justify-between">
              <div className="flex items-center gap-4">
                <button
                  onClick={() => setIsSidebarOpen(true)}
                  className="p-3 rounded-xl transition-all hover:scale-105"
                  style={{
                    background: 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
                    boxShadow: '0 4px 16px rgba(14, 165, 233, 0.3)'
                  }}
                >
                  <Menu size={24} className="text-white" />
                </button>
                <div>
                  <h1 className="text-4xl font-bold text-white mb-2">Daily Habits</h1>
                  <p className="text-gray-400 text-lg">Track your progress and build consistency</p>
                </div>
              </div>
              
              <button
                onClick={() => setShowCalendar(true)}
                className="p-3 rounded-xl transition-all hover:scale-105"
                style={{
                  background: 'linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%)',
                  boxShadow: '0 4px 16px rgba(139, 92, 246, 0.3)'
                }}
              >
                <Calendar size={24} className="text-white" />
              </button>
            </div>

            <div className="grid grid-cols-3 gap-4 mb-8">
              <div className="p-6 rounded-xl" style={{ 
                background: 'linear-gradient(135deg, #0ea5e9 0%, #3b82f6 100%)',
                boxShadow: '0 8px 32px rgba(14, 165, 233, 0.3)'
              }}>
                <p className="text-blue-100 text-sm font-medium mb-1">Total Habits</p>
                <p className="text-white text-3xl font-bold">{habits.length}</p>
              </div>
              <div className="p-6 rounded-xl" style={{ 
                background: 'linear-gradient(135deg, #06b6d4 0%, #0891b2 100%)',
                boxShadow: '0 8px 32px rgba(6, 182, 212, 0.3)'
              }}>
                <p className="text-cyan-100 text-sm font-medium mb-1">Completed Today</p>
                <p className="text-white text-3xl font-bold">
                  {habits.filter(h => h.completed).length}
                </p>
              </div>
              <div className="p-6 rounded-xl" style={{ 
                background: 'linear-gradient(135deg, #8b5cf6 0%, #6366f1 100%)',
                boxShadow: '0 8px 32px rgba(139, 92, 246, 0.3)'
              }}>
                <p className="text-purple-100 text-sm font-medium mb-1">Best Streak</p>
                <p className="text-white text-3xl font-bold">
                  {habits.length > 0 ? Math.max(...habits.map(h => h.streak)) : 0} 🔥
                </p>
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              {habits.map((habit) => (
                <div
                  key={habit.id}
                  className="relative group"
                >
                  <div
                    onClick={() => toggleHabit(habit.id)}
                    className="p-6 rounded-xl cursor-pointer transition-all duration-300 transform hover:scale-105"
                    style={{
                      background: habit.completed 
                        ? 'linear-gradient(135deg, #06b6d4 0%, #1e40af 100%)'
                        : 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
                      boxShadow: habit.completed 
                        ? '0 12px 40px rgba(6, 182, 212, 0.4)'
                        : '0 8px 32px rgba(14, 165, 233, 0.3)',
                      opacity: habit.completed ? 0.95 : 1
                    }}
                  >
                    <div className="flex items-start justify-between mb-4">
                      <div className="p-3 rounded-lg bg-white bg-opacity-20 backdrop-blur-sm">
                        {getIcon(habit.icon)}
                      </div>
                      <div className="flex items-center gap-2">
                        <span className="text-white font-semibold">{habit.streak}</span>
                        <Flame size={20} className="text-orange-400" />
                      </div>
                    </div>
                    
                    <h3 className="text-white text-xl font-semibold mb-2">
                      {habit.name}
                    </h3>
                    
                    <div className="flex items-center justify-between">
                      <span className="text-blue-100 text-sm">
                        {habit.streak} day streak
                      </span>
                      <div className={`w-8 h-8 rounded-full flex items-center justify-center transition-all ${
                        habit.completed 
                          ? 'bg-white' 
                          : 'bg-white bg-opacity-20 border-2 border-white border-opacity-40'
                      }`}>
                        {habit.completed && <Check size={20} className="text-blue-600" />}
                      </div>
                    </div>
                  </div>
                  
                  <button
                    onClick={() => {
                      setEditingHabit(habit);
                      setShowEditModal(true);
                    }}
                    className="absolute top-2 right-2 p-2 rounded-lg bg-white bg-opacity-0 group-hover:bg-opacity-20 transition-all opacity-0 group-hover:opacity-100"
                  >
                    <Edit2 size={16} className="text-white" />
                  </button>
                </div>
              ))}
            </div>

            <button 
              onClick={() => setShowAddModal(true)}
              className="w-full mt-6 p-6 rounded-xl font-semibold text-lg transition-all duration-300 hover:scale-105 flex items-center justify-center gap-2"
              style={{
                background: 'linear-gradient(135deg, #0ea5e9 0%, #1e3a8a 100%)',
                border: '2px dashed rgba(255, 255, 255, 0.3)',
                color: 'white',
                boxShadow: '0 8px 32px rgba(14, 165, 233, 0.2)'
              }}
            >
              <Plus size={24} />
              Add New Habit
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
