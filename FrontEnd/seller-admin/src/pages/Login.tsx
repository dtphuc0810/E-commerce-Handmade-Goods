import { useState, type FormEvent } from 'react';
import { useNavigate } from 'react-router-dom';
import { Hammer, Eye, EyeOff } from 'lucide-react';
import { useAuth } from '../contexts/AuthContext';
import { useToast } from '../contexts/ToastContext';

const BASE_URL = 'http://localhost:8081/api';

export default function Login() {
  const { login } = useAuth();
  const { showToast } = useToast();
  const navigate = useNavigate();

  const [email, setEmail]       = useState('');
  const [password, setPassword] = useState('');
  const [showPass, setShowPass] = useState(false);
  const [loading, setLoading]   = useState(false);

  /* ── Logic unchanged ── */
  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault();
    setLoading(true);
    try {
      const res = await fetch(`${BASE_URL}/v1/auth`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email, password }),
      });
      if (!res.ok) throw new Error('Sai email hoặc mật khẩu');
      const { token } = await res.json();

      const payload = JSON.parse(atob(token.split('.')[1]));
      const userEmail: string = payload.sub;

      const profileRes = await fetch(
        `${BASE_URL}/v1/customers/username/${encodeURIComponent(userEmail)}`,
        { headers: { Authorization: `Bearer ${token}` } }
      );
      if (!profileRes.ok) throw new Error('Không thể tải thông tin tài khoản');
      const profile = await profileRes.json();

      if (profile.role !== 'SELLER' && profile.role !== 'ADMIN') {
        throw new Error('Tài khoản không có quyền truy cập trang này');
      }

      login(token, {
        id: profile.id,
        fullName: profile.fullName ?? profile.email,
        email: profile.email,
        role: profile.role,
      });
      navigate('/seller/dashboard');
    } catch (err) {
      const message = err instanceof Error ? err.message : 'Đăng nhập thất bại';
      showToast(message, 'error');
    } finally {
      setLoading(false);
    }
  };

  return (
    <>
      <style>{`
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        .hm-login-root * { font-family: 'Inter', system-ui, sans-serif; box-sizing: border-box; }

        .hm-login-root {
          min-height: 100vh;
          display: flex;
          background: #f5f2ef;
        }

        /* ── Left panel ── */
        .hm-login-left {
          display: none;
          width: 420px;
          flex-shrink: 0;
          background: #2d1e14;
          flex-direction: column;
          justify-content: space-between;
          padding: 40px;
          position: relative;
          overflow: hidden;
        }
        @media (min-width: 900px) { .hm-login-left { display: flex; } }

        .hm-login-left::before {
          content: '';
          position: absolute;
          inset: 0;
          background:
            radial-gradient(ellipse 280px 280px at 20% 30%, rgba(179,113,78,.22) 0%, transparent 70%),
            radial-gradient(ellipse 200px 200px at 80% 75%, rgba(179,113,78,.14) 0%, transparent 70%);
          pointer-events: none;
        }

        .hm-login-brand { display: flex; align-items: center; gap: 12px; }
        .hm-login-brand-icon {
          width: 40px; height: 40px; border-radius: 10px;
          background: #b3714e;
          display: flex; align-items: center; justify-content: center;
          flex-shrink: 0;
        }
        .hm-login-brand-name { font-size: 18px; font-weight: 700; color: #f5ede6; letter-spacing: -.3px; }
        .hm-login-brand-sub  { font-size: 11px; color: #b3714e; letter-spacing: .06em; text-transform: uppercase; margin-top: 1px; }

        .hm-login-hero h2 {
          font-size: 28px; font-weight: 700; color: #f5ede6;
          line-height: 1.3; margin: 0 0 12px;
        }
        .hm-login-hero h2 span { color: #b3714e; }
        .hm-login-hero p { font-size: 13.5px; color: #9c8070; line-height: 1.65; margin: 0; }

        .hm-login-pills { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 20px; }
        .hm-login-pill {
          font-size: 11px; font-weight: 500;
          padding: 4px 11px; border-radius: 20px;
          background: rgba(179,113,78,.12);
          border: 1px solid rgba(179,113,78,.22);
          color: #c8956e;
        }

        .hm-login-quote {
          font-size: 13px; color: #7a6355; font-style: italic;
          border-top: 1px solid rgba(255,255,255,.08);
          padding-top: 20px;
        }

        /* ── Right / Form ── */
        .hm-login-right {
          flex: 1;
          display: flex;
          align-items: center;
          justify-content: center;
          padding: 24px 20px;
        }

        .hm-login-card {
          background: #fff;
          border-radius: 14px;
          box-shadow: 0 2px 16px rgba(45,30,20,.08), 0 1px 3px rgba(45,30,20,.05);
          padding: 36px 36px 32px;
          width: 100%;
          max-width: 400px;
        }

        .hm-login-card-logo {
          display: flex; align-items: center; gap: 10px;
          margin-bottom: 28px;
        }
        @media (min-width: 900px) { .hm-login-card-logo { display: none; } }

        .hm-login-card h1 {
          font-size: 22px; font-weight: 700; color: #1a1108;
          margin: 0 0 4px;
        }
        .hm-login-card-sub { font-size: 13.5px; color: #9a8070; margin: 0 0 28px; }

        .hm-login-divider {
          display: flex; align-items: center; gap: 10px;
          margin-bottom: 22px;
        }
        .hm-login-divider-line { flex: 1; height: 1px; background: #ede8e3; }
        .hm-login-divider-text { font-size: 11.5px; color: #c4b2a2; }

        .hm-form-label {
          display: block;
          font-size: 12px; font-weight: 600; color: #5a3e2e;
          text-transform: uppercase; letter-spacing: .06em;
          margin-bottom: 6px;
        }

        .hm-form-input {
          width: 100%; padding: 11px 14px;
          border: 1.5px solid #e5ddd6;
          border-radius: 8px;
          font-size: 14px; color: #1a1108;
          background: #fdfaf8;
          transition: border-color .18s, box-shadow .18s;
          outline: none;
        }
        .hm-form-input:focus {
          border-color: #b3714e;
          box-shadow: 0 0 0 3px rgba(179,113,78,.15);
          background: #fff;
        }
        .hm-form-input::placeholder { color: #c4b2a2; }

        .hm-pass-wrap { position: relative; }
        .hm-pass-toggle {
          position: absolute; right: 12px; top: 50%; transform: translateY(-50%);
          background: none; border: none; cursor: pointer;
          color: #b3a090; padding: 0;
          display: flex; align-items: center;
          transition: color .15s;
        }
        .hm-pass-toggle:hover { color: #b3714e; }

        .hm-btn-submit {
          width: 100%; padding: 12px;
          border: none; border-radius: 9px;
          background: #b3714e;
          color: #fff; font-size: 14.5px; font-weight: 600;
          cursor: pointer;
          transition: background .18s, transform .12s, box-shadow .18s;
          margin-top: 8px;
        }
        .hm-btn-submit:hover:not(:disabled) {
          background: #995f3e;
          transform: translateY(-1px);
          box-shadow: 0 4px 14px rgba(153,95,62,.35);
        }
        .hm-btn-submit:active:not(:disabled) { transform: translateY(0); }
        .hm-btn-submit:disabled { opacity: .6; cursor: not-allowed; }

        .hm-login-notice {
          display: flex; gap: 10px; align-items: flex-start;
          margin-top: 20px;
          padding: 12px 14px;
          background: #fdf6ef;
          border: 1px solid #f0dcc8;
          border-radius: 8px;
        }
        .hm-login-notice-dot {
          width: 7px; height: 7px; border-radius: 50%;
          background: #b3714e; flex-shrink: 0; margin-top: 4px;
        }
        .hm-login-notice p { font-size: 12.5px; color: #8a5c3c; margin: 0; line-height: 1.5; }

        .hm-form-group { margin-bottom: 16px; }

        @keyframes hm-spin {
          to { transform: rotate(360deg); }
        }
        .hm-spinner {
          display: inline-block;
          width: 14px; height: 14px;
          border: 2px solid rgba(255,255,255,.35);
          border-top-color: #fff;
          border-radius: 50%;
          animation: hm-spin .75s linear infinite;
          margin-right: 7px;
          vertical-align: middle;
        }
      `}</style>

      <div className="hm-login-root">

        {/* ══ LEFT PANEL ══ */}
        <div className="hm-login-left">
          {/* Logo */}
          <div className="hm-login-brand">
            <div className="hm-login-brand-icon">
              <Hammer size={18} color="#fff" />
            </div>
            <div>
              <div className="hm-login-brand-name">HandMade</div>
              <div className="hm-login-brand-sub">Seller &amp; Admin Portal</div>
            </div>
          </div>

          {/* Hero */}
          <div className="hm-login-hero">
            <h2>Quản lý cửa hàng<br /><span>đồ handmade</span><br />của bạn</h2>
            <p>Theo dõi đơn hàng, duyệt sản phẩm và phân tích doanh thu — tất cả trong một nơi.</p>
            <div className="hm-login-pills">
              {['Duyệt sản phẩm', 'Theo dõi đơn hàng', 'Custom order', 'Phân tích doanh thu'].map(t => (
                <span key={t} className="hm-login-pill">{t}</span>
              ))}
            </div>
          </div>

          {/* Quote */}
          <div className="hm-login-quote">
            "Mỗi sản phẩm là một câu chuyện — hãy để chúng tôi giúp bạn kể."
          </div>
        </div>

        {/* ══ RIGHT / FORM ══ */}
        <div className="hm-login-right">
          <div className="hm-login-card">

            {/* Mobile logo */}
            <div className="hm-login-card-logo">
              <div className="hm-login-brand-icon">
                <Hammer size={17} color="#fff" />
              </div>
              <div>
                <div className="hm-login-brand-name" style={{ color: '#1a1108', fontSize: 16 }}>HandMade</div>
                <div className="hm-login-brand-sub">Seller &amp; Admin Portal</div>
              </div>
            </div>

            <h1>Đăng nhập</h1>
            <p className="hm-login-card-sub">Truy cập cổng quản trị HandMade</p>

            <div className="hm-login-divider">
              <div className="hm-login-divider-line" />
              <span className="hm-login-divider-text">Nhập thông tin tài khoản</span>
              <div className="hm-login-divider-line" />
            </div>

            <form onSubmit={handleSubmit}>
              {/* Email */}
              <div className="hm-form-group">
                <label htmlFor="login-email" className="hm-form-label">Email</label>
                <input
                  id="login-email"
                  type="email"
                  required
                  value={email}
                  onChange={e => setEmail(e.target.value)}
                  className="hm-form-input"
                  placeholder="seller@handmade.vn"
                />
              </div>

              {/* Password */}
              <div className="hm-form-group">
                <label htmlFor="login-password" className="hm-form-label">Mật khẩu</label>
                <div className="hm-pass-wrap">
                  <input
                    id="login-password"
                    type={showPass ? 'text' : 'password'}
                    required
                    value={password}
                    onChange={e => setPassword(e.target.value)}
                    className="hm-form-input"
                    placeholder="••••••••••"
                    style={{ paddingRight: 40 }}
                  />
                  <button
                    type="button"
                    id="toggle-password"
                    className="hm-pass-toggle"
                    onClick={() => setShowPass(!showPass)}
                  >
                    {showPass ? <EyeOff size={15} /> : <Eye size={15} />}
                  </button>
                </div>
              </div>

              <button
                id="login-submit"
                type="submit"
                disabled={loading}
                className="hm-btn-submit"
              >
                {loading
                  ? <><span className="hm-spinner" />Đang đăng nhập...</>
                  : 'Đăng nhập'}
              </button>
            </form>

            <div className="hm-login-notice">
              <div className="hm-login-notice-dot" />
              <p>Chỉ dành cho tài khoản <strong>Seller</strong> và <strong>Admin</strong>. Khách hàng vui lòng truy cập trang người dùng.</p>
            </div>
          </div>
        </div>
      </div>
    </>
  );
}
