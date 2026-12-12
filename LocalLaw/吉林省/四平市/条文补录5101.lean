import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十七条（节选）　列入常务委员会会议议程的法规案，在审议前三十日，提出法规案的部门应当将法规草案文本、起草说明及相关参阅资料报送常务委员会。
会议议程入口核对
-/
def check_3315e9bdf69c_17 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "在审议前三十日，提出法规案的部门应当将法规草案文本、起草说明及相关参阅资料报送常务委员会"⟩
theorem rule_3315e9bdf69c_17 (e : Evidence) :
    review check_3315e9bdf69c_17 e = .entryMet ↔ entryConditions check_3315e9bdf69c_17 e :=
  entry_iff check_3315e9bdf69c_17 e
example : tests check_3315e9bdf69c_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十九条（节选）　列入常务委员会会议议程的法规案，可以经过两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_3315e9bdf69c_19 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "可以经过两次常务委员会会议审议后交付表决"⟩
theorem rule_3315e9bdf69c_19 (e : Evidence) :
    review check_3315e9bdf69c_19 e = .entryMet ↔ entryConditions check_3315e9bdf69c_19 e :=
  entry_iff check_3315e9bdf69c_19 e
example : tests check_3315e9bdf69c_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
