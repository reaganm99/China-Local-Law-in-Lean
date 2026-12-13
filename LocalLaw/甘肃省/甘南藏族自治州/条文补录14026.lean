import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十二条（节选）　任何单位和个人不得随意移植面山区域树木。
并列主体的禁止行为
-/
def check_7ff6ed31e8b0_12 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "随意移植面山区域树木"⟩
theorem rule_7ff6ed31e8b0_12 (e : Evidence) :
    assess check_7ff6ed31e8b0_12 e = judge check_7ff6ed31e8b0_12.mode .yes ↔ e.applied check_7ff6ed31e8b0_12.context = .yes ∧
      (∃ c ∈ check_7ff6ed31e8b0_12.categories, e.identity c = .yes) ∧ e.observed check_7ff6ed31e8b0_12.action = .yes :=
  observed_iff check_7ff6ed31e8b0_12 e
example : tests check_7ff6ed31e8b0_12 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十二条（节选）　任何单位和个人不得擅自移动、损毁、涂改保护标识、标志牌。
并列主体的禁止行为
-/
def check_730c99375a64_12 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自移动、损毁、涂改保护标识、标志牌"⟩
theorem rule_730c99375a64_12 (e : Evidence) :
    assess check_730c99375a64_12 e = judge check_730c99375a64_12.mode .yes ↔ e.applied check_730c99375a64_12.context = .yes ∧
      (∃ c ∈ check_730c99375a64_12.categories, e.identity c = .yes) ∧ e.observed check_730c99375a64_12.action = .yes :=
  observed_iff check_730c99375a64_12 e
example : tests check_730c99375a64_12 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
