import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第六条（节选）　县级以上人民政府应当根据国家产业政策，科学制定重点行业和领域发展规划，完善和落实支持企业技术改造的财政、金融、土地、节能、环境保护、安全生产和品牌建设等政策，引导企业开展下列技术改造：（一）提高产业核心竞争力，进行技术创新和科技成果产业化应用；（二）推进制造业与互联网、大数据、人工智能深度融合，拓展网络信息技术的深入应用；
按引导语核对前两项的归属
-/
def check_c5d6378a7c8d_6 : Rule :=
  ⟨"县级以上人民政府应当根据国家产业政策，科学制定重点行业和领域发展规划，完善和落实支持企业技术改造的财政、金融、土地、节能、环境保护、安全生产和品牌建设等政策，引导企业开展下列技术改造", .member, "提高产业核心竞争力，进行技术创新和科技成果产业化应用", "推进制造业与互联网、大数据、人工智能深度融合，拓展网络信息技术的深入应用"⟩
theorem rule_c5d6378a7c8d_6 (e : Evidence) (i : Position) :
    review check_c5d6378a7c8d_6 e i = .listed ↔
    e.applies check_c5d6378a7c8d_6 i (words check_c5d6378a7c8d_6 i) = .yes ∧
    e.fact check_c5d6378a7c8d_6 i (words check_c5d6378a7c8d_6 i) = .yes :=
  positive_iff check_c5d6378a7c8d_6 e i
example : tests check_c5d6378a7c8d_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第六十六条（节选）　各级人民政府和有关部门及其工作人员在优化营商环境工作中出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻、免予或者不予追责：（一）符合国家和省确定的改革方向的；（二）未违反法律、法规禁止性规定的；
按引导语核对前两项的归属
-/
def check_6c39065599ce_66 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员在优化营商环境工作中出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻、免予或者不予追责", .member, "符合国家和省确定的改革方向的", "未违反法律、法规禁止性规定的"⟩
theorem rule_6c39065599ce_66 (e : Evidence) (i : Position) :
    review check_6c39065599ce_66 e i = .listed ↔
    e.applies check_6c39065599ce_66 i (words check_6c39065599ce_66 i) = .yes ∧
    e.fact check_6c39065599ce_66 i (words check_6c39065599ce_66 i) = .yes :=
  positive_iff check_6c39065599ce_66 e i
example : tests check_6c39065599ce_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十六条（节选）　供热企业应当具备下列条件，并取得供热主管部门核发的供热经营许可证后，方可从事供热经营活动：（一）有可靠、稳定的热源和符合要求的供热设施；（二）有与供热规模相适应的资金和经培训具有相应资格的从业人员；
按引导语核对前两项的归属
-/
def check_a01acc47c94e_16 : Rule :=
  ⟨"供热企业应当具备下列条件，并取得供热主管部门核发的供热经营许可证后，方可从事供热经营活动", .member, "有可靠、稳定的热源和符合要求的供热设施", "有与供热规模相适应的资金和经培训具有相应资格的从业人员"⟩
theorem rule_a01acc47c94e_16 (e : Evidence) (i : Position) :
    review check_a01acc47c94e_16 e i = .listed ↔
    e.applies check_a01acc47c94e_16 i (words check_a01acc47c94e_16 i) = .yes ∧
    e.fact check_a01acc47c94e_16 i (words check_a01acc47c94e_16 i) = .yes :=
  positive_iff check_a01acc47c94e_16 e i
example : tests check_a01acc47c94e_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第三十一条（节选）　县级以上人民政府应对具有下列条件之一的单位和个人给予表彰和奖励：(一)引进、推广农业新技术成效突出的；(二)在培养农业技术推广人才方面作出突出贡献的；
按引导语核对前两项的归属
-/
def check_207bebde888f_31 : Rule :=
  ⟨"县级以上人民政府应对具有下列条件之一的单位和个人给予表彰和奖励", .member, "引进、推广农业新技术成效突出的", "在培养农业技术推广人才方面作出突出贡献的"⟩
theorem rule_207bebde888f_31 (e : Evidence) (i : Position) :
    review check_207bebde888f_31 e i = .listed ↔
    e.applies check_207bebde888f_31 i (words check_207bebde888f_31 i) = .yes ∧
    e.fact check_207bebde888f_31 i (words check_207bebde888f_31 i) = .yes :=
  positive_iff check_207bebde888f_31 e i
example : tests check_207bebde888f_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第二十六条（节选）　供水单位应当依法取得卫生许可证，建立健全生产经营管理制度，并遵守下列规定：（一）供水的水量、水质、供水保证率应当符合国家规定标准；（二）对供水取水泵站、水厂、管网及其附属设施等定期进行巡查、维护和保养管理；
按引导语核对前两项义务
-/
def check_dc4831d2befc_26 : Rule :=
  ⟨"供水单位应当依法取得卫生许可证，建立健全生产经营管理制度，并遵守下列规定", .must, "供水的水量、水质、供水保证率应当符合国家规定标准", "对供水取水泵站、水厂、管网及其附属设施等定期进行巡查、维护和保养管理"⟩
theorem rule_dc4831d2befc_26 (e : Evidence) (i : Position) :
    review check_dc4831d2befc_26 e i = .fulfilled ↔
    e.applies check_dc4831d2befc_26 i (words check_dc4831d2befc_26 i) = .yes ∧
    e.fact check_dc4831d2befc_26 i (words check_dc4831d2befc_26 i) = .yes :=
  positive_iff check_dc4831d2befc_26 e i
example : tests check_dc4831d2befc_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第六十一条（节选）　本条例下列用语的含义是：（一）县道，是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡镇人民政府所在地和主要商品生产、集散地的公路；（二）乡道，是指除县道以上等级公路以外的乡际间公路以及连接乡镇人民政府所在地与建制村的公路；
按引导语核对前两项的归属
-/
def check_c8ff79c0c7bf_61 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "县道，是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡镇人民政府所在地和主要商品生产、集散地的公路", "乡道，是指除县道以上等级公路以外的乡际间公路以及连接乡镇人民政府所在地与建制村的公路"⟩
theorem rule_c8ff79c0c7bf_61 (e : Evidence) (i : Position) :
    review check_c8ff79c0c7bf_61 e i = .listed ↔
    e.applies check_c8ff79c0c7bf_61 i (words check_c8ff79c0c7bf_61 i) = .yes ∧
    e.fact check_c8ff79c0c7bf_61 i (words check_c8ff79c0c7bf_61 i) = .yes :=
  positive_iff check_c8ff79c0c7bf_61 e i
example : tests check_c8ff79c0c7bf_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第二十二条（节选）　对被审计单位的财务收支和用工违反国家和省有关规定的，由县级农业行政主管部门或者乡（镇）人民政府按下列规定处罚：（一）警告、通报批评；（二）责令纠正违反规定的收支、用工；
按引导语核对前两项的归属
-/
def check_7333a7e5c99c_22 : Rule :=
  ⟨"对被审计单位的财务收支和用工违反国家和省有关规定的，由县级农业行政主管部门或者乡（镇）人民政府按下列规定处罚", .member, "警告、通报批评", "责令纠正违反规定的收支、用工"⟩
theorem rule_7333a7e5c99c_22 (e : Evidence) (i : Position) :
    review check_7333a7e5c99c_22 e i = .listed ↔
    e.applies check_7333a7e5c99c_22 i (words check_7333a7e5c99c_22 i) = .yes ∧
    e.fact check_7333a7e5c99c_22 i (words check_7333a7e5c99c_22 i) = .yes :=
  positive_iff check_7333a7e5c99c_22 e i
example : tests check_7333a7e5c99c_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第二十八条（节选）　禁止在南四湖流域从事下列行为:（一）非法围(开)垦、填埋湿地，烧荒或者修建阻水、排水设施;（二）非法取水、取土、采矿、挖砂等；
按引导语核对前两项禁止事项
-/
def check_00050e7e710a_28 : Rule :=
  ⟨"禁止在南四湖流域从事下列行为", .ban, "非法围(开)垦、填埋湿地，烧荒或者修建阻水、排水设施", "非法取水、取土、采矿、挖砂等"⟩
theorem rule_00050e7e710a_28 (e : Evidence) (i : Position) :
    review check_00050e7e710a_28 e i = .prohibited ↔
    e.applies check_00050e7e710a_28 i (words check_00050e7e710a_28 i) = .yes ∧
    e.fact check_00050e7e710a_28 i (words check_00050e7e710a_28 i) = .yes :=
  positive_iff check_00050e7e710a_28 e i
