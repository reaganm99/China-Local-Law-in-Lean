import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十八条（节选）　非经营性政府投资重点项目实行代建制，其他非经营性政府投资项目逐步实行代建制。
地方治理明确措施的记录
-/
def check_de214a59729b_18 : Rule :=
  ⟨"非经营性政府投资重点项目实行代建制，其他非经营性政府投资项目逐步", ["实行"], "代建制"⟩
theorem rule_de214a59729b_18 (e : Evidence) (f : String → Fact) :
    ((review check_de214a59729b_18 e).1 = .recorded ↔
      check_de214a59729b_18.verbs ≠ [] ∧ e.scope check_de214a59729b_18.context = .yes ∧
      e.sameSubject check_de214a59729b_18.subject = .yes ∧
      ∀ v ∈ check_de214a59729b_18.verbs, e.measure v check_de214a59729b_18.subject = .yes) ∧
    review check_de214a59729b_18 {e with outcome := f} = ((review check_de214a59729b_18 e).1, f check_de214a59729b_18.subject) :=
  ⟨recorded_iff check_de214a59729b_18 e, outcome_independent check_de214a59729b_18 e f⟩
example : tests check_de214a59729b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第二十九条（节选）　县级以上人民政府及其有关部门应当按照管区域必须管区域数智化转型、管行业必须管行业数智化转型的原则，推进实体经济与数字经济深度融合，通过试点示范、政策支持、服务指导等方式，鼓励和支持工业、农业、服务业等传统产业应用数字技术和数据资源进行数智化改造。
地方治理明确措施的记录
-/
def check_db32acbd181b_29 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当按照管区域必须管区域数智化转型、管行业必须管行业数智化转型的原则，", ["推进"], "实体经济与数字经济深度融合"⟩
theorem rule_db32acbd181b_29 (e : Evidence) (f : String → Fact) :
    ((review check_db32acbd181b_29 e).1 = .recorded ↔
      check_db32acbd181b_29.verbs ≠ [] ∧ e.scope check_db32acbd181b_29.context = .yes ∧
      e.sameSubject check_db32acbd181b_29.subject = .yes ∧
      ∀ v ∈ check_db32acbd181b_29.verbs, e.measure v check_db32acbd181b_29.subject = .yes) ∧
    review check_db32acbd181b_29 {e with outcome := f} = ((review check_db32acbd181b_29 e).1, f check_db32acbd181b_29.subject) :=
  ⟨recorded_iff check_db32acbd181b_29 e, outcome_independent check_db32acbd181b_29 e f⟩
example : tests check_db32acbd181b_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第三条（节选）　综保区是经国家批准设立的海关特殊监管区域，具有保税加工、保税物流、保税服务功能，开展国际中转、配送、采购、转口贸易、仓储物流、商品展示、出口加工以及经批准的其他业务，实行封闭管理。
地方治理明确措施的记录
-/
def check_61a23c41406f_3 : Rule :=
  ⟨"综保区是经国家批准设立的海关特殊监管区域，具有保税加工、保税物流、保税服务功能，开展国际中转、配送、采购、转口贸易、仓储物流、商品展示、出口加工以及经批准的其他业务，", ["实行"], "封闭管理"⟩
theorem rule_61a23c41406f_3 (e : Evidence) (f : String → Fact) :
    ((review check_61a23c41406f_3 e).1 = .recorded ↔
      check_61a23c41406f_3.verbs ≠ [] ∧ e.scope check_61a23c41406f_3.context = .yes ∧
      e.sameSubject check_61a23c41406f_3.subject = .yes ∧
      ∀ v ∈ check_61a23c41406f_3.verbs, e.measure v check_61a23c41406f_3.subject = .yes) ∧
    review check_61a23c41406f_3 {e with outcome := f} = ((review check_61a23c41406f_3 e).1, f check_61a23c41406f_3.subject) :=
  ⟨recorded_iff check_61a23c41406f_3 e, outcome_independent check_61a23c41406f_3 e f⟩
example : tests check_61a23c41406f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
