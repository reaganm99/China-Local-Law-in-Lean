import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第四十四条（节选）　律师承办法律事务或者提供法律服务，违反执业纪律的，由司法行政部门依照法律、法规规定进行查处。
明列经办方与办理记录
-/
def check_b837f99564d0_44 : Rule :=
  ⟨"律师承办法律事务或者提供法律服务，违反执业纪律的，", "司法行政部门", .listed, "依照法律、法规规定进行查处"⟩
theorem rule_b837f99564d0_44 (e : Evidence) :
    recorded check_b837f99564d0_44 e = true ↔ e.inScope check_b837f99564d0_44.context = true ∧
      e.sameMatter = true ∧ required check_b837f99564d0_44 e :=
  recorded_iff check_b837f99564d0_44 e
example : tests check_b837f99564d0_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十四条（节选）　非机动车未按照规定停放的，由城市管理行政主管部门依法拖移至指定地点停放。
明列经办方与办理记录
-/
def check_e3b6f3942ad4_24 : Rule :=
  ⟨"非机动车未按照规定停放的，", "城市管理行政主管部门", .listed, "依法拖移至指定地点停放"⟩
theorem rule_e3b6f3942ad4_24 (e : Evidence) :
    recorded check_e3b6f3942ad4_24 e = true ↔ e.inScope check_e3b6f3942ad4_24.context = true ∧
      e.sameMatter = true ∧ required check_e3b6f3942ad4_24 e :=
  recorded_iff check_e3b6f3942ad4_24 e
example : tests check_e3b6f3942ad4_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
