import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《济南市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
原文节选
第一条（节选）　为实施《中华人民共和国集会游行示威法》和《山东省实施〈中华人民共和国集会游行示威法〉办法》，结合本市实际情况，制定本规定。
制定目的与本地前提核对
-/
def check_e679374f2202_1 : Rule :=
  ⟨["实施《中华人民共和国集会游行示威法》和《山东省实施〈中华人民共和国集会游行示威法〉办法》"], none, some "结合本市实际情况"⟩
theorem rule_e679374f2202_1 (e : Review) :
    linked check_e679374f2202_1 e = true ↔ e.sameVersion = true ∧ check_e679374f2202_1.goals ≠ [] ∧
      (∀ g ∈ check_e679374f2202_1.goals, e.supported g = true) ∧
      (∀ s, check_e679374f2202_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e679374f2202_1.background = some s → e.identified s = true) :=
  linked_iff check_e679374f2202_1 e
set_option maxRecDepth 4096 in
example : tests check_e679374f2202_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第一条（节选）　为加强烟草专卖管理，规范烟草专卖品的生产经营行为，维护消费者的合法权益，保证国家和地方财政收入，根据《中华人民共和国烟草专卖法》（以下简称烟草专卖法）、《中华人民共和国烟草专卖法实施条例》（以下简称实施条例）等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9a2180065b06_1 : Rule :=
  ⟨["加强烟草专卖管理", "规范烟草专卖品的生产经营行为", "维护消费者的合法权益", "保证国家和地方财政收入"], some "根据《中华人民共和国烟草专卖法》（以下简称烟草专卖法）、《中华人民共和国烟草专卖法实施条例》（以下简称实施条例）等有关法律、法规", some "结合本市实际"⟩
theorem rule_9a2180065b06_1 (e : Review) :
    linked check_9a2180065b06_1 e = true ↔ e.sameVersion = true ∧ check_9a2180065b06_1.goals ≠ [] ∧
      (∀ g ∈ check_9a2180065b06_1.goals, e.supported g = true) ∧
      (∀ s, check_9a2180065b06_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a2180065b06_1.background = some s → e.identified s = true) :=
  linked_iff check_9a2180065b06_1 e
set_option maxRecDepth 4096 in
example : tests check_9a2180065b06_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第一条（节选）　为了建立健全绩效管理制度，规范绩效考核工作，提高政府行政效能，提升公共管理水平，激励干事创业、担当作为、争先创优，根据宪法和法律法规有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_183554a0a20c_1 : Rule :=
  ⟨["建立健全绩效管理制度", "规范绩效考核工作", "提高政府行政效能", "提升公共管理水平", "激励干事创业、担当作为、争先创优"], some "根据宪法和法律法规有关规定", some "结合本市实际"⟩
theorem rule_183554a0a20c_1 (e : Review) :
    linked check_183554a0a20c_1 e = true ↔ e.sameVersion = true ∧ check_183554a0a20c_1.goals ≠ [] ∧
      (∀ g ∈ check_183554a0a20c_1.goals, e.supported g = true) ∧
      (∀ s, check_183554a0a20c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_183554a0a20c_1.background = some s → e.identified s = true) :=
  linked_iff check_183554a0a20c_1 e
set_option maxRecDepth 4096 in
example : tests check_183554a0a20c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
