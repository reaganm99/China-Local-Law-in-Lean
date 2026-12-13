import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，通报会议拟讨论的主要事项的有关情况，并可以组织代表研读讨论有关法规草案，征求代表的意见。
指定事件之前的办理记录
-/
def check_98c09cfc92aa_7 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行", "通报会议拟讨论的主要事项的有关情况，并可以组织代表研读讨论有关法规草案，征求代表的意见", .before⟩
theorem rule_98c09cfc92aa_7 (e : Evidence) :
    recordedInPhase check_98c09cfc92aa_7 e = true ↔ e.sameCase = true ∧
    e.context check_98c09cfc92aa_7.anchor = .yes ∧ e.occurrence check_98c09cfc92aa_7.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_98c09cfc92aa_7.mode e = true :=
  timing_iff check_98c09cfc92aa_7 e
example : tests check_98c09cfc92aa_7 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第九条（节选）　特许经营者按照城市规划投资建设的市政公用设施，在特许经营期满或者特许经营权终止后，无偿移交政府。
指定事件之后的办理记录
-/
def check_68dfe638cb55_9 : Rule :=
  ⟨"特许经营者按照城市规划投资建设的市政公用设施，在特许经营期满或者特许经营权终止", "无偿移交政府", .after⟩
theorem rule_68dfe638cb55_9 (e : Evidence) :
    recordedInPhase check_68dfe638cb55_9 e = true ↔ e.sameCase = true ∧
    e.context check_68dfe638cb55_9.anchor = .yes ∧ e.occurrence check_68dfe638cb55_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_68dfe638cb55_9.mode e = true :=
  timing_iff check_68dfe638cb55_9 e
example : tests check_68dfe638cb55_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十五条（节选）　电磁波宁静区周边新建、改建、扩建对射电望远镜产生影响的重大项目，项目建设单位或者管理单位应当征求射电望远镜管理单位意见后，按照审批权限办理。
指定事件之后的办理记录
-/
def check_930d5c4b7697_25 : Rule :=
  ⟨"电磁波宁静区周边新建、改建、扩建对射电望远镜产生影响的重大项目，项目建设单位或者管理单位应当征求射电望远镜管理单位意见", "按照审批权限办理", .after⟩
theorem rule_930d5c4b7697_25 (e : Evidence) :
    recordedInPhase check_930d5c4b7697_25 e = true ↔ e.sameCase = true ∧
    e.context check_930d5c4b7697_25.anchor = .yes ∧ e.occurrence check_930d5c4b7697_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_930d5c4b7697_25.mode e = true :=
  timing_iff check_930d5c4b7697_25 e
example : tests check_930d5c4b7697_25 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当尊重未成年人的知情权、隐私权，根据未成年人的年龄和智力发展状况，在作出与未成年人权益有关的决定前，听取未成年人的意见，充分考虑其真实意愿。
指定事件之前的办理记录
-/
def check_89d8fa268aac_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当尊重未成年人的知情权、隐私权，根据未成年人的年龄和智力发展状况，在作出与未成年人权益有关的决定", "听取未成年人的意见，充分考虑其真实意愿", .before⟩
theorem rule_89d8fa268aac_13 (e : Evidence) :
    recordedInPhase check_89d8fa268aac_13 e = true ↔ e.sameCase = true ∧
    e.context check_89d8fa268aac_13.anchor = .yes ∧ e.occurrence check_89d8fa268aac_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_89d8fa268aac_13.mode e = true :=
  timing_iff check_89d8fa268aac_13 e
example : tests check_89d8fa268aac_13 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第九条（节选）　民办学校举办者的变更，须由举办者提出，在进行财务清算后，经学校理事会或者董事会同意，报审批机关核准。
指定事件之后的办理记录
-/
def check_eaf112ff735c_9 : Rule :=
  ⟨"民办学校举办者的变更，须由举办者提出，在进行财务清算", "经学校理事会或者董事会同意，报审批机关核准", .after⟩
theorem rule_eaf112ff735c_9 (e : Evidence) :
    recordedInPhase check_eaf112ff735c_9 e = true ↔ e.sameCase = true ∧
    e.context check_eaf112ff735c_9.anchor = .yes ∧ e.occurrence check_eaf112ff735c_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_eaf112ff735c_9.mode e = true :=
  timing_iff check_eaf112ff735c_9 e
example : tests check_eaf112ff735c_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
