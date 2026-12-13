import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十五条（节选）　私营企业董事、监事、经理、合伙人和其他职工有下列行为之一的,应当承担相应的法律责任;构成犯罪的,依法追究刑事责任:(一)利用职务行贿、索贿、受贿的;(二)侵占企业财产的;
按引导语核对前两项的归属
-/
def check_f5bed2c6b44f_25 : Rule :=
  ⟨"私营企业董事、监事、经理、合伙人和其他职工有下列行为之一的,应当承担相应的法律责任;构成犯罪的,依法追究刑事责任", .member, "利用职务行贿、索贿、受贿的", "侵占企业财产的"⟩
theorem rule_f5bed2c6b44f_25 (e : Evidence) (i : Position) :
    review check_f5bed2c6b44f_25 e i = .listed ↔
    e.applies check_f5bed2c6b44f_25 i (words check_f5bed2c6b44f_25 i) = .yes ∧
    e.fact check_f5bed2c6b44f_25 i (words check_f5bed2c6b44f_25 i) = .yes :=
  positive_iff check_f5bed2c6b44f_25 e i
example : tests check_f5bed2c6b44f_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十六条（节选）　国家机关及其工作人员违反本条例有关规定,有下列行为之一的,由有关部门对直接负责的主管人员或直接责任人员给予行政处分;构成犯罪的,依法追究刑事责任:(一)行使登记注册、审批、税收、审查核准等管理职责时,在法定条件之外附加条件的或采取推诿、拖延、阻挠以及其他歧视性做法的;(二)侵犯个体工商户和私营企业生产经营权的;
按引导语核对前两项的归属
-/
def check_f5bed2c6b44f_26 : Rule :=
  ⟨"国家机关及其工作人员违反本条例有关规定,有下列行为之一的,由有关部门对直接负责的主管人员或直接责任人员给予行政处分;构成犯罪的,依法追究刑事责任", .member, "行使登记注册、审批、税收、审查核准等管理职责时,在法定条件之外附加条件的或采取推诿、拖延、阻挠以及其他歧视性做法的", "侵犯个体工商户和私营企业生产经营权的"⟩
theorem rule_f5bed2c6b44f_26 (e : Evidence) (i : Position) :
    review check_f5bed2c6b44f_26 e i = .listed ↔
    e.applies check_f5bed2c6b44f_26 i (words check_f5bed2c6b44f_26 i) = .yes ∧
    e.fact check_f5bed2c6b44f_26 i (words check_f5bed2c6b44f_26 i) = .yes :=
  positive_iff check_f5bed2c6b44f_26 e i
example : tests check_f5bed2c6b44f_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十九条（节选）　有下列情形之一的，市人民代表大会常务委员会主任会议可以责成承办单位限期改正并报告处理结果；情节严重的，由有关机关依法追究承办单位负责人及其工作人员的责任：(一)对代表建议、批评和意见办理不认真、敷衍塞责，答复意见不符合实际，答复不落实又不说明原因的；(二)贻误工作造成重大损失的；
按引导语核对前两项的归属
-/
def check_7c242b95790f_39 : Rule :=
  ⟨"有下列情形之一的，市人民代表大会常务委员会主任会议可以责成承办单位限期改正并报告处理结果；情节严重的，由有关机关依法追究承办单位负责人及其工作人员的责任", .member, "对代表建议、批评和意见办理不认真、敷衍塞责，答复意见不符合实际，答复不落实又不说明原因的", "贻误工作造成重大损失的"⟩
theorem rule_7c242b95790f_39 (e : Evidence) (i : Position) :
    review check_7c242b95790f_39 e i = .listed ↔
    e.applies check_7c242b95790f_39 i (words check_7c242b95790f_39 i) = .yes ∧
    e.fact check_7c242b95790f_39 i (words check_7c242b95790f_39 i) = .yes :=
  positive_iff check_7c242b95790f_39 e i
example : tests check_7c242b95790f_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第八条（节选）　除法律、法规和国家另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，不得实施下列行为：（一）限定供应商、投标人的所有制形式、组织形式或者股权结构；（二）以在本地登记、注册或者设立分支机构等作为参与政府采购、招标投标活动的资格条件；
按引导语核对前两项的归属
-/
def check_b9ee649dd88f_8 : Rule :=
  ⟨"除法律、法规和国家另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，不得实施下列行为", .member, "限定供应商、投标人的所有制形式、组织形式或者股权结构", "以在本地登记、注册或者设立分支机构等作为参与政府采购、招标投标活动的资格条件"⟩
