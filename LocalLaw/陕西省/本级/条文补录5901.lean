import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第七条（节选）　省人民政府组织领导自贸试验区建设和管理工作，按照统筹管理、分级负责的原则，
并列原则分项复核
-/
def check_614625c854e5_7 : Rule :=
  ⟨"省人民政府组织领导自贸试验区建设和管理工作，", "按照", "统筹管理", "分级负责", []⟩
theorem rule_614625c854e5_7 (e : Evidence) :
    review check_614625c854e5_7 e = .met ↔ confirmed check_614625c854e5_7 e :=
  met_iff check_614625c854e5_7 e
example : tests check_614625c854e5_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三条（节选）　专利工作遵循激励创造、有效应用、依法保护、科学管理、完善服务的原则。
多项原则分项复核
-/
def check_f7f5119d8a14_3 : Rule :=
  ⟨"专利工作", "遵循", "激励创造", "有效应用", ["依法保护", "科学管理", "完善服务"]⟩
theorem rule_f7f5119d8a14_3 (e : Evidence) :
    review check_f7f5119d8a14_3 e = .met ↔ confirmed check_f7f5119d8a14_3 e :=
  met_iff check_f7f5119d8a14_3 e
example : tests check_f7f5119d8a14_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十四条（节选）　设计村民住宅坚持适用、经济、美观、安全、卫生、方便的原则，
多项原则分项复核
-/
def check_8cf4d2f42fa4_34 : Rule :=
  ⟨"设计村民住宅", "坚持", "适用", "经济", ["美观", "安全", "卫生", "方便"]⟩
theorem rule_8cf4d2f42fa4_34 (e : Evidence) :
    review check_8cf4d2f42fa4_34 e = .met ↔ confirmed check_8cf4d2f42fa4_34 e :=
  met_iff check_8cf4d2f42fa4_34 e
example : tests check_8cf4d2f42fa4_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第五条（节选）　实行市场调节价的商品和服务价格，由经营者依据生产经营成本和市场供求状况，遵循公平、合法和诚信原则，
并列原则分项复核
-/
def check_1a4f310e09fc_5 : Rule :=
  ⟨"实行市场调节价的商品和服务价格，由经营者依据生产经营成本和市场供求状况，", "遵循", "公平", "合法和诚信", []⟩
theorem rule_1a4f310e09fc_5 (e : Evidence) :
    review check_1a4f310e09fc_5 e = .met ↔ confirmed check_1a4f310e09fc_5 e :=
  met_iff check_1a4f310e09fc_5 e
example : tests check_1a4f310e09fc_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十七条（节选）　政府定价遵循合法、公平、公开和效率的原则，
多项原则分项复核
-/
def check_1a4f310e09fc_17 : Rule :=
  ⟨"政府定价", "遵循", "合法", "公平", ["公开和效率"]⟩
theorem rule_1a4f310e09fc_17 (e : Evidence) :
    review check_1a4f310e09fc_17 e = .met ↔ confirmed check_1a4f310e09fc_17 e :=
  met_iff check_1a4f310e09fc_17 e
example : tests check_1a4f310e09fc_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新规律和市场规律，发挥企业的主体作用与政府引导作用，体现知识价值分配导向，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_5ca6a00e416d_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新规律和市场规律，发挥企业的主体作用与政府引导作用，体现知识价值分配导向，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_5ca6a00e416d_3 (e : Evidence) :
    review check_5ca6a00e416d_3 e = .met ↔ confirmed check_5ca6a00e416d_3 e :=
  met_iff check_5ca6a00e416d_3 e
example : tests check_5ca6a00e416d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第三条（节选）　全民健身应当以人民健康为中心，坚持科学文明、共建共享、因地制宜、方便群众的原则，
多项原则分项复核
-/
def check_754ec10b081f_3 : Rule :=
  ⟨"全民健身应当以人民健康为中心，", "坚持", "科学文明", "共建共享", ["因地制宜", "方便群众"]⟩
theorem rule_754ec10b081f_3 (e : Evidence) :
    review check_754ec10b081f_3 e = .met ↔ confirmed check_754ec10b081f_3 e :=
  met_iff check_754ec10b081f_3 e
example : tests check_754ec10b081f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第四条（节选）　公路路政实行统一管理、分级负责的原则。
并列原则分项复核
-/
def check_ac112346eb59_4 : Rule :=
  ⟨"公路路政", "实行", "统一管理", "分级负责", []⟩
