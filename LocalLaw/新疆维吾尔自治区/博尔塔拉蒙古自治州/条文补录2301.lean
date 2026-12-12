import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第四十六条（节选）　公告上应当注明通过机关、通过时间、批准机关和批准时间，并在自治州人民政府网和《博尔塔拉报》上全文刊登。
并列行为核对
-/
def check_1d541eeecafa_46 : Rule := ⟨"公告上", "注明通过机关、通过时间、批准机关和批准时间", .none, "在自治州人民政府网和《博尔塔拉报》上全文刊登"⟩
theorem rule_1d541eeecafa_46 (e : Evidence) :
    review check_1d541eeecafa_46 e = .met ↔ fulfilled check_1d541eeecafa_46 e :=
  met_iff check_1d541eeecafa_46 e
example : tests check_1d541eeecafa_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第二十条（节选）　机关、团体、企业和事业单位，应当使用经自治区语言文字管理机构审定并公布的正字法、正音法、名词术语、人名、地名，
并列行为核对
-/
def check_31e098dac39d_20 : Rule := ⟨"机关、团体、企业和事业单位，", "使用经自治区语言文字管理机构审定", .none, "公布的正字法、正音法、名词术语、人名、地名"⟩
theorem rule_31e098dac39d_20 (e : Evidence) :
    review check_31e098dac39d_20 e = .met ↔ fulfilled check_31e098dac39d_20 e :=
  met_iff check_31e098dac39d_20 e
example : tests check_31e098dac39d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