theorem rule_b9ee649dd88f_8 (e : Evidence) (i : Position) :
    review check_b9ee649dd88f_8 e i = .listed ↔
    e.applies check_b9ee649dd88f_8 i (words check_b9ee649dd88f_8 i) = .yes ∧
    e.fact check_b9ee649dd88f_8 i (words check_b9ee649dd88f_8 i) = .yes :=
  positive_iff check_b9ee649dd88f_8 e i
example : tests check_b9ee649dd88f_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第六十一条（节选）　本条例下列用语的含义:（一）供热单位，是指从事供热生产经营的单位，包括拥有热源并直接向用户供热的单位和外购热源向用户供热的单位。（二）供热设施，是指用于供热的各种设施设备，包括热源、供热管网、换热站、泵站、阀门室（井）、计量器具、室内供热管道、散热设备及附件等。
按引导语核对前两项的归属
-/
def check_9ebeece0cf03_61 : Rule :=
  ⟨"本条例下列用语的含义", .member, "供热单位，是指从事供热生产经营的单位，包括拥有热源并直接向用户供热的单位和外购热源向用户供热的单位", "供热设施，是指用于供热的各种设施设备，包括热源、供热管网、换热站、泵站、阀门室（井）、计量器具、室内供热管道、散热设备及附件等"⟩
theorem rule_9ebeece0cf03_61 (e : Evidence) (i : Position) :
    review check_9ebeece0cf03_61 e i = .listed ↔
    e.applies check_9ebeece0cf03_61 i (words check_9ebeece0cf03_61 i) = .yes ∧
    e.fact check_9ebeece0cf03_61 i (words check_9ebeece0cf03_61 i) = .yes :=
  positive_iff check_9ebeece0cf03_61 e i
example : tests check_9ebeece0cf03_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十九条（节选）　本条例下列用语的含义：（一）全民健身场地设施，是指用于全民健身活动的建筑物、场地和设备，包括公共体育场地设施、经营性体育场地设施、学校体育场地设施、居民住宅区的体育场地设施以及国家机关、企业事业单位和其他组织内部的体育场地设施。（二）公共体育场地设施，是指由各级人民政府或者社会力量举办的，向公众开放用于开展体育活动的公益性的建筑物、场地和设备。
按引导语核对前两项的归属
-/
def check_ee8c890a4a03_49 : Rule :=
  ⟨"本条例下列用语的含义", .member, "全民健身场地设施，是指用于全民健身活动的建筑物、场地和设备，包括公共体育场地设施、经营性体育场地设施、学校体育场地设施、居民住宅区的体育场地设施以及国家机关、企业事业单位和其他组织内部的体育场地设施", "公共体育场地设施，是指由各级人民政府或者社会力量举办的，向公众开放用于开展体育活动的公益性的建筑物、场地和设备"⟩
theorem rule_ee8c890a4a03_49 (e : Evidence) (i : Position) :
    review check_ee8c890a4a03_49 e i = .listed ↔
    e.applies check_ee8c890a4a03_49 i (words check_ee8c890a4a03_49 i) = .yes ∧
    e.fact check_ee8c890a4a03_49 i (words check_ee8c890a4a03_49 i) = .yes :=
  positive_iff check_ee8c890a4a03_49 e i
example : tests check_ee8c890a4a03_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第八条（节选）　在公路、公路用地范围内禁止下列行为:(一)设置摊点、集贸市场,设置非公路配套建设的维修场、洗车场、停车场、加油(水、气)站及其他建筑物、构筑物;(二)采挖砂石、取土、沤肥、烧窑、制坯、筑坟、种植作物、放牧等;
按引导语核对前两项禁止事项
-/
def check_f40cfcc2e551_8 : Rule :=
  ⟨"在公路、公路用地范围内禁止下列行为", .ban, "设置摊点、集贸市场,设置非公路配套建设的维修场、洗车场、停车场、加油(水、气)站及其他建筑物、构筑物", "采挖砂石、取土、沤肥、烧窑、制坯、筑坟、种植作物、放牧等"⟩
theorem rule_f40cfcc2e551_8 (e : Evidence) (i : Position) :
    review check_f40cfcc2e551_8 e i = .prohibited ↔
    e.applies check_f40cfcc2e551_8 i (words check_f40cfcc2e551_8 i) = .yes ∧
    e.fact check_f40cfcc2e551_8 i (words check_f40cfcc2e551_8 i) = .yes :=
  positive_iff check_f40cfcc2e551_8 e i
example : tests check_f40cfcc2e551_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十条（节选）　禁止携犬进入下列场所，但盲人携带导盲犬和肢体重残人携带扶助犬的除外：（一）国家机关办公场所、医疗机构诊疗场所、教育机构办学场所；（二）图书馆、博物馆、纪念馆、体育场馆、海水浴场等公共文化体育场所；
按引导语核对前两项的归属
-/
def check_6c7afb5ef876_10 : Rule :=
  ⟨"禁止携犬进入下列场所，但盲人携带导盲犬和肢体重残人携带扶助犬的除外", .member, "国家机关办公场所、医疗机构诊疗场所、教育机构办学场所", "图书馆、博物馆、纪念馆、体育场馆、海水浴场等公共文化体育场所"⟩
