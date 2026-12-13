import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十三条（节选）　在表决前，被提出罢免的人员有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见。
指定事件之前的办理记录
-/
def check_6407868738d0_23 : Rule :=
  ⟨"在表决", "被提出罢免的人员有权在主席团会议或者大会全体会议上提出申辩意见，或者书面提出申辩意见", .before⟩
theorem rule_6407868738d0_23 (e : Evidence) :
    recordedInPhase check_6407868738d0_23 e = true ↔ e.sameCase = true ∧
    e.context check_6407868738d0_23.anchor = .yes ∧ e.occurrence check_6407868738d0_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6407868738d0_23.mode e = true :=
  timing_iff check_6407868738d0_23 e
example : tests check_6407868738d0_23 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十七条（节选）　在乡、民族乡、镇人民代表大会闭会期间，主席团负责处理日常工作，行使法律规定的职责。
活动期间的办理记录
-/
def check_6407868738d0_27 : Rule :=
  ⟨"在乡、民族乡、镇人民代表大会闭会", "主席团负责处理日常工作，行使法律规定的职责", .within⟩
theorem rule_6407868738d0_27 (e : Evidence) :
    recordedInPhase check_6407868738d0_27 e = true ↔ e.sameCase = true ∧
    e.context check_6407868738d0_27.anchor = .yes ∧ e.occurrence check_6407868738d0_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6407868738d0_27.mode e = true :=
  timing_iff check_6407868738d0_27 e
example : tests check_6407868738d0_27 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十八条（节选）　乡、民族乡、镇人民代表大会闭会期间，主席团会议每季度至少举行一次。
活动期间的办理记录
-/
def check_6407868738d0_28 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会闭会", "主席团会议每季度至少举行一次", .within⟩
theorem rule_6407868738d0_28 (e : Evidence) :
    recordedInPhase check_6407868738d0_28 e = true ↔ e.sameCase = true ∧
    e.context check_6407868738d0_28.anchor = .yes ∧ e.occurrence check_6407868738d0_28.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6407868738d0_28.mode e = true :=
  timing_iff check_6407868738d0_28 e
example : tests check_6407868738d0_28 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十七条（节选）　补选产生的乡、民族乡、镇人民代表大会代表依照本条规定进行代表资格审查后，由主席团公布代表名单。
指定事件之后的办理记录
-/
def check_6407868738d0_37 : Rule :=
  ⟨"补选产生的乡、民族乡、镇人民代表大会代表依照本条规定进行代表资格审查", "由主席团公布代表名单", .after⟩
theorem rule_6407868738d0_37 (e : Evidence) :
    recordedInPhase check_6407868738d0_37 e = true ↔ e.sameCase = true ∧
    e.context check_6407868738d0_37.anchor = .yes ∧ e.occurrence check_6407868738d0_37.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6407868738d0_37.mode e = true :=
  timing_iff check_6407868738d0_37 e
example : tests check_6407868738d0_37 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第九条（节选）　自治区人民代表大会会议期间，代表团协助代表做好代表建议的收集提交工作。
活动期间的办理记录
-/
def check_2f7eb99c2b52_9 : Rule :=
  ⟨"自治区人民代表大会会议", "代表团协助代表做好代表建议的收集提交工作", .within⟩
theorem rule_2f7eb99c2b52_9 (e : Evidence) :
    recordedInPhase check_2f7eb99c2b52_9 e = true ↔ e.sameCase = true ∧
    e.context check_2f7eb99c2b52_9.anchor = .yes ∧ e.occurrence check_2f7eb99c2b52_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2f7eb99c2b52_9.mode e = true :=
  timing_iff check_2f7eb99c2b52_9 e
example : tests check_2f7eb99c2b52_9 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十一条（节选）　代表在自治区人民代表大会会议期间提出的代表建议，由自治区人民代表大会常务委员会代表工作机构提出交办方案，经自治区人民代表大会常务委员会主任会议研究决定后，及时召开交办会议，由自治区人民代表大会常务委员会办事机构统一交由自治区人民政府、监察委员会、高级人民法院、人民检察院和其他有关机关、组织以及自治区人民代表大会有关专门委员会、常务委员会有关工作机构研究办理并答复代表。
指定事件之后的办理记录
-/
def check_2f7eb99c2b52_11 : Rule :=
  ⟨"代表在自治区人民代表大会会议期间提出的代表建议，由自治区人民代表大会常务委员会代表工作机构提出交办方案，经自治区人民代表大会常务委员会主任会议研究决定", "及时召开交办会议，由自治区人民代表大会常务委员会办事机构统一交由自治区人民政府、监察委员会、高级人民法院、人民检察院和其他有关机关、组织以及自治区人民代表大会有关专门委员会、常务委员会有关工作机构研究办理并答复代表", .after⟩
theorem rule_2f7eb99c2b52_11 (e : Evidence) :
    recordedInPhase check_2f7eb99c2b52_11 e = true ↔ e.sameCase = true ∧
    e.context check_2f7eb99c2b52_11.anchor = .yes ∧ e.occurrence check_2f7eb99c2b52_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2f7eb99c2b52_11.mode e = true :=
  timing_iff check_2f7eb99c2b52_11 e
example : tests check_2f7eb99c2b52_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十四条（节选）　自治区人民代表大会专门委员会、常务委员会有关工作机构应当围绕自治区中心工作，结合重点工作安排以及代表反映比较集中、涉及人民群众切身利益的重大问题，提出拟重点督办的代表建议，经自治区人民代表大会常务委员会主任会议审定后，交由有关机关、组织重点研究办理。
指定事件之后的办理记录
-/
def check_2f7eb99c2b52_24 : Rule :=
  ⟨"自治区人民代表大会专门委员会、常务委员会有关工作机构应当围绕自治区中心工作，结合重点工作安排以及代表反映比较集中、涉及人民群众切身利益的重大问题，提出拟重点督办的代表建议，经自治区人民代表大会常务委员会主任会议审定", "交由有关机关、组织重点研究办理", .after⟩
theorem rule_2f7eb99c2b52_24 (e : Evidence) :
    recordedInPhase check_2f7eb99c2b52_24 e = true ↔ e.sameCase = true ∧
    e.context check_2f7eb99c2b52_24.anchor = .yes ∧ e.occurrence check_2f7eb99c2b52_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2f7eb99c2b52_24.mode e = true :=
  timing_iff check_2f7eb99c2b52_24 e
example : tests check_2f7eb99c2b52_24 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十六条（节选）　大会闭会后，专门委员会审议大会主席团交付的代表议案,先由相关工作委员会进行研究分析，提出代表议案审议工作的安排建议。
指定事件之后的办理记录
-/
def check_3f47d77c3759_16 : Rule :=
  ⟨"大会闭会", "专门委员会审议大会主席团交付的代表议案,先由相关工作委员会进行研究分析，提出代表议案审议工作的安排建议", .after⟩
theorem rule_3f47d77c3759_16 (e : Evidence) :
    recordedInPhase check_3f47d77c3759_16 e = true ↔ e.sameCase = true ∧
    e.context check_3f47d77c3759_16.anchor = .yes ∧ e.occurrence check_3f47d77c3759_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3f47d77c3759_16.mode e = true :=
  timing_iff check_3f47d77c3759_16 e
example : tests check_3f47d77c3759_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第四条（节选）　在自治区人民代表大会闭会期间，自治区主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长因故不能担任职务的时候，由主任会议提名，分别从自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院副职人员中决定代理主席、代理主任、代理院长、代理检察长。
活动期间的办理记录
-/
def check_0a61a79d654c_4 : Rule :=
  ⟨"在自治区人民代表大会闭会", "自治区主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长因故不能担任职务的时候，由主任会议提名，分别从自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院副职人员中决定代理主席、代理主任、代理院长、代理检察长", .within⟩
theorem rule_0a61a79d654c_4 (e : Evidence) :
    recordedInPhase check_0a61a79d654c_4 e = true ↔ e.sameCase = true ∧
    e.context check_0a61a79d654c_4.anchor = .yes ∧ e.occurrence check_0a61a79d654c_4.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0a61a79d654c_4.mode e = true :=
  timing_iff check_0a61a79d654c_4 e
