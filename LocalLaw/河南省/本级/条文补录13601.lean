import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十三条（节选）　在省人民代表大会闭会期间，根据省长的提名，决定副省长的个别任免。
活动期间的办理记录
-/
def check_a3d9d05d8c08_13 : Rule :=
  ⟨"在省人民代表大会闭会", "根据省长的提名，决定副省长的个别任免", .within⟩
theorem rule_a3d9d05d8c08_13 (e : Evidence) :
    recordedInPhase check_a3d9d05d8c08_13 e = true ↔ e.sameCase = true ∧
    e.context check_a3d9d05d8c08_13.anchor = .yes ∧ e.occurrence check_a3d9d05d8c08_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a3d9d05d8c08_13.mode e = true :=
  timing_iff check_a3d9d05d8c08_13 e
example : tests check_a3d9d05d8c08_13 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十六条（节选）　在省人民代表大会闭会期间，根据省长或者主任会议提出的撤职案，决定撤销个别副省长和由省人大常委会任命的省人民政府其他组成人员的职务。
活动期间的办理记录
-/
def check_a3d9d05d8c08_16 : Rule :=
  ⟨"在省人民代表大会闭会", "根据省长或者主任会议提出的撤职案，决定撤销个别副省长和由省人大常委会任命的省人民政府其他组成人员的职务", .within⟩
theorem rule_a3d9d05d8c08_16 (e : Evidence) :
    recordedInPhase check_a3d9d05d8c08_16 e = true ↔ e.sameCase = true ∧
    e.context check_a3d9d05d8c08_16.anchor = .yes ∧ e.occurrence check_a3d9d05d8c08_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a3d9d05d8c08_16.mode e = true :=
  timing_iff check_a3d9d05d8c08_16 e
example : tests check_a3d9d05d8c08_16 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十六条（节选）　交省人民代表大会常务委员会审议的议案，由有关的省人民代表大会专门委员会审议或者省人民代表大会常务委员会工作机构、办事机构办理，向省人民代表大会常务委员会提出审议结果或者办理情况的报告，经省人民代表大会常务委员会审议通过后，以适当形式及时向代表反馈。
指定事件之后的办理记录
-/
def check_f58f26040028_36 : Rule :=
  ⟨"交省人民代表大会常务委员会审议的议案，由有关的省人民代表大会专门委员会审议或者省人民代表大会常务委员会工作机构、办事机构办理，向省人民代表大会常务委员会提出审议结果或者办理情况的报告，经省人民代表大会常务委员会审议通过", "以适当形式及时向代表反馈", .after⟩
theorem rule_f58f26040028_36 (e : Evidence) :
    recordedInPhase check_f58f26040028_36 e = true ↔ e.sameCase = true ∧
    e.context check_f58f26040028_36.anchor = .yes ∧ e.occurrence check_f58f26040028_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f58f26040028_36.mode e = true :=
  timing_iff check_f58f26040028_36 e
example : tests check_f58f26040028_36 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第二十二条（节选）　在职工（代表）大会闭会期间，检查、监督大会决议、决定的执行情况，对发现的问题与企业协商处理。
活动期间的办理记录
-/
def check_f0fc8ef0cdff_22 : Rule :=
  ⟨"在职工（代表）大会闭会", "检查、监督大会决议、决定的执行情况，对发现的问题与企业协商处理", .within⟩
theorem rule_f0fc8ef0cdff_22 (e : Evidence) :
    recordedInPhase check_f0fc8ef0cdff_22 e = true ↔ e.sameCase = true ∧
    e.context check_f0fc8ef0cdff_22.anchor = .yes ∧ e.occurrence check_f0fc8ef0cdff_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f0fc8ef0cdff_22.mode e = true :=
  timing_iff check_f0fc8ef0cdff_22 e
example : tests check_f0fc8ef0cdff_22 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十一条（节选）　报请省人民代表大会常务委员会批准的地方性法规，由省人民代表大会法制委员会审查后，向主任会议提出审查情况的报告，由主任会议决定列入常务委员会会议议程。
指定事件之后的办理记录
-/
def check_8f72b9c1c125_71 : Rule :=
  ⟨"报请省人民代表大会常务委员会批准的地方性法规，由省人民代表大会法制委员会审查", "向主任会议提出审查情况的报告，由主任会议决定列入常务委员会会议议程", .after⟩
theorem rule_8f72b9c1c125_71 (e : Evidence) :
    recordedInPhase check_8f72b9c1c125_71 e = true ↔ e.sameCase = true ∧
    e.context check_8f72b9c1c125_71.anchor = .yes ∧ e.occurrence check_8f72b9c1c125_71.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8f72b9c1c125_71.mode e = true :=
  timing_iff check_8f72b9c1c125_71 e
example : tests check_8f72b9c1c125_71 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第十九条（节选）　常务委员会听取和审议专项工作报告前，人民代表大会有关专门委员会或者常务委员会有关工作机构应当将各方面对该项工作的意见汇总，由常务委员会办事机构交本级人民政府、监察委员会、人民法院或者人民检察院研究处理并在专项工作报告中作出回应。
指定事件之前的办理记录
-/
def check_139da42093eb_19 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告", "人民代表大会有关专门委员会或者常务委员会有关工作机构应当将各方面对该项工作的意见汇总，由常务委员会办事机构交本级人民政府、监察委员会、人民法院或者人民检察院研究处理并在专项工作报告中作出回应", .before⟩
theorem rule_139da42093eb_19 (e : Evidence) :
    recordedInPhase check_139da42093eb_19 e = true ↔ e.sameCase = true ∧
    e.context check_139da42093eb_19.anchor = .yes ∧ e.occurrence check_139da42093eb_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_139da42093eb_19.mode e = true :=
  timing_iff check_139da42093eb_19 e
example : tests check_139da42093eb_19 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十三条（节选）　采矿权申请人办理采矿登记后，由矿区所在地的县级地质矿产管理部门按照颁发采矿许可证的机关或其委托机关出具的书面通知和矿区范围图，具体标定矿区范围，予以公告，并可根据采矿权人的申请，组织埋设界桩或设置地面标志。
指定事件之后的办理记录
-/
def check_82a48a07c49f_33 : Rule :=
  ⟨"采矿权申请人办理采矿登记", "由矿区所在地的县级地质矿产管理部门按照颁发采矿许可证的机关或其委托机关出具的书面通知和矿区范围图，具体标定矿区范围，予以公告，并可根据采矿权人的申请，组织埋设界桩或设置地面标志", .after⟩
theorem rule_82a48a07c49f_33 (e : Evidence) :
    recordedInPhase check_82a48a07c49f_33 e = true ↔ e.sameCase = true ∧
    e.context check_82a48a07c49f_33.anchor = .yes ∧ e.occurrence check_82a48a07c49f_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_82a48a07c49f_33.mode e = true :=
  timing_iff check_82a48a07c49f_33 e
example : tests check_82a48a07c49f_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
