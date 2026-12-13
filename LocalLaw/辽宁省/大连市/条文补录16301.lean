import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第二条（节选）　医疗卫生服务机构具体包括：（一）医院（含公立医院和社会办医院）；（二）基层医疗卫生机构（含乡镇卫生院、社区卫生服务中心、村卫生室、医务室、门诊部等）；
按引导语核对前两项的归属
-/
def check_4aac768808f1_2 : Rule :=
  ⟨"医疗卫生服务机构具体包括", .member, "医院（含公立医院和社会办医院）", "基层医疗卫生机构（含乡镇卫生院、社区卫生服务中心、村卫生室、医务室、门诊部等）"⟩
theorem rule_4aac768808f1_2 (e : Evidence) (i : Position) :
    review check_4aac768808f1_2 e i = .listed ↔
    e.applies check_4aac768808f1_2 i (words check_4aac768808f1_2 i) = .yes ∧
    e.fact check_4aac768808f1_2 i (words check_4aac768808f1_2 i) = .yes :=
  positive_iff check_4aac768808f1_2 e i
example : tests check_4aac768808f1_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第三十二条（节选）　在历史城区、历史片区、历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区和历史建筑保护范围内，禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等；
按引导语核对前两项禁止事项
-/
def check_2028b2c6187d_32 : Rule :=
  ⟨"在历史城区、历史片区、历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区和历史建筑保护范围内，禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、传统街巷、道路等"⟩
theorem rule_2028b2c6187d_32 (e : Evidence) (i : Position) :
    review check_2028b2c6187d_32 e i = .prohibited ↔
    e.applies check_2028b2c6187d_32 i (words check_2028b2c6187d_32 i) = .yes ∧
    e.fact check_2028b2c6187d_32 i (words check_2028b2c6187d_32 i) = .yes :=
  positive_iff check_2028b2c6187d_32 e i
example : tests check_2028b2c6187d_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十三条（节选）　下列建设项目免予建设工程设计方案审查：（一）总建筑面积五百平方米以下建设项目，但可能严重影响居民生活和城市风貌的建设项目除外；（二）工业园区内的标准厂房、普通仓库工程；
按引导语核对前两项的归属
-/
def check_a10de80f26eb_53 : Rule :=
  ⟨"下列建设项目免予建设工程设计方案审查", .member, "总建筑面积五百平方米以下建设项目，但可能严重影响居民生活和城市风貌的建设项目除外", "工业园区内的标准厂房、普通仓库工程"⟩
theorem rule_a10de80f26eb_53 (e : Evidence) (i : Position) :
    review check_a10de80f26eb_53 e i = .listed ↔
    e.applies check_a10de80f26eb_53 i (words check_a10de80f26eb_53 i) = .yes ∧
    e.fact check_a10de80f26eb_53 i (words check_a10de80f26eb_53 i) = .yes :=
  positive_iff check_a10de80f26eb_53 e i
example : tests check_a10de80f26eb_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六十九条（节选）　违反本条例规定，本市各级人民政府、自然资源主管部门等有关部门及其工作人员，有下列情形之一的，由有权机关责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法组织编制相关国土空间规划，或者未按法定程序编制、审批、修改相关国土空间规划的；（二）对不符合法定条件的申请人核发各类规划许可证，或者对符合法定条件的申请人未在法定期限内核发各类规划许可证的；
按引导语核对前两项的归属
-/
def check_a10de80f26eb_69 : Rule :=
  ⟨"违反本条例规定，本市各级人民政府、自然资源主管部门等有关部门及其工作人员，有下列情形之一的，由有权机关责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未依法组织编制相关国土空间规划，或者未按法定程序编制、审批、修改相关国土空间规划的", "对不符合法定条件的申请人核发各类规划许可证，或者对符合法定条件的申请人未在法定期限内核发各类规划许可证的"⟩
theorem rule_a10de80f26eb_69 (e : Evidence) (i : Position) :
    review check_a10de80f26eb_69 e i = .listed ↔
    e.applies check_a10de80f26eb_69 i (words check_a10de80f26eb_69 i) = .yes ∧
    e.fact check_a10de80f26eb_69 i (words check_a10de80f26eb_69 i) = .yes :=
  positive_iff check_a10de80f26eb_69 e i
