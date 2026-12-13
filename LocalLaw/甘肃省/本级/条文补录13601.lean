import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十五条（节选）　乡镇人民代表大会会议举行前，代表按照选区或者根据实际需要组成代表团或者代表小组。
指定事件之前的办理记录
-/
def check_1c91a4cc3275_15 : Rule :=
  ⟨"乡镇人民代表大会会议举行", "代表按照选区或者根据实际需要组成代表团或者代表小组", .before⟩
theorem rule_1c91a4cc3275_15 (e : Evidence) :
    recordedInPhase check_1c91a4cc3275_15 e = true ↔ e.sameCase = true ∧
    e.context check_1c91a4cc3275_15.anchor = .yes ∧ e.occurrence check_1c91a4cc3275_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1c91a4cc3275_15.mode e = true :=
  timing_iff check_1c91a4cc3275_15 e
example : tests check_1c91a4cc3275_15 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第八条（节选）　居民委员会换届选举前，街道办事处应当在县（市、区）人民政府财政部门、审计部门指导下，组织专业人员和居务监督委员会成员，对居民委员会主任进行离任经济责任审计，审计结果应当在居民选举委员会推选产生三日前公布。
指定事件之前的办理记录
-/
def check_844369fb9bf6_8 : Rule :=
  ⟨"居民委员会换届选举", "街道办事处应当在县（市、区）人民政府财政部门、审计部门指导下，组织专业人员和居务监督委员会成员，对居民委员会主任进行离任经济责任审计，审计结果应当在居民选举委员会推选产生三日前公布", .before⟩
theorem rule_844369fb9bf6_8 (e : Evidence) :
    recordedInPhase check_844369fb9bf6_8 e = true ↔ e.sameCase = true ∧
    e.context check_844369fb9bf6_8.anchor = .yes ∧ e.occurrence check_844369fb9bf6_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_844369fb9bf6_8.mode e = true :=
  timing_iff check_844369fb9bf6_8 e
example : tests check_844369fb9bf6_8 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第九条（节选）　自然科学学术性和科普性社团的成立，应向同级科协提出申请，经同级科协对其进行资格审查同意后，向社团管理机关申请登记。
指定事件之后的办理记录
-/
def check_084502eb7457_9 : Rule :=
  ⟨"自然科学学术性和科普性社团的成立，应向同级科协提出申请，经同级科协对其进行资格审查同意", "向社团管理机关申请登记", .after⟩
theorem rule_084502eb7457_9 (e : Evidence) :
    recordedInPhase check_084502eb7457_9 e = true ↔ e.sameCase = true ∧
    e.context check_084502eb7457_9.anchor = .yes ∧ e.occurrence check_084502eb7457_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_084502eb7457_9.mode e = true :=
  timing_iff check_084502eb7457_9 e
example : tests check_084502eb7457_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