theorem rule_6c7afb5ef876_10 (e : Evidence) (i : Position) :
    review check_6c7afb5ef876_10 e i = .listed ↔
    e.applies check_6c7afb5ef876_10 i (words check_6c7afb5ef876_10 i) = .yes ∧
    e.fact check_6c7afb5ef876_10 i (words check_6c7afb5ef876_10 i) = .yes :=
  positive_iff check_6c7afb5ef876_10 e i
example : tests check_6c7afb5ef876_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第五条（节选）　地方性法规可以就下列事项作出规定：（一）为了执行法律、行政法规和本省的地方性法规的规定，需要根据本市的实际情况作具体规定的；（二）属于本市地方性事务，需要制定地方性法规的；
按引导语核对前两项的归属
-/
def check_031b63057dbd_5 : Rule :=
  ⟨"地方性法规可以就下列事项作出规定", .member, "为了执行法律、行政法规和本省的地方性法规的规定，需要根据本市的实际情况作具体规定的", "属于本市地方性事务，需要制定地方性法规的"⟩
theorem rule_031b63057dbd_5 (e : Evidence) (i : Position) :
    review check_031b63057dbd_5 e i = .listed ↔
    e.applies check_031b63057dbd_5 i (words check_031b63057dbd_5 i) = .yes ∧
    e.fact check_031b63057dbd_5 i (words check_031b63057dbd_5 i) = .yes :=
  positive_iff check_031b63057dbd_5 e i
example : tests check_031b63057dbd_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第六条（节选）　下列地名不应当重名，并避免同音：(一)区、县级市、街道办事处、乡（镇）等行政区划名称；(二)市区、同一县级市城区范围内的城市道路等市政设施名称；
按引导语核对前两项的归属
-/
def check_757790bf5f3e_6 : Rule :=
  ⟨"下列地名不应当重名，并避免同音", .member, "区、县级市、街道办事处、乡（镇）等行政区划名称", "市区、同一县级市城区范围内的城市道路等市政设施名称"⟩
theorem rule_757790bf5f3e_6 (e : Evidence) (i : Position) :
    review check_757790bf5f3e_6 e i = .listed ↔
    e.applies check_757790bf5f3e_6 i (words check_757790bf5f3e_6 i) = .yes ∧
    e.fact check_757790bf5f3e_6 i (words check_757790bf5f3e_6 i) = .yes :=
  positive_iff check_757790bf5f3e_6 e i
example : tests check_757790bf5f3e_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第四十五条（节选）　禁止下列行为:(一)损坏、圈埋、占压供水设施;(二)将再生水管道、直供海水管道与自来水管道直接连接;
按引导语核对前两项禁止事项
-/
def check_4b925ffb6665_45 : Rule :=
  ⟨"禁止下列行为", .ban, "损坏、圈埋、占压供水设施", "将再生水管道、直供海水管道与自来水管道直接连接"⟩
theorem rule_4b925ffb6665_45 (e : Evidence) (i : Position) :
    review check_4b925ffb6665_45 e i = .prohibited ↔
    e.applies check_4b925ffb6665_45 i (words check_4b925ffb6665_45 i) = .yes ∧
    e.fact check_4b925ffb6665_45 i (words check_4b925ffb6665_45 i) = .yes :=
  positive_iff check_4b925ffb6665_45 e i
example : tests check_4b925ffb6665_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第四十三条（节选）　本条例下列用语的含义:（一）城市公共汽车客运,是指利用汽车、电车等机动车辆按照规定的城市公共交通线路运行、在固定站点停靠、供公众乘用并按照核定标准收费的公共交通客运方式。（二）城市公共汽车客运服务设施,是指为城市公共汽车客运服务的停车场、调度室、车站、候车亭、站牌以及其他相关的配套设施。
按引导语核对前两项的归属
-/
def check_aad1d9883f2f_43 : Rule :=
  ⟨"本条例下列用语的含义", .member, "城市公共汽车客运,是指利用汽车、电车等机动车辆按照规定的城市公共交通线路运行、在固定站点停靠、供公众乘用并按照核定标准收费的公共交通客运方式", "城市公共汽车客运服务设施,是指为城市公共汽车客运服务的停车场、调度室、车站、候车亭、站牌以及其他相关的配套设施"⟩
