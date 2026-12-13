import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第十一条（节选）　禁止在下列区域、位置设置户外广告：（一）国家机关、文物保护单位、风景名胜区等的建筑控制地带；（二）交通信号设施、交通指路牌、交通标志牌、交通执勤岗设施、道路隔离栏、人行天桥护栏、高架轨道隔声窗（墙）、道路及桥梁防撞墙与隔声窗（墙）；
按共同前提逐项核对前两项归属
-/
def check_25818a237a10_11 : Rule :=
  ⟨"禁止在下列区域、位置设置户外广告", .member, "国家机关、文物保护单位、风景名胜区等的建筑控制地带", "交通信号设施、交通指路牌、交通标志牌、交通执勤岗设施、道路隔离栏、人行天桥护栏、高架轨道隔声窗（墙）、道路及桥梁防撞墙与隔声窗（墙）"⟩
theorem rule_25818a237a10_11 (e : Evidence) (i : Position) :
    review check_25818a237a10_11 e i = .listed ↔
    e.applies check_25818a237a10_11 i (words check_25818a237a10_11 i) = .yes ∧
    e.fact check_25818a237a10_11 i (words check_25818a237a10_11 i) = .yes :=
  positive_iff check_25818a237a10_11 e i
example : tests check_25818a237a10_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第十二条（节选）　不得设置户外广告设施的情形：（一）利用市政公用、电力、通信、燃气、消防安全或者无障碍等公用设施，妨碍其正常使用的；（二）利用行道树、绿化隔离带、绿篱等绿化设施，严重影响绿化景观的；
按共同前提逐项核对前两项归属
-/
def check_25818a237a10_12 : Rule :=
  ⟨"不得设置户外广告设施的情形", .member, "利用市政公用、电力、通信、燃气、消防安全或者无障碍等公用设施，妨碍其正常使用的", "利用行道树、绿化隔离带、绿篱等绿化设施，严重影响绿化景观的"⟩
theorem rule_25818a237a10_12 (e : Evidence) (i : Position) :
    review check_25818a237a10_12 e i = .listed ↔
    e.applies check_25818a237a10_12 i (words check_25818a237a10_12 i) = .yes ∧
    e.fact check_25818a237a10_12 i (words check_25818a237a10_12 i) = .yes :=
  positive_iff check_25818a237a10_12 e i
example : tests check_25818a237a10_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
