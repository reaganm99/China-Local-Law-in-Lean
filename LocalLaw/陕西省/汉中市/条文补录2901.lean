import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第二十二条（节选）　市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，可以向常务委员会提出法规案。
可选程序对象核对
-/
def check_38e1a8e9af7a_22 : Rule := ⟨"市人民代表大会常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_38e1a8e9af7a_22 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_22 e c = .matched ↔ matchesRule check_38e1a8e9af7a_22 e c :=
  matches_iff check_38e1a8e9af7a_22 e c
example : tests check_38e1a8e9af7a_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会各工作委员会以及县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出市地方性法规解释的要求。
可选程序对象核对
-/
def check_38e1a8e9af7a_42 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会各工作委员会以及县（区）人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "市地方性法规解释的要求"⟩
theorem rule_38e1a8e9af7a_42 (e : Evidence) (c : Claim) :
    review check_38e1a8e9af7a_42 e c = .matched ↔ matchesRule check_38e1a8e9af7a_42 e c :=
  matches_iff check_38e1a8e9af7a_42 e c
example : tests check_38e1a8e9af7a_42 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