example : tests check_0a61a79d654c_4 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第六条（节选）　在自治区人民代表大会闭会期间，根据自治区主席的提名，决定任免个别自治区副主席。
活动期间的办理记录
-/
def check_0a61a79d654c_6 : Rule :=
  ⟨"在自治区人民代表大会闭会", "根据自治区主席的提名，决定任免个别自治区副主席", .within⟩
theorem rule_0a61a79d654c_6 (e : Evidence) :
    recordedInPhase check_0a61a79d654c_6 e = true ↔ e.sameCase = true ∧
    e.context check_0a61a79d654c_6.anchor = .yes ∧ e.occurrence check_0a61a79d654c_6.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0a61a79d654c_6.mode e = true :=
  timing_iff check_0a61a79d654c_6 e
example : tests check_0a61a79d654c_6 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十九条（节选）　在自治区人民代表大会闭会期间，自治区人大常委会组成人员，自治区主席、副主席，自治区监察委员会主任，自治区高级人民法院院长，自治区人民检察院检察长可以向常委会提出辞职，由常委会会议决定是否接受辞职。
活动期间的办理记录
-/
def check_0a61a79d654c_29 : Rule :=
  ⟨"在自治区人民代表大会闭会", "自治区人大常委会组成人员，自治区主席、副主席，自治区监察委员会主任，自治区高级人民法院院长，自治区人民检察院检察长可以向常委会提出辞职，由常委会会议决定是否接受辞职", .within⟩
theorem rule_0a61a79d654c_29 (e : Evidence) :
    recordedInPhase check_0a61a79d654c_29 e = true ↔ e.sameCase = true ∧
    e.context check_0a61a79d654c_29.anchor = .yes ∧ e.occurrence check_0a61a79d654c_29.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0a61a79d654c_29.mode e = true :=
  timing_iff check_0a61a79d654c_29 e
example : tests check_0a61a79d654c_29 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十二条（节选）　在自治区人民代表大会闭会期间，根据自治区主席的提请，决定撤销个别自治区副主席和自治区人民政府秘书长、厅长、委员会主任职务。
活动期间的办理记录
-/
def check_0a61a79d654c_32 : Rule :=
  ⟨"在自治区人民代表大会闭会", "根据自治区主席的提请，决定撤销个别自治区副主席和自治区人民政府秘书长、厅长、委员会主任职务", .within⟩
theorem rule_0a61a79d654c_32 (e : Evidence) :
    recordedInPhase check_0a61a79d654c_32 e = true ↔ e.sameCase = true ∧
    e.context check_0a61a79d654c_32.anchor = .yes ∧ e.occurrence check_0a61a79d654c_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0a61a79d654c_32.mode e = true :=
  timing_iff check_0a61a79d654c_32 e
example : tests check_0a61a79d654c_32 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十四条（节选）　常委会组成人员接到常委会会议通知后，应当妥善安排好日常工作，按时出席会议。
指定事件之后的办理记录
-/
def check_d9ce1acfd9b9_14 : Rule :=
  ⟨"常委会组成人员接到常委会会议通知", "应当妥善安排好日常工作，按时出席会议", .after⟩
theorem rule_d9ce1acfd9b9_14 (e : Evidence) :
    recordedInPhase check_d9ce1acfd9b9_14 e = true ↔ e.sameCase = true ∧
    e.context check_d9ce1acfd9b9_14.anchor = .yes ∧ e.occurrence check_d9ce1acfd9b9_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d9ce1acfd9b9_14.mode e = true :=
  timing_iff check_d9ce1acfd9b9_14 e
example : tests check_d9ce1acfd9b9_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第九条（节选）　常务委员会会议闭会后，主任会议应当及时确定举行下一次常务委员会会议的时间，并初步拟定会议议题。
指定事件之后的办理记录
-/
def check_f9fdba8a2601_9 : Rule :=
  ⟨"常务委员会会议闭会", "主任会议应当及时确定举行下一次常务委员会会议的时间，并初步拟定会议议题", .after⟩
theorem rule_f9fdba8a2601_9 (e : Evidence) :
    recordedInPhase check_f9fdba8a2601_9 e = true ↔ e.sameCase = true ∧
    e.context check_f9fdba8a2601_9.anchor = .yes ∧ e.occurrence check_f9fdba8a2601_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f9fdba8a2601_9.mode e = true :=
  timing_iff check_f9fdba8a2601_9 e
example : tests check_f9fdba8a2601_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十三条（节选）　根据主任会议安排，自治区人民代表大会专门委员会或者常务委员会工作机构负责组织常务委员会组成人员，在常务委员会会议举行前，围绕会议议题进行执法检查、视察、调查研究。
指定事件之前的办理记录
-/
def check_f9fdba8a2601_13 : Rule :=
  ⟨"根据主任会议安排，自治区人民代表大会专门委员会或者常务委员会工作机构负责组织常务委员会组成人员，在常务委员会会议举行", "围绕会议议题进行执法检查、视察、调查研究", .before⟩
theorem rule_f9fdba8a2601_13 (e : Evidence) :
    recordedInPhase check_f9fdba8a2601_13 e = true ↔ e.sameCase = true ∧
    e.context check_f9fdba8a2601_13.anchor = .yes ∧ e.occurrence check_f9fdba8a2601_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f9fdba8a2601_13.mode e = true :=
  timing_iff check_f9fdba8a2601_13 e
example : tests check_f9fdba8a2601_13 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十二条（节选）　罢免案经常务委员会会议审议后，由主任会议提请常务委员会全体会议表决。
指定事件之后的办理记录
-/
def check_f9fdba8a2601_42 : Rule :=
  ⟨"罢免案经常务委员会会议审议", "由主任会议提请常务委员会全体会议表决", .after⟩
theorem rule_f9fdba8a2601_42 (e : Evidence) :
    recordedInPhase check_f9fdba8a2601_42 e = true ↔ e.sameCase = true ∧
    e.context check_f9fdba8a2601_42.anchor = .yes ∧ e.occurrence check_f9fdba8a2601_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f9fdba8a2601_42.mode e = true :=
  timing_iff check_f9fdba8a2601_42 e
example : tests check_f9fdba8a2601_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十四条（节选）　经调解达成调解协议后，当事人可以依法申请司法确认。
指定事件之后的办理记录
-/
def check_9d83558788e6_34 : Rule :=
  ⟨"经调解达成调解协议", "当事人可以依法申请司法确认", .after⟩
theorem rule_9d83558788e6_34 (e : Evidence) :
    recordedInPhase check_9d83558788e6_34 e = true ↔ e.sameCase = true ∧
    e.context check_9d83558788e6_34.anchor = .yes ∧ e.occurrence check_9d83558788e6_34.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9d83558788e6_34.mode e = true :=
  timing_iff check_9d83558788e6_34 e
example : tests check_9d83558788e6_34 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十一条（节选）　非政府投资的重大信息工程建设项目，建设单位应当在依法办理相关手续后，报所在地县级人民政府信息化主管部门备案。
指定事件之后的办理记录
-/
def check_1ac8ba9c4060_11 : Rule :=
  ⟨"非政府投资的重大信息工程建设项目，建设单位应当在依法办理相关手续", "报所在地县级人民政府信息化主管部门备案", .after⟩
theorem rule_1ac8ba9c4060_11 (e : Evidence) :
    recordedInPhase check_1ac8ba9c4060_11 e = true ↔ e.sameCase = true ∧
    e.context check_1ac8ba9c4060_11.anchor = .yes ∧ e.occurrence check_1ac8ba9c4060_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1ac8ba9c4060_11.mode e = true :=
  timing_iff check_1ac8ba9c4060_11 e
example : tests check_1ac8ba9c4060_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十五条（节选）　信息工程建设项目竣工后，应当按照国家和自治区有关信息工程验收规定进行验收，验收合格后方可投入使用。
指定事件之后的办理记录
-/
def check_1ac8ba9c4060_15 : Rule :=
  ⟨"信息工程建设项目竣工", "应当按照国家和自治区有关信息工程验收规定进行验收，验收合格后方可投入使用", .after⟩
