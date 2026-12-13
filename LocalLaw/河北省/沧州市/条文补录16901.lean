import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第十七条（节选）　电梯使用单位应当履行下列安全管理义务：（一）在电梯轿厢或者出入口显著位置张贴特种设备使用标志、安全使用说明、安全注意事项、警示标志、应急救援和投诉电话号码等，并保证信息完整、正确；（二）委托取得相应许可的单位实施电梯改造、修理和维护保养，对维护保养进行现场监督和确认，并配合做好安全工作；
按共同前提逐项核对前两项归属
-/
def check_729e86370a9c_17 : Rule :=
  ⟨"电梯使用单位应当履行下列安全管理义务", .member, "在电梯轿厢或者出入口显著位置张贴特种设备使用标志、安全使用说明、安全注意事项、警示标志、应急救援和投诉电话号码等，并保证信息完整、正确", "委托取得相应许可的单位实施电梯改造、修理和维护保养，对维护保养进行现场监督和确认，并配合做好安全工作"⟩
theorem rule_729e86370a9c_17 (e : Evidence) (i : Position) :
    review check_729e86370a9c_17 e i = .listed ↔
    e.applies check_729e86370a9c_17 i (words check_729e86370a9c_17 i) = .yes ∧
    e.fact check_729e86370a9c_17 i (words check_729e86370a9c_17 i) = .yes :=
  positive_iff check_729e86370a9c_17 e i
example : tests check_729e86370a9c_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
