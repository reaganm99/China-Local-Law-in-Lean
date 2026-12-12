import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文节选
第十一条（节选）　鼓励行业协会、动物保护组织和个人依法设立收容救助场所，收容流浪、被放弃饲养的犬只。
政策表述与事项
-/
def check_b2a8e073894f_11 : Rule := ⟨"", [.encourage], .none, "行业协会、动物保护组织和个人依法设立收容救助场所，收容流浪、被放弃饲养的犬只"⟩
theorem rule_b2a8e073894f_11 (e : Evidence) (cs : List Claim) :
    review check_b2a8e073894f_11 e cs = .matchesText ↔ applies check_b2a8e073894f_11 e cs :=
  matches_iff check_b2a8e073894f_11 e cs
example : tests check_b2a8e073894f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十二条（节选）　鼓励相邻小区以及周边地区联动改造，共建共享各类配套设施、公共活动空间。
政策表述与事项
-/
def check_dc5044daa8a9_22 : Rule := ⟨"", [.encourage], .none, "相邻小区以及周边地区联动改造，共建共享各类配套设施、公共活动空间"⟩
theorem rule_dc5044daa8a9_22 (e : Evidence) (cs : List Claim) :
    review check_dc5044daa8a9_22 e cs = .matchesText ↔ applies check_dc5044daa8a9_22 e cs :=
  matches_iff check_dc5044daa8a9_22 e cs
example : tests check_dc5044daa8a9_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十八条（节选）　鼓励生产、销售企业通过以旧换新、折价回购等方式，加快淘汰不符合国家标准的在用电动车。
政策表述与事项
-/
def check_b8255bb92e67_28 : Rule := ⟨"", [.encourage], .none, "生产、销售企业通过以旧换新、折价回购等方式，加快淘汰不符合国家标准的在用电动车"⟩
theorem rule_b8255bb92e67_28 (e : Evidence) (cs : List Claim) :
    review check_b8255bb92e67_28 e cs = .matchesText ↔ applies check_b8255bb92e67_28 e cs :=
  matches_iff check_b8255bb92e67_28 e cs
example : tests check_b8255bb92e67_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十九条（节选）　鼓励电动自行车以及实行临时通行标志管理的车辆所有人购买第三者责任险、人身意外伤害险和财产损失险，安装防盗电子芯片。
政策表述与事项
-/
def check_b8255bb92e67_29 : Rule := ⟨"", [.encourage], .none, "电动自行车以及实行临时通行标志管理的车辆所有人购买第三者责任险、人身意外伤害险和财产损失险，安装防盗电子芯片"⟩
theorem rule_b8255bb92e67_29 (e : Evidence) (cs : List Claim) :
    review check_b8255bb92e67_29 e cs = .matchesText ↔ applies check_b8255bb92e67_29 e cs :=
  matches_iff check_b8255bb92e67_29 e cs
example : tests check_b8255bb92e67_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第二十九条（节选）　鼓励和引导居（村）民委员会、业主委员会等制定文明行为公约，动员居（村）民参与文明行为促进工作。
政策表述与事项
-/
def check_d3719e2a9378_29 : Rule := ⟨"", [.encourage, .guide], .none, "居（村）民委员会、业主委员会等制定文明行为公约，动员居（村）民参与文明行为促进工作"⟩
theorem rule_d3719e2a9378_29 (e : Evidence) (cs : List Claim) :
    review check_d3719e2a9378_29 e cs = .matchesText ↔ applies check_d3719e2a9378_29 e cs :=
  matches_iff check_d3719e2a9378_29 e cs
example : tests check_d3719e2a9378_29 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第六条（节选）　鼓励利用移动互联网、物联网和云计算等新型信息技术建设智慧物业管理平台，发展智慧物业。
政策表述与事项
-/
def check_5bcb7bb5ae93_6 : Rule := ⟨"", [.encourage], .none, "利用移动互联网、物联网和云计算等新型信息技术建设智慧物业管理平台，发展智慧物业"⟩
theorem rule_5bcb7bb5ae93_6 (e : Evidence) (cs : List Claim) :
    review check_5bcb7bb5ae93_6 e cs = .matchesText ↔ applies check_5bcb7bb5ae93_6 e cs :=
  matches_iff check_5bcb7bb5ae93_6 e cs
example : tests check_5bcb7bb5ae93_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
