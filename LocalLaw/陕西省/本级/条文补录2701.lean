import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第六条（节选）　常务委员会组成人员应当依照宪法和法律规定切实履行职责，优先执行所担任的常务委员会职务，
遵照依据核对
-/
def check_91fc532e592d_6 : Rule := ⟨"常务委员会组成人员", .source, "依照", "宪法和法律规定切实履行职责", "优先执行所担任的常务委员会职务"⟩
theorem rule_91fc532e592d_6 (e : Evidence) :
    review check_91fc532e592d_6 e = .met ↔ fulfilled check_91fc532e592d_6 e :=
  met_iff check_91fc532e592d_6 e
example : tests check_91fc532e592d_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第七条（节选）　城乡开发区和新建、改建、扩建居住区，应当按照国家和省的规定，规划、建设公共体育场馆。
遵照依据核对
-/
def check_cbecf423e4da_7 : Rule := ⟨"城乡开发区和新建、改建、扩建居住区，", .source, "按照", "国家和省的规定", "规划、建设公共体育场馆"⟩
theorem rule_cbecf423e4da_7 (e : Evidence) :
    review check_cbecf423e4da_7 e = .met ↔ fulfilled check_cbecf423e4da_7 e :=
  met_iff check_cbecf423e4da_7 e
example : tests check_cbecf423e4da_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十三条（节选）　设区的市、县（市、区）人民政府应当结合本地实际，至少每两年举办一次全民健身运动会。
结合情形核对
-/
def check_754ec10b081f_13 : Rule := ⟨"设区的市、县（市、区）人民政府", .circumstance, "结合", "本地实际", "至少每两年举办一次全民健身运动会"⟩
theorem rule_754ec10b081f_13 (e : Evidence) :
    review check_754ec10b081f_13 e = .met ↔ fulfilled check_754ec10b081f_13 e :=
  met_iff check_754ec10b081f_13 e
example : tests check_754ec10b081f_13 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第十五条（节选）　新建、改建、扩建居民住宅区，应当按照国家和省有关标准、规定，规划和建设配套的公共文化设施。
遵照依据核对
-/
def check_4856bd18d1e6_15 : Rule := ⟨"新建、改建、扩建居民住宅区，", .source, "按照", "国家和省有关标准、规定", "规划和建设配套的公共文化设施"⟩
theorem rule_4856bd18d1e6_15 (e : Evidence) :
    review check_4856bd18d1e6_15 e = .met ↔ fulfilled check_4856bd18d1e6_15 e :=
  met_iff check_4856bd18d1e6_15 e
example : tests check_4856bd18d1e6_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第二十七条（节选）　公益性文化单位应当通过宽带网络、移动互联网、广播电视网和卫星网络等技术手段，利用数字智能终端、移动终端等新型载体，
明示途径核对
-/
def check_4856bd18d1e6_27 : Rule := ⟨"公益性文化单位", .means, "通过", "宽带网络、移动互联网、广播电视网和卫星网络等技术手段", "利用数字智能终端、移动终端等新型载体"⟩
theorem rule_4856bd18d1e6_27 (e : Evidence) :
    review check_4856bd18d1e6_27 e = .met ↔ fulfilled check_4856bd18d1e6_27 e :=
  met_iff check_4856bd18d1e6_27 e
example : tests check_4856bd18d1e6_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十条（节选）　依法收取的车辆通行费应当按照公路养护定额，安排足额资金用于收费公路养护。
遵照依据核对
-/
def check_d932bb9df816_30 : Rule := ⟨"依法收取的车辆通行费", .source, "按照", "公路养护定额", "安排足额资金用于收费公路养护"⟩
theorem rule_d932bb9df816_30 (e : Evidence) :
    review check_d932bb9df816_30 e = .met ↔ fulfilled check_d932bb9df816_30 e :=
  met_iff check_d932bb9df816_30 e
example : tests check_d932bb9df816_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十一条（节选）　公路交通标志、标线应当按照国家标准设置，
遵照依据核对
-/
def check_d932bb9df816_31 : Rule := ⟨"公路交通标志、标线", .source, "按照", "国家标准", "设置"⟩
theorem rule_d932bb9df816_31 (e : Evidence) :
    review check_d932bb9df816_31 e = .met ↔ fulfilled check_d932bb9df816_31 e :=
  met_iff check_d932bb9df816_31 e
example : tests check_d932bb9df816_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十三条（节选）　市、县（区）人民政府应当根据当地实际，科学合理地确定出租汽车投放数量、经营权出让价格、经营权使用期限、车型要求、车身颜色、营运价格,拟订出租汽车经营权招投标的具体方案。
遵照依据核对
-/
def check_10a1aa0ae19d_13 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "当地实际", "科学合理地确定出租汽车投放数量、经营权出让价格、经营权使用期限、车型要求、车身颜色、营运价格,拟订出租汽车经营权招投标的具体方案"⟩
theorem rule_10a1aa0ae19d_13 (e : Evidence) :
    review check_10a1aa0ae19d_13 e = .met ↔ fulfilled check_10a1aa0ae19d_13 e :=
  met_iff check_10a1aa0ae19d_13 e
example : tests check_10a1aa0ae19d_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十二条（节选）　华山风景名胜区及其外围保护地带的建设应当依据华山风景名胜区规划进行。
遵照依据核对
-/
def check_c4b4f35d218b_12 : Rule := ⟨"华山风景名胜区及其外围保护地带的建设", .source, "依据", "华山风景名胜区规划", "进行"⟩
theorem rule_c4b4f35d218b_12 (e : Evidence) :
    review check_c4b4f35d218b_12 e = .met ↔ fulfilled check_c4b4f35d218b_12 e :=
  met_iff check_c4b4f35d218b_12 e
