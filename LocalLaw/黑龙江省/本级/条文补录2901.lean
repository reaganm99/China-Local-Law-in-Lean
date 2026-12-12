import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十七条（节选）　乡镇人民代表大会审议议案时，代表可以向本级人民政府提出询问，
可选程序对象核对
-/
def check_a5e50f10c443_17 : Rule := ⟨"乡镇人民代表大会审议议案时，代表", .permission, none, "本级人民政府", "提出", "询问"⟩
theorem rule_a5e50f10c443_17 (e : Evidence) (c : Claim) :
    review check_a5e50f10c443_17 e c = .matched ↔ matchesRule check_a5e50f10c443_17 e c :=
  matches_iff check_a5e50f10c443_17 e c
example : tests check_a5e50f10c443_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十六条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_56ec4f7d4708_36 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_56ec4f7d4708_36 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_36 e c = .matched ↔ matchesRule check_56ec4f7d4708_36 e c :=
  matches_iff check_56ec4f7d4708_36 e c
example : tests check_56ec4f7d4708_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十七条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_56ec4f7d4708_47 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_56ec4f7d4708_47 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_47 e c = .matched ↔ matchesRule check_56ec4f7d4708_47 e c :=
  matches_iff check_56ec4f7d4708_47 e c
example : tests check_56ec4f7d4708_47 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十九条（节选）　地方性法规草案经设区的市人民代表大会常务委员会会议第一次审议后，其法制工作机构应当向常务委员会法制工作机构报送地方性法规草案以及注释稿、立法参考资料，
义务接收对象核对
-/
def check_56ec4f7d4708_79 : Rule := ⟨"地方性法规草案经设区的市人民代表大会常务委员会会议第一次审议后，其法制工作机构", .obligation, none, "常务委员会法制工作机构", "报送", "地方性法规草案以及注释稿、立法参考资料"⟩
theorem rule_56ec4f7d4708_79 (e : Evidence) (c : Claim) :
    review check_56ec4f7d4708_79 e c = .matched ↔ matchesRule check_56ec4f7d4708_79 e c :=
  matches_iff check_56ec4f7d4708_79 e c
example : tests check_56ec4f7d4708_79 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十一条（节选）　主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_812790524f39_31 : Rule := ⟨"主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府，", .permission, none, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_812790524f39_31 (e : Evidence) (c : Claim) :
    review check_812790524f39_31 e c = .matched ↔ matchesRule check_812790524f39_31 e c :=
  matches_iff check_812790524f39_31 e c
example : tests check_812790524f39_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十三条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_812790524f39_33 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_812790524f39_33 (e : Evidence) (c : Claim) :
    review check_812790524f39_33 e c = .matched ↔ matchesRule check_812790524f39_33 e c :=
  matches_iff check_812790524f39_33 e c
example : tests check_812790524f39_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十一条（节选）　人大常委会工作机构认为有必要提请人大常委会讨论决定的重大事项，可以向人大常委会主任会议提出建议，
可选程序对象核对
-/
def check_bfd7338bf585_11 : Rule := ⟨"人大常委会工作机构认为有必要提请人大常委会讨论决定的重大事项，", .permission, none, "人大常委会主任会议", "提出", "建议"⟩
theorem rule_bfd7338bf585_11 (e : Evidence) (c : Claim) :
    review check_bfd7338bf585_11 e c = .matched ↔ matchesRule check_bfd7338bf585_11 e c :=
  matches_iff check_bfd7338bf585_11 e c
example : tests check_bfd7338bf585_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
