import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十五条（节选）　主任会议举行前，主任会议成员应就会议议题做好审议准备。
指定事件之前的办理记录
-/
def check_b6d160302ee2_15 : Rule :=
  ⟨"主任会议举行", "主任会议成员应就会议议题做好审议准备", .before⟩
theorem rule_b6d160302ee2_15 (e : Evidence) :
    recordedInPhase check_b6d160302ee2_15 e = true ↔ e.sameCase = true ∧
    e.context check_b6d160302ee2_15.anchor = .yes ∧ e.occurrence check_b6d160302ee2_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b6d160302ee2_15.mode e = true :=
  timing_iff check_b6d160302ee2_15 e
example : tests check_b6d160302ee2_15 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十条（节选）　在市人民代表大会会议举行期间，常务委员会和各专门委员会的办事机构负责人，市人民政府办事机构和有关工作部门的负责人，市高级人民法院、市人民检察院的有关负责人，应当到会处理代表提出的对本部门的建议、批评和意见。
活动期间的办理记录
-/
def check_7de648ef3620_40 : Rule :=
  ⟨"在市人民代表大会会议举行", "常务委员会和各专门委员会的办事机构负责人，市人民政府办事机构和有关工作部门的负责人，市高级人民法院、市人民检察院的有关负责人，应当到会处理代表提出的对本部门的建议、批评和意见", .within⟩
theorem rule_7de648ef3620_40 (e : Evidence) :
    recordedInPhase check_7de648ef3620_40 e = true ↔ e.sameCase = true ∧
    e.context check_7de648ef3620_40.anchor = .yes ∧ e.occurrence check_7de648ef3620_40.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_7de648ef3620_40.mode e = true :=
  timing_iff check_7de648ef3620_40 e
example : tests check_7de648ef3620_40 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十九条（节选）　常务委员会听取和审议专项工作报告前，有关专门委员会或者常务委员会有关工作机构应当将视察、专题调查研究中发现的问题以及各方面对专项工作的意见进行汇总，由常务委员会办事机构交本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应。
指定事件之前的办理记录
-/
def check_c63def2813fc_19 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告", "有关专门委员会或者常务委员会有关工作机构应当将视察、专题调查研究中发现的问题以及各方面对专项工作的意见进行汇总，由常务委员会办事机构交本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应", .before⟩
theorem rule_c63def2813fc_19 (e : Evidence) :
    recordedInPhase check_c63def2813fc_19 e = true ↔ e.sameCase = true ∧
    e.context check_c63def2813fc_19.anchor = .yes ∧ e.occurrence check_c63def2813fc_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c63def2813fc_19.mode e = true :=
  timing_iff check_c63def2813fc_19 e
example : tests check_c63def2813fc_19 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十条（节选）　国家规定实行注册执业制度的建筑活动专业技术人员，经资格考试合格，取得注册执业证书后，方可从事注册范围内的业务。
指定事件之后的办理记录
-/
def check_0520e5e1d2ae_10 : Rule :=
  ⟨"国家规定实行注册执业制度的建筑活动专业技术人员，经资格考试合格，取得注册执业证书", "方可从事注册范围内的业务", .after⟩
theorem rule_0520e5e1d2ae_10 (e : Evidence) :
    recordedInPhase check_0520e5e1d2ae_10 e = true ↔ e.sameCase = true ∧
    e.context check_0520e5e1d2ae_10.anchor = .yes ∧ e.occurrence check_0520e5e1d2ae_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0520e5e1d2ae_10.mode e = true :=
  timing_iff check_0520e5e1d2ae_10 e
example : tests check_0520e5e1d2ae_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十五条（节选）　依法必须进行招标发包的建设项目，建设单位应当在完成建设工程的项目审批、核准、备案手续后，方可进行工程总承包或者施工发包。
指定事件之后的办理记录
-/
def check_0520e5e1d2ae_15 : Rule :=
  ⟨"依法必须进行招标发包的建设项目，建设单位应当在完成建设工程的项目审批、核准、备案手续", "方可进行工程总承包或者施工发包", .after⟩
theorem rule_0520e5e1d2ae_15 (e : Evidence) :
    recordedInPhase check_0520e5e1d2ae_15 e = true ↔ e.sameCase = true ∧
    e.context check_0520e5e1d2ae_15.anchor = .yes ∧ e.occurrence check_0520e5e1d2ae_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0520e5e1d2ae_15.mode e = true :=
  timing_iff check_0520e5e1d2ae_15 e
example : tests check_0520e5e1d2ae_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
