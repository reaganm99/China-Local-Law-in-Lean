import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第三条（节选）　本市实行政府统一领导、部门分工负责、全社会共同参与的中华鲟保护管理体制，以保护中华鲟为宗旨，坚持生态优先、统筹协调、严格监管、社会共治的原则。
多项原则分项复核
-/
def check_33c7f98e845e_3 : Rule :=
  ⟨"本市实行政府统一领导、部门分工负责、全社会共同参与的中华鲟保护管理体制，以保护中华鲟为宗旨，", "坚持", "生态优先", "统筹协调", ["严格监管", "社会共治"]⟩
theorem rule_33c7f98e845e_3 (e : Evidence) :
    review check_33c7f98e845e_3 e = .met ↔ confirmed check_33c7f98e845e_3 e :=
  met_iff check_33c7f98e845e_3 e
example : tests check_33c7f98e845e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第四条（节选）　本市会展业发展遵循市场运作、政府引导、公平竞争、行业自律的原则，
多项原则分项复核
-/
def check_56181f5cf451_4 : Rule :=
  ⟨"本市会展业发展", "遵循", "市场运作", "政府引导", ["公平竞争", "行业自律"]⟩
theorem rule_56181f5cf451_4 (e : Evidence) :
    review check_56181f5cf451_4 e = .met ↔ confirmed check_56181f5cf451_4 e :=
  met_iff check_56181f5cf451_4 e
example : tests check_56181f5cf451_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第三十二条（节选）　本市按照政府引导、市场运作原则，
并列原则分项复核
-/
def check_c9246deba8e8_32 : Rule :=
  ⟨"本市", "按照", "政府引导", "市场运作", []⟩
theorem rule_c9246deba8e8_32 (e : Evidence) :
    review check_c9246deba8e8_32 e = .met ↔ confirmed check_c9246deba8e8_32 e :=
  met_iff check_c9246deba8e8_32 e
example : tests check_c9246deba8e8_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第二十六条（节选）　本市加强对运动员的培养和管理，按照国家有关规定，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_5ebc768aea75_26 : Rule :=
  ⟨"本市加强对运动员的培养和管理，按照国家有关规定，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_5ebc768aea75_26 (e : Evidence) :
    review check_5ebc768aea75_26 e = .met ↔ confirmed check_5ebc768aea75_26 e :=
  met_iff check_5ebc768aea75_26 e
example : tests check_5ebc768aea75_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十一条（节选）　司法行政部门与人民法院建立行政争议多元调解机制，成立多元调解联合中心，坚持自愿、合法、调判结合的原则，
多项原则分项复核
-/
def check_6fc2556db1f8_51 : Rule :=
  ⟨"司法行政部门与人民法院建立行政争议多元调解机制，成立多元调解联合中心，", "坚持", "自愿", "合法", ["调判结合"]⟩
theorem rule_6fc2556db1f8_51 (e : Evidence) :
    review check_6fc2556db1f8_51 e = .met ↔ confirmed check_6fc2556db1f8_51 e :=
  met_iff check_6fc2556db1f8_51 e
example : tests check_6fc2556db1f8_51 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第四条（节选）　本市促进电子商务发展，遵循政府推动、企业主导、市场运作、依法规范的原则。
多项原则分项复核
-/
def check_22cbefb63cac_4 : Rule :=
  ⟨"本市促进电子商务发展，", "遵循", "政府推动", "企业主导", ["市场运作", "依法规范"]⟩
theorem rule_22cbefb63cac_4 (e : Evidence) :
    review check_22cbefb63cac_4 e = .met ↔ confirmed check_22cbefb63cac_4 e :=
  met_iff check_22cbefb63cac_4 e
example : tests check_22cbefb63cac_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十二条（节选）　本市基于长江三角洲区域一体化发展战略，按照资源互补、信息互通、市场共享、协同发展的原则，
多项原则分项复核
-/
def check_47edc0560861_12 : Rule :=
  ⟨"本市基于长江三角洲区域一体化发展战略，", "按照", "资源互补", "信息互通", ["市场共享", "协同发展"]⟩
