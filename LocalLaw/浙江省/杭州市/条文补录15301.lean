import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第三十二条（节选）　乡镇人民政府可以采取保险费补贴等方式，鼓励乡村建设工匠购买建筑施工意外伤害等保险，防范施工风险。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5495c42a799_32 : Rule :=
  ⟨"乡镇人民政府", "乡镇人民政府", "", "采取保险费补贴等方式，鼓励乡村建设工匠购买建筑施工意外伤害等保险，防范施工风险", .choice⟩
theorem rule_b5495c42a799_32 (e : Evidence) :
    review check_b5495c42a799_32 e = outcome check_b5495c42a799_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5495c42a799_32.context = .yes ∧ e.party check_b5495c42a799_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5495c42a799_32.action = .yes ∧ qualification check_b5495c42a799_32 e = .yes :=
  review_iff check_b5495c42a799_32 e
example : tests check_b5495c42a799_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第二十八条（节选）　重大会展活动期间，公安机关交通管理部门根据道路和交通流量的具体情况，可以采取交通管制措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4334ea68a10f_28 : Rule :=
  ⟨"重大会展活动期间，公安机关交通管理部门根据道路和交通流量的具体情况，", "本分句依上下文确定的适用主体", "", "采取交通管制措施", .choice⟩
theorem rule_4334ea68a10f_28 (e : Evidence) :
    review check_4334ea68a10f_28 e = outcome check_4334ea68a10f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4334ea68a10f_28.context = .yes ∧ e.party check_4334ea68a10f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4334ea68a10f_28.action = .yes ∧ qualification check_4334ea68a10f_28 e = .yes :=
  review_iff check_4334ea68a10f_28 e
example : tests check_4334ea68a10f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三条（节选）　健康促进工作应当坚持以提高人民健康水平为核心，把人民健康放在优先发展的战略地位，将健康理念融入各项政策；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7979d994ea1_3 : Rule :=
  ⟨"健康促进工作", "健康促进工作", "", "坚持以提高人民健康水平为核心，把人民健康放在优先发展的战略地位，将健康理念融入各项政策", .duty⟩
theorem rule_f7979d994ea1_3 (e : Evidence) :
    review check_f7979d994ea1_3 e = outcome check_f7979d994ea1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7979d994ea1_3.context = .yes ∧ e.party check_f7979d994ea1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7979d994ea1_3.action = .yes ∧ qualification check_f7979d994ea1_3 e = .yes :=
  review_iff check_f7979d994ea1_3 e
example : tests check_f7979d994ea1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第七条（节选）　市和区、县（市）人民政府应当完善以公立医疗卫生机构为主体、社会举办的医疗卫生机构为重要补充的医疗卫生服务体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7979d994ea1_7 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "完善以公立医疗卫生机构为主体、社会举办的医疗卫生机构为重要补充的医疗卫生服务体系", .duty⟩
theorem rule_f7979d994ea1_7 (e : Evidence) :
    review check_f7979d994ea1_7 e = outcome check_f7979d994ea1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7979d994ea1_7.context = .yes ∧ e.party check_f7979d994ea1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7979d994ea1_7.action = .yes ∧ qualification check_f7979d994ea1_7 e = .yes :=
  review_iff check_f7979d994ea1_7 e
example : tests check_f7979d994ea1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十二条（节选）　市和区、县（市）人民政府应当加强中医药服务体系建设，按照有关规定将中医药适宜技术纳入基本医疗卫生服务，推动中西医相互补充、协调发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7979d994ea1_12 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "加强中医药服务体系建设，按照有关规定将中医药适宜技术纳入基本医疗卫生服务，推动中西医相互补充、协调发展", .duty⟩
theorem rule_f7979d994ea1_12 (e : Evidence) :
    review check_f7979d994ea1_12 e = outcome check_f7979d994ea1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7979d994ea1_12.context = .yes ∧ e.party check_f7979d994ea1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7979d994ea1_12.action = .yes ∧ qualification check_f7979d994ea1_12 e = .yes :=
  review_iff check_f7979d994ea1_12 e
example : tests check_f7979d994ea1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第三十一条（节选）　市和区、县（市）人民政府应当将伤害预防融入安全生产、交通安全、公共场所安全等城乡建设和治理领域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7979d994ea1_31 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "将伤害预防融入安全生产、交通安全、公共场所安全等城乡建设和治理领域", .duty⟩
theorem rule_f7979d994ea1_31 (e : Evidence) :
    review check_f7979d994ea1_31 e = outcome check_f7979d994ea1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7979d994ea1_31.context = .yes ∧ e.party check_f7979d994ea1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7979d994ea1_31.action = .yes ∧ qualification check_f7979d994ea1_31 e = .yes :=
  review_iff check_f7979d994ea1_31 e
example : tests check_f7979d994ea1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四十七条（节选）　研究型医院或者计划建设研究型医院的医疗机构应当按照有关规定，每年自主安排一定比例的经费用于科研投入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7979d994ea1_47 : Rule :=
  ⟨"研究型医院或者计划建设研究型医院的医疗机构", "研究型医院或者计划建设研究型医院的医疗机构", "", "按照有关规定，每年自主安排一定比例的经费用于科研投入", .duty⟩
theorem rule_f7979d994ea1_47 (e : Evidence) :
    review check_f7979d994ea1_47 e = outcome check_f7979d994ea1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7979d994ea1_47.context = .yes ∧ e.party check_f7979d994ea1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7979d994ea1_47.action = .yes ∧ qualification check_f7979d994ea1_47 e = .yes :=
  review_iff check_f7979d994ea1_47 e
example : tests check_f7979d994ea1_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第四十四条（节选）　相关部门接到报告后应当及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_817154cf3755_44 : Rule :=
  ⟨"相关部门接到报告后", "本分句依上下文确定的适用主体", "", "及时处理", .duty⟩
theorem rule_817154cf3755_44 (e : Evidence) :
    review check_817154cf3755_44 e = outcome check_817154cf3755_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_817154cf3755_44.context = .yes ∧ e.party check_817154cf3755_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_817154cf3755_44.action = .yes ∧ qualification check_817154cf3755_44 e = .yes :=
  review_iff check_817154cf3755_44 e
