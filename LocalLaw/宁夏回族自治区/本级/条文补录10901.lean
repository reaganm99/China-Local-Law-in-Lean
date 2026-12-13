import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十一条（节选）　自治区人民代表大会审议法规案，按照《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》的有关规定执行。
明示办理依据和办理记录
-/
def check_86c365e18969_31 : Rule :=
  ⟨"自治区人民代表大会审议法规案，", .standard, "按照《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》的有关规定", "执行"⟩
theorem rule_86c365e18969_31 (e : Evidence) :
    review check_86c365e18969_31 e = .recorded ↔ e.scope check_86c365e18969_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86c365e18969_31 e = .yes ∧ e.record check_86c365e18969_31.action = .yes ∧
      e.follows check_86c365e18969_31.basis check_86c365e18969_31.action = .yes :=
  recorded_iff check_86c365e18969_31 e
example : tests check_86c365e18969_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十四条（节选）　自治区人民代表大会常务委员会组成人员、自治区主席和副主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长、自治区出席全国人民代表大会代表因出缺进行补选和对不足的名额进行选举，按照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定办理。
明示办理依据和办理记录
-/
def check_86c365e18969_44 : Rule :=
  ⟨"自治区人民代表大会常务委员会组成人员、自治区主席和副主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长、自治区出席全国人民代表大会代表因出缺进行补选和对不足的名额进行选举，", .standard, "按照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定", "办理"⟩
theorem rule_86c365e18969_44 (e : Evidence) :
    review check_86c365e18969_44 e = .recorded ↔ e.scope check_86c365e18969_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86c365e18969_44 e = .yes ∧ e.record check_86c365e18969_44.action = .yes ∧
      e.follows check_86c365e18969_44.basis check_86c365e18969_44.action = .yes :=
  recorded_iff check_86c365e18969_44 e
example : tests check_86c365e18969_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
