import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十五条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_463c8cd5aa99_35 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_463c8cd5aa99_35 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_35 e c = .matched ↔ matchesRule check_463c8cd5aa99_35 e c :=
  matches_iff check_463c8cd5aa99_35 e c
example : tests check_463c8cd5aa99_35 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四十六条（节选）　常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_463c8cd5aa99_46 : Rule := ⟨"常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_463c8cd5aa99_46 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_46 e c = .matched ↔ matchesRule check_463c8cd5aa99_46 e c :=
  matches_iff check_463c8cd5aa99_46 e c
example : tests check_463c8cd5aa99_46 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第四十八条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程三十日前，起草单位应当向有关专门委员会报送地方性法规草案文本和说明及相关资料。
义务接收对象核对
-/
def check_463c8cd5aa99_48 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程三十日前，起草单位", .obligation, none, "有关专门委员会", "报送", "地方性法规草案文本和说明及相关资料"⟩
theorem rule_463c8cd5aa99_48 (e : Evidence) (c : Claim) :
    review check_463c8cd5aa99_48 e c = .matched ↔ matchesRule check_463c8cd5aa99_48 e c :=
  matches_iff check_463c8cd5aa99_48 e c
example : tests check_463c8cd5aa99_48 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