example : tests check_a10de80f26eb_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第七十三条（节选）　本条例下列用语的含义：（一）分区规划，是指市辖区范围内，根据需要，依照经依法批准的市级国土空间总体规划，对土地利用、人口分布和公共服务设施、基础设施的配置等做出进一步安排，对城镇开发边界内的详细规划提出指导性要求。（二）村庄规划，是指国土空间规划体系中城镇开发边界外乡村地区的详细规划，是法定规划，是开展国土空间开发保护活动、实施国土空间用途管制、核发乡村建设项目规划许可、进行各项建设等的法定依据。
按引导语核对前两项的归属
-/
def check_a10de80f26eb_73 : Rule :=
  ⟨"本条例下列用语的含义", .member, "分区规划，是指市辖区范围内，根据需要，依照经依法批准的市级国土空间总体规划，对土地利用、人口分布和公共服务设施、基础设施的配置等做出进一步安排，对城镇开发边界内的详细规划提出指导性要求", "村庄规划，是指国土空间规划体系中城镇开发边界外乡村地区的详细规划，是法定规划，是开展国土空间开发保护活动、实施国土空间用途管制、核发乡村建设项目规划许可、进行各项建设等的法定依据"⟩
theorem rule_a10de80f26eb_73 (e : Evidence) (i : Position) :
    review check_a10de80f26eb_73 e i = .listed ↔
    e.applies check_a10de80f26eb_73 i (words check_a10de80f26eb_73 i) = .yes ∧
    e.fact check_a10de80f26eb_73 i (words check_a10de80f26eb_73 i) = .yes :=
  positive_iff check_a10de80f26eb_73 e i
example : tests check_a10de80f26eb_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四十九条（节选）　违反本条例的，由环境卫生主管部门或者环境卫生管理机构责令改正，并可以按下列规定处罚：（一）环境卫生维护责任区责任人不履行责任的，处二千元以上一万元以下罚款；（二）随地吐痰、便溺，乱丢烟蒂、果皮核、纸屑、口香糖饮料罐（瓶、盒）、塑料袋等废弃物的，处五十元以上二百元以下罚款；
按引导语核对前两项的归属
-/
def check_48e1b85af5a7_49 : Rule :=
  ⟨"违反本条例的，由环境卫生主管部门或者环境卫生管理机构责令改正，并可以按下列规定处罚", .member, "环境卫生维护责任区责任人不履行责任的，处二千元以上一万元以下罚款", "随地吐痰、便溺，乱丢烟蒂、果皮核、纸屑、口香糖饮料罐（瓶、盒）、塑料袋等废弃物的，处五十元以上二百元以下罚款"⟩
theorem rule_48e1b85af5a7_49 (e : Evidence) (i : Position) :
    review check_48e1b85af5a7_49 e i = .listed ↔
    e.applies check_48e1b85af5a7_49 i (words check_48e1b85af5a7_49 i) = .yes ∧
    e.fact check_48e1b85af5a7_49 i (words check_48e1b85af5a7_49 i) = .yes :=
  positive_iff check_48e1b85af5a7_49 e i
example : tests check_48e1b85af5a7_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第十二条（节选）　倡导公民维护市容和公共环境卫生，自觉遵守下列行为规范：（一）维护市容整洁，不乱涂、乱画、乱刻，不随意张贴、悬挂、发放广告传单；（二）维护公共环境卫生，不随地吐痰、便溺，不乱扔烟头、杂物；
按引导语核对前两项的归属
-/
def check_32261f92ae51_12 : Rule :=
  ⟨"倡导公民维护市容和公共环境卫生，自觉遵守下列行为规范", .member, "维护市容整洁，不乱涂、乱画、乱刻，不随意张贴、悬挂、发放广告传单", "维护公共环境卫生，不随地吐痰、便溺，不乱扔烟头、杂物"⟩
theorem rule_32261f92ae51_12 (e : Evidence) (i : Position) :
    review check_32261f92ae51_12 e i = .listed ↔
    e.applies check_32261f92ae51_12 i (words check_32261f92ae51_12 i) = .yes ∧
    e.fact check_32261f92ae51_12 i (words check_32261f92ae51_12 i) = .yes :=
  positive_iff check_32261f92ae51_12 e i
example : tests check_32261f92ae51_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十三条（节选）　市及区（市）县精神文明建设工作机构联席会议制度成员单位，应当健全并落实普法责任制，加强文明行为宣传教育，依法查处本领域的违法行为，并按照职责做好文明行为促进工作：（一）文化和旅游主管部门应当加强公共文化服务，规划、引导公共文化产品创作、推广和宣传，规范文化市场秩序；加强旅游经营者及其从业人员的规范管理，维护正常旅游秩序，加强文明旅游宣传教育和旅游市场监督检查；（二）教育行政主管部门应当将文明行为教育纳入教育、教学内容，提升师生文明素养；
按引导语核对前两项的归属
-/
def check_32261f92ae51_33 : Rule :=
  ⟨"市及区（市）县精神文明建设工作机构联席会议制度成员单位，应当健全并落实普法责任制，加强文明行为宣传教育，依法查处本领域的违法行为，并按照职责做好文明行为促进工作", .member, "文化和旅游主管部门应当加强公共文化服务，规划、引导公共文化产品创作、推广和宣传，规范文化市场秩序；加强旅游经营者及其从业人员的规范管理，维护正常旅游秩序，加强文明旅游宣传教育和旅游市场监督检查", "教育行政主管部门应当将文明行为教育纳入教育、教学内容，提升师生文明素养"⟩