example : tests check_817154cf3755_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第八条（节选）　警务辅助人员用人额度应当与经济社会发展水平、社会治安状况和警力配备情况相适应，并且按照有关规定实行动态调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9024af08017_8 : Rule :=
  ⟨"警务辅助人员用人额度", "本分句依上下文确定的适用主体", "", "与经济社会发展水平、社会治安状况和警力配备情况相适应，并且按照有关规定实行动态调整", .duty⟩
theorem rule_b9024af08017_8 (e : Evidence) :
    review check_b9024af08017_8 e = outcome check_b9024af08017_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9024af08017_8.context = .yes ∧ e.party check_b9024af08017_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9024af08017_8.action = .yes ∧ qualification check_b9024af08017_8 e = .yes :=
  review_iff check_b9024af08017_8 e
example : tests check_b9024af08017_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第十七条（节选）　公安机关应当按照规定为警务辅助人员配发统一的、区别于人民警察的工作证件、服装和标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b9024af08017_17 : Rule :=
  ⟨"公安机关", "公安机关", "", "按照规定为警务辅助人员配发统一的、区别于人民警察的工作证件、服装和标识", .duty⟩
theorem rule_b9024af08017_17 (e : Evidence) :
    review check_b9024af08017_17 e = outcome check_b9024af08017_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9024af08017_17.context = .yes ∧ e.party check_b9024af08017_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9024af08017_17.action = .yes ∧ qualification check_b9024af08017_17 e = .yes :=
  review_iff check_b9024af08017_17 e
example : tests check_b9024af08017_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四十三条（节选）　市和区、县（市）人民政府确定的房屋征收范围和作出的征收决定、补偿决定，未经法定程序不得改变。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_054605e2efb7_43 : Rule :=
  ⟨"市和区、县（市）人民政府确定的房屋征收范围和作出的征收决定、补偿决定", "未经法定程序", "", "改变", .ban⟩
theorem rule_054605e2efb7_43 (e : Evidence) :
    review check_054605e2efb7_43 e = outcome check_054605e2efb7_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_054605e2efb7_43.context = .yes ∧ e.party check_054605e2efb7_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_054605e2efb7_43.action = .yes ∧ qualification check_054605e2efb7_43 e = .yes :=
  review_iff check_054605e2efb7_43 e
example : tests check_054605e2efb7_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十条（节选）　市、县（市）土地行政主管部门应当补充签订土地使用权出让合同，相应调整土地使用权出让金。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05bb26118c4f_20 : Rule :=
  ⟨"市、县（市）土地行政主管部门", "市、县（市）土地行政主管部门", "", "补充签订土地使用权出让合同，相应调整土地使用权出让金", .duty⟩
theorem rule_05bb26118c4f_20 (e : Evidence) :
    review check_05bb26118c4f_20 e = outcome check_05bb26118c4f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_05bb26118c4f_20.context = .yes ∧ e.party check_05bb26118c4f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05bb26118c4f_20.action = .yes ∧ qualification check_05bb26118c4f_20 e = .yes :=
  review_iff check_05bb26118c4f_20 e
example : tests check_05bb26118c4f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第十二条（节选）　市和区、县（市）人民政府应当制定政策措施引进国际领先的技术成果、产业项目、企业，以及人才、资本等要素资源，发展新一代信息技术、高端装备制造、新材料、生物医药等重点产业和人工智能、量子技术、大数据等前沿产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7fbb9fe4361_12 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "制定政策措施引进国际领先的技术成果、产业项目、企业，以及人才、资本等要素资源，发展新一代信息技术、高端装备制造、新材料、生物医药等重点产业和人工智能、量子技术、大数据等前沿产业", .duty⟩
theorem rule_b7fbb9fe4361_12 (e : Evidence) :
    review check_b7fbb9fe4361_12 e = outcome check_b7fbb9fe4361_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7fbb9fe4361_12.context = .yes ∧ e.party check_b7fbb9fe4361_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7fbb9fe4361_12.action = .yes ∧ qualification check_b7fbb9fe4361_12 e = .yes :=
  review_iff check_b7fbb9fe4361_12 e
example : tests check_b7fbb9fe4361_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第二十五条（节选）　城市地下管线因紧急抢修需要临时占用或者挖掘道路的，管线产权单位可以先行施工，向管线运营维护监督管理部门、城市管理主管部门和公安机关交通管理部门报告，并依法补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1173fc86e5ae_25 : Rule :=
  ⟨"城市地下管线因紧急抢修需要临时占用或者挖掘道路的", "管线产权单位", "", "先行施工，向管线运营维护监督管理部门、城市管理主管部门和公安机关交通管理部门报告，并依法补办批准手续", .choice⟩
theorem rule_1173fc86e5ae_25 (e : Evidence) :
    review check_1173fc86e5ae_25 e = outcome check_1173fc86e5ae_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1173fc86e5ae_25.context = .yes ∧ e.party check_1173fc86e5ae_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1173fc86e5ae_25.action = .yes ∧ qualification check_1173fc86e5ae_25 e = .yes :=
  review_iff check_1173fc86e5ae_25 e
example : tests check_1173fc86e5ae_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第五条（节选）　公安机关应当会同相关管理部门和消防救援机构建立健全大型群众性活动安全信息通报和执法协作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c25d030c634_5 : Rule :=
  ⟨"公安机关", "公安机关", "", "会同相关管理部门和消防救援机构建立健全大型群众性活动安全信息通报和执法协作机制", .duty⟩
theorem rule_0c25d030c634_5 (e : Evidence) :
    review check_0c25d030c634_5 e = outcome check_0c25d030c634_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c25d030c634_5.context = .yes ∧ e.party check_0c25d030c634_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c25d030c634_5.action = .yes ∧ qualification check_0c25d030c634_5 e = .yes :=
  review_iff check_0c25d030c634_5 e
example : tests check_0c25d030c634_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第七条（节选）　实施安全许可的公安机关应当对承办者开展安全等级评估工作进行指导和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c25d030c634_7 : Rule :=
  ⟨"实施安全许可的公安机关", "实施安全许可的公安机关", "", "对承办者开展安全等级评估工作进行指导和服务", .duty⟩
