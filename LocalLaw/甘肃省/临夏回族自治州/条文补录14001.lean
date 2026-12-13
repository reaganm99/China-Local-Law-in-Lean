import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十条（节选）　未按照移植方案进行移植，造成古树名木损害的，由建设单位承担相应的法律责任。
明列经办方与办理记录
-/
def check_c4951651c347_20 : Rule :=
  ⟨"未按照移植方案进行移植，造成古树名木损害的，", "建设单位", .listed, "承担相应的法律责任"⟩
theorem rule_c4951651c347_20 (e : Evidence) :
    recorded check_c4951651c347_20 e = true ↔ e.inScope check_c4951651c347_20.context = true ∧
      e.sameMatter = true ∧ required check_c4951651c347_20 e :=
  recorded_iff check_c4951651c347_20 e
example : tests check_c4951651c347_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十四条（节选）　对影响和危害古树名木生长的生产、生活设施，由县（市）古树名木行政主管部门责令有关单位或者个人限期采取措施，消除影响和危害。
明列经办方与办理记录
-/
def check_c4951651c347_24 : Rule :=
  ⟨"对影响和危害古树名木生长的生产、生活设施，", "县（市）古树名木行政主管部门", .listed, "责令有关单位或者个人限期采取措施，消除影响和危害"⟩
theorem rule_c4951651c347_24 (e : Evidence) :
    recorded check_c4951651c347_24 e = true ↔ e.inScope check_c4951651c347_24.context = true ∧
      e.sameMatter = true ∧ required check_c4951651c347_24 e :=
  recorded_iff check_c4951651c347_24 e
example : tests check_c4951651c347_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
