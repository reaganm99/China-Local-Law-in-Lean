import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_f3f86511181f_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_f3f86511181f_3 (e : Evidence) :
    review check_f3f86511181f_3 e = .met ↔ confirmed check_f3f86511181f_3 e :=
  met_iff check_f3f86511181f_3 e
example : tests check_f3f86511181f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三条（节选）　科技成果转化活动应当尊重科技创新和市场经济规律，发挥企业主体作用与政府引导作用，遵循自愿、互利、公平、诚实信用的原则，
多项原则分项复核
-/
def check_4624ad00a18e_3 : Rule :=
  ⟨"科技成果转化活动应当尊重科技创新和市场经济规律，发挥企业主体作用与政府引导作用，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_4624ad00a18e_3 (e : Evidence) :
    review check_4624ad00a18e_3 e = .met ↔ confirmed check_4624ad00a18e_3 e :=
  met_iff check_4624ad00a18e_3 e
example : tests check_4624ad00a18e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十六条（节选）　正在履行的，按照有利生产、减少损失的原则，
并列原则分项复核
-/
def check_4d9ebb1a4ac5_36 : Rule :=
  ⟨"正在履行的，", "按照", "有利生产", "减少损失", []⟩
theorem rule_4d9ebb1a4ac5_36 (e : Evidence) :
    review check_4d9ebb1a4ac5_36 e = .met ↔ confirmed check_4d9ebb1a4ac5_36 e :=
  met_iff check_4d9ebb1a4ac5_36 e
example : tests check_4d9ebb1a4ac5_36 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三条（节选）　古树名木保护管理工作坚持保护第一、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_0a1b5ce57a17_3 : Rule :=
  ⟨"古树名木保护管理工作", "坚持", "保护第一", "合理利用", ["分级管理"]⟩
theorem rule_0a1b5ce57a17_3 (e : Evidence) :
    review check_0a1b5ce57a17_3 e = .met ↔ confirmed check_0a1b5ce57a17_3 e :=
  met_iff check_0a1b5ce57a17_3 e
example : tests check_0a1b5ce57a17_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三条（节选）　本省地方金融监督管理工作应当遵循积极稳妥、安全审慎、创新发展的原则，
多项原则分项复核
-/
def check_3654ed5b08b4_3 : Rule :=
  ⟨"本省地方金融监督管理工作应当", "遵循", "积极稳妥", "安全审慎", ["创新发展"]⟩
theorem rule_3654ed5b08b4_3 (e : Evidence) :
    review check_3654ed5b08b4_3 e = .met ↔ confirmed check_3654ed5b08b4_3 e :=
  met_iff check_3654ed5b08b4_3 e
example : tests check_3654ed5b08b4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四条（节选）　城市市容和环境卫生管理实行统一领导、分级负责、专业管理、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_fc175734a1ee_4 : Rule :=
  ⟨"城市市容和环境卫生管理", "实行", "统一领导", "分级负责", ["专业管理", "公众参与和社会监督"]⟩
theorem rule_fc175734a1ee_4 (e : Evidence) :
    review check_fc175734a1ee_4 e = .met ↔ confirmed check_fc175734a1ee_4 e :=
  met_iff check_fc175734a1ee_4 e
example : tests check_fc175734a1ee_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十九条（节选）　城市生活垃圾和建筑垃圾处置实行减量化、资源化、无害化和谁产生谁承担处置责任的原则。
多项原则分项复核
-/
def check_fc175734a1ee_39 : Rule :=
  ⟨"城市生活垃圾和建筑垃圾处置", "实行", "减量化", "资源化", ["无害化和谁产生谁承担处置责任"]⟩
theorem rule_fc175734a1ee_39 (e : Evidence) :
    review check_fc175734a1ee_39 e = .met ↔ confirmed check_fc175734a1ee_39 e :=
  met_iff check_fc175734a1ee_39 e
example : tests check_fc175734a1ee_39 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三条（节选）　防治大气污染应当坚持以人为本、预防为主、防治结合、综合治理、损害担责的原则。
多项原则分项复核
-/
def check_0ca52f429a69_3 : Rule :=
  ⟨"防治大气污染应当", "坚持", "以人为本", "预防为主", ["防治结合", "综合治理", "损害担责"]⟩
theorem rule_0ca52f429a69_3 (e : Evidence) :
    review check_0ca52f429a69_3 e = .met ↔ confirmed check_0ca52f429a69_3 e :=
  met_iff check_0ca52f429a69_3 e
example : tests check_0ca52f429a69_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_60fdad97aa85_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_60fdad97aa85_4 (e : Evidence) :
    review check_60fdad97aa85_4 e = .met ↔ confirmed check_60fdad97aa85_4 e :=
  met_iff check_60fdad97aa85_4 e
