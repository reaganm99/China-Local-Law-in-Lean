import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第七条（节选）　县级以上人民政府应当建立完善覆盖城乡、分工合理、功能清晰的中医药服务体系：（一）县级以上行政区域应当设置政府举办的中医医院，规模和等级标准应当符合国家有关规定；（二）政府举办的综合医院、妇幼保健机构和有条件的专科医院，应当设置中医药科室，其中二级以上综合医院中医床位数不低于医院核定床位数的百分之五；
按共同前提逐项核对前两项归属
-/
def check_ff926fcc50f5_7 : Rule :=
  ⟨"县级以上人民政府应当建立完善覆盖城乡、分工合理、功能清晰的中医药服务体系", .member, "县级以上行政区域应当设置政府举办的中医医院，规模和等级标准应当符合国家有关规定", "政府举办的综合医院、妇幼保健机构和有条件的专科医院，应当设置中医药科室，其中二级以上综合医院中医床位数不低于医院核定床位数的百分之五"⟩
theorem rule_ff926fcc50f5_7 (e : Evidence) (i : Position) :
    review check_ff926fcc50f5_7 e i = .listed ↔
    e.applies check_ff926fcc50f5_7 i (words check_ff926fcc50f5_7 i) = .yes ∧
    e.fact check_ff926fcc50f5_7 i (words check_ff926fcc50f5_7 i) = .yes :=
  positive_iff check_ff926fcc50f5_7 e i
example : tests check_ff926fcc50f5_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第六条（节选）　国有、集体企业及其控股的混合所有制企业对下列事项应当公开:（一）重要决策方面：1、发展目标和长远规划；2、改制、重组、兼并、租赁、承包、破产、拍卖方案；3、股本设计、增资扩股和股权激励方案；4、职工招聘、解聘方案。（二）生产、经营、管理方面：1、年度发展目标及完成情况；2、财务管理和审计、评估结果；3、对外投资和工程建设项目招投标；4、大宗物资采购；5、租赁、承包合同及执行情况；6、目标管理落实情况；7、重要规章制度的制定和执行。
按共同前提逐项核对前两项归属
-/
def check_ee18577bbcff_6 : Rule :=
  ⟨"国有、集体企业及其控股的混合所有制企业对下列事项应当公开", .member, "重要决策方面：1、发展目标和长远规划；2、改制、重组、兼并、租赁、承包、破产、拍卖方案；3、股本设计、增资扩股和股权激励方案；4、职工招聘、解聘方案", "生产、经营、管理方面：1、年度发展目标及完成情况；2、财务管理和审计、评估结果；3、对外投资和工程建设项目招投标；4、大宗物资采购；5、租赁、承包合同及执行情况；6、目标管理落实情况；7、重要规章制度的制定和执行"⟩
theorem rule_ee18577bbcff_6 (e : Evidence) (i : Position) :
    review check_ee18577bbcff_6 e i = .listed ↔
    e.applies check_ee18577bbcff_6 i (words check_ee18577bbcff_6 i) = .yes ∧
    e.fact check_ee18577bbcff_6 i (words check_ee18577bbcff_6 i) = .yes :=
  positive_iff check_ee18577bbcff_6 e i
example : tests check_ee18577bbcff_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十五条（节选）　残疾人联合会及其工作人员有下列行为之一的，由所在单位或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）违反本条例第八条第二款规定，未依法核发残疾人证的；（二）违反本条例第十五条规定，未依法组织开展残疾儿童筛查、诊断、评估、监测和转介工作的；
按共同前提逐项核对前两项归属
-/
def check_0c10d98d54c1_55 : Rule :=
  ⟨"残疾人联合会及其工作人员有下列行为之一的，由所在单位或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .member, "违反本条例第八条第二款规定，未依法核发残疾人证的", "违反本条例第十五条规定，未依法组织开展残疾儿童筛查、诊断、评估、监测和转介工作的"⟩