theorem rule_ac112346eb59_4 (e : Evidence) :
    review check_ac112346eb59_4 e = .met ↔ confirmed check_ac112346eb59_4 e :=
  met_iff check_ac112346eb59_4 e
example : tests check_ac112346eb59_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第三条（节选）　养老服务应当坚持以人民为中心的发展思想，坚持党委领导、政府主导、保障基本、普惠多样、社会协同的原则，
多项原则分项复核
-/
def check_a2b3d4085241_3 : Rule :=
  ⟨"养老服务应当坚持以人民为中心的发展思想，", "坚持", "党委领导", "政府主导", ["保障基本", "普惠多样", "社会协同"]⟩
theorem rule_a2b3d4085241_3 (e : Evidence) :
    review check_a2b3d4085241_3 e = .met ↔ confirmed check_a2b3d4085241_3 e :=
  met_iff check_a2b3d4085241_3 e
example : tests check_a2b3d4085241_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第三条（节选）　华山风景名胜区遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_c4b4f35d218b_3 : Rule :=
  ⟨"华山风景名胜区", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_c4b4f35d218b_3 (e : Evidence) :
    review check_c4b4f35d218b_3 e = .met ↔ confirmed check_c4b4f35d218b_3 e :=
  met_iff check_c4b4f35d218b_3 e
example : tests check_c4b4f35d218b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三条（节选）　历史文化名城、名镇、名村保护应当坚持以人民为中心，以保护历史文化价值为导向，遵循科学规划、严格保护、合理利用、融合发展的原则，
多项原则分项复核
-/
def check_d3e0ed22b841_3 : Rule :=
  ⟨"历史文化名城、名镇、名村保护应当坚持以人民为中心，以保护历史文化价值为导向，", "遵循", "科学规划", "严格保护", ["合理利用", "融合发展"]⟩
theorem rule_d3e0ed22b841_3 (e : Evidence) :
    review check_d3e0ed22b841_3 e = .met ↔ confirmed check_d3e0ed22b841_3 e :=
  met_iff check_d3e0ed22b841_3 e
example : tests check_d3e0ed22b841_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第四条（节选）　古树名木保护和管理坚持中国共产党的领导，坚持保护第一、合理利用、分级管理、科学管护的原则，
多项原则分项复核
-/
def check_b81869629ec6_4 : Rule :=
  ⟨"古树名木保护和管理坚持中国共产党的领导，", "坚持", "保护第一", "合理利用", ["分级管理", "科学管护"]⟩
theorem rule_b81869629ec6_4 (e : Evidence) :
    review check_b81869629ec6_4 e = .met ↔ confirmed check_b81869629ec6_4 e :=
  met_iff check_b81869629ec6_4 e
example : tests check_b81869629ec6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第五条（节选）　司法鉴定遵循科学、公正、客观、独立的原则。
多项原则分项复核
-/
def check_081fce7e2528_5 : Rule :=
  ⟨"司法鉴定", "遵循", "科学", "公正", ["客观", "独立"]⟩
theorem rule_081fce7e2528_5 (e : Evidence) :
    review check_081fce7e2528_5 e = .met ↔ confirmed check_081fce7e2528_5 e :=
  met_iff check_081fce7e2528_5 e
example : tests check_081fce7e2528_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三条（节选）　固体废物污染防治坚持减量化、资源化、无害化的原则。
多项原则分项复核
-/
def check_6f3bf14badb0_3 : Rule :=
  ⟨"固体废物污染防治", "坚持", "减量化", "资源化", ["无害化"]⟩
theorem rule_6f3bf14badb0_3 (e : Evidence) :
    review check_6f3bf14badb0_3 e = .met ↔ confirmed check_6f3bf14badb0_3 e :=
  met_iff check_6f3bf14badb0_3 e
example : tests check_6f3bf14badb0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三条（节选）　地下水保护和利用遵循统筹规划、严格保护、节水优先、采补平衡、防止污染的原则。
多项原则分项复核
-/
def check_5cbe3c1717c0_3 : Rule :=
  ⟨"地下水保护和利用", "遵循", "统筹规划", "严格保护", ["节水优先", "采补平衡", "防止污染"]⟩
theorem rule_5cbe3c1717c0_3 (e : Evidence) :
    review check_5cbe3c1717c0_3 e = .met ↔ confirmed check_5cbe3c1717c0_3 e :=
  met_iff check_5cbe3c1717c0_3 e
