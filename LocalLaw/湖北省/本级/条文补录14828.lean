import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第三条（节选）　专利工作应当遵循激励创造、注重质量、促进运用、依法保护、完善服务、科学管理的原则。
适用语境与履行义务
-/
def check_5516b293877e_3 : Rule :=
  ⟨"专利工作", "专利工作", "", "遵循激励创造、注重质量、促进运用、依法保护、完善服务、科学管理的原则", .duty⟩
theorem rule_5516b293877e_3 (e : Evidence) :
    review check_5516b293877e_3 e = outcome check_5516b293877e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5516b293877e_3.context = .yes ∧ e.party check_5516b293877e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5516b293877e_3.action = .yes ∧ qualification check_5516b293877e_3 e = .yes :=
  review_iff check_5516b293877e_3 e
example : tests check_5516b293877e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第三条（节选）　公共文化服务应当坚持以人民为中心，面向基层、面向群众，体现公益性、基本性、均等性、便利性。
适用语境与履行义务
-/
def check_944564c8d6fe_3 : Rule :=
  ⟨"公共文化服务", "公共文化服务", "", "坚持以人民为中心，面向基层、面向群众，体现公益性、基本性、均等性、便利性", .duty⟩
theorem rule_944564c8d6fe_3 (e : Evidence) :
    review check_944564c8d6fe_3 e = outcome check_944564c8d6fe_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_944564c8d6fe_3.context = .yes ∧ e.party check_944564c8d6fe_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_944564c8d6fe_3.action = .yes ∧ qualification check_944564c8d6fe_3 e = .yes :=
  review_iff check_944564c8d6fe_3 e
example : tests check_944564c8d6fe_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第九条（节选）　筹资筹劳应当用于本村范围内小型农田水利基本建设、修建和维护村级道路、血防灭螺、植树造林、村庄建设与整治以及村民会议或者村民代表会议决定需要兴办的其他集体生产、生活等公益事业项目，并注重使用效益。
适用语境与履行义务
-/
def check_b9f8042eab38_9 : Rule :=
  ⟨"筹资筹劳", "筹资筹劳", "", "用于本村范围内小型农田水利基本建设、修建和维护村级道路、血防灭螺、植树造林、村庄建设与整治以及村民会议或者村民代表会议决定需要兴办的其他集体生产、生活等公益事业项目，并注重使用效益", .duty⟩
theorem rule_b9f8042eab38_9 (e : Evidence) :
    review check_b9f8042eab38_9 e = outcome check_b9f8042eab38_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9f8042eab38_9.context = .yes ∧ e.party check_b9f8042eab38_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9f8042eab38_9.action = .yes ∧ qualification check_b9f8042eab38_9 e = .yes :=
  review_iff check_b9f8042eab38_9 e
example : tests check_b9f8042eab38_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第四条（节选）　人大常委会对重大事项作出的决议、决定具有法律效力，本行政区域内的国家机关、组织和个人都应当遵守和执行。
适用语境与履行义务
-/
def check_0944aa481ec4_4 : Rule :=
  ⟨"人大常委会对重大事项作出的决议、决定具有法律效力", "本行政区域内的国家机关、组织和个人都", "", "遵守和执行", .duty⟩
theorem rule_0944aa481ec4_4 (e : Evidence) :
    review check_0944aa481ec4_4 e = outcome check_0944aa481ec4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0944aa481ec4_4.context = .yes ∧ e.party check_0944aa481ec4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0944aa481ec4_4.action = .yes ∧ qualification check_0944aa481ec4_4 e = .yes :=
  review_iff check_0944aa481ec4_4 e
example : tests check_0944aa481ec4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十二条（节选）　重大事项的议案、报告应当在人大常委会会议召开的十五日前送达人大常委会工作机构。
适用语境与履行义务
-/
def check_0944aa481ec4_12 : Rule :=
  ⟨"重大事项的议案、报告", "重大事项的议案、报告", "", "在人大常委会会议召开的十五日前送达人大常委会工作机构", .duty⟩
