import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十八条（节选）　从事中医医疗活动的人员应当依法取得中医医师资格，并进行执业注册。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_081afdb5775d_18 : Rule :=
  ⟨"从事中医医疗活动的人员", "从事中医医疗活动的人员", "依法", "取得中医医师资格，并进行执业注册", .duty⟩
theorem rule_081afdb5775d_18 (e : Evidence) :
    review check_081afdb5775d_18 e = outcome check_081afdb5775d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_081afdb5775d_18.context = .yes ∧ e.party check_081afdb5775d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081afdb5775d_18.action = .yes ∧ qualification check_081afdb5775d_18 e = .yes :=
  review_iff check_081afdb5775d_18 e
example : tests check_081afdb5775d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十二条（节选）　经考试取得医师资格的中医医师按照国家和本市有关规定，经培训、考核合格后，可以在执业活动中采用与其专业相关的现代科学技术方法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_081afdb5775d_22 : Rule :=
  ⟨"经考试取得医师资格的中医医师按照国家和本市有关规定，经培训、考核合格后，", "本分句依上下文确定的适用主体", "", "在执业活动中采用与其专业相关的现代科学技术方法", .choice⟩
theorem rule_081afdb5775d_22 (e : Evidence) :
    review check_081afdb5775d_22 e = outcome check_081afdb5775d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_081afdb5775d_22.context = .yes ∧ e.party check_081afdb5775d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081afdb5775d_22.action = .yes ∧ qualification check_081afdb5775d_22 e = .yes :=
  review_iff check_081afdb5775d_22 e
example : tests check_081afdb5775d_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十四条（节选）　发展改革、经济信息化等部门应当统筹规划中医药产业发展，支持特色产业园区和服务平台建设，做强传统中药品牌，扶持和培育现代化中药生产企业，推动中药生产工艺和流程的标准化，提高中药生产的现代化和智能化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_081afdb5775d_34 : Rule :=
  ⟨"发展改革、经济信息化等部门", "发展改革、经济信息化等部门", "", "统筹规划中医药产业发展，支持特色产业园区和服务平台建设，做强传统中药品牌，扶持和培育现代化中药生产企业，推动中药生产工艺和流程的标准化，提高中药生产的现代化和智能化水平", .duty⟩
theorem rule_081afdb5775d_34 (e : Evidence) :
    review check_081afdb5775d_34 e = outcome check_081afdb5775d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_081afdb5775d_34.context = .yes ∧ e.party check_081afdb5775d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081afdb5775d_34.action = .yes ∧ qualification check_081afdb5775d_34 e = .yes :=
  review_iff check_081afdb5775d_34 e
example : tests check_081afdb5775d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十条（节选）　市医保部门应当通过完善相关采购政策，促进中药饮片优质优价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_081afdb5775d_50 : Rule :=
  ⟨"市医保部门", "市医保部门", "", "通过完善相关采购政策，促进中药饮片优质优价", .duty⟩
theorem rule_081afdb5775d_50 (e : Evidence) :
    review check_081afdb5775d_50 e = outcome check_081afdb5775d_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_081afdb5775d_50.context = .yes ∧ e.party check_081afdb5775d_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081afdb5775d_50.action = .yes ∧ qualification check_081afdb5775d_50 e = .yes :=
  review_iff check_081afdb5775d_50 e
example : tests check_081afdb5775d_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第三条（节选）　学生伤害事故的处理应当及时、公正、合法，做到事实清楚、责任明确、处理得当。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_911c981b2ee7_3 : Rule :=
  ⟨"学生伤害事故的处理", "学生伤害事故的处理", "", "及时、公正、合法，做到事实清楚、责任明确、处理得当", .duty⟩
theorem rule_911c981b2ee7_3 (e : Evidence) :
    review check_911c981b2ee7_3 e = outcome check_911c981b2ee7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_911c981b2ee7_3.context = .yes ∧ e.party check_911c981b2ee7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_911c981b2ee7_3.action = .yes ∧ qualification check_911c981b2ee7_3 e = .yes :=
  review_iff check_911c981b2ee7_3 e
example : tests check_911c981b2ee7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十五条（节选）　幼儿园发生的幼童伤害事故，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_911c981b2ee7_25 : Rule :=
  ⟨"幼儿园发生的幼童伤害事故，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_911c981b2ee7_25 (e : Evidence) :
    review check_911c981b2ee7_25 e = outcome check_911c981b2ee7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_911c981b2ee7_25.context = .yes ∧ e.party check_911c981b2ee7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_911c981b2ee7_25.action = .yes ∧ qualification check_911c981b2ee7_25 e = .yes :=
  review_iff check_911c981b2ee7_25 e
example : tests check_911c981b2ee7_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第二条（节选）　实施乡村振兴战略应当坚持中国共产党的领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，贯彻新发展理念，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，推进美丽家园、绿色田园、幸福乐园建设，构建超大城市空间新格局，促进城乡融合发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94f4eb59eabd_2 : Rule :=
  ⟨"实施乡村振兴战略", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，贯彻新发展理念，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，推进美丽家园、绿色田园、幸福乐园建设，构建超大城市空间新格局，促进城乡融合发展", .duty⟩
theorem rule_94f4eb59eabd_2 (e : Evidence) :
    review check_94f4eb59eabd_2 e = outcome check_94f4eb59eabd_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_94f4eb59eabd_2.context = .yes ∧ e.party check_94f4eb59eabd_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94f4eb59eabd_2.action = .yes ∧ qualification check_94f4eb59eabd_2 e = .yes :=
  review_iff check_94f4eb59eabd_2 e
example : tests check_94f4eb59eabd_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十二条（节选）　市、相关区人民政府应当统筹城乡教育资源，完善城乡学校携手共进机制，持续改善乡村学校办学条件，提升乡村教育质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94f4eb59eabd_12 : Rule :=
  ⟨"市、相关区人民政府", "市、相关区人民政府", "", "统筹城乡教育资源，完善城乡学校携手共进机制，持续改善乡村学校办学条件，提升乡村教育质量", .duty⟩
theorem rule_94f4eb59eabd_12 (e : Evidence) :
    review check_94f4eb59eabd_12 e = outcome check_94f4eb59eabd_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_94f4eb59eabd_12.context = .yes ∧ e.party check_94f4eb59eabd_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94f4eb59eabd_12.action = .yes ∧ qualification check_94f4eb59eabd_12 e = .yes :=
  review_iff check_94f4eb59eabd_12 e
example : tests check_94f4eb59eabd_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第四十八条（节选）　相关区和乡镇人民政府应当建立激励机制，鼓励高等院校和职业学校毕业生、外出务工人员、经商人员等各类人员返乡创业；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94f4eb59eabd_48 : Rule :=
  ⟨"相关区和乡镇人民政府", "相关区和乡镇人民政府", "", "建立激励机制，鼓励高等院校和职业学校毕业生、外出务工人员、经商人员等各类人员返乡创业", .duty⟩
theorem rule_94f4eb59eabd_48 (e : Evidence) :
    review check_94f4eb59eabd_48 e = outcome check_94f4eb59eabd_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_94f4eb59eabd_48.context = .yes ∧ e.party check_94f4eb59eabd_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94f4eb59eabd_48.action = .yes ∧ qualification check_94f4eb59eabd_48 e = .yes :=
  review_iff check_94f4eb59eabd_48 e
example : tests check_94f4eb59eabd_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十一条（节选）　销售者销售的进口产品，应当用中文标明产品名称、产地以及进口商或者总经销者名称、地址；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2515c7d45b79_11 : Rule :=
  ⟨"销售者销售的进口产品，", "本分句依上下文确定的适用主体", "", "用中文标明产品名称、产地以及进口商或者总经销者名称、地址", .duty⟩
theorem rule_2515c7d45b79_11 (e : Evidence) :
    review check_2515c7d45b79_11 e = outcome check_2515c7d45b79_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2515c7d45b79_11.context = .yes ∧ e.party check_2515c7d45b79_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2515c7d45b79_11.action = .yes ∧ qualification check_2515c7d45b79_11 e = .yes :=
  review_iff check_2515c7d45b79_11 e
example : tests check_2515c7d45b79_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十三条（节选）　市和区、县质量技术监督部门应当会同工商行政管理、经济信息化、商务、建设交通、公安消防、卫生、食品药品监督、农业等行政管理部门定期发布产品质量状况分析报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2515c7d45b79_33 : Rule :=
  ⟨"市和区、县质量技术监督部门", "市和区、县质量技术监督部门", "", "会同工商行政管理、经济信息化、商务、建设交通、公安消防、卫生、食品药品监督、农业等行政管理部门定期发布产品质量状况分析报告", .duty⟩
theorem rule_2515c7d45b79_33 (e : Evidence) :
    review check_2515c7d45b79_33 e = outcome check_2515c7d45b79_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2515c7d45b79_33.context = .yes ∧ e.party check_2515c7d45b79_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2515c7d45b79_33.action = .yes ∧ qualification check_2515c7d45b79_33 e = .yes :=
  review_iff check_2515c7d45b79_33 e
example : tests check_2515c7d45b79_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第十八条（节选）　卫生健康、教育、广播电视、新闻出版、民政等相关部门和社会团体应当相互配合，开展生殖健康的宣传、教育，倡导健康的生活方式，增强公民的自我保健意识，做好艾滋病和影响生殖健康的其他疾病的预防和治疗工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_638d23623fa4_18 : Rule :=
  ⟨"卫生健康、教育、广播电视、新闻出版、民政等相关部门和社会团体", "本分句依上下文确定的适用主体", "", "相互配合，开展生殖健康的宣传、教育，倡导健康的生活方式，增强公民的自我保健意识，做好艾滋病和影响生殖健康的其他疾病的预防和治疗工作", .duty⟩
theorem rule_638d23623fa4_18 (e : Evidence) :
    review check_638d23623fa4_18 e = outcome check_638d23623fa4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_638d23623fa4_18.context = .yes ∧ e.party check_638d23623fa4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_638d23623fa4_18.action = .yes ∧ qualification check_638d23623fa4_18 e = .yes :=
  review_iff check_638d23623fa4_18 e