theorem rule_0c25d030c634_7 (e : Evidence) :
    review check_0c25d030c634_7 e = outcome check_0c25d030c634_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c25d030c634_7.context = .yes ∧ e.party check_0c25d030c634_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c25d030c634_7.action = .yes ∧ qualification check_0c25d030c634_7 e = .yes :=
  review_iff check_0c25d030c634_7 e
example : tests check_0c25d030c634_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第十条（节选）　市和区、县（市）人民政府委托其他法人或者组织承办大型群众性活动的，承办者应当依法向公安机关申请安全许可，并履行安全管理责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c25d030c634_10 : Rule :=
  ⟨"市和区、县（市）人民政府委托其他法人或者组织承办大型群众性活动的，承办者", "本分句依上下文确定的适用主体", "依法", "向公安机关申请安全许可，并履行安全管理责任", .duty⟩
theorem rule_0c25d030c634_10 (e : Evidence) :
    review check_0c25d030c634_10 e = outcome check_0c25d030c634_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c25d030c634_10.context = .yes ∧ e.party check_0c25d030c634_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c25d030c634_10.action = .yes ∧ qualification check_0c25d030c634_10 e = .yes :=
  review_iff check_0c25d030c634_10 e
example : tests check_0c25d030c634_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第二十四条（节选）　对预计参加人数在一千人以上且占用公共场所、城市道路的群众自发形成的聚集活动，区、县（市）人民政府应当组织做好安全管理工作，督促相关主管部门、场所管理单位落实安全措施，积极应用数字化手段及时发布预警信息；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c25d030c634_24 : Rule :=
  ⟨"对预计参加人数在一千人以上且占用公共场所、城市道路的群众自发形成的聚集活动", "区、县（市）人民政府", "", "组织做好安全管理工作，督促相关主管部门、场所管理单位落实安全措施，积极应用数字化手段及时发布预警信息", .duty⟩
theorem rule_0c25d030c634_24 (e : Evidence) :
    review check_0c25d030c634_24 e = outcome check_0c25d030c634_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c25d030c634_24.context = .yes ∧ e.party check_0c25d030c634_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c25d030c634_24.action = .yes ∧ qualification check_0c25d030c634_24 e = .yes :=
  review_iff check_0c25d030c634_24 e
example : tests check_0c25d030c634_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第十二条（节选）　在危险物品生产、储存场所和重大危险源、高压输电线路、输油（汽）管道等场所、设施的安全距离内以及矿区塌陷区域、尾矿库危及区域内，有关部门不得批准建设建（构）筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_818fff0eb814_12 : Rule :=
  ⟨"在危险物品生产、储存场所和重大危险源、高压输电线路、输油（汽）管道等场所、设施的安全距离内以及矿区塌陷区域、尾矿库危及区域内", "有关部门", "", "批准建设建（构）筑物", .ban⟩
theorem rule_818fff0eb814_12 (e : Evidence) :
    review check_818fff0eb814_12 e = outcome check_818fff0eb814_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_818fff0eb814_12.context = .yes ∧ e.party check_818fff0eb814_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_818fff0eb814_12.action = .yes ∧ qualification check_818fff0eb814_12 e = .yes :=
  review_iff check_818fff0eb814_12 e
example : tests check_818fff0eb814_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第六条（节选）　各级政府及其劳动和社会保障、安全生产监督管理、公安、工商、卫生、质量技术监督、司法行政等有关行政管理部门，应当在各自职权范围内支持工会做好劳动法律监督工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b19ab68d1b0c_6 : Rule :=
  ⟨"各级政府及其劳动和社会保障、安全生产监督管理、公安、工商、卫生、质量技术监督、司法行政等有关行政管理部门，", "本分句依上下文确定的适用主体", "", "在各自职权范围内支持工会做好劳动法律监督工作", .duty⟩
theorem rule_b19ab68d1b0c_6 (e : Evidence) :
    review check_b19ab68d1b0c_6 e = outcome check_b19ab68d1b0c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b19ab68d1b0c_6.context = .yes ∧ e.party check_b19ab68d1b0c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b19ab68d1b0c_6.action = .yes ∧ qualification check_b19ab68d1b0c_6 e = .yes :=
  review_iff check_b19ab68d1b0c_6 e
example : tests check_b19ab68d1b0c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第二十一条（节选）　有关行政管理部门应当及时依法作出处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b19ab68d1b0c_21 : Rule :=
  ⟨"有关行政管理部门", "有关行政管理部门", "及时", "依法作出处理", .duty⟩
theorem rule_b19ab68d1b0c_21 (e : Evidence) :
    review check_b19ab68d1b0c_21 e = outcome check_b19ab68d1b0c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b19ab68d1b0c_21.context = .yes ∧ e.party check_b19ab68d1b0c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b19ab68d1b0c_21.action = .yes ∧ qualification check_b19ab68d1b0c_21 e = .yes :=
  review_iff check_b19ab68d1b0c_21 e
example : tests check_b19ab68d1b0c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第四条（节选）　被补偿人房屋所在地的区、乡（镇）人民政府（街道办事处）、村（居）民委员会，以及发展和改革、城乡建设、公安、司法、人力资源和社会保障、规划、住房保障和房产管理、工商行政等主管部门，应当依据各自职责，配合、支持国土资源管理部门做好补偿管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba0a3112b7a6_4 : Rule :=
  ⟨"被补偿人房屋所在地的区、乡（镇）人民政府（街道办事处）、村（居）民委员会，以及发展和改革、城乡建设、公安、司法、人力资源和社会保障、规划、住房保障和房产管理、工商行政等主管部门，", "本分句依上下文确定的适用主体", "", "依据各自职责，配合、支持国土资源管理部门做好补偿管理工作", .duty⟩
theorem rule_ba0a3112b7a6_4 (e : Evidence) :
    review check_ba0a3112b7a6_4 e = outcome check_ba0a3112b7a6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba0a3112b7a6_4.context = .yes ∧ e.party check_ba0a3112b7a6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba0a3112b7a6_4.action = .yes ∧ qualification check_ba0a3112b7a6_4 e = .yes :=
  review_iff check_ba0a3112b7a6_4 e