theorem rule_47edc0560861_12 (e : Evidence) :
    review check_47edc0560861_12 e = .met ↔ confirmed check_47edc0560861_12 e :=
  met_iff check_47edc0560861_12 e
example : tests check_47edc0560861_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十二条（节选）　开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，坚持平等协商、优势互补、合作共赢、务实高效的原则，
多项原则分项复核
-/
def check_46784262d050_62 : Rule :=
  ⟨"开展长三角区域协同立法，应当贯彻落实长三角一体化发展战略，", "坚持", "平等协商", "优势互补", ["合作共赢", "务实高效"]⟩
theorem rule_46784262d050_62 (e : Evidence) :
    review check_46784262d050_62 e = .met ↔ confirmed check_46784262d050_62 e :=
  met_iff check_46784262d050_62 e
example : tests check_46784262d050_62 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五十一条（节选）　本市按照污染者使用者付费、保护者节约者受益的原则，
并列原则分项复核
-/
def check_0805a830aefd_51 : Rule :=
  ⟨"本市", "按照", "污染者使用者付费", "保护者节约者受益", []⟩
theorem rule_0805a830aefd_51 (e : Evidence) :
    review check_0805a830aefd_51 e = .met ↔ confirmed check_0805a830aefd_51 e :=
  met_iff check_0805a830aefd_51 e
example : tests check_0805a830aefd_51 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五条（节选）　司法鉴定实行鉴定人负责制，遵循科学、独立、客观、公正原则，
多项原则分项复核
-/
def check_48d2c42b3aa9_5 : Rule :=
  ⟨"司法鉴定实行鉴定人负责制，", "遵循", "科学", "独立", ["客观", "公正"]⟩
theorem rule_48d2c42b3aa9_5 (e : Evidence) :
    review check_48d2c42b3aa9_5 e = .met ↔ confirmed check_48d2c42b3aa9_5 e :=
  met_iff check_48d2c42b3aa9_5 e
example : tests check_48d2c42b3aa9_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第六条（节选）　城市管理综合行政执法工作遵循合法、公正、公开的原则，
多项原则分项复核
-/
def check_36f69333fd7f_6 : Rule :=
  ⟨"城市管理综合行政执法工作", "遵循", "合法", "公正", ["公开"]⟩
theorem rule_36f69333fd7f_6 (e : Evidence) :
    review check_36f69333fd7f_6 e = .met ↔ confirmed check_36f69333fd7f_6 e :=
  met_iff check_36f69333fd7f_6 e
example : tests check_36f69333fd7f_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三条（节选）　本市遵循市场化、法治化、国际化、便利化原则，
多项原则分项复核
-/
def check_c9d2e14e3855_3 : Rule :=
  ⟨"本市", "遵循", "市场化", "法治化", ["国际化", "便利化"]⟩
theorem rule_c9d2e14e3855_3 (e : Evidence) :
    review check_c9d2e14e3855_3 e = .met ↔ confirmed check_c9d2e14e3855_3 e :=
  met_iff check_c9d2e14e3855_3 e
example : tests check_c9d2e14e3855_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第三条（节选）　本市大气污染防治工作遵循以人为本、预防为主、防治结合、共同治理、区域联动、损害担责的原则。
多项原则分项复核
-/
def check_8cf39f0bccc5_3 : Rule :=
  ⟨"本市大气污染防治工作", "遵循", "以人为本", "预防为主", ["防治结合", "共同治理", "区域联动", "损害担责"]⟩
theorem rule_8cf39f0bccc5_3 (e : Evidence) :
    review check_8cf39f0bccc5_3 e = .met ↔ confirmed check_8cf39f0bccc5_3 e :=
  met_iff check_8cf39f0bccc5_3 e