example : tests check_5cbe3c1717c0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四条（节选）　城市公共空间遵循科学规划、统筹建设、规范管理、合理利用、方便公众的原则，
多项原则分项复核
-/
def check_36bb073df22f_4 : Rule :=
  ⟨"城市公共空间", "遵循", "科学规划", "统筹建设", ["规范管理", "合理利用", "方便公众"]⟩
theorem rule_36bb073df22f_4 (e : Evidence) :
    review check_36bb073df22f_4 e = .met ↔ confirmed check_36bb073df22f_4 e :=
  met_iff check_36bb073df22f_4 e
example : tests check_36bb073df22f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四条（节选）　城市地下管线遵循科学规划、统筹建设、协调管理、资源共享的原则。
多项原则分项复核
-/
def check_9243aba48f93_4 : Rule :=
  ⟨"城市地下管线", "遵循", "科学规划", "统筹建设", ["协调管理", "资源共享"]⟩
theorem rule_9243aba48f93_4 (e : Evidence) :
    review check_9243aba48f93_4 e = .met ↔ confirmed check_9243aba48f93_4 e :=
  met_iff check_9243aba48f93_4 e
example : tests check_9243aba48f93_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十三条（节选）　城市地下管线档案信息管理坚持标准统一、互联互通、资源整合、综合利用的原则。
多项原则分项复核
-/
def check_9243aba48f93_43 : Rule :=
  ⟨"城市地下管线档案信息管理", "坚持", "标准统一", "互联互通", ["资源整合", "综合利用"]⟩
theorem rule_9243aba48f93_43 (e : Evidence) :
    review check_9243aba48f93_43 e = .met ↔ confirmed check_9243aba48f93_43 e :=
  met_iff check_9243aba48f93_43 e
example : tests check_9243aba48f93_43 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第三条（节选）　城市市容环境卫生工作实行统一领导、分区负责、专业管理、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_2e08932e9c88_3 : Rule :=
  ⟨"城市市容环境卫生工作", "实行", "统一领导", "分区负责", ["专业管理", "公众参与和社会监督"]⟩
theorem rule_2e08932e9c88_3 (e : Evidence) :
    review check_2e08932e9c88_3 e = .met ↔ confirmed check_2e08932e9c88_3 e :=
  met_iff check_2e08932e9c88_3 e
example : tests check_2e08932e9c88_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三条（节选）　从事房地产开发、转让、抵押和房屋租赁，房地产中介服务活动，应当遵守有关法律、法规，遵循自愿、公平、诚实信用的原则，
多项原则分项复核
-/
def check_08a127f5685d_3 : Rule :=
  ⟨"从事房地产开发、转让、抵押和房屋租赁，房地产中介服务活动，应当遵守有关法律、法规，", "遵循", "自愿", "公平", ["诚实信用"]⟩
theorem rule_08a127f5685d_3 (e : Evidence) :
    review check_08a127f5685d_3 e = .met ↔ confirmed check_08a127f5685d_3 e :=
  met_iff check_08a127f5685d_3 e
example : tests check_08a127f5685d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第三条（节选）　大气污染防治按照精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、突出重点、分类管理、社会共治的原则，
多项原则分项复核
-/
def check_580eaeaf8397_3 : Rule :=
  ⟨"大气污染防治按照精准治污、科学治污、依法治污的方针，", "坚持", "统筹规划", "源头防控", ["突出重点", "分类管理", "社会共治"]⟩
theorem rule_580eaeaf8397_3 (e : Evidence) :
    review check_580eaeaf8397_3 e = .met ↔ confirmed check_580eaeaf8397_3 e :=
  met_iff check_580eaeaf8397_3 e
example : tests check_580eaeaf8397_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三条（节选）　安全生产工作坚持中国共产党的领导，坚持党政同责、一岗双责、齐抓共管、失职追责的原则，
多项原则分项复核
-/
def check_a97f9804cb12_3 : Rule :=
  ⟨"安全生产工作坚持中国共产党的领导，", "坚持", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_a97f9804cb12_3 (e : Evidence) :
    review check_a97f9804cb12_3 e = .met ↔ confirmed check_a97f9804cb12_3 e :=
  met_iff check_a97f9804cb12_3 e
example : tests check_a97f9804cb12_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十五条（节选）　生产安全事故应对遵循分级负责、属地为主的原则。
并列原则分项复核
-/
def check_a97f9804cb12_55 : Rule :=
  ⟨"生产安全事故应对", "遵循", "分级负责", "属地为主", []⟩
