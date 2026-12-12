import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十七条（节选）　公用企事业单位不得将工程规划审批和施工审批作为办理用水、用电、用气、通信的前置条件，不得设置与技术规范无关等非必要前置条件。
两项禁止
-/
def check_0d0b2a2cfba9_17 : Branch := ⟨.bb, "", "公用企事业单位", "将工程规划审批和施工审批作为办理用水、用电、用气、通信的前置条件", "设置与技术规范无关等非必要前置条件"⟩
theorem rule_0d0b2a2cfba9_17 (e) :
    evaluate check_0d0b2a2cfba9_17 e = .opposed ↔ Violated check_0d0b2a2cfba9_17 e :=
  conflict_iff _ _
example : tests check_0d0b2a2cfba9_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十三条（节选）　对债务企业通过转移财产、虚假破产、恶意拖欠等方式逃避债务、影响债权人债权实现的，公安机关、人民检察院、人民法院应当按照职责分工，依法追究其法律责任。
分句条件义务
-/
def check_ca920355f6b8_43 : Branch := ⟨.d, "对债务企业通过转移财产、虚假破产、恶意拖欠等方式逃避债务、影响债权人债权实现的", "公安机关、人民检察院、人民法院", "按照职责分工，依法追究其法律责任", ""⟩
theorem rule_ca920355f6b8_43 (e) :
    evaluate check_ca920355f6b8_43 e = .opposed ↔ Violated check_ca920355f6b8_43 e :=
  conflict_iff _ _
example : tests check_ca920355f6b8_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第十八条（节选）　拒不改正的，应当报告环境卫生主管部门。
分句条件义务
-/
def check_cf4c0f4f1741_18 : Branch := ⟨.d, "拒不改正的", "", "报告环境卫生主管部门", ""⟩
theorem rule_cf4c0f4f1741_18 (e) :
    evaluate check_cf4c0f4f1741_18 e = .opposed ↔ Violated check_cf4c0f4f1741_18 e :=
  conflict_iff _ _
example : tests check_cf4c0f4f1741_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第二十二条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过论证会、听证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_91a94061c1d1_22 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过论证会、听证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_91a94061c1d1_22 (e) :
    evaluate check_91a94061c1d1_22 e = .opposed ↔ Violated check_91a94061c1d1_22 e :=
  conflict_iff _ _
example : tests check_91a94061c1d1_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第十二条（节选）　任何单位和个人应当尊重市容和环境卫生工作人员的劳动，不得妨碍、阻挠市容和环境卫生工作人员履行职务。
义务与禁止
-/
def check_e4f9fb83b21e_12 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生工作人员的劳动", "妨碍、阻挠市容和环境卫生工作人员履行职务"⟩
theorem rule_e4f9fb83b21e_12 (e) :
    evaluate check_e4f9fb83b21e_12 e = .opposed ↔ Violated check_e4f9fb83b21e_12 e :=
  conflict_iff _ _
example : tests check_e4f9fb83b21e_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第十五条（节选）　通过有交通信号灯的人行横道时，应当按照交通信号灯指示通行；
分句条件义务
-/
def check_33f646c2e048_15 : Branch := ⟨.d, "通过有交通信号灯的人行横道时", "", "按照交通信号灯指示通行", ""⟩
theorem rule_33f646c2e048_15 (e) :
    evaluate check_33f646c2e048_15 e = .opposed ↔ Violated check_33f646c2e048_15 e :=
  conflict_iff _ _
example : tests check_33f646c2e048_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十一条（节选）　投诉、举报事项不属于其职责的，应当及时移送有关机关处理。
分句条件义务
-/
def check_4ea2c4fcaf04_11 : Branch := ⟨.d, "投诉、举报事项不属于其职责的", "", "及时移送有关机关处理", ""⟩
theorem rule_4ea2c4fcaf04_11 (e) :
    evaluate check_4ea2c4fcaf04_11 e = .opposed ↔ Violated check_4ea2c4fcaf04_11 e :=
  conflict_iff _ _
example : tests check_4ea2c4fcaf04_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十二条（节选）　暴雨灾害应急响应结束后，市、县（市、区）人民政府应当对灾害损失、灾害原因等情况进行调查评估，根据调查评估情况有序推动避险搬迁工作。
分句条件义务
-/
def check_4ea2c4fcaf04_32 : Branch := ⟨.d, "暴雨灾害应急响应结束后", "市、县（市、区）人民政府", "对灾害损失、灾害原因等情况进行调查评估，根据调查评估情况有序推动避险搬迁工作", ""⟩
theorem rule_4ea2c4fcaf04_32 (e) :
    evaluate check_4ea2c4fcaf04_32 e = .opposed ↔ Violated check_4ea2c4fcaf04_32 e :=
  conflict_iff _ _