example : tests check_c4b4f35d218b_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二十七条（节选）　历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落所在地的市、县（区）人民政府应当根据当地经济社会发展水平，调控人口容量，
遵照依据核对
-/
def check_d3e0ed22b841_27 : Rule := ⟨"历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落所在地的市、县（区）人民政府", .source, "根据", "当地经济社会发展水平", "调控人口容量"⟩
theorem rule_d3e0ed22b841_27 (e : Evidence) :
    review check_d3e0ed22b841_27 e = .met ↔ fulfilled check_d3e0ed22b841_27 e :=
  met_iff check_d3e0ed22b841_27 e
example : tests check_d3e0ed22b841_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十七条（节选）　省人民政府、设区的市人民政府应当按照相关规定，对历史文化保护传承工作问题突出、群众反映意见集中的市、县（区）人民政府进行约谈。
遵照依据核对
-/
def check_d3e0ed22b841_57 : Rule := ⟨"省人民政府、设区的市人民政府", .source, "按照", "相关规定", "对历史文化保护传承工作问题突出、群众反映意见集中的市、县（区）人民政府进行约谈"⟩
theorem rule_d3e0ed22b841_57 (e : Evidence) :
    review check_d3e0ed22b841_57 e = .met ↔ fulfilled check_d3e0ed22b841_57 e :=
  met_iff check_d3e0ed22b841_57 e
example : tests check_d3e0ed22b841_57 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第十一条（节选）　国有资产报表应当根据不同类别国有资产的特点和监督工作需要，从价值和实物等方面准确反映各类国有资产存量情况和变动情况，
遵照依据核对
-/
def check_b507347d699a_11 : Rule := ⟨"国有资产报表", .source, "根据", "不同类别国有资产的特点和监督工作需要", "从价值和实物等方面准确反映各类国有资产存量情况和变动情况"⟩
theorem rule_b507347d699a_11 (e : Evidence) :
    review check_b507347d699a_11 e = .met ↔ fulfilled check_b507347d699a_11 e :=
  met_iff check_b507347d699a_11 e
example : tests check_b507347d699a_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十条（节选）　医疗废物产生单位应当按照国家和本省的规定分类收集，
遵照依据核对
-/
def check_6f3bf14badb0_40 : Rule := ⟨"医疗废物产生单位", .source, "按照", "国家和本省的规定分类", "收集"⟩
theorem rule_6f3bf14badb0_40 (e : Evidence) :
    review check_6f3bf14badb0_40 e = .met ↔ fulfilled check_6f3bf14badb0_40 e :=
  met_iff check_6f3bf14badb0_40 e
example : tests check_6f3bf14badb0_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第十条（节选）　承担国防科研生产、国防设施建设、国防交通保障等任务的单位，应当根据所担负的任务，制定相应的国防教育计划，
遵照依据核对
-/
def check_828322b7f24b_10 : Rule := ⟨"承担国防科研生产、国防设施建设、国防交通保障等任务的单位，", .source, "根据", "所担负的任务", "制定相应的国防教育计划"⟩
theorem rule_828322b7f24b_10 (e : Evidence) :
    review check_828322b7f24b_10 e = .met ↔ fulfilled check_828322b7f24b_10 e :=
  met_iff check_828322b7f24b_10 e
example : tests check_828322b7f24b_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十一条（节选）　省人民政府年度立法计划中涉及的地方性法规项目应当与省人民代表大会常务委员会的立法规划、年度立法计划相衔接。
衔接关系核对
-/
def check_83bf6fcfef56_51 : Rule := ⟨"省人民政府年度立法计划中涉及的地方性法规项目", .relation, "与", "省人民代表大会常务委员会的立法规划、年度立法计划", "相衔接"⟩
theorem rule_83bf6fcfef56_51 (e : Evidence) :
    review check_83bf6fcfef56_51 e = .met ↔ fulfilled check_83bf6fcfef56_51 e :=
  met_iff check_83bf6fcfef56_51 e
example : tests check_83bf6fcfef56_51 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第七十条（节选）　设区的市人民代表大会常务委员会编制立法规划和年度立法计划、专项立法计划，确定立法项目时，应当与全国人民代表大会常务委员会、国务院和省人民代表大会常务委员会立法规划、立法计划相衔接。
衔接关系核对
-/
def check_83bf6fcfef56_70 : Rule := ⟨"设区的市人民代表大会常务委员会编制立法规划和年度立法计划、专项立法计划，确定立法项目时，", .relation, "与", "全国人民代表大会常务委员会、国务院和省人民代表大会常务委员会立法规划、立法计划", "相衔接"⟩
theorem rule_83bf6fcfef56_70 (e : Evidence) :
    review check_83bf6fcfef56_70 e = .met ↔ fulfilled check_83bf6fcfef56_70 e :=
  met_iff check_83bf6fcfef56_70 e
example : tests check_83bf6fcfef56_70 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十四条（节选）　省人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_83bf6fcfef56_94 : Rule := ⟨"省人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_83bf6fcfef56_94 (e : Evidence) :
    review check_83bf6fcfef56_94 e = .met ↔ fulfilled check_83bf6fcfef56_94 e :=
  met_iff check_83bf6fcfef56_94 e
example : tests check_83bf6fcfef56_94 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十六条（节选）　对地方政府规章、设区的市地方性法规和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_83bf6fcfef56_96 : Rule := ⟨"对地方政府规章、设区的市地方性法规和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_83bf6fcfef56_96 (e : Evidence) :
    review check_83bf6fcfef56_96 e = .met ↔ fulfilled check_83bf6fcfef56_96 e :=
  met_iff check_83bf6fcfef56_96 e
