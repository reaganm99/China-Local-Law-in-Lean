import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第二十八条（节选）　自治区实施文化润疆工程，教育引导乡村各族群众铸牢中华民族共同体意识，牢固树立各民族休戚与共、荣辱与共、生死与共、命运与共的共同体理念，构筑中华民族共有精神家园。
工作措施与目标分列核对
-/
def check_bf45ff4b7389_28 : Rule :=
  ⟨"自治区", ["实施"], "文化润疆工程，教育引导乡村各族群众铸牢中华民族共同体意识，牢固树立各民族休戚与共、荣辱与共、生死与共、命运与共的共同体理念，构筑中华民族共有精神家园"⟩
theorem rule_bf45ff4b7389_28 (e : Evidence) (f : String → Fact) :
    ((review check_bf45ff4b7389_28 e).1 = .recorded ↔
      check_bf45ff4b7389_28.verbs ≠ [] ∧ e.scope check_bf45ff4b7389_28.context = .yes ∧
      e.sameSubject check_bf45ff4b7389_28.subject = .yes ∧
      ∀ v ∈ check_bf45ff4b7389_28.verbs, e.measure v check_bf45ff4b7389_28.subject = .yes) ∧
    review check_bf45ff4b7389_28 {e with outcome := f} = ((review check_bf45ff4b7389_28 e).1, f check_bf45ff4b7389_28.subject) :=
  ⟨recorded_iff check_bf45ff4b7389_28 e, outcome_independent check_bf45ff4b7389_28 e f⟩
example : tests check_bf45ff4b7389_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第五十一条（节选）　县级以上人民政府建立分层分类实施的乡村社会救助体系、关爱服务体系，健全与经济社会发展相适应的低保标准动态调整机制。
工作措施与目标分列核对
-/
def check_bf45ff4b7389_51 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "分层分类实施的乡村社会救助体系、关爱服务体系，健全与经济社会发展相适应的低保标准动态调整机制"⟩
theorem rule_bf45ff4b7389_51 (e : Evidence) (f : String → Fact) :
    ((review check_bf45ff4b7389_51 e).1 = .recorded ↔
      check_bf45ff4b7389_51.verbs ≠ [] ∧ e.scope check_bf45ff4b7389_51.context = .yes ∧
      e.sameSubject check_bf45ff4b7389_51.subject = .yes ∧
      ∀ v ∈ check_bf45ff4b7389_51.verbs, e.measure v check_bf45ff4b7389_51.subject = .yes) ∧
    review check_bf45ff4b7389_51 {e with outcome := f} = ((review check_bf45ff4b7389_51 e).1, f check_bf45ff4b7389_51.subject) :=
  ⟨recorded_iff check_bf45ff4b7389_51 e, outcome_independent check_bf45ff4b7389_51 e f⟩
example : tests check_bf45ff4b7389_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十六条（节选）　开发区管委会应当发挥霍尔果斯口岸园区、伊宁园区、清水河园区、兵团分区的优势和作用，明确其产业发展重点，科学规划产业布局，促进产业融合、区域融合、兵地融合，形成各具特色、差异化发展的现代产业体系。
工作措施与目标分列核对
-/
def check_8dbf4e1cf7ea_26 : Rule :=
  ⟨"开发区管委会应当", ["发挥"], "霍尔果斯口岸园区、伊宁园区、清水河园区、兵团分区的优势和作用，明确其产业发展重点，科学规划产业布局，促进产业融合、区域融合、兵地融合，形成各具特色、差异化发展的现代产业体系"⟩
theorem rule_8dbf4e1cf7ea_26 (e : Evidence) (f : String → Fact) :
    ((review check_8dbf4e1cf7ea_26 e).1 = .recorded ↔
      check_8dbf4e1cf7ea_26.verbs ≠ [] ∧ e.scope check_8dbf4e1cf7ea_26.context = .yes ∧
      e.sameSubject check_8dbf4e1cf7ea_26.subject = .yes ∧
      ∀ v ∈ check_8dbf4e1cf7ea_26.verbs, e.measure v check_8dbf4e1cf7ea_26.subject = .yes) ∧
    review check_8dbf4e1cf7ea_26 {e with outcome := f} = ((review check_8dbf4e1cf7ea_26 e).1, f check_8dbf4e1cf7ea_26.subject) :=
  ⟨recorded_iff check_8dbf4e1cf7ea_26 e, outcome_independent check_8dbf4e1cf7ea_26 e f⟩
example : tests check_8dbf4e1cf7ea_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
