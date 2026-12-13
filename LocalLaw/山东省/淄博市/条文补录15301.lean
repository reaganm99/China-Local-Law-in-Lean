import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十六条（节选）　已签订集体合同的，工资协议可以作为集体合同的附件，并与集体合同具有同等效力。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_450c1c9ee4cc_66 : Rule :=
  ⟨"已签订集体合同的", "工资协议", "", "作为集体合同的附件，并与集体合同具有同等效力", .choice⟩
theorem rule_450c1c9ee4cc_66 (e : Evidence) :
    review check_450c1c9ee4cc_66 e = outcome check_450c1c9ee4cc_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_450c1c9ee4cc_66.context = .yes ∧ e.party check_450c1c9ee4cc_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_450c1c9ee4cc_66.action = .yes ∧ qualification check_450c1c9ee4cc_66 e = .yes :=
  review_iff check_450c1c9ee4cc_66 e
example : tests check_450c1c9ee4cc_66 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第四十条（节选）　任何个人和单位不得在住宅区内从事犬只经营活动；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b7c0005acd7_40 : Rule :=
  ⟨"任何个人和单位", "任何个人和单位", "", "在住宅区内从事犬只经营活动", .ban⟩
theorem rule_6b7c0005acd7_40 (e : Evidence) :
    review check_6b7c0005acd7_40 e = outcome check_6b7c0005acd7_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b7c0005acd7_40.context = .yes ∧ e.party check_6b7c0005acd7_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b7c0005acd7_40.action = .yes ∧ qualification check_6b7c0005acd7_40 e = .yes :=
  review_iff check_6b7c0005acd7_40 e
example : tests check_6b7c0005acd7_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第七条（节选）　地下管线行业管理部门应当依照有关法律、法规和本条例的规定以及各自职责，对地下管线建设、运行维护和安全等工作实施行业监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7fd25d443ef_7 : Rule :=
  ⟨"地下管线行业管理部门", "地下管线行业管理部门", "", "依照有关法律、法规和本条例的规定以及各自职责，对地下管线建设、运行维护和安全等工作实施行业监管", .duty⟩
theorem rule_c7fd25d443ef_7 (e : Evidence) :
    review check_c7fd25d443ef_7 e = outcome check_c7fd25d443ef_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7fd25d443ef_7.context = .yes ∧ e.party check_c7fd25d443ef_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7fd25d443ef_7.action = .yes ∧ qualification check_c7fd25d443ef_7 e = .yes :=
  review_iff check_c7fd25d443ef_7 e
example : tests check_c7fd25d443ef_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第十三条（节选）　建设单位应当根据数据资料，组织现场详查，形成现状资料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7fd25d443ef_13 : Rule :=
  ⟨"建设单位", "建设单位", "", "根据数据资料，组织现场详查，形成现状资料", .duty⟩
theorem rule_c7fd25d443ef_13 (e : Evidence) :
    review check_c7fd25d443ef_13 e = outcome check_c7fd25d443ef_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7fd25d443ef_13.context = .yes ∧ e.party check_c7fd25d443ef_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7fd25d443ef_13.action = .yes ∧ qualification check_c7fd25d443ef_13 e = .yes :=
  review_iff check_c7fd25d443ef_13 e
example : tests check_c7fd25d443ef_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十二条（节选）　基本农田保护区一经划定，任何单位和个人不得擅自改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec16154cc421_12 : Rule :=
  ⟨"基本农田保护区一经划定", "任何单位和个人", "擅自", "改变或者占用", .ban⟩
theorem rule_ec16154cc421_12 (e : Evidence) :
    review check_ec16154cc421_12 e = outcome check_ec16154cc421_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec16154cc421_12.context = .yes ∧ e.party check_ec16154cc421_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec16154cc421_12.action = .yes ∧ qualification check_ec16154cc421_12 e = .yes :=
  review_iff check_ec16154cc421_12 e
example : tests check_ec16154cc421_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十条（节选）　履带车、铁轮车或者超重、超高、超长、超宽的车辆确需在城市道路上行驶的，应当经行政审批部门依法批准，采取必要的保护措施，并按照公安机关交通管理部门指定的时间、路线行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a706f4520460_20 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长、超宽的车辆确需在城市道路上行驶的，", "本分句依上下文确定的适用主体", "", "经行政审批部门依法批准，采取必要的保护措施，并按照公安机关交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_a706f4520460_20 (e : Evidence) :
    review check_a706f4520460_20 e = outcome check_a706f4520460_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a706f4520460_20.context = .yes ∧ e.party check_a706f4520460_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a706f4520460_20.action = .yes ∧ qualification check_a706f4520460_20 e = .yes :=
  review_iff check_a706f4520460_20 e
example : tests check_a706f4520460_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第三十九条（节选）　户外广告或者牌匾设施倒塌、坠落造成他人人身伤害或者财产损失的，设置人应当依法承担赔偿责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c37f3c31ecf_39 : Rule :=
  ⟨"户外广告或者牌匾设施倒塌、坠落造成他人人身伤害或者财产损失的，设置人", "本分句依上下文确定的适用主体", "依法", "承担赔偿责任", .duty⟩
theorem rule_1c37f3c31ecf_39 (e : Evidence) :
    review check_1c37f3c31ecf_39 e = outcome check_1c37f3c31ecf_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c37f3c31ecf_39.context = .yes ∧ e.party check_1c37f3c31ecf_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c37f3c31ecf_39.action = .yes ∧ qualification check_1c37f3c31ecf_39 e = .yes :=
  review_iff check_1c37f3c31ecf_39 e