example : tests check_60fdad97aa85_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第四条（节选）　村民委员会的设立、撤销、范围调整，应当根据村民居住状况、人口数量，按照便于群众自治、有利于经济发展和社会管理的原则，
并列原则分项复核
-/
def check_0b03233960e6_4 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，应当根据村民居住状况、人口数量，", "按照", "便于群众自治", "有利于经济发展和社会管理", []⟩
theorem rule_0b03233960e6_4 (e : Evidence) :
    review check_0b03233960e6_4 e = .met ↔ confirmed check_0b03233960e6_4 e :=
  met_iff check_0b03233960e6_4 e
example : tests check_0b03233960e6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_beb67fa0e75a_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_beb67fa0e75a_4 (e : Evidence) :
    review check_beb67fa0e75a_4 e = .met ↔ confirmed check_beb67fa0e75a_4 e :=
  met_iff check_beb67fa0e75a_4 e
example : tests check_beb67fa0e75a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三条（节选）　无线电管理实行统一领导、统一规划、分工管理、分级负责的原则，
多项原则分项复核
-/
def check_f7d5f7ad694b_3 : Rule :=
  ⟨"无线电管理", "实行", "统一领导", "统一规划", ["分工管理", "分级负责"]⟩
theorem rule_f7d5f7ad694b_3 (e : Evidence) :
    review check_f7d5f7ad694b_3 e = .met ↔ confirmed check_f7d5f7ad694b_3 e :=
  met_iff check_f7d5f7ad694b_3 e
example : tests check_f7d5f7ad694b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第五条（节选）　无规定动物疫病区建设管理实行预防为主、防治结合、统一规划、依法治理的原则，
多项原则分项复核
-/
def check_788e56ce49a4_5 : Rule :=
  ⟨"无规定动物疫病区建设管理", "实行", "预防为主", "防治结合", ["统一规划", "依法治理"]⟩
theorem rule_788e56ce49a4_5 (e : Evidence) :
    review check_788e56ce49a4_5 e = .met ↔ confirmed check_788e56ce49a4_5 e :=
  met_iff check_788e56ce49a4_5 e
example : tests check_788e56ce49a4_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第三条（节选）　机动车和非道路移动机械排放污染防治应当坚持预防为主、防控结合、综合治理、区域协同的原则。
多项原则分项复核
-/
def check_d42be48565b9_3 : Rule :=
  ⟨"机动车和非道路移动机械排放污染防治应当", "坚持", "预防为主", "防控结合", ["综合治理", "区域协同"]⟩
theorem rule_d42be48565b9_3 (e : Evidence) :
    review check_d42be48565b9_3 e = .met ↔ confirmed check_d42be48565b9_3 e :=
  met_iff check_d42be48565b9_3 e
example : tests check_d42be48565b9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三条（节选）　机场管理实行统一、安全、高效、规范的原则。
多项原则分项复核
-/
def check_91b31d7a41ce_3 : Rule :=
  ⟨"机场管理", "实行", "统一", "安全", ["高效", "规范"]⟩
theorem rule_91b31d7a41ce_3 (e : Evidence) :
    review check_91b31d7a41ce_3 e = .met ↔ confirmed check_91b31d7a41ce_3 e :=
  met_iff check_91b31d7a41ce_3 e
example : tests check_91b31d7a41ce_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四条（节选）　气象灾害防御工作坚持以人为本、预防为主、防抗救结合、科学应对的原则，
多项原则分项复核
-/
def check_fa80754e2ce7_4 : Rule :=
  ⟨"气象灾害防御工作", "坚持", "以人为本", "预防为主", ["防抗救结合", "科学应对"]⟩
theorem rule_fa80754e2ce7_4 (e : Evidence) :
    review check_fa80754e2ce7_4 e = .met ↔ confirmed check_fa80754e2ce7_4 e :=
  met_iff check_fa80754e2ce7_4 e
example : tests check_fa80754e2ce7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第三条（节选）　气象设施和气象探测环境保护实行分类保护、分级管理的原则。
并列原则分项复核
-/
def check_0821c50c221d_3 : Rule :=
  ⟨"气象设施和气象探测环境保护", "实行", "分类保护", "分级管理", []⟩
theorem rule_0821c50c221d_3 (e : Evidence) :
    review check_0821c50c221d_3 e = .met ↔ confirmed check_0821c50c221d_3 e :=
  met_iff check_0821c50c221d_3 e
example : tests check_0821c50c221d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第三条（节选）　开发和利用水土资源，坚持谁开发利用谁保护、谁造成水土流失谁治理谁补偿的原则。
并列原则分项复核
-/
def check_090c60e210c8_3 : Rule :=
  ⟨"开发和利用水土资源，", "坚持", "谁开发利用谁保护", "谁造成水土流失谁治理谁补偿", []⟩
