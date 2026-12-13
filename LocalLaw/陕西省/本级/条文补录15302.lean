import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十四条（节选）　社会工作、公安、司法行政、人力资源和社会保障等部门，人民检察院、人民法院，以及共产主义青年团、妇女联合会等人民团体，应当根据预防未成年人犯罪工作需要，加强未成年人社会工作专业人才培养和志愿者队伍建设，为涉及未成年人的警务、检察、审判、执行等工作提供社会支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77f92a76a749_34 : Rule :=
  ⟨"社会工作、公安、司法行政、人力资源和社会保障等部门，人民检察院、人民法院，以及共产主义青年团、妇女联合会等人民团体，", "本分句依上下文确定的适用主体", "", "根据预防未成年人犯罪工作需要，加强未成年人社会工作专业人才培养和志愿者队伍建设，为涉及未成年人的警务、检察、审判、执行等工作提供社会支持", .duty⟩
theorem rule_77f92a76a749_34 (e : Evidence) :
    review check_77f92a76a749_34 e = outcome check_77f92a76a749_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_34.context = .yes ∧ e.party check_77f92a76a749_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_34.action = .yes ∧ qualification check_77f92a76a749_34 e = .yes :=
  review_iff check_77f92a76a749_34 e
example : tests check_77f92a76a749_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第四条（节选）　延安革命旧址保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持全面整体保护，统筹推进抢救性与预防性保护、革命旧址本体与周边环境保护相结合，确保革命旧址的历史真实性、风貌完整性和文化延续性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3a5f625d69f_4 : Rule :=
  ⟨"延安革命旧址保护工作", "延安革命旧址保护工作", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持全面整体保护，统筹推进抢救性与预防性保护、革命旧址本体与周边环境保护相结合，确保革命旧址的历史真实性、风貌完整性和文化延续性", .duty⟩
theorem rule_d3a5f625d69f_4 (e : Evidence) :
    review check_d3a5f625d69f_4 e = outcome check_d3a5f625d69f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3a5f625d69f_4.context = .yes ∧ e.party check_d3a5f625d69f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3a5f625d69f_4.action = .yes ∧ qualification check_d3a5f625d69f_4 e = .yes :=
  review_iff check_d3a5f625d69f_4 e
example : tests check_d3a5f625d69f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十六条（节选）　施工中发生安全事故，施工单位应当按国家有关规定报告住房和城乡建设、应急管理等有关部门处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e62a9b07b49_36 : Rule :=
  ⟨"施工中发生安全事故", "施工单位", "", "按国家有关规定报告住房和城乡建设、应急管理等有关部门处理", .duty⟩
theorem rule_7e62a9b07b49_36 (e : Evidence) :
    review check_7e62a9b07b49_36 e = outcome check_7e62a9b07b49_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e62a9b07b49_36.context = .yes ∧ e.party check_7e62a9b07b49_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e62a9b07b49_36.action = .yes ∧ qualification check_7e62a9b07b49_36 e = .yes :=
  review_iff check_7e62a9b07b49_36 e
example : tests check_7e62a9b07b49_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四十一条（节选）　出租施工设备、机具和周转材料时，出租方应当向承租方提供相应的生产许可证、产品合格证和检验合格证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_942a65b11222_41 : Rule :=
  ⟨"出租施工设备、机具和周转材料时，出租方", "本分句依上下文确定的适用主体", "", "向承租方提供相应的生产许可证、产品合格证和检验合格证明", .duty⟩
theorem rule_942a65b11222_41 (e : Evidence) :
    review check_942a65b11222_41 e = outcome check_942a65b11222_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_942a65b11222_41.context = .yes ∧ e.party check_942a65b11222_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_942a65b11222_41.action = .yes ∧ qualification check_942a65b11222_41 e = .yes :=
  review_iff check_942a65b11222_41 e
example : tests check_942a65b11222_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第五条（节选）　机关、团体、企业事业组织和乡（镇）人民政府、街道办事处，应当根据县（市、区）人民政府的安排和要求，办理本单位、本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb3d05b3392_5 : Rule :=
  ⟨"机关、团体、企业事业组织和乡（镇）人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "根据县（市、区）人民政府的安排和要求，办理本单位、本行政区域的征兵工作", .duty⟩
theorem rule_bdb3d05b3392_5 (e : Evidence) :
    review check_bdb3d05b3392_5 e = outcome check_bdb3d05b3392_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_5.context = .yes ∧ e.party check_bdb3d05b3392_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_5.action = .yes ∧ qualification check_bdb3d05b3392_5 e = .yes :=
  review_iff check_bdb3d05b3392_5 e
example : tests check_bdb3d05b3392_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十条（节选）　征兵宣传应当坚持思想政治引领，加强公民依法履行兵役义务的责任感、使命感，营造服役光荣的良好社会氛围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb3d05b3392_10 : Rule :=
  ⟨"征兵宣传", "本分句依上下文确定的适用主体", "", "坚持思想政治引领，加强公民依法履行兵役义务的责任感、使命感，营造服役光荣的良好社会氛围", .duty⟩
theorem rule_bdb3d05b3392_10 (e : Evidence) :
    review check_bdb3d05b3392_10 e = outcome check_bdb3d05b3392_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_10.context = .yes ∧ e.party check_bdb3d05b3392_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_10.action = .yes ∧ qualification check_bdb3d05b3392_10 e = .yes :=
  review_iff check_bdb3d05b3392_10 e
example : tests check_bdb3d05b3392_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十九条（节选）　县（市、区）人民政府征兵办公室应当根据征兵任务情况确定送检人数。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb3d05b3392_19 : Rule :=
  ⟨"县（市、区）人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "根据征兵任务情况确定送检人数", .duty⟩
theorem rule_bdb3d05b3392_19 (e : Evidence) :
    review check_bdb3d05b3392_19 e = outcome check_bdb3d05b3392_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_19.context = .yes ∧ e.party check_bdb3d05b3392_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_19.action = .yes ∧ qualification check_bdb3d05b3392_19 e = .yes :=
  review_iff check_bdb3d05b3392_19 e
example : tests check_bdb3d05b3392_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十二条（节选）　公安机关或者有关部门在征兵政治考核时，应当严格遵守国家有关规定，加强信息化筛查，核实相关情况，出具考核意见，形成考核结论。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb3d05b3392_22 : Rule :=
  ⟨"公安机关或者有关部门在征兵政治考核时，", "本分句依上下文确定的适用主体", "", "严格遵守国家有关规定，加强信息化筛查，核实相关情况，出具考核意见，形成考核结论", .duty⟩
theorem rule_bdb3d05b3392_22 (e : Evidence) :
    review check_bdb3d05b3392_22 e = outcome check_bdb3d05b3392_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_22.context = .yes ∧ e.party check_bdb3d05b3392_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_22.action = .yes ∧ qualification check_bdb3d05b3392_22 e = .yes :=
  review_iff check_bdb3d05b3392_22 e
example : tests check_bdb3d05b3392_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三十八条（节选）　市政公共设施从竣工验收之日起，除因安全隐患、公共利益需要以外，在安全使用期限内不得拆除、翻建；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d8e0b707c23_38 : Rule :=
  ⟨"市政公共设施从竣工验收之日起，除因安全隐患、公共利益需要以外，在安全使用期限内", "本分句依上下文确定的适用主体", "", "拆除、翻建", .ban⟩
theorem rule_3d8e0b707c23_38 (e : Evidence) :
    review check_3d8e0b707c23_38 e = outcome check_3d8e0b707c23_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d8e0b707c23_38.context = .yes ∧ e.party check_3d8e0b707c23_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d8e0b707c23_38.action = .yes ∧ qualification check_3d8e0b707c23_38 e = .yes :=
  review_iff check_3d8e0b707c23_38 e
example : tests check_3d8e0b707c23_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第二十七条（节选）　市场监督管理部门应当加强建筑和装饰装修材料生产环节、销售环节的监督管理，并依法对建筑和装饰装修产品实施监督抽查，查验经营者销售产品的检测报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66410aa3f088_27 : Rule :=
  ⟨"市场监督管理部门", "市场监督管理部门", "", "加强建筑和装饰装修材料生产环节、销售环节的监督管理，并依法对建筑和装饰装修产品实施监督抽查，查验经营者销售产品的检测报告", .duty⟩
theorem rule_66410aa3f088_27 (e : Evidence) :
    review check_66410aa3f088_27 e = outcome check_66410aa3f088_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_66410aa3f088_27.context = .yes ∧ e.party check_66410aa3f088_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66410aa3f088_27.action = .yes ∧ qualification check_66410aa3f088_27 e = .yes :=
  review_iff check_66410aa3f088_27 e