example : tests check_83bf6fcfef56_96 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第四十三条（节选）　建筑物、构筑物的体量、外形、高度、立面、色彩应当与城市公共空间的景观、环境相协调，
协调关系核对
-/
def check_36bb073df22f_43 : Rule := ⟨"建筑物、构筑物的体量、外形、高度、立面、色彩", .relation, "与", "城市公共空间的景观、环境", "相协调"⟩
theorem rule_36bb073df22f_43 (e : Evidence) :
    review check_36bb073df22f_43 e = .met ↔ fulfilled check_36bb073df22f_43 e :=
  met_iff check_36bb073df22f_43 e
example : tests check_36bb073df22f_43 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十二条（节选）　地下管线综合规划以及各类地下管线专业规划应当与地下空间、道路、轨道交通、人防等规划相衔接。
衔接关系核对
-/
def check_9243aba48f93_12 : Rule := ⟨"地下管线综合规划以及各类地下管线专业规划", .relation, "与", "地下空间、道路、轨道交通、人防等规划", "相衔接"⟩
theorem rule_9243aba48f93_12 (e : Evidence) :
    review check_9243aba48f93_12 e = .met ↔ fulfilled check_9243aba48f93_12 e :=
  met_iff check_9243aba48f93_12 e
example : tests check_9243aba48f93_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十八条（节选）　地下管线工程竣工验收前，城市城建档案管理机构应当按照建设工程竣工联合验收的规定，对地下管线工程档案进行验收，
遵照依据核对
-/
def check_9243aba48f93_48 : Rule := ⟨"地下管线工程竣工验收前，城市城建档案管理机构", .source, "按照", "建设工程竣工联合验收的规定", "对地下管线工程档案进行验收"⟩
theorem rule_9243aba48f93_48 (e : Evidence) :
    review check_9243aba48f93_48 e = .met ↔ fulfilled check_9243aba48f93_48 e :=
  met_iff check_9243aba48f93_48 e
example : tests check_9243aba48f93_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十九条（节选）　城市街道、广场及其他公共场所设置建筑小品、雕塑等，应当与周围景观相协调，
协调关系核对
-/
def check_2e08932e9c88_19 : Rule := ⟨"城市街道、广场及其他公共场所设置建筑小品、雕塑等，", .relation, "与", "周围景观", "相协调"⟩
theorem rule_2e08932e9c88_19 (e : Evidence) :
    review check_2e08932e9c88_19 e = .met ↔ fulfilled check_2e08932e9c88_19 e :=
  met_iff check_2e08932e9c88_19 e
example : tests check_2e08932e9c88_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第四十一条（节选）　城市道路及其他公共场所的专业清扫保洁人员，应当按照作业规范和环境卫生标准的要求，定时清扫、全日保洁。
遵照依据核对
-/
def check_2e08932e9c88_41 : Rule := ⟨"城市道路及其他公共场所的专业清扫保洁人员，", .source, "按照", "作业规范和环境卫生标准的要求", "定时清扫、全日保洁"⟩
theorem rule_2e08932e9c88_41 (e : Evidence) :
    review check_2e08932e9c88_41 e = .met ↔ fulfilled check_2e08932e9c88_41 e :=
  met_iff check_2e08932e9c88_41 e
example : tests check_2e08932e9c88_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十二条（节选）　新建、改建、扩建的建设工程，建设单位必须按照国土空间规划确定的市政公用设施项目进行配套建设，
遵照依据核对
-/
def check_791e915abcf8_12 : Rule := ⟨"新建、改建、扩建的建设工程，建设单位", .source, "按照", "国土空间规划", "确定的市政公用设施项目进行配套建设"⟩
theorem rule_791e915abcf8_12 (e : Evidence) :
    review check_791e915abcf8_12 e = .met ↔ fulfilled check_791e915abcf8_12 e :=
  met_iff check_791e915abcf8_12 e
example : tests check_791e915abcf8_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第八条（节选）　房地产开发项目应当根据城市规划、年度用地计划和市场需求确定，
遵照依据核对
-/
def check_08a127f5685d_8 : Rule := ⟨"房地产开发项目", .source, "根据", "城市规划、年度用地计划和市场需求", "确定"⟩
theorem rule_08a127f5685d_8 (e : Evidence) :
    review check_08a127f5685d_8 e = .met ↔ fulfilled check_08a127f5685d_8 e :=
  met_iff check_08a127f5685d_8 e
example : tests check_08a127f5685d_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十一条（节选）　政务部门和大数据生产运营单位应当采取安全保护技术措施，防止数据丢失、毁损、泄露和篡改，
明示途径核对
-/
def check_81c10b79a073_71 : Rule := ⟨"政务部门和大数据生产运营单位", .means, "采取", "安全保护技术措施", "防止数据丢失、毁损、泄露和篡改"⟩
theorem rule_81c10b79a073_71 (e : Evidence) :
    review check_81c10b79a073_71 e = .met ↔ fulfilled check_81c10b79a073_71 e :=
  met_iff check_81c10b79a073_71 e
example : tests check_81c10b79a073_71 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十七条（节选）　省人民政府建立统一的排污权交易公共平台，排污权交易应当通过交易公共平台进行交易。
明示途径核对
-/
def check_580eaeaf8397_17 : Rule := ⟨"省人民政府建立统一的排污权交易公共平台，排污权交易", .means, "通过", "交易公共平台", "进行交易"⟩
theorem rule_580eaeaf8397_17 (e : Evidence) :
    review check_580eaeaf8397_17 e = .met ↔ fulfilled check_580eaeaf8397_17 e :=
  met_iff check_580eaeaf8397_17 e