example : tests check_638d23623fa4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第四条（节选）　其他各项规定的重大事项，可以由市人大常委会根据实际情况适时安排听取报告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5224918ca12_4 : Rule :=
  ⟨"其他各项规定的重大事项，", "本分句依上下文确定的适用主体", "", "由市人大常委会根据实际情况适时安排听取报告", .choice⟩
theorem rule_d5224918ca12_4 (e : Evidence) :
    review check_d5224918ca12_4 e = outcome check_d5224918ca12_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5224918ca12_4.context = .yes ∧ e.party check_d5224918ca12_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5224918ca12_4.action = .yes ∧ qualification check_d5224918ca12_4 e = .yes :=
  review_iff check_d5224918ca12_4 e
example : tests check_d5224918ca12_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十二条（节选）　经营者有权获得价格主管部门有关法律、法规以及价格信息的服务和帮助；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af5ba4684db7_32 : Rule :=
  ⟨"经营者", "经营者", "", "获得价格主管部门有关法律、法规以及价格信息的服务和帮助", .right⟩
theorem rule_af5ba4684db7_32 (e : Evidence) :
    review check_af5ba4684db7_32 e = outcome check_af5ba4684db7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5ba4684db7_32.context = .yes ∧ e.party check_af5ba4684db7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5ba4684db7_32.action = .yes ∧ qualification check_af5ba4684db7_32 e = .yes :=
  review_iff check_af5ba4684db7_32 e
example : tests check_af5ba4684db7_32 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，以企业等经营主体获得感为评价标准，以政府职能转变为核心，以“一网通办”为抓手，践行“有求必应、无事不扰”的服务理念，对标最高标准、最高水平，打造贸易投资便利、行政效率高效、政务服务规范、法治体系完善的国际一流营商环境，为企业等经营主体投资兴业营造稳定、公平、透明、可预期的发展环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f983cac7d49_3 : Rule :=
  ⟨"优化营商环境", "本分句依上下文确定的适用主体", "", "坚持市场化、法治化、国际化原则，以企业等经营主体获得感为评价标准，以政府职能转变为核心，以“一网通办”为抓手，践行“有求必应、无事不扰”的服务理念，对标最高标准、最高水平，打造贸易投资便利、行政效率高效、政务服务规范、法治体系完善的国际一流营商环境，为企业等经营主体投资兴业营造稳定、公平、透明、可预期的发展环境", .duty⟩
theorem rule_9f983cac7d49_3 (e : Evidence) :
    review check_9f983cac7d49_3 e = outcome check_9f983cac7d49_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f983cac7d49_3.context = .yes ∧ e.party check_9f983cac7d49_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f983cac7d49_3.action = .yes ∧ qualification check_9f983cac7d49_3 e = .yes :=
  review_iff check_9f983cac7d49_3 e
example : tests check_9f983cac7d49_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四十七条（节选）　市、区人民政府应当依托进博会平台，加强与长三角其他省市间的合作联动，强化安全保卫、口岸通关、环境保护、知识产权保护等重点领域协同保障；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56181f5cf451_47 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "依托进博会平台，加强与长三角其他省市间的合作联动，强化安全保卫、口岸通关、环境保护、知识产权保护等重点领域协同保障", .duty⟩
theorem rule_56181f5cf451_47 (e : Evidence) :
    review check_56181f5cf451_47 e = outcome check_56181f5cf451_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_56181f5cf451_47.context = .yes ∧ e.party check_56181f5cf451_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56181f5cf451_47.action = .yes ∧ qualification check_56181f5cf451_47 e = .yes :=
  review_iff check_56181f5cf451_47 e
example : tests check_56181f5cf451_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十条（节选）　公共体育场馆应当配备自动体外除颤仪，鼓励有条件的经营性体育设施配备自动体外除颤仪。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ebc768aea75_50 : Rule :=
  ⟨"公共体育场馆", "本分句依上下文确定的适用主体", "", "配备自动体外除颤仪，鼓励有条件的经营性体育设施配备自动体外除颤仪", .duty⟩
theorem rule_5ebc768aea75_50 (e : Evidence) :
    review check_5ebc768aea75_50 e = outcome check_5ebc768aea75_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ebc768aea75_50.context = .yes ∧ e.party check_5ebc768aea75_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ebc768aea75_50.action = .yes ∧ qualification check_5ebc768aea75_50 e = .yes :=
  review_iff check_5ebc768aea75_50 e
example : tests check_5ebc768aea75_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第五十三条（节选）　在确保建筑安全和消防安全的前提下，可以利用高架桥下空间、闲置地、楼顶空间等场地资源，暂不变更土地性质或者临时改变建筑使用功能，建设公共体育设施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ebc768aea75_53 : Rule :=
  ⟨"在确保建筑安全和消防安全的前提下，", "本分句依上下文确定的适用主体", "", "利用高架桥下空间、闲置地、楼顶空间等场地资源，暂不变更土地性质或者临时改变建筑使用功能，建设公共体育设施", .choice⟩
theorem rule_5ebc768aea75_53 (e : Evidence) :
    review check_5ebc768aea75_53 e = outcome check_5ebc768aea75_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ebc768aea75_53.context = .yes ∧ e.party check_5ebc768aea75_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ebc768aea75_53.action = .yes ∧ qualification check_5ebc768aea75_53 e = .yes :=
  review_iff check_5ebc768aea75_53 e
example : tests check_5ebc768aea75_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第三十二条（节选）　因特殊情况确需通过消防专用供水设施用水的，应当征得供水企业的同意，并报公安消防部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40a5d7374c2c_32 : Rule :=
  ⟨"因特殊情况确需通过消防专用供水设施用水的，", "本分句依上下文确定的适用主体", "", "征得供水企业的同意，并报公安消防部门批准", .duty⟩
theorem rule_40a5d7374c2c_32 (e : Evidence) :
    review check_40a5d7374c2c_32 e = outcome check_40a5d7374c2c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_40a5d7374c2c_32.context = .yes ∧ e.party check_40a5d7374c2c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40a5d7374c2c_32.action = .yes ∧ qualification check_40a5d7374c2c_32 e = .yes :=
  review_iff check_40a5d7374c2c_32 e
example : tests check_40a5d7374c2c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进农业科技进步若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d2f1d14037
原文节选
第七条（节选）　市农业农村、发展改革、科技、经济信息化、数据、财政等部门应当支持以新型研发机构模式建设现代种业创新平台、智慧农业技术创新平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c694a87be53_7 : Rule :=
  ⟨"市农业农村、发展改革、科技、经济信息化、数据、财政等部门", "市农业农村、发展改革、科技、经济信息化、数据、财政等部门", "", "支持以新型研发机构模式建设现代种业创新平台、智慧农业技术创新平台", .duty⟩
theorem rule_1c694a87be53_7 (e : Evidence) :
    review check_1c694a87be53_7 e = outcome check_1c694a87be53_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c694a87be53_7.context = .yes ∧ e.party check_1c694a87be53_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c694a87be53_7.action = .yes ∧ qualification check_1c694a87be53_7 e = .yes :=
  review_iff check_1c694a87be53_7 e
example : tests check_1c694a87be53_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十六条（节选）　以财政资金全额或者部分出资购买、建设的大型科学仪器设施，设施管理单位应当依法向社会提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b064a02fb8d5_16 : Rule :=
  ⟨"以财政资金全额或者部分出资购买、建设的大型科学仪器设施", "设施管理单位", "依法", "向社会提供共享服务", .duty⟩
theorem rule_b064a02fb8d5_16 (e : Evidence) :
    review check_b064a02fb8d5_16 e = outcome check_b064a02fb8d5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b064a02fb8d5_16.context = .yes ∧ e.party check_b064a02fb8d5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b064a02fb8d5_16.action = .yes ∧ qualification check_b064a02fb8d5_16 e = .yes :=
  review_iff check_b064a02fb8d5_16 e
example : tests check_b064a02fb8d5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第二十二条（节选）　人力资源社会保障、教育、商务、交通、文化旅游、人才、海事等部门应当加强邮轮人才培养和引进，推进邮轮设计制造、邮轮运营、高端服务等邮轮人才队伍建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_233745c2c5d5_22 : Rule :=
  ⟨"人力资源社会保障、教育、商务、交通、文化旅游、人才、海事等部门", "人力资源社会保障、教育、商务、交通、文化旅游、人才、海事等部门", "", "加强邮轮人才培养和引进，推进邮轮设计制造、邮轮运营、高端服务等邮轮人才队伍建设", .duty⟩
theorem rule_233745c2c5d5_22 (e : Evidence) :
    review check_233745c2c5d5_22 e = outcome check_233745c2c5d5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_233745c2c5d5_22.context = .yes ∧ e.party check_233745c2c5d5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_233745c2c5d5_22.action = .yes ∧ qualification check_233745c2c5d5_22 e = .yes :=
  review_iff check_233745c2c5d5_22 e
example : tests check_233745c2c5d5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三条（节选）　公共卫生应急管理工作应当坚持人民至上、生命至上，遵循统一领导、分级负责，预防为主、平战结合，依法防控、系统治理，尊重科学、精准施策，联防联控、群防群控的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_3 : Rule :=
  ⟨"公共卫生应急管理工作", "公共卫生应急管理工作", "", "坚持人民至上、生命至上，遵循统一领导、分级负责，预防为主、平战结合，依法防控、系统治理，尊重科学、精准施策，联防联控、群防群控的原则", .duty⟩
theorem rule_ebc060a6c84f_3 (e : Evidence) :
    review check_ebc060a6c84f_3 e = outcome check_ebc060a6c84f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_3.context = .yes ∧ e.party check_ebc060a6c84f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_3.action = .yes ∧ qualification check_ebc060a6c84f_3 e = .yes :=
  review_iff check_ebc060a6c84f_3 e
example : tests check_ebc060a6c84f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第十八条（节选）　个人应当加强自我健康管理，增强自我防护意识，养成勤洗手、分餐、使用公筷公勺、不食用野味等文明健康生活习惯；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_18 : Rule :=
  ⟨"个人", "个人", "", "加强自我健康管理，增强自我防护意识，养成勤洗手、分餐、使用公筷公勺、不食用野味等文明健康生活习惯", .duty⟩
