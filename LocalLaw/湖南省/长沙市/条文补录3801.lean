import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第四条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的指导思想和立法原则。
原则适用核对
-/
def check_d3f3ca786257_4 : Rule := ⟨"制定地方性法规", none, .principle, "《中华人民共和国立法法》确定的指导思想和立法原则",
    "《中华人民共和国立法法》确定的指导思想和立法原则", [], none⟩
theorem rule_d3f3ca786257_4 (e : Evidence) :
    review check_d3f3ca786257_4 e = .unmet ↔ gap check_d3f3ca786257_4 e :=
  gap_iff check_d3f3ca786257_4 e
example : tests check_d3f3ca786257_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第三条（节选）　养犬管理应当遵循政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则适用核对
-/
def check_ec363f4c69fb_3 : Rule := ⟨"养犬管理", none, .principle, "政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则",
    "政府监管、养犬人自律、基层组织参与和社会公众监督相结合的原则", [], none⟩
theorem rule_ec363f4c69fb_3 (e : Evidence) :
    review check_ec363f4c69fb_3 e = .unmet ↔ gap check_ec363f4c69fb_3 e :=
  gap_iff check_ec363f4c69fb_3 e
example : tests check_ec363f4c69fb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十四条（节选）　新建或者改建的建筑物的高度、体量、形式、色彩、用途等，应当符合历史文化名城保护专项规划及其控制性、修建性详细规划和生态、环境保护的要求。
符合要求核对
-/
def check_8cd18d6a2722_14 : Rule := ⟨"新建或者改建的建筑物的高度、体量、形式、色彩、用途等，", none, .matchRule, "历史文化名城保护专项规划及其控制性、修建性详细规划和生态、环境保护的要求",
    "历史文化名城保护专项规划及其控制性、修建性详细规划和生态、环境保护的要求", [], none⟩
theorem rule_8cd18d6a2722_14 (e : Evidence) :
    review check_8cd18d6a2722_14 e = .unmet ↔ gap check_8cd18d6a2722_14 e :=
  gap_iff check_8cd18d6a2722_14 e
example : tests check_8cd18d6a2722_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第二条（节选）　在本市行政区域内从事城市供水和使用城市供水的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_d905177eea96_2 : Rule := ⟨"在本市行政区域内从事城市供水和使用城市供水的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d905177eea96_2 (e : Evidence) :
    review check_d905177eea96_2 e = .unmet ↔ gap check_d905177eea96_2 e :=
  gap_iff check_d905177eea96_2 e
example : tests check_d905177eea96_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第七条（节选）　建设单位或者管线产权单位应当根据国家城市建设档案管理规定，移交已形成的地下管线工程档案和更改、报废、漏测部分的专业管线现状图及有关资料。
办理依据核对
-/
def check_d5d0d0730aab_7 : Rule := ⟨"建设单位或者管线产权单位", none, .basedOn, "国家城市建设档案管理规定",
    "国家城市建设档案管理规定", [], some "移交已形成的地下管线工程档案和更改、报废、漏测部分的专业管线现状图及有关资料"⟩
theorem rule_d5d0d0730aab_7 (e : Evidence) :
    review check_d5d0d0730aab_7 e = .unmet ↔ gap check_d5d0d0730aab_7 e :=
  gap_iff check_d5d0d0730aab_7 e
example : tests check_d5d0d0730aab_7 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第三条（节选）　城市绿化应当遵循科学规划、因地制宜、生态优先、建管并重、政府主导和社会参与的原则。
原则适用核对
-/
def check_d1bb891ad64f_3 : Rule := ⟨"城市绿化", none, .principle, "科学规划、因地制宜、生态优先、建管并重、政府主导和社会参与的原则",
    "科学规划、因地制宜、生态优先、建管并重、政府主导和社会参与的原则", [], none⟩
theorem rule_d1bb891ad64f_3 (e : Evidence) :
    review check_d1bb891ad64f_3 e = .unmet ↔ gap check_d1bb891ad64f_3 e :=
  gap_iff check_d1bb891ad64f_3 e