example : tests check_66410aa3f088_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第二十八条（节选）　进入作业区应当配备并使用相应的个人防护用品，严格按照作业规程操作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66410aa3f088_28 : Rule :=
  ⟨"进入作业区", "本分句依上下文确定的适用主体", "", "配备并使用相应的个人防护用品，严格按照作业规程操作", .duty⟩
theorem rule_66410aa3f088_28 (e : Evidence) :
    review check_66410aa3f088_28 e = outcome check_66410aa3f088_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_66410aa3f088_28.context = .yes ∧ e.party check_66410aa3f088_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66410aa3f088_28.action = .yes ∧ qualification check_66410aa3f088_28 e = .yes :=
  review_iff check_66410aa3f088_28 e
example : tests check_66410aa3f088_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三十条（节选）　直接从事放射工作的作业及管理人员按照国家和本省规定享受保健津贴、休假、休养等待遇，用人单位应当予以安排和保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66410aa3f088_30 : Rule :=
  ⟨"直接从事放射工作的作业及管理人员按照国家和本省规定享受保健津贴、休假、休养等待遇", "用人单位", "", "予以安排和保障", .duty⟩
theorem rule_66410aa3f088_30 (e : Evidence) :
    review check_66410aa3f088_30 e = outcome check_66410aa3f088_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_66410aa3f088_30.context = .yes ∧ e.party check_66410aa3f088_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66410aa3f088_30.action = .yes ∧ qualification check_66410aa3f088_30 e = .yes :=
  review_iff check_66410aa3f088_30 e
example : tests check_66410aa3f088_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第二十八条（节选）　对当地生产、生活可能产生重大影响的旅游景区项目建设应当举行听证会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_115f71d614de_28 : Rule :=
  ⟨"对当地生产、生活可能产生重大影响的旅游景区项目建设", "对当地生产、生活可能产生重大影响的旅游景区项目建设", "", "举行听证会", .duty⟩
theorem rule_115f71d614de_28 (e : Evidence) :
    review check_115f71d614de_28 e = outcome check_115f71d614de_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_115f71d614de_28.context = .yes ∧ e.party check_115f71d614de_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_115f71d614de_28.action = .yes ∧ qualification check_115f71d614de_28 e = .yes :=
  review_iff check_115f71d614de_28 e
example : tests check_115f71d614de_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六十六条（节选）　旅游景区应当设置地域界限、服务设施和游览导向等标识；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_115f71d614de_66 : Rule :=
  ⟨"旅游景区", "本分句依上下文确定的适用主体", "", "设置地域界限、服务设施和游览导向等标识", .duty⟩
theorem rule_115f71d614de_66 (e : Evidence) :
    review check_115f71d614de_66 e = outcome check_115f71d614de_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_115f71d614de_66.context = .yes ∧ e.party check_115f71d614de_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_115f71d614de_66.action = .yes ∧ qualification check_115f71d614de_66 e = .yes :=
  review_iff check_115f71d614de_66 e
example : tests check_115f71d614de_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六十八条（节选）　旅行社应当按照国家相关规定投保旅行社责任险，提示旅游者自愿投保人身意外伤害等保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_115f71d614de_68 : Rule :=
  ⟨"旅行社", "本分句依上下文确定的适用主体", "", "按照国家相关规定投保旅行社责任险，提示旅游者自愿投保人身意外伤害等保险", .duty⟩
theorem rule_115f71d614de_68 (e : Evidence) :
    review check_115f71d614de_68 e = outcome check_115f71d614de_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_115f71d614de_68.context = .yes ∧ e.party check_115f71d614de_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_115f71d614de_68.action = .yes ∧ qualification check_115f71d614de_68 e = .yes :=
  review_iff check_115f71d614de_68 e
example : tests check_115f71d614de_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第八条（节选）　村民选举委员会由主任和委员共五至九人组成，其中应当有妇女成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9aa1d2537adf_8 : Rule :=
  ⟨"村民选举委员会由主任和委员共五至九人组成，其中", "本分句依上下文确定的适用主体", "", "有妇女成员", .duty⟩
theorem rule_9aa1d2537adf_8 (e : Evidence) :
    review check_9aa1d2537adf_8 e = outcome check_9aa1d2537adf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9aa1d2537adf_8.context = .yes ∧ e.party check_9aa1d2537adf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9aa1d2537adf_8.action = .yes ∧ qualification check_9aa1d2537adf_8 e = .yes :=
  review_iff check_9aa1d2537adf_8 e
example : tests check_9aa1d2537adf_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第十一条（节选）　县级林业行政主管部门应当按照有关规定，将普查和专项调查结果上报所在地县级人民政府和上级林业行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c71534bd0c83_11 : Rule :=
  ⟨"县级林业行政主管部门", "县级林业行政主管部门", "", "按照有关规定，将普查和专项调查结果上报所在地县级人民政府和上级林业行政主管部门", .duty⟩
theorem rule_c71534bd0c83_11 (e : Evidence) :
    review check_c71534bd0c83_11 e = outcome check_c71534bd0c83_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_11.context = .yes ∧ e.party check_c71534bd0c83_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_11.action = .yes ∧ qualification check_c71534bd0c83_11 e = .yes :=
  review_iff check_c71534bd0c83_11 e
example : tests check_c71534bd0c83_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十八条（节选）　县级以上林业行政主管部门及其他相关部门应当按照应急预案，开展除治救灾工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c71534bd0c83_38 : Rule :=
  ⟨"县级以上林业行政主管部门及其他相关部门", "县级以上林业行政主管部门及其他相关部门", "", "按照应急预案，开展除治救灾工作", .duty⟩
theorem rule_c71534bd0c83_38 (e : Evidence) :
    review check_c71534bd0c83_38 e = outcome check_c71534bd0c83_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_38.context = .yes ∧ e.party check_c71534bd0c83_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_38.action = .yes ∧ qualification check_c71534bd0c83_38 e = .yes :=
  review_iff check_c71534bd0c83_38 e
example : tests check_c71534bd0c83_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十七条（节选）　共同的上级人民政府及其林业行政主管部门应当加强对联防联控的组织协调和指导监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c71534bd0c83_47 : Rule :=
  ⟨"共同的上级人民政府及其林业行政主管部门", "共同的上级人民政府及其林业行政主管部门", "", "加强对联防联控的组织协调和指导监督", .duty⟩
theorem rule_c71534bd0c83_47 (e : Evidence) :
    review check_c71534bd0c83_47 e = outcome check_c71534bd0c83_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_47.context = .yes ∧ e.party check_c71534bd0c83_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_47.action = .yes ∧ qualification check_c71534bd0c83_47 e = .yes :=
  review_iff check_c71534bd0c83_47 e
example : tests check_c71534bd0c83_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十八条（节选）　县级以上林业行政主管部门应当加强对社会化、市场化专业防治组织和从业人员的监督管理和指导，完善防治作业设计规范，建立防治质量与成效的评价标准和办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c71534bd0c83_48 : Rule :=
  ⟨"县级以上林业行政主管部门", "县级以上林业行政主管部门", "", "加强对社会化、市场化专业防治组织和从业人员的监督管理和指导，完善防治作业设计规范，建立防治质量与成效的评价标准和办法", .duty⟩
theorem rule_c71534bd0c83_48 (e : Evidence) :
    review check_c71534bd0c83_48 e = outcome check_c71534bd0c83_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_48.context = .yes ∧ e.party check_c71534bd0c83_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_48.action = .yes ∧ qualification check_c71534bd0c83_48 e = .yes :=
  review_iff check_c71534bd0c83_48 e
example : tests check_c71534bd0c83_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第三十条（节选）　果品生产记录应当保存二年，并作为有关认证考核的依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0d0a0fc89a5_30 : Rule :=
  ⟨"果品生产记录", "果品生产记录", "", "保存二年，并作为有关认证考核的依据", .duty⟩
theorem rule_b0d0a0fc89a5_30 (e : Evidence) :
    review check_b0d0a0fc89a5_30 e = outcome check_b0d0a0fc89a5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d0a0fc89a5_30.context = .yes ∧ e.party check_b0d0a0fc89a5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d0a0fc89a5_30.action = .yes ∧ qualification check_b0d0a0fc89a5_30 e = .yes :=
  review_iff check_b0d0a0fc89a5_30 e
example : tests check_b0d0a0fc89a5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十五条（节选）　各级各类档案馆和单位档案机构对国家保密档案的管理和利用、密级的变更和解密，应当按照有关法律、法规的规定办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39788490fa08_25 : Rule :=
  ⟨"各级各类档案馆和单位档案机构对国家保密档案的管理和利用、密级的变更和解密，", "本分句依上下文确定的适用主体", "", "按照有关法律、法规的规定办理", .duty⟩
theorem rule_39788490fa08_25 (e : Evidence) :
    review check_39788490fa08_25 e = outcome check_39788490fa08_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_39788490fa08_25.context = .yes ∧ e.party check_39788490fa08_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39788490fa08_25.action = .yes ∧ qualification check_39788490fa08_25 e = .yes :=
  review_iff check_39788490fa08_25 e