theorem rule_ebc060a6c84f_18 (e : Evidence) :
    review check_ebc060a6c84f_18 e = outcome check_ebc060a6c84f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_18.context = .yes ∧ e.party check_ebc060a6c84f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_18.action = .yes ∧ qualification check_ebc060a6c84f_18 e = .yes :=
  review_iff check_ebc060a6c84f_18 e
example : tests check_ebc060a6c84f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十一条（节选）　广播、电视、报刊、网络等媒体应当开展公益宣传，普及公共卫生知识，宣传文明健康生活理念，提高公众科学素养和健康素养。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_21 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "本分句依上下文确定的适用主体", "", "开展公益宣传，普及公共卫生知识，宣传文明健康生活理念，提高公众科学素养和健康素养", .duty⟩
theorem rule_ebc060a6c84f_21 (e : Evidence) :
    review check_ebc060a6c84f_21 e = outcome check_ebc060a6c84f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_21.context = .yes ∧ e.party check_ebc060a6c84f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_21.action = .yes ∧ qualification check_ebc060a6c84f_21 e = .yes :=
  review_iff check_ebc060a6c84f_21 e
example : tests check_ebc060a6c84f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十五条（节选）　市发展改革、卫生健康部门会同应急管理、财政、商务、经济信息化、粮食物资储备、药品监管等部门，编制本市公共卫生应急物资储备目录，由市公共卫生物资储备机构按照目录进行实物储备，实物储备物资应当在保质期或者有效期内适时更换并调剂使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_25 : Rule :=
  ⟨"市发展改革、卫生健康部门会同应急管理、财政、商务、经济信息化、粮食物资储备、药品监管等部门，编制本市公共卫生应急物资储备目录，由市公共卫生物资储备机构按照目录进行实物储备，实物储备物资", "本分句依上下文确定的适用主体", "", "在保质期或者有效期内适时更换并调剂使用", .duty⟩
theorem rule_ebc060a6c84f_25 (e : Evidence) :
    review check_ebc060a6c84f_25 e = outcome check_ebc060a6c84f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_25.context = .yes ∧ e.party check_ebc060a6c84f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_25.action = .yes ∧ qualification check_ebc060a6c84f_25 e = .yes :=
  review_iff check_ebc060a6c84f_25 e
example : tests check_ebc060a6c84f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第二十七条（节选）　区人民政府应当根据辖区面积和人口数量等因素，做好临时医院预设规划和储备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_27 : Rule :=
  ⟨"区人民政府", "区人民政府", "", "根据辖区面积和人口数量等因素，做好临时医院预设规划和储备", .duty⟩
theorem rule_ebc060a6c84f_27 (e : Evidence) :
    review check_ebc060a6c84f_27 e = outcome check_ebc060a6c84f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_27.context = .yes ∧ e.party check_ebc060a6c84f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_27.action = .yes ∧ qualification check_ebc060a6c84f_27 e = .yes :=
  review_iff check_ebc060a6c84f_27 e
example : tests check_ebc060a6c84f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十条（节选）　市、区卫生健康部门应当指导、督促医疗机构落实疾病预防控制职责，建立医疗机构与疾控机构之间人员、信息、资源互通和监督监管相互制约的医防协同机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_30 : Rule :=
  ⟨"市、区卫生健康部门", "市、区卫生健康部门", "", "指导、督促医疗机构落实疾病预防控制职责，建立医疗机构与疾控机构之间人员、信息、资源互通和监督监管相互制约的医防协同机制", .duty⟩
theorem rule_ebc060a6c84f_30 (e : Evidence) :
    review check_ebc060a6c84f_30 e = outcome check_ebc060a6c84f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_30.context = .yes ∧ e.party check_ebc060a6c84f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_30.action = .yes ∧ qualification check_ebc060a6c84f_30 e = .yes :=
  review_iff check_ebc060a6c84f_30 e
example : tests check_ebc060a6c84f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十二条（节选）　医疗机构、疾控机构与儿童的监护人应当相互配合，保证儿童及时接受预防接种。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_32 : Rule :=
  ⟨"医疗机构、疾控机构与儿童的监护人", "本分句依上下文确定的适用主体", "", "相互配合，保证儿童及时接受预防接种", .duty⟩
theorem rule_ebc060a6c84f_32 (e : Evidence) :
    review check_ebc060a6c84f_32 e = outcome check_ebc060a6c84f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_32.context = .yes ∧ e.party check_ebc060a6c84f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_32.action = .yes ∧ qualification check_ebc060a6c84f_32 e = .yes :=
  review_iff check_ebc060a6c84f_32 e
example : tests check_ebc060a6c84f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第三十七条（节选）　市、区卫生健康部门应当组织有关专业机构对获悉的公共卫生事件信息或者接到的公共卫生事件报告及时汇总分析、调查核实，并将调查核实的结果按照规定流程与时限进行报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_37 : Rule :=
  ⟨"市、区卫生健康部门", "市、区卫生健康部门", "", "组织有关专业机构对获悉的公共卫生事件信息或者接到的公共卫生事件报告及时汇总分析、调查核实，并将调查核实的结果按照规定流程与时限进行报告", .duty⟩
theorem rule_ebc060a6c84f_37 (e : Evidence) :
    review check_ebc060a6c84f_37 e = outcome check_ebc060a6c84f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_37.context = .yes ∧ e.party check_ebc060a6c84f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_37.action = .yes ∧ qualification check_ebc060a6c84f_37 e = .yes :=
  review_iff check_ebc060a6c84f_37 e
example : tests check_ebc060a6c84f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十五条（节选）　前两款规定的决定、命令、通告，应当通过新闻发布会、政府网站等途径向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_45 : Rule :=
  ⟨"前两款规定的决定、命令、通告，", "本分句依上下文确定的适用主体", "", "通过新闻发布会、政府网站等途径向社会公布", .duty⟩
theorem rule_ebc060a6c84f_45 (e : Evidence) :
    review check_ebc060a6c84f_45 e = outcome check_ebc060a6c84f_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_45.context = .yes ∧ e.party check_ebc060a6c84f_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_45.action = .yes ∧ qualification check_ebc060a6c84f_45 e = .yes :=
  review_iff check_ebc060a6c84f_45 e
example : tests check_ebc060a6c84f_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十八条（节选）　相关人员应当配合接受健康观察；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_48 : Rule :=
  ⟨"相关人员", "相关人员", "", "配合接受健康观察", .duty⟩
theorem rule_ebc060a6c84f_48 (e : Evidence) :
    review check_ebc060a6c84f_48 e = outcome check_ebc060a6c84f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_48.context = .yes ∧ e.party check_ebc060a6c84f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_48.action = .yes ∧ qualification check_ebc060a6c84f_48 e = .yes :=
  review_iff check_ebc060a6c84f_48 e
example : tests check_ebc060a6c84f_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十二条（节选）　机关、企业事业单位、社会组织应当强化防控工作责任制和管理制度，对重点人员、重点群体、重要场所、重要设施实施严格管控，加强健康监测，发现异常情况及时报告相关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_52 : Rule :=
  ⟨"机关、企业事业单位、社会组织", "机关、企业事业单位、社会组织", "", "强化防控工作责任制和管理制度，对重点人员、重点群体、重要场所、重要设施实施严格管控，加强健康监测，发现异常情况及时报告相关部门", .duty⟩
theorem rule_ebc060a6c84f_52 (e : Evidence) :
    review check_ebc060a6c84f_52 e = outcome check_ebc060a6c84f_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_52.context = .yes ∧ e.party check_ebc060a6c84f_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_52.action = .yes ∧ qualification check_ebc060a6c84f_52 e = .yes :=
  review_iff check_ebc060a6c84f_52 e
example : tests check_ebc060a6c84f_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十六条（节选）　志愿服务组织、志愿者开展应对公共卫生事件志愿服务，应当接受市、区人民政府及其有关部门的统一协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_56 : Rule :=
  ⟨"志愿服务组织、志愿者开展应对公共卫生事件志愿服务，", "本分句依上下文确定的适用主体", "", "接受市、区人民政府及其有关部门的统一协调", .duty⟩
theorem rule_ebc060a6c84f_56 (e : Evidence) :
    review check_ebc060a6c84f_56 e = outcome check_ebc060a6c84f_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_56.context = .yes ∧ e.party check_ebc060a6c84f_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_56.action = .yes ∧ qualification check_ebc060a6c84f_56 e = .yes :=
  review_iff check_ebc060a6c84f_56 e
example : tests check_ebc060a6c84f_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八十条（节选）　新闻媒体应当及时、客观、公正报道公共卫生事件应急管理情况，对违反公共卫生应急管理的行为进行舆论监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc060a6c84f_80 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "及时、客观、公正报道公共卫生事件应急管理情况，对违反公共卫生应急管理的行为进行舆论监督", .duty⟩
theorem rule_ebc060a6c84f_80 (e : Evidence) :
    review check_ebc060a6c84f_80 e = outcome check_ebc060a6c84f_80.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_80.context = .yes ∧ e.party check_ebc060a6c84f_80.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_80.action = .yes ∧ qualification check_ebc060a6c84f_80 e = .yes :=
  review_iff check_ebc060a6c84f_80 e
example : tests check_ebc060a6c84f_80 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十五条（节选）　政府设立的公共图书馆应当因地制宜面向园区、工业区、农场、工地等区域提供流动服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c502f98652d6_25 : Rule :=
  ⟨"政府设立的公共图书馆", "本分句依上下文确定的适用主体", "", "因地制宜面向园区、工业区、农场、工地等区域提供流动服务", .duty⟩
theorem rule_c502f98652d6_25 (e : Evidence) :
    review check_c502f98652d6_25 e = outcome check_c502f98652d6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c502f98652d6_25.context = .yes ∧ e.party check_c502f98652d6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c502f98652d6_25.action = .yes ∧ qualification check_c502f98652d6_25 e = .yes :=
  review_iff check_c502f98652d6_25 e
example : tests check_c502f98652d6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十三条（节选）　游客应当文明游园，爱护公园绿化，保护公园设施，维护公园秩序，遵守游园守则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_90f9289fdf52_23 : Rule :=
  ⟨"游客", "本分句依上下文确定的适用主体", "", "文明游园，爱护公园绿化，保护公园设施，维护公园秩序，遵守游园守则", .duty⟩
