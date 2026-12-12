import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十二条（节选）　地方性法规案在提请常务委员会主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送地方性法规草案文本、起草说明及有关资料。
义务接收对象核对
-/
def check_2b25cd94db11_32 : Rule := ⟨"地方性法规案在提请常务委员会主任会议决定列入常务委员会会议议程一个月前，起草单位", .obligation, none, "有关的专门委员会", "报送", "地方性法规草案文本、起草说明及有关资料"⟩
theorem rule_2b25cd94db11_32 (e : Evidence) (c : Claim) :
    review check_2b25cd94db11_32 e c = .matched ↔ matchesRule check_2b25cd94db11_32 e c :=
  matches_iff check_2b25cd94db11_32 e c
example : tests check_2b25cd94db11_32 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