example : tests check_8cf39f0bccc5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第二十八条（节选）　托育服务应当坚持保育为主、教养融合的原则，
并列原则分项复核
-/
def check_c1af9d7fab8a_28 : Rule :=
  ⟨"托育服务应当", "坚持", "保育为主", "教养融合", []⟩
theorem rule_c1af9d7fab8a_28 (e : Evidence) :
    review check_c1af9d7fab8a_28 e = .met ↔ confirmed check_c1af9d7fab8a_28 e :=
  met_iff check_c1af9d7fab8a_28 e
example : tests check_c1af9d7fab8a_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三条（节选）　安全生产工作坚持党政同责、一岗双责、齐抓共管、失职追责的原则，
多项原则分项复核
-/
def check_52431c4bad2c_3 : Rule :=
  ⟨"安全生产工作", "坚持", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_52431c4bad2c_3 (e : Evidence) :
    review check_52431c4bad2c_3 e = .met ↔ confirmed check_52431c4bad2c_3 e :=
  met_iff check_52431c4bad2c_3 e
example : tests check_52431c4bad2c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_d24e8c610dab_3 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_d24e8c610dab_3 (e : Evidence) :
    review check_d24e8c610dab_3 e = .met ↔ confirmed check_d24e8c610dab_3 e :=
  met_iff check_d24e8c610dab_3 e
example : tests check_d24e8c610dab_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第三条（节选）　本市市容环境卫生工作应当体现全覆盖、全过程、全天候和法治化、标准化、智能化、社会化的要求，遵循以人为本、城乡统筹、分级管理、绿色低碳、共治共享的原则，
多项原则分项复核
-/
def check_99d08ad3a950_3 : Rule :=
  ⟨"本市市容环境卫生工作应当体现全覆盖、全过程、全天候和法治化、标准化、智能化、社会化的要求，", "遵循", "以人为本", "城乡统筹", ["分级管理", "绿色低碳", "共治共享"]⟩
theorem rule_99d08ad3a950_3 (e : Evidence) :
    review check_99d08ad3a950_3 e = .met ↔ confirmed check_99d08ad3a950_3 e :=
  met_iff check_99d08ad3a950_3 e
example : tests check_99d08ad3a950_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第四十九条（节选）　本市按照减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_99d08ad3a950_49 : Rule :=
  ⟨"本市", "按照", "减量化", "资源化", ["无害化"]⟩
theorem rule_99d08ad3a950_49 (e : Evidence) :
    review check_99d08ad3a950_49 e = .met ↔ confirmed check_99d08ad3a950_49 e :=
  met_iff check_99d08ad3a950_49 e
example : tests check_99d08ad3a950_49 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第三十条（节选）　公共管理和服务机构收集数据应当符合本单位法定职责，遵循合法、正当、必要的原则。
多项原则分项复核
-/
def check_73ae098bb7c2_30 : Rule :=
  ⟨"公共管理和服务机构收集数据应当符合本单位法定职责，", "遵循", "合法", "正当", ["必要"]⟩
theorem rule_73ae098bb7c2_30 (e : Evidence) :
    review check_73ae098bb7c2_30 e = .met ↔ confirmed check_73ae098bb7c2_30 e :=
  met_iff check_73ae098bb7c2_30 e
example : tests check_73ae098bb7c2_30 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第三十五条（节选）　文物利用应当在确保文物安全的前提下遵循合理、适度、可持续的原则。
多项原则分项复核
-/
def check_016c7267f7f9_35 : Rule :=
  ⟨"文物利用应当在确保文物安全的前提下", "遵循", "合理", "适度", ["可持续"]⟩
theorem rule_016c7267f7f9_35 (e : Evidence) :
    review check_016c7267f7f9_35 e = .met ↔ confirmed check_016c7267f7f9_35 e :=
  met_iff check_016c7267f7f9_35 e
