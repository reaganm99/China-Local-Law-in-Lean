import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会、旗县区人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_68191288a642_45 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会、旗县区人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_68191288a642_45 (e : Evidence) (c : Claim) :
    review check_68191288a642_45 e c = .matched ↔ matchesRule check_68191288a642_45 e c :=
  matches_iff check_68191288a642_45 e c
example : tests check_68191288a642_45 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