theorem rule_32261f92ae51_33 (e : Evidence) (i : Position) :
    review check_32261f92ae51_33 e i = .listed ↔
    e.applies check_32261f92ae51_33 i (words check_32261f92ae51_33 i) = .yes ∧
    e.fact check_32261f92ae51_33 i (words check_32261f92ae51_33 i) = .yes :=
  positive_iff check_32261f92ae51_33 e i
example : tests check_32261f92ae51_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三十八条（节选）　违反本条例规定，区（市）县人民政府、气象主管机构和其他有关主管部门及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制气象灾害防御规划或者气象灾害应急预案的；（二）未按照规定采取气象灾害预防措施的；
按引导语核对前两项的归属
-/
def check_d349e684a890_38 : Rule :=
  ⟨"违反本条例规定，区（市）县人民政府、气象主管机构和其他有关主管部门及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制气象灾害防御规划或者气象灾害应急预案的", "未按照规定采取气象灾害预防措施的"⟩
theorem rule_d349e684a890_38 (e : Evidence) (i : Position) :
    review check_d349e684a890_38 e i = .listed ↔
    e.applies check_d349e684a890_38 i (words check_d349e684a890_38 i) = .yes ∧
    e.fact check_d349e684a890_38 i (words check_d349e684a890_38 i) = .yes :=
  positive_iff check_d349e684a890_38 e i
example : tests check_d349e684a890_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第十条（节选）　公民对下列需要代理的事项，因经济困难没有委托代理人的，可以申请法律援助：（一）依法请求国家赔偿的；（二）请求给予社会保险待遇或者最低生活保障待遇的；
按引导语核对前两项的归属
-/
def check_ba7f9f4980ba_10 : Rule :=
  ⟨"公民对下列需要代理的事项，因经济困难没有委托代理人的，可以申请法律援助", .member, "依法请求国家赔偿的", "请求给予社会保险待遇或者最低生活保障待遇的"⟩
theorem rule_ba7f9f4980ba_10 (e : Evidence) (i : Position) :
    review check_ba7f9f4980ba_10 e i = .listed ↔
    e.applies check_ba7f9f4980ba_10 i (words check_ba7f9f4980ba_10 i) = .yes ∧
    e.fact check_ba7f9f4980ba_10 i (words check_ba7f9f4980ba_10 i) = .yes :=
  positive_iff check_ba7f9f4980ba_10 e i
example : tests check_ba7f9f4980ba_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十三条（节选）　物业服务人应当履行以下义务：（一）按照物业服务合同提供物业服务；（二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
按引导语核对前两项义务
-/
def check_588eaf6617b7_43 : Rule :=
  ⟨"物业服务人应当履行以下义务", .must, "按照物业服务合同提供物业服务", "及时向业主、物业使用人告知安全合理使用物业的注意事项"⟩
theorem rule_588eaf6617b7_43 (e : Evidence) (i : Position) :
    review check_588eaf6617b7_43 e i = .fulfilled ↔
    e.applies check_588eaf6617b7_43 i (words check_588eaf6617b7_43 i) = .yes ∧
    e.fact check_588eaf6617b7_43 i (words check_588eaf6617b7_43 i) = .yes :=
  positive_iff check_588eaf6617b7_43 e i
example : tests check_588eaf6617b7_43 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六十一条（节选）　区（市）县人民政府相关主管部门和机构按照各自职责，负责物业管理区域内下列工作：（一）住房和城乡建设主管部门负责对建设单位履行建筑工程质量保修责任的监督检查；（二）自然资源主管部门负责物业服务用房的规划许可及核实；
按引导语核对前两项的归属
-/
def check_588eaf6617b7_61 : Rule :=
  ⟨"区（市）县人民政府相关主管部门和机构按照各自职责，负责物业管理区域内下列工作", .member, "住房和城乡建设主管部门负责对建设单位履行建筑工程质量保修责任的监督检查", "自然资源主管部门负责物业服务用房的规划许可及核实"⟩
theorem rule_588eaf6617b7_61 (e : Evidence) (i : Position) :
    review check_588eaf6617b7_61 e i = .listed ↔
    e.applies check_588eaf6617b7_61 i (words check_588eaf6617b7_61 i) = .yes ∧
    e.fact check_588eaf6617b7_61 i (words check_588eaf6617b7_61 i) = .yes :=
  positive_iff check_588eaf6617b7_61 e i