theorem rule_0c10d98d54c1_55 (e : Evidence) (i : Position) :
    review check_0c10d98d54c1_55 e i = .listed ↔
    e.applies check_0c10d98d54c1_55 i (words check_0c10d98d54c1_55 i) = .yes ∧
    e.fact check_0c10d98d54c1_55 i (words check_0c10d98d54c1_55 i) = .yes :=
  positive_iff check_0c10d98d54c1_55 e i
example : tests check_0c10d98d54c1_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十二条（节选）　水土流失治理应当根据不同区域的水土流失特点，因地制宜、分类施策：（一）大小兴安岭山地区主要以水源涵养、生态维护为主，采取封育保护、生态修复、侵蚀沟治理和退耕还林、还草、还湿等措施；（二）东南部、西部山地丘陵区主要以土壤保持、防灾减灾和矿山治理为主，采取小流域综合治理、坡耕地和侵蚀沟专项治理以及矿山水土保持功能恢复等措施；
按共同前提逐项核对前两项归属
-/
def check_6a7349b3b443_32 : Rule :=
  ⟨"水土流失治理应当根据不同区域的水土流失特点，因地制宜、分类施策", .member, "大小兴安岭山地区主要以水源涵养、生态维护为主，采取封育保护、生态修复、侵蚀沟治理和退耕还林、还草、还湿等措施", "东南部、西部山地丘陵区主要以土壤保持、防灾减灾和矿山治理为主，采取小流域综合治理、坡耕地和侵蚀沟专项治理以及矿山水土保持功能恢复等措施"⟩
theorem rule_6a7349b3b443_32 (e : Evidence) (i : Position) :
    review check_6a7349b3b443_32 e i = .listed ↔
    e.applies check_6a7349b3b443_32 i (words check_6a7349b3b443_32 i) = .yes ∧
    e.fact check_6a7349b3b443_32 i (words check_6a7349b3b443_32 i) = .yes :=
  positive_iff check_6a7349b3b443_32 e i
example : tests check_6a7349b3b443_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第三十九条（节选）　公安机关对符合下列情形之一的吸毒人员不再实行动态管控，并及时更新维护相关信息，但拒绝接受社区戒毒、社区康复或者严重违反社区戒毒、社区康复协议的除外：（一）吸毒被查获后，未被认定为吸毒成瘾，自被查获之日起三年内没有吸毒行为的；（二）被责令社区戒毒、社区康复，自执行之日起三年内没有吸毒行为的；
按共同前提逐项核对前两项归属
-/
def check_f2c9fc2b78f2_39 : Rule :=
  ⟨"公安机关对符合下列情形之一的吸毒人员不再实行动态管控，并及时更新维护相关信息，但拒绝接受社区戒毒、社区康复或者严重违反社区戒毒、社区康复协议的除外", .member, "吸毒被查获后，未被认定为吸毒成瘾，自被查获之日起三年内没有吸毒行为的", "被责令社区戒毒、社区康复，自执行之日起三年内没有吸毒行为的"⟩
theorem rule_f2c9fc2b78f2_39 (e : Evidence) (i : Position) :
    review check_f2c9fc2b78f2_39 e i = .listed ↔
    e.applies check_f2c9fc2b78f2_39 i (words check_f2c9fc2b78f2_39 i) = .yes ∧
    e.fact check_f2c9fc2b78f2_39 i (words check_f2c9fc2b78f2_39 i) = .yes :=
  positive_iff check_f2c9fc2b78f2_39 e i
example : tests check_f2c9fc2b78f2_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第四十条（节选）　动态管控期间的吸毒人员在下列岗位工作的，公安机关应当通报其所在单位，所在单位应当予以调离：（一）各类火车、机动车辆、船舶、轨道交通、航空器的驾驶、信号、指挥等岗位；（二）电力、燃气、供热、石油、化工、仓储等行业对公共安全负有重大责任的岗位；
按共同前提逐项核对前两项归属
-/
def check_f2c9fc2b78f2_40 : Rule :=
  ⟨"动态管控期间的吸毒人员在下列岗位工作的，公安机关应当通报其所在单位，所在单位应当予以调离", .member, "各类火车、机动车辆、船舶、轨道交通、航空器的驾驶、信号、指挥等岗位", "电力、燃气、供热、石油、化工、仓储等行业对公共安全负有重大责任的岗位"⟩
