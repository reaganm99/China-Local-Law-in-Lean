import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第九条（节选）　对污染水库水源、破坏水库生态等损害社会公共利益的行为，法律规定的机关和有关组织可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_c728bf1fa98c_9 : Rule := ⟨"对污染水库水源、破坏水库生态等损害社会公共利益的行为，法律规定的机关和有关组织", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_c728bf1fa98c_9 (e : Evidence) (c : Claim) :
    review check_c728bf1fa98c_9 e c = .matched ↔ matchesRule check_c728bf1fa98c_9 e c :=
  matches_iff check_c728bf1fa98c_9 e c
example : tests check_c728bf1fa98c_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_098a6b3f1848_16 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_098a6b3f1848_16 (e : Evidence) (c : Claim) :
    review check_098a6b3f1848_16 e c = .matched ↔ matchesRule check_098a6b3f1848_16 e c :=
  matches_iff check_098a6b3f1848_16 e c
example : tests check_098a6b3f1848_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第十九条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_098a6b3f1848_19 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_098a6b3f1848_19 (e : Evidence) (c : Claim) :
    review check_098a6b3f1848_19 e c = .matched ↔ matchesRule check_098a6b3f1848_19 e c :=
  matches_iff check_098a6b3f1848_19 e c
example : tests check_098a6b3f1848_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第五十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会，可以向常务委员会提出法规解释的要求。
可选程序对象核对
-/
def check_098a6b3f1848_51 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及各县（市、区）人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "法规解释的要求"⟩
theorem rule_098a6b3f1848_51 (e : Evidence) (c : Claim) :
    review check_098a6b3f1848_51 e c = .matched ↔ matchesRule check_098a6b3f1848_51 e c :=
  matches_iff check_098a6b3f1848_51 e c
example : tests check_098a6b3f1848_51 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
