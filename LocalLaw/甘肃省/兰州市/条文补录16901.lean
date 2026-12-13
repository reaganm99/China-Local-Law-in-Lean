import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三十条（节选）　养老机构应当按照有关服务标准、规范以及养老服务合同约定，提供下列服务：（一）提供符合食品安全要求和风俗习惯，适宜老年人食用的膳食；（二）提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的设施、设备以及用具；
按共同前提逐项核对前两项归属
-/
def check_e0f019f0edb5_30 : Rule :=
  ⟨"养老机构应当按照有关服务标准、规范以及养老服务合同约定，提供下列服务", .member, "提供符合食品安全要求和风俗习惯，适宜老年人食用的膳食", "提供符合老年人居住条件的住房，并配备适合老年人安全保护要求的设施、设备以及用具"⟩
theorem rule_e0f019f0edb5_30 (e : Evidence) (i : Position) :
    review check_e0f019f0edb5_30 e i = .listed ↔
    e.applies check_e0f019f0edb5_30 i (words check_e0f019f0edb5_30 i) = .yes ∧
    e.fact check_e0f019f0edb5_30 i (words check_e0f019f0edb5_30 i) = .yes :=
  positive_iff check_e0f019f0edb5_30 e i
example : tests check_e0f019f0edb5_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十条（节选）　重点治理妨碍交通的下列行为：（一）行人不按照交通信号灯指示通行，通过路口或者横过道路不走人行横道或者过街设施，在斑马线上逗留、嬉闹、看手机等，跨越、倚坐道路隔离设施；（二）驾驶机动车乱停靠、乱插队、乱鸣笛、不礼让行人，驾驶非机动车乱停放、不按照规定安装号牌、不按照交通信号灯、标志、标线行驶；
按共同前提逐项核对前两项归属
-/
def check_24ab4220355f_40 : Rule :=
  ⟨"重点治理妨碍交通的下列行为", .member, "行人不按照交通信号灯指示通行，通过路口或者横过道路不走人行横道或者过街设施，在斑马线上逗留、嬉闹、看手机等，跨越、倚坐道路隔离设施", "驾驶机动车乱停靠、乱插队、乱鸣笛、不礼让行人，驾驶非机动车乱停放、不按照规定安装号牌、不按照交通信号灯、标志、标线行驶"⟩
theorem rule_24ab4220355f_40 (e : Evidence) (i : Position) :
    review check_24ab4220355f_40 e i = .listed ↔
    e.applies check_24ab4220355f_40 i (words check_24ab4220355f_40 i) = .yes ∧
    e.fact check_24ab4220355f_40 i (words check_24ab4220355f_40 i) = .yes :=
  positive_iff check_24ab4220355f_40 e i
example : tests check_24ab4220355f_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