theorem rule_90f9289fdf52_23 (e : Evidence) :
    review check_90f9289fdf52_23 e = outcome check_90f9289fdf52_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_90f9289fdf52_23.context = .yes ∧ e.party check_90f9289fdf52_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90f9289fdf52_23.action = .yes ∧ qualification check_90f9289fdf52_23 e = .yes :=
  review_iff check_90f9289fdf52_23 e
example : tests check_90f9289fdf52_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十条（节选）　公路进行大修的，应当按照本条例第二十三条、第二十四条的规定实行竣工验收和质量保修。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a738fb39af4d_30 : Rule :=
  ⟨"公路进行大修的，", "本分句依上下文确定的适用主体", "", "按照本条例第二十三条、第二十四条的规定实行竣工验收和质量保修", .duty⟩
theorem rule_a738fb39af4d_30 (e : Evidence) :
    review check_a738fb39af4d_30 e = outcome check_a738fb39af4d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a738fb39af4d_30.context = .yes ∧ e.party check_a738fb39af4d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a738fb39af4d_30.action = .yes ∧ qualification check_a738fb39af4d_30 e = .yes :=
  review_iff check_a738fb39af4d_30 e
example : tests check_a738fb39af4d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十一条（节选）　市、区交通行政管理部门应当编制突发事件应急预案，报本级人民政府批准后实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a738fb39af4d_51 : Rule :=
  ⟨"市、区交通行政管理部门", "市、区交通行政管理部门", "", "编制突发事件应急预案，报本级人民政府批准后实施", .duty⟩
theorem rule_a738fb39af4d_51 (e : Evidence) :
    review check_a738fb39af4d_51 e = outcome check_a738fb39af4d_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_a738fb39af4d_51.context = .yes ∧ e.party check_a738fb39af4d_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a738fb39af4d_51.action = .yes ∧ qualification check_a738fb39af4d_51 e = .yes :=
  review_iff check_a738fb39af4d_51 e
example : tests check_a738fb39af4d_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第六十一条（节选）　市、区交通行政管理部门应当加强对收费公路养护的监督与检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a738fb39af4d_61 : Rule :=
  ⟨"市、区交通行政管理部门", "市、区交通行政管理部门", "", "加强对收费公路养护的监督与检查", .duty⟩
theorem rule_a738fb39af4d_61 (e : Evidence) :
    review check_a738fb39af4d_61 e = outcome check_a738fb39af4d_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_a738fb39af4d_61.context = .yes ∧ e.party check_a738fb39af4d_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a738fb39af4d_61.action = .yes ∧ qualification check_a738fb39af4d_61 e = .yes :=
  review_iff check_a738fb39af4d_61 e
example : tests check_a738fb39af4d_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五条（节选）　乡、镇人民政府和街道办事处应当配合有关行政管理部门做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd4abe27c286_5 : Rule :=
  ⟨"乡、镇人民政府和街道办事处", "乡、镇人民政府和街道办事处", "", "配合有关行政管理部门做好养犬管理工作", .duty⟩
theorem rule_bd4abe27c286_5 (e : Evidence) :
    review check_bd4abe27c286_5 e = outcome check_bd4abe27c286_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4abe27c286_5.context = .yes ∧ e.party check_bd4abe27c286_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4abe27c286_5.action = .yes ∧ qualification check_bd4abe27c286_5 e = .yes :=
  review_iff check_bd4abe27c286_5 e
example : tests check_bd4abe27c286_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第十四条（节选）　养犬人应当到居住地或者单位住所地的区、县公安部门指定机构申请办理养犬登记和年检。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd4abe27c286_14 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "到居住地或者单位住所地的区、县公安部门指定机构申请办理养犬登记和年检", .duty⟩
theorem rule_bd4abe27c286_14 (e : Evidence) :
    review check_bd4abe27c286_14 e = outcome check_bd4abe27c286_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4abe27c286_14.context = .yes ∧ e.party check_bd4abe27c286_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4abe27c286_14.action = .yes ∧ qualification check_bd4abe27c286_14 e = .yes :=
  review_iff check_bd4abe27c286_14 e
example : tests check_bd4abe27c286_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十九条（节选）　养犬人、动物诊疗机构不得自行掩埋或者乱扔犬只尸体。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd4abe27c286_29 : Rule :=
  ⟨"养犬人、动物诊疗机构", "养犬人、动物诊疗机构", "", "自行掩埋或者乱扔犬只尸体", .ban⟩
theorem rule_bd4abe27c286_29 (e : Evidence) :
    review check_bd4abe27c286_29 e = outcome check_bd4abe27c286_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4abe27c286_29.context = .yes ∧ e.party check_bd4abe27c286_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4abe27c286_29.action = .yes ∧ qualification check_bd4abe27c286_29 e = .yes :=
  review_iff check_bd4abe27c286_29 e
example : tests check_bd4abe27c286_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第三十四条（节选）　确认领养犬只的，犬只领养人应当在犬只收容所办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd4abe27c286_34 : Rule :=
  ⟨"确认领养犬只的，犬只领养人", "本分句依上下文确定的适用主体", "", "在犬只收容所办理养犬登记", .duty⟩
theorem rule_bd4abe27c286_34 (e : Evidence) :
    review check_bd4abe27c286_34 e = outcome check_bd4abe27c286_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4abe27c286_34.context = .yes ∧ e.party check_bd4abe27c286_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4abe27c286_34.action = .yes ∧ qualification check_bd4abe27c286_34 e = .yes :=
  review_iff check_bd4abe27c286_34 e
example : tests check_bd4abe27c286_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九十八条（节选）　公安、金融管理、市场监管、民政等部门应当对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险提示，依法予以查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47edc0560861_98 : Rule :=
  ⟨"公安、金融管理、市场监管、民政等部门", "公安、金融管理、市场监管、民政等部门", "", "对养老服务领域非法集资、诈骗等违法行为进行监测、分析和风险提示，依法予以查处", .duty⟩
theorem rule_47edc0560861_98 (e : Evidence) :
    review check_47edc0560861_98 e = outcome check_47edc0560861_98.mode true ↔ e.sameEvent = true ∧
    e.applies check_47edc0560861_98.context = .yes ∧ e.party check_47edc0560861_98.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47edc0560861_98.action = .yes ∧ qualification check_47edc0560861_98 e = .yes :=
  review_iff check_47edc0560861_98 e
example : tests check_47edc0560861_98 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第九条（节选）　成员确认应当综合户籍关系、农村土地承包关系、对农村集体资产积累的贡献等因素。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bb66f7a66d1_9 : Rule :=
  ⟨"成员确认", "本分句依上下文确定的适用主体", "", "综合户籍关系、农村土地承包关系、对农村集体资产积累的贡献等因素", .duty⟩
theorem rule_9bb66f7a66d1_9 (e : Evidence) :
    review check_9bb66f7a66d1_9 e = outcome check_9bb66f7a66d1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bb66f7a66d1_9.context = .yes ∧ e.party check_9bb66f7a66d1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bb66f7a66d1_9.action = .yes ∧ qualification check_9bb66f7a66d1_9 e = .yes :=
  review_iff check_9bb66f7a66d1_9 e
example : tests check_9bb66f7a66d1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会根据长三角地区高质量一体化发展的具体情况和实际需要，可以与江苏省、浙江省、安徽省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46784262d050_61 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据长三角地区高质量一体化发展的具体情况和实际需要，", "本分句依上下文确定的适用主体", "", "与江苏省、浙江省、安徽省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_46784262d050_61 (e : Evidence) :
    review check_46784262d050_61 e = outcome check_46784262d050_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_46784262d050_61.context = .yes ∧ e.party check_46784262d050_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46784262d050_61.action = .yes ∧ qualification check_46784262d050_61 e = .yes :=
  review_iff check_46784262d050_61 e
example : tests check_46784262d050_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十九条（节选）　经劳动合同当事人协商一致，劳动合同可以解除。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c5515efa38c_29 : Rule :=
  ⟨"经劳动合同当事人协商一致", "劳动合同", "", "解除", .choice⟩
theorem rule_0c5515efa38c_29 (e : Evidence) :
    review check_0c5515efa38c_29 e = outcome check_0c5515efa38c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c5515efa38c_29.context = .yes ∧ e.party check_0c5515efa38c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c5515efa38c_29.action = .yes ∧ qualification check_0c5515efa38c_29 e = .yes :=
  review_iff check_0c5515efa38c_29 e
example : tests check_0c5515efa38c_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十六条（节选）　劳动者与一个或者一个以上用人单位确立非全日制劳动合同关系的，劳动者与每个用人单位约定的每日、每周或者每月工作时间，应当分别在法定工作时间的百分之五十以下。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c5515efa38c_46 : Rule :=
  ⟨"劳动者与一个或者一个以上用人单位确立非全日制劳动合同关系的，劳动者与每个用人单位约定的每日、每周或者每月工作时间，", "本分句依上下文确定的适用主体", "分别", "在法定工作时间的百分之五十以下", .duty⟩
theorem rule_0c5515efa38c_46 (e : Evidence) :
    review check_0c5515efa38c_46 e = outcome check_0c5515efa38c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c5515efa38c_46.context = .yes ∧ e.party check_0c5515efa38c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c5515efa38c_46.action = .yes ∧ qualification check_0c5515efa38c_46 e = .yes :=
  review_iff check_0c5515efa38c_46 e
example : tests check_0c5515efa38c_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三条（节选）　本市医疗保障事业应当以人民健康为中心，建设覆盖全民、统筹城乡、权责清晰、保障适度、可持续的多层次医疗保障体系，坚持保障水平与经济社会发展水平相适应，推进医疗、医保、医药协同发展和治理，保障人民群众获得高质量、有效率、能负担的医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5b2d44e722_3 : Rule :=
  ⟨"本市医疗保障事业", "本分句依上下文确定的适用主体", "", "以人民健康为中心，建设覆盖全民、统筹城乡、权责清晰、保障适度、可持续的多层次医疗保障体系，坚持保障水平与经济社会发展水平相适应，推进医疗、医保、医药协同发展和治理，保障人民群众获得高质量、有效率、能负担的医药服务", .duty⟩
