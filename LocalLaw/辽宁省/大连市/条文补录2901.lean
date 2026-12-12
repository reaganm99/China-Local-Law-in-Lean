import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_36c6976a8d08_28 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_36c6976a8d08_28 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_28 e c = .matched ↔ matchesRule check_36c6976a8d08_28 e c :=
  matches_iff check_36c6976a8d08_28 e c
example : tests check_36c6976a8d08_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_36c6976a8d08_40 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_36c6976a8d08_40 (e : Evidence) (c : Claim) :
    review check_36c6976a8d08_40 e c = .matched ↔ matchesRule check_36c6976a8d08_40 e c :=
  matches_iff check_36c6976a8d08_40 e c
example : tests check_36c6976a8d08_40 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十一条（节选）　列入会议议程的议案，需要作出说明的，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_212099df0f53_31 : Rule := ⟨"列入会议议程的议案，需要作出说明的，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_212099df0f53_31 (e : Evidence) (c : Claim) :
    review check_212099df0f53_31 e c = .matched ↔ matchesRule check_212099df0f53_31 e c :=
  matches_iff check_212099df0f53_31 e c
example : tests check_212099df0f53_31 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第二十八条（节选）　发生医疗纠纷时，当事人协商、调解不成的，可以依法向人民法院提起诉讼；
可选程序对象核对
-/
def check_f52d7f10f5c5_28 : Rule := ⟨"发生医疗纠纷时，当事人协商、调解不成的，", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_f52d7f10f5c5_28 (e : Evidence) (c : Claim) :
    review check_f52d7f10f5c5_28 e c = .matched ↔ matchesRule check_f52d7f10f5c5_28 e c :=
  matches_iff check_f52d7f10f5c5_28 e c
example : tests check_f52d7f10f5c5_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十条（节选）　华侨要求在本市定居的，可以向市侨务主管部门提出申请，
可选程序对象核对
-/
def check_54ae7fbd9045_10 : Rule := ⟨"华侨要求在本市定居的，", .permission, none, "市侨务主管部门", "提出", "申请"⟩
theorem rule_54ae7fbd9045_10 (e : Evidence) (c : Claim) :
    review check_54ae7fbd9045_10 e c = .matched ↔ matchesRule check_54ae7fbd9045_10 e c :=
  matches_iff check_54ae7fbd9045_10 e c
example : tests check_54ae7fbd9045_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四条（节选）　对污染海洋环境、破坏海洋生态，损害社会公共利益的行为，符合法律规定条件的社会组织可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_5dad91f0e2d5_4 : Rule := ⟨"对污染海洋环境、破坏海洋生态，损害社会公共利益的行为，符合法律规定条件的社会组织", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_5dad91f0e2d5_4 (e : Evidence) (c : Claim) :
    review check_5dad91f0e2d5_4 e c = .matched ↔ matchesRule check_5dad91f0e2d5_4 e c :=
  matches_iff check_5dad91f0e2d5_4 e c
example : tests check_5dad91f0e2d5_4 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十一条（节选）　市自然资源、农业农村等主管部门以及海事管理机构应当向市生态环境主管部门提供编制环境质量状况所必需的海洋环境资料。
义务接收对象核对
-/
def check_5dad91f0e2d5_11 : Rule := ⟨"市自然资源、农业农村等主管部门以及海事管理机构", .obligation, none, "市生态环境主管部门", "提供", "编制环境质量状况所必需的海洋环境资料"⟩
theorem rule_5dad91f0e2d5_11 (e : Evidence) (c : Claim) :
    review check_5dad91f0e2d5_11 e c = .matched ↔ matchesRule check_5dad91f0e2d5_11 e c :=
  matches_iff check_5dad91f0e2d5_11 e c
example : tests check_5dad91f0e2d5_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