theorem rule_a97f9804cb12_55 (e : Evidence) :
    review check_a97f9804cb12_55 e = .met ↔ confirmed check_a97f9804cb12_55 e :=
  met_iff check_a97f9804cb12_55 e
example : tests check_a97f9804cb12_55 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第八条（节选）　中小企业发展专项资金的管理使用坚持规范、公开、透明的原则，
多项原则分项复核
-/
def check_4bdb5d66fb2b_8 : Rule :=
  ⟨"中小企业发展专项资金的管理使用", "坚持", "规范", "公开", ["透明"]⟩
theorem rule_4bdb5d66fb2b_8 (e : Evidence) :
    review check_4bdb5d66fb2b_8 e = .met ↔ confirmed check_4bdb5d66fb2b_8 e :=
  met_iff check_4bdb5d66fb2b_8 e
example : tests check_4bdb5d66fb2b_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第三条（节选）　本省将促进民营经济持续、健康、高质量发展作为长期发展战略，坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_5824505e4a11_3 : Rule :=
  ⟨"本省将促进民营经济持续、健康、高质量发展作为长期发展战略，", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_5824505e4a11_3 (e : Evidence) :
    review check_5824505e4a11_3 e = .met ↔ confirmed check_5824505e4a11_3 e :=
  met_iff check_5824505e4a11_3 e
example : tests check_5824505e4a11_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第三条（节选）　建筑保护遵循分类管理、有效保护、合理利用的原则。
多项原则分项复核
-/
def check_08393770acca_3 : Rule :=
  ⟨"建筑保护", "遵循", "分类管理", "有效保护", ["合理利用"]⟩
theorem rule_08393770acca_3 (e : Evidence) :
    review check_08393770acca_3 e = .met ↔ confirmed check_08393770acca_3 e :=
  met_iff check_08393770acca_3 e
example : tests check_08393770acca_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十四条（节选）　县级以上人民政府按照合理利用资源、减少废物排放的原则，
并列原则分项复核
-/
def check_3d8e0b707c23_14 : Rule :=
  ⟨"县级以上人民政府", "按照", "合理利用资源", "减少废物排放", []⟩
theorem rule_3d8e0b707c23_14 (e : Evidence) :
    review check_3d8e0b707c23_14 e = .met ↔ confirmed check_3d8e0b707c23_14 e :=
  met_iff check_3d8e0b707c23_14 e
example : tests check_3d8e0b707c23_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第三条（节选）　发展应用新型墙体材料，遵循资源综合利用、节能环保、因地制宜、安全实用的原则，
多项原则分项复核
-/
def check_0dc05f45e9b9_3 : Rule :=
  ⟨"发展应用新型墙体材料，", "遵循", "资源综合利用", "节能环保", ["因地制宜", "安全实用"]⟩
theorem rule_0dc05f45e9b9_3 (e : Evidence) :
    review check_0dc05f45e9b9_3 e = .met ↔ confirmed check_0dc05f45e9b9_3 e :=
  met_iff check_0dc05f45e9b9_3 e
example : tests check_0dc05f45e9b9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三条（节选）　无线电频谱资源属于国家所有，实行统一规划、合理开发、有偿使用的原则。
多项原则分项复核
-/
def check_7b73e7fdc556_3 : Rule :=
  ⟨"无线电频谱资源属于国家所有，", "实行", "统一规划", "合理开发", ["有偿使用"]⟩
theorem rule_7b73e7fdc556_3 (e : Evidence) :
    review check_7b73e7fdc556_3 e = .met ↔ confirmed check_7b73e7fdc556_3 e :=
  met_iff check_7b73e7fdc556_3 e
example : tests check_7b73e7fdc556_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第三条（节选）　机关运行保障工作坚持中国共产党的领导，坚持勤俭办一切事业，遵循服务为本、厉行节约、提质增效、安全有序、公开透明的原则，
多项原则分项复核
-/
def check_c400b3f14503_3 : Rule :=
  ⟨"机关运行保障工作坚持中国共产党的领导，坚持勤俭办一切事业，", "遵循", "服务为本", "厉行节约", ["提质增效", "安全有序", "公开透明"]⟩
theorem rule_c400b3f14503_3 (e : Evidence) :
    review check_c400b3f14503_3 e = .met ↔ confirmed check_c400b3f14503_3 e :=
  met_iff check_c400b3f14503_3 e