theorem rule_ce5b2d44e722_3 (e : Evidence) :
    review check_ce5b2d44e722_3 e = outcome check_ce5b2d44e722_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5b2d44e722_3.context = .yes ∧ e.party check_ce5b2d44e722_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5b2d44e722_3.action = .yes ∧ qualification check_ce5b2d44e722_3 e = .yes :=
  review_iff check_ce5b2d44e722_3 e
example : tests check_ce5b2d44e722_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十五条（节选）　医疗机构应当公示药品、医用耗材价格等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5b2d44e722_35 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "公示药品、医用耗材价格等信息", .duty⟩
theorem rule_ce5b2d44e722_35 (e : Evidence) :
    review check_ce5b2d44e722_35 e = outcome check_ce5b2d44e722_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5b2d44e722_35.context = .yes ∧ e.party check_ce5b2d44e722_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5b2d44e722_35.action = .yes ∧ qualification check_ce5b2d44e722_35 e = .yes :=
  review_iff check_ce5b2d44e722_35 e
example : tests check_ce5b2d44e722_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十九条（节选）　医疗保障、卫生健康、民政、人力资源社会保障、教育、公安、退役军人事务、司法行政等部门，应当依托市大数据资源平台，依法及时共享出生、死亡、户籍、学籍等与医疗保障管理和服务相关的人员身份、参保状态等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5b2d44e722_49 : Rule :=
  ⟨"医疗保障、卫生健康、民政、人力资源社会保障、教育、公安、退役军人事务、司法行政等部门，", "本分句依上下文确定的适用主体", "", "依托市大数据资源平台，依法及时共享出生、死亡、户籍、学籍等与医疗保障管理和服务相关的人员身份、参保状态等信息", .duty⟩
theorem rule_ce5b2d44e722_49 (e : Evidence) :
    review check_ce5b2d44e722_49 e = outcome check_ce5b2d44e722_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5b2d44e722_49.context = .yes ∧ e.party check_ce5b2d44e722_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5b2d44e722_49.action = .yes ∧ qualification check_ce5b2d44e722_49 e = .yes :=
  review_iff check_ce5b2d44e722_49 e
example : tests check_ce5b2d44e722_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十四条（节选）　华侨在本市办理金融、教育、医疗、交通、电信、社会保险、财产登记以及房屋租赁和买卖、投资创业、住宿登记、机动车驾驶证申领等事项，需要提供身份证明的，可以凭本人的中华人民共和国护照证明身份。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16b1c498444e_24 : Rule :=
  ⟨"华侨在本市办理金融、教育、医疗、交通、电信、社会保险、财产登记以及房屋租赁和买卖、投资创业、住宿登记、机动车驾驶证申领等事项，需要提供身份证明的，", "本分句依上下文确定的适用主体", "", "凭本人的中华人民共和国护照证明身份", .choice⟩
theorem rule_16b1c498444e_24 (e : Evidence) :
    review check_16b1c498444e_24 e = outcome check_16b1c498444e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_16b1c498444e_24.context = .yes ∧ e.party check_16b1c498444e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16b1c498444e_24.action = .yes ∧ qualification check_16b1c498444e_24 e = .yes :=
  review_iff check_16b1c498444e_24 e
example : tests check_16b1c498444e_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十五条（节选）　监督检查部门在监督检查不正当竞争行为的过程中，对经营者的商业秘密，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8af45c92c0a_25 : Rule :=
  ⟨"监督检查部门在监督检查不正当竞争行为的过程中，对经营者的商业秘密，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_e8af45c92c0a_25 (e : Evidence) :
    review check_e8af45c92c0a_25 e = outcome check_e8af45c92c0a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8af45c92c0a_25.context = .yes ∧ e.party check_e8af45c92c0a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8af45c92c0a_25.action = .yes ∧ qualification check_e8af45c92c0a_25 e = .yes :=
  review_iff check_e8af45c92c0a_25 e
example : tests check_e8af45c92c0a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第十一条（节选）　市司法行政部门应当根据国家规定的司法鉴定登记事项，分别制定相应的登记规范，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48d2c42b3aa9_11 : Rule :=
  ⟨"市司法行政部门", "市司法行政部门", "", "根据国家规定的司法鉴定登记事项，分别制定相应的登记规范，并向社会公布", .duty⟩
theorem rule_48d2c42b3aa9_11 (e : Evidence) :
    review check_48d2c42b3aa9_11 e = outcome check_48d2c42b3aa9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_48d2c42b3aa9_11.context = .yes ∧ e.party check_48d2c42b3aa9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48d2c42b3aa9_11.action = .yes ∧ qualification check_48d2c42b3aa9_11 e = .yes :=
  review_iff check_48d2c42b3aa9_11 e
example : tests check_48d2c42b3aa9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十七条（节选）　司法鉴定人应当对鉴定过程进行实时记录并签名。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48d2c42b3aa9_27 : Rule :=
  ⟨"司法鉴定人", "本分句依上下文确定的适用主体", "", "对鉴定过程进行实时记录并签名", .duty⟩
theorem rule_48d2c42b3aa9_27 (e : Evidence) :
    review check_48d2c42b3aa9_27 e = outcome check_48d2c42b3aa9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_48d2c42b3aa9_27.context = .yes ∧ e.party check_48d2c42b3aa9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48d2c42b3aa9_27.action = .yes ∧ qualification check_48d2c42b3aa9_27 e = .yes :=
  review_iff check_48d2c42b3aa9_27 e
example : tests check_48d2c42b3aa9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四条（节选）　常务委员会行使监督职权应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，聚焦上海加快建设国际经济、金融、贸易、航运和科技创新“五个中心”的重要使命，增强监督实效，以高质量监督推动上海加快建成具有世界影响力的社会主义现代化国际大都市，在推进中国式现代化中充分发挥龙头带动和示范引领作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c63def2813fc_4 : Rule :=
  ⟨"常务委员会行使监督职权", "本分句依上下文确定的适用主体", "", "围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，聚焦上海加快建设国际经济、金融、贸易、航运和科技创新“五个中心”的重要使命，增强监督实效，以高质量监督推动上海加快建成具有世界影响力的社会主义现代化国际大都市，在推进中国式现代化中充分发挥龙头带动和示范引领作用", .duty⟩
theorem rule_c63def2813fc_4 (e : Evidence) :
    review check_c63def2813fc_4 e = outcome check_c63def2813fc_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c63def2813fc_4.context = .yes ∧ e.party check_c63def2813fc_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c63def2813fc_4.action = .yes ∧ qualification check_c63def2813fc_4 e = .yes :=
  review_iff check_c63def2813fc_4 e
example : tests check_c63def2813fc_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第九条（节选）　通知、声明、店堂告示等还应当设在醒目位置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6cf1b4271b6_9 : Rule :=
  ⟨"通知、声明、店堂告示等还", "本分句依上下文确定的适用主体", "", "设在醒目位置", .duty⟩
theorem rule_c6cf1b4271b6_9 (e : Evidence) :
    review check_c6cf1b4271b6_9 e = outcome check_c6cf1b4271b6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6cf1b4271b6_9.context = .yes ∧ e.party check_c6cf1b4271b6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6cf1b4271b6_9.action = .yes ∧ qualification check_c6cf1b4271b6_9 e = .yes :=
  review_iff check_c6cf1b4271b6_9 e
example : tests check_c6cf1b4271b6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第二十五条（节选）　农业农村、绿化市容部门应当按照各自职责加强农用地农药、化肥使用总量控制，组织开展农药、化肥、农用薄膜等农业投入品调查核算，对农业投入品的安全合理使用进行指导和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8b94bdea824c_25 : Rule :=
  ⟨"农业农村、绿化市容部门", "农业农村、绿化市容部门", "", "按照各自职责加强农用地农药、化肥使用总量控制，组织开展农药、化肥、农用薄膜等农业投入品调查核算，对农业投入品的安全合理使用进行指导和管理", .duty⟩
theorem rule_8b94bdea824c_25 (e : Evidence) :
    review check_8b94bdea824c_25 e = outcome check_8b94bdea824c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b94bdea824c_25.context = .yes ∧ e.party check_8b94bdea824c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b94bdea824c_25.action = .yes ∧ qualification check_8b94bdea824c_25 e = .yes :=
  review_iff check_8b94bdea824c_25 e
example : tests check_8b94bdea824c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第二十五条（节选）　新建、改建、扩建的城市道路交付使用后五年内或者大修的城市道路竣工后三年内不得挖掘；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_228b198d9dc6_25 : Rule :=
  ⟨"新建、改建、扩建的城市道路交付使用后五年内或者大修的城市道路竣工后三年内", "本分句依上下文确定的适用主体", "", "挖掘", .ban⟩
theorem rule_228b198d9dc6_25 (e : Evidence) :
    review check_228b198d9dc6_25 e = outcome check_228b198d9dc6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_228b198d9dc6_25.context = .yes ∧ e.party check_228b198d9dc6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_228b198d9dc6_25.action = .yes ∧ qualification check_228b198d9dc6_25 e = .yes :=
  review_iff check_228b198d9dc6_25 e
example : tests check_228b198d9dc6_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第三十条（节选）　文化娱乐场所的经营者，宾馆、旅馆等提供住宿服务的场所经营者，房屋出租人发现场所有卖淫嫖娼或者其他侵害妇女权益的违法犯罪行为，应当及时向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60170d42a2fb_30 : Rule :=
  ⟨"文化娱乐场所的经营者，宾馆、旅馆等提供住宿服务的场所经营者，房屋出租人发现场所有卖淫嫖娼或者其他侵害妇女权益的违法犯罪行为，", "本分句依上下文确定的适用主体", "及时", "向公安机关报告", .duty⟩
theorem rule_60170d42a2fb_30 (e : Evidence) :
    review check_60170d42a2fb_30 e = outcome check_60170d42a2fb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_60170d42a2fb_30.context = .yes ∧ e.party check_60170d42a2fb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60170d42a2fb_30.action = .yes ∧ qualification check_60170d42a2fb_30 e = .yes :=
  review_iff check_60170d42a2fb_30 e
