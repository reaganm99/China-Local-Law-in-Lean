import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第九条（节选）　补充免疫接种后仍不符合免疫质量要求的，有关单位和个人应当按照国家有关规定处理。
同一主体整组行为的履行义务
-/
def check_5c36008aaeb7_9 : Rule :=
  ⟨"补充免疫接种后仍不符合免疫质量要求的", "有关单位和个人", "", "按照国家有关规定处理", .duty⟩
theorem rule_5c36008aaeb7_9 (e : Evidence) :
    review check_5c36008aaeb7_9 e = outcome check_5c36008aaeb7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c36008aaeb7_9.context = .yes ∧ e.party check_5c36008aaeb7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c36008aaeb7_9.action = .yes ∧ qualification check_5c36008aaeb7_9 e = .yes :=
  review_iff check_5c36008aaeb7_9 e
example : tests check_5c36008aaeb7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五十五条（节选）　卫生健康、生态环境、城市管理、交通运输等部门应当协同配合，依法履行应急处置职责。
同一主体整组行为的履行义务
-/
def check_0f9032ecef29_55 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、生态环境、城市管理、交通运输等部门", "", "协同配合，依法履行应急处置职责", .duty⟩
theorem rule_0f9032ecef29_55 (e : Evidence) :
    review check_0f9032ecef29_55 e = outcome check_0f9032ecef29_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9032ecef29_55.context = .yes ∧ e.party check_0f9032ecef29_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9032ecef29_55.action = .yes ∧ qualification check_0f9032ecef29_55 e = .yes :=
  review_iff check_0f9032ecef29_55 e
example : tests check_0f9032ecef29_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十四条（节选）　省、设区的市人民政府生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定土壤污染重点监管单位名录，向社会公开并适时更新。
同一主体整组行为的履行义务
-/
def check_f81f171ae96c_14 : Rule :=
  ⟨"本条适用范围与共同条件", "省、设区的市人民政府生态环境主管部门", "", "按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定土壤污染重点监管单位名录，向社会公开并适时更新", .duty⟩
theorem rule_f81f171ae96c_14 (e : Evidence) :
    review check_f81f171ae96c_14 e = outcome check_f81f171ae96c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f81f171ae96c_14.context = .yes ∧ e.party check_f81f171ae96c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f81f171ae96c_14.action = .yes ∧ qualification check_f81f171ae96c_14 e = .yes :=
  review_iff check_f81f171ae96c_14 e
example : tests check_f81f171ae96c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第六条（节选）　县级以上人民政府应当将红十字应急救援工作纳入政府灾害应急响应体系，支持红十字会加强应急救援志愿者队伍和备灾救灾物资库建设。
同一主体整组行为的履行义务
-/
def check_91d7f8d04b25_6 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "将红十字应急救援工作纳入政府灾害应急响应体系，支持红十字会加强应急救援志愿者队伍和备灾救灾物资库建设", .duty⟩
theorem rule_91d7f8d04b25_6 (e : Evidence) :
    review check_91d7f8d04b25_6 e = outcome check_91d7f8d04b25_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_91d7f8d04b25_6.context = .yes ∧ e.party check_91d7f8d04b25_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91d7f8d04b25_6.action = .yes ∧ qualification check_91d7f8d04b25_6 e = .yes :=
  review_iff check_91d7f8d04b25_6 e
example : tests check_91d7f8d04b25_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十七条（节选）　取得人工繁育许可证的单位和个人，应当按照人工繁育许可证的规定开展人工繁育活动；
同一主体整组行为的履行义务
-/
def check_ef072dd92fd9_27 : Rule :=
  ⟨"本条适用范围与共同条件", "取得人工繁育许可证的单位和个人", "", "按照人工繁育许可证的规定开展人工繁育活动", .duty⟩
