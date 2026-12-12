import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十二条（节选）　引导、鼓励村（居）民通过栽植果蔬、花木等开展庭院绿化，通过在水旁、路旁、村旁、宅旁植树开展村庄绿化，利用荒地、废弃地、边角地等规划建设村庄公园和公共绿地。
政策表述与事项
-/
def check_1b4b68a579c9_22 : Rule := ⟨"", [.guide, .encourage], .none, "村（居）民通过栽植果蔬、花木等开展庭院绿化，通过在水旁、路旁、村旁、宅旁植树开展村庄绿化，利用荒地、废弃地、边角地等规划建设村庄公园和公共绿地"⟩
theorem rule_1b4b68a579c9_22 (e : Evidence) (cs : List Claim) :
    review check_1b4b68a579c9_22 e cs = .matchesText ↔ applies check_1b4b68a579c9_22 e cs :=
  matches_iff check_1b4b68a579c9_22 e cs
example : tests check_1b4b68a579c9_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第六条（节选）　鼓励和支持城市供水领域的科学研究和技术开发，引进和推广先进技术设备，提高城市供水的现代化水平。
政策表述与事项
-/
def check_7c72b167ed04_6 : Rule := ⟨"", [.encourage, .support], .none, "城市供水领域的科学研究和技术开发，引进和推广先进技术设备，提高城市供水的现代化水平"⟩
theorem rule_7c72b167ed04_6 (e : Evidence) (cs : List Claim) :
    review check_7c72b167ed04_6 e cs = .matchesText ↔ applies check_7c72b167ed04_6 e cs :=
  matches_iff check_7c72b167ed04_6 e cs
example : tests check_7c72b167ed04_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第九条（节选）　鼓励居民自行安装智能烟雾报警等装置，配备必要的灭火和疏散逃生器材。
政策表述与事项
-/
def check_2fd8bc6eea64_9 : Rule := ⟨"", [.encourage], .none, "居民自行安装智能烟雾报警等装置，配备必要的灭火和疏散逃生器材"⟩
theorem rule_2fd8bc6eea64_9 (e : Evidence) (cs : List Claim) :
    review check_2fd8bc6eea64_9 e cs = .matchesText ↔ applies check_2fd8bc6eea64_9 e cs :=
  matches_iff check_2fd8bc6eea64_9 e cs
example : tests check_2fd8bc6eea64_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第四条（节选）　倡导采用鲜花祭拜、植树绿化、踏青遥祭、撰写祭文、家庭追思、网络祭奠等方式文明祭祀。
政策表述与事项
-/
def check_4dbe3a627dbe_4 : Rule := ⟨"", [.advocate], .none, "采用鲜花祭拜、植树绿化、踏青遥祭、撰写祭文、家庭追思、网络祭奠等方式文明祭祀"⟩
theorem rule_4dbe3a627dbe_4 (e : Evidence) (cs : List Claim) :
    review check_4dbe3a627dbe_4 e cs = .matchesText ↔ applies check_4dbe3a627dbe_4 e cs :=
  matches_iff check_4dbe3a627dbe_4 e cs
example : tests check_4dbe3a627dbe_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十九条（节选）　鼓励公民采取合法、适当的方式，在力所能及的范围内实施见义勇为行为。
政策表述与事项
-/
def check_bc323a212755_19 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式，在力所能及的范围内实施见义勇为行为"⟩
theorem rule_bc323a212755_19 (e : Evidence) (cs : List Claim) :
    review check_bc323a212755_19 e cs = .matchesText ↔ applies check_bc323a212755_19 e cs :=
  matches_iff check_bc323a212755_19 e cs
example : tests check_bc323a212755_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十一条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_bc323a212755_21 : Rule := ⟨"", [.encourage, .support], .none, "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_bc323a212755_21 (e : Evidence) (cs : List Claim) :
    review check_bc323a212755_21 e cs = .matchesText ↔ applies check_bc323a212755_21 e cs :=
  matches_iff check_bc323a212755_21 e cs
example : tests check_bc323a212755_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第六条（节选）　鼓励通过捐赠等方式依法设立杨靖宇将军殉国地保护基金，专门用于杨靖宇将军殉国地保护。
政策表述与事项
-/
def check_a37af1cb31b6_6 : Rule := ⟨"", [.encourage], .none, "通过捐赠等方式依法设立杨靖宇将军殉国地保护基金，专门用于杨靖宇将军殉国地保护"⟩
theorem rule_a37af1cb31b6_6 (e : Evidence) (cs : List Claim) :
    review check_a37af1cb31b6_6 e cs = .matchesText ↔ applies check_a37af1cb31b6_6 e cs :=
  matches_iff check_a37af1cb31b6_6 e cs
example : tests check_a37af1cb31b6_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第二十一条（节选）　鼓励教育研究机构、文史研究机构和民间组织通过出版书籍、拍摄影视作品等形式，再现东北抗联精神。
政策表述与事项
-/
def check_a37af1cb31b6_21 : Rule := ⟨"", [.encourage], .none, "教育研究机构、文史研究机构和民间组织通过出版书籍、拍摄影视作品等形式，再现东北抗联精神"⟩
theorem rule_a37af1cb31b6_21 (e : Evidence) (cs : List Claim) :
    review check_a37af1cb31b6_21 e cs = .matchesText ↔ applies check_a37af1cb31b6_21 e cs :=
  matches_iff check_a37af1cb31b6_21 e cs