example : tests check_4ea2c4fcaf04_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第十三条（节选）　决定提前进入或者延后结束森林特别防护期的，应当向社会公布，并报市人民政府森林防灭火指挥部备案。
条件下的两项义务
-/
def check_5a80f99b64eb_13 : Branch := ⟨.dd, "决定提前进入或者延后结束森林特别防护期的", "", "向社会公布", "报市人民政府森林防灭火指挥部备案"⟩
theorem rule_5a80f99b64eb_13 (e) :
    evaluate check_5a80f99b64eb_13 e = .opposed ↔ Violated check_5a80f99b64eb_13 e :=
  conflict_iff _ _
example : tests check_5a80f99b64eb_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第二十条（节选）　被检查单位应当积极配合，不得阻挠、妨碍检查活动。
义务与禁止
-/
def check_5a80f99b64eb_20 : Branch := ⟨.db, "", "被检查单位", "积极配合", "阻挠、妨碍检查活动"⟩
theorem rule_5a80f99b64eb_20 (e) :
    evaluate check_5a80f99b64eb_20 e = .opposed ↔ Violated check_5a80f99b64eb_20 e :=
  conflict_iff _ _
example : tests check_5a80f99b64eb_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第六条（节选）　水行政部门编制河道采砂规划时，应当征求同级自然资源、交通运输、农业农村、林业、生态环境、海事、航道等部门意见，并公开征求公众意见。
条件下的两项义务
-/
def check_bb723ed03acb_6 : Branch := ⟨.dd, "水行政部门编制河道采砂规划时", "", "征求同级自然资源、交通运输、农业农村、林业、生态环境、海事、航道等部门意见", "公开征求公众意见"⟩
theorem rule_bb723ed03acb_6 (e) :
    evaluate check_bb723ed03acb_6 e = .opposed ↔ Violated check_bb723ed03acb_6 e :=
  conflict_iff _ _
example : tests check_bb723ed03acb_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第十八条（节选）　在河道管理范围内运输依法开采的河砂的，水行政部门应当在采砂现场及时核发河砂合法来源证明，不得收取费用。
条件下的义务与禁止
-/
def check_bb723ed03acb_18 : Branch := ⟨.db, "在河道管理范围内运输依法开采的河砂的", "水行政部门", "在采砂现场及时核发河砂合法来源证明", "收取费用"⟩
theorem rule_bb723ed03acb_18 (e) :
    evaluate check_bb723ed03acb_18 e = .opposed ↔ Violated check_bb723ed03acb_18 e :=
  conflict_iff _ _
example : tests check_bb723ed03acb_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第二十二条（节选）　采砂人停止采砂后，应当按照原许可机关的要求将所有采砂作业工具撤离作业现场，并按照河道清理修复方案对作业现场进行清理、修复。
条件下的两项义务
-/
def check_bb723ed03acb_22 : Branch := ⟨.dd, "采砂人停止采砂后", "", "按照原许可机关的要求将所有采砂作业工具撤离作业现场", "按照河道清理修复方案对作业现场进行清理、修复"⟩
theorem rule_bb723ed03acb_22 (e) :
    evaluate check_bb723ed03acb_22 e = .opposed ↔ Violated check_bb723ed03acb_22 e :=
  conflict_iff _ _
example : tests check_bb723ed03acb_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第二十三条（节选）　有关单位或者个人应当配合监督检查工作，不得拒绝或者阻碍行政执法人员依法执行公务。
义务与禁止
-/
def check_bb723ed03acb_23 : Branch := ⟨.db, "", "有关单位或者个人", "配合监督检查工作", "拒绝或者阻碍行政执法人员依法执行公务"⟩
theorem rule_bb723ed03acb_23 (e) :
    evaluate check_bb723ed03acb_23 e = .opposed ↔ Violated check_bb723ed03acb_23 e :=
  conflict_iff _ _
example : tests check_bb723ed03acb_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十七条（节选）　歪曲、贬损红色资源或者谣传红色资源不良信息的，红色资源的管理机构或者保护责任人应当及时制止。
分句条件义务
-/
def check_dc5c40e35aa3_37 : Branch := ⟨.d, "歪曲、贬损红色资源或者谣传红色资源不良信息的", "红色资源的管理机构或者保护责任人", "及时制止", ""⟩
theorem rule_dc5c40e35aa3_37 (e) :
    evaluate check_dc5c40e35aa3_37 e = .opposed ↔ Violated check_dc5c40e35aa3_37 e :=
  conflict_iff _ _
example : tests check_dc5c40e35aa3_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