example : tests check_60170d42a2fb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十五条（节选）　侵害妇女合法权益，导致社会公共利益受损的，检察机关可以发出检察建议；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60170d42a2fb_65 : Rule :=
  ⟨"侵害妇女合法权益，导致社会公共利益受损的", "检察机关", "", "发出检察建议", .choice⟩
theorem rule_60170d42a2fb_65 (e : Evidence) :
    review check_60170d42a2fb_65 e = outcome check_60170d42a2fb_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_60170d42a2fb_65.context = .yes ∧ e.party check_60170d42a2fb_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60170d42a2fb_65.action = .yes ∧ qualification check_60170d42a2fb_65 e = .yes :=
  review_iff check_60170d42a2fb_65 e
example : tests check_60170d42a2fb_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十条（节选）　幼儿园和托育机构应当合理安排在园在托儿童一日生活，科学合理安排营养膳食、体格锻炼，保证户外活动时间、效果与质量；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1af9d7fab8a_30 : Rule :=
  ⟨"幼儿园和托育机构", "幼儿园和托育机构", "", "合理安排在园在托儿童一日生活，科学合理安排营养膳食、体格锻炼，保证户外活动时间、效果与质量", .duty⟩
theorem rule_c1af9d7fab8a_30 (e : Evidence) :
    review check_c1af9d7fab8a_30 e = outcome check_c1af9d7fab8a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1af9d7fab8a_30.context = .yes ∧ e.party check_c1af9d7fab8a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1af9d7fab8a_30.action = .yes ∧ qualification check_c1af9d7fab8a_30 e = .yes :=
  review_iff check_c1af9d7fab8a_30 e
example : tests check_c1af9d7fab8a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二十六条（节选）　负有安全生产监督管理职责的部门应当完善受理、核查、处理、协调、督办、移送、答复、奖励、统计、报告等处置流程，及时处理报告或者举报，并对报告人、举报人的信息予以保密，保护报告人、举报人的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52431c4bad2c_26 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "完善受理、核查、处理、协调、督办、移送、答复、奖励、统计、报告等处置流程，及时处理报告或者举报，并对报告人、举报人的信息予以保密，保护报告人、举报人的合法权益", .duty⟩
theorem rule_52431c4bad2c_26 (e : Evidence) :
    review check_52431c4bad2c_26 e = outcome check_52431c4bad2c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_26.context = .yes ∧ e.party check_52431c4bad2c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_26.action = .yes ∧ qualification check_52431c4bad2c_26 e = .yes :=
  review_iff check_52431c4bad2c_26 e
example : tests check_52431c4bad2c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十八条（节选）　安全生产委员会至少每季度召开一次会议，会议应当有书面记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52431c4bad2c_38 : Rule :=
  ⟨"安全生产委员会至少每季度召开一次会议", "会议", "", "有书面记录", .duty⟩
theorem rule_52431c4bad2c_38 (e : Evidence) :
    review check_52431c4bad2c_38 e = outcome check_52431c4bad2c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_38.context = .yes ∧ e.party check_52431c4bad2c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_38.action = .yes ∧ qualification check_52431c4bad2c_38 e = .yes :=
  review_iff check_52431c4bad2c_38 e
example : tests check_52431c4bad2c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十九条（节选）　生产经营单位应当根据法律、法规规定，结合所在行业、领域的安全风险情况，以及本单位从业人员状况，合理设置安全生产管理机构或者配备安全生产管理人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52431c4bad2c_39 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "根据法律、法规规定，结合所在行业、领域的安全风险情况，以及本单位从业人员状况，合理设置安全生产管理机构或者配备安全生产管理人员", .duty⟩
theorem rule_52431c4bad2c_39 (e : Evidence) :
    review check_52431c4bad2c_39 e = outcome check_52431c4bad2c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_39.context = .yes ∧ e.party check_52431c4bad2c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_39.action = .yes ∧ qualification check_52431c4bad2c_39 e = .yes :=
  review_iff check_52431c4bad2c_39 e
example : tests check_52431c4bad2c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十条（节选）　负有安全生产监督管理职责的部门应当加强对建设单位验收活动和验收结果的监督核查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52431c4bad2c_50 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "加强对建设单位验收活动和验收结果的监督核查", .duty⟩
theorem rule_52431c4bad2c_50 (e : Evidence) :
    review check_52431c4bad2c_50 e = outcome check_52431c4bad2c_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_50.context = .yes ∧ e.party check_52431c4bad2c_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_50.action = .yes ∧ qualification check_52431c4bad2c_50 e = .yes :=
  review_iff check_52431c4bad2c_50 e
example : tests check_52431c4bad2c_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十一条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52431c4bad2c_51 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议", .duty⟩
theorem rule_52431c4bad2c_51 (e : Evidence) :
    review check_52431c4bad2c_51 e = outcome check_52431c4bad2c_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_51.context = .yes ∧ e.party check_52431c4bad2c_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_51.action = .yes ∧ qualification check_52431c4bad2c_51 e = .yes :=
  review_iff check_52431c4bad2c_51 e
example : tests check_52431c4bad2c_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十七条（节选）　工业园区等功能区应当制定年度安全生产监督检查计划，按照职责对区域内生产经营单位的安全生产工作开展监督检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52431c4bad2c_67 : Rule :=
  ⟨"工业园区等功能区", "本分句依上下文确定的适用主体", "", "制定年度安全生产监督检查计划，按照职责对区域内生产经营单位的安全生产工作开展监督检查", .duty⟩
theorem rule_52431c4bad2c_67 (e : Evidence) :
    review check_52431c4bad2c_67 e = outcome check_52431c4bad2c_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_67.context = .yes ∧ e.party check_52431c4bad2c_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_67.action = .yes ∧ qualification check_52431c4bad2c_67 e = .yes :=
  review_iff check_52431c4bad2c_67 e
example : tests check_52431c4bad2c_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第十六条（节选）　村民会议向村民代表会议授权，应当通过召开村民会议或者书面征求村民意见的形式进行，或者在村民自治章程中予以明确。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0fb7a48fcc14_16 : Rule :=
  ⟨"村民会议向村民代表会议授权，", "本分句依上下文确定的适用主体", "", "通过召开村民会议或者书面征求村民意见的形式进行，或者在村民自治章程中予以明确", .duty⟩
theorem rule_0fb7a48fcc14_16 (e : Evidence) :
    review check_0fb7a48fcc14_16 e = outcome check_0fb7a48fcc14_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fb7a48fcc14_16.context = .yes ∧ e.party check_0fb7a48fcc14_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fb7a48fcc14_16.action = .yes ∧ qualification check_0fb7a48fcc14_16 e = .yes :=
  review_iff check_0fb7a48fcc14_16 e
example : tests check_0fb7a48fcc14_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第九条（节选）　残疾评定申请人对医疗机构的残疾评定结论有异议的，可以按照本市有关规定，申请残疾复查鉴定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_017a46b6a220_9 : Rule :=
  ⟨"残疾评定申请人对医疗机构的残疾评定结论有异议的，", "本分句依上下文确定的适用主体", "", "按照本市有关规定，申请残疾复查鉴定", .choice⟩
theorem rule_017a46b6a220_9 (e : Evidence) :
    review check_017a46b6a220_9 e = outcome check_017a46b6a220_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_017a46b6a220_9.context = .yes ∧ e.party check_017a46b6a220_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_017a46b6a220_9.action = .yes ∧ qualification check_017a46b6a220_9 e = .yes :=
  review_iff check_017a46b6a220_9 e
example : tests check_017a46b6a220_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第十条（节选）　经有关医疗机构评定或者经残疾鉴定机构鉴定为残疾的人员，可以向户籍所在地的区残疾人联合会领取残疾人证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_017a46b6a220_10 : Rule :=
  ⟨"经有关医疗机构评定或者经残疾鉴定机构鉴定为残疾的人员，", "本分句依上下文确定的适用主体", "", "向户籍所在地的区残疾人联合会领取残疾人证", .choice⟩
theorem rule_017a46b6a220_10 (e : Evidence) :
    review check_017a46b6a220_10 e = outcome check_017a46b6a220_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_017a46b6a220_10.context = .yes ∧ e.party check_017a46b6a220_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_017a46b6a220_10.action = .yes ∧ qualification check_017a46b6a220_10 e = .yes :=
  review_iff check_017a46b6a220_10 e
example : tests check_017a46b6a220_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第五条（节选）　市和区人民政府有关部门应当按照各自职责，设立或者明确工作机构，做好突发事件应对工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65cd11a7a5ee_5 : Rule :=
  ⟨"市和区人民政府有关部门", "市和区人民政府有关部门", "", "按照各自职责，设立或者明确工作机构，做好突发事件应对工作", .duty⟩
theorem rule_65cd11a7a5ee_5 (e : Evidence) :
    review check_65cd11a7a5ee_5 e = outcome check_65cd11a7a5ee_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_65cd11a7a5ee_5.context = .yes ∧ e.party check_65cd11a7a5ee_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65cd11a7a5ee_5.action = .yes ∧ qualification check_65cd11a7a5ee_5 e = .yes :=
  review_iff check_65cd11a7a5ee_5 e
example : tests check_65cd11a7a5ee_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十二条（节选）　区人民政府及其有关部门，乡、镇人民政府和街道办事处，居民委员会和村民委员会应当及时调解处理可能引发社会安全事件的矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65cd11a7a5ee_12 : Rule :=
  ⟨"区人民政府及其有关部门，乡、镇人民政府和街道办事处", "居民委员会和村民委员会", "及时", "调解处理可能引发社会安全事件的矛盾纠纷", .duty⟩
theorem rule_65cd11a7a5ee_12 (e : Evidence) :
    review check_65cd11a7a5ee_12 e = outcome check_65cd11a7a5ee_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_65cd11a7a5ee_12.context = .yes ∧ e.party check_65cd11a7a5ee_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65cd11a7a5ee_12.action = .yes ∧ qualification check_65cd11a7a5ee_12 e = .yes :=
  review_iff check_65cd11a7a5ee_12 e
example : tests check_65cd11a7a5ee_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十一条（节选）　其他单位、成年人对他人在受到突发事件影响时的紧急求助，应当在力所能及的范围内予以必要的帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65cd11a7a5ee_31 : Rule :=
  ⟨"其他单位、成年人对他人在受到突发事件影响时的紧急求助，", "本分句依上下文确定的适用主体", "", "在力所能及的范围内予以必要的帮助", .duty⟩