example : tests check_39788490fa08_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十六条（节选）　商品林应当依据有关规定确定采伐方式，严格控制皆伐面积，采伐与育林同步规划实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5a3e04a9e1a_36 : Rule :=
  ⟨"商品林", "本分句依上下文确定的适用主体", "", "依据有关规定确定采伐方式，严格控制皆伐面积，采伐与育林同步规划实施", .duty⟩
theorem rule_d5a3e04a9e1a_36 (e : Evidence) :
    review check_d5a3e04a9e1a_36 e = outcome check_d5a3e04a9e1a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5a3e04a9e1a_36.context = .yes ∧ e.party check_d5a3e04a9e1a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5a3e04a9e1a_36.action = .yes ∧ qualification check_d5a3e04a9e1a_36 e = .yes :=
  review_iff check_d5a3e04a9e1a_36 e
example : tests check_d5a3e04a9e1a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用和保护、气象科学技术研究及其相关活动的单位和个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8f78d49542e_2 : Rule :=
  ⟨"在本省行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用和保护、气象科学技术研究及其相关活动的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_b8f78d49542e_2 (e : Evidence) :
    review check_b8f78d49542e_2 e = outcome check_b8f78d49542e_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8f78d49542e_2.context = .yes ∧ e.party check_b8f78d49542e_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8f78d49542e_2.action = .yes ∧ qualification check_b8f78d49542e_2 e = .yes :=
  review_iff check_b8f78d49542e_2 e
example : tests check_b8f78d49542e_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十三条（节选）　利用飞机、高炮、火箭实施人工增雨（雪）、防雹作业，应当按照国家有关规定申请空域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8f78d49542e_23 : Rule :=
  ⟨"利用飞机、高炮、火箭实施人工增雨（雪）、防雹作业，", "本分句依上下文确定的适用主体", "", "按照国家有关规定申请空域", .duty⟩
theorem rule_b8f78d49542e_23 (e : Evidence) :
    review check_b8f78d49542e_23 e = outcome check_b8f78d49542e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8f78d49542e_23.context = .yes ∧ e.party check_b8f78d49542e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8f78d49542e_23.action = .yes ∧ qualification check_b8f78d49542e_23 e = .yes :=
  review_iff check_b8f78d49542e_23 e
example : tests check_b8f78d49542e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第五条（节选）　县级以上人民政府发展改革、应急管理、水利、公安、民政、自然资源、生态环境、农业农村、住房城乡建设、交通运输、文化和旅游、卫生健康、教育、科技、工业和信息化、财政、林业、广播电视、文物、通信管理、邮政等部门和相关单位应当加强信息共享和联动，按照各自职责做好气象灾害防御工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12e4d23439a2_5 : Rule :=
  ⟨"县级以上人民政府发展改革、应急管理、水利、公安、民政、自然资源、生态环境、农业农村、住房城乡建设、交通运输、文化和旅游、卫生健康、教育、科技、工业和信息化、财政、林业、广播电视、文物、通信管理、邮政等部门和相关单位", "县级以上人民政府发展改革、应急管理、水利、公安、民政、自然资源、生态环境、农业农村、住房城乡建设、交通运输、文化和旅游、卫生健康、教育、科技、工业和信息化、财政、林业、广播电视、文物、通信管理、邮政等部门和相关单位", "", "加强信息共享和联动，按照各自职责做好气象灾害防御工作", .duty⟩
theorem rule_12e4d23439a2_5 (e : Evidence) :
    review check_12e4d23439a2_5 e = outcome check_12e4d23439a2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_12e4d23439a2_5.context = .yes ∧ e.party check_12e4d23439a2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12e4d23439a2_5.action = .yes ∧ qualification check_12e4d23439a2_5 e = .yes :=
  review_iff check_12e4d23439a2_5 e
example : tests check_12e4d23439a2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三十六条（节选）　发生或者可能发生严重、特别严重气象灾害危险区域的单位和个人应当服从所在地人民政府的指挥和安排，及时转移疏散，开展自救互救，协助维护社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12e4d23439a2_36 : Rule :=
  ⟨"发生或者可能发生严重、特别严重气象灾害危险区域的单位和个人", "发生或者可能发生严重、特别严重气象灾害危险区域的单位和个人", "", "服从所在地人民政府的指挥和安排，及时转移疏散，开展自救互救，协助维护社会秩序", .duty⟩
theorem rule_12e4d23439a2_36 (e : Evidence) :
    review check_12e4d23439a2_36 e = outcome check_12e4d23439a2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_12e4d23439a2_36.context = .yes ∧ e.party check_12e4d23439a2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12e4d23439a2_36.action = .yes ∧ qualification check_12e4d23439a2_36 e = .yes :=
  review_iff check_12e4d23439a2_36 e
example : tests check_12e4d23439a2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十九条（节选）　在禁垦坡度以下、五度以上的荒坡地开垦种植农作物，应当采取修建水平梯田、坡面水系整治、蓄水保土耕作等水土保持措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_882d21ad74e2_19 : Rule :=
  ⟨"在禁垦坡度以下、五度以上的荒坡地开垦种植农作物，", "本分句依上下文确定的适用主体", "", "采取修建水平梯田、坡面水系整治、蓄水保土耕作等水土保持措施", .duty⟩
theorem rule_882d21ad74e2_19 (e : Evidence) :
    review check_882d21ad74e2_19 e = outcome check_882d21ad74e2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_882d21ad74e2_19.context = .yes ∧ e.party check_882d21ad74e2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_882d21ad74e2_19.action = .yes ∧ qualification check_882d21ad74e2_19 e = .yes :=
  review_iff check_882d21ad74e2_19 e
example : tests check_882d21ad74e2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十条（节选）　水路运输经营者、水路运输辅助业务经营者和港口经营单位，应当规范生产作业管理，建立健全安全生产责任制度，制定危险货物事故应急预案、旅客紧急疏散和救援预案以及预防自然灾害预案，并保障组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a6d80b280cc_30 : Rule :=
  ⟨"水路运输经营者、水路运输辅助业务经营者和港口经营单位，", "本分句依上下文确定的适用主体", "", "规范生产作业管理，建立健全安全生产责任制度，制定危险货物事故应急预案、旅客紧急疏散和救援预案以及预防自然灾害预案，并保障组织实施", .duty⟩
theorem rule_6a6d80b280cc_30 (e : Evidence) :
    review check_6a6d80b280cc_30 e = outcome check_6a6d80b280cc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a6d80b280cc_30.context = .yes ∧ e.party check_6a6d80b280cc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a6d80b280cc_30.action = .yes ∧ qualification check_6a6d80b280cc_30 e = .yes :=
  review_iff check_6a6d80b280cc_30 e
example : tests check_6a6d80b280cc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十一条（节选）　向水体排放含热废水，应当采取有效措施，保证水体的水温符合水生态环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57107dad1d56_11 : Rule :=
  ⟨"向水体排放含热废水，", "本分句依上下文确定的适用主体", "", "采取有效措施，保证水体的水温符合水生态环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害", .duty⟩
theorem rule_57107dad1d56_11 (e : Evidence) :
    review check_57107dad1d56_11 e = outcome check_57107dad1d56_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_57107dad1d56_11.context = .yes ∧ e.party check_57107dad1d56_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57107dad1d56_11.action = .yes ∧ qualification check_57107dad1d56_11 e = .yes :=
  review_iff check_57107dad1d56_11 e
example : tests check_57107dad1d56_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十四条（节选）　河道堤防护堤地、护岸地由水行政主管部门统一管理，主要用于种植防护林、抢险取土、淤背加固堤防、堆放防洪抢险物料，任何单位和个人不得擅自侵占。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ad3c0fecc48_14 : Rule :=
  ⟨"河道堤防护堤地、护岸地由水行政主管部门统一管理，主要用于种植防护林、抢险取土、淤背加固堤防、堆放防洪抢险物料", "任何单位和个人", "", "擅自侵占", .ban⟩
theorem rule_5ad3c0fecc48_14 (e : Evidence) :
    review check_5ad3c0fecc48_14 e = outcome check_5ad3c0fecc48_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ad3c0fecc48_14.context = .yes ∧ e.party check_5ad3c0fecc48_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ad3c0fecc48_14.action = .yes ∧ qualification check_5ad3c0fecc48_14 e = .yes :=
  review_iff check_5ad3c0fecc48_14 e
example : tests check_5ad3c0fecc48_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十条（节选）　交通运输主管部门、公安机关应当加强与辖区内重大装备制造、运输企业的联系，优化大件运输许可程序，创新监管方式，提高服务效能，为重大装备运输提供便利条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11747e6df200_20 : Rule :=
  ⟨"交通运输主管部门、公安机关", "交通运输主管部门、公安机关", "", "加强与辖区内重大装备制造、运输企业的联系，优化大件运输许可程序，创新监管方式，提高服务效能，为重大装备运输提供便利条件", .duty⟩