theorem rule_aad1d9883f2f_43 (e : Evidence) (i : Position) :
    review check_aad1d9883f2f_43 e i = .listed ↔
    e.applies check_aad1d9883f2f_43 i (words check_aad1d9883f2f_43 i) = .yes ∧
    e.fact check_aad1d9883f2f_43 i (words check_aad1d9883f2f_43 i) = .yes :=
  positive_iff check_aad1d9883f2f_43 e i
example : tests check_aad1d9883f2f_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十一条（节选）　除本条例第十条规定范围外，其他实行城市管理综合行政执法的事项，应当同时符合下列情形，并按照国家和省有关规定报请批准后向社会公布：（一）与群众生产生活密切相关；（二）执法频率高；
按引导语核对前两项的归属
-/
def check_606dcbaa7d03_11 : Rule :=
  ⟨"除本条例第十条规定范围外，其他实行城市管理综合行政执法的事项，应当同时符合下列情形，并按照国家和省有关规定报请批准后向社会公布", .member, "与群众生产生活密切相关", "执法频率高"⟩
theorem rule_606dcbaa7d03_11 (e : Evidence) (i : Position) :
    review check_606dcbaa7d03_11 e i = .listed ↔
    e.applies check_606dcbaa7d03_11 i (words check_606dcbaa7d03_11 i) = .yes ∧
    e.fact check_606dcbaa7d03_11 i (words check_606dcbaa7d03_11 i) = .yes :=
  positive_iff check_606dcbaa7d03_11 e i
example : tests check_606dcbaa7d03_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第五十二条（节选）　本条例所称城市绿地指已建成和在建的绿地，以及城市规划确定的绿地，包括：（一）公园绿地，是指向公众开放以游憩为主要功能，兼具生态、美化、防灾等作用的绿地。包括综合公园、社区公园、专类公园等。（二）生产绿地，是指为城市园林绿化提供苗木、花草、种子的苗圃、花圃等圃地。
按引导语核对前两项的归属
-/
def check_12abdb80a507_52 : Rule :=
  ⟨"本条例所称城市绿地指已建成和在建的绿地，以及城市规划确定的绿地，包括", .member, "公园绿地，是指向公众开放以游憩为主要功能，兼具生态、美化、防灾等作用的绿地。包括综合公园、社区公园、专类公园等", "生产绿地，是指为城市园林绿化提供苗木、花草、种子的苗圃、花圃等圃地"⟩
theorem rule_12abdb80a507_52 (e : Evidence) (i : Position) :
    review check_12abdb80a507_52 e i = .listed ↔
    e.applies check_12abdb80a507_52 i (words check_12abdb80a507_52 i) = .yes ∧
    e.fact check_12abdb80a507_52 i (words check_12abdb80a507_52 i) = .yes :=
  positive_iff check_12abdb80a507_52 e i
example : tests check_12abdb80a507_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二十二条（节选）　在海岸带范围内：（一）禁止破坏海湾、沙滩、礁石、沙丘、沙坝、河口等特殊地形地貌以及自然景观；（二）禁止开挖山体、采矿、采石、采砂；
按引导语核对前两项的归属
-/
def check_f8e0212388ad_22 : Rule :=
  ⟨"在海岸带范围内", .member, "禁止破坏海湾、沙滩、礁石、沙丘、沙坝、河口等特殊地形地貌以及自然景观", "禁止开挖山体、采矿、采石、采砂"⟩
theorem rule_f8e0212388ad_22 (e : Evidence) (i : Position) :
    review check_f8e0212388ad_22 e i = .listed ↔
    e.applies check_f8e0212388ad_22 i (words check_f8e0212388ad_22 i) = .yes ∧
    e.fact check_f8e0212388ad_22 i (words check_f8e0212388ad_22 i) = .yes :=
  positive_iff check_f8e0212388ad_22 e i
example : tests check_f8e0212388ad_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十二条（节选）　在城市蓝线范围内，不得从事下列活动：（一）建设建筑物、构筑物（水工程和环境保护设施除外）；（二）开垦、填埋湿地；
按引导语核对前两项禁止事项
-/
def check_f8e0212388ad_32 : Rule :=
  ⟨"在城市蓝线范围内，不得从事下列活动", .ban, "建设建筑物、构筑物（水工程和环境保护设施除外）", "开垦、填埋湿地"⟩
theorem rule_f8e0212388ad_32 (e : Evidence) (i : Position) :
    review check_f8e0212388ad_32 e i = .prohibited ↔
    e.applies check_f8e0212388ad_32 i (words check_f8e0212388ad_32 i) = .yes ∧
    e.fact check_f8e0212388ad_32 i (words check_f8e0212388ad_32 i) = .yes :=
  positive_iff check_f8e0212388ad_32 e i
