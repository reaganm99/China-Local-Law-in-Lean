import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十条（节选）　公民应当和睦友爱，自觉遵守下列社区文明行为规范：（一）不在社区生活区域内饲养家禽、家畜；（二）房屋装修按照规定时间文明施工，避免噪声、粉尘和污水等对社区环境和他人正常生活的影响；
按共同前提逐项核对前两项归属
-/
def check_f2c5ccbe066d_20 : Rule :=
  ⟨"公民应当和睦友爱，自觉遵守下列社区文明行为规范", .member, "不在社区生活区域内饲养家禽、家畜", "房屋装修按照规定时间文明施工，避免噪声、粉尘和污水等对社区环境和他人正常生活的影响"⟩
theorem rule_f2c5ccbe066d_20 (e : Evidence) (i : Position) :
    review check_f2c5ccbe066d_20 e i = .listed ↔
    e.applies check_f2c5ccbe066d_20 i (words check_f2c5ccbe066d_20 i) = .yes ∧
    e.fact check_f2c5ccbe066d_20 i (words check_f2c5ccbe066d_20 i) = .yes :=
  positive_iff check_f2c5ccbe066d_20 e i
example : tests check_f2c5ccbe066d_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十四条（节选）　在公共交通方面，重点治理下列影响公共交通的不文明行为：（一）翻越道路隔离设施；（二）在盲道、人行通道等非车辆停放场地停放车辆；
按共同前提逐项核对前两项归属
-/
def check_f2c5ccbe066d_34 : Rule :=
  ⟨"在公共交通方面，重点治理下列影响公共交通的不文明行为", .member, "翻越道路隔离设施", "在盲道、人行通道等非车辆停放场地停放车辆"⟩
theorem rule_f2c5ccbe066d_34 (e : Evidence) (i : Position) :
    review check_f2c5ccbe066d_34 e i = .listed ↔
    e.applies check_f2c5ccbe066d_34 i (words check_f2c5ccbe066d_34 i) = .yes ∧
    e.fact check_f2c5ccbe066d_34 i (words check_f2c5ccbe066d_34 i) = .yes :=
  positive_iff check_f2c5ccbe066d_34 e i
example : tests check_f2c5ccbe066d_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