example : tests check_1c37f3c31ecf_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第五十四条（节选）　必要时，行政监督部门可以责令暂停招标投标活动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4f65ec0abb4_54 : Rule :=
  ⟨"必要时", "行政监督部门", "", "责令暂停招标投标活动", .choice⟩
theorem rule_c4f65ec0abb4_54 (e : Evidence) :
    review check_c4f65ec0abb4_54 e = outcome check_c4f65ec0abb4_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4f65ec0abb4_54.context = .yes ∧ e.party check_c4f65ec0abb4_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4f65ec0abb4_54.action = .yes ∧ qualification check_c4f65ec0abb4_54 e = .yes :=
  review_iff check_c4f65ec0abb4_54 e
example : tests check_c4f65ec0abb4_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第三十条（节选）　国家机关办公建筑和大型公共建筑的所有权人、使用权人，应当保证节能监测系统正常运行，并与住房城乡建设行政主管部门的节能监测系统联网，实时上传分项能耗数据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dc7230bb69a_30 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人、使用权人，", "本分句依上下文确定的适用主体", "", "保证节能监测系统正常运行，并与住房城乡建设行政主管部门的节能监测系统联网，实时上传分项能耗数据", .duty⟩
theorem rule_9dc7230bb69a_30 (e : Evidence) :
    review check_9dc7230bb69a_30 e = outcome check_9dc7230bb69a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc7230bb69a_30.context = .yes ∧ e.party check_9dc7230bb69a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc7230bb69a_30.action = .yes ∧ qualification check_9dc7230bb69a_30 e = .yes :=
  review_iff check_9dc7230bb69a_30 e
example : tests check_9dc7230bb69a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第三条（节选）　凡在本市油区内从事石油、天然气资源勘探、开采、厂际管道输送的企业（以下简称油气企业）以及油区内的单位和个人，应当遵守本规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf3ea7570375_3 : Rule :=
  ⟨"凡在本市油区内从事石油、天然气资源勘探、开采、厂际管道输送的企业（以下简称油气企业）以及油区内的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本规定", .duty⟩
theorem rule_cf3ea7570375_3 (e : Evidence) :
    review check_cf3ea7570375_3 e = outcome check_cf3ea7570375_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf3ea7570375_3.context = .yes ∧ e.party check_cf3ea7570375_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf3ea7570375_3.action = .yes ∧ qualification check_cf3ea7570375_3 e = .yes :=
  review_iff check_cf3ea7570375_3 e
example : tests check_cf3ea7570375_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第九条（节选）　上级人民政府应当与下级人民政府签订年度消防工作责任书，确定消防工作责任目标，并对完成情况进行考核；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e20130375a1_9 : Rule :=
  ⟨"上级人民政府", "上级人民政府", "", "与下级人民政府签订年度消防工作责任书，确定消防工作责任目标，并对完成情况进行考核", .duty⟩
theorem rule_7e20130375a1_9 (e : Evidence) :
    review check_7e20130375a1_9 e = outcome check_7e20130375a1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e20130375a1_9.context = .yes ∧ e.party check_7e20130375a1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e20130375a1_9.action = .yes ∧ qualification check_7e20130375a1_9 e = .yes :=
  review_iff check_7e20130375a1_9 e
example : tests check_7e20130375a1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三十三条（节选）　电梯检验应当由依法核准的特种设备检验机构进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67190466cbb5_33 : Rule :=
  ⟨"电梯检验", "本分句依上下文确定的适用主体", "", "由依法核准的特种设备检验机构进行", .duty⟩
theorem rule_67190466cbb5_33 (e : Evidence) :
    review check_67190466cbb5_33 e = outcome check_67190466cbb5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_67190466cbb5_33.context = .yes ∧ e.party check_67190466cbb5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67190466cbb5_33.action = .yes ∧ qualification check_67190466cbb5_33 e = .yes :=
  review_iff check_67190466cbb5_33 e
example : tests check_67190466cbb5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十六条（节选）　供电企业计划停电，应当按照规定提前通知电梯使用管理单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67190466cbb5_46 : Rule :=
  ⟨"供电企业计划停电，", "本分句依上下文确定的适用主体", "", "按照规定提前通知电梯使用管理单位", .duty⟩
theorem rule_67190466cbb5_46 (e : Evidence) :
    review check_67190466cbb5_46 e = outcome check_67190466cbb5_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_67190466cbb5_46.context = .yes ∧ e.party check_67190466cbb5_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67190466cbb5_46.action = .yes ∧ qualification check_67190466cbb5_46 e = .yes :=
  review_iff check_67190466cbb5_46 e
example : tests check_67190466cbb5_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十四条（节选）　各级社会治安综合治理中心应当实行矛盾纠纷分级分类管理，建立重点矛盾纠纷预警机制，规范预警信息交办、核查、处置、反馈、督办流程，及时向属地、属事单位提示风险，实现矛盾纠纷早发现、早预防。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20d9fd2edc59_24 : Rule :=
  ⟨"各级社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "实行矛盾纠纷分级分类管理，建立重点矛盾纠纷预警机制，规范预警信息交办、核查、处置、反馈、督办流程，及时向属地、属事单位提示风险，实现矛盾纠纷早发现、早预防", .duty⟩
theorem rule_20d9fd2edc59_24 (e : Evidence) :
    review check_20d9fd2edc59_24 e = outcome check_20d9fd2edc59_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_20d9fd2edc59_24.context = .yes ∧ e.party check_20d9fd2edc59_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20d9fd2edc59_24.action = .yes ∧ qualification check_20d9fd2edc59_24 e = .yes :=
  review_iff check_20d9fd2edc59_24 e
example : tests check_20d9fd2edc59_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