example : tests check_016c7267f7f9_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三条（节选）　本市机关运行保障工作坚持中国共产党的领导，遵循依法保障、规范供给、厉行节约、安全有序、务实高效、公开透明的原则，
多项原则分项复核
-/
def check_374ee63cd649_3 : Rule :=
  ⟨"本市机关运行保障工作坚持中国共产党的领导，", "遵循", "依法保障", "规范供给", ["厉行节约", "安全有序", "务实高效", "公开透明"]⟩
theorem rule_374ee63cd649_3 (e : Evidence) :
    review check_374ee63cd649_3 e = .met ↔ confirmed check_374ee63cd649_3 e :=
  met_iff check_374ee63cd649_3 e
example : tests check_374ee63cd649_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第三条（节选）　本市坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_c452535b2b0c_3 : Rule :=
  ⟨"本市", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_c452535b2b0c_3 (e : Evidence) :
    review check_c452535b2b0c_3 e = .met ↔ confirmed check_c452535b2b0c_3 e :=
  met_iff check_c452535b2b0c_3 e
example : tests check_c452535b2b0c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三条（节选）　水上搜救工作坚持政府领导、统一指挥、属地为主、专群结合、生命优先、就近快速的原则。
多项原则分项复核
-/
def check_c2f81e80b2e6_3 : Rule :=
  ⟨"水上搜救工作", "坚持", "政府领导", "统一指挥", ["属地为主", "专群结合", "生命优先", "就近快速"]⟩
theorem rule_c2f81e80b2e6_3 (e : Evidence) :
    review check_c2f81e80b2e6_3 e = .met ↔ confirmed check_c2f81e80b2e6_3 e :=
  met_iff check_c2f81e80b2e6_3 e
example : tests check_c2f81e80b2e6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三条（节选）　本市河道实行统一规划、综合整治、合理利用、积极保护的原则。
多项原则分项复核
-/
def check_b15b03ef2e8b_3 : Rule :=
  ⟨"本市河道", "实行", "统一规划", "综合整治", ["合理利用", "积极保护"]⟩
theorem rule_b15b03ef2e8b_3 (e : Evidence) :
    review check_b15b03ef2e8b_3 e = .met ↔ confirmed check_b15b03ef2e8b_3 e :=
  met_iff check_b15b03ef2e8b_3 e
example : tests check_b15b03ef2e8b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第五条（节选）　市人民政府各部门应本着高效、负责的原则，
并列原则分项复核
-/
def check_572b20767c6d_5 : Rule :=
  ⟨"市人民政府各部门应", "本着", "高效", "负责", []⟩
theorem rule_572b20767c6d_5 (e : Evidence) :
    review check_572b20767c6d_5 e = .met ↔ confirmed check_572b20767c6d_5 e :=
  met_iff check_572b20767c6d_5 e
example : tests check_572b20767c6d_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三条（节选）　本市燃气工作遵循统筹规划、保障安全、确保供应、规范服务、节能高效、方便用户的原则。
多项原则分项复核
-/
def check_177d5a71248a_3 : Rule :=
  ⟨"本市燃气工作", "遵循", "统筹规划", "保障安全", ["确保供应", "规范服务", "节能高效", "方便用户"]⟩
theorem rule_177d5a71248a_3 (e : Evidence) :
    review check_177d5a71248a_3 e = .met ↔ confirmed check_177d5a71248a_3 e :=
  met_iff check_177d5a71248a_3 e
example : tests check_177d5a71248a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第四条（节选）　职业病防治工作应当贯彻预防为主、防治结合、综合治理的原则。
多项原则分项复核
-/
def check_7e65e32e17f3_4 : Rule :=
  ⟨"职业病防治工作应当", "贯彻", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_7e65e32e17f3_4 (e : Evidence) :
    review check_7e65e32e17f3_4 e = .met ↔ confirmed check_7e65e32e17f3_4 e :=
  met_iff check_7e65e32e17f3_4 e