theorem rule_090c60e210c8_3 (e : Evidence) :
    review check_090c60e210c8_3 e = .met ↔ confirmed check_090c60e210c8_3 e :=
  met_iff check_090c60e210c8_3 e
example : tests check_090c60e210c8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三条（节选）　河道管理、保护与开发利用应当服从防洪的总体安排，坚持全面规划、保护优先、统筹兼顾、综合利用的原则。
多项原则分项复核
-/
def check_01dab53e3469_3 : Rule :=
  ⟨"河道管理、保护与开发利用应当服从防洪的总体安排，", "坚持", "全面规划", "保护优先", ["统筹兼顾", "综合利用"]⟩
theorem rule_01dab53e3469_3 (e : Evidence) :
    review check_01dab53e3469_3 e = .met ↔ confirmed check_01dab53e3469_3 e :=
  met_iff check_01dab53e3469_3 e
example : tests check_01dab53e3469_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第三条（节选）　坚持绿色发展、人与自然和谐共生理念，贯彻节约优先、保护优先、自然恢复为主的方针，遵循预防为主、统筹规划、空间管控、系统治理、全民共治、损害担责的原则。
多项原则分项复核
-/
def check_e8d0998cc9fc_3 : Rule :=
  ⟨"坚持绿色发展、人与自然和谐共生理念，贯彻节约优先、保护优先、自然恢复为主的方针，", "遵循", "预防为主", "统筹规划", ["空间管控", "系统治理", "全民共治", "损害担责"]⟩
theorem rule_e8d0998cc9fc_3 (e : Evidence) :
    review check_e8d0998cc9fc_3 e = .met ↔ confirmed check_e8d0998cc9fc_3 e :=
  met_iff check_e8d0998cc9fc_3 e
example : tests check_e8d0998cc9fc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第三条（节选）　饮用水卫生监督管理工作应当贯彻预防为主的方针，实行防治结合、分类管理的原则。
并列原则分项复核
-/
def check_b95ea75c776f_3 : Rule :=
  ⟨"饮用水卫生监督管理工作应当贯彻预防为主的方针，", "实行", "防治结合", "分类管理", []⟩
theorem rule_b95ea75c776f_3 (e : Evidence) :
    review check_b95ea75c776f_3 e = .met ↔ confirmed check_b95ea75c776f_3 e :=
  met_iff check_b95ea75c776f_3 e
example : tests check_b95ea75c776f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三条（节选）　电力设施保护应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_d70b7ebaa6e2_3 : Rule :=
  ⟨"电力设施保护应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_d70b7ebaa6e2_3 (e : Evidence) :
    review check_d70b7ebaa6e2_3 e = .met ↔ confirmed check_d70b7ebaa6e2_3 e :=
  met_iff check_d70b7ebaa6e2_3 e
example : tests check_d70b7ebaa6e2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第四条（节选）　自然保护区的规划、建设和管理，必须按照可持续发展的方针，坚持保护为主、开发利用服从保护的原则。
并列原则分项复核
-/
def check_28637dc7c46c_4 : Rule :=
  ⟨"自然保护区的规划、建设和管理，必须按照可持续发展的方针，", "坚持", "保护为主", "开发利用服从保护", []⟩
theorem rule_28637dc7c46c_4 (e : Evidence) :
    review check_28637dc7c46c_4 e = .met ↔ confirmed check_28637dc7c46c_4 e :=
  met_iff check_28637dc7c46c_4 e
example : tests check_28637dc7c46c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第四条（节选）　节约用水坚持统筹规划、综合利用的原则。
并列原则分项复核
-/
def check_79cf5b887d7a_4 : Rule :=
  ⟨"节约用水", "坚持", "统筹规划", "综合利用", []⟩
theorem rule_79cf5b887d7a_4 (e : Evidence) :
    review check_79cf5b887d7a_4 e = .met ↔ confirmed check_79cf5b887d7a_4 e :=
  met_iff check_79cf5b887d7a_4 e
example : tests check_79cf5b887d7a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第四条（节选）　辐射环境监督管理工作实行统一监督、严格管理、预防为主、防治结合、安全第一的原则。
多项原则分项复核
-/
def check_480a04fad682_4 : Rule :=
  ⟨"辐射环境监督管理工作", "实行", "统一监督", "严格管理", ["预防为主", "防治结合", "安全第一"]⟩
theorem rule_480a04fad682_4 (e : Evidence) :
    review check_480a04fad682_4 e = .met ↔ confirmed check_480a04fad682_4 e :=
  met_iff check_480a04fad682_4 e