example : tests check_00050e7e710a_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第八条（节选）　国有企业、国有控股企业和其他公有制企业，应当公开下列事项：（一）中期、长期发展规划和生产经营重大决策；（二）改制、并购、分立、合作、重组、租赁、承包、破产、拍卖方案，职工裁员分流安置方案；
按引导语核对前两项义务
-/
def check_fedf9fe73e64_8 : Rule :=
  ⟨"国有企业、国有控股企业和其他公有制企业，应当公开下列事项", .must, "中期、长期发展规划和生产经营重大决策", "改制、并购、分立、合作、重组、租赁、承包、破产、拍卖方案，职工裁员分流安置方案"⟩
theorem rule_fedf9fe73e64_8 (e : Evidence) (i : Position) :
    review check_fedf9fe73e64_8 e i = .fulfilled ↔
    e.applies check_fedf9fe73e64_8 i (words check_fedf9fe73e64_8 i) = .yes ∧
    e.fact check_fedf9fe73e64_8 i (words check_fedf9fe73e64_8 i) = .yes :=
  positive_iff check_fedf9fe73e64_8 e i
example : tests check_fedf9fe73e64_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第二十八条（节选）　在历史文化名城、名镇、名村和历史文化街区保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_0e7762a63ea7_28 : Rule :=
  ⟨"在历史文化名城、名镇、名村和历史文化街区保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_0e7762a63ea7_28 (e : Evidence) (i : Position) :
    review check_0e7762a63ea7_28 e i = .prohibited ↔
    e.applies check_0e7762a63ea7_28 i (words check_0e7762a63ea7_28 i) = .yes ∧
    e.fact check_0e7762a63ea7_28 i (words check_0e7762a63ea7_28 i) = .yes :=
  positive_iff check_0e7762a63ea7_28 e i
example : tests check_0e7762a63ea7_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十条（节选）　在历史文化名城、名镇、名村和历史文化街区保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物和历史建筑；制订保护方案，依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；
按引导语核对前两项的归属
-/
def check_0e7762a63ea7_30 : Rule :=
  ⟨"在历史文化名城、名镇、名村和历史文化街区保护范围内进行下列活动，应当保护其传统格局、历史风貌、不可移动文物和历史建筑；制订保护方案，依照有关法律、法规的规定办理相关手续", .member, "改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动"⟩
theorem rule_0e7762a63ea7_30 (e : Evidence) (i : Position) :
    review check_0e7762a63ea7_30 e i = .listed ↔
    e.applies check_0e7762a63ea7_30 i (words check_0e7762a63ea7_30 i) = .yes ∧
    e.fact check_0e7762a63ea7_30 i (words check_0e7762a63ea7_30 i) = .yes :=
  positive_iff check_0e7762a63ea7_30 e i
example : tests check_0e7762a63ea7_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十二条（节选）　选民登记的具体规定：（一）城市居民和农村居民在户口所在地登记；（二）机关、事业单位的工作人员和企业职工、在校学生在所在单位的选区登记；
按引导语核对前两项的归属
-/
def check_1e09e07284c3_22 : Rule :=
  ⟨"选民登记的具体规定", .member, "城市居民和农村居民在户口所在地登记", "机关、事业单位的工作人员和企业职工、在校学生在所在单位的选区登记"⟩
theorem rule_1e09e07284c3_22 (e : Evidence) (i : Position) :
    review check_1e09e07284c3_22 e i = .listed ↔
    e.applies check_1e09e07284c3_22 i (words check_1e09e07284c3_22 i) = .yes ∧
    e.fact check_1e09e07284c3_22 i (words check_1e09e07284c3_22 i) = .yes :=
  positive_iff check_1e09e07284c3_22 e i
example : tests check_1e09e07284c3_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第四条（节选）　其职责是：（一）贯彻执行国家及省有关口岸管理的法律、法规和规章；（二）编制并组织实施辖区口岸开放规划和计划，组织验收和审查上报口岸开放与关闭，办理报批外国籍交通运输工具临时进出非开放口岸事宜，组织协调有关部门开辟国际客运、货运航线；
按引导语核对前两项义务
-/
def check_f9bad2dc8c42_4 : Rule :=
  ⟨"其职责是", .must, "贯彻执行国家及省有关口岸管理的法律、法规和规章", "编制并组织实施辖区口岸开放规划和计划，组织验收和审查上报口岸开放与关闭，办理报批外国籍交通运输工具临时进出非开放口岸事宜，组织协调有关部门开辟国际客运、货运航线"⟩
theorem rule_f9bad2dc8c42_4 (e : Evidence) (i : Position) :
    review check_f9bad2dc8c42_4 e i = .fulfilled ↔
    e.applies check_f9bad2dc8c42_4 i (words check_f9bad2dc8c42_4 i) = .yes ∧
    e.fact check_f9bad2dc8c42_4 i (words check_f9bad2dc8c42_4 i) = .yes :=
  positive_iff check_f9bad2dc8c42_4 e i
example : tests check_f9bad2dc8c42_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第八条（节选）　开放口岸按照下列程序报批：（一）一类口岸，由拟开放口岸所在市（地）人民政府（行署）报经省人民政府商有关驻军同意后，由省人民政府报国务院审批。（二）二类口岸，由拟开放口岸所在市（地）人民政府（行署）商有关驻军和检查检验机关同意后，由市（地）人民政府（行署）报省人民政府审批。
按引导语核对前两项的归属
-/
def check_f9bad2dc8c42_8 : Rule :=
  ⟨"开放口岸按照下列程序报批", .member, "一类口岸，由拟开放口岸所在市（地）人民政府（行署）报经省人民政府商有关驻军同意后，由省人民政府报国务院审批", "二类口岸，由拟开放口岸所在市（地）人民政府（行署）商有关驻军和检查检验机关同意后，由市（地）人民政府（行署）报省人民政府审批"⟩
theorem rule_f9bad2dc8c42_8 (e : Evidence) (i : Position) :
    review check_f9bad2dc8c42_8 e i = .listed ↔
    e.applies check_f9bad2dc8c42_8 i (words check_f9bad2dc8c42_8 i) = .yes ∧
    e.fact check_f9bad2dc8c42_8 i (words check_f9bad2dc8c42_8 i) = .yes :=
  positive_iff check_f9bad2dc8c42_8 e i
example : tests check_f9bad2dc8c42_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十四条（节选）　台儿庄城区规划区范围内应当严格控制建筑高度，设定重点控制区、过渡控制区和一般控制区：（一）重点控制区为台儿庄古城城墙向西延伸一百五十米，向北至金光路，向东至东顺路的区域，该区域内建筑物檐口高度由内向外梯级控制为九至十二米；（二）过渡控制区为重点控制区外延西至运河大道、北至长安路、东至鸿运路的区域，该区域内建筑物檐口高度由内向外梯级控制为十八至二十四米；
按引导语核对前两项的归属
-/
def check_8da92f8a6530_14 : Rule :=
  ⟨"台儿庄城区规划区范围内应当严格控制建筑高度，设定重点控制区、过渡控制区和一般控制区", .member, "重点控制区为台儿庄古城城墙向西延伸一百五十米，向北至金光路，向东至东顺路的区域，该区域内建筑物檐口高度由内向外梯级控制为九至十二米", "过渡控制区为重点控制区外延西至运河大道、北至长安路、东至鸿运路的区域，该区域内建筑物檐口高度由内向外梯级控制为十八至二十四米"⟩
theorem rule_8da92f8a6530_14 (e : Evidence) (i : Position) :
    review check_8da92f8a6530_14 e i = .listed ↔
    e.applies check_8da92f8a6530_14 i (words check_8da92f8a6530_14 i) = .yes ∧
    e.fact check_8da92f8a6530_14 i (words check_8da92f8a6530_14 i) = .yes :=
  positive_iff check_8da92f8a6530_14 e i
example : tests check_8da92f8a6530_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第二十七条（节选）　司法鉴定人应当履行下列义务：（一）接受所在司法鉴定机构的指派，依照法定或者约定时限完成鉴定工作、出具鉴定意见，并对鉴定意见负责；（二）依法回避；
按引导语核对前两项义务
-/
def check_980f8451f170_27 : Rule :=
  ⟨"司法鉴定人应当履行下列义务", .must, "接受所在司法鉴定机构的指派，依照法定或者约定时限完成鉴定工作、出具鉴定意见，并对鉴定意见负责", "依法回避"⟩
theorem rule_980f8451f170_27 (e : Evidence) (i : Position) :
    review check_980f8451f170_27 e i = .fulfilled ↔
    e.applies check_980f8451f170_27 i (words check_980f8451f170_27 i) = .yes ∧
    e.fact check_980f8451f170_27 i (words check_980f8451f170_27 i) = .yes :=
  positive_iff check_980f8451f170_27 e i