example : tests check_580eaeaf8397_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六十二条（节选）　露天开采、加工矿产资源，应当采取喷淋、集中开采、运输道路硬化绿化等措施防止扬尘污染。
明示途径核对
-/
def check_580eaeaf8397_62 : Rule := ⟨"露天开采、加工矿产资源，", .means, "采取", "喷淋、集中开采、运输道路硬化绿化等措施", "防止扬尘污染"⟩
theorem rule_580eaeaf8397_62 (e : Evidence) :
    review check_580eaeaf8397_62 e = .met ↔ fulfilled check_580eaeaf8397_62 e :=
  met_iff check_580eaeaf8397_62 e
example : tests check_580eaeaf8397_62 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十四条（节选）　确需调整的,应当按照原编制程序进行。
遵照依据核对
-/
def check_06f6b2a2872b_14 : Rule := ⟨"确需调整的,", .source, "按照", "原编制程序", "进行"⟩
theorem rule_06f6b2a2872b_14 (e : Evidence) :
    review check_06f6b2a2872b_14 e = .met ↔ fulfilled check_06f6b2a2872b_14 e :=
  met_iff check_06f6b2a2872b_14 e
example : tests check_06f6b2a2872b_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十六条（节选）　县级以上人民政府和负有安全生产监督管理职责部门的负责人接到事故报告后，应当按照生产安全事故应急救援预案的要求，立即赶赴事故现场，
遵照依据核对
-/
def check_a97f9804cb12_56 : Rule := ⟨"县级以上人民政府和负有安全生产监督管理职责部门的负责人接到事故报告后，", .source, "按照", "生产安全事故应急救援预案的要求", "立即赶赴事故现场"⟩
theorem rule_a97f9804cb12_56 (e : Evidence) :
    review check_a97f9804cb12_56 e = .met ↔ fulfilled check_a97f9804cb12_56 e :=
  met_iff check_a97f9804cb12_56 e
example : tests check_a97f9804cb12_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十八条（节选）　农民专业合作社成员资格终止的，应当依照章程规定的方式和期限，退还记载在该成员账户内的出资额和公积金份额，
遵照依据核对
-/
def check_b9076149f48b_28 : Rule := ⟨"农民专业合作社成员资格终止的，", .source, "依照", "章程规定的方式和期限", "退还记载在该成员账户内的出资额和公积金份额"⟩
theorem rule_b9076149f48b_28 (e : Evidence) :
    review check_b9076149f48b_28 e = .met ↔ fulfilled check_b9076149f48b_28 e :=
  met_iff check_b9076149f48b_28 e
example : tests check_b9076149f48b_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第二十四条（节选）　县级以上人民政府和有关部门、学校应当采取有效措施，解决适龄女性未成年人就学存在的实际困难，
明示途径核对
-/
def check_14f4b20b85f3_24 : Rule := ⟨"县级以上人民政府和有关部门、学校", .means, "采取", "有效措施", "解决适龄女性未成年人就学存在的实际困难"⟩
theorem rule_14f4b20b85f3_24 (e : Evidence) :
    review check_14f4b20b85f3_24 e = .met ↔ fulfilled check_14f4b20b85f3_24 e :=
  met_iff check_14f4b20b85f3_24 e
example : tests check_14f4b20b85f3_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十三条（节选）　工会经费的审计工作，应当依照法律、法规和国家有关规定进行。
遵照依据核对
-/
def check_1e5dcf0eaa52_43 : Rule := ⟨"工会经费的审计工作，", .source, "依照", "法律、法规和国家有关规定", "进行"⟩
theorem rule_1e5dcf0eaa52_43 (e : Evidence) :
    review check_1e5dcf0eaa52_43 e = .met ↔ fulfilled check_1e5dcf0eaa52_43 e :=
  met_iff check_1e5dcf0eaa52_43 e
example : tests check_1e5dcf0eaa52_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四十二条（节选）　开标应当按照招标文件确定的地点，
遵照依据核对
-/
def check_cea0dbc5abea_42 : Rule := ⟨"开标", .source, "按照", "招标文件", "确定的地点"⟩
theorem rule_cea0dbc5abea_42 (e : Evidence) :
    review check_cea0dbc5abea_42 e = .met ↔ fulfilled check_cea0dbc5abea_42 e :=
  met_iff check_cea0dbc5abea_42 e
example : tests check_cea0dbc5abea_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第二十九条（节选）　乡（镇）人民政府和村民委员会应当按照土地管理法律、法规的规定，为家居当地农村、配偶是农业户口的中小学教师优先划拨宅基地。
遵照依据核对
-/
def check_e0bc554e1d1d_29 : Rule := ⟨"乡（镇）人民政府和村民委员会", .source, "按照", "土地管理法律、法规的规定", "为家居当地农村、配偶是农业户口的中小学教师优先划拨宅基地"⟩
theorem rule_e0bc554e1d1d_29 (e : Evidence) :
    review check_e0bc554e1d1d_29 e = .met ↔ fulfilled check_e0bc554e1d1d_29 e :=
  met_iff check_e0bc554e1d1d_29 e
example : tests check_e0bc554e1d1d_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第三条（节选）　经济社会发展应当与水资源条件相适应，
适应关系核对
-/
def check_c8ac1cd755d4_3 : Rule := ⟨"经济社会发展", .relation, "与", "水资源条件", "相适应"⟩
theorem rule_c8ac1cd755d4_3 (e : Evidence) :
    review check_c8ac1cd755d4_3 e = .met ↔ fulfilled check_c8ac1cd755d4_3 e :=
  met_iff check_c8ac1cd755d4_3 e