theorem rule_11747e6df200_20 (e : Evidence) :
    review check_11747e6df200_20 e = outcome check_11747e6df200_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_11747e6df200_20.context = .yes ∧ e.party check_11747e6df200_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11747e6df200_20.action = .yes ∧ qualification check_11747e6df200_20 e = .yes :=
  review_iff check_11747e6df200_20 e
example : tests check_11747e6df200_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十九条（节选）　无偿获得的测绘成果，不得转让或者提供他人使用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_089c427b2d2f_19 : Rule :=
  ⟨"无偿获得的测绘成果，", "本分句依上下文确定的适用主体", "", "转让或者提供他人使用", .ban⟩
theorem rule_089c427b2d2f_19 (e : Evidence) :
    review check_089c427b2d2f_19 e = outcome check_089c427b2d2f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_089c427b2d2f_19.context = .yes ∧ e.party check_089c427b2d2f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_089c427b2d2f_19.action = .yes ∧ qualification check_089c427b2d2f_19 e = .yes :=
  review_iff check_089c427b2d2f_19 e
example : tests check_089c427b2d2f_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第二十一条（节选）　对外提供我省行政区域内属于国家秘密测绘成果的，应当按国家有关规定，报省测绘地理信息主管部门审批；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_089c427b2d2f_21 : Rule :=
  ⟨"对外提供我省行政区域内属于国家秘密测绘成果的，", "本分句依上下文确定的适用主体", "", "按国家有关规定，报省测绘地理信息主管部门审批", .duty⟩
theorem rule_089c427b2d2f_21 (e : Evidence) :
    review check_089c427b2d2f_21 e = outcome check_089c427b2d2f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_089c427b2d2f_21.context = .yes ∧ e.party check_089c427b2d2f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_089c427b2d2f_21.action = .yes ∧ qualification check_089c427b2d2f_21 e = .yes :=
  review_iff check_089c427b2d2f_21 e
example : tests check_089c427b2d2f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第四十一条（节选）　进行工程建设，应当避开永久性测量标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5abfe534a05_41 : Rule :=
  ⟨"进行工程建设，", "本分句依上下文确定的适用主体", "", "避开永久性测量标志", .duty⟩
theorem rule_e5abfe534a05_41 (e : Evidence) :
    review check_e5abfe534a05_41 e = outcome check_e5abfe534a05_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5abfe534a05_41.context = .yes ∧ e.party check_e5abfe534a05_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5abfe534a05_41.action = .yes ∧ qualification check_e5abfe534a05_41 e = .yes :=
  review_iff check_e5abfe534a05_41 e
example : tests check_e5abfe534a05_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第四十三条（节选）　中华人民共和国大地原点是国家重要的测绘基础设施，当地人民政府应当做好有关宣传、保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e5abfe534a05_43 : Rule :=
  ⟨"中华人民共和国大地原点是国家重要的测绘基础设施", "当地人民政府", "", "做好有关宣传、保护工作", .duty⟩
theorem rule_e5abfe534a05_43 (e : Evidence) :
    review check_e5abfe534a05_43 e = outcome check_e5abfe534a05_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5abfe534a05_43.context = .yes ∧ e.party check_e5abfe534a05_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5abfe534a05_43.action = .yes ∧ qualification check_e5abfe534a05_43 e = .yes :=
  review_iff check_e5abfe534a05_43 e
example : tests check_e5abfe534a05_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十一条（节选）　对经营者侵害众多不特定消费者合法权益或者具有危及消费者人身、财产安全危险等损害社会公共利益的行为，省消费者权益保护委员会可以代表消费者向人民法院提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79513a30ca8f_61 : Rule :=
  ⟨"对经营者侵害众多不特定消费者合法权益或者具有危及消费者人身、财产安全危险等损害社会公共利益的行为", "省消费者权益保护委员会", "", "代表消费者向人民法院提起诉讼", .choice⟩
theorem rule_79513a30ca8f_61 (e : Evidence) :
    review check_79513a30ca8f_61 e = outcome check_79513a30ca8f_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_61.context = .yes ∧ e.party check_79513a30ca8f_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_61.action = .yes ∧ qualification check_79513a30ca8f_61 e = .yes :=
  review_iff check_79513a30ca8f_61 e
example : tests check_79513a30ca8f_61 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十四条（节选）　经营者提供商品或者服务，造成消费者或者其他受害人人身伤害的，应当赔偿医疗费、护理费、交通费等为治疗和康复支出的合理费用，以及因误工减少的收入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79513a30ca8f_74 : Rule :=
  ⟨"经营者提供商品或者服务，造成消费者或者其他受害人人身伤害的，", "本分句依上下文确定的适用主体", "", "赔偿医疗费、护理费、交通费等为治疗和康复支出的合理费用，以及因误工减少的收入", .duty⟩
theorem rule_79513a30ca8f_74 (e : Evidence) :
    review check_79513a30ca8f_74 e = outcome check_79513a30ca8f_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_74.context = .yes ∧ e.party check_79513a30ca8f_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_74.action = .yes ∧ qualification check_79513a30ca8f_74 e = .yes :=
  review_iff check_79513a30ca8f_74 e
example : tests check_79513a30ca8f_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十条（节选）　个体工商户从事生产经营活动应当遵守消防法律法规和有关消防安全规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_20 : Rule :=
  ⟨"个体工商户从事生产经营活动", "个体工商户从事生产经营活动", "", "遵守消防法律法规和有关消防安全规定", .duty⟩
theorem rule_a983eb2c3aed_20 (e : Evidence) :
    review check_a983eb2c3aed_20 e = outcome check_a983eb2c3aed_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_20.context = .yes ∧ e.party check_a983eb2c3aed_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_20.action = .yes ∧ qualification check_a983eb2c3aed_20 e = .yes :=
  review_iff check_a983eb2c3aed_20 e
example : tests check_a983eb2c3aed_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十三条（节选）　建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，应当依法开展消防审验技术服务活动，接受住房城乡建设主管部门的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_23 : Rule :=
  ⟨"建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，", "本分句依上下文确定的适用主体", "依法", "开展消防审验技术服务活动，接受住房城乡建设主管部门的监督管理", .duty⟩
theorem rule_a983eb2c3aed_23 (e : Evidence) :
    review check_a983eb2c3aed_23 e = outcome check_a983eb2c3aed_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_23.context = .yes ∧ e.party check_a983eb2c3aed_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_23.action = .yes ∧ qualification check_a983eb2c3aed_23 e = .yes :=
  review_iff check_a983eb2c3aed_23 e
example : tests check_a983eb2c3aed_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十八条（节选）　农村应当依托自来水管网、天然水源、消防水池等建设消防取水设施，满足消防用水需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_28 : Rule :=
  ⟨"农村", "本分句依上下文确定的适用主体", "", "依托自来水管网、天然水源、消防水池等建设消防取水设施，满足消防用水需求", .duty⟩
theorem rule_a983eb2c3aed_28 (e : Evidence) :
    review check_a983eb2c3aed_28 e = outcome check_a983eb2c3aed_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_28.context = .yes ∧ e.party check_a983eb2c3aed_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_28.action = .yes ∧ qualification check_a983eb2c3aed_28 e = .yes :=
  review_iff check_a983eb2c3aed_28 e
example : tests check_a983eb2c3aed_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十二条（节选）　确需使用明火或者动火作业的，应当按照规定办理审批手续，在主入口和作业现场显著位置公告，并采取相应的消防安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_42 : Rule :=
  ⟨"确需使用明火或者动火作业的，", "本分句依上下文确定的适用主体", "", "按照规定办理审批手续，在主入口和作业现场显著位置公告，并采取相应的消防安全措施", .duty⟩
theorem rule_a983eb2c3aed_42 (e : Evidence) :
    review check_a983eb2c3aed_42 e = outcome check_a983eb2c3aed_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_42.context = .yes ∧ e.party check_a983eb2c3aed_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_42.action = .yes ∧ qualification check_a983eb2c3aed_42 e = .yes :=
  review_iff check_a983eb2c3aed_42 e
example : tests check_a983eb2c3aed_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十八条（节选）　报刊、广播、电视、互联网等媒体应当开设消防安全宣传教育栏目，开展公益性消防安全宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_48 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体", "本分句依上下文确定的适用主体", "", "开设消防安全宣传教育栏目，开展公益性消防安全宣传教育", .duty⟩
theorem rule_a983eb2c3aed_48 (e : Evidence) :
    review check_a983eb2c3aed_48 e = outcome check_a983eb2c3aed_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_48.context = .yes ∧ e.party check_a983eb2c3aed_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_48.action = .yes ∧ qualification check_a983eb2c3aed_48 e = .yes :=
  review_iff check_a983eb2c3aed_48 e