example : tests check_f8e0212388ad_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第五十二条（节选）　有关行政管理部门及其工作人员有下列情形之一的，由本级人民政府、上级部门或者监察机关依据职权责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未组织编制或者未按照法定程序组织编制有关规划的；（二）擅自修改有关规划的；
按引导语核对前两项的归属
-/
def check_f8e0212388ad_52 : Rule :=
  ⟨"有关行政管理部门及其工作人员有下列情形之一的，由本级人民政府、上级部门或者监察机关依据职权责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未组织编制或者未按照法定程序组织编制有关规划的", "擅自修改有关规划的"⟩
theorem rule_f8e0212388ad_52 (e : Evidence) (i : Position) :
    review check_f8e0212388ad_52 e i = .listed ↔
    e.applies check_f8e0212388ad_52 i (words check_f8e0212388ad_52 i) = .yes ∧
    e.fact check_f8e0212388ad_52 i (words check_f8e0212388ad_52 i) = .yes :=
  positive_iff check_f8e0212388ad_52 e i
example : tests check_f8e0212388ad_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十二条（节选）　负有安全生产监督管理职责的部门、镇人民政府、街道办事处，应当根据监督管理权限制定安全生产年度监督检查计划，明确监督检查的方式、内容、措施和频次，并对下列生产经营单位进行重点检查：（一）高危生产经营单位；（二）宾馆、饭店、商场、娱乐场所、旅游景区等人员密集场所经营单位；
按引导语核对前两项的归属
-/
def check_95956739203e_42 : Rule :=
  ⟨"负有安全生产监督管理职责的部门、镇人民政府、街道办事处，应当根据监督管理权限制定安全生产年度监督检查计划，明确监督检查的方式、内容、措施和频次，并对下列生产经营单位进行重点检查", .member, "高危生产经营单位", "宾馆、饭店、商场、娱乐场所、旅游景区等人员密集场所经营单位"⟩
theorem rule_95956739203e_42 (e : Evidence) (i : Position) :
    review check_95956739203e_42 e i = .listed ↔
    e.applies check_95956739203e_42 i (words check_95956739203e_42 i) = .yes ∧
    e.fact check_95956739203e_42 i (words check_95956739203e_42 i) = .yes :=
  positive_iff check_95956739203e_42 e i
example : tests check_95956739203e_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第九条（节选）　禁止下列行为:（一）伪造、涂改、倒卖、出租、出借或者以其他形式转让烟草专卖许可证;（二）经营、存储、运输无专卖标识（有合法证明的存储、运输除外,下同）或者假冒专卖标识的卷烟、雪茄烟;
按引导语核对前两项禁止事项
-/
def check_0c68bfe09d54_9 : Rule :=
  ⟨"禁止下列行为", .ban, "伪造、涂改、倒卖、出租、出借或者以其他形式转让烟草专卖许可证", "经营、存储、运输无专卖标识（有合法证明的存储、运输除外,下同）或者假冒专卖标识的卷烟、雪茄烟"⟩
theorem rule_0c68bfe09d54_9 (e : Evidence) (i : Position) :
    review check_0c68bfe09d54_9 e i = .prohibited ↔
    e.applies check_0c68bfe09d54_9 i (words check_0c68bfe09d54_9 i) = .yes ∧
    e.fact check_0c68bfe09d54_9 i (words check_0c68bfe09d54_9 i) = .yes :=
  positive_iff check_0c68bfe09d54_9 e i
example : tests check_0c68bfe09d54_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第二十条（节选）　有下列情形之一的,由市人民政府和市红十字会给予表彰奖励:（一）献血累计十次以上不满二十次或者献血量累计二千毫升以上不满四千毫升的;（二）单位为献血事业捐款、捐物十万元以上,个人一万元以上的;
按引导语核对前两项的归属
-/
def check_64e46ae96f62_20 : Rule :=
  ⟨"有下列情形之一的,由市人民政府和市红十字会给予表彰奖励", .member, "献血累计十次以上不满二十次或者献血量累计二千毫升以上不满四千毫升的", "单位为献血事业捐款、捐物十万元以上,个人一万元以上的"⟩
theorem rule_64e46ae96f62_20 (e : Evidence) (i : Position) :
    review check_64e46ae96f62_20 e i = .listed ↔
    e.applies check_64e46ae96f62_20 i (words check_64e46ae96f62_20 i) = .yes ∧
    e.fact check_64e46ae96f62_20 i (words check_64e46ae96f62_20 i) = .yes :=
  positive_iff check_64e46ae96f62_20 e i