example : tests check_980f8451f170_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十五条（节选）　对规范性文件进行审查，发现有下列不合法情形之一的，应当提出意见：（一）违反《中华人民共和国立法法》等有关法律关于立法权限的规定；（二）超越权限，减损公民、法人和其他组织权利或者增加其义务，或者违法设定国家机关的权力与责任；
按引导语核对前两项的归属
-/
def check_3e603cd6703c_25 : Rule :=
  ⟨"对规范性文件进行审查，发现有下列不合法情形之一的，应当提出意见", .member, "违反《中华人民共和国立法法》等有关法律关于立法权限的规定", "超越权限，减损公民、法人和其他组织权利或者增加其义务，或者违法设定国家机关的权力与责任"⟩
theorem rule_3e603cd6703c_25 (e : Evidence) (i : Position) :
    review check_3e603cd6703c_25 e i = .listed ↔
    e.applies check_3e603cd6703c_25 i (words check_3e603cd6703c_25 i) = .yes ∧
    e.fact check_3e603cd6703c_25 i (words check_3e603cd6703c_25 i) = .yes :=
  positive_iff check_3e603cd6703c_25 e i
example : tests check_3e603cd6703c_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十六条（节选）　对规范性文件进行审查，发现有下列不适当情形之一的，应当提出意见：（一）违背社会主义核心价值观和公序良俗；（二）对公民、法人和其他组织的权利义务的规定明显不合理；
按引导语核对前两项的归属
-/
def check_3e603cd6703c_26 : Rule :=
  ⟨"对规范性文件进行审查，发现有下列不适当情形之一的，应当提出意见", .member, "违背社会主义核心价值观和公序良俗", "对公民、法人和其他组织的权利义务的规定明显不合理"⟩
theorem rule_3e603cd6703c_26 (e : Evidence) (i : Position) :
    review check_3e603cd6703c_26 e i = .listed ↔
    e.applies check_3e603cd6703c_26 i (words check_3e603cd6703c_26 i) = .yes ∧
    e.fact check_3e603cd6703c_26 i (words check_3e603cd6703c_26 i) = .yes :=
  positive_iff check_3e603cd6703c_26 e i
example : tests check_3e603cd6703c_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十九条（节选）　符合下列条件之一的，由县级以上人民政府或者有关部门给予奖励：（一）在培育和扩大森林资源，发展林场经济方面成绩显著的；（二）在林业科研、技术推广方面成果显著的；
按引导语核对前两项的归属
-/
def check_da28f18c756f_29 : Rule :=
  ⟨"符合下列条件之一的，由县级以上人民政府或者有关部门给予奖励", .member, "在培育和扩大森林资源，发展林场经济方面成绩显著的", "在林业科研、技术推广方面成果显著的"⟩
theorem rule_da28f18c756f_29 (e : Evidence) (i : Position) :
    review check_da28f18c756f_29 e i = .listed ↔
    e.applies check_da28f18c756f_29 i (words check_da28f18c756f_29 i) = .yes ∧
    e.fact check_da28f18c756f_29 i (words check_da28f18c756f_29 i) = .yes :=
  positive_iff check_da28f18c756f_29 e i
example : tests check_da28f18c756f_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十九条（节选）　违反本条例，有下列行为之一的，由县级以上人民政府史志工作机构按照管理权限责令其停止违法行为，限期改正；逾期不改的，由其所在单位或者有关行政部门依法给予行政处分或者纪律处分：(一)擅自编纂出版以县级以上行政区划冠名的地方志、地方综合年鉴或者综合地情文献的；(二)损毁单位所有或者持有的地方史志资料或者将其据为己有的；
按引导语核对前两项的归属
-/
def check_c0ce3d3cc229_19 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由县级以上人民政府史志工作机构按照管理权限责令其停止违法行为，限期改正；逾期不改的，由其所在单位或者有关行政部门依法给予行政处分或者纪律处分", .member, "擅自编纂出版以县级以上行政区划冠名的地方志、地方综合年鉴或者综合地情文献的", "损毁单位所有或者持有的地方史志资料或者将其据为己有的"⟩
theorem rule_c0ce3d3cc229_19 (e : Evidence) (i : Position) :
    review check_c0ce3d3cc229_19 e i = .listed ↔
    e.applies check_c0ce3d3cc229_19 i (words check_c0ce3d3cc229_19 i) = .yes ∧
    e.fact check_c0ce3d3cc229_19 i (words check_c0ce3d3cc229_19 i) = .yes :=
  positive_iff check_c0ce3d3cc229_19 e i
example : tests check_c0ce3d3cc229_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十三条（节选）　下列产生含挥发性有机物废气的活动，应当使用低挥发性有机物含量的原料和工艺，按照规定在密闭空间或者设备中进行并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石化、煤化工等含挥发性有机物原料的生产；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_3a96df763123_33 : Rule :=
  ⟨"下列产生含挥发性有机物废气的活动，应当使用低挥发性有机物含量的原料和工艺，按照规定在密闭空间或者设备中进行并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石化、煤化工等含挥发性有机物原料的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_3a96df763123_33 (e : Evidence) (i : Position) :
    review check_3a96df763123_33 e i = .listed ↔
    e.applies check_3a96df763123_33 i (words check_3a96df763123_33 i) = .yes ∧
    e.fact check_3a96df763123_33 i (words check_3a96df763123_33 i) = .yes :=
  positive_iff check_3a96df763123_33 e i
example : tests check_3a96df763123_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三十五条（节选）　用人单位在招录（聘）过程中，除国家另有规定外，不得实施下列行为：（一）限定为男性或者规定男性优先；（二）除个人基本信息外，进一步询问或者调查女性求职者的婚育情况；
按引导语核对前两项的归属
-/
def check_4a21d4f72ac0_35 : Rule :=
  ⟨"用人单位在招录（聘）过程中，除国家另有规定外，不得实施下列行为", .member, "限定为男性或者规定男性优先", "除个人基本信息外，进一步询问或者调查女性求职者的婚育情况"⟩
theorem rule_4a21d4f72ac0_35 (e : Evidence) (i : Position) :
    review check_4a21d4f72ac0_35 e i = .listed ↔
    e.applies check_4a21d4f72ac0_35 i (words check_4a21d4f72ac0_35 i) = .yes ∧
    e.fact check_4a21d4f72ac0_35 i (words check_4a21d4f72ac0_35 i) = .yes :=
  positive_iff check_4a21d4f72ac0_35 e i
example : tests check_4a21d4f72ac0_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第十四条（节选）　县级以上人民政府教育、人力资源社会保障和其他有关部门负责所管理学校的下列安全工作：（一）建立健全学校安全风险防控制度，制定学校安全事故应急预案，处置学校安全事故；（二）组织对学校安全状况进行评估，指导学校根据评估结果改善安全环境；
按引导语核对前两项的归属
-/
def check_a9a199b748f7_14 : Rule :=
  ⟨"县级以上人民政府教育、人力资源社会保障和其他有关部门负责所管理学校的下列安全工作", .member, "建立健全学校安全风险防控制度，制定学校安全事故应急预案，处置学校安全事故", "组织对学校安全状况进行评估，指导学校根据评估结果改善安全环境"⟩
theorem rule_a9a199b748f7_14 (e : Evidence) (i : Position) :
    review check_a9a199b748f7_14 e i = .listed ↔
    e.applies check_a9a199b748f7_14 i (words check_a9a199b748f7_14 i) = .yes ∧
    e.fact check_a9a199b748f7_14 i (words check_a9a199b748f7_14 i) = .yes :=
  positive_iff check_a9a199b748f7_14 e i
example : tests check_a9a199b748f7_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第十五条（节选）　县级以上人民政府公安机关负责学校安全下列工作：（一）指导学校建立健全安全管理制度和安全应急机制，强化警校合作；（二）指导学校做好内部安全保卫工作；
按引导语核对前两项的归属
-/
def check_a9a199b748f7_15 : Rule :=
  ⟨"县级以上人民政府公安机关负责学校安全下列工作", .member, "指导学校建立健全安全管理制度和安全应急机制，强化警校合作", "指导学校做好内部安全保卫工作"⟩
theorem rule_a9a199b748f7_15 (e : Evidence) (i : Position) :
    review check_a9a199b748f7_15 e i = .listed ↔
    e.applies check_a9a199b748f7_15 i (words check_a9a199b748f7_15 i) = .yes ∧
    e.fact check_a9a199b748f7_15 i (words check_a9a199b748f7_15 i) = .yes :=
  positive_iff check_a9a199b748f7_15 e i