example : tests check_a983eb2c3aed_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第五十条（节选）　消防安全重点单位对每名员工至少每年进行一次消防安全培训，人员密集场所、火灾高危单位应当至少每半年对每名员工进行一次消防安全培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_50 : Rule :=
  ⟨"消防安全重点单位对每名员工至少每年进行一次消防安全培训", "人员密集场所、火灾高危单位", "", "至少每半年对每名员工进行一次消防安全培训", .duty⟩
theorem rule_a983eb2c3aed_50 (e : Evidence) :
    review check_a983eb2c3aed_50 e = outcome check_a983eb2c3aed_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_50.context = .yes ∧ e.party check_a983eb2c3aed_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_50.action = .yes ∧ qualification check_a983eb2c3aed_50 e = .yes :=
  review_iff check_a983eb2c3aed_50 e
example : tests check_a983eb2c3aed_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第五十四条（节选）　对单位、个人投诉、举报的消防安全隐患及违法行为，县级以上消防救援、住房城乡建设、公安等部门应当按照规定核查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_54 : Rule :=
  ⟨"对单位、个人投诉、举报的消防安全隐患及违法行为", "县级以上消防救援、住房城乡建设、公安等部门", "", "按照规定核查处理", .duty⟩
theorem rule_a983eb2c3aed_54 (e : Evidence) :
    review check_a983eb2c3aed_54 e = outcome check_a983eb2c3aed_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_54.context = .yes ∧ e.party check_a983eb2c3aed_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_54.action = .yes ∧ qualification check_a983eb2c3aed_54 e = .yes :=
  review_iff check_a983eb2c3aed_54 e
example : tests check_a983eb2c3aed_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十一条（节选）　志愿消防队、微型消防站应当有针对性地开展消防训练，提高扑救火灾的技能，并接受消防救援部门的业务指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_61 : Rule :=
  ⟨"志愿消防队、微型消防站", "本分句依上下文确定的适用主体", "", "有针对性地开展消防训练，提高扑救火灾的技能，并接受消防救援部门的业务指导", .duty⟩
theorem rule_a983eb2c3aed_61 (e : Evidence) :
    review check_a983eb2c3aed_61 e = outcome check_a983eb2c3aed_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_61.context = .yes ∧ e.party check_a983eb2c3aed_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_61.action = .yes ∧ qualification check_a983eb2c3aed_61 e = .yes :=
  review_iff check_a983eb2c3aed_61 e
example : tests check_a983eb2c3aed_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十一条（节选）　火灾现场总指挥由现场的消防救援部门最高行政领导担任，参与火灾扑救及其他现场人员应当服从火灾现场总指挥的统一指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a983eb2c3aed_71 : Rule :=
  ⟨"火灾现场总指挥由现场的消防救援部门最高行政领导担任", "参与火灾扑救及其他现场人员", "", "服从火灾现场总指挥的统一指挥", .duty⟩
theorem rule_a983eb2c3aed_71 (e : Evidence) :
    review check_a983eb2c3aed_71 e = outcome check_a983eb2c3aed_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_a983eb2c3aed_71.context = .yes ∧ e.party check_a983eb2c3aed_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a983eb2c3aed_71.action = .yes ∧ qualification check_a983eb2c3aed_71 e = .yes :=
  review_iff check_a983eb2c3aed_71 e
example : tests check_a983eb2c3aed_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十七条（节选）　渭河流域农业生产经营者应当科学合理使用农业投入品，减少化肥、农药施用量，科学处置农业投入品包装废弃物、农用薄膜等农业废弃物，综合利用农作物秸秆，加强农业面源污染防治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_872bf1468634_67 : Rule :=
  ⟨"渭河流域农业生产经营者", "渭河流域农业生产经营者", "", "科学合理使用农业投入品，减少化肥、农药施用量，科学处置农业投入品包装废弃物、农用薄膜等农业废弃物，综合利用农作物秸秆，加强农业面源污染防治", .duty⟩
theorem rule_872bf1468634_67 (e : Evidence) :
    review check_872bf1468634_67 e = outcome check_872bf1468634_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_872bf1468634_67.context = .yes ∧ e.party check_872bf1468634_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872bf1468634_67.action = .yes ∧ qualification check_872bf1468634_67 e = .yes :=
  review_iff check_872bf1468634_67 e
example : tests check_872bf1468634_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三十四条（节选）　汉江湿地应当统筹开展水污染防治、生态保护修复工作，加强水源涵养林建设和水生生物、鸟类栖息地保护，动态开展水质监测，保护和改善水生态，发挥湿地净化水质、维护生物多样性的生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec8e9484c4d5_34 : Rule :=
  ⟨"汉江湿地", "本分句依上下文确定的适用主体", "", "统筹开展水污染防治、生态保护修复工作，加强水源涵养林建设和水生生物、鸟类栖息地保护，动态开展水质监测，保护和改善水生态，发挥湿地净化水质、维护生物多样性的生态功能", .duty⟩
theorem rule_ec8e9484c4d5_34 (e : Evidence) :
    review check_ec8e9484c4d5_34 e = outcome check_ec8e9484c4d5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec8e9484c4d5_34.context = .yes ∧ e.party check_ec8e9484c4d5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec8e9484c4d5_34.action = .yes ∧ qualification check_ec8e9484c4d5_34 e = .yes :=
  review_iff check_ec8e9484c4d5_34 e
example : tests check_ec8e9484c4d5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十四条（节选）　石油、天然气开发单位应当对输油、输气管线和油气储存设施实行专人负责，定期进行巡查、检测、防护，防止断裂、穿孔，造成泄漏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92a292533651_34 : Rule :=
  ⟨"石油、天然气开发单位", "石油、天然气开发单位", "", "对输油、输气管线和油气储存设施实行专人负责，定期进行巡查、检测、防护，防止断裂、穿孔，造成泄漏", .duty⟩
theorem rule_92a292533651_34 (e : Evidence) :
    review check_92a292533651_34 e = outcome check_92a292533651_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_92a292533651_34.context = .yes ∧ e.party check_92a292533651_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92a292533651_34.action = .yes ∧ qualification check_92a292533651_34 e = .yes :=
  review_iff check_92a292533651_34 e
example : tests check_92a292533651_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三十条（节选）　在燃气设施保护范围内，确需实施敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，建设单位、施工单位应当与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a07a741cbbe_30 : Rule :=
  ⟨"在燃气设施保护范围内，确需实施敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的", "建设单位、施工单位", "", "与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施", .duty⟩
theorem rule_5a07a741cbbe_30 (e : Evidence) :
    review check_5a07a741cbbe_30 e = outcome check_5a07a741cbbe_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a07a741cbbe_30.context = .yes ∧ e.party check_5a07a741cbbe_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a07a741cbbe_30.action = .yes ∧ qualification check_5a07a741cbbe_30 e = .yes :=
  review_iff check_5a07a741cbbe_30 e
example : tests check_5a07a741cbbe_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十六条（节选）　县级以上卫生和计划生育行政部门对从事环境卫生病媒生物防治的专业消杀公司和个人，应当进行专业知识和技能培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac633ebc2004_26 : Rule :=
  ⟨"县级以上卫生和计划生育行政部门对从事环境卫生病媒生物防治的专业消杀公司和个人，", "本分句依上下文确定的适用主体", "", "进行专业知识和技能培训", .duty⟩
theorem rule_ac633ebc2004_26 (e : Evidence) :
    review check_ac633ebc2004_26 e = outcome check_ac633ebc2004_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac633ebc2004_26.context = .yes ∧ e.party check_ac633ebc2004_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac633ebc2004_26.action = .yes ∧ qualification check_ac633ebc2004_26 e = .yes :=
  review_iff check_ac633ebc2004_26 e
example : tests check_ac633ebc2004_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七十八条（节选）　物业服务人、业主委员会或者物业管理委员会应当劝阻、制止。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8fbd45f5ed53_78 : Rule :=
  ⟨"物业服务人、业主委员会或者物业管理委员会", "物业服务人、业主委员会或者物业管理委员会", "", "劝阻、制止", .duty⟩
theorem rule_8fbd45f5ed53_78 (e : Evidence) :
    review check_8fbd45f5ed53_78 e = outcome check_8fbd45f5ed53_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fbd45f5ed53_78.context = .yes ∧ e.party check_8fbd45f5ed53_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fbd45f5ed53_78.action = .yes ∧ qualification check_8fbd45f5ed53_78 e = .yes :=
  review_iff check_8fbd45f5ed53_78 e
