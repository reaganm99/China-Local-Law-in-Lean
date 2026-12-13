import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十一条（节选）　供热企业的经营服务活动，应当遵守下列规定：（一）在供热期前一个月内进行供热系统充水、试压、排气、试运行等工作，并在供热范围内公告；（二）在供热期安全、按时、稳定、保质供热；
按引导语核对前两项义务
-/
def check_787e04958ef7_21 : Rule :=
  ⟨"供热企业的经营服务活动，应当遵守下列规定", .must, "在供热期前一个月内进行供热系统充水、试压、排气、试运行等工作，并在供热范围内公告", "在供热期安全、按时、稳定、保质供热"⟩
theorem rule_787e04958ef7_21 (e : Evidence) (i : Position) :
    review check_787e04958ef7_21 e i = .fulfilled ↔
    e.applies check_787e04958ef7_21 i (words check_787e04958ef7_21 i) = .yes ∧
    e.fact check_787e04958ef7_21 i (words check_787e04958ef7_21 i) = .yes :=
  positive_iff check_787e04958ef7_21 e i
example : tests check_787e04958ef7_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十二条（节选）　瓶装燃气经营者应当遵守下列规定：（一）实行实名制销售和管理，并向用户发放供气使用凭证；（二）落实扫码领瓶、凭单配送和随瓶入户检查工作；
按引导语核对前两项义务
-/
def check_3751c6989b44_12 : Rule :=
  ⟨"瓶装燃气经营者应当遵守下列规定", .must, "实行实名制销售和管理，并向用户发放供气使用凭证", "落实扫码领瓶、凭单配送和随瓶入户检查工作"⟩
theorem rule_3751c6989b44_12 (e : Evidence) (i : Position) :
    review check_3751c6989b44_12 e i = .fulfilled ↔
    e.applies check_3751c6989b44_12 i (words check_3751c6989b44_12 i) = .yes ∧
    e.fact check_3751c6989b44_12 i (words check_3751c6989b44_12 i) = .yes :=
  positive_iff check_3751c6989b44_12 e i
example : tests check_3751c6989b44_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十八条（节选）　燃气用户应当遵守用气规则，履行安全使用义务，不得实施下列行为：（一）同一用气场所使用两种及以上气源；（二）擅自改变燃气气瓶检验标志、漆色以及自行处理燃气气瓶残液；
按引导语核对前两项的归属
-/
def check_3751c6989b44_18 : Rule :=
  ⟨"燃气用户应当遵守用气规则，履行安全使用义务，不得实施下列行为", .member, "同一用气场所使用两种及以上气源", "擅自改变燃气气瓶检验标志、漆色以及自行处理燃气气瓶残液"⟩
theorem rule_3751c6989b44_18 (e : Evidence) (i : Position) :
    review check_3751c6989b44_18 e i = .listed ↔
    e.applies check_3751c6989b44_18 i (words check_3751c6989b44_18 i) = .yes ∧
    e.fact check_3751c6989b44_18 i (words check_3751c6989b44_18 i) = .yes :=
  positive_iff check_3751c6989b44_18 e i
example : tests check_3751c6989b44_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
