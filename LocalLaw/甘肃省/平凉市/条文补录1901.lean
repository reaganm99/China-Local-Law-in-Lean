import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第三十二条（节选）　鼓励结合古镇古村落、古民居保护，挖掘提炼古树名木自然生态和历史人文价值，建设古树名木公园和保护小区，开展自然、历史教育体验活动。
政策表述与事项
-/
def check_a498fa4a2b5b_32 : Rule := ⟨"", [.encourage], .none, "结合古镇古村落、古民居保护，挖掘提炼古树名木自然生态和历史人文价值，建设古树名木公园和保护小区，开展自然、历史教育体验活动"⟩
theorem rule_a498fa4a2b5b_32 (e : Evidence) (cs : List Claim) :
    review check_a498fa4a2b5b_32 e cs = .matchesText ↔ applies check_a498fa4a2b5b_32 e cs :=
  matches_iff check_a498fa4a2b5b_32 e cs
example : tests check_a498fa4a2b5b_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第八条（节选）　鼓励、支持、引导企业事业单位和其他生产经营者推广和应用扬尘污染防治新技术、新工艺、新设备。
政策表述与事项
-/
def check_73e2ce57868f_8 : Rule := ⟨"", [.encourage, .support, .guide], .none, "企业事业单位和其他生产经营者推广和应用扬尘污染防治新技术、新工艺、新设备"⟩
theorem rule_73e2ce57868f_8 (e : Evidence) (cs : List Claim) :
    review check_73e2ce57868f_8 e cs = .matchesText ↔ applies check_73e2ce57868f_8 e cs :=
  matches_iff check_73e2ce57868f_8 e cs
example : tests check_73e2ce57868f_8 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第十九条（节选）　倡导鼓励公民为保护国家利益、公共利益和他人的人身、财产安全实施见义勇为行为，保护和奖励见义勇为人员。
政策表述与事项
-/
def check_b9227ab85a19_19 : Rule := ⟨"", [.advocate, .encourage], .none, "公民为保护国家利益、公共利益和他人的人身、财产安全实施见义勇为行为，保护和奖励见义勇为人员"⟩
theorem rule_b9227ab85a19_19 (e : Evidence) (cs : List Claim) :
    review check_b9227ab85a19_19 e cs = .matchesText ↔ applies check_b9227ab85a19_19 e cs :=
  matches_iff check_b9227ab85a19_19 e cs
example : tests check_b9227ab85a19_19 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十条（节选）　倡导鼓励单位和个人开展拥军优属、崇尚英烈等活动，积极参与扶贫济困、助学助残、救孤扶孤等慈善活动。
政策表述与事项
-/
def check_b9227ab85a19_20 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人开展拥军优属、崇尚英烈等活动，积极参与扶贫济困、助学助残、救孤扶孤等慈善活动"⟩
theorem rule_b9227ab85a19_20 (e : Evidence) (cs : List Claim) :
    review check_b9227ab85a19_20 e cs = .matchesText ↔ applies check_b9227ab85a19_20 e cs :=
  matches_iff check_b9227ab85a19_20 e cs
example : tests check_b9227ab85a19_20 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十一条（节选）　倡导鼓励单位和个人积极参与志愿服务活动，建立志愿服务组织，拓宽志愿服务领域，创新志愿服务方式。
政策表述与事项
-/
def check_b9227ab85a19_21 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人积极参与志愿服务活动，建立志愿服务组织，拓宽志愿服务领域，创新志愿服务方式"⟩
theorem rule_b9227ab85a19_21 (e : Evidence) (cs : List Claim) :
    review check_b9227ab85a19_21 e cs = .matchesText ↔ applies check_b9227ab85a19_21 e cs :=
  matches_iff check_b9227ab85a19_21 e cs
example : tests check_b9227ab85a19_21 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第二十五条（节选）　支持小区居民通过业主大会制定住宅小区停车管理规约，对车辆停放管理进行约定，实现住宅小区停车自我管理。
政策表述与事项
-/
def check_32af51031136_25 : Rule := ⟨"", [.support], .none, "小区居民通过业主大会制定住宅小区停车管理规约，对车辆停放管理进行约定，实现住宅小区停车自我管理"⟩
theorem rule_32af51031136_25 (e : Evidence) (cs : List Claim) :
    review check_32af51031136_25 e cs = .matchesText ↔ applies check_32af51031136_25 e cs :=
  matches_iff check_32af51031136_25 e cs
example : tests check_32af51031136_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第三十八条（节选）　支持和引导停车行业协会发挥服务、自律、协调和监督作用，推动行业规范化管理和有序发展。
政策表述与事项
-/
def check_32af51031136_38 : Rule := ⟨"", [.support, .guide], .none, "停车行业协会发挥服务、自律、协调和监督作用，推动行业规范化管理和有序发展"⟩
theorem rule_32af51031136_38 (e : Evidence) (cs : List Claim) :
    review check_32af51031136_38 e cs = .matchesText ↔ applies check_32af51031136_38 e cs :=
  matches_iff check_32af51031136_38 e cs
example : tests check_32af51031136_38 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第十七条（节选）　鼓励物业服务人加入物业管理行业协会，开展业务培训，加强行业自律，促进诚信经营，提高物业服务标准化水平。
政策表述与事项
-/
def check_a9ee6ca36ba4_17 : Rule := ⟨"", [.encourage], .none, "物业服务人加入物业管理行业协会，开展业务培训，加强行业自律，促进诚信经营，提高物业服务标准化水平"⟩
theorem rule_a9ee6ca36ba4_17 (e : Evidence) (cs : List Claim) :
    review check_a9ee6ca36ba4_17 e cs = .matchesText ↔ applies check_a9ee6ca36ba4_17 e cs :=
  matches_iff check_a9ee6ca36ba4_17 e cs
example : tests check_a9ee6ca36ba4_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
