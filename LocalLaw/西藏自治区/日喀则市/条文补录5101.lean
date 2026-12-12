import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十七条（节选）　列入常务委员会会议议程的议案，由主任会议提请常务委员会会议表决。
会议议程入口核对
-/
def check_f515d6b96ae2_37 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议提请常务委员会会议表决"⟩
theorem rule_f515d6b96ae2_37 (e : Evidence) :
    review check_f515d6b96ae2_37 e = .entryMet ↔ entryConditions check_f515d6b96ae2_37 e :=
  entry_iff check_f515d6b96ae2_37 e
example : tests check_f515d6b96ae2_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十七条（节选）　列入会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_64f67de40245_27 : Rule :=
  ⟨"会议", .contextual, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_64f67de40245_27 (e : Evidence) :
    review check_64f67de40245_27 e = .entryMet ↔ entryConditions check_64f67de40245_27 e :=
  entry_iff check_64f67de40245_27 e
example : tests check_64f67de40245_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十二条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_64f67de40245_32 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_64f67de40245_32 (e : Evidence) :
    review check_64f67de40245_32 e = .entryMet ↔ entryConditions check_64f67de40245_32 e :=
  entry_iff check_64f67de40245_32 e
example : tests check_64f67de40245_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
