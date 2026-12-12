import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当依法编制监管事项清单，明确监管主体、对象、内容、方式和处置责任等事项，实行清单动态调整并向社会公布。
并列公开核对
-/
def check_51c0390a6eaf_38 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "依法编制监管事项清单，明确监管主体、对象、内容、方式和处置责任等事项，实行清单动态调整", .audience "向社会", "公布"⟩
theorem rule_51c0390a6eaf_38 (e : Evidence) :
    review check_51c0390a6eaf_38 e = .met ↔ fulfilled check_51c0390a6eaf_38 e :=
  met_iff check_51c0390a6eaf_38 e
example : tests check_51c0390a6eaf_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_0d01e7fd8e81_52 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_0d01e7fd8e81_52 (e : Evidence) :
    review check_0d01e7fd8e81_52 e = .met ↔ fulfilled check_0d01e7fd8e81_52 e :=
  met_iff check_0d01e7fd8e81_52 e
example : tests check_0d01e7fd8e81_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第十三条（节选）　县（市、区）人民政府古树名木主管部门，应当对本行政区域内的古树群落予以认定、划定保护范围、落实保护措施，并向社会公布。
并列公开核对
-/
def check_e692d64eda79_13 : Rule := ⟨"县（市、区）人民政府古树名木主管部门，", "对本行政区域内的古树群落予以认定、划定保护范围、落实保护措施", .audience "向社会", "公布"⟩
theorem rule_e692d64eda79_13 (e : Evidence) :
    review check_e692d64eda79_13 e = .met ↔ fulfilled check_e692d64eda79_13 e :=
  met_iff check_e692d64eda79_13 e
example : tests check_e692d64eda79_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第四十二条（节选）　城镇照明设施的设置，应当依据城镇照明专项规划，符合城镇容貌标准、环境保护和机场净空管理要求，并保持整洁、完好和正常运行，
并列行为核对
-/
def check_4142b0dcd456_42 : Rule := ⟨"城镇照明设施的设置，", "依据城镇照明专项规划，符合城镇容貌标准、环境保护和机场净空管理要求", .none, "保持整洁、完好和正常运行"⟩
theorem rule_4142b0dcd456_42 (e : Evidence) :
    review check_4142b0dcd456_42 e = .met ↔ fulfilled check_4142b0dcd456_42 e :=
  met_iff check_4142b0dcd456_42 e
example : tests check_4142b0dcd456_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十九条（节选）　防洪护岸、河道治理、供水、航道整治、港口、国家重要基础设施等涉及公共安全、公众利益的建设项目，确需在大运河岸线保护区、保留区内实施的，建设单位应当严格按照法律法规要求履行相关手续并采取有效保护措施。
并列行为核对
-/
def check_461c8651c8b6_19 : Rule := ⟨"防洪护岸、河道治理、供水、航道整治、港口、国家重要基础设施等涉及公共安全、公众利益的建设项目，确需在大运河岸线保护区、保留区内实施的，建设单位", "严格按照法律法规要求履行相关手续", .none, "采取有效保护措施"⟩
theorem rule_461c8651c8b6_19 (e : Evidence) :
    review check_461c8651c8b6_19 e = .met ↔ fulfilled check_461c8651c8b6_19 e :=
  met_iff check_461c8651c8b6_19 e
example : tests check_461c8651c8b6_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文节选
第四条（节选）　客运出租汽车驾驶员应当取得出租汽车驾驶员从业资格证，并按照规定办理注册。
并列行为核对
-/
def check_f02bc510ed2c_4 : Rule := ⟨"客运出租汽车驾驶员", "取得出租汽车驾驶员从业资格证", .none, "按照规定办理注册"⟩
theorem rule_f02bc510ed2c_4 (e : Evidence) :
    review check_f02bc510ed2c_4 e = .met ↔ fulfilled check_f02bc510ed2c_4 e :=
  met_iff check_f02bc510ed2c_4 e
example : tests check_f02bc510ed2c_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第十四条（节选）　对家庭成员中的残疾人应当履行扶养义务，并鼓励和帮助残疾人增强自强自立能力；
并列行为核对
-/
def check_cc49fe915bac_14 : Rule := ⟨"对家庭成员中的残疾人", "履行扶养义务", .none, "鼓励和帮助残疾人增强自强自立能力"⟩
theorem rule_cc49fe915bac_14 (e : Evidence) :
    review check_cc49fe915bac_14 e = .met ↔ fulfilled check_cc49fe915bac_14 e :=
  met_iff check_cc49fe915bac_14 e