example : tests check_c8ac1cd755d4_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第三十九条（节选）　水事纠纷处理应当按照有利于社会稳定和经济发展、有利于水资源的可持续利用、有利于防洪安全的原则，公平合理地协商和处理。
遵照依据核对
-/
def check_c8ac1cd755d4_39 : Rule := ⟨"水事纠纷处理", .source, "按照", "有利于社会稳定和经济发展、有利于水资源的可持续利用、有利于防洪安全的原则", "公平合理地协商和处理"⟩
theorem rule_c8ac1cd755d4_39 (e : Evidence) :
    review check_c8ac1cd755d4_39 e = .met ↔ fulfilled check_c8ac1cd755d4_39 e :=
  met_iff check_c8ac1cd755d4_39 e
example : tests check_c8ac1cd755d4_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十条（节选）　列入国家非主要农作物登记目录的品种，在推广前应当按照国务院农业农村行政主管部门的规定登记。
遵照依据核对
-/
def check_ca61f025824a_20 : Rule := ⟨"列入国家非主要农作物登记目录的品种，在推广前", .source, "按照", "国务院农业农村行政主管部门的规定", "登记"⟩
theorem rule_ca61f025824a_20 (e : Evidence) :
    review check_ca61f025824a_20 e = .met ↔ fulfilled check_ca61f025824a_20 e :=
  met_iff check_ca61f025824a_20 e
example : tests check_ca61f025824a_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业组织和个体工商户等统计调查对象，必须依照国家法律、行政法规和本办法的规定，如实提供统计资料，
遵照依据核对
-/
def check_6130e969ab9d_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业组织和个体工商户等统计调查对象，", .source, "依照", "国家法律、行政法规和本办法的规定", "如实提供统计资料"⟩
theorem rule_6130e969ab9d_2 (e : Evidence) :
    review check_6130e969ab9d_2 e = .met ↔ fulfilled check_6130e969ab9d_2 e :=
  met_iff check_6130e969ab9d_2 e
example : tests check_6130e969ab9d_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第二十二条（节选）　实施本办法规定的行政处罚，必须依照法律、法规的规定进行。
遵照依据核对
-/
def check_6130e969ab9d_22 : Rule := ⟨"实施本办法规定的行政处罚，", .source, "依照", "法律、法规的规定", "进行"⟩
theorem rule_6130e969ab9d_22 (e : Evidence) :
    review check_6130e969ab9d_22 e = .met ↔ fulfilled check_6130e969ab9d_22 e :=
  met_iff check_6130e969ab9d_22 e
example : tests check_6130e969ab9d_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十二条（节选）　县级以上林业行政主管部门应当按照治理方案和有关技术标准进行验收。
遵照依据核对
-/
def check_b330a62c6896_22 : Rule := ⟨"县级以上林业行政主管部门", .source, "按照", "治理方案和有关技术标准", "进行验收"⟩
theorem rule_b330a62c6896_22 (e : Evidence) :
    review check_b330a62c6896_22 e = .met ↔ fulfilled check_b330a62c6896_22 e :=
  met_iff check_b330a62c6896_22 e
example : tests check_b330a62c6896_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十八条（节选）　保护管理责任人应当按照保护类别要求，对重点保护建筑进行修缮、保养。
遵照依据核对
-/
def check_08393770acca_18 : Rule := ⟨"保护管理责任人", .source, "按照", "保护类别要求", "对重点保护建筑进行修缮、保养"⟩
theorem rule_08393770acca_18 (e : Evidence) :
    review check_08393770acca_18 e = .met ↔ fulfilled check_08393770acca_18 e :=
  met_iff check_08393770acca_18 e
example : tests check_08393770acca_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第三十三条（节选）　县级以上发展改革、财政、自然资源、住房城乡建设、应急管理、审计等部门应当依据各自职责，对机关运行保障工作进行监督。
遵照依据核对
-/
def check_c400b3f14503_33 : Rule := ⟨"县级以上发展改革、财政、自然资源、住房城乡建设、应急管理、审计等部门", .source, "依据", "各自职责", "对机关运行保障工作进行监督"⟩
theorem rule_c400b3f14503_33 (e : Evidence) :
    review check_c400b3f14503_33 e = .met ↔ fulfilled check_c400b3f14503_33 e :=
  met_iff check_c400b3f14503_33 e
example : tests check_c400b3f14503_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十五条（节选）　教育行政部门对实施学历教育的民办学校，应当依据其办学能力核定招生计划，
遵照依据核对
-/
def check_87562f6119c7_15 : Rule := ⟨"教育行政部门对实施学历教育的民办学校，", .source, "依据", "其办学能力", "核定招生计划"⟩
theorem rule_87562f6119c7_15 (e : Evidence) :
    review check_87562f6119c7_15 e = .met ↔ fulfilled check_87562f6119c7_15 e :=
  met_iff check_87562f6119c7_15 e
example : tests check_87562f6119c7_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第七条（节选）　确定和实施民生实事项目，应当与人民代表大会听取和审议本级人民政府工作报告、审查和批准国民经济和社会发展年度计划、预算审查监督等工作相衔接，
衔接关系核对
-/
def check_5eb254539494_7 : Rule := ⟨"确定和实施民生实事项目，", .relation, "与", "人民代表大会听取和审议本级人民政府工作报告、审查和批准国民经济和社会发展年度计划、预算审查监督等工作", "相衔接"⟩
theorem rule_5eb254539494_7 (e : Evidence) :
    review check_5eb254539494_7 e = .met ↔ fulfilled check_5eb254539494_7 e :=
  met_iff check_5eb254539494_7 e