example : tests check_8fbd45f5ed53_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第九十条（节选）　各地在遵循方便快捷、公开透明的原则下，可以根据本地实际情况进一步细化应急维修资金使用办法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8fbd45f5ed53_90 : Rule :=
  ⟨"各地在遵循方便快捷、公开透明的原则下，", "本分句依上下文确定的适用主体", "", "根据本地实际情况进一步细化应急维修资金使用办法", .choice⟩
theorem rule_8fbd45f5ed53_90 (e : Evidence) :
    review check_8fbd45f5ed53_90 e = outcome check_8fbd45f5ed53_90.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fbd45f5ed53_90.context = .yes ∧ e.party check_8fbd45f5ed53_90.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fbd45f5ed53_90.action = .yes ∧ qualification check_8fbd45f5ed53_90 e = .yes :=
  review_iff check_8fbd45f5ed53_90 e
example : tests check_8fbd45f5ed53_90 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十一条（节选）　租赁、借用特种设备的，双方应当就特种设备使用中定期检验和日常维护保养责任做出书面约定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d63188a0bfd_21 : Rule :=
  ⟨"租赁、借用特种设备的，双方", "本分句依上下文确定的适用主体", "", "就特种设备使用中定期检验和日常维护保养责任做出书面约定", .duty⟩
theorem rule_0d63188a0bfd_21 (e : Evidence) :
    review check_0d63188a0bfd_21 e = outcome check_0d63188a0bfd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d63188a0bfd_21.context = .yes ∧ e.party check_0d63188a0bfd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d63188a0bfd_21.action = .yes ∧ qualification check_0d63188a0bfd_21 e = .yes :=
  review_iff check_0d63188a0bfd_21 e
example : tests check_0d63188a0bfd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十三条（节选）　对检验周期到期的特种设备，使用单位可以向使用地特种设备检验检测机构申请检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d63188a0bfd_23 : Rule :=
  ⟨"对检验周期到期的特种设备", "使用单位", "", "向使用地特种设备检验检测机构申请检验", .choice⟩
theorem rule_0d63188a0bfd_23 (e : Evidence) :
    review check_0d63188a0bfd_23 e = outcome check_0d63188a0bfd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d63188a0bfd_23.context = .yes ∧ e.party check_0d63188a0bfd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d63188a0bfd_23.action = .yes ∧ qualification check_0d63188a0bfd_23 e = .yes :=
  review_iff check_0d63188a0bfd_23 e
example : tests check_0d63188a0bfd_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十八条（节选）　相关部门应当为举报单位或者个人保密，并对举报内容依法进行调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_459b02bc5b9d_18 : Rule :=
  ⟨"相关部门", "相关部门", "", "为举报单位或者个人保密，并对举报内容依法进行调查处理", .duty⟩
theorem rule_459b02bc5b9d_18 (e : Evidence) :
    review check_459b02bc5b9d_18 e = outcome check_459b02bc5b9d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_459b02bc5b9d_18.context = .yes ∧ e.party check_459b02bc5b9d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_459b02bc5b9d_18.action = .yes ∧ qualification check_459b02bc5b9d_18 e = .yes :=
  review_iff check_459b02bc5b9d_18 e
example : tests check_459b02bc5b9d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十条（节选）　任何单位和个人不得销售注水或者注入其他物质的畜禽产品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_68a00af2e0b4_30 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "销售注水或者注入其他物质的畜禽产品", .ban⟩
theorem rule_68a00af2e0b4_30 (e : Evidence) :
    review check_68a00af2e0b4_30 e = outcome check_68a00af2e0b4_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_68a00af2e0b4_30.context = .yes ∧ e.party check_68a00af2e0b4_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68a00af2e0b4_30.action = .yes ∧ qualification check_68a00af2e0b4_30 e = .yes :=
  review_iff check_68a00af2e0b4_30 e
example : tests check_68a00af2e0b4_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第十六条（节选）　市场监督管理部门、公安机关应当加强商业秘密保护，引导单位和个人增强商业秘密管理意识，合理选择保护方式和措施，防止商业秘密泄露。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c67cd539f8b_16 : Rule :=
  ⟨"市场监督管理部门、公安机关", "市场监督管理部门、公安机关", "", "加强商业秘密保护，引导单位和个人增强商业秘密管理意识，合理选择保护方式和措施，防止商业秘密泄露", .duty⟩
theorem rule_4c67cd539f8b_16 (e : Evidence) :
    review check_4c67cd539f8b_16 e = outcome check_4c67cd539f8b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c67cd539f8b_16.context = .yes ∧ e.party check_4c67cd539f8b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c67cd539f8b_16.action = .yes ∧ qualification check_4c67cd539f8b_16 e = .yes :=
  review_iff check_4c67cd539f8b_16 e
example : tests check_4c67cd539f8b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十四条（节选）　神木市人民政府应当制定应急预案，对石峁遗址保护范围内发生自然灾害、事故灾难、公共卫生事件和社会安全事件时所应采取的应对措施作出规范；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e26d9d33de57_24 : Rule :=
  ⟨"神木市人民政府", "神木市人民政府", "", "制定应急预案，对石峁遗址保护范围内发生自然灾害、事故灾难、公共卫生事件和社会安全事件时所应采取的应对措施作出规范", .duty⟩
theorem rule_e26d9d33de57_24 (e : Evidence) :
    review check_e26d9d33de57_24 e = outcome check_e26d9d33de57_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e26d9d33de57_24.context = .yes ∧ e.party check_e26d9d33de57_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e26d9d33de57_24.action = .yes ∧ qualification check_e26d9d33de57_24 e = .yes :=
  review_iff check_e26d9d33de57_24 e
example : tests check_e26d9d33de57_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十八条（节选）　因维护社会治安同违法犯罪行为作斗争而负伤的公民，各医疗单位应当无条件地先行抢救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef23a25d815c_28 : Rule :=
  ⟨"因维护社会治安同违法犯罪行为作斗争而负伤的公民", "各医疗单位", "", "无条件地先行抢救", .duty⟩
theorem rule_ef23a25d815c_28 (e : Evidence) :
    review check_ef23a25d815c_28 e = outcome check_ef23a25d815c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef23a25d815c_28.context = .yes ∧ e.party check_ef23a25d815c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef23a25d815c_28.action = .yes ∧ qualification check_ef23a25d815c_28 e = .yes :=
  review_iff check_ef23a25d815c_28 e
example : tests check_ef23a25d815c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十八条（节选）　科研单位、大专院校、医疗卫生单位和社会团体应当组织和鼓励科技人员、教师、学生、医疗卫生工作者和青年志愿者参加社会科普活动，送科技下乡下厂。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3264b2340ff_28 : Rule :=
  ⟨"科研单位、大专院校、医疗卫生单位和社会团体", "本分句依上下文确定的适用主体", "", "组织和鼓励科技人员、教师、学生、医疗卫生工作者和青年志愿者参加社会科普活动，送科技下乡下厂", .duty⟩
theorem rule_e3264b2340ff_28 (e : Evidence) :
    review check_e3264b2340ff_28 e = outcome check_e3264b2340ff_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3264b2340ff_28.context = .yes ∧ e.party check_e3264b2340ff_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3264b2340ff_28.action = .yes ∧ qualification check_e3264b2340ff_28 e = .yes :=
  review_iff check_e3264b2340ff_28 e
example : tests check_e3264b2340ff_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第三条（节选）　秦始皇陵保护应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持文物本体保护与周边环境保护并重，统筹协调文物保护与当地经济社会发展、城乡建设、民生改善的关系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8971c3d0208_3 : Rule :=
  ⟨"秦始皇陵保护", "秦始皇陵保护", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，坚持文物本体保护与周边环境保护并重，统筹协调文物保护与当地经济社会发展、城乡建设、民生改善的关系", .duty⟩
theorem rule_b8971c3d0208_3 (e : Evidence) :
    review check_b8971c3d0208_3 e = outcome check_b8971c3d0208_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8971c3d0208_3.context = .yes ∧ e.party check_b8971c3d0208_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8971c3d0208_3.action = .yes ∧ qualification check_b8971c3d0208_3 e = .yes :=
  review_iff check_b8971c3d0208_3 e
example : tests check_b8971c3d0208_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第二十六条（节选）　股份合作企业董事长、董事、监事以及作为法定代表人的经理（厂长）每届任期三年，可以连选连任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10fc39ce3a38_26 : Rule :=
  ⟨"股份合作企业董事长、董事、监事以及作为法定代表人的经理（厂长）每届任期三年，", "本分句依上下文确定的适用主体", "", "连选连任", .choice⟩
theorem rule_10fc39ce3a38_26 (e : Evidence) :
    review check_10fc39ce3a38_26 e = outcome check_10fc39ce3a38_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_10fc39ce3a38_26.context = .yes ∧ e.party check_10fc39ce3a38_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10fc39ce3a38_26.action = .yes ∧ qualification check_10fc39ce3a38_26 e = .yes :=
  review_iff check_10fc39ce3a38_26 e
