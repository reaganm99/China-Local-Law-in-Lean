import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_6a796ffe9ec2_26 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_6a796ffe9ec2_26 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_26 e c = .matched ↔ matchesRule check_6a796ffe9ec2_26 e c :=
  matches_iff check_6a796ffe9ec2_26 e c
example : tests check_6a796ffe9ec2_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十七条（节选）　常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_6a796ffe9ec2_37 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_6a796ffe9ec2_37 (e : Evidence) (c : Claim) :
    review check_6a796ffe9ec2_37 e c = .matched ↔ matchesRule check_6a796ffe9ec2_37 e c :=
  matches_iff check_6a796ffe9ec2_37 e c
example : tests check_6a796ffe9ec2_37 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十九条（节选）　建筑施工、建筑装饰装修应当向自主管理委员会备案并限定施工时间。
义务接收对象核对
-/
def check_4242d7f52e37_29 : Rule := ⟨"建筑施工、建筑装饰装修", .obligation, none, "自主管理委员会", "备案", "并限定施工时间"⟩
theorem rule_4242d7f52e37_29 (e : Evidence) (c : Claim) :
    review check_4242d7f52e37_29 e c = .matched ↔ matchesRule check_4242d7f52e37_29 e c :=
  matches_iff check_4242d7f52e37_29 e c
example : tests check_4242d7f52e37_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三十九条（节选）　乡（镇）人民政府、街道办事处在提出选址指导意见前，应当向县（区）人民政府农业农村主管部门提出选址可行性申请，
义务接收对象核对
-/
def check_8eb83104e554_39 : Rule := ⟨"乡（镇）人民政府、街道办事处在提出选址指导意见前，", .obligation, none, "县（区）人民政府农业农村主管部门", "提出", "选址可行性申请"⟩
theorem rule_8eb83104e554_39 (e : Evidence) (c : Claim) :
    review check_8eb83104e554_39 e c = .matched ↔ matchesRule check_8eb83104e554_39 e c :=
  matches_iff check_8eb83104e554_39 e c
example : tests check_8eb83104e554_39 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十条（节选）　畜禽养殖场、养殖小区和畜禽养殖专业户应当向乡（镇）人民政府、街道办事处出具畜禽养殖污染防治承诺书，
义务接收对象核对
-/
def check_8eb83104e554_40 : Rule := ⟨"畜禽养殖场、养殖小区和畜禽养殖专业户", .obligation, none, "乡（镇）人民政府、街道办事处", "出具", "畜禽养殖污染防治承诺书"⟩
theorem rule_8eb83104e554_40 (e : Evidence) (c : Claim) :
    review check_8eb83104e554_40 e c = .matched ↔ matchesRule check_8eb83104e554_40 e c :=
  matches_iff check_8eb83104e554_40 e c
example : tests check_8eb83104e554_40 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
