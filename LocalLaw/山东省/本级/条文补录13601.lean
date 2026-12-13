import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第二十七条（节选）　特种作业人员应当接受与其所从事的特种作业相应的安全技术理论培训和实际操作培训，取得特种作业相关资格证书后，方可上岗作业。
指定事件之后的办理记录
-/
def check_f2944509df6c_27 : Rule :=
  ⟨"特种作业人员应当接受与其所从事的特种作业相应的安全技术理论培训和实际操作培训，取得特种作业相关资格证书", "方可上岗作业", .after⟩
theorem rule_f2944509df6c_27 (e : Evidence) :
    recordedInPhase check_f2944509df6c_27 e = true ↔ e.sameCase = true ∧
    e.context check_f2944509df6c_27.anchor = .yes ∧ e.occurrence check_f2944509df6c_27.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f2944509df6c_27.mode e = true :=
  timing_iff check_f2944509df6c_27 e
example : tests check_f2944509df6c_27 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第十三条（节选）　在保税港区内设立企业，应当依法到驻区的工商行政管理部门办理工商登记手续，在取得营业执照后，向驻区的税务、海关等部门办理有关登记手续。
指定事件之后的办理记录
-/
def check_39e54b726faf_13 : Rule :=
  ⟨"在保税港区内设立企业，应当依法到驻区的工商行政管理部门办理工商登记手续，在取得营业执照", "向驻区的税务、海关等部门办理有关登记手续", .after⟩
theorem rule_39e54b726faf_13 (e : Evidence) :
    recordedInPhase check_39e54b726faf_13 e = true ↔ e.sameCase = true ∧
    e.context check_39e54b726faf_13.anchor = .yes ∧ e.occurrence check_39e54b726faf_13.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_39e54b726faf_13.mode e = true :=
  timing_iff check_39e54b726faf_13 e
example : tests check_39e54b726faf_13 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