example : tests check_10fc39ce3a38_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第十八条（节选）　公安、文化、工商行政管理、商务、旅游等有关行政主管部门，应当对提供住宿、洗浴、休闲娱乐、美容美发服务的经营场所的经营者及其从业人员进行艾滋病防治知识的教育培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd25b39cb4e5_18 : Rule :=
  ⟨"公安、文化、工商行政管理、商务、旅游等有关行政主管部门，", "本分句依上下文确定的适用主体", "", "对提供住宿、洗浴、休闲娱乐、美容美发服务的经营场所的经营者及其从业人员进行艾滋病防治知识的教育培训", .duty⟩
theorem rule_cd25b39cb4e5_18 (e : Evidence) :
    review check_cd25b39cb4e5_18 e = outcome check_cd25b39cb4e5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_18.context = .yes ∧ e.party check_cd25b39cb4e5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_18.action = .yes ∧ qualification check_cd25b39cb4e5_18 e = .yes :=
  review_iff check_cd25b39cb4e5_18 e
example : tests check_cd25b39cb4e5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十五条（节选）　承担艾滋病咨询、检测工作的医疗卫生机构，必须严格执行国家有关艾滋病咨询和检测的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd25b39cb4e5_25 : Rule :=
  ⟨"承担艾滋病咨询、检测工作的医疗卫生机构，", "本分句依上下文确定的适用主体", "", "严格执行国家有关艾滋病咨询和检测的规定", .duty⟩
theorem rule_cd25b39cb4e5_25 (e : Evidence) :
    review check_cd25b39cb4e5_25 e = outcome check_cd25b39cb4e5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_25.context = .yes ∧ e.party check_cd25b39cb4e5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_25.action = .yes ∧ qualification check_cd25b39cb4e5_25 e = .yes :=
  review_iff check_cd25b39cb4e5_25 e
example : tests check_cd25b39cb4e5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十七条（节选）　幼儿园、学校应当免收学前教育阶段的保育费、义务教育阶段的学杂费、课本作业本费和住宿费，减免高中教育阶段的学费、住宿费；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd25b39cb4e5_47 : Rule :=
  ⟨"幼儿园、学校", "幼儿园、学校", "", "免收学前教育阶段的保育费、义务教育阶段的学杂费、课本作业本费和住宿费，减免高中教育阶段的学费、住宿费", .duty⟩
theorem rule_cd25b39cb4e5_47 (e : Evidence) :
    review check_cd25b39cb4e5_47 e = outcome check_cd25b39cb4e5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_47.context = .yes ∧ e.party check_cd25b39cb4e5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_47.action = .yes ∧ qualification check_cd25b39cb4e5_47 e = .yes :=
  review_iff check_cd25b39cb4e5_47 e
example : tests check_cd25b39cb4e5_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十条（节选）　任何单位、个人不得侵犯和非法限制。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd25b39cb4e5_50 : Rule :=
  ⟨"任何单位、个人", "任何单位、个人", "", "侵犯和非法限制", .ban⟩
theorem rule_cd25b39cb4e5_50 (e : Evidence) :
    review check_cd25b39cb4e5_50 e = outcome check_cd25b39cb4e5_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_50.context = .yes ∧ e.party check_cd25b39cb4e5_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_50.action = .yes ∧ qualification check_cd25b39cb4e5_50 e = .yes :=
  review_iff check_cd25b39cb4e5_50 e
example : tests check_cd25b39cb4e5_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十六条（节选）　县级以上人民政府应当根据艾滋病防治工作需要，将艾滋病防治及其工作经费列入本级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd25b39cb4e5_56 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据艾滋病防治工作需要，将艾滋病防治及其工作经费列入本级财政预算", .duty⟩
theorem rule_cd25b39cb4e5_56 (e : Evidence) :
    review check_cd25b39cb4e5_56 e = outcome check_cd25b39cb4e5_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_56.context = .yes ∧ e.party check_cd25b39cb4e5_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_56.action = .yes ∧ qualification check_cd25b39cb4e5_56 e = .yes :=
  review_iff check_cd25b39cb4e5_56 e
example : tests check_cd25b39cb4e5_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第五十九条（节选）　从事艾滋病预防、医疗、科研、教学和在其他工作中易发生艾滋病职业暴露的人员，应当给予工作津贴或者提高津贴标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd25b39cb4e5_59 : Rule :=
  ⟨"从事艾滋病预防、医疗、科研、教学和在其他工作中易发生艾滋病职业暴露的人员，", "本分句依上下文确定的适用主体", "", "给予工作津贴或者提高津贴标准", .duty⟩
theorem rule_cd25b39cb4e5_59 (e : Evidence) :
    review check_cd25b39cb4e5_59 e = outcome check_cd25b39cb4e5_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_59.context = .yes ∧ e.party check_cd25b39cb4e5_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_59.action = .yes ∧ qualification check_cd25b39cb4e5_59 e = .yes :=
  review_iff check_cd25b39cb4e5_59 e
example : tests check_cd25b39cb4e5_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二十一条（节选）　公安机关及其人民警察不得安排辅警从事只能由公安机关人民警察从事的工作，或者其他超越辅警职责范围的工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4fbd3fe73ca_21 : Rule :=
  ⟨"公安机关及其人民警察", "本分句依上下文确定的适用主体", "", "安排辅警从事只能由公安机关人民警察从事的工作，或者其他超越辅警职责范围的工作", .ban⟩
theorem rule_e4fbd3fe73ca_21 (e : Evidence) :
    review check_e4fbd3fe73ca_21 e = outcome check_e4fbd3fe73ca_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_21.context = .yes ∧ e.party check_e4fbd3fe73ca_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_21.action = .yes ∧ qualification check_e4fbd3fe73ca_21 e = .yes :=
  review_iff check_e4fbd3fe73ca_21 e
example : tests check_e4fbd3fe73ca_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二十六条（节选）　聘用辅警，应当依法为辅警办理基本养老、基本医疗、失业、工伤等社会保险，并缴存住房公积金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4fbd3fe73ca_26 : Rule :=
  ⟨"聘用辅警，", "本分句依上下文确定的适用主体", "依法", "为辅警办理基本养老、基本医疗、失业、工伤等社会保险，并缴存住房公积金", .duty⟩
theorem rule_e4fbd3fe73ca_26 (e : Evidence) :
    review check_e4fbd3fe73ca_26 e = outcome check_e4fbd3fe73ca_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_26.context = .yes ∧ e.party check_e4fbd3fe73ca_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_26.action = .yes ∧ qualification check_e4fbd3fe73ca_26 e = .yes :=
  review_iff check_e4fbd3fe73ca_26 e
example : tests check_e4fbd3fe73ca_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第三十九条（节选）　辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4fbd3fe73ca_39 : Rule :=
  ⟨"辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_e4fbd3fe73ca_39 (e : Evidence) :
    review check_e4fbd3fe73ca_39 e = outcome check_e4fbd3fe73ca_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_39.context = .yes ∧ e.party check_e4fbd3fe73ca_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_39.action = .yes ∧ qualification check_e4fbd3fe73ca_39 e = .yes :=
  review_iff check_e4fbd3fe73ca_39 e
example : tests check_e4fbd3fe73ca_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十条（节选）　公安机关应当建立健全投诉举报受理和反馈制度，畅通投诉举报通道；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4fbd3fe73ca_40 : Rule :=
  ⟨"公安机关", "公安机关", "", "建立健全投诉举报受理和反馈制度，畅通投诉举报通道", .duty⟩
theorem rule_e4fbd3fe73ca_40 (e : Evidence) :
    review check_e4fbd3fe73ca_40 e = outcome check_e4fbd3fe73ca_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_40.context = .yes ∧ e.party check_e4fbd3fe73ca_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_40.action = .yes ∧ qualification check_e4fbd3fe73ca_40 e = .yes :=
  review_iff check_e4fbd3fe73ca_40 e
example : tests check_e4fbd3fe73ca_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十一条（节选）　公安机关应当对辅警违反纪律要求或者相关规章制度、妨碍公安机关正常工作秩序、损害公安机关声誉等行为，根据其行为性质、情节轻重等，给予相应的处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4fbd3fe73ca_41 : Rule :=
  ⟨"公安机关", "公安机关", "", "对辅警违反纪律要求或者相关规章制度、妨碍公安机关正常工作秩序、损害公安机关声誉等行为，根据其行为性质、情节轻重等，给予相应的处理", .duty⟩
theorem rule_e4fbd3fe73ca_41 (e : Evidence) :
    review check_e4fbd3fe73ca_41 e = outcome check_e4fbd3fe73ca_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4fbd3fe73ca_41.context = .yes ∧ e.party check_e4fbd3fe73ca_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4fbd3fe73ca_41.action = .yes ∧ qualification check_e4fbd3fe73ca_41 e = .yes :=
  review_iff check_e4fbd3fe73ca_41 e
