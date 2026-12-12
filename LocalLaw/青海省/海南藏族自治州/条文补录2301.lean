import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十条（节选）　立法所需经费，应当列入本级财政预算并予以保障。
并列行为核对
-/
def check_ce90999cf0a1_10 : Rule := ⟨"立法所需经费，", "列入本级财政预算", .none, "予以保障"⟩
theorem rule_ce90999cf0a1_10 (e : Evidence) :
    review check_ce90999cf0a1_10 e = .met ↔ fulfilled check_ce90999cf0a1_10 e :=
  met_iff check_ce90999cf0a1_10 e
example : tests check_ce90999cf0a1_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十八条（节选）　列入年度立法计划的立法项目，提案人应当做好法规草案起草工作，并在年内提请常务委员会会议审议，
并列行为核对
-/
def check_ce90999cf0a1_18 : Rule := ⟨"列入年度立法计划的立法项目，提案人", "做好法规草案起草工作", .none, "在年内提请常务委员会会议审议"⟩
theorem rule_ce90999cf0a1_18 (e : Evidence) :
    review check_ce90999cf0a1_18 e = .met ↔ fulfilled check_ce90999cf0a1_18 e :=
  met_iff check_ce90999cf0a1_18 e
example : tests check_ce90999cf0a1_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
