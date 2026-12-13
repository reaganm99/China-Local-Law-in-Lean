import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十五条（节选）　公有房产出租，由房产出租单位与承租人签订租赁合同，租赁双方合法权益受国家法律保护。
明列经办方与办理记录
-/
def check_4b8f453a6c21_15 : Rule :=
  ⟨"公有房产出租，", "房产出租单位与承租人", .listed, "签订租赁合同，租赁双方合法权益受国家法律保护"⟩
theorem rule_4b8f453a6c21_15 (e : Evidence) :
    recorded check_4b8f453a6c21_15 e = true ↔ e.inScope check_4b8f453a6c21_15.context = true ∧
      e.sameMatter = true ∧ required check_4b8f453a6c21_15 e :=
  recorded_iff check_4b8f453a6c21_15 e
example : tests check_4b8f453a6c21_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
