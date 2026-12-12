import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第十三条（节选）　自治州立法所需经费，应当列入本级财政预算，并予以保障。
并列行为核对
-/
def check_79f67560119f_13 : Rule := ⟨"自治州立法所需经费，", "列入本级财政预算", .none, "予以保障"⟩
theorem rule_79f67560119f_13 (e : Evidence) :
    review check_79f67560119f_13 e = .met ↔ fulfilled check_79f67560119f_13 e :=
  met_iff check_79f67560119f_13 e
example : tests check_79f67560119f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第五十一条（节选）　提出自治条例、单行条例、地方性法规案，应当同时提出草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_79f67560119f_51 : Rule := ⟨"提出自治条例、单行条例、地方性法规案，", "同时提出草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_79f67560119f_51 (e : Evidence) :
    review check_79f67560119f_51 e = .met ↔ fulfilled check_79f67560119f_51 e :=
  met_iff check_79f67560119f_51 e
example : tests check_79f67560119f_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