example : tests check_5eb254539494_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府应当根据资源状况，合理确定供热方式，
遵照依据核对
-/
def check_60dc079f50f2_12 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "根据", "资源状况", "合理确定供热方式"⟩
theorem rule_60dc079f50f2_12 (e : Evidence) :
    review check_60dc079f50f2_12 e = .met ↔ fulfilled check_60dc079f50f2_12 e :=
  met_iff check_60dc079f50f2_12 e
example : tests check_60dc079f50f2_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第二十一条（节选）　各级人民政府、有关部门和单位应当根据本地气象灾害的特点和气象灾害风险评估结果，有针对性地组织修建水利抗旱工程、防洪设施、应急避难场所，
遵照依据核对
-/
def check_12e4d23439a2_21 : Rule := ⟨"各级人民政府、有关部门和单位", .source, "根据", "本地气象灾害的特点和气象灾害风险评估结果", "有针对性地组织修建水利抗旱工程、防洪设施、应急避难场所"⟩
theorem rule_12e4d23439a2_21 (e : Evidence) :
    review check_12e4d23439a2_21 e = .met ↔ fulfilled check_12e4d23439a2_21 e :=
  met_iff check_12e4d23439a2_21 e
example : tests check_12e4d23439a2_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第六条（节选）　设区的市、县（市、区）人民政府应当根据全省水文事业发展规划要求和本地经济社会发展需要，将水文事业发展的内容纳入本级水利综合规划和相关专业规划。
遵照依据核对
-/
def check_8b6c80f213af_6 : Rule := ⟨"设区的市、县（市、区）人民政府", .source, "根据", "全省水文事业发展规划要求和本地经济社会发展需要", "将水文事业发展的内容纳入本级水利综合规划和相关专业规划"⟩
theorem rule_8b6c80f213af_6 (e : Evidence) :
    review check_8b6c80f213af_6 e = .met ↔ fulfilled check_8b6c80f213af_6 e :=
  met_iff check_8b6c80f213af_6 e
example : tests check_8b6c80f213af_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第八条（节选）　本省航道发展规划和港口布局规划应当与水资源综合利用、防洪、渔业等规划相协调。
协调关系核对
-/
def check_6a6d80b280cc_8 : Rule := ⟨"本省航道发展规划和港口布局规划", .relation, "与", "水资源综合利用、防洪、渔业等规划", "相协调"⟩
theorem rule_6a6d80b280cc_8 (e : Evidence) :
    review check_6a6d80b280cc_8 e = .met ↔ fulfilled check_6a6d80b280cc_8 e :=
  met_iff check_6a6d80b280cc_8 e
example : tests check_6a6d80b280cc_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第六条（节选）　货物运输经营者、车辆驾驶人应当按照国家规定的车辆装载限值和公路交通标志标明的限载、限高、限宽、限长标准规范装载、运输和经营。
遵照依据核对
-/
def check_11747e6df200_6 : Rule := ⟨"货物运输经营者、车辆驾驶人", .source, "按照", "国家规定的车辆装载限值和公路交通标志标明的限载、限高、限宽、限长标准", "规范装载、运输和经营"⟩
theorem rule_11747e6df200_6 (e : Evidence) :
    review check_11747e6df200_6 e = .met ↔ fulfilled check_11747e6df200_6 e :=
  met_iff check_11747e6df200_6 e
example : tests check_11747e6df200_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十五条（节选）　国家机关、社会团体、部队、企业事业单位应当根据国家和省制定的标准，搞好本单位的环境卫生。
遵照依据核对
-/
def check_ac633ebc2004_15 : Rule := ⟨"国家机关、社会团体、部队、企业事业单位", .source, "根据", "国家和省制定的标准", "搞好本单位的环境卫生"⟩
theorem rule_ac633ebc2004_15 (e : Evidence) :
    review check_ac633ebc2004_15 e = .met ↔ fulfilled check_ac633ebc2004_15 e :=
  met_iff check_ac633ebc2004_15 e
example : tests check_ac633ebc2004_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四条（节选）　发展现代农业园区应当与维护粮食安全、调整农业产业结构、增加农民收入、保护生态环境、保证农产品质量安全相结合，
结合关系核对
-/
def check_959e08de7261_4 : Rule := ⟨"发展现代农业园区", .relation, "与", "维护粮食安全、调整农业产业结构、增加农民收入、保护生态环境、保证农产品质量安全", "相结合"⟩
theorem rule_959e08de7261_4 (e : Evidence) :
    review check_959e08de7261_4 e = .met ↔ fulfilled check_959e08de7261_4 e :=
  met_iff check_959e08de7261_4 e
example : tests check_959e08de7261_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第二十四条（节选）　园区经营者应当采取措施，改善农业生产条件，
明示途径核对
-/
def check_959e08de7261_24 : Rule := ⟨"园区经营者", .means, "采取", "措施", "改善农业生产条件"⟩
theorem rule_959e08de7261_24 (e : Evidence) :
    review check_959e08de7261_24 e = .met ↔ fulfilled check_959e08de7261_24 e :=
  met_iff check_959e08de7261_24 e