example : tests check_64e46ae96f62_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十二条（节选）　出租汽车经营者应当为乘客提供安全、便捷的服务，依法承担承运人责任，并遵守下列规定：（一）保证提供营运服务的车辆、驾驶员持有效的道路运输证、驾驶员从业资格证；（二）组织车辆按照规定参加审验和安全性能检测，保证车辆技术状况良好，设施设备正常运转，营运标志完好；
按引导语核对前两项义务
-/
def check_ad6801cd932a_22 : Rule :=
  ⟨"出租汽车经营者应当为乘客提供安全、便捷的服务，依法承担承运人责任，并遵守下列规定", .must, "保证提供营运服务的车辆、驾驶员持有效的道路运输证、驾驶员从业资格证", "组织车辆按照规定参加审验和安全性能检测，保证车辆技术状况良好，设施设备正常运转，营运标志完好"⟩
theorem rule_ad6801cd932a_22 (e : Evidence) (i : Position) :
    review check_ad6801cd932a_22 e i = .fulfilled ↔
    e.applies check_ad6801cd932a_22 i (words check_ad6801cd932a_22 i) = .yes ∧
    e.fact check_ad6801cd932a_22 i (words check_ad6801cd932a_22 i) = .yes :=
  positive_iff check_ad6801cd932a_22 e i
example : tests check_ad6801cd932a_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第四十八条（节选）　本条例中下列用语的含义：（一）改建，是指改变建筑物立面或者平面造型，但不扩大原有建筑物基础和不增加建筑檐板上平及屋脊轮廓线高度的建设行为。（二）扩建，是指在原有建筑物水平方向或者垂直方向扩大建筑面积，但扩建部分不超过原有建筑面积的建设行为。
按引导语核对前两项的归属
-/
def check_967f3f687f43_48 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "改建，是指改变建筑物立面或者平面造型，但不扩大原有建筑物基础和不增加建筑檐板上平及屋脊轮廓线高度的建设行为", "扩建，是指在原有建筑物水平方向或者垂直方向扩大建筑面积，但扩建部分不超过原有建筑面积的建设行为"⟩
theorem rule_967f3f687f43_48 (e : Evidence) (i : Position) :
    review check_967f3f687f43_48 e i = .listed ↔
    e.applies check_967f3f687f43_48 i (words check_967f3f687f43_48 i) = .yes ∧
    e.fact check_967f3f687f43_48 i (words check_967f3f687f43_48 i) = .yes :=
  positive_iff check_967f3f687f43_48 e i
example : tests check_967f3f687f43_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第五十条（节选）　违反本条例，有下列行为之一的，由有关部门责令改正；拒不改正的，依法给予行政处罚或者处分；构成犯罪的，依法追究刑事责任：（一）医疗机构为不符合残疾标准的人出具残疾结论的；（二）伪造、变造、转借、买卖残疾人证，或者使用伪造、变造的残疾人证，或者冒用他人残疾人证的；
按引导语核对前两项的归属
-/
def check_99d386e0fb91_50 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由有关部门责令改正；拒不改正的，依法给予行政处罚或者处分；构成犯罪的，依法追究刑事责任", .member, "医疗机构为不符合残疾标准的人出具残疾结论的", "伪造、变造、转借、买卖残疾人证，或者使用伪造、变造的残疾人证，或者冒用他人残疾人证的"⟩
theorem rule_99d386e0fb91_50 (e : Evidence) (i : Position) :
    review check_99d386e0fb91_50 e i = .listed ↔
    e.applies check_99d386e0fb91_50 i (words check_99d386e0fb91_50 i) = .yes ∧
    e.fact check_99d386e0fb91_50 i (words check_99d386e0fb91_50 i) = .yes :=
  positive_iff check_99d386e0fb91_50 e i
example : tests check_99d386e0fb91_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第三十二条（节选）　台风、大风（沙尘暴）、暴雨（雪）、雷电等预警信号生效期间，下列单位应当采取措施防灾避险：（一）旅游景点（海岸游览区域）、公园、游乐场等的经营、管理单位应当适时采取停止营业、关闭相关区域、组织人员避险等措施。（二）相关水域水上作业、旅游观光、海上客运等船舶应当加强瞭望，采取驶离危险水域、回港避风、绕道航行等避险措施，并防止船舶走锚、搁浅和碰撞。
按引导语核对前两项的归属
-/
def check_b8060134f688_32 : Rule :=
  ⟨"台风、大风（沙尘暴）、暴雨（雪）、雷电等预警信号生效期间，下列单位应当采取措施防灾避险", .member, "旅游景点（海岸游览区域）、公园、游乐场等的经营、管理单位应当适时采取停止营业、关闭相关区域、组织人员避险等措施", "相关水域水上作业、旅游观光、海上客运等船舶应当加强瞭望，采取驶离危险水域、回港避风、绕道航行等避险措施，并防止船舶走锚、搁浅和碰撞"⟩
