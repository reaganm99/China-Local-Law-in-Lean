import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五条（节选）　市政工程设施实行统一规划、配套建设，协调发展和建设、养护、管理并重的原则。
制度和政策行动的记录与成效分核
-/
def check_18b1a9e58074_5 : Rule :=
  ⟨"市政工程设施", ["实行"], "统一规划、配套建设，协调发展和建设、养护、管理并重的原则"⟩
theorem rule_18b1a9e58074_5 (e : Evidence) (f : String → Fact) :
    ((review check_18b1a9e58074_5 e).1 = .recorded ↔
      check_18b1a9e58074_5.verbs ≠ [] ∧ e.scope check_18b1a9e58074_5.context = .yes ∧
      e.sameSubject check_18b1a9e58074_5.subject = .yes ∧
      ∀ v ∈ check_18b1a9e58074_5.verbs, e.measure v check_18b1a9e58074_5.subject = .yes) ∧
    review check_18b1a9e58074_5 {e with outcome := f} = ((review check_18b1a9e58074_5 e).1, f check_18b1a9e58074_5.subject) :=
  ⟨recorded_iff check_18b1a9e58074_5 e, outcome_independent check_18b1a9e58074_5 e f⟩
example : tests check_18b1a9e58074_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十五条（节选）　建立市、区、镇（街）三级河湖长制，各级河湖长分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
制度和政策行动的记录与成效分核
-/
def check_993539fdd7ec_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市、区、镇（街）三级河湖长制，各级河湖长分级分段组织领导本行政区域内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_993539fdd7ec_15 (e : Evidence) (f : String → Fact) :
    ((review check_993539fdd7ec_15 e).1 = .recorded ↔
      check_993539fdd7ec_15.verbs ≠ [] ∧ e.scope check_993539fdd7ec_15.context = .yes ∧
      e.sameSubject check_993539fdd7ec_15.subject = .yes ∧
      ∀ v ∈ check_993539fdd7ec_15.verbs, e.measure v check_993539fdd7ec_15.subject = .yes) ∧
    review check_993539fdd7ec_15 {e with outcome := f} = ((review check_993539fdd7ec_15 e).1, f check_993539fdd7ec_15.subject) :=
  ⟨recorded_iff check_993539fdd7ec_15 e, outcome_independent check_993539fdd7ec_15 e f⟩
example : tests check_993539fdd7ec_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十九条（节选）　社会保障性住房租金收入全额上缴市财政，实行收支两条线管理，用于社会保障性住房住户的租金补助和物业服务费补助、社会保障性住房的维护和管理费用以及国家规定的支出。
制度和政策行动的记录与成效分核
-/
def check_8714938a5e45_29 : Rule :=
  ⟨"社会保障性住房租金收入全额上缴市财政，", ["实行"], "收支两条线管理，用于社会保障性住房住户的租金补助和物业服务费补助、社会保障性住房的维护和管理费用以及国家规定的支出"⟩
theorem rule_8714938a5e45_29 (e : Evidence) (f : String → Fact) :
    ((review check_8714938a5e45_29 e).1 = .recorded ↔
      check_8714938a5e45_29.verbs ≠ [] ∧ e.scope check_8714938a5e45_29.context = .yes ∧
      e.sameSubject check_8714938a5e45_29.subject = .yes ∧
      ∀ v ∈ check_8714938a5e45_29.verbs, e.measure v check_8714938a5e45_29.subject = .yes) ∧
    review check_8714938a5e45_29 {e with outcome := f} = ((review check_8714938a5e45_29 e).1, f check_8714938a5e45_29.subject) :=
  ⟨recorded_iff check_8714938a5e45_29 e, outcome_independent check_8714938a5e45_29 e f⟩
example : tests check_8714938a5e45_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第三十条（节选）　社会保障性住房实行入住备案制度。
制度和政策行动的记录与成效分核
-/
def check_8714938a5e45_30 : Rule :=
  ⟨"社会保障性住房", ["实行"], "入住备案制度"⟩
theorem rule_8714938a5e45_30 (e : Evidence) (f : String → Fact) :
    ((review check_8714938a5e45_30 e).1 = .recorded ↔
      check_8714938a5e45_30.verbs ≠ [] ∧ e.scope check_8714938a5e45_30.context = .yes ∧
      e.sameSubject check_8714938a5e45_30.subject = .yes ∧
      ∀ v ∈ check_8714938a5e45_30.verbs, e.measure v check_8714938a5e45_30.subject = .yes) ∧
    review check_8714938a5e45_30 {e with outcome := f} = ((review check_8714938a5e45_30 e).1, f check_8714938a5e45_30.subject) :=
  ⟨recorded_iff check_8714938a5e45_30 e, outcome_independent check_8714938a5e45_30 e f⟩
example : tests check_8714938a5e45_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第十六条（节选）　实行重点用能单位名录管理制度，市节能行政主管部门每年公布一次重点用能单位名单。
制度和政策行动的记录与成效分核
-/
def check_ea9fad361c4a_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "重点用能单位名录管理制度，市节能行政主管部门每年公布一次重点用能单位名单"⟩
theorem rule_ea9fad361c4a_16 (e : Evidence) (f : String → Fact) :
    ((review check_ea9fad361c4a_16 e).1 = .recorded ↔
      check_ea9fad361c4a_16.verbs ≠ [] ∧ e.scope check_ea9fad361c4a_16.context = .yes ∧
      e.sameSubject check_ea9fad361c4a_16.subject = .yes ∧
      ∀ v ∈ check_ea9fad361c4a_16.verbs, e.measure v check_ea9fad361c4a_16.subject = .yes) ∧
    review check_ea9fad361c4a_16 {e with outcome := f} = ((review check_ea9fad361c4a_16 e).1, f check_ea9fad361c4a_16.subject) :=
  ⟨recorded_iff check_ea9fad361c4a_16 e, outcome_independent check_ea9fad361c4a_16 e f⟩
example : tests check_ea9fad361c4a_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十四条（节选）　对风景名胜资源保护范围内的古树名木、野生动植物资源、古建筑、古园林、革命遗址和文物古迹应设置标志，建立档案，划定保护范围，建设控制地带，并依法采取各种防范保护措施。
制度和政策行动的记录与成效分核
-/
def check_7f80dd1bf002_14 : Rule :=
  ⟨"对风景名胜资源保护范围内的古树名木、野生动植物资源、古建筑、古园林、革命遗址和文物古迹应设置标志，", ["建立"], "档案，划定保护范围，建设控制地带，并依法采取各种防范保护措施"⟩
theorem rule_7f80dd1bf002_14 (e : Evidence) (f : String → Fact) :
    ((review check_7f80dd1bf002_14 e).1 = .recorded ↔
      check_7f80dd1bf002_14.verbs ≠ [] ∧ e.scope check_7f80dd1bf002_14.context = .yes ∧
      e.sameSubject check_7f80dd1bf002_14.subject = .yes ∧
      ∀ v ∈ check_7f80dd1bf002_14.verbs, e.measure v check_7f80dd1bf002_14.subject = .yes) ∧
    review check_7f80dd1bf002_14 {e with outcome := f} = ((review check_7f80dd1bf002_14 e).1, f check_7f80dd1bf002_14.subject) :=
  ⟨recorded_iff check_7f80dd1bf002_14 e, outcome_independent check_7f80dd1bf002_14 e f⟩
example : tests check_7f80dd1bf002_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
