import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第七条（节选）　地方立法应当从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色。
应为事项正反记录核对
-/
def check_51f6c3c38542_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色"⟩
theorem rule_51f6c3c38542_7 (e : Evidence) :
    (review check_51f6c3c38542_7 e = present check_51f6c3c38542_7.mode ↔ eligible check_51f6c3c38542_7 e ∧
      e.confirms check_51f6c3c38542_7.conduct = .yes ∧ e.refutes check_51f6c3c38542_7.conduct = .no) ∧
    (review check_51f6c3c38542_7 e = absent check_51f6c3c38542_7.mode ↔ eligible check_51f6c3c38542_7 e ∧
      e.confirms check_51f6c3c38542_7.conduct = .no ∧ e.refutes check_51f6c3c38542_7.conduct = .yes) ∧
    (review check_51f6c3c38542_7 e = .conflict ↔ eligible check_51f6c3c38542_7 e ∧
      e.confirms check_51f6c3c38542_7.conduct = .yes ∧ e.refutes check_51f6c3c38542_7.conduct = .yes) :=
  outcomes check_51f6c3c38542_7 e
example : tests check_51f6c3c38542_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_51f6c3c38542_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_51f6c3c38542_8 (e : Evidence) :
    (review check_51f6c3c38542_8 e = present check_51f6c3c38542_8.mode ↔ eligible check_51f6c3c38542_8 e ∧
      e.confirms check_51f6c3c38542_8.conduct = .yes ∧ e.refutes check_51f6c3c38542_8.conduct = .no) ∧
    (review check_51f6c3c38542_8 e = absent check_51f6c3c38542_8.mode ↔ eligible check_51f6c3c38542_8 e ∧
      e.confirms check_51f6c3c38542_8.conduct = .no ∧ e.refutes check_51f6c3c38542_8.conduct = .yes) ∧
    (review check_51f6c3c38542_8 e = .conflict ↔ eligible check_51f6c3c38542_8 e ∧
      e.confirms check_51f6c3c38542_8.conduct = .yes ∧ e.refutes check_51f6c3c38542_8.conduct = .yes) :=
  outcomes check_51f6c3c38542_8 e
example : tests check_51f6c3c38542_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第十条（节选）　业主委员会、物业管理委员会等其他主体不得决定本条第一款规定的事项。
禁止事项正反记录核对
-/
def check_a18a1f7e6601_10 : Rule :=
  ⟨"业主委员会、物业管理委员会等其他主体", .ban, "决定本条第一款规定的事项"⟩
theorem rule_a18a1f7e6601_10 (e : Evidence) :
    (review check_a18a1f7e6601_10 e = present check_a18a1f7e6601_10.mode ↔ eligible check_a18a1f7e6601_10 e ∧
      e.confirms check_a18a1f7e6601_10.conduct = .yes ∧ e.refutes check_a18a1f7e6601_10.conduct = .no) ∧
    (review check_a18a1f7e6601_10 e = absent check_a18a1f7e6601_10.mode ↔ eligible check_a18a1f7e6601_10 e ∧
      e.confirms check_a18a1f7e6601_10.conduct = .no ∧ e.refutes check_a18a1f7e6601_10.conduct = .yes) ∧
    (review check_a18a1f7e6601_10 e = .conflict ↔ eligible check_a18a1f7e6601_10 e ∧
      e.confirms check_a18a1f7e6601_10.conduct = .yes ∧ e.refutes check_a18a1f7e6601_10.conduct = .yes) :=
  outcomes check_a18a1f7e6601_10 e
example : tests check_a18a1f7e6601_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十五条（节选）　产生煤矸石的单位委托他人利用、处置煤矸石的，应当通过查看受托方的营业执照、环境影响评价文件、排污许可证、环境保护设施验收等有关文件以及现场踏勘等方式核实受托方的主体资格和技术能力，依法签订书面合同，并在合同中明确污染防治要求、运输责任和利用、处置方式等。
应为事项正反记录核对
-/
def check_b9de4df9ca9e_15 : Rule :=
  ⟨"产生煤矸石的单位委托他人利用、处置煤矸石的，", .duty, "通过查看受托方的营业执照、环境影响评价文件、排污许可证、环境保护设施验收等有关文件以及现场踏勘等方式核实受托方的主体资格和技术能力，依法签订书面合同，并在合同中明确污染防治要求、运输责任和利用、处置方式等"⟩
theorem rule_b9de4df9ca9e_15 (e : Evidence) :
    (review check_b9de4df9ca9e_15 e = present check_b9de4df9ca9e_15.mode ↔ eligible check_b9de4df9ca9e_15 e ∧
      e.confirms check_b9de4df9ca9e_15.conduct = .yes ∧ e.refutes check_b9de4df9ca9e_15.conduct = .no) ∧
    (review check_b9de4df9ca9e_15 e = absent check_b9de4df9ca9e_15.mode ↔ eligible check_b9de4df9ca9e_15 e ∧
      e.confirms check_b9de4df9ca9e_15.conduct = .no ∧ e.refutes check_b9de4df9ca9e_15.conduct = .yes) ∧
    (review check_b9de4df9ca9e_15 e = .conflict ↔ eligible check_b9de4df9ca9e_15 e ∧
      e.confirms check_b9de4df9ca9e_15.conduct = .yes ∧ e.refutes check_b9de4df9ca9e_15.conduct = .yes) :=
  outcomes check_b9de4df9ca9e_15 e
example : tests check_b9de4df9ca9e_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第四条（节选）　赫哲族鱼皮技艺保护应当坚持保护传承为主，鼓励创新发展的原则。
应为事项正反记录核对
-/
def check_deaf38dfb11d_4 : Rule :=
  ⟨"赫哲族鱼皮技艺保护", .duty, "坚持保护传承为主，鼓励创新发展的原则"⟩
theorem rule_deaf38dfb11d_4 (e : Evidence) :
    (review check_deaf38dfb11d_4 e = present check_deaf38dfb11d_4.mode ↔ eligible check_deaf38dfb11d_4 e ∧
      e.confirms check_deaf38dfb11d_4.conduct = .yes ∧ e.refutes check_deaf38dfb11d_4.conduct = .no) ∧
    (review check_deaf38dfb11d_4 e = absent check_deaf38dfb11d_4.mode ↔ eligible check_deaf38dfb11d_4 e ∧
      e.confirms check_deaf38dfb11d_4.conduct = .no ∧ e.refutes check_deaf38dfb11d_4.conduct = .yes) ∧
    (review check_deaf38dfb11d_4 e = .conflict ↔ eligible check_deaf38dfb11d_4 e ∧
      e.confirms check_deaf38dfb11d_4.conduct = .yes ∧ e.refutes check_deaf38dfb11d_4.conduct = .yes) :=
  outcomes check_deaf38dfb11d_4 e
example : tests check_deaf38dfb11d_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
