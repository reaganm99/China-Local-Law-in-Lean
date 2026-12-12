import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第八条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_0cdb35d78054_8 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_0cdb35d78054_8 (e : Evidence) (c : Claim) :
    review check_0cdb35d78054_8 e c = .matched ↔ matchesRule check_0cdb35d78054_8 e c :=
  matches_iff check_0cdb35d78054_8 e c
example : tests check_0cdb35d78054_8 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第十八条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_0cdb35d78054_18 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_0cdb35d78054_18 (e : Evidence) (c : Claim) :
    review check_0cdb35d78054_18 e c = .matched ↔ matchesRule check_0cdb35d78054_18 e c :=
  matches_iff check_0cdb35d78054_18 e c
example : tests check_0cdb35d78054_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十条（节选）　新建、改建、扩建地下管线工程，建设单位应当依法向自然资源和规划部门申请办理建设工程规划许可手续。
义务接收对象核对
-/
def check_3e4fb5724ef6_10 : Rule := ⟨"新建、改建、扩建地下管线工程，建设单位", .obligation, some "依法", "自然资源和规划部门", "申请", "办理建设工程规划许可手续"⟩
theorem rule_3e4fb5724ef6_10 (e : Evidence) (c : Claim) :
    review check_3e4fb5724ef6_10 e c = .matched ↔ matchesRule check_3e4fb5724ef6_10 e c :=
  matches_iff check_3e4fb5724ef6_10 e c
example : tests check_3e4fb5724ef6_10 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
