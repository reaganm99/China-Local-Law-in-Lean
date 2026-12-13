import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第十七条（节选）　预备会议召开前，各代表团审议省人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项。
指定事件之前的办理记录
-/
def check_b8a7c30951b7_17 : Rule :=
  ⟨"预备会议召开", "各代表团审议省人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项", .before⟩
theorem rule_b8a7c30951b7_17 (e : Evidence) :
    recordedInPhase check_b8a7c30951b7_17 e = true ↔ e.sameCase = true ∧
    e.context check_b8a7c30951b7_17.anchor = .yes ∧ e.occurrence check_b8a7c30951b7_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b8a7c30951b7_17.mode e = true :=
  timing_iff check_b8a7c30951b7_17 e
example : tests check_b8a7c30951b7_17 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第九条（节选）　边境口岸的开放或者扩大开放，应当根据我国与有关毗邻国家签署的国际条约规定或者通过外交渠道协商后，按照有关法律、行政法规和本条例相关规定办理。
指定事件之后的办理记录
-/
def check_0d599cdc0152_9 : Rule :=
  ⟨"边境口岸的开放或者扩大开放，应当根据我国与有关毗邻国家签署的国际条约规定或者通过外交渠道协商", "按照有关法律、行政法规和本条例相关规定办理", .after⟩
theorem rule_0d599cdc0152_9 (e : Evidence) :
    recordedInPhase check_0d599cdc0152_9 e = true ↔ e.sameCase = true ∧
    e.context check_0d599cdc0152_9.anchor = .yes ∧ e.occurrence check_0d599cdc0152_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0d599cdc0152_9.mode e = true :=
  timing_iff check_0d599cdc0152_9 e
example : tests check_0d599cdc0152_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第十二条（节选）　常务委员会听取和审议专项工作报告前，有关委员会应当汇总各方面对该项工作的意见，由常务委员会办事机构书面交本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应。
指定事件之前的办理记录
-/
def check_3bc990566fe4_12 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告", "有关委员会应当汇总各方面对该项工作的意见，由常务委员会办事机构书面交本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应", .before⟩
theorem rule_3bc990566fe4_12 (e : Evidence) :
    recordedInPhase check_3bc990566fe4_12 e = true ↔ e.sameCase = true ∧
    e.context check_3bc990566fe4_12.anchor = .yes ∧ e.occurrence check_3bc990566fe4_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3bc990566fe4_12.mode e = true :=
  timing_iff check_3bc990566fe4_12 e
example : tests check_3bc990566fe4_12 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

end LocalLaw.Supplement