theorem rule_ef072dd92fd9_27 (e : Evidence) :
    review check_ef072dd92fd9_27 e = outcome check_ef072dd92fd9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef072dd92fd9_27.context = .yes ∧ e.party check_ef072dd92fd9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef072dd92fd9_27.action = .yes ∧ qualification check_ef072dd92fd9_27 e = .yes :=
  review_iff check_ef072dd92fd9_27 e
example : tests check_ef072dd92fd9_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十二条（节选）　父母或者其他监护人应当根据未成年人不同年龄阶段的身心发展规律和特点，对其进行理想信念、爱国主义、生态文明、遵纪守法、道德情操、社会责任，生命安全、身心健康、科学知识、生活技能，以及文明礼仪、孝老爱亲、团结友爱、勤俭节约等方面的教育，塑造未成年人优良品德，培养未成年人良好习惯，促进未成年人身心健康发展。
同一主体整组行为的履行义务
-/
def check_129b2d25c469_22 : Rule :=
  ⟨"本条适用范围与共同条件", "父母或者其他监护人", "", "根据未成年人不同年龄阶段的身心发展规律和特点，对其进行理想信念、爱国主义、生态文明、遵纪守法、道德情操、社会责任，生命安全、身心健康、科学知识、生活技能，以及文明礼仪、孝老爱亲、团结友爱、勤俭节约等方面的教育，塑造未成年人优良品德，培养未成年人良好习惯，促进未成年人身心健康发展", .duty⟩
theorem rule_129b2d25c469_22 (e : Evidence) :
    review check_129b2d25c469_22 e = outcome check_129b2d25c469_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_129b2d25c469_22.context = .yes ∧ e.party check_129b2d25c469_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_129b2d25c469_22.action = .yes ∧ qualification check_129b2d25c469_22 e = .yes :=
  review_iff check_129b2d25c469_22 e
example : tests check_129b2d25c469_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十八条（节选）　父母或者其他监护人应当将网络安全和网络文明教育融入家庭教育中，引导未成年人安全、合理使用网络，预防和制止未成年人沉迷网络。
同一主体整组行为的履行义务
-/
def check_129b2d25c469_28 : Rule :=
  ⟨"本条适用范围与共同条件", "父母或者其他监护人", "", "将网络安全和网络文明教育融入家庭教育中，引导未成年人安全、合理使用网络，预防和制止未成年人沉迷网络", .duty⟩
theorem rule_129b2d25c469_28 (e : Evidence) :
    review check_129b2d25c469_28 e = outcome check_129b2d25c469_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_129b2d25c469_28.context = .yes ∧ e.party check_129b2d25c469_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_129b2d25c469_28.action = .yes ∧ qualification check_129b2d25c469_28 e = .yes :=
  review_iff check_129b2d25c469_28 e
example : tests check_129b2d25c469_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第五条（节选）　县级以上人民政府应当加强对禁毒工作的领导，将禁毒工作纳入国民经济和社会发展规划；
同一主体整组行为的履行义务
-/
def check_5438c35b5889_5 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "加强对禁毒工作的领导，将禁毒工作纳入国民经济和社会发展规划", .duty⟩
theorem rule_5438c35b5889_5 (e : Evidence) :
    review check_5438c35b5889_5 e = outcome check_5438c35b5889_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_5.context = .yes ∧ e.party check_5438c35b5889_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_5.action = .yes ∧ qualification check_5438c35b5889_5 e = .yes :=
  review_iff check_5438c35b5889_5 e
example : tests check_5438c35b5889_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当依法建立禁毒工作责任机制，确定负责禁毒工作的人员，依法做好禁毒宣传教育、社区戒毒、社区康复等工作。
同一主体整组行为的履行义务
-/
def check_5438c35b5889_8 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "依法建立禁毒工作责任机制，确定负责禁毒工作的人员，依法做好禁毒宣传教育、社区戒毒、社区康复等工作", .duty⟩
theorem rule_5438c35b5889_8 (e : Evidence) :
    review check_5438c35b5889_8 e = outcome check_5438c35b5889_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_8.context = .yes ∧ e.party check_5438c35b5889_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_8.action = .yes ∧ qualification check_5438c35b5889_8 e = .yes :=
  review_iff check_5438c35b5889_8 e