theorem rule_0944aa481ec4_12 (e : Evidence) :
    review check_0944aa481ec4_12 e = outcome check_0944aa481ec4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0944aa481ec4_12.context = .yes ∧ e.party check_0944aa481ec4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0944aa481ec4_12.action = .yes ∧ qualification check_0944aa481ec4_12 e = .yes :=
  review_iff check_0944aa481ec4_12 e
example : tests check_0944aa481ec4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十六条（节选）　人大常委会会议审议重大事项的议案、报告时，提案机关负责人或者提案人应当到会作出说明、听取意见、回答询问。
适用语境与履行义务
-/
def check_0944aa481ec4_16 : Rule :=
  ⟨"人大常委会会议审议重大事项的议案、报告时", "提案机关负责人或者提案人", "", "到会作出说明、听取意见、回答询问", .duty⟩
theorem rule_0944aa481ec4_16 (e : Evidence) :
    review check_0944aa481ec4_16 e = outcome check_0944aa481ec4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0944aa481ec4_16.context = .yes ∧ e.party check_0944aa481ec4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0944aa481ec4_16.action = .yes ∧ qualification check_0944aa481ec4_16 e = .yes :=
  review_iff check_0944aa481ec4_16 e
example : tests check_0944aa481ec4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十二条（节选）　生产建设单位在编制水土保持方案时，应当按照国家和省规定的征占地面积、挖填土石方总量等标准相应编制水土保持方案报告书、报告表。
适用语境与履行义务
-/
def check_278d154d3bcf_12 : Rule :=
  ⟨"生产建设单位在编制水土保持方案时", "生产建设单位在编制水土保持方案时", "", "按照国家和省规定的征占地面积、挖填土石方总量等标准相应编制水土保持方案报告书、报告表", .duty⟩
theorem rule_278d154d3bcf_12 (e : Evidence) :
    review check_278d154d3bcf_12 e = outcome check_278d154d3bcf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_278d154d3bcf_12.context = .yes ∧ e.party check_278d154d3bcf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_278d154d3bcf_12.action = .yes ∧ qualification check_278d154d3bcf_12 e = .yes :=
  review_iff check_278d154d3bcf_12 e
example : tests check_278d154d3bcf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第十九条（节选）　道路平面交叉路口、通道、出入口之间的距离应当符合国家标准。
适用语境与履行义务
-/
def check_c95c89e21102_19 : Rule :=
  ⟨"道路平面交叉路口、通道、出入口之间的距离", "道路平面交叉路口、通道、出入口之间的距离", "", "符合国家标准", .duty⟩
theorem rule_c95c89e21102_19 (e : Evidence) :
    review check_c95c89e21102_19 e = outcome check_c95c89e21102_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c95c89e21102_19.context = .yes ∧ e.party check_c95c89e21102_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c95c89e21102_19.action = .yes ∧ qualification check_c95c89e21102_19 e = .yes :=
  review_iff check_c95c89e21102_19 e
example : tests check_c95c89e21102_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十条（节选）　带有邮政专用标志的车辆不得出租、出借或者用于其他活动。
适用语境与禁止行为
-/
def check_2c9507505cfe_20 : Rule :=
  ⟨"带有邮政专用标志的车辆", "带有邮政专用标志的车辆", "", "出租、出借或者用于其他活动", .ban⟩
theorem rule_2c9507505cfe_20 (e : Evidence) :
    review check_2c9507505cfe_20 e = outcome check_2c9507505cfe_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9507505cfe_20.context = .yes ∧ e.party check_2c9507505cfe_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9507505cfe_20.action = .yes ∧ qualification check_2c9507505cfe_20 e = .yes :=
  review_iff check_2c9507505cfe_20 e
example : tests check_2c9507505cfe_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
