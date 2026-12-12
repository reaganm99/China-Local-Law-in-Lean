import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第十三条（节选）　立法所需经费，应当列入本级财政预算并予以保障。
并列行为核对
-/
def check_07667c5b673a_13 : Rule := ⟨"立法所需经费，", "列入本级财政预算", .none, "予以保障"⟩
theorem rule_07667c5b673a_13 (e : Evidence) :
    review check_07667c5b673a_13 e = .met ↔ fulfilled check_07667c5b673a_13 e :=
  met_iff check_07667c5b673a_13 e
example : tests check_07667c5b673a_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第十七条（节选）　列入立法计划的立法项目，提案人应当做好法规草案起草工作，并在年内提请常务委员会会议审议，
并列行为核对
-/
def check_07667c5b673a_17 : Rule := ⟨"列入立法计划的立法项目，提案人", "做好法规草案起草工作", .none, "在年内提请常务委员会会议审议"⟩
theorem rule_07667c5b673a_17 (e : Evidence) :
    review check_07667c5b673a_17 e = .met ↔ fulfilled check_07667c5b673a_17 e :=
  met_iff check_07667c5b673a_17 e
example : tests check_07667c5b673a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十五条（节选）　向常务委员会提出地方性法规案，应当同时提出草案文本及说明，并提供必要的参阅资料。
并列行为核对
-/
def check_07667c5b673a_35 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出草案文本及说明", .none, "提供必要的参阅资料"⟩
theorem rule_07667c5b673a_35 (e : Evidence) :
    review check_07667c5b673a_35 e = .met ↔ fulfilled check_07667c5b673a_35 e :=
  met_iff check_07667c5b673a_35 e
example : tests check_07667c5b673a_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
