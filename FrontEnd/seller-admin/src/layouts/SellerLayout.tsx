import { Outlet, NavLink, Link, useNavigate } from 'react-router-dom';
import { useState } from 'react';
import {
  LayoutDashboard, Package, ShoppingBag, Tag, CreditCard,
  Star, LogOut, Menu, X, Bell, Hammer, Users, ClipboardList,
  CheckSquare, Shield,
} from 'lucide-react';
import { useAuth } from '../contexts/AuthContext';

/* ─────────────────────────────────────────────────────────────
   NAV DATA  (logic unchanged)
───────────────────────────────────────────────────────────── */
const SELLER_NAV = [
  { to: '/seller/dashboard',     label: 'Tổng quan',     icon: LayoutDashboard },
  { to: '/seller/products',      label: 'Sản phẩm',      icon: Package         },
  { to: '/seller/orders',        label: 'Đơn hàng',      icon: ShoppingBag     },
  { to: '/seller/custom-orders', label: 'Custom Orders',  icon: ClipboardList   },
  { to: '/seller/payments',      label: 'Thanh toán',     icon: CreditCard      },
  { to: '/seller/promotions',    label: 'Khuyến mãi',    icon: Tag             },
];

const ADMIN_NAV = [
  { to: '/admin/dashboard', label: 'Tổng quan',      icon: LayoutDashboard },
  { to: '/admin/products',  label: 'Duyệt sản phẩm', icon: CheckSquare     },
  { to: '/admin/orders',    label: 'Đơn hàng',       icon: ClipboardList   },
  { to: '/admin/users',     label: 'Người dùng',     icon: Users           },
];

const ADMIN_EXTRA_NAV = [
  { to: '/admin/reviews', label: 'Đánh giá', icon: Star },
];

/* ─────────────────────────────────────────────────────────────
   SIDEBAR CONTENT
───────────────────────────────────────────────────────────── */
function SidebarContent({
  isAdmin,
  onItemClick,
  onLogout,
}: {
  isAdmin: boolean;
  onItemClick?: () => void;
  onLogout: () => void;
}) {
  const { user } = useAuth();
  const navItems = isAdmin ? [...ADMIN_NAV, ...ADMIN_EXTRA_NAV] : SELLER_NAV;

  return (
    <div className={`hm-sidebar ${isAdmin ? 'hm-sidebar--admin' : 'hm-sidebar--seller'}`}>

      {/* ── Logo ── */}
      <div className="hm-sidebar-header">
        <Link
          to={isAdmin ? '/admin/dashboard' : '/seller/dashboard'}
          className="hm-sidebar-logo"
          onClick={onItemClick}
        >
          <div className="hm-sidebar-logo-icon">
            {isAdmin ? <Shield size={16} color="#fff" /> : <Hammer size={16} color="#fff" />}
          </div>
          <div className="hm-sidebar-logo-text">
            <span className="hm-sidebar-logo-name">HandMade</span>
            <span className="hm-sidebar-logo-role">
              {isAdmin ? 'Admin Panel' : 'Seller Panel'}
            </span>
          </div>
        </Link>
      </div>

      {/* ── User mini info ── */}
      <div className="hm-sidebar-user">
        <div className="hm-sidebar-avatar">
          {user?.fullName?.[0]?.toUpperCase() || '?'}
        </div>
        <div className="hm-sidebar-user-info">
          <span className="hm-sidebar-user-name">{user?.fullName}</span>
          <span className="hm-sidebar-user-role">{isAdmin ? 'Quản trị viên' : 'Người bán'}</span>
        </div>
      </div>

      {/* ── Nav ── */}
      <nav className="hm-sidebar-nav">
        <p className="hm-sidebar-nav-title">
          {isAdmin ? 'Quản trị hệ thống' : 'Quản lý cửa hàng'}
        </p>
        {navItems.map((item) => {
          const Icon = item.icon;
          return (
            <NavLink
              key={item.to}
              to={item.to}
              onClick={onItemClick}
              className={({ isActive }) =>
                `hm-nav-item ${isActive ? 'hm-nav-item--active' : ''}`
              }
            >
              <Icon size={16} className="hm-nav-icon" />
              <span>{item.label}</span>
            </NavLink>
          );
        })}


      </nav>

      {/* ── Logout ── */}
      <div className="hm-sidebar-footer">
        <button onClick={onLogout} className="hm-logout-btn">
          <LogOut size={15} />
          <span>Đăng xuất</span>
        </button>
      </div>
    </div>
  );
}

