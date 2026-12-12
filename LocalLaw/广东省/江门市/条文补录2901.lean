import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_3fd52927ae36_24 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_3fd52927ae36_24 (e : Evidence) (c : Claim) :
    review check_3fd52927ae36_24 e c = .matched ↔ matchesRule check_3fd52927ae36_24 e c :=
  matches_iff check_3fd52927ae36_24 e c
example : tests check_3fd52927ae36_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第三十一条（节选）　招牌设置人可以向城市管理主管部门申请取得设置规范，
可选程序对象核对
-/
def check_4b2525276af1_31 : Rule := ⟨"招牌设置人", .permission, none, "城市管理主管部门", "申请", "取得设置规范"⟩
theorem rule_4b2525276af1_31 (e : Evidence) (c : Claim) :
    review check_4b2525276af1_31 e c = .matched ↔ matchesRule check_4b2525276af1_31 e c :=
  matches_iff check_4b2525276af1_31 e c
example : tests check_4b2525276af1_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
