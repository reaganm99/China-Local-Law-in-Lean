import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十七条（节选）　有关的专门委员会、常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_84393de6381b_67 : Rule :=
  ⟨"有关的专门委员会、常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_84393de6381b_67 (e : Evidence) (f : String → Fact) :
    ((review check_84393de6381b_67 e).1 = .recorded ↔
      check_84393de6381b_67.verbs ≠ [] ∧ e.scope check_84393de6381b_67.context = .yes ∧
      e.sameSubject check_84393de6381b_67.subject = .yes ∧
      ∀ v ∈ check_84393de6381b_67.verbs, e.measure v check_84393de6381b_67.subject = .yes) ∧
    review check_84393de6381b_67 {e with outcome := f} = ((review check_84393de6381b_67 e).1, f check_84393de6381b_67.subject) :=
  ⟨recorded_iff check_84393de6381b_67 e, outcome_independent check_84393de6381b_67 e f⟩
example : tests check_84393de6381b_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第十三条（节选）　市、旗（市、区）人民政府住房和城乡建设主管部门应当定期组织开展历史建筑普查工作。
工作措施与目标分列核对
-/
def check_52afc730ab25_13 : Rule :=
  ⟨"市、旗（市、区）人民政府住房和城乡建设主管部门应当定期", ["组织"], "开展历史建筑普查工作"⟩
theorem rule_52afc730ab25_13 (e : Evidence) (f : String → Fact) :
    ((review check_52afc730ab25_13 e).1 = .recorded ↔
      check_52afc730ab25_13.verbs ≠ [] ∧ e.scope check_52afc730ab25_13.context = .yes ∧
      e.sameSubject check_52afc730ab25_13.subject = .yes ∧
      ∀ v ∈ check_52afc730ab25_13.verbs, e.measure v check_52afc730ab25_13.subject = .yes) ∧
    review check_52afc730ab25_13 {e with outcome := f} = ((review check_52afc730ab25_13 e).1, f check_52afc730ab25_13.subject) :=
  ⟨recorded_iff check_52afc730ab25_13 e, outcome_independent check_52afc730ab25_13 e f⟩
example : tests check_52afc730ab25_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十八条（节选）　倡导全社会关注心理健康，鼓励心理咨询机构和心理咨询专业人士提供公益性服务。
工作措施与目标分列核对
-/
def check_f609c299a580_28 : Rule :=
  ⟨"", ["倡导"], "全社会关注心理健康，鼓励心理咨询机构和心理咨询专业人士提供公益性服务"⟩
theorem rule_f609c299a580_28 (e : Evidence) (f : String → Fact) :
    ((review check_f609c299a580_28 e).1 = .recorded ↔
      check_f609c299a580_28.verbs ≠ [] ∧ e.scope check_f609c299a580_28.context = .yes ∧
      e.sameSubject check_f609c299a580_28.subject = .yes ∧
      ∀ v ∈ check_f609c299a580_28.verbs, e.measure v check_f609c299a580_28.subject = .yes) ∧
    review check_f609c299a580_28 {e with outcome := f} = ((review check_f609c299a580_28 e).1, f check_f609c299a580_28.subject) :=
  ⟨recorded_iff check_f609c299a580_28 e, outcome_independent check_f609c299a580_28 e f⟩
example : tests check_f609c299a580_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