example : tests check_a9a199b748f7_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十五条（节选）　违反本条例规定，县级以上人民政府教育、人力资源社会保障等部门及其工作人员有下列行为之一的，由本级人民政府或者上级主管部门责令限期改正，逾期不改正的，予以通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未建立学校安全风险防控制度，未制定学校安全事故应急预案，或者未处置学校安全事故的；（二）未组织学校安全状况评估，或者未指导学校根据评估结果改善安全环境的；
按引导语核对前两项的归属
-/
def check_a9a199b748f7_55 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府教育、人力资源社会保障等部门及其工作人员有下列行为之一的，由本级人民政府或者上级主管部门责令限期改正，逾期不改正的，予以通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未建立学校安全风险防控制度，未制定学校安全事故应急预案，或者未处置学校安全事故的", "未组织学校安全状况评估，或者未指导学校根据评估结果改善安全环境的"⟩
theorem rule_a9a199b748f7_55 (e : Evidence) (i : Position) :
    review check_a9a199b748f7_55 e i = .listed ↔
    e.applies check_a9a199b748f7_55 i (words check_a9a199b748f7_55 i) = .yes ∧
    e.fact check_a9a199b748f7_55 i (words check_a9a199b748f7_55 i) = .yes :=
  positive_iff check_a9a199b748f7_55 e i
example : tests check_a9a199b748f7_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十三条（节选）　对下列生产经营单位应当进行重点检查：（一）高危生产经营单位；（二）宾馆、饭店、商场、娱乐场所、旅游景区等人员密集场所经营单位；
按引导语核对前两项的归属
-/
def check_f2944509df6c_43 : Rule :=
  ⟨"对下列生产经营单位应当进行重点检查", .member, "高危生产经营单位", "宾馆、饭店、商场、娱乐场所、旅游景区等人员密集场所经营单位"⟩
theorem rule_f2944509df6c_43 (e : Evidence) (i : Position) :
    review check_f2944509df6c_43 e i = .listed ↔
    e.applies check_f2944509df6c_43 i (words check_f2944509df6c_43 i) = .yes ∧
    e.fact check_f2944509df6c_43 i (words check_f2944509df6c_43 i) = .yes :=
  positive_iff check_f2944509df6c_43 e i
example : tests check_f2944509df6c_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第七十三条（节选）　生产经营单位的主要负责人违反本条例第十七条第三项、第四项、第五项规定，导致发生生产安全事故的，依法给予撤职处分，由应急管理部门依照下列规定处以罚款；构成犯罪的，依法追究刑事责任:（一）发生一般事故的，处上一年年收入百分之四十的罚款；（二）发生较大事故的，处上一年年收入百分之六十的罚款；
按引导语核对前两项的归属
-/
def check_f2944509df6c_73 : Rule :=
  ⟨"生产经营单位的主要负责人违反本条例第十七条第三项、第四项、第五项规定，导致发生生产安全事故的，依法给予撤职处分，由应急管理部门依照下列规定处以罚款；构成犯罪的，依法追究刑事责任", .member, "发生一般事故的，处上一年年收入百分之四十的罚款", "发生较大事故的，处上一年年收入百分之六十的罚款"⟩
theorem rule_f2944509df6c_73 (e : Evidence) (i : Position) :
    review check_f2944509df6c_73 e i = .listed ↔
    e.applies check_f2944509df6c_73 i (words check_f2944509df6c_73 i) = .yes ∧
    e.fact check_f2944509df6c_73 i (words check_f2944509df6c_73 i) = .yes :=
  positive_iff check_f2944509df6c_73 e i
example : tests check_f2944509df6c_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第八条（节选）　除法律、法规和规章另有规定外，社会公共用字不得使用下列汉字：（一）已简化的繁体字；（二）已淘汰的异体字和旧字形；
按引导语核对前两项的归属
-/
def check_2bb3173de388_8 : Rule :=
  ⟨"除法律、法规和规章另有规定外，社会公共用字不得使用下列汉字", .member, "已简化的繁体字", "已淘汰的异体字和旧字形"⟩
theorem rule_2bb3173de388_8 (e : Evidence) (i : Position) :
    review check_2bb3173de388_8 e i = .listed ↔
    e.applies check_2bb3173de388_8 i (words check_2bb3173de388_8 i) = .yes ∧
    e.fact check_2bb3173de388_8 i (words check_2bb3173de388_8 i) = .yes :=
  positive_iff check_2bb3173de388_8 e i
example : tests check_2bb3173de388_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十四条（节选）　非农业建设经批准占用耕地的，必须按下列规定开垦、整理与所占耕地数量和质量相当的耕地：（一）在土地利用总体规划确定的城市建设用地规模范围内，为实施城市规划占用耕地的，由市、县人民政府负责开垦；（二）在土地利用总体规划确定的村庄和集镇建设用地规模范围内，为实施村庄、集镇规划占用耕地的，由乡（镇）人民政府组织用地村民委员会或者农村集体经济组织、或者建设单位负责开垦、整理；
按引导语核对前两项的归属
-/
def check_feb9c044a4c4_14 : Rule :=
  ⟨"非农业建设经批准占用耕地的，必须按下列规定开垦、整理与所占耕地数量和质量相当的耕地", .member, "在土地利用总体规划确定的城市建设用地规模范围内，为实施城市规划占用耕地的，由市、县人民政府负责开垦", "在土地利用总体规划确定的村庄和集镇建设用地规模范围内，为实施村庄、集镇规划占用耕地的，由乡（镇）人民政府组织用地村民委员会或者农村集体经济组织、或者建设单位负责开垦、整理"⟩
theorem rule_feb9c044a4c4_14 (e : Evidence) (i : Position) :
    review check_feb9c044a4c4_14 e i = .listed ↔
    e.applies check_feb9c044a4c4_14 i (words check_feb9c044a4c4_14 i) = .yes ∧
    e.fact check_feb9c044a4c4_14 i (words check_feb9c044a4c4_14 i) = .yes :=
  positive_iff check_feb9c044a4c4_14 e i
example : tests check_feb9c044a4c4_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十六条（节选）　征用土地的安置补助费按下列标准执行：（一）征用耕地，其安置补助费按照需要安置的农业人口数计算。需要安置的农业人口数，按照被征用的耕地数量除以征地前被征用单位平均每人占有耕地的数量计算。每一个需要安置的农业人口的安置补助费标准为该耕地被征用前三年平均年产值的六倍。但是，每公顷被征用耕地的安置补助费最高不得超过被征用前三年平均年产值的十五倍；（二）征用林地、牧草地、苇塘、水面以及农民集体所有的建设用地，每一个需要安置的农业人口的安置补助费标准为邻近一般耕地前三年平均年产值的四倍。
按引导语核对前两项的归属
-/
def check_feb9c044a4c4_26 : Rule :=
  ⟨"征用土地的安置补助费按下列标准执行", .member, "征用耕地，其安置补助费按照需要安置的农业人口数计算。需要安置的农业人口数，按照被征用的耕地数量除以征地前被征用单位平均每人占有耕地的数量计算。每一个需要安置的农业人口的安置补助费标准为该耕地被征用前三年平均年产值的六倍。但是，每公顷被征用耕地的安置补助费最高不得超过被征用前三年平均年产值的十五倍", "征用林地、牧草地、苇塘、水面以及农民集体所有的建设用地，每一个需要安置的农业人口的安置补助费标准为邻近一般耕地前三年平均年产值的四倍"⟩
theorem rule_feb9c044a4c4_26 (e : Evidence) (i : Position) :
    review check_feb9c044a4c4_26 e i = .listed ↔
    e.applies check_feb9c044a4c4_26 i (words check_feb9c044a4c4_26 i) = .yes ∧
    e.fact check_feb9c044a4c4_26 i (words check_feb9c044a4c4_26 i) = .yes :=
  positive_iff check_feb9c044a4c4_26 e i
example : tests check_feb9c044a4c4_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十三条（节选）　对下列单位和个人，由当地人民政府和红十字会给予表彰和奖励：（一）无偿献血累计两千毫升以上的个人；（二）无偿献血宣传、教育及执法工作成绩显著的单位和个人；
按引导语核对前两项的归属
-/
def check_0a7041358959_23 : Rule :=
  ⟨"对下列单位和个人，由当地人民政府和红十字会给予表彰和奖励", .member, "无偿献血累计两千毫升以上的个人", "无偿献血宣传、教育及执法工作成绩显著的单位和个人"⟩
theorem rule_0a7041358959_23 (e : Evidence) (i : Position) :
    review check_0a7041358959_23 e i = .listed ↔
    e.applies check_0a7041358959_23 i (words check_0a7041358959_23 i) = .yes ∧
    e.fact check_0a7041358959_23 i (words check_0a7041358959_23 i) = .yes :=
  positive_iff check_0a7041358959_23 e i
example : tests check_0a7041358959_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十八条（节选）　矿山企业必须建立、健全以下安全生产责任制度：（一）各级领导和业务部门的安全生产责任制；（二）生产岗位安全生产责任制；
按引导语核对前两项的归属
-/
def check_79f283f17670_18 : Rule :=
  ⟨"矿山企业必须建立、健全以下安全生产责任制度", .member, "各级领导和业务部门的安全生产责任制", "生产岗位安全生产责任制"⟩