example : tests check_959e08de7261_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十条（节选）　旅游、住宿等行业的经营者应当按照国家有关规定，不主动提供一次性用品。
遵照依据核对
-/
def check_8c4495325ef9_20 : Rule := ⟨"旅游、住宿等行业的经营者", .source, "按照", "国家有关规定", "不主动提供一次性用品"⟩
theorem rule_8c4495325ef9_20 (e : Evidence) :
    review check_8c4495325ef9_20 e = .met ↔ fulfilled check_8c4495325ef9_20 e :=
  met_iff check_8c4495325ef9_20 e
example : tests check_8c4495325ef9_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第四十一条（节选）　从生活垃圾中回收的物质应当按照国家规定的用途、标准使用，
遵照依据核对
-/
def check_8c4495325ef9_41 : Rule := ⟨"从生活垃圾中回收的物质", .source, "按照", "国家规定的用途、标准", "使用"⟩
theorem rule_8c4495325ef9_41 (e : Evidence) :
    review check_8c4495325ef9_41 e = .met ↔ fulfilled check_8c4495325ef9_41 e :=
  met_iff check_8c4495325ef9_41 e
example : tests check_8c4495325ef9_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十七条（节选）　县级以上畜牧兽医主管部门应当根据畜禽屠宰质量安全风险监测情况进行风险评估，
遵照依据核对
-/
def check_68a00af2e0b4_37 : Rule := ⟨"县级以上畜牧兽医主管部门", .source, "根据", "畜禽屠宰质量安全风险监测情况", "进行风险评估"⟩
theorem rule_68a00af2e0b4_37 (e : Evidence) :
    review check_68a00af2e0b4_37 e = .met ↔ fulfilled check_68a00af2e0b4_37 e :=
  met_iff check_68a00af2e0b4_37 e
example : tests check_68a00af2e0b4_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十二条（节选）　人民法院应当按照法律法规和国家有关规定推进知识产权民事、刑事、行政案件审判机制改革，
遵照依据核对
-/
def check_4c67cd539f8b_32 : Rule := ⟨"人民法院", .source, "按照", "法律法规和国家有关规定", "推进知识产权民事、刑事、行政案件审判机制改革"⟩
theorem rule_4c67cd539f8b_32 (e : Evidence) :
    review check_4c67cd539f8b_32 e = .met ↔ fulfilled check_4c67cd539f8b_32 e :=
  met_iff check_4c67cd539f8b_32 e
example : tests check_4c67cd539f8b_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十二条（节选）　失信惩戒应当与失信行为的事实、性质、情节和社会危害程度相适应，
适应关系核对
-/
def check_4f2315f8572f_32 : Rule := ⟨"失信惩戒", .relation, "与", "失信行为的事实、性质、情节和社会危害程度", "相适应"⟩
theorem rule_4f2315f8572f_32 (e : Evidence) :
    review check_4f2315f8572f_32 e = .met ↔ fulfilled check_4f2315f8572f_32 e :=
  met_iff check_4f2315f8572f_32 e
example : tests check_4f2315f8572f_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十四条（节选）　划定秦始皇陵保护范围和建设控制地带应当与世界文化遗产保护要求的遗产区和缓冲区相衔接，
衔接关系核对
-/
def check_b8971c3d0208_14 : Rule := ⟨"划定秦始皇陵保护范围和建设控制地带", .relation, "与", "世界文化遗产保护要求的遗产区和缓冲区", "相衔接"⟩
theorem rule_b8971c3d0208_14 (e : Evidence) :
    review check_b8971c3d0208_14 e = .met ↔ fulfilled check_b8971c3d0208_14 e :=
  met_iff check_b8971c3d0208_14 e
example : tests check_b8971c3d0208_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第四十二条（节选）　发展改革、科技、税务等有关部门应当按照国家和本省有关优惠政策，对节能示范工程、节能技术项目、节能产品的研发予以支持。
遵照依据核对
-/
def check_4c1341e9c87e_42 : Rule := ⟨"发展改革、科技、税务等有关部门", .source, "按照", "国家和本省有关优惠政策", "对节能示范工程、节能技术项目、节能产品的研发予以支持"⟩
theorem rule_4c1341e9c87e_42 (e : Evidence) :
    review check_4c1341e9c87e_42 e = .met ↔ fulfilled check_4c1341e9c87e_42 e :=
  met_iff check_4c1341e9c87e_42 e
example : tests check_4c1341e9c87e_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第八条（节选）　从事质量检验的社会中介机构应当依照法定程序设立。
遵照依据核对
-/
def check_de5a51cdc7f9_8 : Rule := ⟨"从事质量检验的社会中介机构", .source, "依照", "法定程序", "设立"⟩
theorem rule_de5a51cdc7f9_8 (e : Evidence) :
    review check_de5a51cdc7f9_8 e = .met ↔ fulfilled check_de5a51cdc7f9_8 e :=
  met_iff check_de5a51cdc7f9_8 e
example : tests check_de5a51cdc7f9_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第九条（节选）　设区的市、县（市、区）城乡规划部门编制控制性详细规划，应当与邮政业发展专项规划相衔接，
衔接关系核对
-/
def check_1dd78c77459d_9 : Rule := ⟨"设区的市、县（市、区）城乡规划部门编制控制性详细规划，", .relation, "与", "邮政业发展专项规划", "相衔接"⟩
theorem rule_1dd78c77459d_9 (e : Evidence) :
    review check_1dd78c77459d_9 e = .met ↔ fulfilled check_1dd78c77459d_9 e :=
  met_iff check_1dd78c77459d_9 e
example : tests check_1dd78c77459d_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五十条（节选）　邮政企业、快递企业应当采用先进科学技术和管理手段，发挥服务网络优势，
明示途径核对
-/
def check_1dd78c77459d_50 : Rule := ⟨"邮政企业、快递企业", .means, "采用", "先进科学技术和管理手段", "发挥服务网络优势"⟩
theorem rule_1dd78c77459d_50 (e : Evidence) :
    review check_1dd78c77459d_50 e = .met ↔ fulfilled check_1dd78c77459d_50 e :=
  met_iff check_1dd78c77459d_50 e