theorem rule_b8060134f688_32 (e : Evidence) (i : Position) :
    review check_b8060134f688_32 e i = .listed ↔
    e.applies check_b8060134f688_32 i (words check_b8060134f688_32 i) = .yes ∧
    e.fact check_b8060134f688_32 i (words check_b8060134f688_32 i) = .yes :=
  positive_iff check_b8060134f688_32 e i
example : tests check_b8060134f688_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十八条（节选）　除下列车辆外，其他机动车辆和非机动车辆不得进入浮山和太平山公园内停车场以外的地面区域：（一）老、幼、病、残者专用的非机动车辆；（二）正在执行公务的公安、消防、救护、抢险等车辆；
按引导语核对前两项的归属
-/
def check_a10912f5ae98_38 : Rule :=
  ⟨"除下列车辆外，其他机动车辆和非机动车辆不得进入浮山和太平山公园内停车场以外的地面区域", .member, "老、幼、病、残者专用的非机动车辆", "正在执行公务的公安、消防、救护、抢险等车辆"⟩
theorem rule_a10912f5ae98_38 (e : Evidence) (i : Position) :
    review check_a10912f5ae98_38 e i = .listed ↔
    e.applies check_a10912f5ae98_38 i (words check_a10912f5ae98_38 i) = .yes ∧
    e.fact check_a10912f5ae98_38 i (words check_a10912f5ae98_38 i) = .yes :=
  positive_iff check_a10912f5ae98_38 e i
example : tests check_a10912f5ae98_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第六条（节选）　下列区域禁止从事养殖生产:（一）泄洪区;（二）航道、港池、锚地;
按引导语核对前两项禁止事项
-/
def check_0072a0012f50_6 : Rule :=
  ⟨"下列区域禁止从事养殖生产", .ban, "泄洪区", "航道、港池、锚地"⟩
theorem rule_0072a0012f50_6 (e : Evidence) (i : Position) :
    review check_0072a0012f50_6 e i = .prohibited ↔
    e.applies check_0072a0012f50_6 i (words check_0072a0012f50_6 i) = .yes ∧
    e.fact check_0072a0012f50_6 i (words check_0072a0012f50_6 i) = .yes :=
  positive_iff check_0072a0012f50_6 e i
example : tests check_0072a0012f50_6 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十一条（节选）　从事养殖生产的单位和个人应当遵守下列规定:（一）按照养殖证确定的养殖品种、方式、范围、期限等从事养殖生产;（二）在其使用的养殖海区设置明显的位置标志或者牌告;
按引导语核对前两项义务
-/
def check_0072a0012f50_11 : Rule :=
  ⟨"从事养殖生产的单位和个人应当遵守下列规定", .must, "按照养殖证确定的养殖品种、方式、范围、期限等从事养殖生产", "在其使用的养殖海区设置明显的位置标志或者牌告"⟩
theorem rule_0072a0012f50_11 (e : Evidence) (i : Position) :
    review check_0072a0012f50_11 e i = .fulfilled ↔
    e.applies check_0072a0012f50_11 i (words check_0072a0012f50_11 i) = .yes ∧
    e.fact check_0072a0012f50_11 i (words check_0072a0012f50_11 i) = .yes :=
  positive_iff check_0072a0012f50_11 e i
example : tests check_0072a0012f50_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十六条（节选）　任何单位和个人不得从事下列活动:（一）在禁采期采摘列入保护的水生野生经济植物;（二）未经批准捕捞有重要经济价值的苗种和怀卵亲体;
按引导语核对前两项禁止事项
-/
def check_0072a0012f50_26 : Rule :=
  ⟨"任何单位和个人不得从事下列活动", .ban, "在禁采期采摘列入保护的水生野生经济植物", "未经批准捕捞有重要经济价值的苗种和怀卵亲体"⟩
theorem rule_0072a0012f50_26 (e : Evidence) (i : Position) :
    review check_0072a0012f50_26 e i = .prohibited ↔
    e.applies check_0072a0012f50_26 i (words check_0072a0012f50_26 i) = .yes ∧
    e.fact check_0072a0012f50_26 i (words check_0072a0012f50_26 i) = .yes :=
  positive_iff check_0072a0012f50_26 e i
example : tests check_0072a0012f50_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十三条（节选）　物业管理区域内的以下部分属于业主共有：（一）道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的绿地除外；（二）建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，消防、公共照明等附属设施设备，避难层、设备层或者设备间等；
按引导语核对前两项的归属
-/
def check_8eaa158c8689_13 : Rule :=
  ⟨"物业管理区域内的以下部分属于业主共有", .member, "道路、绿地，但是属于城镇公共道路、城镇公共绿地或者明示属于个人的绿地除外", "建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、大堂等公共通行部分，消防、公共照明等附属设施设备，避难层、设备层或者设备间等"⟩