example : tests check_c400b3f14503_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二条（节选）　〔选举原则〕村民委员会选举坚持公开、公平、公正和直接选举、差额选举的原则。
多项原则分项复核
-/
def check_9aa1d2537adf_2 : Rule :=
  ⟨"〔选举原则〕村民委员会选举", "坚持", "公开", "公平", ["公正和直接选举", "差额选举"]⟩
theorem rule_9aa1d2537adf_2 (e : Evidence) :
    review check_9aa1d2537adf_2 e = .met ↔ confirmed check_9aa1d2537adf_2 e :=
  met_iff check_9aa1d2537adf_2 e
example : tests check_9aa1d2537adf_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四条（节选）　果业发展遵循因地制宜、市场导向、科技引领、协同创新、优质高效的原则，
多项原则分项复核
-/
def check_b0d0a0fc89a5_4 : Rule :=
  ⟨"果业发展", "遵循", "因地制宜", "市场导向", ["科技引领", "协同创新", "优质高效"]⟩
theorem rule_b0d0a0fc89a5_4 (e : Evidence) :
    review check_b0d0a0fc89a5_4 e = .met ↔ confirmed check_b0d0a0fc89a5_4 e :=
  met_iff check_b0d0a0fc89a5_4 e
example : tests check_b0d0a0fc89a5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第四条（节选）　档案工作实行统一领导、分级负责、科学管理的原则，
多项原则分项复核
-/
def check_39788490fa08_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级负责", ["科学管理"]⟩
theorem rule_39788490fa08_4 (e : Evidence) :
    review check_39788490fa08_4 e = .met ↔ confirmed check_39788490fa08_4 e :=
  met_iff check_39788490fa08_4 e
example : tests check_39788490fa08_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第四条（节选）　森林公园发展坚持保护优先、合理利用、统筹规划、科学管理的原则，
多项原则分项复核
-/
def check_47c4715ba7f8_4 : Rule :=
  ⟨"森林公园发展", "坚持", "保护优先", "合理利用", ["统筹规划", "科学管理"]⟩
theorem rule_47c4715ba7f8_4 (e : Evidence) :
    review check_47c4715ba7f8_4 e = .met ↔ confirmed check_47c4715ba7f8_4 e :=
  met_iff check_47c4715ba7f8_4 e
example : tests check_47c4715ba7f8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三条（节选）　保护、培育、利用森林资源应当尊重自然、顺应自然，坚持生态优先、保护优先、保育结合、可持续发展的原则。
多项原则分项复核
-/
def check_d5a3e04a9e1a_3 : Rule :=
  ⟨"保护、培育、利用森林资源应当尊重自然、顺应自然，", "坚持", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_d5a3e04a9e1a_3 (e : Evidence) :
    review check_d5a3e04a9e1a_3 e = .met ↔ confirmed check_d5a3e04a9e1a_3 e :=
  met_iff check_d5a3e04a9e1a_3 e
example : tests check_d5a3e04a9e1a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第三条（节选）　保护和利用气候资源，应当遵循自然生态规律，坚持统筹规划、保护优先、合理利用、趋利避害的原则，
多项原则分项复核
-/
def check_d97334135891_3 : Rule :=
  ⟨"保护和利用气候资源，应当遵循自然生态规律，", "坚持", "统筹规划", "保护优先", ["合理利用", "趋利避害"]⟩
theorem rule_d97334135891_3 (e : Evidence) :
    review check_d97334135891_3 e = .met ↔ confirmed check_d97334135891_3 e :=
  met_iff check_d97334135891_3 e
example : tests check_d97334135891_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，坚持谁开发利用资源谁负责保护、谁造成水土流失谁负责治理和补偿的原则。
并列原则分项复核
-/
def check_882d21ad74e2_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，", "坚持", "谁开发利用资源谁负责保护", "谁造成水土流失谁负责治理和补偿", []⟩
theorem rule_882d21ad74e2_3 (e : Evidence) :
    review check_882d21ad74e2_3 e = .met ↔ confirmed check_882d21ad74e2_3 e :=
  met_iff check_882d21ad74e2_3 e
example : tests check_882d21ad74e2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十九条（节选）　水土保持生态环境监测工作实行统一管理、分级负责的原则。
并列原则分项复核
-/
def check_882d21ad74e2_39 : Rule :=
  ⟨"水土保持生态环境监测工作", "实行", "统一管理", "分级负责", []⟩
theorem rule_882d21ad74e2_39 (e : Evidence) :
    review check_882d21ad74e2_39 e = .met ↔ confirmed check_882d21ad74e2_39 e :=
  met_iff check_882d21ad74e2_39 e