example : tests check_1dd78c77459d_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十二条（节选）　一般工业与民用建筑工程和交通、水利、电力等建设工程的抗震设防地方强制性标准，应当与抗震设防要求相衔接。
衔接关系核对
-/
def check_0e4ea36d8450_42 : Rule := ⟨"一般工业与民用建筑工程和交通、水利、电力等建设工程的抗震设防地方强制性标准，", .relation, "与", "抗震设防要求", "相衔接"⟩
theorem rule_0e4ea36d8450_42 (e : Evidence) :
    review check_0e4ea36d8450_42 e = .met ↔ fulfilled check_0e4ea36d8450_42 e :=
  met_iff check_0e4ea36d8450_42 e
example : tests check_0e4ea36d8450_42 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第三十九条（节选）　国有图书馆、文化馆、博物馆、科技馆等公共文化机构，非物质文化遗产学术研究机构、保护机构以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示。
遵照依据核对
-/
def check_cd97ca87bbe7_39 : Rule := ⟨"国有图书馆、文化馆、博物馆、科技馆等公共文化机构，非物质文化遗产学术研究机构、保护机构以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .source, "根据", "各自业务范围", "开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示"⟩
theorem rule_cd97ca87bbe7_39 (e : Evidence) :
    review check_cd97ca87bbe7_39 e = .met ↔ fulfilled check_cd97ca87bbe7_39 e :=
  met_iff check_cd97ca87bbe7_39 e
example : tests check_cd97ca87bbe7_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十九条（节选）　县级以上人民代表大会会议期间，省、设区的市人民代表大会财政经济委员会和县（市、区）人民代表大会常务委员会应当根据会议审议意见，对预算草案及上一年度预算执行情况的报告提出审查结果报告，
遵照依据核对
-/
def check_6fa6cdae210a_19 : Rule := ⟨"县级以上人民代表大会会议期间，省、设区的市人民代表大会财政经济委员会和县（市、区）人民代表大会常务委员会", .source, "根据", "会议审议意见", "对预算草案及上一年度预算执行情况的报告提出审查结果报告"⟩
theorem rule_6fa6cdae210a_19 (e : Evidence) :
    review check_6fa6cdae210a_19 e = .met ↔ fulfilled check_6fa6cdae210a_19 e :=
  met_iff check_6fa6cdae210a_19 e
example : tests check_6fa6cdae210a_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十二条（节选）　预算调整方案未获通过，需要重新编制预算调整方案的，本级人民政府应当根据本级人民代表大会常务委员会的审议意见依法重新编制预算调整方案，提请下一次常务委员会会议审查和批准。
遵照依据核对
-/
def check_6fa6cdae210a_32 : Rule := ⟨"预算调整方案未获通过，需要重新编制预算调整方案的，本级人民政府", .source, "根据", "本级人民代表大会常务委员会的审议意见依法重新编制预算调整方案", "提请下一次常务委员会会议审查和批准"⟩
theorem rule_6fa6cdae210a_32 (e : Evidence) :
    review check_6fa6cdae210a_32 e = .met ↔ fulfilled check_6fa6cdae210a_32 e :=
  met_iff check_6fa6cdae210a_32 e
example : tests check_6fa6cdae210a_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十五条（节选）　省、设区的市人民政府财政部门应当按照规定时限，将上一年度本级决算草案及决算报告送交本级人民代表大会财政经济委员会进行初步审查；
遵照依据核对
-/
def check_6fa6cdae210a_35 : Rule := ⟨"省、设区的市人民政府财政部门", .source, "按照", "规定时限", "将上一年度本级决算草案及决算报告送交本级人民代表大会财政经济委员会进行初步审查"⟩
theorem rule_6fa6cdae210a_35 (e : Evidence) :
    review check_6fa6cdae210a_35 e = .met ↔ fulfilled check_6fa6cdae210a_35 e :=
  met_iff check_6fa6cdae210a_35 e
example : tests check_6fa6cdae210a_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第七条（节选）　食品行业协会应当按照积极引导、自愿加入的原则，吸收食品小作坊、小餐饮和食品摊贩经营者加入协会，
遵照依据核对
-/
def check_24bcf4fbd2f5_7 : Rule := ⟨"食品行业协会", .source, "按照", "积极引导、自愿加入的原则", "吸收食品小作坊、小餐饮和食品摊贩经营者加入协会"⟩
theorem rule_24bcf4fbd2f5_7 (e : Evidence) :
    review check_24bcf4fbd2f5_7 e = .met ↔ fulfilled check_24bcf4fbd2f5_7 e :=
  met_iff check_24bcf4fbd2f5_7 e
example : tests check_24bcf4fbd2f5_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十三条（节选）　食品生产经营者在生产经营过程中产生的餐厨废弃物应当按照国家和本省有关规定处理，
遵照依据核对
-/
def check_24bcf4fbd2f5_13 : Rule := ⟨"食品生产经营者在生产经营过程中产生的餐厨废弃物", .source, "按照", "国家和本省有关规定", "处理"⟩
theorem rule_24bcf4fbd2f5_13 (e : Evidence) :
    review check_24bcf4fbd2f5_13 e = .met ↔ fulfilled check_24bcf4fbd2f5_13 e :=
  met_iff check_24bcf4fbd2f5_13 e
example : tests check_24bcf4fbd2f5_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