theorem rule_1ac8ba9c4060_15 (e : Evidence) :
    recordedInPhase check_1ac8ba9c4060_15 e = true ↔ e.sameCase = true ∧
    e.context check_1ac8ba9c4060_15.anchor = .yes ∧ e.occurrence check_1ac8ba9c4060_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_1ac8ba9c4060_15.mode e = true :=
  timing_iff check_1ac8ba9c4060_15 e
example : tests check_1ac8ba9c4060_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十二条（节选）　公路建设工程交工验收前，监理单位应当根据有关标准和规范要求对工程质量进行检查验证，编制工程质量评定报告，并提交建设单位。
指定事件之前的办理记录
-/
def check_296239ff5565_32 : Rule :=
  ⟨"公路建设工程交工验收", "监理单位应当根据有关标准和规范要求对工程质量进行检查验证，编制工程质量评定报告，并提交建设单位", .before⟩
theorem rule_296239ff5565_32 (e : Evidence) :
    recordedInPhase check_296239ff5565_32 e = true ↔ e.sameCase = true ∧
    e.context check_296239ff5565_32.anchor = .yes ∧ e.occurrence check_296239ff5565_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_296239ff5565_32.mode e = true :=
  timing_iff check_296239ff5565_32 e
example : tests check_296239ff5565_32 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十六条（节选）　申请拖拉机、联合收割机驾驶证的人员在培训期间，应在教练员的指导下，按照指定的路线驾驶拖拉机、联合收割机。
活动期间的办理记录
-/
def check_b1ab13f06661_16 : Rule :=
  ⟨"申请拖拉机、联合收割机驾驶证的人员在培训", "应在教练员的指导下，按照指定的路线驾驶拖拉机、联合收割机", .within⟩
theorem rule_b1ab13f06661_16 (e : Evidence) :
    recordedInPhase check_b1ab13f06661_16 e = true ↔ e.sameCase = true ∧
    e.context check_b1ab13f06661_16.anchor = .yes ∧ e.occurrence check_b1ab13f06661_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b1ab13f06661_16.mode e = true :=
  timing_iff check_b1ab13f06661_16 e
example : tests check_b1ab13f06661_16 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第十五条（节选）　历史文化名城的保护规划由州、市（地）人民政府（行署）审查同意后，报自治区人民政府审批。
指定事件之后的办理记录
-/
def check_db524b3a98be_15 : Rule :=
  ⟨"历史文化名城的保护规划由州、市（地）人民政府（行署）审查同意", "报自治区人民政府审批", .after⟩
theorem rule_db524b3a98be_15 (e : Evidence) :
    recordedInPhase check_db524b3a98be_15 e = true ↔ e.sameCase = true ∧
    e.context check_db524b3a98be_15.anchor = .yes ∧ e.occurrence check_db524b3a98be_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_db524b3a98be_15.mode e = true :=
  timing_iff check_db524b3a98be_15 e
example : tests check_db524b3a98be_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十三条（节选）　县、自治县、不设区的市、市辖区人民代表大会代表的具体名额，由本级人民代表大会常务委员会提出，经自治州、设区的市人民代表大会常务委员会或者地区人大工作委员会审核后，报自治区人民代表大会常务委员会依法确定。
指定事件之后的办理记录
-/
def check_2661f2031802_13 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区人民代表大会代表的具体名额，由本级人民代表大会常务委员会提出，经自治州、设区的市人民代表大会常务委员会或者地区人大工作委员会审核", "报自治区人民代表大会常务委员会依法确定", .after⟩
theorem rule_2661f2031802_13 (e : Evidence) :
    recordedInPhase check_2661f2031802_13 e = true ↔ e.sameCase = true ∧
    e.context check_2661f2031802_13.anchor = .yes ∧ e.occurrence check_2661f2031802_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2661f2031802_13.mode e = true :=
  timing_iff check_2661f2031802_13 e
example : tests check_2661f2031802_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十二条（节选）　投票选举之前，对选民要进行一次核实，变动名单应予公布。
指定事件之前的办理记录
-/
def check_2661f2031802_32 : Rule :=
  ⟨"投票选举", "对选民要进行一次核实，变动名单应予公布", .before⟩
theorem rule_2661f2031802_32 (e : Evidence) :
    recordedInPhase check_2661f2031802_32 e = true ↔ e.sameCase = true ∧
    e.context check_2661f2031802_32.anchor = .yes ∧ e.occurrence check_2661f2031802_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2661f2031802_32.mode e = true :=
  timing_iff check_2661f2031802_32 e
example : tests check_2661f2031802_32 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十三条（节选）　发展规划草案在报送审核或者批准前，发展规划编制部门应当组织发展规划专家咨询委员会或者专家咨询小组进行论证，并出具专家咨询委员会或者专家咨询小组论证报告。
指定事件之前的办理记录
-/
def check_5d7268523e8a_23 : Rule :=
  ⟨"发展规划草案在报送审核或者批准", "发展规划编制部门应当组织发展规划专家咨询委员会或者专家咨询小组进行论证，并出具专家咨询委员会或者专家咨询小组论证报告", .before⟩
theorem rule_5d7268523e8a_23 (e : Evidence) :
    recordedInPhase check_5d7268523e8a_23 e = true ↔ e.sameCase = true ∧
    e.context check_5d7268523e8a_23.anchor = .yes ∧ e.occurrence check_5d7268523e8a_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5d7268523e8a_23.mode e = true :=
  timing_iff check_5d7268523e8a_23 e
example : tests check_5d7268523e8a_23 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十五条（节选）　国民经济和社会发展总体规划草案、国民经济和社会发展年度计划草案在报送批准前，应当听取本级人民代表大会有关专门委员会、人民代表大会常务委员会有关工作委员会和政治协商会议有关专门委员会的意见。
指定事件之前的办理记录
-/
def check_5d7268523e8a_25 : Rule :=
  ⟨"国民经济和社会发展总体规划草案、国民经济和社会发展年度计划草案在报送批准", "应当听取本级人民代表大会有关专门委员会、人民代表大会常务委员会有关工作委员会和政治协商会议有关专门委员会的意见", .before⟩
theorem rule_5d7268523e8a_25 (e : Evidence) :
    recordedInPhase check_5d7268523e8a_25 e = true ↔ e.sameCase = true ∧
    e.context check_5d7268523e8a_25.anchor = .yes ∧ e.occurrence check_5d7268523e8a_25.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5d7268523e8a_25.mode e = true :=
  timing_iff check_5d7268523e8a_25 e
example : tests check_5d7268523e8a_25 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十一条（节选）　发展规划经批准后，发展规划编制部门应当及时制定实施方案，对政府承担的职责和任务进行分解落实，明确责任分工，确定时序进度，落实具体措施。
指定事件之后的办理记录
-/
def check_5d7268523e8a_31 : Rule :=
  ⟨"发展规划经批准", "发展规划编制部门应当及时制定实施方案，对政府承担的职责和任务进行分解落实，明确责任分工，确定时序进度，落实具体措施", .after⟩
theorem rule_5d7268523e8a_31 (e : Evidence) :
    recordedInPhase check_5d7268523e8a_31 e = true ↔ e.sameCase = true ∧
    e.context check_5d7268523e8a_31.anchor = .yes ∧ e.occurrence check_5d7268523e8a_31.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5d7268523e8a_31.mode e = true :=
  timing_iff check_5d7268523e8a_31 e
example : tests check_5d7268523e8a_31 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十五条（节选）　发展规划规划期满后，发展规划编制部门应当组织对规划实施情况进行总结评估，评估报告报发展规划批准机关审查。
指定事件之后的办理记录
-/
def check_5d7268523e8a_35 : Rule :=
  ⟨"发展规划规划期满", "发展规划编制部门应当组织对规划实施情况进行总结评估，评估报告报发展规划批准机关审查", .after⟩