example : tests check_480a04fad682_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三条（节选）　边境管理应当坚持党委领导、政府负责、部门协作、各方参与，遵循依法管理、统筹推进、合力固边、严守国界、维护稳定的原则。
多项原则分项复核
-/
def check_002ece5ef011_3 : Rule :=
  ⟨"边境管理应当坚持党委领导、政府负责、部门协作、各方参与，", "遵循", "依法管理", "统筹推进", ["合力固边", "严守国界", "维护稳定"]⟩
theorem rule_002ece5ef011_3 (e : Evidence) :
    review check_002ece5ef011_3 e = .met ↔ confirmed check_002ece5ef011_3 e :=
  met_iff check_002ece5ef011_3 e
example : tests check_002ece5ef011_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第三条（节选）　流域水环境保护应当坚持人与自然和谐共生的基本方略，坚持山水林田湖草是生命共同体的理念，遵循保护优先、绿色发展、统筹规划、流域共治、系统保护、科学修复、严格监管、损害担责的原则，
多项原则分项复核
-/
def check_219ff7648ca9_3 : Rule :=
  ⟨"流域水环境保护应当坚持人与自然和谐共生的基本方略，坚持山水林田湖草是生命共同体的理念，", "遵循", "保护优先", "绿色发展", ["统筹规划", "流域共治", "系统保护", "科学修复", "严格监管", "损害担责"]⟩
theorem rule_219ff7648ca9_3 (e : Evidence) :
    review check_219ff7648ca9_3 e = .met ↔ confirmed check_219ff7648ca9_3 e :=
  met_iff check_219ff7648ca9_3 e
example : tests check_219ff7648ca9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第三条（节选）　陆生野生动物保护坚持保护优先、规范利用、严格监管的原则，
多项原则分项复核
-/
def check_47e0ed5558c2_3 : Rule :=
  ⟨"陆生野生动物保护", "坚持", "保护优先", "规范利用", ["严格监管"]⟩
theorem rule_47e0ed5558c2_3 (e : Evidence) :
    review check_47e0ed5558c2_3 e = .met ↔ confirmed check_47e0ed5558c2_3 e :=
  met_iff check_47e0ed5558c2_3 e
example : tests check_47e0ed5558c2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第四条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理应当遵循统筹规划、预防为主、风险管理、全程控制和社会共治的原则，
多项原则分项复核
-/
def check_3ca79ad0afe8_4 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理应当", "遵循", "统筹规划", "预防为主", ["风险管理", "全程控制和社会共治"]⟩
theorem rule_3ca79ad0afe8_4 (e : Evidence) :
    review check_3ca79ad0afe8_4 e = .met ↔ confirmed check_3ca79ad0afe8_4 e :=
  met_iff check_3ca79ad0afe8_4 e
example : tests check_3ca79ad0afe8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第五条（节选）　对矿泉水资源实行统一规划、合理开发、有效保护的原则。
多项原则分项复核
-/
def check_c29aecaf7aab_5 : Rule :=
  ⟨"对矿泉水资源", "实行", "统一规划", "合理开发", ["有效保护"]⟩
theorem rule_c29aecaf7aab_5 (e : Evidence) :
    review check_c29aecaf7aab_5 e = .met ↔ confirmed check_c29aecaf7aab_5 e :=
  met_iff check_c29aecaf7aab_5 e
example : tests check_c29aecaf7aab_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第三条（节选）　黑土地保护应当坚持数量、质量和生态并重，遵循统筹规划、因地制宜、用养结合、近期目标与远期目标结合、突出重点、综合施策的原则，
多项原则分项复核
-/
def check_39b7b0810824_3 : Rule :=
  ⟨"黑土地保护应当坚持数量、质量和生态并重，", "遵循", "统筹规划", "因地制宜", ["用养结合", "近期目标与远期目标结合", "突出重点", "综合施策"]⟩
theorem rule_39b7b0810824_3 (e : Evidence) :
    review check_39b7b0810824_3 e = .met ↔ confirmed check_39b7b0810824_3 e :=
  met_iff check_39b7b0810824_3 e
example : tests check_39b7b0810824_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十一条（节选）　管委会可根据其管理职能和开发建设的需要按照高效、精干的原则，
并列原则分项复核
-/
def check_5cb5a7048bcc_11 : Rule :=
  ⟨"管委会可根据其管理职能和开发建设的需要", "按照", "高效", "精干", []⟩
theorem rule_5cb5a7048bcc_11 (e : Evidence) :
    review check_5cb5a7048bcc_11 e = .met ↔ confirmed check_5cb5a7048bcc_11 e :=
  met_iff check_5cb5a7048bcc_11 e
example : tests check_5cb5a7048bcc_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