theorem rule_79f283f17670_18 (e : Evidence) (i : Position) :
    review check_79f283f17670_18 e i = .listed ↔
    e.applies check_79f283f17670_18 i (words check_79f283f17670_18 i) = .yes ∧
    e.fact check_79f283f17670_18 i (words check_79f283f17670_18 i) = .yes :=
  positive_iff check_79f283f17670_18 e i
example : tests check_79f283f17670_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十八条（节选）　对有下列事迹之一的单位和个人，由劳动行政主管部门会同管理矿山企业的主管部门给予奖励：（一）安全生产成绩突出的；（二）改善劳动条件效果显著的；
按引导语核对前两项的归属
-/
def check_79f283f17670_28 : Rule :=
  ⟨"对有下列事迹之一的单位和个人，由劳动行政主管部门会同管理矿山企业的主管部门给予奖励", .member, "安全生产成绩突出的", "改善劳动条件效果显著的"⟩
theorem rule_79f283f17670_28 (e : Evidence) (i : Position) :
    review check_79f283f17670_28 e i = .listed ↔
    e.applies check_79f283f17670_28 i (words check_79f283f17670_28 i) = .yes ∧
    e.fact check_79f283f17670_28 i (words check_79f283f17670_28 i) = .yes :=
  positive_iff check_79f283f17670_28 e i
example : tests check_79f283f17670_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当针对不同年龄阶段未成年人的身心发展特点，以下列内容为指引，开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀；（二）教育未成年人崇德向善、尊老爱幼、热爱家庭、团结互助、诚信友爱、遵纪守法、自觉遵守公共秩序，培养其良好社会公德、家庭美德、个人品德意识和法治意识，树立正确的荣辱观，增强社会责任感和家庭责任感；
按引导语核对前两项的归属
-/
def check_472da91e071c_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当针对不同年龄阶段未成年人的身心发展特点，以下列内容为指引，开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一的观念，铸牢中华民族共同体意识，培养家国情怀", "教育未成年人崇德向善、尊老爱幼、热爱家庭、团结互助、诚信友爱、遵纪守法、自觉遵守公共秩序，培养其良好社会公德、家庭美德、个人品德意识和法治意识，树立正确的荣辱观，增强社会责任感和家庭责任感"⟩
theorem rule_472da91e071c_14 (e : Evidence) (i : Position) :
    review check_472da91e071c_14 e i = .listed ↔
    e.applies check_472da91e071c_14 i (words check_472da91e071c_14 i) = .yes ∧
    e.fact check_472da91e071c_14 i (words check_472da91e071c_14 i) = .yes :=
  positive_iff check_472da91e071c_14 e i
example : tests check_472da91e071c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十五条（节选）　未成年人的父母或者其他监护人实施家庭教育，应当关注未成年人的生理、心理、智力发展状况，尊重其参与相关家庭事务和发表意见的权利，合理运用以下方式方法：（一）亲自养育，加强亲子有效陪伴；（二）共同参与，发挥父母双方的作用；
按引导语核对前两项的归属
-/
def check_472da91e071c_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人实施家庭教育，应当关注未成年人的生理、心理、智力发展状况，尊重其参与相关家庭事务和发表意见的权利，合理运用以下方式方法", .member, "亲自养育，加强亲子有效陪伴", "共同参与，发挥父母双方的作用"⟩
theorem rule_472da91e071c_15 (e : Evidence) (i : Position) :
    review check_472da91e071c_15 e i = .listed ↔
    e.applies check_472da91e071c_15 i (words check_472da91e071c_15 i) = .yes ∧
    e.fact check_472da91e071c_15 i (words check_472da91e071c_15 i) = .yes :=
  positive_iff check_472da91e071c_15 e i
example : tests check_472da91e071c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六十四条（节选）　县级以上人民政府民政部门对涉嫌违反本条例规定的慈善组织，有权采取下列措施：（一）对慈善组织的住所和慈善活动发生地进行现场检查；（二）要求慈善组织作出说明，查阅、复制有关资料；
按引导语核对前两项的归属
-/
def check_5f75e283cdf8_64 : Rule :=
  ⟨"县级以上人民政府民政部门对涉嫌违反本条例规定的慈善组织，有权采取下列措施", .member, "对慈善组织的住所和慈善活动发生地进行现场检查", "要求慈善组织作出说明，查阅、复制有关资料"⟩
theorem rule_5f75e283cdf8_64 (e : Evidence) (i : Position) :
    review check_5f75e283cdf8_64 e i = .listed ↔
    e.applies check_5f75e283cdf8_64 i (words check_5f75e283cdf8_64 i) = .yes ∧
    e.fact check_5f75e283cdf8_64 i (words check_5f75e283cdf8_64 i) = .yes :=
  positive_iff check_5f75e283cdf8_64 e i
example : tests check_5f75e283cdf8_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第六十四条（节选）　违反本条例规定，医疗卫生机构、残疾人康复机构及其工作人员有下列行为之一的，由县级以上人民政府有关部门按照各自职责责令改正，给予警告；情节严重的，责令暂停相关执业活动，依法对负有责任的领导人员和直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照有关法律法规和标准规范开展服务的；（二）专业技术人员未依法取得执业资格或者未经岗前培训的；
按引导语核对前两项的归属
-/
def check_3fb46c567450_64 : Rule :=
  ⟨"违反本条例规定，医疗卫生机构、残疾人康复机构及其工作人员有下列行为之一的，由县级以上人民政府有关部门按照各自职责责令改正，给予警告；情节严重的，责令暂停相关执业活动，依法对负有责任的领导人员和直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照有关法律法规和标准规范开展服务的", "专业技术人员未依法取得执业资格或者未经岗前培训的"⟩
theorem rule_3fb46c567450_64 (e : Evidence) (i : Position) :
    review check_3fb46c567450_64 e i = .listed ↔
    e.applies check_3fb46c567450_64 i (words check_3fb46c567450_64 i) = .yes ∧
    e.fact check_3fb46c567450_64 i (words check_3fb46c567450_64 i) = .yes :=
  positive_iff check_3fb46c567450_64 e i
example : tests check_3fb46c567450_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第七条（节选）　下列气象设施和气象探测环境应当予以保护：（一）国家基准气候站、国家基本气象站、国家一般气象站、区域气象观测站等地面气象观测站的气象设施和气象探测环境；（二）高空气象探测站、天气雷达站、气象卫星接收站等气象台站的气象设施和气象探测环境；
按引导语核对前两项的归属
-/
def check_ccd185ade6df_7 : Rule :=
  ⟨"下列气象设施和气象探测环境应当予以保护", .member, "国家基准气候站、国家基本气象站、国家一般气象站、区域气象观测站等地面气象观测站的气象设施和气象探测环境", "高空气象探测站、天气雷达站、气象卫星接收站等气象台站的气象设施和气象探测环境"⟩
theorem rule_ccd185ade6df_7 (e : Evidence) (i : Position) :
    review check_ccd185ade6df_7 e i = .listed ↔
    e.applies check_ccd185ade6df_7 i (words check_ccd185ade6df_7 i) = .yes ∧
    e.fact check_ccd185ade6df_7 i (words check_ccd185ade6df_7 i) = .yes :=
  positive_iff check_ccd185ade6df_7 e i
example : tests check_ccd185ade6df_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十七条（节选）　在通航水域内使用载客十二人以下的客运船舶从事经营性运输的，应当符合下列条件，并经县级以上交通运输主管部门批准：（一）具备企业法人资格；（二）船舶经依法登记、检验且总运力达到二十客位以上；
按引导语核对前两项的归属
-/
def check_be691cf34257_27 : Rule :=
  ⟨"在通航水域内使用载客十二人以下的客运船舶从事经营性运输的，应当符合下列条件，并经县级以上交通运输主管部门批准", .member, "具备企业法人资格", "船舶经依法登记、检验且总运力达到二十客位以上"⟩
theorem rule_be691cf34257_27 (e : Evidence) (i : Position) :
    review check_be691cf34257_27 e i = .listed ↔
    e.applies check_be691cf34257_27 i (words check_be691cf34257_27 i) = .yes ∧
    e.fact check_be691cf34257_27 i (words check_be691cf34257_27 i) = .yes :=
  positive_iff check_be691cf34257_27 e i
example : tests check_be691cf34257_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十八条（节选）　在通航水域内使用浮桥从事经营性运输的，应当符合下列条件，并经县级以上交通运输主管部门批准：（一）具备企业法人资格；（二）浮桥承压舟、推船经依法登记、检验；
按引导语核对前两项义务
-/
def check_be691cf34257_28 : Rule :=
  ⟨"在通航水域内使用浮桥从事经营性运输的，应当符合下列条件，并经县级以上交通运输主管部门批准", .must, "具备企业法人资格", "浮桥承压舟、推船经依法登记、检验"⟩
