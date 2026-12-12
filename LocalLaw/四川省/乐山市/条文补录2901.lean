import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十条（节选）　对污染环境、破坏生态等损害社会公共利益的行为，法律规定的机关和有关组织可以依法向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_97f6520b1cbd_20 : Rule := ⟨"对污染环境、破坏生态等损害社会公共利益的行为，法律规定的机关和有关组织", .permission, some "依法", "人民法院", "提起", "公益诉讼"⟩
theorem rule_97f6520b1cbd_20 (e : Evidence) (c : Claim) :
    review check_97f6520b1cbd_20 e c = .matched ↔ matchesRule check_97f6520b1cbd_20 e c :=
  matches_iff check_97f6520b1cbd_20 e c
example : tests check_97f6520b1cbd_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十九条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_30daabc5cd8f_19 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_30daabc5cd8f_19 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_19 e c = .matched ↔ matchesRule check_30daabc5cd8f_19 e c :=
  matches_iff check_30daabc5cd8f_19 e c
example : tests check_30daabc5cd8f_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十九条（节选）　常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_30daabc5cd8f_29 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_30daabc5cd8f_29 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_29 e c = .matched ↔ matchesRule check_30daabc5cd8f_29 e c :=
  matches_iff check_30daabc5cd8f_29 e c
example : tests check_30daabc5cd8f_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三十一条（节选）　地方性法规案在报请常务委员会主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送地方性法规草案文本及相关资料。
义务接收对象核对
-/
def check_30daabc5cd8f_31 : Rule := ⟨"地方性法规案在报请常务委员会主任会议决定列入常务委员会会议议程一个月前，起草单位", .obligation, none, "有关的专门委员会", "报送", "地方性法规草案文本及相关资料"⟩
theorem rule_30daabc5cd8f_31 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_31 e c = .matched ↔ matchesRule check_30daabc5cd8f_31 e c :=
  matches_iff check_30daabc5cd8f_31 e c
example : tests check_30daabc5cd8f_31 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十九条（节选）　市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构在审查、研究中，认为市人民政府发布的规章同宪法、法律、行政法规、四川省地方性法规和本市地方性法规相抵触的，可以向制定机关提出书面审查意见、研究意见；
可选程序对象核对
-/
def check_30daabc5cd8f_59 : Rule := ⟨"市人民代表大会法制委员会、有关的专门委员会、常务委员会工作机构在审查、研究中，认为市人民政府发布的规章同宪法、法律、行政法规、四川省地方性法规和本市地方性法规相抵触的，", .permission, none, "制定机关", "提出", "书面审查意见、研究意见"⟩
theorem rule_30daabc5cd8f_59 (e : Evidence) (c : Claim) :
    review check_30daabc5cd8f_59 e c = .matched ↔ matchesRule check_30daabc5cd8f_59 e c :=
  matches_iff check_30daabc5cd8f_59 e c
example : tests check_30daabc5cd8f_59 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十三条（节选）　对污染峨眉山环境、破坏峨眉山生态等损害社会公共利益的行为，法律规定的机关和有关组织可以依法向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_6ddf28d3f5e0_23 : Rule := ⟨"对污染峨眉山环境、破坏峨眉山生态等损害社会公共利益的行为，法律规定的机关和有关组织", .permission, some "依法", "人民法院", "提起", "公益诉讼"⟩
theorem rule_6ddf28d3f5e0_23 (e : Evidence) (c : Claim) :
    review check_6ddf28d3f5e0_23 e c = .matched ↔ matchesRule check_6ddf28d3f5e0_23 e c :=
  matches_iff check_6ddf28d3f5e0_23 e c
example : tests check_6ddf28d3f5e0_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