theorem rule_5d7268523e8a_35 (e : Evidence) :
    recordedInPhase check_5d7268523e8a_35 e = true ↔ e.sameCase = true ∧
    e.context check_5d7268523e8a_35.anchor = .yes ∧ e.occurrence check_5d7268523e8a_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5d7268523e8a_35.mode e = true :=
  timing_iff check_5d7268523e8a_35 e
example : tests check_5d7268523e8a_35 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十条（节选）　自治区人民政府司法行政部门按照年度编制司法鉴定人和司法鉴定机构名册，报国务院司法行政部门备案后，予以公告。
指定事件之后的办理记录
-/
def check_4a59f2d6ac94_10 : Rule :=
  ⟨"自治区人民政府司法行政部门按照年度编制司法鉴定人和司法鉴定机构名册，报国务院司法行政部门备案", "予以公告", .after⟩
theorem rule_4a59f2d6ac94_10 (e : Evidence) :
    recordedInPhase check_4a59f2d6ac94_10 e = true ↔ e.sameCase = true ∧
    e.context check_4a59f2d6ac94_10.anchor = .yes ∧ e.occurrence check_4a59f2d6ac94_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4a59f2d6ac94_10.mode e = true :=
  timing_iff check_4a59f2d6ac94_10 e
example : tests check_4a59f2d6ac94_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十四条（节选）　人大有关专门委员会或者常务委员会有关工作机构审查结束后，将书面审查意见反馈备案审查工作机构。
指定事件之后的办理记录
-/
def check_b10fe4d451d5_24 : Rule :=
  ⟨"人大有关专门委员会或者常务委员会有关工作机构审查结束", "将书面审查意见反馈备案审查工作机构", .after⟩
theorem rule_b10fe4d451d5_24 (e : Evidence) :
    recordedInPhase check_b10fe4d451d5_24 e = true ↔ e.sameCase = true ∧
    e.context check_b10fe4d451d5_24.anchor = .yes ∧ e.occurrence check_b10fe4d451d5_24.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b10fe4d451d5_24.mode e = true :=
  timing_iff check_b10fe4d451d5_24 e
example : tests check_b10fe4d451d5_24 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十九条（节选）　人大常委会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过规范性文件备案审查信息平台向制定机关反馈审查结果。
指定事件之后的办理记录
-/
def check_b10fe4d451d5_39 : Rule :=
  ⟨"人大常委会对规范性文件的主动审查工作结束", "备案审查工作机构可以通过规范性文件备案审查信息平台向制定机关反馈审查结果", .after⟩
theorem rule_b10fe4d451d5_39 (e : Evidence) :
    recordedInPhase check_b10fe4d451d5_39 e = true ↔ e.sameCase = true ∧
    e.context check_b10fe4d451d5_39.anchor = .yes ∧ e.occurrence check_b10fe4d451d5_39.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b10fe4d451d5_39.mode e = true :=
  timing_iff check_b10fe4d451d5_39 e
example : tests check_b10fe4d451d5_39 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果反馈审查要求、审查建议提起人。
指定事件之后的办理记录
-/
def check_b10fe4d451d5_40 : Rule :=
  ⟨"根据审查要求、审查建议进行的规范性文件审查工作结束", "备案审查工作机构应当将审查结果反馈审查要求、审查建议提起人", .after⟩
theorem rule_b10fe4d451d5_40 (e : Evidence) :
    recordedInPhase check_b10fe4d451d5_40 e = true ↔ e.sameCase = true ∧
    e.context check_b10fe4d451d5_40.anchor = .yes ∧ e.occurrence check_b10fe4d451d5_40.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b10fe4d451d5_40.mode e = true :=
  timing_iff check_b10fe4d451d5_40 e
example : tests check_b10fe4d451d5_40 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十三条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构应当做好相关资料的整理，并移交人大常委会办事机构存档。
指定事件之后的办理记录
-/
def check_b10fe4d451d5_43 : Rule :=
  ⟨"规范性文件备案审查工作结束", "备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构应当做好相关资料的整理，并移交人大常委会办事机构存档", .after⟩
theorem rule_b10fe4d451d5_43 (e : Evidence) :
    recordedInPhase check_b10fe4d451d5_43 e = true ↔ e.sameCase = true ∧
    e.context check_b10fe4d451d5_43.anchor = .yes ∧ e.occurrence check_b10fe4d451d5_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b10fe4d451d5_43.mode e = true :=
  timing_iff check_b10fe4d451d5_43 e
example : tests check_b10fe4d451d5_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十七条（节选）　备案审查工作情况报告根据人大常委会组成人员的审议意见修改后，在本级人大常委会公报和门户网站上公开。
指定事件之后的办理记录
-/
def check_b10fe4d451d5_47 : Rule :=
  ⟨"备案审查工作情况报告根据人大常委会组成人员的审议意见修改", "在本级人大常委会公报和门户网站上公开", .after⟩
theorem rule_b10fe4d451d5_47 (e : Evidence) :
    recordedInPhase check_b10fe4d451d5_47 e = true ↔ e.sameCase = true ∧
    e.context check_b10fe4d451d5_47.anchor = .yes ∧ e.occurrence check_b10fe4d451d5_47.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b10fe4d451d5_47.mode e = true :=
  timing_iff check_b10fe4d451d5_47 e
example : tests check_b10fe4d451d5_47 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十一条（节选）　交河故城遗址的重大修缮工程方案，由自治区文物主管部门组织有关专家研究制定，并按法定权限和程序报国家文物行政管理部门批准后，方可实施。
指定事件之后的办理记录
-/
def check_06d78f834f30_11 : Rule :=
  ⟨"交河故城遗址的重大修缮工程方案，由自治区文物主管部门组织有关专家研究制定，并按法定权限和程序报国家文物行政管理部门批准", "方可实施", .after⟩
theorem rule_06d78f834f30_11 (e : Evidence) :
    recordedInPhase check_06d78f834f30_11 e = true ↔ e.sameCase = true ∧
    e.context check_06d78f834f30_11.anchor = .yes ∧ e.occurrence check_06d78f834f30_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_06d78f834f30_11.mode e = true :=
  timing_iff check_06d78f834f30_11 e
example : tests check_06d78f834f30_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十三条（节选）　市场名称核准登记后，方可进行市场摊位、店铺的招商招租。
指定事件之后的办理记录
-/
def check_d1a373923578_13 : Rule :=
  ⟨"市场名称核准登记", "方可进行市场摊位、店铺的招商招租", .after⟩
theorem rule_d1a373923578_13 (e : Evidence) :
    recordedInPhase check_d1a373923578_13 e = true ↔ e.sameCase = true ∧
    e.context check_d1a373923578_13.anchor = .yes ∧ e.occurrence check_d1a373923578_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_d1a373923578_13.mode e = true :=
  timing_iff check_d1a373923578_13 e
example : tests check_d1a373923578_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十一条（节选）　预购、预租房屋交付后，应当换发房屋权属证书，并在房屋权属登记簿中予以记载。
指定事件之后的办理记录
-/
def check_9305dbd0e8f0_51 : Rule :=
  ⟨"预购、预租房屋交付", "应当换发房屋权属证书，并在房屋权属登记簿中予以记载", .after⟩
theorem rule_9305dbd0e8f0_51 (e : Evidence) :
    recordedInPhase check_9305dbd0e8f0_51 e = true ↔ e.sameCase = true ∧
    e.context check_9305dbd0e8f0_51.anchor = .yes ∧ e.occurrence check_9305dbd0e8f0_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9305dbd0e8f0_51.mode e = true :=
  timing_iff check_9305dbd0e8f0_51 e
example : tests check_9305dbd0e8f0_51 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第九条（节选）　建设单位在建设工程开工前，应当向县（市、区）人民政府城市建设档案管理机构或者供热单位查明有关地下供热管网的情况。
指定事件之前的办理记录
-/
def check_ce80f8961a30_9 : Rule :=
  ⟨"建设单位在建设工程开工", "应当向县（市、区）人民政府城市建设档案管理机构或者供热单位查明有关地下供热管网的情况", .before⟩
