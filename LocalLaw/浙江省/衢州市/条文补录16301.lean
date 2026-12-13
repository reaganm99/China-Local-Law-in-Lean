import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十一条（节选）　村庄规划应当包含下列主要内容：（一）近、远期村庄发展目标，建设用地规模和各项约束性指标；（二）村域生态、生产、生活融合的空间发展格局，生态保护、产业发展、村庄建设的主要区域和村庄整体景观风貌特征；
按引导语核对前两项的归属
-/
def check_b7005fb61a04_11 : Rule :=
  ⟨"村庄规划应当包含下列主要内容", .member, "近、远期村庄发展目标，建设用地规模和各项约束性指标", "村域生态、生产、生活融合的空间发展格局，生态保护、产业发展、村庄建设的主要区域和村庄整体景观风貌特征"⟩
theorem rule_b7005fb61a04_11 (e : Evidence) (i : Position) :
    review check_b7005fb61a04_11 e i = .listed ↔
    e.applies check_b7005fb61a04_11 i (words check_b7005fb61a04_11 i) = .yes ∧
    e.fact check_b7005fb61a04_11 i (words check_b7005fb61a04_11 i) = .yes :=
  positive_iff check_b7005fb61a04_11 e i
example : tests check_b7005fb61a04_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第四十五条（节选）　本条例中下列用语的含义：（一）居家养老服务设施，是指为居家老年人提供养老服务的房屋或者场地及其附属设施，包括乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心等。（二）居家养老服务机构，是指经依法登记，从事居家养老服务的组织。
按引导语核对前两项的归属
-/
def check_e7d352b9b692_45 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务设施，是指为居家老年人提供养老服务的房屋或者场地及其附属设施，包括乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心等", "居家养老服务机构，是指经依法登记，从事居家养老服务的组织"⟩
theorem rule_e7d352b9b692_45 (e : Evidence) (i : Position) :
    review check_e7d352b9b692_45 e i = .listed ↔
    e.applies check_e7d352b9b692_45 i (words check_e7d352b9b692_45 i) = .yes ∧
    e.fact check_e7d352b9b692_45 i (words check_e7d352b9b692_45 i) = .yes :=
  positive_iff check_e7d352b9b692_45 e i
example : tests check_e7d352b9b692_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十二条（节选）　鼓励下列文明行为：（一）见义勇为；（二）扶老、救孤、助残、济困、赈灾、助学和关爱特殊群体等活动；
按引导语核对前两项的归属
-/
def check_96feec3a0e45_22 : Rule :=
  ⟨"鼓励下列文明行为", .member, "见义勇为", "扶老、救孤、助残、济困、赈灾、助学和关爱特殊群体等活动"⟩
theorem rule_96feec3a0e45_22 (e : Evidence) (i : Position) :
    review check_96feec3a0e45_22 e i = .listed ↔
    e.applies check_96feec3a0e45_22 i (words check_96feec3a0e45_22 i) = .yes ∧
    e.fact check_96feec3a0e45_22 i (words check_96feec3a0e45_22 i) = .yes :=
  positive_iff check_96feec3a0e45_22 e i
example : tests check_96feec3a0e45_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三十一条（节选）　物业服务人应当按照物业服务合同的约定提供相应的服务，并遵守下列规定：（一）符合国家、省和本市规定的技术标准、规范；（二）及时向业主、非业主使用人告知安全合理使用物业的注意事项；
按引导语核对前两项的归属
-/
def check_40bd46e35bce_31 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定提供相应的服务，并遵守下列规定", .member, "符合国家、省和本市规定的技术标准、规范", "及时向业主、非业主使用人告知安全合理使用物业的注意事项"⟩
theorem rule_40bd46e35bce_31 (e : Evidence) (i : Position) :
    review check_40bd46e35bce_31 e i = .listed ↔
    e.applies check_40bd46e35bce_31 i (words check_40bd46e35bce_31 i) = .yes ∧
    e.fact check_40bd46e35bce_31 i (words check_40bd46e35bce_31 i) = .yes :=
  positive_iff check_40bd46e35bce_31 e i
example : tests check_40bd46e35bce_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