example : tests check_5438c35b5889_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第九条（节选）　各级人民政府应当对社会工作者、志愿者参与禁毒工作进行指导和培训。
同一主体整组行为的履行义务
-/
def check_5438c35b5889_9 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "对社会工作者、志愿者参与禁毒工作进行指导和培训", .duty⟩
theorem rule_5438c35b5889_9 (e : Evidence) :
    review check_5438c35b5889_9 e = outcome check_5438c35b5889_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_9.context = .yes ∧ e.party check_5438c35b5889_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_9.action = .yes ∧ qualification check_5438c35b5889_9 e = .yes :=
  review_iff check_5438c35b5889_9 e
example : tests check_5438c35b5889_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当对本单位人员进行禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_5438c35b5889_13 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位以及其他组织", "", "对本单位人员进行禁毒宣传教育", .duty⟩
theorem rule_5438c35b5889_13 (e : Evidence) :
    review check_5438c35b5889_13 e = outcome check_5438c35b5889_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_13.context = .yes ∧ e.party check_5438c35b5889_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_13.action = .yes ∧ qualification check_5438c35b5889_13 e = .yes :=
  review_iff check_5438c35b5889_13 e
example : tests check_5438c35b5889_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十八条（节选）　互联网服务提供者以及网络空间的创建者、管理者，应当采取措施防止他人利用其提供的互联网服务或者网络空间进行涉毒违法活动、传播涉毒违法有害信息；
同一主体整组行为的履行义务
-/
def check_5438c35b5889_28 : Rule :=
  ⟨"本条适用范围与共同条件", "互联网服务提供者以及网络空间的创建者、管理者", "", "采取措施防止他人利用其提供的互联网服务或者网络空间进行涉毒违法活动、传播涉毒违法有害信息", .duty⟩
theorem rule_5438c35b5889_28 (e : Evidence) :
    review check_5438c35b5889_28 e = outcome check_5438c35b5889_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_28.context = .yes ∧ e.party check_5438c35b5889_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_28.action = .yes ∧ qualification check_5438c35b5889_28 e = .yes :=
  review_iff check_5438c35b5889_28 e
example : tests check_5438c35b5889_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十九条（节选）　对符合国家规定的强制隔离戒毒情形的吸毒成瘾人员，设区的市或者县级人民政府公安机关应当依法作出强制隔离戒毒的决定。
同一主体整组行为的履行义务
-/
def check_5438c35b5889_39 : Rule :=
  ⟨"对符合国家规定的强制隔离戒毒情形的吸毒成瘾人员", "设区的市或者县级人民政府公安机关", "", "依法作出强制隔离戒毒的决定", .duty⟩
theorem rule_5438c35b5889_39 (e : Evidence) :
    review check_5438c35b5889_39 e = outcome check_5438c35b5889_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_5438c35b5889_39.context = .yes ∧ e.party check_5438c35b5889_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5438c35b5889_39.action = .yes ∧ qualification check_5438c35b5889_39 e = .yes :=
  review_iff check_5438c35b5889_39 e
example : tests check_5438c35b5889_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第六十条（节选）　逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
同一主体整组行为的选择办理
-/
def check_f2a9deaf6849_60 : Rule :=
  ⟨"逾期不采取治理措施的", "生态环境主管部门", "", "指定有治理能力的单位代为治理，所需费用由违法者承担", .choice⟩
theorem rule_f2a9deaf6849_60 (e : Evidence) :
    review check_f2a9deaf6849_60 e = outcome check_f2a9deaf6849_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2a9deaf6849_60.context = .yes ∧ e.party check_f2a9deaf6849_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2a9deaf6849_60.action = .yes ∧ qualification check_f2a9deaf6849_60 e = .yes :=
  review_iff check_f2a9deaf6849_60 e
example : tests check_f2a9deaf6849_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