theorem rule_ce80f8961a30_9 (e : Evidence) :
    recordedInPhase check_ce80f8961a30_9 e = true ↔ e.sameCase = true ∧
    e.context check_ce80f8961a30_9.anchor = .yes ∧ e.occurrence check_ce80f8961a30_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ce80f8961a30_9.mode e = true :=
  timing_iff check_ce80f8961a30_9 e
example : tests check_ce80f8961a30_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十六条（节选）　塔里木河流域综合规划、干流和主要源流综合规划以及专业规划，由塔管局会同流域内州（地）水行政主管部门、兵团师和有关部门编制，经自治区水行政主管部门组织审查后，按规定的程序报批。
指定事件之后的办理记录
-/
def check_8786994bacf9_16 : Rule :=
  ⟨"塔里木河流域综合规划、干流和主要源流综合规划以及专业规划，由塔管局会同流域内州（地）水行政主管部门、兵团师和有关部门编制，经自治区水行政主管部门组织审查", "按规定的程序报批", .after⟩
theorem rule_8786994bacf9_16 (e : Evidence) :
    recordedInPhase check_8786994bacf9_16 e = true ↔ e.sameCase = true ∧
    e.context check_8786994bacf9_16.anchor = .yes ∧ e.occurrence check_8786994bacf9_16.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8786994bacf9_16.mode e = true :=
  timing_iff check_8786994bacf9_16 e
example : tests check_8786994bacf9_16 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十二条（节选）　塔里木河干流和重要源流的水量分配方案、旱情紧急情况下的水量调度预案，由塔管局会同流域内各州（地）、兵团各师编制，自治区水行政主管部门组织审查，经塔委会审核同意后，报自治区人民政府审批。
指定事件之后的办理记录
-/
def check_8786994bacf9_22 : Rule :=
  ⟨"塔里木河干流和重要源流的水量分配方案、旱情紧急情况下的水量调度预案，由塔管局会同流域内各州（地）、兵团各师编制，自治区水行政主管部门组织审查，经塔委会审核同意", "报自治区人民政府审批", .after⟩
theorem rule_8786994bacf9_22 (e : Evidence) :
    recordedInPhase check_8786994bacf9_22 e = true ↔ e.sameCase = true ∧
    e.context check_8786994bacf9_22.anchor = .yes ∧ e.occurrence check_8786994bacf9_22.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8786994bacf9_22.mode e = true :=
  timing_iff check_8786994bacf9_22 e
example : tests check_8786994bacf9_22 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十三条（节选）　塔管局应当根据批准的水量分配方案以及年度来水预测，制定年度水量分配方案，征求州（地）、兵团师意见，经自治区水行政主管部门组织审查后，由塔委会审批。
指定事件之后的办理记录
-/
def check_8786994bacf9_23 : Rule :=
  ⟨"塔管局应当根据批准的水量分配方案以及年度来水预测，制定年度水量分配方案，征求州（地）、兵团师意见，经自治区水行政主管部门组织审查", "由塔委会审批", .after⟩
theorem rule_8786994bacf9_23 (e : Evidence) :
    recordedInPhase check_8786994bacf9_23 e = true ↔ e.sameCase = true ∧
    e.context check_8786994bacf9_23.anchor = .yes ∧ e.occurrence check_8786994bacf9_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8786994bacf9_23.mode e = true :=
  timing_iff check_8786994bacf9_23 e
example : tests check_8786994bacf9_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十条（节选）　流域内编制涉及利用水资源的规划，应当进行规划水资源论证，经征求塔管局意见后，按照国家和自治区有关规定审批。
指定事件之后的办理记录
-/
def check_8786994bacf9_30 : Rule :=
  ⟨"流域内编制涉及利用水资源的规划，应当进行规划水资源论证，经征求塔管局意见", "按照国家和自治区有关规定审批", .after⟩
theorem rule_8786994bacf9_30 (e : Evidence) :
    recordedInPhase check_8786994bacf9_30 e = true ↔ e.sameCase = true ∧
    e.context check_8786994bacf9_30.anchor = .yes ∧ e.occurrence check_8786994bacf9_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8786994bacf9_30.mode e = true :=
  timing_iff check_8786994bacf9_30 e
example : tests check_8786994bacf9_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十一条（节选）　塔里木河干流和主要源流的水功能区划，由塔管局会同有关州（地）水行政主管部门、环境保护行政主管部门和其他有关部门编制，经自治区水行政主管部门会同同级环境保护行政主管部门审核后，报自治区人民政府或者其授权的部门审批。
指定事件之后的办理记录
-/
def check_8786994bacf9_31 : Rule :=
  ⟨"塔里木河干流和主要源流的水功能区划，由塔管局会同有关州（地）水行政主管部门、环境保护行政主管部门和其他有关部门编制，经自治区水行政主管部门会同同级环境保护行政主管部门审核", "报自治区人民政府或者其授权的部门审批", .after⟩
theorem rule_8786994bacf9_31 (e : Evidence) :
    recordedInPhase check_8786994bacf9_31 e = true ↔ e.sameCase = true ∧
    e.context check_8786994bacf9_31.anchor = .yes ∧ e.occurrence check_8786994bacf9_31.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_8786994bacf9_31.mode e = true :=
  timing_iff check_8786994bacf9_31 e
example : tests check_8786994bacf9_31 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十四条（节选）　天山自然遗产地保护规划经批准后，应当向社会公布，并允许任何单位和个人查阅。
指定事件之后的办理记录
-/
def check_9ad033b7f82c_14 : Rule :=
  ⟨"天山自然遗产地保护规划经批准", "应当向社会公布，并允许任何单位和个人查阅", .after⟩
theorem rule_9ad033b7f82c_14 (e : Evidence) :
    recordedInPhase check_9ad033b7f82c_14 e = true ↔ e.sameCase = true ∧
    e.context check_9ad033b7f82c_14.anchor = .yes ∧ e.occurrence check_9ad033b7f82c_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_9ad033b7f82c_14.mode e = true :=
  timing_iff check_9ad033b7f82c_14 e
example : tests check_9ad033b7f82c_14 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第十一条（节选）　网络产品提供者、网络运营者接到通知后，应当及时采取必要措施予以制止，防止信息扩散。
指定事件之后的办理记录
-/
def check_6f3e0f6994b1_11 : Rule :=
  ⟨"网络产品提供者、网络运营者接到通知", "应当及时采取必要措施予以制止，防止信息扩散", .after⟩
theorem rule_6f3e0f6994b1_11 (e : Evidence) :
    recordedInPhase check_6f3e0f6994b1_11 e = true ↔ e.sameCase = true ∧
    e.context check_6f3e0f6994b1_11.anchor = .yes ∧ e.occurrence check_6f3e0f6994b1_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6f3e0f6994b1_11.mode e = true :=
  timing_iff check_6f3e0f6994b1_11 e
example : tests check_6f3e0f6994b1_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十一条（节选）　宗教活动场所的设立申请获批准后，方可办理该宗教活动场所的规划、用地、建设许可手续等筹建事项。
指定事件之后的办理记录
-/
def check_bffa01816302_21 : Rule :=
  ⟨"宗教活动场所的设立申请获批准", "方可办理该宗教活动场所的规划、用地、建设许可手续等筹建事项", .after⟩
theorem rule_bffa01816302_21 (e : Evidence) :
    recordedInPhase check_bffa01816302_21 e = true ↔ e.sameCase = true ∧
    e.context check_bffa01816302_21.anchor = .yes ∧ e.occurrence check_bffa01816302_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bffa01816302_21.mode e = true :=
  timing_iff check_bffa01816302_21 e
example : tests check_bffa01816302_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十一条（节选）　从事互联网宗教信息服务，应当经自治区人民政府宗教事务部门审核同意后，按照国家和自治区互联网宗教信息服务管理有关规定办理。
指定事件之后的办理记录
-/
def check_bffa01816302_51 : Rule :=
  ⟨"从事互联网宗教信息服务，应当经自治区人民政府宗教事务部门审核同意", "按照国家和自治区互联网宗教信息服务管理有关规定办理", .after⟩
