import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十一条（节选）　基础信息主要包括下列内容：（一）自然人身份识别信息和职业信息；（二）法人和非法人组织的登记注册基本情况，法定代表人或者负责人、实际控制人、董事、监事以及其他主要经营管理者基本情况的信息；
列举前两项归类核对
-/
def check_7d8aeb5944ad_11 : Rule :=
  ⟨"基础信息主要包括下列内容", .member, "自然人身份识别信息和职业信息", "法人和非法人组织的登记注册基本情况，法定代表人或者负责人、实际控制人、董事、监事以及其他主要经营管理者基本情况的信息"⟩
theorem rule_7d8aeb5944ad_11 (e : Evidence) (i : Position) :
    review check_7d8aeb5944ad_11 e i = .listed ↔
    e.applies check_7d8aeb5944ad_11 i (words check_7d8aeb5944ad_11 i) = .yes ∧
    e.fact check_7d8aeb5944ad_11 i (words check_7d8aeb5944ad_11 i) = .yes :=
  positive_iff check_7d8aeb5944ad_11 e i
example : tests check_7d8aeb5944ad_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十二条（节选）　守信信息主要包括下列内容：（一）获得市级以上的荣誉称号、表彰、奖励等信息；（二）参加志愿服务、慈善捐赠、扶贫脱困、救灾抢险、见义勇为等表现突出的信息；
列举前两项归类核对
-/
def check_7d8aeb5944ad_12 : Rule :=
  ⟨"守信信息主要包括下列内容", .member, "获得市级以上的荣誉称号、表彰、奖励等信息", "参加志愿服务、慈善捐赠、扶贫脱困、救灾抢险、见义勇为等表现突出的信息"⟩
theorem rule_7d8aeb5944ad_12 (e : Evidence) (i : Position) :
    review check_7d8aeb5944ad_12 e i = .listed ↔
    e.applies check_7d8aeb5944ad_12 i (words check_7d8aeb5944ad_12 i) = .yes ∧
    e.fact check_7d8aeb5944ad_12 i (words check_7d8aeb5944ad_12 i) = .yes :=
  positive_iff check_7d8aeb5944ad_12 e i
example : tests check_7d8aeb5944ad_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