example : tests check_a37af1cb31b6_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十八条（节选）　鼓励消费者使用节能、节水、再生产品，减少一次性产品的使用，加快形成简约适度、绿色低碳、文明健康的消费模式，减少使用浪费资源、污染环境的产品。
政策表述与事项
-/
def check_5aec7c0eed10_28 : Rule := ⟨"", [.encourage], .none, "消费者使用节能、节水、再生产品，减少一次性产品的使用，加快形成简约适度、绿色低碳、文明健康的消费模式，减少使用浪费资源、污染环境的产品"⟩
theorem rule_5aec7c0eed10_28 (e : Evidence) (cs : List Claim) :
    review check_5aec7c0eed10_28 e cs = .matchesText ↔ applies check_5aec7c0eed10_28 e cs :=
  matches_iff check_5aec7c0eed10_28 e cs
example : tests check_5aec7c0eed10_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十九条（节选）　鼓励村民委员会、城市居民委员会等基层自治组织和志愿者组织开展以《白山市市民文明公约》《白山市市民行为规范》为主要内容的宣传教育活动，积极培育和践行社会主义核心价值观。
政策表述与事项
-/
def check_5aec7c0eed10_29 : Rule := ⟨"", [.encourage], .none, "村民委员会、城市居民委员会等基层自治组织和志愿者组织开展以《白山市市民文明公约》《白山市市民行为规范》为主要内容的宣传教育活动，积极培育和践行社会主义核心价值观"⟩
theorem rule_5aec7c0eed10_29 (e : Evidence) (cs : List Claim) :
    review check_5aec7c0eed10_29 e cs = .matchesText ↔ applies check_5aec7c0eed10_29 e cs :=
  matches_iff check_5aec7c0eed10_29 e cs
example : tests check_5aec7c0eed10_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十六条（节选）　鼓励企业事业单位、高等院校、科研机构、社会团体和民间组织等参与生态文明建设相关的科学研究和科技创新，加快科技成果转化。
政策表述与事项
-/
def check_5aec7c0eed10_36 : Rule := ⟨"", [.encourage], .none, "企业事业单位、高等院校、科研机构、社会团体和民间组织等参与生态文明建设相关的科学研究和科技创新，加快科技成果转化"⟩
theorem rule_5aec7c0eed10_36 (e : Evidence) (cs : List Claim) :
    review check_5aec7c0eed10_36 e cs = .matchesText ↔ applies check_5aec7c0eed10_36 e cs :=
  matches_iff check_5aec7c0eed10_36 e cs
example : tests check_5aec7c0eed10_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第六条（节选）　鼓励通过捐赠等方式依法设立石人血泪山文物保护基金，专门用于石人血泪山文物保护。
政策表述与事项
-/
def check_97fb5d52596e_6 : Rule := ⟨"", [.encourage], .none, "通过捐赠等方式依法设立石人血泪山文物保护基金，专门用于石人血泪山文物保护"⟩
theorem rule_97fb5d52596e_6 (e : Evidence) (cs : List Claim) :
    review check_97fb5d52596e_6 e cs = .matchesText ↔ applies check_97fb5d52596e_6 e cs :=
  matches_iff check_97fb5d52596e_6 e cs
example : tests check_97fb5d52596e_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第二十二条（节选）　鼓励教育研究机构、文史研究机构和民间组织，通过出版书籍、拍摄影视作品等形式，弘扬民族精神，再现中国共产党领导矿工反日斗争史。
政策表述与事项
-/
def check_97fb5d52596e_22 : Rule := ⟨"", [.encourage], .none, "教育研究机构、文史研究机构和民间组织，通过出版书籍、拍摄影视作品等形式，弘扬民族精神，再现中国共产党领导矿工反日斗争史"⟩
theorem rule_97fb5d52596e_22 (e : Evidence) (cs : List Claim) :
    review check_97fb5d52596e_22 e cs = .matchesText ↔ applies check_97fb5d52596e_22 e cs :=
  matches_iff check_97fb5d52596e_22 e cs
example : tests check_97fb5d52596e_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第十一条（节选）　鼓励餐厨垃圾收运、处理单位利用网络、手机等电子终端系统，开展餐厨垃圾收运、处理信息的记录、核算、管理。
政策表述与事项
-/
def check_807655db570e_11 : Rule := ⟨"", [.encourage], .none, "餐厨垃圾收运、处理单位利用网络、手机等电子终端系统，开展餐厨垃圾收运、处理信息的记录、核算、管理"⟩
theorem rule_807655db570e_11 (e : Evidence) (cs : List Claim) :
    review check_807655db570e_11 e cs = .matchesText ↔ applies check_807655db570e_11 e cs :=
  matches_iff check_807655db570e_11 e cs
example : tests check_807655db570e_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第十四条（节选）　鼓励餐厨垃圾处理单位将餐厨垃圾处理场所建设成生态环境保护教育基地，向社会各界免费开放。
政策表述与事项
-/
def check_807655db570e_14 : Rule := ⟨"", [.encourage], .none, "餐厨垃圾处理单位将餐厨垃圾处理场所建设成生态环境保护教育基地，向社会各界免费开放"⟩
theorem rule_807655db570e_14 (e : Evidence) (cs : List Claim) :
    review check_807655db570e_14 e cs = .matchesText ↔ applies check_807655db570e_14 e cs :=
  matches_iff check_807655db570e_14 e cs
example : tests check_807655db570e_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