theorem rule_bffa01816302_51 (e : Evidence) :
    recordedInPhase check_bffa01816302_51 e = true ↔ e.sameCase = true ∧
    e.context check_bffa01816302_51.anchor = .yes ∧ e.occurrence check_bffa01816302_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bffa01816302_51.mode e = true :=
  timing_iff check_bffa01816302_51 e
example : tests check_bffa01816302_51 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十五条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和本级人民代表大会代表，对有关工作进行专题调查研究或者视察。
指定事件之前的办理记录
-/
def check_6b08f83b555a_15 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告", "主任会议可以组织常务委员会组成人员和本级人民代表大会代表，对有关工作进行专题调查研究或者视察", .before⟩
theorem rule_6b08f83b555a_15 (e : Evidence) :
    recordedInPhase check_6b08f83b555a_15 e = true ↔ e.sameCase = true ∧
    e.context check_6b08f83b555a_15.anchor = .yes ∧ e.occurrence check_6b08f83b555a_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6b08f83b555a_15.mode e = true :=
  timing_iff check_6b08f83b555a_15 e
example : tests check_6b08f83b555a_15 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十二条（节选）　执法检查结束后，应当将执法检查情况书面报送全国人民代表大会常务委员会。
指定事件之后的办理记录
-/
def check_6b08f83b555a_42 : Rule :=
  ⟨"执法检查结束", "应当将执法检查情况书面报送全国人民代表大会常务委员会", .after⟩
theorem rule_6b08f83b555a_42 (e : Evidence) :
    recordedInPhase check_6b08f83b555a_42 e = true ↔ e.sameCase = true ∧
    e.context check_6b08f83b555a_42.anchor = .yes ∧ e.occurrence check_6b08f83b555a_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6b08f83b555a_42.mode e = true :=
  timing_iff check_6b08f83b555a_42 e
example : tests check_6b08f83b555a_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十九条（节选）　撤职案提请常务委员会会议表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
指定事件之前的办理记录
-/
def check_6b08f83b555a_69 : Rule :=
  ⟨"撤职案提请常务委员会会议表决", "被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议", .before⟩
theorem rule_6b08f83b555a_69 (e : Evidence) :
    recordedInPhase check_6b08f83b555a_69 e = true ↔ e.sameCase = true ∧
    e.context check_6b08f83b555a_69.anchor = .yes ∧ e.occurrence check_6b08f83b555a_69.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6b08f83b555a_69.mode e = true :=
  timing_iff check_6b08f83b555a_69 e
example : tests check_6b08f83b555a_69 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十三条（节选）　设区的市、县（市）人民政府提出征收土地申请前，应当将社会保障费用足额存入财政部门指定的社会保障资金专户，主要用于符合条件的被征地农民的养老保险等社会保险缴费补贴，单独列支，专款专用。
指定事件之前的办理记录
-/
def check_07312b78c923_33 : Rule :=
  ⟨"设区的市、县（市）人民政府提出征收土地申请", "应当将社会保障费用足额存入财政部门指定的社会保障资金专户，主要用于符合条件的被征地农民的养老保险等社会保险缴费补贴，单独列支，专款专用", .before⟩
theorem rule_07312b78c923_33 (e : Evidence) :
    recordedInPhase check_07312b78c923_33 e = true ↔ e.sameCase = true ∧
    e.context check_07312b78c923_33.anchor = .yes ∧ e.occurrence check_07312b78c923_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_07312b78c923_33.mode e = true :=
  timing_iff check_07312b78c923_33 e
example : tests check_07312b78c923_33 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十一条（节选）　乌鲁木齐市总体规划，由自治区人民政府审查同意后，报国务院审批。
指定事件之后的办理记录
-/
def check_751548831eca_11 : Rule :=
  ⟨"乌鲁木齐市总体规划，由自治区人民政府审查同意", "报国务院审批", .after⟩
theorem rule_751548831eca_11 (e : Evidence) :
    recordedInPhase check_751548831eca_11 e = true ↔ e.sameCase = true ∧
    e.context check_751548831eca_11.anchor = .yes ∧ e.occurrence check_751548831eca_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_751548831eca_11.mode e = true :=
  timing_iff check_751548831eca_11 e
example : tests check_751548831eca_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第十一条（节选）　保护规划编制完成后，应当由规划编制组织单位报自治区文物行政部门会同城乡建设规划等部门组织评审。
指定事件之后的办理记录
-/
def check_65f87b0c8753_11 : Rule :=
  ⟨"保护规划编制完成", "应当由规划编制组织单位报自治区文物行政部门会同城乡建设规划等部门组织评审", .after⟩
theorem rule_65f87b0c8753_11 (e : Evidence) :
    recordedInPhase check_65f87b0c8753_11 e = true ↔ e.sameCase = true ∧
    e.context check_65f87b0c8753_11.anchor = .yes ∧ e.occurrence check_65f87b0c8753_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_65f87b0c8753_11.mode e = true :=
  timing_iff check_65f87b0c8753_11 e
example : tests check_65f87b0c8753_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十五条（节选）　水功能区划经批准后，应当划定水功能区界线、设置标志。
指定事件之后的办理记录
-/
def check_c4b4ccb13a8e_15 : Rule :=
  ⟨"水功能区划经批准", "应当划定水功能区界线、设置标志", .after⟩
theorem rule_c4b4ccb13a8e_15 (e : Evidence) :
    recordedInPhase check_c4b4ccb13a8e_15 e = true ↔ e.sameCase = true ∧
    e.context check_c4b4ccb13a8e_15.anchor = .yes ∧ e.occurrence check_c4b4ccb13a8e_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c4b4ccb13a8e_15.mode e = true :=
  timing_iff check_c4b4ccb13a8e_15 e
example : tests check_c4b4ccb13a8e_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十条（节选）　自治区人民政府有关行业主管部门应当制订行业用水定额，报同级水行政主管部门和市场监督管理部门审核同意后，由自治区人民政府公布，并报国务院水行政主管部门和市场监督管理部门备案。
指定事件之后的办理记录
-/
def check_c4b4ccb13a8e_30 : Rule :=
  ⟨"自治区人民政府有关行业主管部门应当制订行业用水定额，报同级水行政主管部门和市场监督管理部门审核同意", "由自治区人民政府公布，并报国务院水行政主管部门和市场监督管理部门备案", .after⟩
theorem rule_c4b4ccb13a8e_30 (e : Evidence) :
    recordedInPhase check_c4b4ccb13a8e_30 e = true ↔ e.sameCase = true ∧
    e.context check_c4b4ccb13a8e_30.anchor = .yes ∧ e.occurrence check_c4b4ccb13a8e_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c4b4ccb13a8e_30.mode e = true :=
  timing_iff check_c4b4ccb13a8e_30 e
example : tests check_c4b4ccb13a8e_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十三条（节选）　测绘基础设施建设单位应当依法办理用地手续，建设完成后，设立明显标识，委托当地有关单位指派专人负责管护，并将位置等相关资料，移交测绘基础设施所在地县（市）人民政府自然资源主管部门。
指定事件之后的办理记录
-/
def check_4b95d4548d2d_33 : Rule :=
  ⟨"测绘基础设施建设单位应当依法办理用地手续，建设完成", "设立明显标识，委托当地有关单位指派专人负责管护，并将位置等相关资料，移交测绘基础设施所在地县（市）人民政府自然资源主管部门", .after⟩
theorem rule_4b95d4548d2d_33 (e : Evidence) :
    recordedInPhase check_4b95d4548d2d_33 e = true ↔ e.sameCase = true ∧
    e.context check_4b95d4548d2d_33.anchor = .yes ∧ e.occurrence check_4b95d4548d2d_33.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4b95d4548d2d_33.mode e = true :=
  timing_iff check_4b95d4548d2d_33 e
example : tests check_4b95d4548d2d_33 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十三条（节选）　村民委员会成员候选人经村民选举委员会确认提名有效并进行资格审查后，应当于选举日五日前公布名单。
指定事件之后的办理记录
-/
def check_dbf913d3f972_23 : Rule :=
  ⟨"村民委员会成员候选人经村民选举委员会确认提名有效并进行资格审查", "应当于选举日五日前公布名单", .after⟩