theorem rule_be691cf34257_28 (e : Evidence) (i : Position) :
    review check_be691cf34257_28 e i = .fulfilled ↔
    e.applies check_be691cf34257_28 i (words check_be691cf34257_28 i) = .yes ∧
    e.fact check_be691cf34257_28 i (words check_be691cf34257_28 i) = .yes :=
  positive_iff check_be691cf34257_28 e i
example : tests check_be691cf34257_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第十条（节选）　下列人员申领出海边防证件，公安边防机关不予办理：（一）未满十六周岁的；（二）是刑事案件的被告人或者犯罪嫌疑人的；
按引导语核对前两项的归属
-/
def check_a3551adf0959_10 : Rule :=
  ⟨"下列人员申领出海边防证件，公安边防机关不予办理", .member, "未满十六周岁的", "是刑事案件的被告人或者犯罪嫌疑人的"⟩
theorem rule_a3551adf0959_10 (e : Evidence) (i : Position) :
    review check_a3551adf0959_10 e i = .listed ↔
    e.applies check_a3551adf0959_10 i (words check_a3551adf0959_10 i) = .yes ∧
    e.fact check_a3551adf0959_10 i (words check_a3551adf0959_10 i) = .yes :=
  positive_iff check_a3551adf0959_10 e i
example : tests check_a3551adf0959_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十八条（节选）　有下列情况之一的，不得批准使用海域：（一）不符合海洋功能区划和海域使用规划的；（二）破坏海域资源、环境、自然景观和生态平衡的；
按引导语核对前两项禁止事项
-/
def check_26f07fd0c6c7_18 : Rule :=
  ⟨"有下列情况之一的，不得批准使用海域", .ban, "不符合海洋功能区划和海域使用规划的", "破坏海域资源、环境、自然景观和生态平衡的"⟩
theorem rule_26f07fd0c6c7_18 (e : Evidence) (i : Position) :
    review check_26f07fd0c6c7_18 e i = .prohibited ↔
    e.applies check_26f07fd0c6c7_18 i (words check_26f07fd0c6c7_18 i) = .yes ∧
    e.fact check_26f07fd0c6c7_18 i (words check_26f07fd0c6c7_18 i) = .yes :=
  positive_iff check_26f07fd0c6c7_18 e i
example : tests check_26f07fd0c6c7_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三十七条（节选）　违反本条例规定，有下列情形之一的，其批准文件无效，收回非法使用的海域；对直接负责的主管人员和其他直接责任人员，依法给予行政处分；给他人造成损失的，应当依法予以赔偿：（一）无权或超越权限批准使用海域的；（二）不按海洋功能区划批准使用海域的；
按引导语核对前两项的归属
-/
def check_26f07fd0c6c7_37 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，其批准文件无效，收回非法使用的海域；对直接负责的主管人员和其他直接责任人员，依法给予行政处分；给他人造成损失的，应当依法予以赔偿", .member, "无权或超越权限批准使用海域的", "不按海洋功能区划批准使用海域的"⟩
theorem rule_26f07fd0c6c7_37 (e : Evidence) (i : Position) :
    review check_26f07fd0c6c7_37 e i = .listed ↔
    e.applies check_26f07fd0c6c7_37 i (words check_26f07fd0c6c7_37 i) = .yes ∧
    e.fact check_26f07fd0c6c7_37 i (words check_26f07fd0c6c7_37 i) = .yes :=
  positive_iff check_26f07fd0c6c7_37 e i
example : tests check_26f07fd0c6c7_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十四条（节选）　县级以上人民政府消防救援机构在火灾调查中发现下列情形，按照有关规定移送公安机关进行调查处理：（一）有放火嫌疑的火灾；（二）因道路交通事故引发的机动车火灾；
按引导语核对前两项的归属
-/
def check_ca9dd422bfcd_64 : Rule :=
  ⟨"县级以上人民政府消防救援机构在火灾调查中发现下列情形，按照有关规定移送公安机关进行调查处理", .member, "有放火嫌疑的火灾", "因道路交通事故引发的机动车火灾"⟩
theorem rule_ca9dd422bfcd_64 (e : Evidence) (i : Position) :
    review check_ca9dd422bfcd_64 e i = .listed ↔
    e.applies check_ca9dd422bfcd_64 i (words check_ca9dd422bfcd_64 i) = .yes ∧
    e.fact check_ca9dd422bfcd_64 i (words check_ca9dd422bfcd_64 i) = .yes :=
  positive_iff check_ca9dd422bfcd_64 e i
example : tests check_ca9dd422bfcd_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第四十五条（节选）　本条例下列用语的含义是：（一）燃气，是指燃气经营企业向燃气用户供应的、作为燃料使用并符合一定要求的天然气（含煤层气）、液化石油气和人工煤气等气体燃料。（二）燃气工程，是指燃气设施和燃气供应站点的新建、改建、扩建工程。
按引导语核对前两项的归属
-/
def check_ed4cfe40233d_45 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "燃气，是指燃气经营企业向燃气用户供应的、作为燃料使用并符合一定要求的天然气（含煤层气）、液化石油气和人工煤气等气体燃料", "燃气工程，是指燃气设施和燃气供应站点的新建、改建、扩建工程"⟩
theorem rule_ed4cfe40233d_45 (e : Evidence) (i : Position) :
    review check_ed4cfe40233d_45 e i = .listed ↔
    e.applies check_ed4cfe40233d_45 i (words check_ed4cfe40233d_45 i) = .yes ∧
    e.fact check_ed4cfe40233d_45 i (words check_ed4cfe40233d_45 i) = .yes :=
  positive_iff check_ed4cfe40233d_45 e i
example : tests check_ed4cfe40233d_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二十二条（节选）　在爱国卫生活动中取得下列成绩之一的单位和个人，由各级人民政府、爱国卫生运动委员会或者有关部门给予表彰和奖励：（一）爱国卫生工作成绩显著的；（二）爱国卫生科学研究贡献突出的；
按引导语核对前两项的归属
-/
def check_ed99be269c28_22 : Rule :=
  ⟨"在爱国卫生活动中取得下列成绩之一的单位和个人，由各级人民政府、爱国卫生运动委员会或者有关部门给予表彰和奖励", .member, "爱国卫生工作成绩显著的", "爱国卫生科学研究贡献突出的"⟩
theorem rule_ed99be269c28_22 (e : Evidence) (i : Position) :
    review check_ed99be269c28_22 e i = .listed ↔
    e.applies check_ed99be269c28_22 i (words check_ed99be269c28_22 i) = .yes ∧
    e.fact check_ed99be269c28_22 i (words check_ed99be269c28_22 i) = .yes :=
  positive_iff check_ed99be269c28_22 e i
example : tests check_ed99be269c28_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十条（节选）　物业服务人应当提示业主或者物业使用人在装饰装修住宅时注意下列事项：（一）允许施工的时间；（二）废弃物的清运与处置；
按引导语核对前两项的归属
-/
def check_4a45af942e52_40 : Rule :=
  ⟨"物业服务人应当提示业主或者物业使用人在装饰装修住宅时注意下列事项", .member, "允许施工的时间", "废弃物的清运与处置"⟩
theorem rule_4a45af942e52_40 (e : Evidence) (i : Position) :
    review check_4a45af942e52_40 e i = .listed ↔
    e.applies check_4a45af942e52_40 i (words check_4a45af942e52_40 i) = .yes ∧
    e.fact check_4a45af942e52_40 i (words check_4a45af942e52_40 i) = .yes :=
  positive_iff check_4a45af942e52_40 e i
example : tests check_4a45af942e52_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十六条（节选）　物业服务内容主要包括下列事项：（一）物业共用部位及共用设施设备的使用、管理和维护；（二）公共绿化的维护；
按引导语核对前两项的归属
-/
def check_4a45af942e52_56 : Rule :=
  ⟨"物业服务内容主要包括下列事项", .member, "物业共用部位及共用设施设备的使用、管理和维护", "公共绿化的维护"⟩
theorem rule_4a45af942e52_56 (e : Evidence) (i : Position) :
    review check_4a45af942e52_56 e i = .listed ↔
    e.applies check_4a45af942e52_56 i (words check_4a45af942e52_56 i) = .yes ∧
    e.fact check_4a45af942e52_56 i (words check_4a45af942e52_56 i) = .yes :=
  positive_iff check_4a45af942e52_56 e i
example : tests check_4a45af942e52_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第五十七条（节选）　学前教育机构、各级各类学校、其他教育机构及其工作人员违反本条例规定，有下列情形之一的，由其主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）拒绝招收符合法律、法规规定条件的特殊需要儿童、青少年入学的；（二）歧视、侮辱、体罚特殊需要儿童、青少年，或者放任对特殊需要儿童、青少年的歧视言行，对特殊需要儿童、青少年造成身心伤害的；
按引导语核对前两项的归属
-/
def check_8055cd1bac91_57 : Rule :=
  ⟨"学前教育机构、各级各类学校、其他教育机构及其工作人员违反本条例规定，有下列情形之一的，由其主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "拒绝招收符合法律、法规规定条件的特殊需要儿童、青少年入学的", "歧视、侮辱、体罚特殊需要儿童、青少年，或者放任对特殊需要儿童、青少年的歧视言行，对特殊需要儿童、青少年造成身心伤害的"⟩