example : tests check_882d21ad74e2_39 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第三条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_2567c2f6331b_3 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_2567c2f6331b_3 (e : Evidence) :
    review check_2567c2f6331b_3 e = .met ↔ confirmed check_2567c2f6331b_3 e :=
  met_iff check_2567c2f6331b_3 e
example : tests check_2567c2f6331b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第四条（节选）　测绘成果实行无偿汇交、统一管理、资源共享、定期更新的原则。
多项原则分项复核
-/
def check_089c427b2d2f_4 : Rule :=
  ⟨"测绘成果", "实行", "无偿汇交", "统一管理", ["资源共享", "定期更新"]⟩
theorem rule_089c427b2d2f_4 (e : Evidence) :
    review check_089c427b2d2f_4 e = .met ↔ confirmed check_089c427b2d2f_4 e :=
  met_iff check_089c427b2d2f_4 e
example : tests check_089c427b2d2f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五十九条（节选）　渭河流域水污染防治应当坚持预防为主、防治结合、综合治理、系统治理、源头治理的原则，
多项原则分项复核
-/
def check_872bf1468634_59 : Rule :=
  ⟨"渭河流域水污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理", "系统治理", "源头治理"]⟩
theorem rule_872bf1468634_59 (e : Evidence) :
    review check_872bf1468634_59 e = .met ↔ confirmed check_872bf1468634_59 e :=
  met_iff check_872bf1468634_59 e
example : tests check_872bf1468634_59 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第四条（节选）　石峁遗址保护工作坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_e26d9d33de57_4 : Rule :=
  ⟨"石峁遗址保护工作", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_e26d9d33de57_4 (e : Evidence) :
    review check_e26d9d33de57_4 e = .met ↔ confirmed check_e26d9d33de57_4 e :=
  met_iff check_e26d9d33de57_4 e
example : tests check_e26d9d33de57_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第三条（节选）　节水工作应当坚持中国共产党的领导，落实节水优先方针和水资源刚性约束制度，遵循统筹规划、综合施策、因地制宜、分类指导的原则，
多项原则分项复核
-/
def check_d0ebfe740a93_3 : Rule :=
  ⟨"节水工作应当坚持中国共产党的领导，落实节水优先方针和水资源刚性约束制度，", "遵循", "统筹规划", "综合施策", ["因地制宜", "分类指导"]⟩
theorem rule_d0ebfe740a93_3 (e : Evidence) :
    review check_d0ebfe740a93_3 e = .met ↔ confirmed check_d0ebfe740a93_3 e :=
  met_iff check_d0ebfe740a93_3 e
example : tests check_d0ebfe740a93_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第四条（节选）　行政事业性收费坚持立项从严、标准合理、适时调整、加强监督、依法收取的原则。
多项原则分项复核
-/
def check_3a6329e2eed0_4 : Rule :=
  ⟨"行政事业性收费", "坚持", "立项从严", "标准合理", ["适时调整", "加强监督", "依法收取"]⟩
theorem rule_3a6329e2eed0_4 (e : Evidence) :
    review check_3a6329e2eed0_4 e = .met ↔ confirmed check_3a6329e2eed0_4 e :=
  met_iff check_3a6329e2eed0_4 e
example : tests check_3a6329e2eed0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第三条（节选）　行政执法监督工作坚持中国共产党的领导，遵循依法监督、公正高效、有错必纠、监督为民的原则，
多项原则分项复核
-/
def check_7a14496b584e_3 : Rule :=
  ⟨"行政执法监督工作坚持中国共产党的领导，", "遵循", "依法监督", "公正高效", ["有错必纠", "监督为民"]⟩
theorem rule_7a14496b584e_3 (e : Evidence) :
    review check_7a14496b584e_3 e = .met ↔ confirmed check_7a14496b584e_3 e :=
  met_iff check_7a14496b584e_3 e
example : tests check_7a14496b584e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三条（节选）　预算审查监督坚持依法实施、公开透明、全面规范、突出重点、注重实效的原则。
多项原则分项复核
-/
def check_6fa6cdae210a_3 : Rule :=
  ⟨"预算审查监督", "坚持", "依法实施", "公开透明", ["全面规范", "突出重点", "注重实效"]⟩
theorem rule_6fa6cdae210a_3 (e : Evidence) :
    review check_6fa6cdae210a_3 e = .met ↔ confirmed check_6fa6cdae210a_3 e :=
  met_iff check_6fa6cdae210a_3 e
example : tests check_6fa6cdae210a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
