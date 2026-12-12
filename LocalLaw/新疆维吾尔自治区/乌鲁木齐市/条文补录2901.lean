import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十四条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_4fb05441b184_14 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_4fb05441b184_14 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_14 e c = .matched ↔ matchesRule check_4fb05441b184_14 e c :=
  matches_iff check_4fb05441b184_14 e c
example : tests check_4fb05441b184_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十四条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_4fb05441b184_24 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_4fb05441b184_24 (e : Evidence) (c : Claim) :
    review check_4fb05441b184_24 e c = .matched ↔ matchesRule check_4fb05441b184_24 e c :=
  matches_iff check_4fb05441b184_24 e c
example : tests check_4fb05441b184_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第二十三条（节选）　乘客与客运出租汽车驾驶员因计价、收费及其他客运服务问题发生争议，可以向交通运输主管部门申请调查处理。
可选程序对象核对
-/
def check_1593c14a785c_23 : Rule := ⟨"乘客与客运出租汽车驾驶员因计价、收费及其他客运服务问题发生争议，", .permission, none, "交通运输主管部门", "申请", "调查处理"⟩
theorem rule_1593c14a785c_23 (e : Evidence) (c : Claim) :
    review check_1593c14a785c_23 e c = .matched ↔ matchesRule check_1593c14a785c_23 e c :=
  matches_iff check_1593c14a785c_23 e c
example : tests check_1593c14a785c_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
