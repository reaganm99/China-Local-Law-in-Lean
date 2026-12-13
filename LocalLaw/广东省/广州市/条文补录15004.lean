import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十七条（节选）　市、区人民政府及农业农村部门应当依托国家种业大数据平台，建设种业智能服务平台，推动种质资源、科研平台、育种和生产基地、种业企业及用种大户等现代育种要素互联互通和数据共享，加快数字技术在花卉、蔬菜、热带水果、水产等地方特色的种质资源研发、保护、交易中的应用，加强种业数字化可追溯管理。
明示主体的整句履行义务
-/
def check_7fd2a85a6232_47 : Rule :=
  ⟨"市、区人民政府及农业农村部门", "市、区人民政府及农业农村部门", "", "依托国家种业大数据平台，建设种业智能服务平台，推动种质资源、科研平台、育种和生产基地、种业企业及用种大户等现代育种要素互联互通和数据共享，加快数字技术在花卉、蔬菜、热带水果、水产等地方特色的种质资源研发、保护、交易中的应用，加强种业数字化可追溯管理", .duty⟩
theorem rule_7fd2a85a6232_47 (e : Evidence) :
    review check_7fd2a85a6232_47 e = outcome check_7fd2a85a6232_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_47.context = .yes ∧ e.party check_7fd2a85a6232_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_47.action = .yes ∧ qualification check_7fd2a85a6232_47 e = .yes :=
  review_iff check_7fd2a85a6232_47 e
example : tests check_7fd2a85a6232_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第七十四条（节选）　公安机关应当依法打击利用信息网络实施的非法吸收公众存款、侵犯公民个人信息、集资诈骗、电信诈骗、破坏计算机信息系统等违法犯罪活动。
明示主体的整句履行义务
-/
def check_7fd2a85a6232_74 : Rule :=
  ⟨"公安机关", "公安机关", "", "依法打击利用信息网络实施的非法吸收公众存款、侵犯公民个人信息、集资诈骗、电信诈骗、破坏计算机信息系统等违法犯罪活动", .duty⟩
theorem rule_7fd2a85a6232_74 (e : Evidence) :
    review check_7fd2a85a6232_74 e = outcome check_7fd2a85a6232_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fd2a85a6232_74.context = .yes ∧ e.party check_7fd2a85a6232_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fd2a85a6232_74.action = .yes ∧ qualification check_7fd2a85a6232_74 e = .yes :=
  review_iff check_7fd2a85a6232_74 e
example : tests check_7fd2a85a6232_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