example : tests check_cc49fe915bac_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十六条（节选）　考古调查、勘探、发掘项目实施期间，从事考古发掘的单位应当制定考古工地安全措施并严格落实。
并列行为核对
-/
def check_7ab21dc29727_16 : Rule := ⟨"考古调查、勘探、发掘项目实施期间，从事考古发掘的单位", "制定考古工地安全措施", .none, "严格落实"⟩
theorem rule_7ab21dc29727_16 (e : Evidence) :
    review check_7ab21dc29727_16 e = .met ↔ fulfilled check_7ab21dc29727_16 e :=
  met_iff check_7ab21dc29727_16 e
example : tests check_7ab21dc29727_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十八条（节选）　博物馆、图书馆和其他文物收藏单位对其收藏的文物（以下称馆藏文物），必须按照国家有关文物定级标准区分文物等级，设置档案，建立严格的管理制度，并报主管的文物行政部门备案。
并列行为核对
-/
def check_7ab21dc29727_18 : Rule := ⟨"博物馆、图书馆和其他文物收藏单位对其收藏的文物（以下称馆藏文物），", "按照国家有关文物定级标准区分文物等级，设置档案，建立严格的管理制度", .none, "报主管的文物行政部门备案"⟩
theorem rule_7ab21dc29727_18 (e : Evidence) :
    review check_7ab21dc29727_18 e = .met ↔ fulfilled check_7ab21dc29727_18 e :=
  met_iff check_7ab21dc29727_18 e
example : tests check_7ab21dc29727_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十二条（节选）　编制智慧城市发展总体规划和专项规划，应当组织专家论证，并向社会公开征求意见。
并列公开核对
-/
def check_9749cb09df81_12 : Rule := ⟨"编制智慧城市发展总体规划和专项规划，", "组织专家论证", .audience "向社会", "公开征求意见"⟩
theorem rule_9749cb09df81_12 (e : Evidence) :
    review check_9749cb09df81_12 e = .met ↔ fulfilled check_9749cb09df81_12 e :=
  met_iff check_9749cb09df81_12 e
example : tests check_9749cb09df81_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十四条（节选）　新建城镇污水集中处理设施污水排放口应当配套建设与其规模相适应的水质净化工程，并保障规范稳定运行，
并列行为核对
-/
def check_037a28b8c8f0_44 : Rule := ⟨"新建城镇污水集中处理设施污水排放口", "配套建设与其规模相适应的水质净化工程", .none, "保障规范稳定运行"⟩
theorem rule_037a28b8c8f0_44 (e : Evidence) :
    review check_037a28b8c8f0_44 e = .met ↔ fulfilled check_037a28b8c8f0_44 e :=
  met_iff check_037a28b8c8f0_44 e
example : tests check_037a28b8c8f0_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第四十三条（节选）　实行政府指导价的，市、县（市、区）人民政府价格主管部门应当会同物业主管部门，根据物业种类、服务内容、服务等级、服务成本等，制定相应的基准价和浮动幅度，并向社会公布。
并列公开核对
-/
def check_c8b7975faa86_43 : Rule := ⟨"实行政府指导价的，市、县（市、区）人民政府价格主管部门", "会同物业主管部门，根据物业种类、服务内容、服务等级、服务成本等，制定相应的基准价和浮动幅度", .audience "向社会", "公布"⟩
theorem rule_c8b7975faa86_43 (e : Evidence) :
    review check_c8b7975faa86_43 e = .met ↔ fulfilled check_c8b7975faa86_43 e :=
  met_iff check_c8b7975faa86_43 e
example : tests check_c8b7975faa86_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十九条（节选）　业主公共收益由物业服务人管理的，应当单独列账，独立核算，并定期向业主大会、业主委员会报告收支情况。
并列时效核对
-/
def check_c8b7975faa86_59 : Rule := ⟨"业主公共收益由物业服务人管理的，", "单独列账，独立核算", .timing "定期", "向业主大会、业主委员会报告收支情况"⟩
theorem rule_c8b7975faa86_59 (e : Evidence) :
    review check_c8b7975faa86_59 e = .met ↔ fulfilled check_c8b7975faa86_59 e :=
  met_iff check_c8b7975faa86_59 e
example : tests check_c8b7975faa86_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
