import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第十一条（节选）　市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会、十名以上的代表联名，可以向市人民代表大会提出法规案。
可选程序对象核对
-/
def check_3ecba978946f_11 : Rule := ⟨"市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会、十名以上的代表联名，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_3ecba978946f_11 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_11 e c = .matched ↔ matchesRule check_3ecba978946f_11 e c :=
  matches_iff check_3ecba978946f_11 e c
example : tests check_3ecba978946f_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十二条（节选）　常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，可以向常务委员会提出法规案。
可选程序对象核对
-/
def check_3ecba978946f_22 : Rule := ⟨"常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_3ecba978946f_22 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_22 e c = .matched ↔ matchesRule check_3ecba978946f_22 e c :=
  matches_iff check_3ecba978946f_22 e c
example : tests check_3ecba978946f_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