example : tests check_d1bb891ad64f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三条（节选）　大围山区域生态和人文资源保护应当遵循科学规划、严格保护、统一管理、公众参与、永续利用的原则。
原则适用核对
-/
def check_23dc8af0ed94_3 : Rule := ⟨"大围山区域生态和人文资源保护", none, .principle, "科学规划、严格保护、统一管理、公众参与、永续利用的原则",
    "科学规划、严格保护、统一管理、公众参与、永续利用的原则", [], none⟩
theorem rule_23dc8af0ed94_3 (e : Evidence) :
    review check_23dc8af0ed94_3 e = .unmet ↔ gap check_23dc8af0ed94_3 e :=
  gap_iff check_23dc8af0ed94_3 e
example : tests check_23dc8af0ed94_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十九条（节选）　大围山区域管理机构在利用大围山区域生态和人文资源开展具有地方特色、文化内涵的旅游节庆活动，培育和推广旅游品牌活动中，应当遵守本条例确定的保护原则。
遵守执行核对
-/
def check_23dc8af0ed94_39 : Rule := ⟨"大围山区域管理机构在利用大围山区域生态和人文资源开展具有地方特色、文化内涵的旅游节庆活动，培育和推广旅游品牌活动中，", none, .observe, "本条例确定的保护原则",
    "本条例确定的保护原则", [], none⟩
theorem rule_23dc8af0ed94_39 (e : Evidence) :
    review check_23dc8af0ed94_39 e = .unmet ↔ gap check_23dc8af0ed94_39 e :=
  gap_iff check_23dc8af0ed94_39 e
example : tests check_23dc8af0ed94_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第四十一条（节选）　财政、审计等行政主管部门应当按照各自职责和有关规定，对政府投资举办或者接受政府补贴、补助的居家养老服务组织的政府补贴资金使用情况进行监督。
依规办理核对
-/
def check_74641ee329ee_41 : Rule := ⟨"财政、审计等行政主管部门", none, .applyRule, "各自职责和有关规定",
    "各自职责和有关规定", [], some "对政府投资举办或者接受政府补贴、补助的居家养老服务组织的政府补贴资金使用情况进行监督"⟩
theorem rule_74641ee329ee_41 (e : Evidence) :
    review check_74641ee329ee_41 e = .unmet ↔ gap check_74641ee329ee_41 e :=
  gap_iff check_74641ee329ee_41 e
example : tests check_74641ee329ee_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十四条（节选）　销售或者使用的燃料应当符合相关标准。
符合要求核对
-/
def check_007f4facfc71_14 : Rule := ⟨"销售或者使用的燃料", none, .matchRule, "相关标准",
    "相关标准", [], none⟩
theorem rule_007f4facfc71_14 (e : Evidence) :
    review check_007f4facfc71_14 e = .unmet ↔ gap check_007f4facfc71_14 e :=
  gap_iff check_007f4facfc71_14 e
example : tests check_007f4facfc71_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十三条（节选）　企业事业单位在执行国家和地方污染物排放标准的同时，应当遵守分解落实到本单位的重点污染物排放总量控制指标。
遵守执行核对
-/
def check_4f541893adba_13 : Rule := ⟨"企业事业单位在执行国家和地方污染物排放标准的同时，", none, .observe, "分解落实到本单位的重点污染物排放总量控制指标",
    "分解落实到本单位的重点污染物排放总量控制指标", [], none⟩
theorem rule_4f541893adba_13 (e : Evidence) :
    review check_4f541893adba_13 e = .unmet ↔ gap check_4f541893adba_13 e :=
  gap_iff check_4f541893adba_13 e
example : tests check_4f541893adba_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十条（节选）　生产、经营企业应当按照国家生产者责任延伸制度回收产品包装物和旧产品。
依规办理核对
-/
def check_9a13eacbc090_20 : Rule := ⟨"生产、经营企业", none, .applyRule, "国家生产者责任延伸制度",
    "国家生产者责任延伸制度", [], some "回收产品包装物和旧产品"⟩
theorem rule_9a13eacbc090_20 (e : Evidence) :
    review check_9a13eacbc090_20 e = .unmet ↔ gap check_9a13eacbc090_20 e :=
  gap_iff check_9a13eacbc090_20 e
example : tests check_9a13eacbc090_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
