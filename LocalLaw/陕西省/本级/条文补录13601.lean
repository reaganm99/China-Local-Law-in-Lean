import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第二十一条（节选）　审计机关对审计组的审计报告进行复核、审理后，出具审计机关的审计报告，作出审计决定。
指定事件之后的办理记录
-/
def check_17f1625481ff_21 : Rule :=
  ⟨"审计机关对审计组的审计报告进行复核、审理", "出具审计机关的审计报告，作出审计决定", .after⟩
theorem rule_17f1625481ff_21 (e : Evidence) :
    recordedInPhase check_17f1625481ff_21 e = true ↔ e.sameCase = true ∧
    e.context check_17f1625481ff_21.anchor = .yes ∧ e.occurrence check_17f1625481ff_21.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_17f1625481ff_21.mode e = true :=
  timing_iff check_17f1625481ff_21 e
example : tests check_17f1625481ff_21 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十条（节选）　房地产广告必须内容真实，并经房产和土地管理部门审查，依法办理有关手续后，方可发布。
指定事件之后的办理记录
-/
def check_08a127f5685d_40 : Rule :=
  ⟨"房地产广告必须内容真实，并经房产和土地管理部门审查，依法办理有关手续", "方可发布", .after⟩
theorem rule_08a127f5685d_40 (e : Evidence) :
    recordedInPhase check_08a127f5685d_40 e = true ↔ e.sameCase = true ∧
    e.context check_08a127f5685d_40.anchor = .yes ∧ e.occurrence check_08a127f5685d_40.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_08a127f5685d_40.mode e = true :=
  timing_iff check_08a127f5685d_40 e
example : tests check_08a127f5685d_40 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十八条（节选）　常务委员会组成人员审议专项工作报告、财政经济工作有关报告、执法检查报告等监督议题的意见，由常务委员会办事机构、专门委员会或者常务委员会有关工作机构按照工作分工汇总整理，经主任会议讨论通过后，由常务委员会主任或者主持日常工作的副主任签署，形成常务委员会审议意见。
指定事件之后的办理记录
-/
def check_221747cf4789_58 : Rule :=
  ⟨"常务委员会组成人员审议专项工作报告、财政经济工作有关报告、执法检查报告等监督议题的意见，由常务委员会办事机构、专门委员会或者常务委员会有关工作机构按照工作分工汇总整理，经主任会议讨论通过", "由常务委员会主任或者主持日常工作的副主任签署，形成常务委员会审议意见", .after⟩
theorem rule_221747cf4789_58 (e : Evidence) :
    recordedInPhase check_221747cf4789_58 e = true ↔ e.sameCase = true ∧
    e.context check_221747cf4789_58.anchor = .yes ∧ e.occurrence check_221747cf4789_58.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_221747cf4789_58.mode e = true :=
  timing_iff check_221747cf4789_58 e
example : tests check_221747cf4789_58 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十三条（节选）　从事测绘活动的单位，应当依法取得测绘地理信息主管部门颁发的相应等级的测绘资质证书后，方可从事测绘活动。
指定事件之后的办理记录
-/
def check_e5abfe534a05_23 : Rule :=
  ⟨"从事测绘活动的单位，应当依法取得测绘地理信息主管部门颁发的相应等级的测绘资质证书", "方可从事测绘活动", .after⟩
theorem rule_e5abfe534a05_23 (e : Evidence) :
    recordedInPhase check_e5abfe534a05_23 e = true ↔ e.sameCase = true ∧
    e.context check_e5abfe534a05_23.anchor = .yes ∧ e.occurrence check_e5abfe534a05_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_e5abfe534a05_23.mode e = true :=
  timing_iff check_e5abfe534a05_23 e
example : tests check_e5abfe534a05_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第四十条（节选）　股份合作企业清算结束后，清算组应当制作清算报告，经股东会或者股东代表会确认，也可以请会计（审计）事务所验证，报原企业登记机关办理注销登记，并予以公告。
指定事件之后的办理记录
-/
def check_10fc39ce3a38_40 : Rule :=
  ⟨"股份合作企业清算结束", "清算组应当制作清算报告，经股东会或者股东代表会确认，也可以请会计（审计）事务所验证，报原企业登记机关办理注销登记，并予以公告", .after⟩
theorem rule_10fc39ce3a38_40 (e : Evidence) :
    recordedInPhase check_10fc39ce3a38_40 e = true ↔ e.sameCase = true ∧
    e.context check_10fc39ce3a38_40.anchor = .yes ∧ e.occurrence check_10fc39ce3a38_40.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_10fc39ce3a38_40.mode e = true :=
  timing_iff check_10fc39ce3a38_40 e
example : tests check_10fc39ce3a38_40 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