theorem rule_f2c9fc2b78f2_40 (e : Evidence) (i : Position) :
    review check_f2c9fc2b78f2_40 e i = .listed ↔
    e.applies check_f2c9fc2b78f2_40 i (words check_f2c9fc2b78f2_40 i) = .yes ∧
    e.fact check_f2c9fc2b78f2_40 i (words check_f2c9fc2b78f2_40 i) = .yes :=
  positive_iff check_f2c9fc2b78f2_40 e i
example : tests check_f2c9fc2b78f2_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十条（节选）　有下列行为之一的，由公安机关交通管理部门责令行为人限期改正；逾期不改的，处以一千元罚款：（一）在道路两侧及隔离带上种植树木、其他植物和未及时予以修剪或者设置广告牌、管线以及悬挂标语和其他设施遮挡路灯、交通信号灯、交通标志，妨碍安全视距的；（二）城市道路两侧单位、居民区未按照规定设置机动车出入口的；
按共同前提逐项核对前两项归属
-/
def check_d3f68cd1e21b_140 : Rule :=
  ⟨"有下列行为之一的，由公安机关交通管理部门责令行为人限期改正；逾期不改的，处以一千元罚款", .member, "在道路两侧及隔离带上种植树木、其他植物和未及时予以修剪或者设置广告牌、管线以及悬挂标语和其他设施遮挡路灯、交通信号灯、交通标志，妨碍安全视距的", "城市道路两侧单位、居民区未按照规定设置机动车出入口的"⟩
theorem rule_d3f68cd1e21b_140 (e : Evidence) (i : Position) :
    review check_d3f68cd1e21b_140 e i = .listed ↔
    e.applies check_d3f68cd1e21b_140 i (words check_d3f68cd1e21b_140 i) = .yes ∧
    e.fact check_d3f68cd1e21b_140 i (words check_d3f68cd1e21b_140 i) = .yes :=
  positive_iff check_d3f68cd1e21b_140 e i
example : tests check_d3f68cd1e21b_140 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十二条（节选）　运输危险化学品车辆有下列情形之一的，由公安机关交通管理部门责令改正，有第一项情形的，处以一万元罚款；有第二项至第四项情形之一的，处以三万元罚款；有第五项情形的，处以五万元罚款；有第六项至第九项情形之一的，处以七万元罚款：（一）危险化学品运输车辆未悬挂或者喷涂警示标志，或者悬挂或者喷涂的警示标志不符合国家标准要求的；（二）通过道路运输危险化学品，不配备押运人的；
按共同前提逐项核对前两项归属
-/
def check_d3f68cd1e21b_152 : Rule :=
  ⟨"运输危险化学品车辆有下列情形之一的，由公安机关交通管理部门责令改正，有第一项情形的，处以一万元罚款；有第二项至第四项情形之一的，处以三万元罚款；有第五项情形的，处以五万元罚款；有第六项至第九项情形之一的，处以七万元罚款", .member, "危险化学品运输车辆未悬挂或者喷涂警示标志，或者悬挂或者喷涂的警示标志不符合国家标准要求的", "通过道路运输危险化学品，不配备押运人的"⟩
theorem rule_d3f68cd1e21b_152 (e : Evidence) (i : Position) :
    review check_d3f68cd1e21b_152 e i = .listed ↔
    e.applies check_d3f68cd1e21b_152 i (words check_d3f68cd1e21b_152 i) = .yes ∧
    e.fact check_d3f68cd1e21b_152 i (words check_d3f68cd1e21b_152 i) = .yes :=
  positive_iff check_d3f68cd1e21b_152 e i
example : tests check_d3f68cd1e21b_152 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