example : tests check_ba0a3112b7a6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第十三条（节选）　被补偿人在补偿决定确定的搬迁期限内未搬迁，又不申请行政复议或者提起行政诉讼的，市国土资源管理部门可以根据补偿人的请求，申请人民法院强制执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba0a3112b7a6_13 : Rule :=
  ⟨"被补偿人在补偿决定确定的搬迁期限内未搬迁，又不申请行政复议或者提起行政诉讼的", "市国土资源管理部门", "", "根据补偿人的请求，申请人民法院强制执行", .choice⟩
theorem rule_ba0a3112b7a6_13 (e : Evidence) :
    review check_ba0a3112b7a6_13 e = outcome check_ba0a3112b7a6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba0a3112b7a6_13.context = .yes ∧ e.party check_ba0a3112b7a6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba0a3112b7a6_13.action = .yes ∧ qualification check_ba0a3112b7a6_13 e = .yes :=
  review_iff check_ba0a3112b7a6_13 e
example : tests check_ba0a3112b7a6_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第四十一条（节选）　有权部门作出责令限期拆除的决定后，当事人逾期不拆除的，可以依法申请人民法院强制拆除。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_614877fca674_41 : Rule :=
  ⟨"有权部门作出责令限期拆除的决定后，当事人逾期不拆除的，", "本分句依上下文确定的适用主体", "依法", "申请人民法院强制拆除", .choice⟩
theorem rule_614877fca674_41 (e : Evidence) :
    review check_614877fca674_41 e = outcome check_614877fca674_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_614877fca674_41.context = .yes ∧ e.party check_614877fca674_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_614877fca674_41.action = .yes ∧ qualification check_614877fca674_41 e = .yes :=
  review_iff check_614877fca674_41 e
example : tests check_614877fca674_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第二条（节选）　房屋属于违法建筑的，应当依照有关法律、法规的规定予以处置；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f55caa1537d5_2 : Rule :=
  ⟨"房屋属于违法建筑的，", "本分句依上下文确定的适用主体", "", "依照有关法律、法规的规定予以处置", .duty⟩
theorem rule_f55caa1537d5_2 (e : Evidence) :
    review check_f55caa1537d5_2 e = outcome check_f55caa1537d5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f55caa1537d5_2.context = .yes ∧ e.party check_f55caa1537d5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f55caa1537d5_2.action = .yes ∧ qualification check_f55caa1537d5_2 e = .yes :=
  review_iff check_f55caa1537d5_2 e
example : tests check_f55caa1537d5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十一条（节选）　本市可以根据需要在重要旅游区（点）设立公安派出机构，依法查处扰乱公共秩序、侵害公民人身财产安全等违法行为。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03816d55ea45_21 : Rule :=
  ⟨"本市", "本分句依上下文确定的适用主体", "", "根据需要在重要旅游区（点）设立公安派出机构，依法查处扰乱公共秩序、侵害公民人身财产安全等违法行为", .choice⟩
theorem rule_03816d55ea45_21 (e : Evidence) :
    review check_03816d55ea45_21 e = outcome check_03816d55ea45_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_03816d55ea45_21.context = .yes ∧ e.party check_03816d55ea45_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03816d55ea45_21.action = .yes ∧ qualification check_03816d55ea45_21 e = .yes :=
  review_iff check_03816d55ea45_21 e
example : tests check_03816d55ea45_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第二十条（节选）　市和区、县（市）人民政府应当鼓励大型互联网企业和基础电信企业利用技术优势和产业整合能力，向小微企业和创业团队开放平台入口、数据信息、计算能力等资源，提供研发工具、经营管理和市场营销等方面的支持和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7d7a0ce10e0_20 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "鼓励大型互联网企业和基础电信企业利用技术优势和产业整合能力，向小微企业和创业团队开放平台入口、数据信息、计算能力等资源，提供研发工具、经营管理和市场营销等方面的支持和服务", .duty⟩
theorem rule_f7d7a0ce10e0_20 (e : Evidence) :
    review check_f7d7a0ce10e0_20 e = outcome check_f7d7a0ce10e0_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d7a0ce10e0_20.context = .yes ∧ e.party check_f7d7a0ce10e0_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d7a0ce10e0_20.action = .yes ∧ qualification check_f7d7a0ce10e0_20 e = .yes :=
  review_iff check_f7d7a0ce10e0_20 e
example : tests check_f7d7a0ce10e0_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第四十五条（节选）　经济与信息化主管部门应当会同质量技术监督、公安、工商行政管理、城市管理等部门和大数据管理机构，制定智慧经济相关技术、产品、服务在行业发展、行政管理和公共服务等应用领域的规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7d7a0ce10e0_45 : Rule :=
  ⟨"经济与信息化主管部门", "经济与信息化主管部门", "", "会同质量技术监督、公安、工商行政管理、城市管理等部门和大数据管理机构，制定智慧经济相关技术、产品、服务在行业发展、行政管理和公共服务等应用领域的规范", .duty⟩
theorem rule_f7d7a0ce10e0_45 (e : Evidence) :
    review check_f7d7a0ce10e0_45 e = outcome check_f7d7a0ce10e0_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d7a0ce10e0_45.context = .yes ∧ e.party check_f7d7a0ce10e0_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d7a0ce10e0_45.action = .yes ∧ qualification check_f7d7a0ce10e0_45 e = .yes :=
  review_iff check_f7d7a0ce10e0_45 e
example : tests check_f7d7a0ce10e0_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第三十二条（节选）　从事港口经营、水路运输活动的经营者以及水上活动的经营者、管理者或者组织者，应当按照规定及时接收、播发气象灾害及洪水预警信息，做好港口、船舶和水上活动参与者的安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c5fc6d525c75_32 : Rule :=
  ⟨"从事港口经营、水路运输活动的经营者以及水上活动的经营者、管理者或者组织者，", "本分句依上下文确定的适用主体", "", "按照规定及时接收、播发气象灾害及洪水预警信息，做好港口、船舶和水上活动参与者的安全管理工作", .duty⟩
theorem rule_c5fc6d525c75_32 (e : Evidence) :
    review check_c5fc6d525c75_32 e = outcome check_c5fc6d525c75_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5fc6d525c75_32.context = .yes ∧ e.party check_c5fc6d525c75_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5fc6d525c75_32.action = .yes ∧ qualification check_c5fc6d525c75_32 e = .yes :=
  review_iff check_c5fc6d525c75_32 e