example : tests check_588eaf6617b7_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六十四条（节选）　物业服务活动的下列事项应当纳入物业服务项目动态监督管理范围，监督管理情况应当作为物业服务企业信用评价的重要依据：（一）物业服务合同、物业承接查验等备案情况；（二）信息公示情况；
按引导语核对前两项的归属
-/
def check_588eaf6617b7_64 : Rule :=
  ⟨"物业服务活动的下列事项应当纳入物业服务项目动态监督管理范围，监督管理情况应当作为物业服务企业信用评价的重要依据", .member, "物业服务合同、物业承接查验等备案情况", "信息公示情况"⟩
theorem rule_588eaf6617b7_64 (e : Evidence) (i : Position) :
    review check_588eaf6617b7_64 e i = .listed ↔
    e.applies check_588eaf6617b7_64 i (words check_588eaf6617b7_64 i) = .yes ∧
    e.fact check_588eaf6617b7_64 i (words check_588eaf6617b7_64 i) = .yes :=
  positive_iff check_588eaf6617b7_64 e i
example : tests check_588eaf6617b7_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第七十三条（节选）　企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：（一）超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的；（二）未依法取得排污许可证或者未按照排污许可证要求排放污染物的；
按引导语核对前两项的归属
-/
def check_320925f3caed_73 : Rule :=
  ⟨"企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .member, "超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的", "未依法取得排污许可证或者未按照排污许可证要求排放污染物的"⟩
theorem rule_320925f3caed_73 (e : Evidence) (i : Position) :
    review check_320925f3caed_73 e i = .listed ↔
    e.applies check_320925f3caed_73 i (words check_320925f3caed_73 i) = .yes ∧
    e.fact check_320925f3caed_73 i (words check_320925f3caed_73 i) = .yes :=
  positive_iff check_320925f3caed_73 e i
example : tests check_320925f3caed_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十条（节选）　生活垃圾收集、运输作业，应当遵守下列规定：（一）使用专用车辆、船舶分类运输。专用车辆、船舶明显标示运输生活垃圾的类别，做到密闭整洁，并安装车辆行驶及装卸记录仪；（二）作业完毕后，将生活垃圾分类收集容器及时保洁、复位，并清理作业场地，保持生活垃圾分类收集容器和周边环境干净整洁；
按引导语核对前两项义务
-/
def check_4f9a76a581cd_40 : Rule :=
  ⟨"生活垃圾收集、运输作业，应当遵守下列规定", .must, "使用专用车辆、船舶分类运输。专用车辆、船舶明显标示运输生活垃圾的类别，做到密闭整洁，并安装车辆行驶及装卸记录仪", "作业完毕后，将生活垃圾分类收集容器及时保洁、复位，并清理作业场地，保持生活垃圾分类收集容器和周边环境干净整洁"⟩
theorem rule_4f9a76a581cd_40 (e : Evidence) (i : Position) :
    review check_4f9a76a581cd_40 e i = .fulfilled ↔
    e.applies check_4f9a76a581cd_40 i (words check_4f9a76a581cd_40 i) = .yes ∧
    e.fact check_4f9a76a581cd_40 i (words check_4f9a76a581cd_40 i) = .yes :=
  positive_iff check_4f9a76a581cd_40 e i
example : tests check_4f9a76a581cd_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十一条（节选）　行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等在法定权限范围内，就相关联的事项可以对失信主体依法采取以下监管或者惩戒措施：（一）进行约谈、告诫，书面警示，通报批评，责令整改；（二）在日常监管中，根据监管需要，建立重点关注对象名单制度，实施与其失信程度相对应的监管措施；
按引导语核对前两项的归属
-/
def check_d15e3820234d_31 : Rule :=
  ⟨"行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等在法定权限范围内，就相关联的事项可以对失信主体依法采取以下监管或者惩戒措施", .member, "进行约谈、告诫，书面警示，通报批评，责令整改", "在日常监管中，根据监管需要，建立重点关注对象名单制度，实施与其失信程度相对应的监管措施"⟩
theorem rule_d15e3820234d_31 (e : Evidence) (i : Position) :
    review check_d15e3820234d_31 e i = .listed ↔
    e.applies check_d15e3820234d_31 i (words check_d15e3820234d_31 i) = .yes ∧
    e.fact check_d15e3820234d_31 i (words check_d15e3820234d_31 i) = .yes :=
  positive_iff check_d15e3820234d_31 e i
example : tests check_d15e3820234d_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
