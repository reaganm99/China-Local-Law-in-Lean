import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第九条（节选）　选举工作结束后，选举工作机构自行撤销。
指定事件之后的办理记录
-/
def check_0c99e12c1a6d_9 : Rule :=
  ⟨"选举工作结束", "选举工作机构自行撤销", .after⟩
theorem rule_0c99e12c1a6d_9 (e : Evidence) :
    recordedInPhase check_0c99e12c1a6d_9 e = true ↔ e.sameCase = true ∧
    e.context check_0c99e12c1a6d_9.anchor = .yes ∧ e.occurrence check_0c99e12c1a6d_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0c99e12c1a6d_9.mode e = true :=
  timing_iff check_0c99e12c1a6d_9 e
example : tests check_0c99e12c1a6d_9 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四十六条（节选）　投票结束后，由选民推选的监票、计票人员和选举委员会的人员将投票人数和票数加以核对，作出记录，并由监票人、计票人签字。
指定事件之后的办理记录
-/
def check_0c99e12c1a6d_46 : Rule :=
  ⟨"投票结束", "由选民推选的监票、计票人员和选举委员会的人员将投票人数和票数加以核对，作出记录，并由监票人、计票人签字", .after⟩
theorem rule_0c99e12c1a6d_46 (e : Evidence) :
    recordedInPhase check_0c99e12c1a6d_46 e = true ↔ e.sameCase = true ∧
    e.context check_0c99e12c1a6d_46.anchor = .yes ∧ e.occurrence check_0c99e12c1a6d_46.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0c99e12c1a6d_46.mode e = true :=
  timing_iff check_0c99e12c1a6d_46 e
example : tests check_0c99e12c1a6d_46 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十条（节选）　城镇各类建设项目附属的绿化工程竣工后，竣工验收由建设单位自行负责，并接受园林绿化主管部门的监督检查。
指定事件之后的办理记录
-/
def check_aeadc4615c3a_20 : Rule :=
  ⟨"城镇各类建设项目附属的绿化工程竣工", "竣工验收由建设单位自行负责，并接受园林绿化主管部门的监督检查", .after⟩
theorem rule_aeadc4615c3a_20 (e : Evidence) :
    recordedInPhase check_aeadc4615c3a_20 e = true ↔ e.sameCase = true ∧
    e.context check_aeadc4615c3a_20.anchor = .yes ∧ e.occurrence check_aeadc4615c3a_20.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_aeadc4615c3a_20.mode e = true :=
  timing_iff check_aeadc4615c3a_20 e
example : tests check_aeadc4615c3a_20 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十五条（节选）　教师、播音员、节目主持人应当依法取得相应的普通话水平等级证书后，方可申请相关执业资格证书或者上岗证书。
指定事件之后的办理记录
-/
def check_93a2bf78f879_15 : Rule :=
  ⟨"教师、播音员、节目主持人应当依法取得相应的普通话水平等级证书", "方可申请相关执业资格证书或者上岗证书", .after⟩
theorem rule_93a2bf78f879_15 (e : Evidence) :
    recordedInPhase check_93a2bf78f879_15 e = true ↔ e.sameCase = true ∧
    e.context check_93a2bf78f879_15.anchor = .yes ∧ e.occurrence check_93a2bf78f879_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_93a2bf78f879_15.mode e = true :=
  timing_iff check_93a2bf78f879_15 e
example : tests check_93a2bf78f879_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
