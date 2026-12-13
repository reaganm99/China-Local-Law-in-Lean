import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十八条（节选）　常务委员会会议审议法规案时，经主任会议决定，公民可以到会旁听。
可选事项正反记录核对
-/
def check_1d541eeecafa_38 : Rule :=
  ⟨"常务委员会会议审议法规案时，经主任会议决定，公民", .choice, "到会旁听"⟩
theorem rule_1d541eeecafa_38 (e : Evidence) :
    (review check_1d541eeecafa_38 e = present check_1d541eeecafa_38.mode ↔ eligible check_1d541eeecafa_38 e ∧
      e.confirms check_1d541eeecafa_38.conduct = .yes ∧ e.refutes check_1d541eeecafa_38.conduct = .no) ∧
    (review check_1d541eeecafa_38 e = absent check_1d541eeecafa_38.mode ↔ eligible check_1d541eeecafa_38 e ∧
      e.confirms check_1d541eeecafa_38.conduct = .no ∧ e.refutes check_1d541eeecafa_38.conduct = .yes) ∧
    (review check_1d541eeecafa_38 e = .conflict ↔ eligible check_1d541eeecafa_38 e ∧
      e.confirms check_1d541eeecafa_38.conduct = .yes ∧ e.refutes check_1d541eeecafa_38.conduct = .yes) :=
  outcomes check_1d541eeecafa_38 e
example : tests check_1d541eeecafa_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第四十九条（节选）　自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院和自治州人民代表大会专门委员会以及自治州县市人民代表大会常务委员会可以向自治州人民代表大会常务委员会提出地方性法规、自治条例和单行条例解释要求。
可选事项正反记录核对
-/
def check_1d541eeecafa_49 : Rule :=
  ⟨"自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院和自治州人民代表大会专门委员会以及自治州县市人民代表大会常务委员会", .choice, "向自治州人民代表大会常务委员会提出地方性法规、自治条例和单行条例解释要求"⟩
theorem rule_1d541eeecafa_49 (e : Evidence) :
    (review check_1d541eeecafa_49 e = present check_1d541eeecafa_49.mode ↔ eligible check_1d541eeecafa_49 e ∧
      e.confirms check_1d541eeecafa_49.conduct = .yes ∧ e.refutes check_1d541eeecafa_49.conduct = .no) ∧
    (review check_1d541eeecafa_49 e = absent check_1d541eeecafa_49.mode ↔ eligible check_1d541eeecafa_49 e ∧
      e.confirms check_1d541eeecafa_49.conduct = .no ∧ e.refutes check_1d541eeecafa_49.conduct = .yes) ∧
    (review check_1d541eeecafa_49 e = .conflict ↔ eligible check_1d541eeecafa_49 e ∧
      e.confirms check_1d541eeecafa_49.conduct = .yes ∧ e.refutes check_1d541eeecafa_49.conduct = .yes) :=
  outcomes check_1d541eeecafa_49 e
example : tests check_1d541eeecafa_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
