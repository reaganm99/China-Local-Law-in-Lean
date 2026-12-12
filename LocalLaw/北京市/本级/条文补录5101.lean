import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第二十四条（节选）　列入常务委员会会议议程的议案，在交付表决前，提议案机关或者提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_69b9fa6a7fff_24 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提议案机关或者提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_69b9fa6a7fff_24 (e : Evidence) :
    review check_69b9fa6a7fff_24 e = .entryMet ↔ entryConditions check_69b9fa6a7fff_24 e :=
  entry_iff check_69b9fa6a7fff_24 e
example : tests check_69b9fa6a7fff_24 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十二条（节选）　列入会议议程的议案，在交付市人民代表大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
会议议程入口核对
-/
def check_0c0e9e376f6f_32 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在交付市人民代表大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_0c0e9e376f6f_32 (e : Evidence) :
    review check_0c0e9e376f6f_32 e = .entryMet ↔ entryConditions check_0c0e9e376f6f_32 e :=
  entry_iff check_0c0e9e376f6f_32 e
example : tests check_0c0e9e376f6f_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十三条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步调查研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并由市人民代表大会常务委员会报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_0c0e9e376f6f_33 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步调查研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并由市人民代表大会常务委员会报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_0c0e9e376f6f_33 (e : Evidence) :
    review check_0c0e9e376f6f_33 e = .entryMet ↔ entryConditions check_0c0e9e376f6f_33 e :=
  entry_iff check_0c0e9e376f6f_33 e
example : tests check_0c0e9e376f6f_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