theorem rule_65cd11a7a5ee_31 (e : Evidence) :
    review check_65cd11a7a5ee_31 e = outcome check_65cd11a7a5ee_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_65cd11a7a5ee_31.context = .yes ∧ e.party check_65cd11a7a5ee_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65cd11a7a5ee_31.action = .yes ∧ qualification check_65cd11a7a5ee_31 e = .yes :=
  review_iff check_65cd11a7a5ee_31 e
example : tests check_65cd11a7a5ee_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十五条（节选）　对依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb353d980f9d_15 : Rule :=
  ⟨"对依法举行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_eb353d980f9d_15 (e : Evidence) :
    review check_eb353d980f9d_15 e = outcome check_eb353d980f9d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb353d980f9d_15.context = .yes ∧ e.party check_eb353d980f9d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb353d980f9d_15.action = .yes ∧ qualification check_eb353d980f9d_15 e = .yes :=
  review_iff check_eb353d980f9d_15 e
example : tests check_eb353d980f9d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二十二条（节选）　非本市常住户口或者寄住户口的公民在本市发动、组织集会、游行、示威的，公安机关有权予以拘留或者强行遣回原地。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb353d980f9d_22 : Rule :=
  ⟨"非本市常住户口或者寄住户口的公民在本市发动、组织集会、游行、示威的", "公安机关", "", "予以拘留或者强行遣回原地", .right⟩
theorem rule_eb353d980f9d_22 (e : Evidence) :
    review check_eb353d980f9d_22 e = outcome check_eb353d980f9d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb353d980f9d_22.context = .yes ∧ e.party check_eb353d980f9d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb353d980f9d_22.action = .yes ∧ qualification check_eb353d980f9d_22 e = .yes :=
  review_iff check_eb353d980f9d_22 e
example : tests check_eb353d980f9d_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第二条（节选）　在本市行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会均应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_104aa92e6ec7_2 : Rule :=
  ⟨"在本市行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会均", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_104aa92e6ec7_2 (e : Evidence) :
    review check_104aa92e6ec7_2 e = outcome check_104aa92e6ec7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_104aa92e6ec7_2.context = .yes ∧ e.party check_104aa92e6ec7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_104aa92e6ec7_2.action = .yes ∧ qualification check_104aa92e6ec7_2 e = .yes :=
  review_iff check_104aa92e6ec7_2 e
example : tests check_104aa92e6ec7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十八条（节选）　以对高危险性体育项目进行健身指导为职业的社会体育指导人员，应当依照国家有关规定取得职业资格证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35b03af98b37_38 : Rule :=
  ⟨"以对高危险性体育项目进行健身指导为职业的社会体育指导人员，", "本分句依上下文确定的适用主体", "", "依照国家有关规定取得职业资格证书", .duty⟩
theorem rule_35b03af98b37_38 (e : Evidence) :
    review check_35b03af98b37_38 e = outcome check_35b03af98b37_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b03af98b37_38.context = .yes ∧ e.party check_35b03af98b37_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b03af98b37_38.action = .yes ∧ qualification check_35b03af98b37_38 e = .yes :=
  review_iff check_35b03af98b37_38 e
example : tests check_35b03af98b37_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第六十八条（节选）　建设行政管理部门和其他有关部门在监督检查中发现勘察、设计、施工、监理、检测等单位不再符合相应资质条件的，应当责令其限期改正，整改期间暂停承接业务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7062fcb715b_68 : Rule :=
  ⟨"建设行政管理部门和其他有关部门在监督检查中发现勘察、设计、施工、监理、检测等单位不再符合相应资质条件的，", "本分句依上下文确定的适用主体", "", "责令其限期改正，整改期间暂停承接业务", .duty⟩
theorem rule_d7062fcb715b_68 (e : Evidence) :
    review check_d7062fcb715b_68 e = outcome check_d7062fcb715b_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7062fcb715b_68.context = .yes ∧ e.party check_d7062fcb715b_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7062fcb715b_68.action = .yes ∧ qualification check_d7062fcb715b_68 e = .yes :=
  review_iff check_d7062fcb715b_68 e
example : tests check_d7062fcb715b_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第七条（节选）　公安、卫生、人事、劳动、民政、财政、教育、交通、工商行政、新闻出版、广播电视等政府有关职能部门，应当按照各自职责做好征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_881baf7c18cf_7 : Rule :=
  ⟨"公安、卫生、人事、劳动、民政、财政、教育、交通、工商行政、新闻出版、广播电视等政府有关职能部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好征兵工作", .duty⟩
theorem rule_881baf7c18cf_7 (e : Evidence) :
    review check_881baf7c18cf_7 e = outcome check_881baf7c18cf_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_7.context = .yes ∧ e.party check_881baf7c18cf_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_7.action = .yes ∧ qualification check_881baf7c18cf_7 e = .yes :=
  review_iff check_881baf7c18cf_7 e
example : tests check_881baf7c18cf_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十六条（节选）　兵役证不得转借、涂改和伪造。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_881baf7c18cf_16 : Rule :=
  ⟨"兵役证", "本分句依上下文确定的适用主体", "", "转借、涂改和伪造", .ban⟩
theorem rule_881baf7c18cf_16 (e : Evidence) :
    review check_881baf7c18cf_16 e = outcome check_881baf7c18cf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_16.context = .yes ∧ e.party check_881baf7c18cf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_16.action = .yes ∧ qualification check_881baf7c18cf_16 e = .yes :=
  review_iff check_881baf7c18cf_16 e
example : tests check_881baf7c18cf_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十九条（节选）　当年经兵役登记确定的应征公民，在年度征兵工作结束前，未经市人民政府征兵办公室批准，不得出境。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_881baf7c18cf_19 : Rule :=
  ⟨"当年经兵役登记确定的应征公民，在年度征兵工作结束前，未经市人民政府征兵办公室批准，", "本分句依上下文确定的适用主体", "", "出境", .ban⟩
theorem rule_881baf7c18cf_19 (e : Evidence) :
    review check_881baf7c18cf_19 e = outcome check_881baf7c18cf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_19.context = .yes ∧ e.party check_881baf7c18cf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_19.action = .yes ∧ qualification check_881baf7c18cf_19 e = .yes :=
  review_iff check_881baf7c18cf_19 e
example : tests check_881baf7c18cf_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十三条（节选）　应征公民参加体格检查应当视为出勤。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_881baf7c18cf_23 : Rule :=
  ⟨"应征公民参加体格检查", "本分句依上下文确定的适用主体", "", "视为出勤", .duty⟩
theorem rule_881baf7c18cf_23 (e : Evidence) :
    review check_881baf7c18cf_23 e = outcome check_881baf7c18cf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_23.context = .yes ∧ e.party check_881baf7c18cf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_23.action = .yes ∧ qualification check_881baf7c18cf_23 e = .yes :=
  review_iff check_881baf7c18cf_23 e
example : tests check_881baf7c18cf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十六条（节选）　区、县人民政府征兵办公室应当根据应征公民所在乡、镇人民政府、街道办事处或者单位的意见，召集体格检查、政治审查等部门以及接兵部队集体审定兵员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_881baf7c18cf_26 : Rule :=
  ⟨"区、县人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "根据应征公民所在乡、镇人民政府、街道办事处或者单位的意见，召集体格检查、政治审查等部门以及接兵部队集体审定兵员", .duty⟩
theorem rule_881baf7c18cf_26 (e : Evidence) :
    review check_881baf7c18cf_26 e = outcome check_881baf7c18cf_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_26.context = .yes ∧ e.party check_881baf7c18cf_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_26.action = .yes ∧ qualification check_881baf7c18cf_26 e = .yes :=
  review_iff check_881baf7c18cf_26 e
example : tests check_881baf7c18cf_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十条（节选）　各级征兵办公室应当为部队接兵人员提供工作条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_881baf7c18cf_30 : Rule :=
  ⟨"各级征兵办公室", "本分句依上下文确定的适用主体", "", "为部队接兵人员提供工作条件", .duty⟩
theorem rule_881baf7c18cf_30 (e : Evidence) :
    review check_881baf7c18cf_30 e = outcome check_881baf7c18cf_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_30.context = .yes ∧ e.party check_881baf7c18cf_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_30.action = .yes ∧ qualification check_881baf7c18cf_30 e = .yes :=
  review_iff check_881baf7c18cf_30 e
example : tests check_881baf7c18cf_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第二十三条（节选）　志愿服务组织一般应当避免安排志愿者从事需要承担重大管理责任、经济责任或者具有较大人身伤害风险的服务活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfa4b7a34e12_23 : Rule :=
  ⟨"志愿服务组织一般", "本分句依上下文确定的适用主体", "", "避免安排志愿者从事需要承担重大管理责任、经济责任或者具有较大人身伤害风险的服务活动", .duty⟩
theorem rule_bfa4b7a34e12_23 (e : Evidence) :
    review check_bfa4b7a34e12_23 e = outcome check_bfa4b7a34e12_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfa4b7a34e12_23.context = .yes ∧ e.party check_bfa4b7a34e12_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfa4b7a34e12_23.action = .yes ∧ qualification check_bfa4b7a34e12_23 e = .yes :=
  review_iff check_bfa4b7a34e12_23 e
example : tests check_bfa4b7a34e12_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十六条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件时，慈善组织应当根据政府及其有关部门的引导和提供的需求信息，依法开展慈善募捐活动，建立募集款物接收、发放快速便捷通道，及时发布相关信息，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72788648042_26 : Rule :=
  ⟨"发生重大自然灾害、事故灾难和公共卫生事件等突发事件时", "慈善组织", "", "根据政府及其有关部门的引导和提供的需求信息，依法开展慈善募捐活动，建立募集款物接收、发放快速便捷通道，及时发布相关信息，接受社会监督", .duty⟩
theorem rule_c72788648042_26 (e : Evidence) :
    review check_c72788648042_26 e = outcome check_c72788648042_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72788648042_26.context = .yes ∧ e.party check_c72788648042_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72788648042_26.action = .yes ∧ qualification check_c72788648042_26 e = .yes :=
  review_iff check_c72788648042_26 e
