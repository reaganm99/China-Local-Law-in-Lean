import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第三十七条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会及其他有关专门委员会。
会议议程入口核对
-/
def check_76f97ed2bf2d_37 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会有关工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会及其他有关专门委员会"⟩
theorem rule_76f97ed2bf2d_37 (e : Evidence) :
    review check_76f97ed2bf2d_37 e = .entryMet ↔ entryConditions check_76f97ed2bf2d_37 e :=
  entry_iff check_76f97ed2bf2d_37 e
example : tests check_76f97ed2bf2d_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
