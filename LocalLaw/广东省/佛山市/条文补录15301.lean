import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十八条（节选）　社会力量开展“互联网＋养老”的相关情况，应当统一接入养老服务信息共享平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb2e96c044b7_58 : Rule :=
  ⟨"社会力量开展“互联网＋养老”的相关情况，", "本分句依上下文确定的适用主体", "", "统一接入养老服务信息共享平台", .duty⟩
theorem rule_cb2e96c044b7_58 (e : Evidence) :
    review check_cb2e96c044b7_58 e = outcome check_cb2e96c044b7_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb2e96c044b7_58.context = .yes ∧ e.party check_cb2e96c044b7_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb2e96c044b7_58.action = .yes ∧ qualification check_cb2e96c044b7_58 e = .yes :=
  review_iff check_cb2e96c044b7_58 e
example : tests check_cb2e96c044b7_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第七条（节选）　市场开办者或者市场服务管理机构应当明确本批发市场的消防安全管理人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19ca93178b8b_7 : Rule :=
  ⟨"市场开办者或者市场服务管理机构", "市场开办者或者市场服务管理机构", "", "明确本批发市场的消防安全管理人", .duty⟩
theorem rule_19ca93178b8b_7 (e : Evidence) :
    review check_19ca93178b8b_7 e = outcome check_19ca93178b8b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_19ca93178b8b_7.context = .yes ∧ e.party check_19ca93178b8b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19ca93178b8b_7.action = .yes ∧ qualification check_19ca93178b8b_7 e = .yes :=
  review_iff check_19ca93178b8b_7 e
example : tests check_19ca93178b8b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十七条（节选）　动火审批手续应当注明动火地点、时间、动火作业人、现场监管人、批准人和消防安全措施等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19ca93178b8b_17 : Rule :=
  ⟨"动火审批手续", "本分句依上下文确定的适用主体", "", "注明动火地点、时间、动火作业人、现场监管人、批准人和消防安全措施等事项", .duty⟩
theorem rule_19ca93178b8b_17 (e : Evidence) :
    review check_19ca93178b8b_17 e = outcome check_19ca93178b8b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_19ca93178b8b_17.context = .yes ∧ e.party check_19ca93178b8b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19ca93178b8b_17.action = .yes ∧ qualification check_19ca93178b8b_17 e = .yes :=
  review_iff check_19ca93178b8b_17 e
example : tests check_19ca93178b8b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十五条（节选）　符合条件的重度肢体残疾人申请居家康复、社区康复，对由定点医疗机构提供康复服务所产生的康复费用，区人民政府可以给予财政补贴。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad368ed28607_15 : Rule :=
  ⟨"符合条件的重度肢体残疾人申请居家康复、社区康复，对由定点医疗机构提供康复服务所产生的康复费用", "区人民政府", "", "给予财政补贴", .choice⟩
theorem rule_ad368ed28607_15 (e : Evidence) :
    review check_ad368ed28607_15 e = outcome check_ad368ed28607_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad368ed28607_15.context = .yes ∧ e.party check_ad368ed28607_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad368ed28607_15.action = .yes ∧ qualification check_ad368ed28607_15 e = .yes :=
  review_iff check_ad368ed28607_15 e
example : tests check_ad368ed28607_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十二条（节选）　向河涌排放含热废水，应当采取措施，保证河涌水的水温符合水环境质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0cb29cc9591_22 : Rule :=
  ⟨"向河涌排放含热废水，", "本分句依上下文确定的适用主体", "", "采取措施，保证河涌水的水温符合水环境质量标准", .duty⟩
theorem rule_a0cb29cc9591_22 (e : Evidence) :
    review check_a0cb29cc9591_22 e = outcome check_a0cb29cc9591_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0cb29cc9591_22.context = .yes ∧ e.party check_a0cb29cc9591_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0cb29cc9591_22.action = .yes ∧ qualification check_a0cb29cc9591_22 e = .yes :=
  review_iff check_a0cb29cc9591_22 e
example : tests check_a0cb29cc9591_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十二条（节选）　货运源头单位的装载配载工作人员应当按照规定装载配载、计重、开具装载配载证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55ea5c3b1fac_12 : Rule :=
  ⟨"货运源头单位的装载配载工作人员", "货运源头单位的装载配载工作人员", "", "按照规定装载配载、计重、开具装载配载证明", .duty⟩
