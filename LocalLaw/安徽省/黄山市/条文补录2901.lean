import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第九条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_22728c35aecf_9 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_22728c35aecf_9 (e : Evidence) (c : Claim) :
    review check_22728c35aecf_9 e c = .matched ↔ matchesRule check_22728c35aecf_9 e c :=
  matches_iff check_22728c35aecf_9 e c
example : tests check_22728c35aecf_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十一条（节选）　公民、法人和其他组织持有合法有效证明，可以向馆藏机构申请查阅利用徽州文书档案。
可选程序对象核对
-/
def check_29a86f92f04e_21 : Rule := ⟨"公民、法人和其他组织持有合法有效证明，", .permission, none, "馆藏机构", "申请", "查阅利用徽州文书档案"⟩
theorem rule_29a86f92f04e_21 (e : Evidence) (c : Claim) :
    review check_29a86f92f04e_21 e c = .matched ↔ matchesRule check_29a86f92f04e_21 e c :=
  matches_iff check_29a86f92f04e_21 e c
example : tests check_29a86f92f04e_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
