import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十一条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_e2036c93dbaf_11 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_e2036c93dbaf_11 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_11 e c = .matched ↔ matchesRule check_e2036c93dbaf_11 e c :=
  matches_iff check_e2036c93dbaf_11 e c
example : tests check_e2036c93dbaf_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十三条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_e2036c93dbaf_23 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_e2036c93dbaf_23 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_23 e c = .matched ↔ matchesRule check_e2036c93dbaf_23 e c :=
  matches_iff check_e2036c93dbaf_23 e c
example : tests check_e2036c93dbaf_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十四条（节选）　市人民政府、市人民代表大会各专门委员会、市人民代表大会常务委员会组成人员五人以上联名，可以向常务委员会提出地方性法规案。
可选程序对象核对
-/
def check_e2036c93dbaf_24 : Rule := ⟨"市人民政府、市人民代表大会各专门委员会、市人民代表大会常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_e2036c93dbaf_24 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_24 e c = .matched ↔ matchesRule check_e2036c93dbaf_24 e c :=
  matches_iff check_e2036c93dbaf_24 e c
example : tests check_e2036c93dbaf_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
