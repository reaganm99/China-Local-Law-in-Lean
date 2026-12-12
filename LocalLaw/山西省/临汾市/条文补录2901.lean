import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十七条（节选）　主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_b6a7b4277352_27 : Rule := ⟨"主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府，", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_b6a7b4277352_27 (e : Evidence) (c : Claim) :
    review check_b6a7b4277352_27 e c = .matched ↔ matchesRule check_b6a7b4277352_27 e c :=
  matches_iff check_b6a7b4277352_27 e c
example : tests check_b6a7b4277352_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十八条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明及相关资料。
义务接收对象核对
-/
def check_b6a7b4277352_28 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明及相关资料"⟩
theorem rule_b6a7b4277352_28 (e : Evidence) (c : Claim) :
    review check_b6a7b4277352_28 e c = .matched ↔ matchesRule check_b6a7b4277352_28 e c :=
  matches_iff check_b6a7b4277352_28 e c
example : tests check_b6a7b4277352_28 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十五条（节选）　市人民代表大会主席团，可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_832ca0ef4d41_25 : Rule := ⟨"市人民代表大会主席团，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_832ca0ef4d41_25 (e : Evidence) (c : Claim) :
    review check_832ca0ef4d41_25 e c = .matched ↔ matchesRule check_832ca0ef4d41_25 e c :=
  matches_iff check_832ca0ef4d41_25 e c
example : tests check_832ca0ef4d41_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十六条（节选）　公民、法人和其他组织可以向负有大气环境保护监督管理职责的部门申请获取大气环境信息，
可选程序对象核对
-/
def check_d442be7e0010_16 : Rule := ⟨"公民、法人和其他组织", .permission, none, "负有大气环境保护监督管理职责的部门", "申请", "获取大气环境信息"⟩
theorem rule_d442be7e0010_16 (e : Evidence) (c : Claim) :
    review check_d442be7e0010_16 e c = .matched ↔ matchesRule check_d442be7e0010_16 e c :=
  matches_iff check_d442be7e0010_16 e c
example : tests check_d442be7e0010_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第十七条（节选）　非国有文物保护单位和暂未公布为文物保护单位的红色文化资源保护责任人养护、修缮能力不足的，可以向本级人民政府申请支持，
可选程序对象核对
-/
def check_91d93685b12e_17 : Rule := ⟨"非国有文物保护单位和暂未公布为文物保护单位的红色文化资源保护责任人养护、修缮能力不足的，", .permission, none, "本级人民政府", "申请", "支持"⟩
theorem rule_91d93685b12e_17 (e : Evidence) (c : Claim) :
    review check_91d93685b12e_17 e c = .matched ↔ matchesRule check_91d93685b12e_17 e c :=
  matches_iff check_91d93685b12e_17 e c
example : tests check_91d93685b12e_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
