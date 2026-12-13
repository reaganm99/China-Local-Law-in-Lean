import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第十条（节选）　遵守下列市场活动文明行为规范：（一）遵循诚信原则，自觉履行法定义务和约定义务，践行承诺；（二）重视商业信誉，保守商业秘密，不泄露他人隐私，不滥用他人个人信息；
按共同前提逐项核对前两项归属
-/
def check_dbdef0fec394_10 : Rule :=
  ⟨"遵守下列市场活动文明行为规范", .member, "遵循诚信原则，自觉履行法定义务和约定义务，践行承诺", "重视商业信誉，保守商业秘密，不泄露他人隐私，不滥用他人个人信息"⟩
theorem rule_dbdef0fec394_10 (e : Evidence) (i : Position) :
    review check_dbdef0fec394_10 e i = .listed ↔
    e.applies check_dbdef0fec394_10 i (words check_dbdef0fec394_10 i) = .yes ∧
    e.fact check_dbdef0fec394_10 i (words check_dbdef0fec394_10 i) = .yes :=
  positive_iff check_dbdef0fec394_10 e i
example : tests check_dbdef0fec394_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
