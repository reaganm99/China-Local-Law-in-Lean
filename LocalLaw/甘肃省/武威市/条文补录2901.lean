import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_2655412843ea_20 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_2655412843ea_20 (e : Evidence) (c : Claim) :
    review check_2655412843ea_20 e c = .matched ↔ matchesRule check_2655412843ea_20 e c :=
  matches_iff check_2655412843ea_20 e c
example : tests check_2655412843ea_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十九条（节选）　任何单位和个人可以向市人民政府生态环境主管部门及其派出机构和其他负有大气环境保护监督管理职责的部门申请获取大气环境质量信息，
可选程序对象核对
-/
def check_ded606e038a1_19 : Rule := ⟨"任何单位和个人", .permission, none, "市人民政府生态环境主管部门及其派出机构和其他负有大气环境保护监督管理职责的部门", "申请", "获取大气环境质量信息"⟩
theorem rule_ded606e038a1_19 (e : Evidence) (c : Claim) :
    review check_ded606e038a1_19 e c = .matched ↔ matchesRule check_ded606e038a1_19 e c :=
  matches_iff check_ded606e038a1_19 e c
example : tests check_ded606e038a1_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