example : tests check_c5fc6d525c75_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第二十一条（节选）　对临时建设的相关设施，建设单位应当在施工结束后或者使用期限届满前予以拆除，恢复河湖原状。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71edcb100373_21 : Rule :=
  ⟨"对临时建设的相关设施", "建设单位", "", "在施工结束后或者使用期限届满前予以拆除，恢复河湖原状", .duty⟩
theorem rule_71edcb100373_21 (e : Evidence) :
    review check_71edcb100373_21 e = outcome check_71edcb100373_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_71edcb100373_21.context = .yes ∧ e.party check_71edcb100373_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71edcb100373_21.action = .yes ∧ qualification check_71edcb100373_21 e = .yes :=
  review_iff check_71edcb100373_21 e
example : tests check_71edcb100373_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十八条（节选）　人民法院审理的强制医疗案件，被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师担任其诉讼代理人，为其提供法律帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8f27f9cc890_18 : Rule :=
  ⟨"人民法院审理的强制医疗案件，被申请人或者被告人没有委托诉讼代理人的", "人民法院", "", "通知法律援助机构指派律师担任其诉讼代理人，为其提供法律帮助", .duty⟩
theorem rule_d8f27f9cc890_18 (e : Evidence) :
    review check_d8f27f9cc890_18 e = outcome check_d8f27f9cc890_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8f27f9cc890_18.context = .yes ∧ e.party check_d8f27f9cc890_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8f27f9cc890_18.action = .yes ∧ qualification check_d8f27f9cc890_18 e = .yes :=
  review_iff check_d8f27f9cc890_18 e
example : tests check_d8f27f9cc890_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十二条（节选）　用人单位、房屋出租人、物业服务单位、从事房屋租赁或者职业介绍的中介机构等应当按照规定向公安机关报送流动人口信息，同时告知并协助流动人口申报居住登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2bfdacd0b66_12 : Rule :=
  ⟨"用人单位、房屋出租人、物业服务单位、从事房屋租赁或者职业介绍的中介机构等", "本分句依上下文确定的适用主体", "", "按照规定向公安机关报送流动人口信息，同时告知并协助流动人口申报居住登记", .duty⟩
theorem rule_d2bfdacd0b66_12 (e : Evidence) :
    review check_d2bfdacd0b66_12 e = outcome check_d2bfdacd0b66_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2bfdacd0b66_12.context = .yes ∧ e.party check_d2bfdacd0b66_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2bfdacd0b66_12.action = .yes ∧ qualification check_d2bfdacd0b66_12 e = .yes :=
  review_iff check_d2bfdacd0b66_12 e
example : tests check_d2bfdacd0b66_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第三条（节选）　淳安特别生态功能区保护与发展，应当以千岛湖保护为核心，坚持“共抓大保护、不搞大开发”的理念，遵循市域统筹、科学规划、生态优先、绿色发展和保障民生的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1529ebaba4b_3 : Rule :=
  ⟨"淳安特别生态功能区保护与发展，", "本分句依上下文确定的适用主体", "", "以千岛湖保护为核心，坚持“共抓大保护、不搞大开发”的理念，遵循市域统筹、科学规划、生态优先、绿色发展和保障民生的原则", .duty⟩
theorem rule_a1529ebaba4b_3 (e : Evidence) :
    review check_a1529ebaba4b_3 e = outcome check_a1529ebaba4b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1529ebaba4b_3.context = .yes ∧ e.party check_a1529ebaba4b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1529ebaba4b_3.action = .yes ∧ qualification check_a1529ebaba4b_3 e = .yes :=
  review_iff check_a1529ebaba4b_3 e
example : tests check_a1529ebaba4b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第二十七条（节选）　燃气用户拒不整改的，燃气经营者可以按照供用气合同约定停止供气。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3538b5e4481e_27 : Rule :=
  ⟨"燃气用户拒不整改的", "燃气经营者", "", "按照供用气合同约定停止供气", .choice⟩
theorem rule_3538b5e4481e_27 (e : Evidence) :
    review check_3538b5e4481e_27 e = outcome check_3538b5e4481e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3538b5e4481e_27.context = .yes ∧ e.party check_3538b5e4481e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3538b5e4481e_27.action = .yes ∧ qualification check_3538b5e4481e_27 e = .yes :=
  review_iff check_3538b5e4481e_27 e
example : tests check_3538b5e4481e_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第三十一条（节选）　市人民政府应当统筹规划城市河道、雨水污水管清疏、污水处理厂等污（淤）泥的资源化利用处置基地，提高污（淤）泥资源化利用率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b4232fc984_31 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "统筹规划城市河道、雨水污水管清疏、污水处理厂等污（淤）泥的资源化利用处置基地，提高污（淤）泥资源化利用率", .duty⟩
theorem rule_f0b4232fc984_31 (e : Evidence) :
    review check_f0b4232fc984_31 e = outcome check_f0b4232fc984_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b4232fc984_31.context = .yes ∧ e.party check_f0b4232fc984_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b4232fc984_31.action = .yes ∧ qualification check_f0b4232fc984_31 e = .yes :=
  review_iff check_f0b4232fc984_31 e
example : tests check_f0b4232fc984_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十五条（节选）　人民法院、人民检察院、公安机关、信访工作机构、司法行政部门等应当加强联动配合，定期对各自领域的矛盾纠纷开展会商研判，为矛盾纠纷预防和多元化解工作提供支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_903ecd00d8eb_35 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、信访工作机构、司法行政部门等", "本分句依上下文确定的适用主体", "", "加强联动配合，定期对各自领域的矛盾纠纷开展会商研判，为矛盾纠纷预防和多元化解工作提供支撑", .duty⟩
theorem rule_903ecd00d8eb_35 (e : Evidence) :
    review check_903ecd00d8eb_35 e = outcome check_903ecd00d8eb_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_903ecd00d8eb_35.context = .yes ∧ e.party check_903ecd00d8eb_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_903ecd00d8eb_35.action = .yes ∧ qualification check_903ecd00d8eb_35 e = .yes :=
  review_iff check_903ecd00d8eb_35 e
example : tests check_903ecd00d8eb_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十六条（节选）　人民法院应当依法指派法官采用在线、现场等方式对“共享法庭”开展矛盾纠纷调解进行业务指导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_903ecd00d8eb_36 : Rule :=
  ⟨"人民法院", "人民法院", "依法", "指派法官采用在线、现场等方式对“共享法庭”开展矛盾纠纷调解进行业务指导", .duty⟩