theorem rule_8eaa158c8689_13 (e : Evidence) (i : Position) :
    review check_8eaa158c8689_13 e i = .listed ↔
    e.applies check_8eaa158c8689_13 i (words check_8eaa158c8689_13 i) = .yes ∧
    e.fact check_8eaa158c8689_13 i (words check_8eaa158c8689_13 i) = .yes :=
  positive_iff check_8eaa158c8689_13 e i
example : tests check_8eaa158c8689_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十四条（节选）　有关单位违反本条例规定，有下列情形之一的，由相关主管部门责令改正，根据情节对直接负责的主管人员和其他直接责任人员依法给予处分:(一)不按照规定制定应急预案并进行演练的;(二)不按照规定实行二十四小时值班的;
按引导语核对前两项的归属
-/
def check_4cd48f082797_44 : Rule :=
  ⟨"有关单位违反本条例规定，有下列情形之一的，由相关主管部门责令改正，根据情节对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "不按照规定制定应急预案并进行演练的", "不按照规定实行二十四小时值班的"⟩
theorem rule_4cd48f082797_44 (e : Evidence) (i : Position) :
    review check_4cd48f082797_44 e i = .listed ↔
    e.applies check_4cd48f082797_44 i (words check_4cd48f082797_44 i) = .yes ∧
    e.fact check_4cd48f082797_44 i (words check_4cd48f082797_44 i) = .yes :=
  positive_iff check_4cd48f082797_44 e i
example : tests check_4cd48f082797_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第三十八条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_f178e0000861_38 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_f178e0000861_38 (e : Evidence) (i : Position) :
    review check_f178e0000861_38 e i = .listed ↔
    e.applies check_f178e0000861_38 i (words check_f178e0000861_38 i) = .yes ∧
    e.fact check_f178e0000861_38 i (words check_f178e0000861_38 i) = .yes :=
  positive_iff check_f178e0000861_38 e i
example : tests check_f178e0000861_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十条（节选）　任何船舶及有关作业不得向胶州湾海域排放下列物质：（一）船舶垃圾；（二）生活污水；
按引导语核对前两项禁止事项
-/
def check_d42550b1628a_30 : Rule :=
  ⟨"任何船舶及有关作业不得向胶州湾海域排放下列物质", .ban, "船舶垃圾", "生活污水"⟩
theorem rule_d42550b1628a_30 (e : Evidence) (i : Position) :
    review check_d42550b1628a_30 e i = .prohibited ↔
    e.applies check_d42550b1628a_30 i (words check_d42550b1628a_30 i) = .yes ∧
    e.fact check_d42550b1628a_30 i (words check_d42550b1628a_30 i) = .yes :=
  positive_iff check_d42550b1628a_30 e i
example : tests check_d42550b1628a_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十一条（节选）　申请举行集会、游行、示威，遇到下列情形之一的，主管机关在决定许可时或者决定许可后，可以变更原申请举行集会、游行、示威的时间、地点和路线：(一)在交通流量较大和险情较多的路段举行集会、游行、示威的；(二)申请举行集会、游行、示威的地点与参加的人数不相适应的；
按引导语核对前两项的归属
-/
def check_17611a428358_11 : Rule :=
  ⟨"申请举行集会、游行、示威，遇到下列情形之一的，主管机关在决定许可时或者决定许可后，可以变更原申请举行集会、游行、示威的时间、地点和路线", .member, "在交通流量较大和险情较多的路段举行集会、游行、示威的", "申请举行集会、游行、示威的地点与参加的人数不相适应的"⟩
theorem rule_17611a428358_11 (e : Evidence) (i : Position) :
    review check_17611a428358_11 e i = .listed ↔
    e.applies check_17611a428358_11 i (words check_17611a428358_11 i) = .yes ∧
    e.fact check_17611a428358_11 i (words check_17611a428358_11 i) = .yes :=
  positive_iff check_17611a428358_11 e i
example : tests check_17611a428358_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第二十条（节选）　对部门预算草案重点审查以下内容：（一）贯彻落实国家重大方针政策和决策部署情况；（二）部门预算的编制情况;
按引导语核对前两项的归属
-/
def check_b6efe121ab1a_20 : Rule :=
  ⟨"对部门预算草案重点审查以下内容", .member, "贯彻落实国家重大方针政策和决策部署情况", "部门预算的编制情况"⟩
theorem rule_b6efe121ab1a_20 (e : Evidence) (i : Position) :
    review check_b6efe121ab1a_20 e i = .listed ↔
    e.applies check_b6efe121ab1a_20 i (words check_b6efe121ab1a_20 i) = .yes ∧
    e.fact check_b6efe121ab1a_20 i (words check_b6efe121ab1a_20 i) = .yes :=
  positive_iff check_b6efe121ab1a_20 e i
example : tests check_b6efe121ab1a_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
