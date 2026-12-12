import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第八条（节选）　立法所需经费应当列入自治州财政预算，并予以保障。
并列行为核对
-/
def check_210033aa5c82_8 : Rule := ⟨"立法所需经费", "列入自治州财政预算", .none, "予以保障"⟩
theorem rule_210033aa5c82_8 (e : Evidence) :
    review check_210033aa5c82_8 e = .met ↔ fulfilled check_210033aa5c82_8 e :=
  met_iff check_210033aa5c82_8 e
example : tests check_210033aa5c82_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第十七条（节选）　列入立法计划的立法项目，提案人应当做好自治条例、单行条例、地方性法规草案起草工作，并在年内提请常务委员会会议审议；
并列行为核对
-/
def check_210033aa5c82_17 : Rule := ⟨"列入立法计划的立法项目，提案人", "做好自治条例、单行条例、地方性法规草案起草工作", .none, "在年内提请常务委员会会议审议"⟩
theorem rule_210033aa5c82_17 (e : Evidence) :
    review check_210033aa5c82_17 e = .met ↔ fulfilled check_210033aa5c82_17 e :=
  met_iff check_210033aa5c82_17 e
example : tests check_210033aa5c82_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