theorem rule_903ecd00d8eb_36 (e : Evidence) :
    review check_903ecd00d8eb_36 e = outcome check_903ecd00d8eb_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_903ecd00d8eb_36.context = .yes ∧ e.party check_903ecd00d8eb_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_903ecd00d8eb_36.action = .yes ∧ qualification check_903ecd00d8eb_36 e = .yes :=
  review_iff check_903ecd00d8eb_36 e
example : tests check_903ecd00d8eb_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十六条（节选）　市和区、县（市）人民政府应当建立市场导向的知识产权筛选评价、供需对接、推广运用、跟踪反馈等机制，推进国有企业、高等院校、科研机构、医疗卫生机构知识产权转化运用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b9eec68d12d_16 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "建立市场导向的知识产权筛选评价、供需对接、推广运用、跟踪反馈等机制，推进国有企业、高等院校、科研机构、医疗卫生机构知识产权转化运用", .duty⟩
theorem rule_4b9eec68d12d_16 (e : Evidence) :
    review check_4b9eec68d12d_16 e = outcome check_4b9eec68d12d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b9eec68d12d_16.context = .yes ∧ e.party check_4b9eec68d12d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b9eec68d12d_16.action = .yes ∧ qualification check_4b9eec68d12d_16 e = .yes :=
  review_iff check_4b9eec68d12d_16 e
example : tests check_4b9eec68d12d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第二十条（节选）　各级财政的支农资金和其他有关资金中应当有一定比例用于农业科学技术创新和农业科学技术成果的推广应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36a13ff6c870_20 : Rule :=
  ⟨"各级财政的支农资金和其他有关资金中", "本分句依上下文确定的适用主体", "", "有一定比例用于农业科学技术创新和农业科学技术成果的推广应用", .duty⟩
theorem rule_36a13ff6c870_20 (e : Evidence) :
    review check_36a13ff6c870_20 e = outcome check_36a13ff6c870_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_36a13ff6c870_20.context = .yes ∧ e.party check_36a13ff6c870_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36a13ff6c870_20.action = .yes ∧ qualification check_36a13ff6c870_20 e = .yes :=
  review_iff check_36a13ff6c870_20 e
example : tests check_36a13ff6c870_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二十条（节选）　在千岛湖配水工程管理范围内，不影响工程安全运行的前提下，确需新建建筑物、构筑物或者其他设施的，应当按照管理权限报水行政主管部门和相关部门审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85b8c9d86de7_20 : Rule :=
  ⟨"在千岛湖配水工程管理范围内，不影响工程安全运行的前提下，确需新建建筑物、构筑物或者其他设施的，", "本分句依上下文确定的适用主体", "", "按照管理权限报水行政主管部门和相关部门审批", .duty⟩
theorem rule_85b8c9d86de7_20 (e : Evidence) :
    review check_85b8c9d86de7_20 e = outcome check_85b8c9d86de7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b8c9d86de7_20.context = .yes ∧ e.party check_85b8c9d86de7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b8c9d86de7_20.action = .yes ∧ qualification check_85b8c9d86de7_20 e = .yes :=
  review_iff check_85b8c9d86de7_20 e
example : tests check_85b8c9d86de7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二十二条（节选）　在千岛湖配水工程保护范围内进行施工作业时，建设单位应当按照市水行政主管部门的要求采取专项防护措施，并制定工程事故应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85b8c9d86de7_22 : Rule :=
  ⟨"在千岛湖配水工程保护范围内进行施工作业时", "建设单位", "", "按照市水行政主管部门的要求采取专项防护措施，并制定工程事故应急预案", .duty⟩
theorem rule_85b8c9d86de7_22 (e : Evidence) :
    review check_85b8c9d86de7_22 e = outcome check_85b8c9d86de7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b8c9d86de7_22.context = .yes ∧ e.party check_85b8c9d86de7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b8c9d86de7_22.action = .yes ∧ qualification check_85b8c9d86de7_22 e = .yes :=
  review_iff check_85b8c9d86de7_22 e
example : tests check_85b8c9d86de7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第五条（节选）　全社会应当理解和关怀精神障碍患者。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75bf4d77c42c_5 : Rule :=
  ⟨"全社会", "本分句依上下文确定的适用主体", "", "理解和关怀精神障碍患者", .duty⟩
theorem rule_75bf4d77c42c_5 (e : Evidence) :
    review check_75bf4d77c42c_5 e = outcome check_75bf4d77c42c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bf4d77c42c_5.context = .yes ∧ e.party check_75bf4d77c42c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bf4d77c42c_5.action = .yes ∧ qualification check_75bf4d77c42c_5 e = .yes :=
  review_iff check_75bf4d77c42c_5 e
example : tests check_75bf4d77c42c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第十九条（节选）　医疗机构、康复机构和心理咨询机构的专业技术人员应当依法取得相关的职业资格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75bf4d77c42c_19 : Rule :=
  ⟨"医疗机构、康复机构和心理咨询机构的专业技术人员", "医疗机构、康复机构和心理咨询机构的专业技术人员", "依法", "取得相关的职业资格", .duty⟩
theorem rule_75bf4d77c42c_19 (e : Evidence) :
    review check_75bf4d77c42c_19 e = outcome check_75bf4d77c42c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bf4d77c42c_19.context = .yes ∧ e.party check_75bf4d77c42c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bf4d77c42c_19.action = .yes ∧ qualification check_75bf4d77c42c_19 e = .yes :=
  review_iff check_75bf4d77c42c_19 e
example : tests check_75bf4d77c42c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四十四条（节选）　医疗费用按规定减免后支出仍有困难的精神障碍患者，可以按照国家、省和本市的有关规定申请医疗救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_75bf4d77c42c_44 : Rule :=
  ⟨"医疗费用按规定减免后支出仍有困难的精神障碍患者，", "本分句依上下文确定的适用主体", "", "按照国家、省和本市的有关规定申请医疗救助", .choice⟩