example : tests check_7e65e32e17f3_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三条（节选）　船舶污染防治，应当坚持预防为主、防治结合、统筹协调、综合治理、创新驱动的原则，
多项原则分项复核
-/
def check_9a97b3fe4cc8_3 : Rule :=
  ⟨"船舶污染防治，应当", "坚持", "预防为主", "防治结合", ["统筹协调", "综合治理", "创新驱动"]⟩
theorem rule_9a97b3fe4cc8_3 (e : Evidence) :
    review check_9a97b3fe4cc8_3 e = .met ↔ confirmed check_9a97b3fe4cc8_3 e :=
  met_iff check_9a97b3fe4cc8_3 e
example : tests check_9a97b3fe4cc8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第五条（节选）　本市轨道交通实行统一规划、配套建设、安全运营、规范服务的原则。
多项原则分项复核
-/
def check_a0188ff8101d_5 : Rule :=
  ⟨"本市轨道交通", "实行", "统一规划", "配套建设", ["安全运营", "规范服务"]⟩
theorem rule_a0188ff8101d_5 (e : Evidence) :
    review check_a0188ff8101d_5 e = .met ↔ confirmed check_a0188ff8101d_5 e :=
  met_iff check_a0188ff8101d_5 e
example : tests check_a0188ff8101d_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第四十六条（节选）　设置禁止停车标志、标线或者禁止长时停车标志、标线，应当根据道路条件和通行情况，遵循规范、科学、合理的原则。
多项原则分项复核
-/
def check_6554fedcb342_46 : Rule :=
  ⟨"设置禁止停车标志、标线或者禁止长时停车标志、标线，应当根据道路条件和通行情况，", "遵循", "规范", "科学", ["合理"]⟩
theorem rule_6554fedcb342_46 (e : Evidence) :
    review check_6554fedcb342_46 e = .met ↔ confirmed check_6554fedcb342_46 e :=
  met_iff check_6554fedcb342_46 e
example : tests check_6554fedcb342_46 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第三条（节选）　野生动物保护工作遵循保护优先、规范利用、严格监管、社会共治的原则，
多项原则分项复核
-/
def check_60f84f94d5f0_3 : Rule :=
  ⟨"野生动物保护工作", "遵循", "保护优先", "规范利用", ["严格监管", "社会共治"]⟩
theorem rule_60f84f94d5f0_3 (e : Evidence) :
    review check_60f84f94d5f0_3 e = .met ↔ confirmed check_60f84f94d5f0_3 e :=
  met_iff check_60f84f94d5f0_3 e
example : tests check_60f84f94d5f0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第三条（节选）　本市食品安全工作实行预防为主、风险管理、全程控制、属地监管、部门协作、社会共治的原则，
多项原则分项复核
-/
def check_aabc3adf7d85_3 : Rule :=
  ⟨"本市食品安全工作", "实行", "预防为主", "风险管理", ["全程控制", "属地监管", "部门协作", "社会共治"]⟩
theorem rule_aabc3adf7d85_3 (e : Evidence) :
    review check_aabc3adf7d85_3 e = .met ↔ confirmed check_aabc3adf7d85_3 e :=
  met_iff check_aabc3adf7d85_3 e
example : tests check_aabc3adf7d85_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四条（节选）　滨水公共空间规划、建设、开放和管理应当体现整体性、安全性、亲水性、可达性、生态性等要求，遵循统筹协调、绿色发展、风貌保护、文化传承和共享共治的原则。
多项原则分项复核
-/
def check_4eb9d9312d05_4 : Rule :=
  ⟨"滨水公共空间规划、建设、开放和管理应当体现整体性、安全性、亲水性、可达性、生态性等要求，", "遵循", "统筹协调", "绿色发展", ["风貌保护", "文化传承和共享共治"]⟩
theorem rule_4eb9d9312d05_4 (e : Evidence) :
    review check_4eb9d9312d05_4 e = .met ↔ confirmed check_4eb9d9312d05_4 e :=
  met_iff check_4eb9d9312d05_4 e
example : tests check_4eb9d9312d05_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