theorem rule_dbf913d3f972_23 (e : Evidence) :
    recordedInPhase check_dbf913d3f972_23 e = true ↔ e.sameCase = true ∧
    e.context check_dbf913d3f972_23.anchor = .yes ∧ e.occurrence check_dbf913d3f972_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dbf913d3f972_23.mode e = true :=
  timing_iff check_dbf913d3f972_23 e
example : tests check_dbf913d3f972_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十条（节选）　投票结束后，村民选举委员会应当封存所有票箱，并于当日在选举大会会场集中，由监票人将所有票箱当众开箱，由唱票人、计票人公开唱票、计票。
指定事件之后的办理记录
-/
def check_dbf913d3f972_30 : Rule :=
  ⟨"投票结束", "村民选举委员会应当封存所有票箱，并于当日在选举大会会场集中，由监票人将所有票箱当众开箱，由唱票人、计票人公开唱票、计票", .after⟩
theorem rule_dbf913d3f972_30 (e : Evidence) :
    recordedInPhase check_dbf913d3f972_30 e = true ↔ e.sameCase = true ∧
    e.context check_dbf913d3f972_30.anchor = .yes ∧ e.occurrence check_dbf913d3f972_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dbf913d3f972_30.mode e = true :=
  timing_iff check_dbf913d3f972_30 e
example : tests check_dbf913d3f972_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十八条（节选）　村民委员会选举工作结束后，应当及时建立并保存选举工作档案。
指定事件之后的办理记录
-/
def check_dbf913d3f972_38 : Rule :=
  ⟨"村民委员会选举工作结束", "应当及时建立并保存选举工作档案", .after⟩
theorem rule_dbf913d3f972_38 (e : Evidence) :
    recordedInPhase check_dbf913d3f972_38 e = true ↔ e.sameCase = true ∧
    e.context check_dbf913d3f972_38.anchor = .yes ∧ e.occurrence check_dbf913d3f972_38.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_dbf913d3f972_38.mode e = true :=
  timing_iff check_dbf913d3f972_38 e
example : tests check_dbf913d3f972_38 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十二条（节选）　自治区、州（市、地）人民政府（行政公署）有关行政主管部门根据本行业、本领域需要，对地方标准立项建议的必要性、可行性进行论证评估后，向同级人民政府（行政公署）标准化行政主管部门提出地方标准立项申请。
指定事件之后的办理记录
-/
def check_6faa9a96f8e2_12 : Rule :=
  ⟨"自治区、州（市、地）人民政府（行政公署）有关行政主管部门根据本行业、本领域需要，对地方标准立项建议的必要性、可行性进行论证评估", "向同级人民政府（行政公署）标准化行政主管部门提出地方标准立项申请", .after⟩
theorem rule_6faa9a96f8e2_12 (e : Evidence) :
    recordedInPhase check_6faa9a96f8e2_12 e = true ↔ e.sameCase = true ∧
    e.context check_6faa9a96f8e2_12.anchor = .yes ∧ e.occurrence check_6faa9a96f8e2_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6faa9a96f8e2_12.mode e = true :=
  timing_iff check_6faa9a96f8e2_12 e
example : tests check_6faa9a96f8e2_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第十七条（节选）　地方标准送审稿经技术审查后，起草单位应当将修改完善的地方标准报批稿以及编制说明、审定意见等材料经提出立项申请的行政主管部门确认后向标准化行政主管部门报批。
指定事件之后的办理记录
-/
def check_6faa9a96f8e2_17 : Rule :=
  ⟨"地方标准送审稿经技术审查", "起草单位应当将修改完善的地方标准报批稿以及编制说明、审定意见等材料经提出立项申请的行政主管部门确认后向标准化行政主管部门报批", .after⟩
theorem rule_6faa9a96f8e2_17 (e : Evidence) :
    recordedInPhase check_6faa9a96f8e2_17 e = true ↔ e.sameCase = true ∧
    e.context check_6faa9a96f8e2_17.anchor = .yes ∧ e.occurrence check_6faa9a96f8e2_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6faa9a96f8e2_17.mode e = true :=
  timing_iff check_6faa9a96f8e2_17 e
example : tests check_6faa9a96f8e2_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十一条（节选）　修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等建筑物及设施，建设单位必须按照河道管理权限，将工程建设方案报送河道主管机关审查同意后，方可按照基本建设程序履行审批手续。
指定事件之后的办理记录
-/
def check_4345d7e6c99b_11 : Rule :=
  ⟨"修建开发水利、防治水害、整治河道的各类工程和跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线等建筑物及设施，建设单位必须按照河道管理权限，将工程建设方案报送河道主管机关审查同意", "方可按照基本建设程序履行审批手续", .after⟩
theorem rule_4345d7e6c99b_11 (e : Evidence) :
    recordedInPhase check_4345d7e6c99b_11 e = true ↔ e.sameCase = true ∧
    e.context check_4345d7e6c99b_11.anchor = .yes ∧ e.occurrence check_4345d7e6c99b_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4345d7e6c99b_11.mode e = true :=
  timing_iff check_4345d7e6c99b_11 e
example : tests check_4345d7e6c99b_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十三条（节选）　地方性法规、自治条例、单行条例和政府规章通过后，制定机关、实施部门可以通过召开新闻发布会、接受专访等方式，进行宣传解读。
指定事件之后的办理记录
-/
def check_ac328a986f09_13 : Rule :=
  ⟨"地方性法规、自治条例、单行条例和政府规章通过", "制定机关、实施部门可以通过召开新闻发布会、接受专访等方式，进行宣传解读", .after⟩
theorem rule_ac328a986f09_13 (e : Evidence) :
    recordedInPhase check_ac328a986f09_13 e = true ↔ e.sameCase = true ∧
    e.context check_ac328a986f09_13.anchor = .yes ∧ e.occurrence check_ac328a986f09_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_ac328a986f09_13.mode e = true :=
  timing_iff check_ac328a986f09_13 e
example : tests check_ac328a986f09_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十二条（节选）　自治区人民政府林业草原主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村等部门依申请或者直接根据湿地的重要性拟定自治区级重要湿地名录以及范围，报自治区人民政府批准后，向社会发布，并向国务院林业草原主管部门备案。
指定事件之后的办理记录
-/
def check_a8a0ffc29d56_12 : Rule :=
  ⟨"自治区人民政府林业草原主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村等部门依申请或者直接根据湿地的重要性拟定自治区级重要湿地名录以及范围，报自治区人民政府批准", "向社会发布，并向国务院林业草原主管部门备案", .after⟩
theorem rule_a8a0ffc29d56_12 (e : Evidence) :
    recordedInPhase check_a8a0ffc29d56_12 e = true ↔ e.sameCase = true ∧
    e.context check_a8a0ffc29d56_12.anchor = .yes ∧ e.occurrence check_a8a0ffc29d56_12.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a8a0ffc29d56_12.mode e = true :=
  timing_iff check_a8a0ffc29d56_12 e
example : tests check_a8a0ffc29d56_12 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第二十七条（节选）　重要湿地修复完成后，报自治区人民政府林业草原主管部门验收，验收合格后依法向社会公开修复情况。
指定事件之后的办理记录
-/
def check_a8a0ffc29d56_27 : Rule :=
  ⟨"重要湿地修复完成", "报自治区人民政府林业草原主管部门验收，验收合格后依法向社会公开修复情况", .after⟩
theorem rule_a8a0ffc29d56_27 (e : Evidence) :
    recordedInPhase check_a8a0ffc29d56_27 e = true ↔ e.sameCase = true ∧
    e.context check_a8a0ffc29d56_27.anchor = .yes ∧ e.occurrence check_a8a0ffc29d56_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a8a0ffc29d56_27.mode e = true :=
  timing_iff check_a8a0ffc29d56_27 e