theorem rule_75bf4d77c42c_44 (e : Evidence) :
    review check_75bf4d77c42c_44 e = outcome check_75bf4d77c42c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bf4d77c42c_44.context = .yes ∧ e.party check_75bf4d77c42c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bf4d77c42c_44.action = .yes ∧ qualification check_75bf4d77c42c_44 e = .yes :=
  review_iff check_75bf4d77c42c_44 e
example : tests check_75bf4d77c42c_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第十五条（节选）　缓冲区以及建设控制地带外属于环境控制区的区域，其建设活动应当符合良渚古城遗址相关规划要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89cebb83f849_15 : Rule :=
  ⟨"缓冲区以及建设控制地带外属于环境控制区的区域", "其建设活动", "", "符合良渚古城遗址相关规划要求", .duty⟩
theorem rule_89cebb83f849_15 (e : Evidence) :
    review check_89cebb83f849_15 e = outcome check_89cebb83f849_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_89cebb83f849_15.context = .yes ∧ e.party check_89cebb83f849_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89cebb83f849_15.action = .yes ∧ qualification check_89cebb83f849_15 e = .yes :=
  review_iff check_89cebb83f849_15 e
example : tests check_89cebb83f849_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第五条（节选）　萧山区人民政府旅游、公安、税务、交通运输、市场监督管理等有关部门、市港航管理机构和湘湖度假区内的镇人民政府、街道办事处，应当履行各自职责，建立信息共享机制，共同做好湘湖度假区管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88206e577cde_5 : Rule :=
  ⟨"萧山区人民政府旅游、公安、税务、交通运输、市场监督管理等有关部门、市港航管理机构和湘湖度假区内的镇人民政府、街道办事处，", "本分句依上下文确定的适用主体", "", "履行各自职责，建立信息共享机制，共同做好湘湖度假区管理工作", .duty⟩
theorem rule_88206e577cde_5 (e : Evidence) :
    review check_88206e577cde_5 e = outcome check_88206e577cde_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_88206e577cde_5.context = .yes ∧ e.party check_88206e577cde_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88206e577cde_5.action = .yes ∧ qualification check_88206e577cde_5 e = .yes :=
  review_iff check_88206e577cde_5 e
example : tests check_88206e577cde_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第十七条（节选）　遇有重大安全保卫任务，公安机关有权会同西湖水域管理机构通知、指挥有关船舶停航、改变航向或驶向指定地点。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e397102dc86f_17 : Rule :=
  ⟨"遇有重大安全保卫任务", "公安机关", "", "会同西湖水域管理机构通知、指挥有关船舶停航、改变航向或驶向指定地点", .right⟩
theorem rule_e397102dc86f_17 (e : Evidence) :
    review check_e397102dc86f_17 e = outcome check_e397102dc86f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e397102dc86f_17.context = .yes ∧ e.party check_e397102dc86f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e397102dc86f_17.action = .yes ∧ qualification check_e397102dc86f_17 e = .yes :=
  review_iff check_e397102dc86f_17 e
example : tests check_e397102dc86f_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第二十九条（节选）　需在西湖内进行船艇、航模表演和组织有关活动及拍摄电影、电视的，除按规定向有关部门办理手续外，事前应当报经西湖风景名胜区主管部门和当地公安机关批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e397102dc86f_29 : Rule :=
  ⟨"需在西湖内进行船艇、航模表演和组织有关活动及拍摄电影、电视的，除按规定向有关部门办理手续外，事前", "本分句依上下文确定的适用主体", "", "报经西湖风景名胜区主管部门和当地公安机关批准", .duty⟩
theorem rule_e397102dc86f_29 (e : Evidence) :
    review check_e397102dc86f_29 e = outcome check_e397102dc86f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e397102dc86f_29.context = .yes ∧ e.party check_e397102dc86f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e397102dc86f_29.action = .yes ∧ qualification check_e397102dc86f_29 e = .yes :=
  review_iff check_e397102dc86f_29 e
example : tests check_e397102dc86f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第八条（节选）　西湖龙井茶基地一经划定，必须加以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_175d35d3724c_8 : Rule :=
  ⟨"西湖龙井茶基地一经划定，", "本分句依上下文确定的适用主体", "", "加以保护", .duty⟩
theorem rule_175d35d3724c_8 (e : Evidence) :
    review check_175d35d3724c_8 e = outcome check_175d35d3724c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_175d35d3724c_8.context = .yes ∧ e.party check_175d35d3724c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_175d35d3724c_8.action = .yes ∧ qualification check_175d35d3724c_8 e = .yes :=
  review_iff check_175d35d3724c_8 e
example : tests check_175d35d3724c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第八条（节选）　市人民政府其他有关部门和有关区、县（市）人民政府应当按照各自职责，做好相关管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1397956036ca_8 : Rule :=
  ⟨"市人民政府其他有关部门和有关区、县（市）人民政府", "市人民政府其他有关部门和有关区、县（市）人民政府", "", "按照各自职责，做好相关管理工作", .duty⟩
theorem rule_1397956036ca_8 (e : Evidence) :
    review check_1397956036ca_8 e = outcome check_1397956036ca_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1397956036ca_8.context = .yes ∧ e.party check_1397956036ca_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1397956036ca_8.action = .yes ∧ qualification check_1397956036ca_8 e = .yes :=
  review_iff check_1397956036ca_8 e
example : tests check_1397956036ca_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十七条（节选）　跨境电子商务经营者应当依法向市跨境电商综试办提供电子商务数据信息，实现监管部门、地方政府、金融机构与企业之间的信息互联互通，为跨境电子商务信息流、资金流、货物流互联互通提供数据技术支撑。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1397956036ca_17 : Rule :=
  ⟨"跨境电子商务经营者", "跨境电子商务经营者", "依法", "向市跨境电商综试办提供电子商务数据信息，实现监管部门、地方政府、金融机构与企业之间的信息互联互通，为跨境电子商务信息流、资金流、货物流互联互通提供数据技术支撑", .duty⟩
theorem rule_1397956036ca_17 (e : Evidence) :
    review check_1397956036ca_17 e = outcome check_1397956036ca_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1397956036ca_17.context = .yes ∧ e.party check_1397956036ca_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1397956036ca_17.action = .yes ∧ qualification check_1397956036ca_17 e = .yes :=
  review_iff check_1397956036ca_17 e
