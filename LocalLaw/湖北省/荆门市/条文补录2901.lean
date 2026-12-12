import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第二十九条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_fcaf3647d60e_29 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_fcaf3647d60e_29 (e : Evidence) (c : Claim) :
    review check_fcaf3647d60e_29 e c = .matched ↔ matchesRule check_fcaf3647d60e_29 e c :=
  matches_iff check_fcaf3647d60e_29 e c
example : tests check_fcaf3647d60e_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十条（节选）　业主表决通过后，加装主体应当向所在地县级人民政府住房主管部门提出加装电梯的申请。
义务接收对象核对
-/
def check_4f107cc1857d_10 : Rule := ⟨"业主表决通过后，加装主体", .obligation, none, "所在地县级人民政府住房主管部门", "提出", "加装电梯的申请"⟩
theorem rule_4f107cc1857d_10 (e : Evidence) (c : Claim) :
    review check_4f107cc1857d_10 e c = .matched ↔ matchesRule check_4f107cc1857d_10 e c :=
  matches_iff check_4f107cc1857d_10 e c
example : tests check_4f107cc1857d_10 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