/* ─────────────────────────────────────────────────────────────
   MAIN LAYOUT
───────────────────────────────────────────────────────────── */
export default function SellerLayout() {
  const { user, logout } = useAuth();
  const navigate = useNavigate();
  const [mobileOpen, setMobileOpen] = useState(false);

  const isAdmin = user?.role === 'ADMIN';

  /* ── Logic unchanged ── */
  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  return (
    <>
      <style>{`
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        /* ── Reset / base ── */
        .hm-layout-root * { font-family: 'Inter', system-ui, sans-serif; box-sizing: border-box; }
        .hm-layout-root { display: flex; min-height: 100vh; }

        /* ════════════════════════════════════════
           SELLER SIDEBAR THEME  (#b3714e warm)
        ════════════════════════════════════════ */
        .hm-sidebar--seller {
          --sb-bg:         #fff;
          --sb-border:     #ede8e3;
          --sb-header-bg:  #fff;
          --sb-logo-icon:  #b3714e;
          --sb-name:       #1a1108;
          --sb-role:       #b3714e;
          --sb-user-bg:    #faf7f4;
          --sb-avatar-bg:  #b3714e;
          --sb-avatar-txt: #fff;
          --sb-user-name:  #2d1e14;
          --sb-user-role:  #b3714e;
          --sb-title:      #b3a090;
          --sb-nav-txt:    #5a4535;
          --sb-nav-hover:  #faf0e8;
          --sb-nav-htxt:   #2d1e14;
          --sb-active-bg:  #fdf0e6;
          --sb-active-txt: #8a4a20;
          --sb-active-bar: #b3714e;
          --sb-studio-bg:  transparent;
          --sb-studio-brdr:#e5d5c5;
          --sb-studio-txt: #b3714e;
          --sb-footer-brd: #ede8e3;
          --sb-logout-txt: #e05252;
          --sb-logout-hbg: #fff5f5;
          --main-bg:       #f5f2ef;
          --topbar-bg:     #fff;
          --topbar-brd:    #ede8e3;
          --topbar-txt:    #8a7060;
          --topbar-name:   #1a1108;
          --topbar-bell:   #8a7060;
          --topbar-bell-h: #faf0e8;
        }

        /* ════════════════════════════════════════
           ADMIN SIDEBAR THEME  (slate dark)
        ════════════════════════════════════════ */
        .hm-sidebar--admin {
          --sb-bg:         #1c2333;
          --sb-border:     #2a3347;
          --sb-header-bg:  #161d2b;
          --sb-logo-icon:  #4f7df3;
          --sb-name:       #e8edf5;
          --sb-role:       #6b8ccc;
          --sb-user-bg:    #141b29;
          --sb-avatar-bg:  #4f7df3;
          --sb-avatar-txt: #fff;
          --sb-user-name:  #d0d8e8;
          --sb-user-role:  #6b8ccc;
          --sb-title:      #3d4f6e;
          --sb-nav-txt:    #8898b5;
          --sb-nav-hover:  #1e2a3f;
          --sb-nav-htxt:   #cad4e8;
          --sb-active-bg:  #1e2f50;
          --sb-active-txt: #7fb0ff;
          --sb-active-bar: #4f7df3;
          --sb-studio-bg:  transparent;
          --sb-studio-brdr:#2a3f60;
          --sb-studio-txt: #6b8ccc;
          --sb-footer-brd: #2a3347;
          --sb-logout-txt: #ff8080;
          --sb-logout-hbg: #2a1f1f;
          --main-bg:       #f0f4f8;
          --topbar-bg:     #fff;
          --topbar-brd:    #e2e8f0;
          --topbar-txt:    #64748b;
          --topbar-name:   #1e293b;
          --topbar-bell:   #64748b;
          --topbar-bell-h: #f1f5f9;
        }

        /* ── Sidebar shell ── */
        .hm-sidebar {
          width: 232px;
          flex-shrink: 0;
          display: flex;
          flex-direction: column;
          height: 100vh;
          background: var(--sb-bg);
          border-right: 1px solid var(--sb-border);
          position: fixed;
          top: 0; left: 0;
          z-index: 30;
          overflow: hidden;
        }

        /* ── Header / logo ── */
        .hm-sidebar-header {
          height: 58px;
          display: flex;
          align-items: center;
          padding: 0 18px;
          border-bottom: 1px solid var(--sb-border);
          background: var(--sb-header-bg);
          flex-shrink: 0;
        }
        .hm-sidebar-logo {
          display: flex; align-items: center; gap: 10px;
          text-decoration: none; width: 100%;
        }
        .hm-sidebar-logo-icon {
          width: 32px; height: 32px;
          border-radius: 8px;
          background: var(--sb-logo-icon);
          display: flex; align-items: center; justify-content: center;
          flex-shrink: 0;
        }
        .hm-sidebar-logo-name {
          display: block; font-size: 15px; font-weight: 700;
          color: var(--sb-name); letter-spacing: -.2px;
        }
        .hm-sidebar-logo-role {
          display: block; font-size: 10px; color: var(--sb-role);
          text-transform: uppercase; letter-spacing: .07em; font-weight: 600;
          margin-top: 1px;
        }

        /* ── User mini card ── */
        .hm-sidebar-user {
          display: flex; align-items: center; gap: 10px;
          padding: 12px 18px;
          background: var(--sb-user-bg);
          border-bottom: 1px solid var(--sb-border);
          flex-shrink: 0;
        }
        .hm-sidebar-avatar {
          width: 34px; height: 34px; border-radius: 50%;
          background: var(--sb-avatar-bg);
          color: var(--sb-avatar-txt);
          display: flex; align-items: center; justify-content: center;
          font-size: 13px; font-weight: 700;
          flex-shrink: 0;
        }
        .hm-sidebar-user-name {
          display: block; font-size: 13px; font-weight: 600;
          color: var(--sb-user-name);
          white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
          max-width: 140px;
        }
        .hm-sidebar-user-role {
          display: block; font-size: 11px; color: var(--sb-user-role);
          margin-top: 1px;
        }

        /* ── Nav ── */
        .hm-sidebar-nav {
          flex: 1; overflow-y: auto; padding: 14px 10px;
        }
        .hm-sidebar-nav-title {
          font-size: 10px; font-weight: 700;
          color: var(--sb-title);
          text-transform: uppercase; letter-spacing: .08em;
          padding: 0 8px;
          margin: 0 0 6px;
        }
        .hm-nav-item {
          display: flex; align-items: center; gap: 10px;
          padding: 8.5px 10px;
          border-radius: 7px;
          font-size: 13.5px; font-weight: 500;
          color: var(--sb-nav-txt);
          text-decoration: none;
          margin-bottom: 1px;
          transition: background .14s, color .14s;
          cursor: pointer; border: none; background: none; width: 100%;
        }
        .hm-nav-item:hover {
          background: var(--sb-nav-hover);
          color: var(--sb-nav-htxt);
        }
        .hm-nav-item--active {
          background: var(--sb-active-bg) !important;
          color: var(--sb-active-txt) !important;
          font-weight: 600;
          box-shadow: inset 3px 0 0 var(--sb-active-bar);
        }
        .hm-nav-item--studio {
          border: 1px dashed var(--sb-studio-brdr);
          color: var(--sb-studio-txt) !important;
        }
        .hm-nav-item--studio:hover {
          background: var(--sb-nav-hover) !important;
        }
        .hm-nav-icon { flex-shrink: 0; }

        /* ── Footer ── */
        .hm-sidebar-footer {
          padding: 10px;
          border-top: 1px solid var(--sb-footer-brd);
          flex-shrink: 0;
        }
        .hm-logout-btn {
          width: 100%; display: flex; align-items: center; gap: 10px;
          padding: 8px 10px; border-radius: 7px;
          background: none; border: none; cursor: pointer;
          font-size: 13.5px; font-weight: 500;
          color: var(--sb-logout-txt);
          transition: background .14s;
        }
        .hm-logout-btn:hover { background: var(--sb-logout-hbg); }

        /* ══ MAIN ══ */
        .hm-main {
          flex: 1;
          margin-left: 232px;
          display: flex;
          flex-direction: column;
          min-height: 100vh;
          background: var(--main-bg, #f5f2ef);
        }
        /* Mobile: no margin */
        @media (max-width: 767px) {
          .hm-main { margin-left: 0; }
          .hm-sidebar-desktop { display: none; }
        }
        @media (min-width: 768px) {
          .hm-sidebar-mobile-overlay { display: none !important; }
          .hm-sidebar-mobile { display: none !important; }
          .hm-menu-btn { display: none !important; }
        }

        /* ── Topbar ── */
        .hm-topbar {
          height: 58px;
          display: flex; align-items: center; justify-content: space-between;
          padding: 0 24px;
          background: var(--topbar-bg);
          border-bottom: 1px solid var(--topbar-brd);
          position: sticky; top: 0; z-index: 20;
          flex-shrink: 0;
        }
        .hm-topbar-left { display: flex; align-items: center; gap: 12px; }
        .hm-topbar-right { display: flex; align-items: center; gap: 6px; }

        .hm-menu-btn {
          padding: 6px; border-radius: 7px; border: none; background: none;
          cursor: pointer; color: var(--topbar-bell);
          display: flex; align-items: center;
        }
        .hm-menu-btn:hover { background: var(--topbar-bell-h); }

        .hm-topbar-greeting {
          font-size: 13.5px; color: var(--topbar-txt);
        }
        .hm-topbar-greeting strong { color: var(--topbar-name); font-weight: 600; }

        .hm-topbar-bell {
          padding: 6px; border-radius: 7px; border: none; background: none;
          cursor: pointer; color: var(--topbar-bell);
          display: flex; align-items: center;
          transition: background .14s;
        }
        .hm-topbar-bell:hover { background: var(--topbar-bell-h); }

        .hm-topbar-divider {
          width: 1px; height: 22px;
          background: var(--topbar-brd);
          margin: 0 4px;
        }

        .hm-topbar-user { display: flex; align-items: center; gap: 9px; padding: 4px 6px; border-radius: 8px; }
        .hm-topbar-avatar {
          width: 34px; height: 34px; border-radius: 50%;
          background: var(--sb-logo-icon, #b3714e);
          color: #fff;
          display: flex; align-items: center; justify-content: center;
          font-size: 13px; font-weight: 700; flex-shrink: 0;
        }
        .hm-topbar-user-name {
          font-size: 13px; font-weight: 600;
          color: var(--topbar-name);
          white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
          max-width: 130px;
        }
        .hm-topbar-user-role {
          font-size: 10px; font-weight: 700;
          color: var(--sb-role, #b3714e);
          text-transform: uppercase; letter-spacing: .06em;
          margin-top: 1px;
        }

        /* ── Content ── */
        .hm-content { flex: 1; padding: 24px; }
        @media (max-width: 640px) { .hm-content { padding: 16px; } }

        /* ── Mobile overlay ── */
        .hm-sidebar-mobile-overlay {
          position: fixed; inset: 0; background: rgba(0,0,0,.45);
          z-index: 40; backdrop-filter: blur(2px);
        }
        .hm-sidebar-mobile {
          position: fixed; top: 0; left: 0; bottom: 0;
          z-index: 50; width: 232px;
          animation: hmSlideIn .2s ease;
          overflow: hidden;
        }
        @keyframes hmSlideIn {
          from { transform: translateX(-100%); }
          to   { transform: translateX(0); }
        }
        .hm-sidebar-close {
          position: absolute; top: 14px; right: 12px; z-index: 10;
          padding: 4px; border-radius: 6px;
          border: none; background: none; cursor: pointer;
          color: var(--sb-nav-txt);
          display: flex; align-items: center;
        }


      `}</style>

      <div
        className="hm-layout-root"
        style={{
          /* Pass CSS vars through for topbar based on role */
          ['--sb-logo-icon' as string]: isAdmin ? '#4f7df3' : '#b3714e',
          ['--sb-role' as string]: isAdmin ? '#6b8ccc' : '#b3714e',
          ['--topbar-bg' as string]: isAdmin ? '#fff' : '#fff',
          ['--topbar-brd' as string]: isAdmin ? '#e2e8f0' : '#ede8e3',
          ['--topbar-txt' as string]: isAdmin ? '#64748b' : '#8a7060',
          ['--topbar-name' as string]: isAdmin ? '#1e293b' : '#1a1108',
          ['--topbar-bell' as string]: isAdmin ? '#64748b' : '#8a7060',
          ['--topbar-bell-h' as string]: isAdmin ? '#f1f5f9' : '#faf0e8',
          ['--main-bg' as string]: isAdmin ? '#f0f4f8' : '#f5f2ef',
        } as React.CSSProperties}
      >

        {/* ════ SIDEBAR DESKTOP ════ */}
        <div className="hm-sidebar-desktop">
          <SidebarContent isAdmin={isAdmin} onLogout={handleLogout} />
        </div>

        {/* ════ SIDEBAR MOBILE ════ */}
        {mobileOpen && (
          <>
            <div
              className="hm-sidebar-mobile-overlay"
              onClick={() => setMobileOpen(false)}
            />
            <div className="hm-sidebar-mobile">
              <button
                className="hm-sidebar-close"
                onClick={() => setMobileOpen(false)}
                style={{ color: isAdmin ? '#8898b5' : '#8a7060' }}
              >
                <X size={18} />
              </button>
              <SidebarContent
                isAdmin={isAdmin}
                onItemClick={() => setMobileOpen(false)}
                onLogout={handleLogout}
              />
            </div>
          </>
        )}

        {/* ════ MAIN ════ */}
        <div className="hm-main">

          {/* ── Topbar ── */}
          <header className="hm-topbar">
            <div className="hm-topbar-left">
              <button
                className="hm-menu-btn"
                onClick={() => setMobileOpen(true)}
              >
                <Menu size={20} />
              </button>
              <p className="hm-topbar-greeting" style={{ margin: 0 }}>
                Chào mừng, <strong>{user?.fullName}</strong>
              </p>
            </div>

            <div className="hm-topbar-right">
              <button id="topbar-bell" className="hm-topbar-bell">
                <Bell size={18} />
              </button>
              <div className="hm-topbar-divider" />
              <div className="hm-topbar-user">
                <div className="hm-topbar-avatar">
                  {user?.fullName?.[0]?.toUpperCase() || '?'}
                </div>
                <div className="hidden md:block">
                  <div className="hm-topbar-user-name">{user?.fullName}</div>
                  <div className="hm-topbar-user-role">{user?.role}</div>
                </div>
              </div>
            </div>
          </header>

          {/* ── Content ── */}
          <main className="hm-content">
            <Outlet />
          </main>
        </div>
      </div>
    </>
  );
}
