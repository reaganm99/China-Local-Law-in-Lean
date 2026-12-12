import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十一条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_b2cfa1cf6481_31 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_b2cfa1cf6481_31 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_31 e c = .matched ↔ matchesRule check_b2cfa1cf6481_31 e c :=
  matches_iff check_b2cfa1cf6481_31 e c
example : tests check_b2cfa1cf6481_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_b2cfa1cf6481_40 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_b2cfa1cf6481_40 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_40 e c = .matched ↔ matchesRule check_b2cfa1cf6481_40 e c :=
  matches_iff check_b2cfa1cf6481_40 e c
example : tests check_b2cfa1cf6481_40 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第四十二条（节选）　已建成投入使用的多层住宅等建筑物加装电梯等附属设施，经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意，可以依法向城乡规划主管部门申请办理规划审批。
可选程序对象核对
-/
def check_f83da281729f_42 : Rule := ⟨"已建成投入使用的多层住宅等建筑物加装电梯等附属设施，经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意，", .permission, some "依法", "城乡规划主管部门", "申请", "办理规划审批"⟩
theorem rule_f83da281729f_42 (e : Evidence) (c : Claim) :
    review check_f83da281729f_42 e c = .matched ↔ matchesRule check_f83da281729f_42 e c :=
  matches_iff check_f83da281729f_42 e c
example : tests check_f83da281729f_42 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
