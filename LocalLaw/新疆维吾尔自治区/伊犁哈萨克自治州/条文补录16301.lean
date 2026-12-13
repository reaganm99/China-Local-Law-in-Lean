import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十三条（节选）　旅游经营者在经营活动中，应当遵守下列规定：（一）执行国家有关安全、卫生、边境管理等法律、法规规定，健全相关管理制度；（二）公开服务项目、标准和价格，不得进行虚假宣传；
按引导语核对前两项的归属
-/
def check_9fa4ed44f19b_53 : Rule :=
  ⟨"旅游经营者在经营活动中，应当遵守下列规定", .member, "执行国家有关安全、卫生、边境管理等法律、法规规定，健全相关管理制度", "公开服务项目、标准和价格，不得进行虚假宣传"⟩
theorem rule_9fa4ed44f19b_53 (e : Evidence) (i : Position) :
    review check_9fa4ed44f19b_53 e i = .listed ↔
    e.applies check_9fa4ed44f19b_53 i (words check_9fa4ed44f19b_53 i) = .yes ∧
    e.fact check_9fa4ed44f19b_53 i (words check_9fa4ed44f19b_53 i) = .yes :=
  positive_iff check_9fa4ed44f19b_53 e i
example : tests check_9fa4ed44f19b_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十二条（节选）　禁止实施下列行为：（一）擅自改变绿地用途；（二）擅自在绿地内建设建筑物、构筑物；
按引导语核对前两项禁止事项
-/
def check_8b92641bdabe_32 : Rule :=
  ⟨"禁止实施下列行为", .ban, "擅自改变绿地用途", "擅自在绿地内建设建筑物、构筑物"⟩
theorem rule_8b92641bdabe_32 (e : Evidence) (i : Position) :
    review check_8b92641bdabe_32 e i = .prohibited ↔
    e.applies check_8b92641bdabe_32 i (words check_8b92641bdabe_32 i) = .yes ∧
    e.fact check_8b92641bdabe_32 i (words check_8b92641bdabe_32 i) = .yes :=
  positive_iff check_8b92641bdabe_32 e i
example : tests check_8b92641bdabe_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第二条（节选）　本条例所称的野生果林资源是指在自治州区域的原生地天然生长，连片分布并具有重要经济、科学研究、文化、生物多样性价值的各类濒危、稀有、珍贵果树资源及其种、根、皮、茎、花、果等，包括：（一）纳入《国家重点保护野生植物名录》《新疆维吾尔自治区重点保护野生植物名录》的果树物种；（二）未纳入国家、自治区重点保护野生植物名录，但经自治州人民政府确定需要特别保护并公布的其他野生果树物种；
按引导语核对前两项的归属
-/
def check_11aac358acc0_2 : Rule :=
  ⟨"本条例所称的野生果林资源是指在自治州区域的原生地天然生长，连片分布并具有重要经济、科学研究、文化、生物多样性价值的各类濒危、稀有、珍贵果树资源及其种、根、皮、茎、花、果等，包括", .member, "纳入《国家重点保护野生植物名录》《新疆维吾尔自治区重点保护野生植物名录》的果树物种", "未纳入国家、自治区重点保护野生植物名录，但经自治州人民政府确定需要特别保护并公布的其他野生果树物种"⟩
theorem rule_11aac358acc0_2 (e : Evidence) (i : Position) :
    review check_11aac358acc0_2 e i = .listed ↔
    e.applies check_11aac358acc0_2 i (words check_11aac358acc0_2 i) = .yes ∧
    e.fact check_11aac358acc0_2 i (words check_11aac358acc0_2 i) = .yes :=
  positive_iff check_11aac358acc0_2 e i
example : tests check_11aac358acc0_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