example : tests check_1397956036ca_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十二条（节选）　杭州跨境电商综试区应当建立监管部门信用认证和第三方信用服务评价相结合的综合评价体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1397956036ca_32 : Rule :=
  ⟨"杭州跨境电商综试区", "本分句依上下文确定的适用主体", "", "建立监管部门信用认证和第三方信用服务评价相结合的综合评价体系", .duty⟩
theorem rule_1397956036ca_32 (e : Evidence) :
    review check_1397956036ca_32 e = outcome check_1397956036ca_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1397956036ca_32.context = .yes ∧ e.party check_1397956036ca_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1397956036ca_32.action = .yes ∧ qualification check_1397956036ca_32 e = .yes :=
  review_iff check_1397956036ca_32 e
example : tests check_1397956036ca_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十七条（节选）　校车、接送员工的单位客车应当在公安机关交通管理部门指定的地点临时停车上下客。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77762c64847f_37 : Rule :=
  ⟨"校车、接送员工的单位客车", "本分句依上下文确定的适用主体", "", "在公安机关交通管理部门指定的地点临时停车上下客", .duty⟩
theorem rule_77762c64847f_37 (e : Evidence) :
    review check_77762c64847f_37 e = outcome check_77762c64847f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_77762c64847f_37.context = .yes ∧ e.party check_77762c64847f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77762c64847f_37.action = .yes ∧ qualification check_77762c64847f_37 e = .yes :=
  review_iff check_77762c64847f_37 e
example : tests check_77762c64847f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十条（节选）　机动车在城市快速道路上发生故障的，驾驶人应当将机动车移至导流线或者就近驶离城市快速道路；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77762c64847f_40 : Rule :=
  ⟨"机动车在城市快速道路上发生故障的，驾驶人", "本分句依上下文确定的适用主体", "", "将机动车移至导流线或者就近驶离城市快速道路", .duty⟩
theorem rule_77762c64847f_40 (e : Evidence) :
    review check_77762c64847f_40 e = outcome check_77762c64847f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_77762c64847f_40.context = .yes ∧ e.party check_77762c64847f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77762c64847f_40.action = .yes ∧ qualification check_77762c64847f_40 e = .yes :=
  review_iff check_77762c64847f_40 e
example : tests check_77762c64847f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第五条（节选）　市和区、县（市）发展和改革、经济和信息化、财政、公安、规划和自然资源、城乡建设、城市管理、交通运输、教育、生态环境、文化、旅游、文物、城市绿化、林业、水利、农业农村、体育、应急管理等部门应当按照各自职责分工，协同做好钱塘江综合保护与发展的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_151e28daca59_5 : Rule :=
  ⟨"市和区、县（市）发展和改革、经济和信息化、财政、公安、规划和自然资源、城乡建设、城市管理、交通运输、教育、生态环境、文化、旅游、文物、城市绿化、林业、水利、农业农村、体育、应急管理等部门", "市和区、县（市）发展和改革、经济和信息化、财政、公安、规划和自然资源、城乡建设、城市管理、交通运输、教育、生态环境、文化、旅游、文物、城市绿化、林业、水利、农业农村、体育、应急管理等部门", "", "按照各自职责分工，协同做好钱塘江综合保护与发展的相关工作", .duty⟩
theorem rule_151e28daca59_5 (e : Evidence) :
    review check_151e28daca59_5 e = outcome check_151e28daca59_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_151e28daca59_5.context = .yes ∧ e.party check_151e28daca59_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_151e28daca59_5.action = .yes ∧ qualification check_151e28daca59_5 e = .yes :=
  review_iff check_151e28daca59_5 e
example : tests check_151e28daca59_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十八条（节选）　机关、团体、企业、事业等单位应当依照《中华人民共和国消防法》等的规定，保障消防车通道畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_599f0ad5879f_28 : Rule :=
  ⟨"机关、团体、企业、事业等单位", "机关、团体、企业、事业等单位", "", "依照《中华人民共和国消防法》等的规定，保障消防车通道畅通", .duty⟩
theorem rule_599f0ad5879f_28 (e : Evidence) :
    review check_599f0ad5879f_28 e = outcome check_599f0ad5879f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_599f0ad5879f_28.context = .yes ∧ e.party check_599f0ad5879f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_599f0ad5879f_28.action = .yes ∧ qualification check_599f0ad5879f_28 e = .yes :=
  review_iff check_599f0ad5879f_28 e
example : tests check_599f0ad5879f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十六条（节选）　风景区内未列入文物保护单位（点）而又具有一定历史、科学、艺术价值的建（构）筑物、遗迹（址）等，由风景区管委会公示目录，并予以严格保护，不得损毁或擅自迁移、拆除。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7039608f55f_26 : Rule :=
  ⟨"风景区内未列入文物保护单位（点）而又具有一定历史、科学、艺术价值的建（构）筑物、遗迹（址）等，由风景区管委会公示目录，并予以严格保护，", "本分句依上下文确定的适用主体", "", "损毁或擅自迁移、拆除", .ban⟩
theorem rule_c7039608f55f_26 (e : Evidence) :
    review check_c7039608f55f_26 e = outcome check_c7039608f55f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7039608f55f_26.context = .yes ∧ e.party check_c7039608f55f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7039608f55f_26.action = .yes ∧ qualification check_c7039608f55f_26 e = .yes :=
  review_iff check_c7039608f55f_26 e
example : tests check_c7039608f55f_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十八条（节选）　湿地公园内的湿地以及依附湿地栖息、繁衍、生存的野生生物资源，属于湿地资源，应当严格保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a4ad3f009f2_18 : Rule :=
  ⟨"湿地公园内的湿地以及依附湿地栖息、繁衍、生存的野生生物资源，属于湿地资源，", "本分句依上下文确定的适用主体", "", "严格保护", .duty⟩
theorem rule_4a4ad3f009f2_18 (e : Evidence) :
    review check_4a4ad3f009f2_18 e = outcome check_4a4ad3f009f2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a4ad3f009f2_18.context = .yes ∧ e.party check_4a4ad3f009f2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a4ad3f009f2_18.action = .yes ∧ qualification check_4a4ad3f009f2_18 e = .yes :=
  review_iff check_4a4ad3f009f2_18 e
example : tests check_4a4ad3f009f2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