example : tests check_c72788648042_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六十条（节选）　民政部门应当会同教育、人力资源社会保障等部门制定慈善人才培养政策，建立慈善人才目录和人才库；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c72788648042_60 : Rule :=
  ⟨"民政部门", "民政部门", "", "会同教育、人力资源社会保障等部门制定慈善人才培养政策，建立慈善人才目录和人才库", .duty⟩
theorem rule_c72788648042_60 (e : Evidence) :
    review check_c72788648042_60 e = outcome check_c72788648042_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72788648042_60.context = .yes ∧ e.party check_c72788648042_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72788648042_60.action = .yes ∧ qualification check_c72788648042_60 e = .yes :=
  review_iff check_c72788648042_60 e
example : tests check_c72788648042_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十四条（节选）　监测单位在监测过程中发现监测指标达到监测控制限值时，应当立即通知施工单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efc9d9465cf8_44 : Rule :=
  ⟨"监测单位在监测过程中发现监测指标达到监测控制限值时，", "本分句依上下文确定的适用主体", "立即", "通知施工单位", .duty⟩
theorem rule_efc9d9465cf8_44 (e : Evidence) :
    review check_efc9d9465cf8_44 e = outcome check_efc9d9465cf8_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_efc9d9465cf8_44.context = .yes ∧ e.party check_efc9d9465cf8_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efc9d9465cf8_44.action = .yes ∧ qualification check_efc9d9465cf8_44 e = .yes :=
  review_iff check_efc9d9465cf8_44 e
example : tests check_efc9d9465cf8_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二条（节选）　本市推进国际贸易中心建设，应当全面对接国际高标准经贸规则，升级货物贸易，创新服务贸易，发展数字贸易，推动贸易数字化绿色化，提升贸易自由化便利化水平，促进内外贸一体化，统筹发展和安全，营造公平、非歧视、可预期的贸易环境，将上海国际贸易中心建设成为全球产业链、供应链、价值链的重要枢纽。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fad0a1087d9_2 : Rule :=
  ⟨"本市推进国际贸易中心建设，", "本分句依上下文确定的适用主体", "", "全面对接国际高标准经贸规则，升级货物贸易，创新服务贸易，发展数字贸易，推动贸易数字化绿色化，提升贸易自由化便利化水平，促进内外贸一体化，统筹发展和安全，营造公平、非歧视、可预期的贸易环境，将上海国际贸易中心建设成为全球产业链、供应链、价值链的重要枢纽", .duty⟩
theorem rule_3fad0a1087d9_2 (e : Evidence) :
    review check_3fad0a1087d9_2 e = outcome check_3fad0a1087d9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fad0a1087d9_2.context = .yes ∧ e.party check_3fad0a1087d9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fad0a1087d9_2.action = .yes ∧ qualification check_3fad0a1087d9_2 e = .yes :=
  review_iff check_3fad0a1087d9_2 e
example : tests check_3fad0a1087d9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十三条（节选）　市商务、市场监管等部门应当鼓励出口企业与国内商贸流通企业对接，支持企业按照同线同标同质（以下简称“三同”）要求生产出口和内销产品，鼓励企业对其产品满足“三同”要求作出自我声明或者委托第三方机构进行认证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fad0a1087d9_33 : Rule :=
  ⟨"市商务、市场监管等部门", "市商务、市场监管等部门", "", "鼓励出口企业与国内商贸流通企业对接，支持企业按照同线同标同质（以下简称“三同”）要求生产出口和内销产品，鼓励企业对其产品满足“三同”要求作出自我声明或者委托第三方机构进行认证", .duty⟩
theorem rule_3fad0a1087d9_33 (e : Evidence) :
    review check_3fad0a1087d9_33 e = outcome check_3fad0a1087d9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fad0a1087d9_33.context = .yes ∧ e.party check_3fad0a1087d9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fad0a1087d9_33.action = .yes ∧ qualification check_3fad0a1087d9_33 e = .yes :=
  review_iff check_3fad0a1087d9_33 e
example : tests check_3fad0a1087d9_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第四条（节选）　本市推进科技创新中心建设，应当坚持深化体制机制改革，以制度创新推进保障科技创新；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4201e9beaee2_4 : Rule :=
  ⟨"本市推进科技创新中心建设，", "本分句依上下文确定的适用主体", "", "坚持深化体制机制改革，以制度创新推进保障科技创新", .duty⟩
theorem rule_4201e9beaee2_4 (e : Evidence) :
    review check_4201e9beaee2_4 e = outcome check_4201e9beaee2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4201e9beaee2_4.context = .yes ∧ e.party check_4201e9beaee2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4201e9beaee2_4.action = .yes ∧ qualification check_4201e9beaee2_4 e = .yes :=
  review_iff check_4201e9beaee2_4 e
example : tests check_4201e9beaee2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第十九条（节选）　科研事业单位应当加强基础研究和应用基础研究，提升原始创新能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4201e9beaee2_19 : Rule :=
  ⟨"科研事业单位", "科研事业单位", "", "加强基础研究和应用基础研究，提升原始创新能力", .duty⟩
theorem rule_4201e9beaee2_19 (e : Evidence) :
    review check_4201e9beaee2_19 e = outcome check_4201e9beaee2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4201e9beaee2_19.context = .yes ∧ e.party check_4201e9beaee2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4201e9beaee2_19.action = .yes ∧ qualification check_4201e9beaee2_19 e = .yes :=
  review_iff check_4201e9beaee2_19 e
example : tests check_4201e9beaee2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十八条（节选）　海外研发机构和科学家与本市各类创新主体，可以按照规定联合申报本市科技计划项目。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4201e9beaee2_28 : Rule :=
  ⟨"海外研发机构和科学家与本市各类创新主体，", "本分句依上下文确定的适用主体", "", "按照规定联合申报本市科技计划项目", .choice⟩
theorem rule_4201e9beaee2_28 (e : Evidence) :
    review check_4201e9beaee2_28 e = outcome check_4201e9beaee2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4201e9beaee2_28.context = .yes ∧ e.party check_4201e9beaee2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4201e9beaee2_28.action = .yes ∧ qualification check_4201e9beaee2_28 e = .yes :=
  review_iff check_4201e9beaee2_28 e
example : tests check_4201e9beaee2_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十八条（节选）　在文物保护单位的建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_016c7267f7f9_18 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "破坏文物保护单位的历史风貌", .ban⟩
theorem rule_016c7267f7f9_18 (e : Evidence) :
    review check_016c7267f7f9_18 e = outcome check_016c7267f7f9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_016c7267f7f9_18.context = .yes ∧ e.party check_016c7267f7f9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016c7267f7f9_18.action = .yes ∧ qualification check_016c7267f7f9_18 e = .yes :=
  review_iff check_016c7267f7f9_18 e
example : tests check_016c7267f7f9_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十二条（节选）　市农业农村、商务等部门应当加强对果蔬生产基地、农贸市场、标准化菜场、超市的管理，积极推行净菜上市。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_041a6a6c507b_22 : Rule :=
  ⟨"市农业农村、商务等部门", "市农业农村、商务等部门", "", "加强对果蔬生产基地、农贸市场、标准化菜场、超市的管理，积极推行净菜上市", .duty⟩
theorem rule_041a6a6c507b_22 (e : Evidence) :
    review check_041a6a6c507b_22 e = outcome check_041a6a6c507b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_041a6a6c507b_22.context = .yes ∧ e.party check_041a6a6c507b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_041a6a6c507b_22.action = .yes ∧ qualification check_041a6a6c507b_22 e = .yes :=
  review_iff check_041a6a6c507b_22 e
example : tests check_041a6a6c507b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四条（节选）　政府、社会、学校和家庭应当树立正确的成才观，优化完善评价理念，培养未成年人健康体格、人格、性格，营造人人皆可成才、人人尽展其才的良好环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c997d5bb5253_4 : Rule :=
  ⟨"政府、社会、学校和家庭", "本分句依上下文确定的适用主体", "", "树立正确的成才观，优化完善评价理念，培养未成年人健康体格、人格、性格，营造人人皆可成才、人人尽展其才的良好环境", .duty⟩
theorem rule_c997d5bb5253_4 (e : Evidence) :
    review check_c997d5bb5253_4 e = outcome check_c997d5bb5253_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_4.context = .yes ∧ e.party check_c997d5bb5253_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_4.action = .yes ∧ qualification check_c997d5bb5253_4 e = .yes :=
  review_iff check_c997d5bb5253_4 e
example : tests check_c997d5bb5253_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十四条（节选）　教育部门应当指导学校加强未成年学生心理健康教育，规范开展学生心理健康状况评估与监测工作，加强早期发现和及时干预。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c997d5bb5253_64 : Rule :=
  ⟨"教育部门", "教育部门", "", "指导学校加强未成年学生心理健康教育，规范开展学生心理健康状况评估与监测工作，加强早期发现和及时干预", .duty⟩
theorem rule_c997d5bb5253_64 (e : Evidence) :
    review check_c997d5bb5253_64 e = outcome check_c997d5bb5253_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_64.context = .yes ∧ e.party check_c997d5bb5253_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_64.action = .yes ∧ qualification check_c997d5bb5253_64 e = .yes :=
  review_iff check_c997d5bb5253_64 e
example : tests check_c997d5bb5253_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十八条（节选）　对存在监护缺失或者监护不当情形的家庭，民政部门、公安机关、人民法院、人民检察院等应当根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展家庭监护能力评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c997d5bb5253_78 : Rule :=
  ⟨"对存在监护缺失或者监护不当情形的家庭，民政部门、公安机关、人民法院、人民检察院等", "本分句依上下文确定的适用主体", "", "根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展家庭监护能力评估", .duty⟩
theorem rule_c997d5bb5253_78 (e : Evidence) :
    review check_c997d5bb5253_78 e = outcome check_c997d5bb5253_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_78.context = .yes ∧ e.party check_c997d5bb5253_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_78.action = .yes ∧ qualification check_c997d5bb5253_78 e = .yes :=
  review_iff check_c997d5bb5253_78 e
example : tests check_c997d5bb5253_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
