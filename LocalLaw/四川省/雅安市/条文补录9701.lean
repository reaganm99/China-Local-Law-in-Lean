import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6a796ffe9ec2_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6a796ffe9ec2_6 (e : Evidence) :
    (review check_6a796ffe9ec2_6 e = present check_6a796ffe9ec2_6.mode ↔ eligible check_6a796ffe9ec2_6 e ∧
      e.confirms check_6a796ffe9ec2_6.conduct = .yes ∧ e.refutes check_6a796ffe9ec2_6.conduct = .no) ∧
    (review check_6a796ffe9ec2_6 e = absent check_6a796ffe9ec2_6.mode ↔ eligible check_6a796ffe9ec2_6 e ∧
      e.confirms check_6a796ffe9ec2_6.conduct = .no ∧ e.refutes check_6a796ffe9ec2_6.conduct = .yes) ∧
    (review check_6a796ffe9ec2_6 e = .conflict ↔ eligible check_6a796ffe9ec2_6 e ∧
      e.confirms check_6a796ffe9ec2_6.conduct = .yes ∧ e.refutes check_6a796ffe9ec2_6.conduct = .yes) :=
  outcomes check_6a796ffe9ec2_6 e
example : tests check_6a796ffe9ec2_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第九条（节选）　自主管理委员会成员应当奉公守法、品行良好、公道正派、热心公益、具有一定的工作能力。
应为事项正反记录核对
-/
def check_4242d7f52e37_9 : Rule :=
  ⟨"自主管理委员会成员", .duty, "奉公守法、品行良好、公道正派、热心公益、具有一定的工作能力"⟩
theorem rule_4242d7f52e37_9 (e : Evidence) :
    (review check_4242d7f52e37_9 e = present check_4242d7f52e37_9.mode ↔ eligible check_4242d7f52e37_9 e ∧
      e.confirms check_4242d7f52e37_9.conduct = .yes ∧ e.refutes check_4242d7f52e37_9.conduct = .no) ∧
    (review check_4242d7f52e37_9 e = absent check_4242d7f52e37_9.mode ↔ eligible check_4242d7f52e37_9 e ∧
      e.confirms check_4242d7f52e37_9.conduct = .no ∧ e.refutes check_4242d7f52e37_9.conduct = .yes) ∧
    (review check_4242d7f52e37_9 e = .conflict ↔ eligible check_4242d7f52e37_9 e ∧
      e.confirms check_4242d7f52e37_9.conduct = .yes ∧ e.refutes check_4242d7f52e37_9.conduct = .yes) :=
  outcomes check_4242d7f52e37_9 e
example : tests check_4242d7f52e37_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第四十三条（节选）　本条例施行前由地震灾后自主重建委员会转变成立的自主管理委员会可以从本条例实施之日起三年内完成换届。
可选事项正反记录核对
-/
def check_4242d7f52e37_43 : Rule :=
  ⟨"本条例施行前由地震灾后自主重建委员会转变成立的自主管理委员会", .choice, "从本条例实施之日起三年内完成换届"⟩
theorem rule_4242d7f52e37_43 (e : Evidence) :
    (review check_4242d7f52e37_43 e = present check_4242d7f52e37_43.mode ↔ eligible check_4242d7f52e37_43 e ∧
      e.confirms check_4242d7f52e37_43.conduct = .yes ∧ e.refutes check_4242d7f52e37_43.conduct = .no) ∧
    (review check_4242d7f52e37_43 e = absent check_4242d7f52e37_43.mode ↔ eligible check_4242d7f52e37_43 e ∧
      e.confirms check_4242d7f52e37_43.conduct = .no ∧ e.refutes check_4242d7f52e37_43.conduct = .yes) ∧
    (review check_4242d7f52e37_43 e = .conflict ↔ eligible check_4242d7f52e37_43 e ∧
      e.confirms check_4242d7f52e37_43.conduct = .yes ∧ e.refutes check_4242d7f52e37_43.conduct = .yes) :=
  outcomes check_4242d7f52e37_43 e
example : tests check_4242d7f52e37_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