theorem rule_8055cd1bac91_57 (e : Evidence) (i : Position) :
    review check_8055cd1bac91_57 e i = .listed ↔
    e.applies check_8055cd1bac91_57 i (words check_8055cd1bac91_57 i) = .yes ∧
    e.fact check_8055cd1bac91_57 i (words check_8055cd1bac91_57 i) = .yes :=
  positive_iff check_8055cd1bac91_57 e i
example : tests check_8055cd1bac91_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二十七条（节选）　禁止下列危害管道安全的行为：（一）擅自开启或者关闭管道阀门；（二）采用移动、切割、打孔、砸撬或者拆卸等手段损坏管道；
按引导语核对前两项禁止事项
-/
def check_f8adb0b432aa_27 : Rule :=
  ⟨"禁止下列危害管道安全的行为", .ban, "擅自开启或者关闭管道阀门", "采用移动、切割、打孔、砸撬或者拆卸等手段损坏管道"⟩
theorem rule_f8adb0b432aa_27 (e : Evidence) (i : Position) :
    review check_f8adb0b432aa_27 e i = .prohibited ↔
    e.applies check_f8adb0b432aa_27 i (words check_f8adb0b432aa_27 i) = .yes ∧
    e.fact check_f8adb0b432aa_27 i (words check_f8adb0b432aa_27 i) = .yes :=
  positive_iff check_f8adb0b432aa_27 e i
example : tests check_f8adb0b432aa_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第十条（节选）　社会科学普及主要包括下列内容：（一）中国特色社会主义理论、社会主义核心价值观；（二）法律常识；
按引导语核对前两项的归属
-/
def check_43925676c8d7_10 : Rule :=
  ⟨"社会科学普及主要包括下列内容", .member, "中国特色社会主义理论、社会主义核心价值观", "法律常识"⟩
theorem rule_43925676c8d7_10 (e : Evidence) (i : Position) :
    review check_43925676c8d7_10 e i = .listed ↔
    e.applies check_43925676c8d7_10 i (words check_43925676c8d7_10 i) = .yes ∧
    e.fact check_43925676c8d7_10 i (words check_43925676c8d7_10 i) = .yes :=
  positive_iff check_43925676c8d7_10 e i
example : tests check_43925676c8d7_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十三条（节选）　审定通过的主要农作物品种、林木良种有下列情形之一的，经审定委员会审核确认后撤销审定，由省人民政府农业农村、林业主管部门发布公告，停止推广、销售:（一）在使用过程中出现不可克服的严重缺陷的；（二）种性严重退化或者失去生产利用价值的；
按引导语核对前两项的归属
-/
def check_d9e5e12fe0d8_23 : Rule :=
  ⟨"审定通过的主要农作物品种、林木良种有下列情形之一的，经审定委员会审核确认后撤销审定，由省人民政府农业农村、林业主管部门发布公告，停止推广、销售", .member, "在使用过程中出现不可克服的严重缺陷的", "种性严重退化或者失去生产利用价值的"⟩
theorem rule_d9e5e12fe0d8_23 (e : Evidence) (i : Position) :
    review check_d9e5e12fe0d8_23 e i = .listed ↔
    e.applies check_d9e5e12fe0d8_23 i (words check_d9e5e12fe0d8_23 i) = .yes ∧
    e.fact check_d9e5e12fe0d8_23 i (words check_d9e5e12fe0d8_23 i) = .yes :=
  positive_iff check_d9e5e12fe0d8_23 e i
example : tests check_d9e5e12fe0d8_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十二条（节选）　科学技术协会应当引导科学技术工作者践行社会主义核心价值观，培育科学文化，为科学技术工作者提供下列服务：（一）引导科学技术工作者弘扬爱国主义精神和科学家精神，恪守职业道德，遵守学术和伦理规范，反对、抵制和谴责学术不端行为；（二）开展科学技术工作者状况调查，客观反映科学技术工作者的意见建议，依法维护其合法权益；
按引导语核对前两项的归属
-/
def check_cdb8732df41e_12 : Rule :=
  ⟨"科学技术协会应当引导科学技术工作者践行社会主义核心价值观，培育科学文化，为科学技术工作者提供下列服务", .member, "引导科学技术工作者弘扬爱国主义精神和科学家精神，恪守职业道德，遵守学术和伦理规范，反对、抵制和谴责学术不端行为", "开展科学技术工作者状况调查，客观反映科学技术工作者的意见建议，依法维护其合法权益"⟩
theorem rule_cdb8732df41e_12 (e : Evidence) (i : Position) :
    review check_cdb8732df41e_12 e i = .listed ↔
    e.applies check_cdb8732df41e_12 i (words check_cdb8732df41e_12 i) = .yes ∧
    e.fact check_cdb8732df41e_12 i (words check_cdb8732df41e_12 i) = .yes :=
  positive_iff check_cdb8732df41e_12 e i
example : tests check_cdb8732df41e_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四十八条（节选）　县级以上人民政府应当建立精神卫生预防、医疗、康复服务体系，提供下列服务：（一）心理健康促进和精神障碍预防；（二）心理咨询；
按引导语核对前两项义务
-/
def check_2ea357cf28ea_48 : Rule :=
  ⟨"县级以上人民政府应当建立精神卫生预防、医疗、康复服务体系，提供下列服务", .must, "心理健康促进和精神障碍预防", "心理咨询"⟩
theorem rule_2ea357cf28ea_48 (e : Evidence) (i : Position) :
    review check_2ea357cf28ea_48 e i = .fulfilled ↔
    e.applies check_2ea357cf28ea_48 i (words check_2ea357cf28ea_48 i) = .yes ∧
    e.fact check_2ea357cf28ea_48 i (words check_2ea357cf28ea_48 i) = .yes :=
  positive_iff check_2ea357cf28ea_48 e i
example : tests check_2ea357cf28ea_48 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第二十一条（节选）　红十字会财产的主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_4a2b9f1a077d_21 : Rule :=
  ⟨"红十字会财产的主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_4a2b9f1a077d_21 (e : Evidence) (i : Position) :
    review check_4a2b9f1a077d_21 e i = .listed ↔
    e.applies check_4a2b9f1a077d_21 i (words check_4a2b9f1a077d_21 i) = .yes ∧
    e.fact check_4a2b9f1a077d_21 i (words check_4a2b9f1a077d_21 i) = .yes :=
  positive_iff check_4a2b9f1a077d_21 e i
example : tests check_4a2b9f1a077d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十五条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任:（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_4a2b9f1a077d_45 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_4a2b9f1a077d_45 (e : Evidence) (i : Position) :
    review check_4a2b9f1a077d_45 e i = .listed ↔
    e.applies check_4a2b9f1a077d_45 i (words check_4a2b9f1a077d_45 i) = .yes ∧
    e.fact check_4a2b9f1a077d_45 i (words check_4a2b9f1a077d_45 i) = .yes :=
  positive_iff check_4a2b9f1a077d_45 e i
example : tests check_4a2b9f1a077d_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四十二条（节选）　违反本条例，有下列行为之一的，由有关部门责令改正；构成违反治安管理行为的，依法予以处罚；构成犯罪的，依法追究刑事责任：（一）拒绝提供或者不如实提供见义勇为证明材料的；（二）诬告见义勇为人员的；
按引导语核对前两项的归属
-/
def check_0e08a8f891a9_42 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由有关部门责令改正；构成违反治安管理行为的，依法予以处罚；构成犯罪的，依法追究刑事责任", .member, "拒绝提供或者不如实提供见义勇为证明材料的", "诬告见义勇为人员的"⟩
theorem rule_0e08a8f891a9_42 (e : Evidence) (i : Position) :
    review check_0e08a8f891a9_42 e i = .listed ↔
    e.applies check_0e08a8f891a9_42 i (words check_0e08a8f891a9_42 i) = .yes ∧
    e.fact check_0e08a8f891a9_42 i (words check_0e08a8f891a9_42 i) = .yes :=
  positive_iff check_0e08a8f891a9_42 e i
example : tests check_0e08a8f891a9_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十八条（节选）　各级人民政府和退役军人工作主管部门以及其他有关部门、单位及其工作人员违反本条例规定，有下列情形之一的，责令改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定落实退役军人安置待遇和其他保障待遇的；（二）未按照规定做好退役军人人事档案接收、审核、转递、保管等工作的；
按引导语核对前两项的归属
-/
def check_264d51e8f2ad_58 : Rule :=
  ⟨"各级人民政府和退役军人工作主管部门以及其他有关部门、单位及其工作人员违反本条例规定，有下列情形之一的，责令改正，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定落实退役军人安置待遇和其他保障待遇的", "未按照规定做好退役军人人事档案接收、审核、转递、保管等工作的"⟩