theorem rule_55ea5c3b1fac_12 (e : Evidence) :
    review check_55ea5c3b1fac_12 e = outcome check_55ea5c3b1fac_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_55ea5c3b1fac_12.context = .yes ∧ e.party check_55ea5c3b1fac_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55ea5c3b1fac_12.action = .yes ∧ qualification check_55ea5c3b1fac_12 e = .yes :=
  review_iff check_55ea5c3b1fac_12 e
example : tests check_55ea5c3b1fac_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十七条（节选）　交通运输主管部门、公安机关应当根据本行政区域内公路路网结构和货物运输车通行流量的分析，制定执勤计划，并依法实施监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55ea5c3b1fac_17 : Rule :=
  ⟨"交通运输主管部门、公安机关", "交通运输主管部门、公安机关", "", "根据本行政区域内公路路网结构和货物运输车通行流量的分析，制定执勤计划，并依法实施监督检查", .duty⟩
theorem rule_55ea5c3b1fac_17 (e : Evidence) :
    review check_55ea5c3b1fac_17 e = outcome check_55ea5c3b1fac_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_55ea5c3b1fac_17.context = .yes ∧ e.party check_55ea5c3b1fac_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55ea5c3b1fac_17.action = .yes ∧ qualification check_55ea5c3b1fac_17 e = .yes :=
  review_iff check_55ea5c3b1fac_17 e
example : tests check_55ea5c3b1fac_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第十九条（节选）　市、区人民政府应当通过规划建设、政府购买服务等形式，保障货物卸载的场地需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55ea5c3b1fac_19 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "通过规划建设、政府购买服务等形式，保障货物卸载的场地需求", .duty⟩
theorem rule_55ea5c3b1fac_19 (e : Evidence) :
    review check_55ea5c3b1fac_19 e = outcome check_55ea5c3b1fac_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_55ea5c3b1fac_19.context = .yes ∧ e.party check_55ea5c3b1fac_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55ea5c3b1fac_19.action = .yes ∧ qualification check_55ea5c3b1fac_19 e = .yes :=
  review_iff check_55ea5c3b1fac_19 e
example : tests check_55ea5c3b1fac_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第二十条（节选）　违法超限超载的货物运输车辆，属于非法拼装改装的，交通运输主管部门、公安机关应当将涉及货物运输车辆生产、销售或改装单位的信息，及时告知有关行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55ea5c3b1fac_20 : Rule :=
  ⟨"违法超限超载的货物运输车辆，属于非法拼装改装的", "交通运输主管部门、公安机关", "", "将涉及货物运输车辆生产、销售或改装单位的信息，及时告知有关行政主管部门", .duty⟩
theorem rule_55ea5c3b1fac_20 (e : Evidence) :
    review check_55ea5c3b1fac_20 e = outcome check_55ea5c3b1fac_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_55ea5c3b1fac_20.context = .yes ∧ e.party check_55ea5c3b1fac_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55ea5c3b1fac_20.action = .yes ∧ qualification check_55ea5c3b1fac_20 e = .yes :=
  review_iff check_55ea5c3b1fac_20 e
example : tests check_55ea5c3b1fac_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第十二条（节选）　非经营性自建房转为经营性自建房的，安全责任人在办理相关经营许可、开展经营活动前，应当依法依规取得房屋安全鉴定合格证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9b4d559a1b3_12 : Rule :=
  ⟨"非经营性自建房转为经营性自建房的，安全责任人在办理相关经营许可、开展经营活动前，", "本分句依上下文确定的适用主体", "依法", "依规取得房屋安全鉴定合格证明", .duty⟩
theorem rule_e9b4d559a1b3_12 (e : Evidence) :
    review check_e9b4d559a1b3_12 e = outcome check_e9b4d559a1b3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9b4d559a1b3_12.context = .yes ∧ e.party check_e9b4d559a1b3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9b4d559a1b3_12.action = .yes ∧ qualification check_e9b4d559a1b3_12 e = .yes :=
  review_iff check_e9b4d559a1b3_12 e
example : tests check_e9b4d559a1b3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
