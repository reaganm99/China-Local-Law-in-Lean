import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十三条（节选）　热用户、业主委员会和物业服务企业应当配合供热单位对供热设施的检查、维修和室温检测工作。
配合办理义务核对
-/
def check_f0c5a083d1f8_23 : Rule := ⟨"", "热用户、业主委员会和物业服务企业", .duty, .cooperate, "供热单位", "对供热设施的检查、维修和室温检测工作"⟩
theorem rule_f0c5a083d1f8_23 (e : Evidence) :
    review check_f0c5a083d1f8_23 e = outcome .duty (e check_f0c5a083d1f8_23).performed ∧
      outcome .duty (e check_f0c5a083d1f8_23).performed ≠ .pending ↔
    corresponds check_f0c5a083d1f8_23 e ∧ outcome .duty (e check_f0c5a083d1f8_23).performed ≠ .pending :=
  review_iff check_f0c5a083d1f8_23 e
example : tests check_f0c5a083d1f8_23 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
