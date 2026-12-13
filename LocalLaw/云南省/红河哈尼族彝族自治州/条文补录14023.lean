import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第十条（节选）　任何单位和个人不得擅自改变建（构）筑物外立面结构、风貌。
并列主体的禁止行为
-/
def check_e574ee3bd24c_10 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自改变建（构）筑物外立面结构、风貌"⟩
theorem rule_e574ee3bd24c_10 (e : Evidence) :
    assess check_e574ee3bd24c_10 e = judge check_e574ee3bd24c_10.mode .yes ↔ e.applied check_e574ee3bd24c_10.context = .yes ∧
      (∃ c ∈ check_e574ee3bd24c_10.categories, e.identity c = .yes) ∧ e.observed check_e574ee3bd24c_10.action = .yes :=
  observed_iff check_e574ee3bd24c_10 e
example : tests check_e574ee3bd24c_10 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第二十二条（节选）　任何单位和个人不得擅自设置、移动、占用、损毁道路停车泊位等交通设施。
并列主体的禁止行为
-/
def check_e574ee3bd24c_22 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自设置、移动、占用、损毁道路停车泊位等交通设施"⟩
theorem rule_e574ee3bd24c_22 (e : Evidence) :
    assess check_e574ee3bd24c_22 e = judge check_e574ee3bd24c_22.mode .yes ↔ e.applied check_e574ee3bd24c_22.context = .yes ∧
      (∃ c ∈ check_e574ee3bd24c_22.categories, e.identity c = .yes) ∧ e.observed check_e574ee3bd24c_22.action = .yes :=
  observed_iff check_e574ee3bd24c_22 e
example : tests check_e574ee3bd24c_22 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
