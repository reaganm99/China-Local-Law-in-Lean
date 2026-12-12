import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第四十一条（节选）　供热期间，热用户认为室内温度不达标，可以向供热企业申请检测。
可选程序对象核对
-/
def check_5d7cb166ef77_41 : Rule := ⟨"供热期间，热用户认为室内温度不达标，", .permission, none, "供热企业", "申请", "检测"⟩
theorem rule_5d7cb166ef77_41 (e : Evidence) (c : Claim) :
    review check_5d7cb166ef77_41 e c = .matched ↔ matchesRule check_5d7cb166ef77_41 e c :=
  matches_iff check_5d7cb166ef77_41 e c
example : tests check_5d7cb166ef77_41 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十五条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_de3dc0281809_25 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_de3dc0281809_25 (e : Evidence) (c : Claim) :
    review check_de3dc0281809_25 e c = .matched ↔ matchesRule check_de3dc0281809_25 e c :=
  matches_iff check_de3dc0281809_25 e c
example : tests check_de3dc0281809_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