example : tests check_e4fbd3fe73ca_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第十条（节选）　向社会出具公证数据和结果的质量检验机构，应当经省市场监督管理部门计量认证考核合格，取得《计量认证合格证书》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de5a51cdc7f9_10 : Rule :=
  ⟨"向社会出具公证数据和结果的质量检验机构，", "本分句依上下文确定的适用主体", "", "经省市场监督管理部门计量认证考核合格，取得《计量认证合格证书》", .duty⟩
theorem rule_de5a51cdc7f9_10 (e : Evidence) :
    review check_de5a51cdc7f9_10 e = outcome check_de5a51cdc7f9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5a51cdc7f9_10.context = .yes ∧ e.party check_de5a51cdc7f9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5a51cdc7f9_10.action = .yes ∧ qualification check_de5a51cdc7f9_10 e = .yes :=
  review_iff check_de5a51cdc7f9_10 e
example : tests check_de5a51cdc7f9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第十八条（节选）　各行政管理部门对质量检验机构进行资质确认应当依据法律法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de5a51cdc7f9_18 : Rule :=
  ⟨"各行政管理部门对质量检验机构进行资质确认", "本分句依上下文确定的适用主体", "", "依据法律法规的规定", .duty⟩
theorem rule_de5a51cdc7f9_18 (e : Evidence) :
    review check_de5a51cdc7f9_18 e = outcome check_de5a51cdc7f9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5a51cdc7f9_18.context = .yes ∧ e.party check_de5a51cdc7f9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5a51cdc7f9_18.action = .yes ∧ qualification check_de5a51cdc7f9_18 e = .yes :=
  review_iff check_de5a51cdc7f9_18 e
example : tests check_de5a51cdc7f9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三十三条（节选）　质量检验机构未经委托人同意不得擅自将检验服务转委托给其他质量检验机构。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de5a51cdc7f9_33 : Rule :=
  ⟨"质量检验机构未经委托人同意", "本分句依上下文确定的适用主体", "擅自", "将检验服务转委托给其他质量检验机构", .ban⟩
theorem rule_de5a51cdc7f9_33 (e : Evidence) :
    review check_de5a51cdc7f9_33 e = outcome check_de5a51cdc7f9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5a51cdc7f9_33.context = .yes ∧ e.party check_de5a51cdc7f9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5a51cdc7f9_33.action = .yes ∧ qualification check_de5a51cdc7f9_33 e = .yes :=
  review_iff check_de5a51cdc7f9_33 e
example : tests check_de5a51cdc7f9_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三十五条（节选）　有关行政管理部门应当遵循综合协调、统一规划、统一考核、分级监管的原则，对质量检验机构和质量检验实施监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de5a51cdc7f9_35 : Rule :=
  ⟨"有关行政管理部门", "有关行政管理部门", "", "遵循综合协调、统一规划、统一考核、分级监管的原则，对质量检验机构和质量检验实施监督管理", .duty⟩
theorem rule_de5a51cdc7f9_35 (e : Evidence) :
    review check_de5a51cdc7f9_35 e = outcome check_de5a51cdc7f9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5a51cdc7f9_35.context = .yes ∧ e.party check_de5a51cdc7f9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5a51cdc7f9_35.action = .yes ∧ qualification check_de5a51cdc7f9_35 e = .yes :=
  review_iff check_de5a51cdc7f9_35 e
example : tests check_de5a51cdc7f9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三十八条（节选）　行政管理部门应当委托取得《计量认证合格证书》以及相应资质确认证书的质量检验机构承担质量检验任务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de5a51cdc7f9_38 : Rule :=
  ⟨"行政管理部门", "行政管理部门", "", "委托取得《计量认证合格证书》以及相应资质确认证书的质量检验机构承担质量检验任务", .duty⟩
theorem rule_de5a51cdc7f9_38 (e : Evidence) :
    review check_de5a51cdc7f9_38 e = outcome check_de5a51cdc7f9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_de5a51cdc7f9_38.context = .yes ∧ e.party check_de5a51cdc7f9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de5a51cdc7f9_38.action = .yes ∧ qualification check_de5a51cdc7f9_38 e = .yes :=
  review_iff check_de5a51cdc7f9_38 e
example : tests check_de5a51cdc7f9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十七条（节选）　邮政企业、快递企业应当配合，做好保密工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dd78c77459d_47 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "", "配合，做好保密工作", .duty⟩
theorem rule_1dd78c77459d_47 (e : Evidence) :
    review check_1dd78c77459d_47 e = outcome check_1dd78c77459d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dd78c77459d_47.context = .yes ∧ e.party check_1dd78c77459d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dd78c77459d_47.action = .yes ∧ qualification check_1dd78c77459d_47 e = .yes :=
  review_iff check_1dd78c77459d_47 e
example : tests check_1dd78c77459d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第六条（节选）　无法就地转移安置需要跨行政区域安置的，由设区的市、县（市、区）人民政府统一组织协调，接收地的人民政府应当按照规定予以安置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_566e97c064b0_6 : Rule :=
  ⟨"无法就地转移安置需要跨行政区域安置的，由设区的市、县（市、区）人民政府统一组织协调", "接收地的人民政府", "", "按照规定予以安置", .duty⟩
theorem rule_566e97c064b0_6 (e : Evidence) :
    review check_566e97c064b0_6 e = outcome check_566e97c064b0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_566e97c064b0_6.context = .yes ∧ e.party check_566e97c064b0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_566e97c064b0_6.action = .yes ∧ qualification check_566e97c064b0_6 e = .yes :=
  review_iff check_566e97c064b0_6 e
example : tests check_566e97c064b0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第五条（节选）　保护非物质文化遗产应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照属地和分级管理相结合的原则，注重其真实性、整体性和传承性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd97ca87bbe7_5 : Rule :=
  ⟨"保护非物质文化遗产", "本分句依上下文确定的适用主体", "", "贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照属地和分级管理相结合的原则，注重其真实性、整体性和传承性", .duty⟩
theorem rule_cd97ca87bbe7_5 (e : Evidence) :
    review check_cd97ca87bbe7_5 e = outcome check_cd97ca87bbe7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd97ca87bbe7_5.context = .yes ∧ e.party check_cd97ca87bbe7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd97ca87bbe7_5.action = .yes ∧ qualification check_cd97ca87bbe7_5 e = .yes :=
  review_iff check_cd97ca87bbe7_5 e
example : tests check_cd97ca87bbe7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第二十六条（节选）　从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，应当采取防护措施，防止对地下水的污染和水环境的破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d6822fc71dd_26 : Rule :=
  ⟨"从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，", "本分句依上下文确定的适用主体", "", "采取防护措施，防止对地下水的污染和水环境的破坏", .duty⟩
theorem rule_0d6822fc71dd_26 (e : Evidence) :
    review check_0d6822fc71dd_26 e = outcome check_0d6822fc71dd_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d6822fc71dd_26.context = .yes ∧ e.party check_0d6822fc71dd_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d6822fc71dd_26.action = .yes ∧ qualification check_0d6822fc71dd_26 e = .yes :=
  review_iff check_0d6822fc71dd_26 e
example : tests check_0d6822fc71dd_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第二十七条（节选）　对在地下水饮用水水源保护区内停止使用的取水口，有关单位应当及时封闭。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d6822fc71dd_27 : Rule :=
  ⟨"对在地下水饮用水水源保护区内停止使用的取水口", "有关单位", "", "及时封闭", .duty⟩
theorem rule_0d6822fc71dd_27 (e : Evidence) :
    review check_0d6822fc71dd_27 e = outcome check_0d6822fc71dd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d6822fc71dd_27.context = .yes ∧ e.party check_0d6822fc71dd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d6822fc71dd_27.action = .yes ∧ qualification check_0d6822fc71dd_27 e = .yes :=
  review_iff check_0d6822fc71dd_27 e
example : tests check_0d6822fc71dd_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十三条（节选）　符合国家和本省有关规定的，可以申请专项资金和配套资金。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28b65dc24aef_13 : Rule :=
  ⟨"符合国家和本省有关规定的，", "本分句依上下文确定的适用主体", "", "申请专项资金和配套资金", .choice⟩
theorem rule_28b65dc24aef_13 (e : Evidence) :
    review check_28b65dc24aef_13 e = outcome check_28b65dc24aef_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_28b65dc24aef_13.context = .yes ∧ e.party check_28b65dc24aef_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28b65dc24aef_13.action = .yes ∧ qualification check_28b65dc24aef_13 e = .yes :=
  review_iff check_28b65dc24aef_13 e
example : tests check_28b65dc24aef_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
