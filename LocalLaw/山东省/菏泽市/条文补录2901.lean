import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十七条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_fa0e2ee84748_17 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_fa0e2ee84748_17 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_17 e c = .matched ↔ matchesRule check_fa0e2ee84748_17 e c :=
  matches_iff check_fa0e2ee84748_17 e c
example : tests check_fa0e2ee84748_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第三十一条（节选）　市人民代表大会常务委员会主任会议，可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_fa0e2ee84748_31 : Rule := ⟨"市人民代表大会常务委员会主任会议，", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_fa0e2ee84748_31 (e : Evidence) (c : Claim) :
    review check_fa0e2ee84748_31 e c = .matched ↔ matchesRule check_fa0e2ee84748_31 e c :=
  matches_iff check_fa0e2ee84748_31 e c
example : tests check_fa0e2ee84748_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十四条（节选）　地下管线工程与道路、桥梁、隧道等主体工程同步建设的，地下管线建设单位应当向主体工程建设单位提供地下管线工程专项设计，
义务接收对象核对
-/
def check_8097b877f607_14 : Rule := ⟨"地下管线工程与道路、桥梁、隧道等主体工程同步建设的，地下管线建设单位", .obligation, none, "主体工程建设单位", "提供", "地下管线工程专项设计"⟩
theorem rule_8097b877f607_14 (e : Evidence) (c : Claim) :
    review check_8097b877f607_14 e c = .matched ↔ matchesRule check_8097b877f607_14 e c :=
  matches_iff check_8097b877f607_14 e c
example : tests check_8097b877f607_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