theorem rule_264d51e8f2ad_58 (e : Evidence) (i : Position) :
    review check_264d51e8f2ad_58 e i = .listed ↔
    e.applies check_264d51e8f2ad_58 i (words check_264d51e8f2ad_58 i) = .yes ∧
    e.fact check_264d51e8f2ad_58 i (words check_264d51e8f2ad_58 i) = .yes :=
  positive_iff check_264d51e8f2ad_58 e i
example : tests check_264d51e8f2ad_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十五条（节选）　禁止从事下列污染环境的行为：（一）放养牛、羊等牲畜；（二）在非指定地点倾倒垃圾；
按引导语核对前两项禁止事项
-/
def check_14f0b1457cd0_35 : Rule :=
  ⟨"禁止从事下列污染环境的行为", .ban, "放养牛、羊等牲畜", "在非指定地点倾倒垃圾"⟩
theorem rule_14f0b1457cd0_35 (e : Evidence) (i : Position) :
    review check_14f0b1457cd0_35 e i = .prohibited ↔
    e.applies check_14f0b1457cd0_35 i (words check_14f0b1457cd0_35 i) = .yes ∧
    e.fact check_14f0b1457cd0_35 i (words check_14f0b1457cd0_35 i) = .yes :=
  positive_iff check_14f0b1457cd0_35 e i
example : tests check_14f0b1457cd0_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第三十二条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
按引导语核对前两项的归属
-/
def check_b9015641e74c_32 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取抗震加固措施", .member, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_b9015641e74c_32 (e : Evidence) (i : Position) :
    review check_b9015641e74c_32 e i = .listed ↔
    e.applies check_b9015641e74c_32 i (words check_b9015641e74c_32 i) = .yes ∧
    e.fact check_b9015641e74c_32 i (words check_b9015641e74c_32 i) = .yes :=
  positive_iff check_b9015641e74c_32 e i
example : tests check_b9015641e74c_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五十八条（节选）　县级以上人民政府及其地震、发展改革、住房城乡建设、国土资源、民政、公安、交通运输、铁路、水利、电力、通信等有关部门和单位应当对下列防震减灾工作进行专项监督检查：（一）防震减灾规划的编制与实施；（二）地震监测设施建设与地震观测环境保护；
按引导语核对前两项的归属
-/
def check_b9015641e74c_58 : Rule :=
  ⟨"县级以上人民政府及其地震、发展改革、住房城乡建设、国土资源、民政、公安、交通运输、铁路、水利、电力、通信等有关部门和单位应当对下列防震减灾工作进行专项监督检查", .member, "防震减灾规划的编制与实施", "地震监测设施建设与地震观测环境保护"⟩
theorem rule_b9015641e74c_58 (e : Evidence) (i : Position) :
    review check_b9015641e74c_58 e i = .listed ↔
    e.applies check_b9015641e74c_58 i (words check_b9015641e74c_58 i) = .yes ∧
    e.fact check_b9015641e74c_58 i (words check_b9015641e74c_58 i) = .yes :=
  positive_iff check_b9015641e74c_58 e i
example : tests check_b9015641e74c_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十八条（节选）　本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒；（二）多次旷课、逃学；
按引导语核对前两项的归属
-/
def check_0384efc776c0_28 : Rule :=
  ⟨"本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为", .member, "吸烟（含电子烟）、饮酒", "多次旷课、逃学"⟩
theorem rule_0384efc776c0_28 (e : Evidence) (i : Position) :
    review check_0384efc776c0_28 e i = .listed ↔
    e.applies check_0384efc776c0_28 i (words check_0384efc776c0_28 i) = .yes ∧
    e.fact check_0384efc776c0_28 i (words check_0384efc776c0_28 i) = .yes :=
  positive_iff check_0384efc776c0_28 e i
example : tests check_0384efc776c0_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十九条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐、演艺等活动；
按引导语核对前两项的归属
-/
def check_9e65b85b63f3_29 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准", .member, "设置、张贴商业广告", "举办大型游乐、演艺等活动"⟩
theorem rule_9e65b85b63f3_29 (e : Evidence) (i : Position) :
    review check_9e65b85b63f3_29 e i = .listed ↔
    e.applies check_9e65b85b63f3_29 i (words check_9e65b85b63f3_29 i) = .yes ∧
    e.fact check_9e65b85b63f3_29 i (words check_9e65b85b63f3_29 i) = .yes :=
  positive_iff check_9e65b85b63f3_29 e i
example : tests check_9e65b85b63f3_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第八条（节选）　食品小作坊、小餐饮和食品摊点从事生产经营，应当符合下列要求：（一）食品原料、食品添加剂符合食品安全标准和国家相关规定；（二）具有相应的防尘、防蝇、防鼠、防虫设备或者设施；
按引导语核对前两项义务
-/
def check_9ca261700e48_8 : Rule :=
  ⟨"食品小作坊、小餐饮和食品摊点从事生产经营，应当符合下列要求", .must, "食品原料、食品添加剂符合食品安全标准和国家相关规定", "具有相应的防尘、防蝇、防鼠、防虫设备或者设施"⟩
theorem rule_9ca261700e48_8 (e : Evidence) (i : Position) :
    review check_9ca261700e48_8 e i = .fulfilled ↔
    e.applies check_9ca261700e48_8 i (words check_9ca261700e48_8 i) = .yes ∧
    e.fact check_9ca261700e48_8 i (words check_9ca261700e48_8 i) = .yes :=
  positive_iff check_9ca261700e48_8 e i
example : tests check_9ca261700e48_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十条（节选）　在黄河河道管理范围内禁止从事下列活动：（一）修建围堤、隔堤、阻水渠道、阻水道路等建筑物、构筑物；（二）种植阻碍行洪的林木和高秆作物；
按引导语核对前两项禁止事项
-/
def check_538932b88f87_20 : Rule :=
  ⟨"在黄河河道管理范围内禁止从事下列活动", .ban, "修建围堤、隔堤、阻水渠道、阻水道路等建筑物、构筑物", "种植阻碍行洪的林木和高秆作物"⟩
theorem rule_538932b88f87_20 (e : Evidence) (i : Position) :
    review check_538932b88f87_20 e i = .prohibited ↔
    e.applies check_538932b88f87_20 i (words check_538932b88f87_20 i) = .yes ∧
    e.fact check_538932b88f87_20 i (words check_538932b88f87_20 i) = .yes :=
  positive_iff check_538932b88f87_20 e i
example : tests check_538932b88f87_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第四十条（节选）　违反本条例规定，有下列行为之一的单位和个人，由有关人民政府或者主管部门责令改正；对单位的直接负责的主管人员和其他责任人员依法给予处分；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：（一）指挥不当，措施不力，致使险情扩大或者造成重大损害的；（二）拒不执行或者拖延执行黄河防汛预案的；
按引导语核对前两项的归属
-/
def check_cf0311615987_40 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的单位和个人，由有关人民政府或者主管部门责令改正；对单位的直接负责的主管人员和其他责任人员依法给予处分；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任", .member, "指挥不当，措施不力，致使险情扩大或者造成重大损害的", "拒不执行或者拖延执行黄河防汛预案的"⟩
theorem rule_cf0311615987_40 (e : Evidence) (i : Position) :
    review check_cf0311615987_40 e i = .listed ↔
    e.applies check_cf0311615987_40 i (words check_cf0311615987_40 i) = .yes ∧
    e.fact check_cf0311615987_40 i (words check_cf0311615987_40 i) = .yes :=
  positive_iff check_cf0311615987_40 e i
example : tests check_cf0311615987_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十二条（节选）　在泰山风景名胜区内进行下列活动，应当经泰山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）在非主要景点设置、张贴商业广告；（二）举办大型游乐、演艺等活动；
按引导语核对前两项的归属
-/
def check_d05e811d8f05_12 : Rule :=
  ⟨"在泰山风景名胜区内进行下列活动，应当经泰山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准", .member, "在非主要景点设置、张贴商业广告", "举办大型游乐、演艺等活动"⟩
theorem rule_d05e811d8f05_12 (e : Evidence) (i : Position) :
    review check_d05e811d8f05_12 e i = .listed ↔
    e.applies check_d05e811d8f05_12 i (words check_d05e811d8f05_12 i) = .yes ∧
    e.fact check_d05e811d8f05_12 i (words check_d05e811d8f05_12 i) = .yes :=
  positive_iff check_d05e811d8f05_12 e i
example : tests check_d05e811d8f05_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
