import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第七条（节选）　任何单位和个人不得违反国家规定向他人提供涉及国家秘密的气象资料，或者向境外组织和个人提供气象探测场所、气象资料。
并列主体的禁止行为
-/
def check_7934e130489a_7 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "违反国家规定向他人提供涉及国家秘密的气象资料，或者向境外组织和个人提供气象探测场所、气象资料"⟩
theorem rule_7934e130489a_7 (e : Evidence) :
    assess check_7934e130489a_7 e = judge check_7934e130489a_7.mode .yes ↔ e.applied check_7934e130489a_7.context = .yes ∧
      (∃ c ∈ check_7934e130489a_7.categories, e.identity c = .yes) ∧ e.observed check_7934e130489a_7.action = .yes :=
  observed_iff check_7934e130489a_7 e
example : tests check_7934e130489a_7 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第八条（节选）　未经法定程序，任何单位和个人不得擅自修改港口规划。
并列主体的禁止行为
-/
def check_8c2858cb0fb8_8 : Rule :=
  ⟨"未经法定程序，任何单位和个人", [.unit, .individual], .ban, "擅自修改港口规划"⟩
theorem rule_8c2858cb0fb8_8 (e : Evidence) :
    assess check_8c2858cb0fb8_8 e = judge check_8c2858cb0fb8_8.mode .yes ↔ e.applied check_8c2858cb0fb8_8.context = .yes ∧
      (∃ c ∈ check_8c2858cb0fb8_8.categories, e.identity c = .yes) ∧ e.observed check_8c2858cb0fb8_8.action = .yes :=
  observed_iff check_8c2858cb0fb8_8 e
example : tests check_8c2858cb0fb8_8 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