example : tests check_a8a0ffc29d56_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十二条（节选）　物业保修期限届满后，房屋专有部分的维修、养护由业主负责。
指定事件之后的办理记录
-/
def check_4ff48313a194_72 : Rule :=
  ⟨"物业保修期限届满", "房屋专有部分的维修、养护由业主负责", .after⟩
theorem rule_4ff48313a194_72 (e : Evidence) :
    recordedInPhase check_4ff48313a194_72 e = true ↔ e.sameCase = true ∧
    e.context check_4ff48313a194_72.anchor = .yes ∧ e.occurrence check_4ff48313a194_72.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4ff48313a194_72.mode e = true :=
  timing_iff check_4ff48313a194_72 e
example : tests check_4ff48313a194_72 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十三条（节选）　物业保修期限届满后，共有部分、共用设施设备的维护、保养由物业服务人负责，其中电梯、锅炉等特种设备，应当由特种设备生产厂商负责维护、保养或者由取得相应资质的专业维修单位负责，日常运行和维护费用由物业服务人承担。
指定事件之后的办理记录
-/
def check_4ff48313a194_73 : Rule :=
  ⟨"物业保修期限届满", "共有部分、共用设施设备的维护、保养由物业服务人负责，其中电梯、锅炉等特种设备，应当由特种设备生产厂商负责维护、保养或者由取得相应资质的专业维修单位负责，日常运行和维护费用由物业服务人承担", .after⟩
theorem rule_4ff48313a194_73 (e : Evidence) :
    recordedInPhase check_4ff48313a194_73 e = true ↔ e.sameCase = true ∧
    e.context check_4ff48313a194_73.anchor = .yes ∧ e.occurrence check_4ff48313a194_73.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_4ff48313a194_73.mode e = true :=
  timing_iff check_4ff48313a194_73 e
example : tests check_4ff48313a194_73 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十二条（节选）　自治区人民政府环境保护主管部门应当会同有关部门，根据国家下达的重点污染物排放总量控制指标和区域环境质量改善要求，分解落实自治区重点污染物排放总量控制指标和环境质量目标，报经自治区人民政府批准后，逐级下达执行。
指定事件之后的办理记录
-/
def check_b58c4cce1097_42 : Rule :=
  ⟨"自治区人民政府环境保护主管部门应当会同有关部门，根据国家下达的重点污染物排放总量控制指标和区域环境质量改善要求，分解落实自治区重点污染物排放总量控制指标和环境质量目标，报经自治区人民政府批准", "逐级下达执行", .after⟩
theorem rule_b58c4cce1097_42 (e : Evidence) :
    recordedInPhase check_b58c4cce1097_42 e = true ↔ e.sameCase = true ∧
    e.context check_b58c4cce1097_42.anchor = .yes ∧ e.occurrence check_b58c4cce1097_42.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b58c4cce1097_42.mode e = true :=
  timing_iff check_b58c4cce1097_42 e
example : tests check_b58c4cce1097_42 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第九条（节选）　在社会科学普及周期间，各级人民政府、有关部门和单位应当集中组织开展形式多样、贴近发展、贴近实际、贴近生活、贴近群众的社会科学普及宣传活动。
活动期间的办理记录
-/
def check_2908167ed3f8_9 : Rule :=
  ⟨"在社会科学普及周", "各级人民政府、有关部门和单位应当集中组织开展形式多样、贴近发展、贴近实际、贴近生活、贴近群众的社会科学普及宣传活动", .within⟩
theorem rule_2908167ed3f8_9 (e : Evidence) :
    recordedInPhase check_2908167ed3f8_9 e = true ↔ e.sameCase = true ∧
    e.context check_2908167ed3f8_9.anchor = .yes ∧ e.occurrence check_2908167ed3f8_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_2908167ed3f8_9.mode e = true :=
  timing_iff check_2908167ed3f8_9 e
example : tests check_2908167ed3f8_9 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十七条（节选）　道路旅客运输经营者取得道路运输经营许可后，应当与交通运输主管部门签订经营权使用合同，对运输经营行为、服务质量、运输安全等进行约定。
指定事件之后的办理记录
-/
def check_cf90d061170f_17 : Rule :=
  ⟨"道路旅客运输经营者取得道路运输经营许可", "应当与交通运输主管部门签订经营权使用合同，对运输经营行为、服务质量、运输安全等进行约定", .after⟩
theorem rule_cf90d061170f_17 (e : Evidence) :
    recordedInPhase check_cf90d061170f_17 e = true ↔ e.sameCase = true ∧
    e.context check_cf90d061170f_17.anchor = .yes ∧ e.occurrence check_cf90d061170f_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_cf90d061170f_17.mode e = true :=
  timing_iff check_cf90d061170f_17 e
example : tests check_cf90d061170f_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十条（节选）　用人单位和职工方应当根据审查意见对集体合同进行协商修改后，重新报送。
指定事件之后的办理记录
-/
def check_505ecf508649_30 : Rule :=
  ⟨"用人单位和职工方应当根据审查意见对集体合同进行协商修改", "重新报送", .after⟩
theorem rule_505ecf508649_30 (e : Evidence) :
    recordedInPhase check_505ecf508649_30 e = true ↔ e.sameCase = true ∧
    e.context check_505ecf508649_30.anchor = .yes ∧ e.occurrence check_505ecf508649_30.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_505ecf508649_30.mode e = true :=
  timing_iff check_505ecf508649_30 e
example : tests check_505ecf508649_30 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十六条（节选）　得到有效专门矫治教育的未成年人，按照有关规定进行评估后，专门教育指导委员会可以建议原决定机关作出提前解除专门矫治教育的决定，并根据具体情况依法决定将其转入专门学校（班级）接受专门教育。
指定事件之后的办理记录
-/
def check_6ebf0ceac28a_36 : Rule :=
  ⟨"得到有效专门矫治教育的未成年人，按照有关规定进行评估", "专门教育指导委员会可以建议原决定机关作出提前解除专门矫治教育的决定，并根据具体情况依法决定将其转入专门学校（班级）接受专门教育", .after⟩
theorem rule_6ebf0ceac28a_36 (e : Evidence) :
    recordedInPhase check_6ebf0ceac28a_36 e = true ↔ e.sameCase = true ∧
    e.context check_6ebf0ceac28a_36.anchor = .yes ∧ e.occurrence check_6ebf0ceac28a_36.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_6ebf0ceac28a_36.mode e = true :=
  timing_iff check_6ebf0ceac28a_36 e
example : tests check_6ebf0ceac28a_36 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十九条（节选）　在开发区投资兴办各类企业、事业项目，应当向开发区管委会提高申请，按规定权限审核批准后，依法办理工商税务登记等手续。
指定事件之后的办理记录
-/
def check_a07bc7351f03_19 : Rule :=
  ⟨"在开发区投资兴办各类企业、事业项目，应当向开发区管委会提高申请，按规定权限审核批准", "依法办理工商税务登记等手续", .after⟩
theorem rule_a07bc7351f03_19 (e : Evidence) :
    recordedInPhase check_a07bc7351f03_19 e = true ↔ e.sameCase = true ∧
    e.context check_a07bc7351f03_19.anchor = .yes ∧ e.occurrence check_a07bc7351f03_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_a07bc7351f03_19.mode e = true :=
  timing_iff check_a07bc7351f03_19 e
example : tests check_a07bc7351f03_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十七条（节选）　投资者在开发区投资开办各类企业事业项目，按规定权限审核批准后，依法办理工商、税务、质量监督等相关登记手续。
指定事件之后的办理记录
-/
def check_5e04ada246c0_17 : Rule :=
  ⟨"投资者在开发区投资开办各类企业事业项目，按规定权限审核批准", "依法办理工商、税务、质量监督等相关登记手续", .after⟩
theorem rule_5e04ada246c0_17 (e : Evidence) :
    recordedInPhase check_5e04ada246c0_17 e = true ↔ e.sameCase = true ∧
    e.context check_5e04ada246c0_17.anchor = .yes ∧ e.occurrence check_5e04ada246c0_17.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_5e04ada246c0_17.mode e = true :=
  timing_iff check_5e04ada246c0_17 e
example : tests check_5e04ada246c0_17 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
