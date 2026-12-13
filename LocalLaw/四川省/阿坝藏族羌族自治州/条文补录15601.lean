import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第八条（节选）　弘扬长征精神与抗震救灾精神，发挥红军长征纪念碑碑园、两河口会议会址、卓克基会议会址、毛儿盖会议会址、巴西会议会址、“5·12”汶川震中纪念地等红色资源的作用，崇尚、学习、捍卫英雄烈士，爱护英雄烈士纪念设施，遵守英雄烈士祭扫制度和礼仪规范；
地方行动与政策成效分开记录
-/
def check_14bbec03dc81_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "长征精神与抗震救灾精神，发挥红军长征纪念碑碑园、两河口会议会址、卓克基会议会址、毛儿盖会议会址、巴西会议会址、“5·12”汶川震中纪念地等红色资源的作用，崇尚、学习、捍卫英雄烈士，爱护英雄烈士纪念设施，遵守英雄烈士祭扫制度和礼仪规范"⟩
theorem rule_14bbec03dc81_8 (e : Evidence) (f : String → Fact) :
    ((review check_14bbec03dc81_8 e).1 = .recorded ↔
      check_14bbec03dc81_8.verbs ≠ [] ∧ e.scope check_14bbec03dc81_8.context = .yes ∧
      e.sameSubject check_14bbec03dc81_8.subject = .yes ∧
      ∀ v ∈ check_14bbec03dc81_8.verbs, e.measure v check_14bbec03dc81_8.subject = .yes) ∧
    review check_14bbec03dc81_8 {e with outcome := f} = ((review check_14bbec03dc81_8 e).1, f check_14bbec03dc81_8.subject) :=
  ⟨recorded_iff check_14bbec03dc81_8 e, outcome_independent check_14bbec03dc81_8 e f⟩
example : tests check_14bbec03dc81_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四条（节选）　推行林长制，组织落实森林草原防灭火责任和措施。
地方行动与政策成效分开记录
-/
def check_16a9b8ecc40f_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "林长制，组织落实森林草原防灭火责任和措施"⟩
theorem rule_16a9b8ecc40f_4 (e : Evidence) (f : String → Fact) :
    ((review check_16a9b8ecc40f_4 e).1 = .recorded ↔
      check_16a9b8ecc40f_4.verbs ≠ [] ∧ e.scope check_16a9b8ecc40f_4.context = .yes ∧
      e.sameSubject check_16a9b8ecc40f_4.subject = .yes ∧
      ∀ v ∈ check_16a9b8ecc40f_4.verbs, e.measure v check_16a9b8ecc40f_4.subject = .yes) ∧
    review check_16a9b8ecc40f_4 {e with outcome := f} = ((review check_16a9b8ecc40f_4 e).1, f check_16a9b8ecc40f_4.subject) :=
  ⟨recorded_iff check_16a9b8ecc40f_4 e, outcome_independent check_16a9b8ecc40f_4 e f⟩
example : tests check_16a9b8ecc40f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十条（节选）　加强野外火源管控，依法将农事、丧葬、祭祀、宗教、煨桑、民俗等野外用火规范纳入村规民约、居民公约；
地方行动与政策成效分开记录
-/
def check_16a9b8ecc40f_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "野外火源管控，依法将农事、丧葬、祭祀、宗教、煨桑、民俗等野外用火规范纳入村规民约、居民公约"⟩
theorem rule_16a9b8ecc40f_10 (e : Evidence) (f : String → Fact) :
    ((review check_16a9b8ecc40f_10 e).1 = .recorded ↔
      check_16a9b8ecc40f_10.verbs ≠ [] ∧ e.scope check_16a9b8ecc40f_10.context = .yes ∧
      e.sameSubject check_16a9b8ecc40f_10.subject = .yes ∧
      ∀ v ∈ check_16a9b8ecc40f_10.verbs, e.measure v check_16a9b8ecc40f_10.subject = .yes) ∧
    review check_16a9b8ecc40f_10 {e with outcome := f} = ((review check_16a9b8ecc40f_10 e).1, f check_16a9b8ecc40f_10.subject) :=
  ⟨recorded_iff check_16a9b8ecc40f_10 e, outcome_independent check_16a9b8ecc40f_10 e f⟩
example : tests check_16a9b8ecc40f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十三条（节选）　鼓励和支持有条件的地方开展森林草原火灾保险补贴工作，鼓励和支持森林草原的经营单位、个人参加森林草原火灾保险。
同一事项的两项地方行动记录
-/
def check_16a9b8ecc40f_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "有条件的地方开展森林草原火灾保险补贴工作，鼓励和支持森林草原的经营单位、个人参加森林草原火灾保险"⟩
theorem rule_16a9b8ecc40f_43 (e : Evidence) (f : String → Fact) :
    ((review check_16a9b8ecc40f_43 e).1 = .recorded ↔
      check_16a9b8ecc40f_43.verbs ≠ [] ∧ e.scope check_16a9b8ecc40f_43.context = .yes ∧
      e.sameSubject check_16a9b8ecc40f_43.subject = .yes ∧
      ∀ v ∈ check_16a9b8ecc40f_43.verbs, e.measure v check_16a9b8ecc40f_43.subject = .yes) ∧
    review check_16a9b8ecc40f_43 {e with outcome := f} = ((review check_16a9b8ecc40f_43 e).1, f check_16a9b8ecc40f_43.subject) :=
  ⟨recorded_iff check_16a9b8ecc40f_43 e, outcome_independent check_16a9b8ecc40f_43 e f⟩
example : tests check_16a9b8ecc40f_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
