import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第四十三条（节选）　鼓励房地产开发企业利用新建商品房开展房屋租赁业务，支持房地产开发企业与商品房租赁企业合作发展租赁地产。
工作措施与目标分列核对
-/
def check_a18af50f8859_43 : Rule :=
  ⟨"", ["鼓励"], "房地产开发企业利用新建商品房开展房屋租赁业务，支持房地产开发企业与商品房租赁企业合作发展租赁地产"⟩
theorem rule_a18af50f8859_43 (e : Evidence) (f : String → Fact) :
    ((review check_a18af50f8859_43 e).1 = .recorded ↔
      check_a18af50f8859_43.verbs ≠ [] ∧ e.scope check_a18af50f8859_43.context = .yes ∧
      e.sameSubject check_a18af50f8859_43.subject = .yes ∧
      ∀ v ∈ check_a18af50f8859_43.verbs, e.measure v check_a18af50f8859_43.subject = .yes) ∧
    review check_a18af50f8859_43 {e with outcome := f} = ((review check_a18af50f8859_43 e).1, f check_a18af50f8859_43.subject) :=
  ⟨recorded_iff check_a18af50f8859_43 e, outcome_independent check_a18af50f8859_43 e f⟩
example : tests check_a18af50f8859_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第六条（节选）　市、区县人民政府鼓励、提倡采用安全、节能、高效、环保的燃气新技术、新工艺和新产品，扩大燃气在生产、生活中的应用。
两项措施逐项核对
-/
def check_01e3bef050d1_6 : Rule :=
  ⟨"市、区县人民政府", ["鼓励", "提倡"], "采用安全、节能、高效、环保的燃气新技术、新工艺和新产品，扩大燃气在生产、生活中的应用"⟩
theorem rule_01e3bef050d1_6 (e : Evidence) (f : String → Fact) :
    ((review check_01e3bef050d1_6 e).1 = .recorded ↔
      check_01e3bef050d1_6.verbs ≠ [] ∧ e.scope check_01e3bef050d1_6.context = .yes ∧
      e.sameSubject check_01e3bef050d1_6.subject = .yes ∧
      ∀ v ∈ check_01e3bef050d1_6.verbs, e.measure v check_01e3bef050d1_6.subject = .yes) ∧
    review check_01e3bef050d1_6 {e with outcome := f} = ((review check_01e3bef050d1_6 e).1, f check_01e3bef050d1_6.subject) :=
  ⟨recorded_iff check_01e3bef050d1_6 e, outcome_independent check_01e3bef050d1_6 e f⟩
example : tests check_01e3bef050d1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第三十条（节选）　鼓励业主中的党员、人大代表、政协委员、公职人员、网格员、楼栋长参选业主委员会成员。
工作措施与目标分列核对
-/
def check_a19fcb1ab656_30 : Rule :=
  ⟨"", ["鼓励"], "业主中的党员、人大代表、政协委员、公职人员、网格员、楼栋长参选业主委员会成员"⟩
theorem rule_a19fcb1ab656_30 (e : Evidence) (f : String → Fact) :
    ((review check_a19fcb1ab656_30 e).1 = .recorded ↔
      check_a19fcb1ab656_30.verbs ≠ [] ∧ e.scope check_a19fcb1ab656_30.context = .yes ∧
      e.sameSubject check_a19fcb1ab656_30.subject = .yes ∧
      ∀ v ∈ check_a19fcb1ab656_30.verbs, e.measure v check_a19fcb1ab656_30.subject = .yes) ∧
    review check_a19fcb1ab656_30 {e with outcome := f} = ((review check_a19fcb1ab656_30 e).1, f check_a19fcb1ab656_30.subject) :=
  ⟨recorded_iff check_a19fcb1ab656_30 e, outcome_independent check_a19fcb1ab656_30 e f⟩
example : tests check_a19fcb1ab656_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十八条（节选）　鼓励社会团体和其他组织根据需要设立行业性、专业性和区域性人民调解委员会，调解所在行政区域范围内本行业、专业和特定区域内的民间纠纷。
工作措施与目标分列核对
-/
def check_20d9fd2edc59_28 : Rule :=
  ⟨"", ["鼓励"], "社会团体和其他组织根据需要设立行业性、专业性和区域性人民调解委员会，调解所在行政区域范围内本行业、专业和特定区域内的民间纠纷"⟩
theorem rule_20d9fd2edc59_28 (e : Evidence) (f : String → Fact) :
    ((review check_20d9fd2edc59_28 e).1 = .recorded ↔
      check_20d9fd2edc59_28.verbs ≠ [] ∧ e.scope check_20d9fd2edc59_28.context = .yes ∧
      e.sameSubject check_20d9fd2edc59_28.subject = .yes ∧
      ∀ v ∈ check_20d9fd2edc59_28.verbs, e.measure v check_20d9fd2edc59_28.subject = .yes) ∧
    review check_20d9fd2edc59_28 {e with outcome := f} = ((review check_20d9fd2edc59_28 e).1, f check_20d9fd2edc59_28.subject) :=
  ⟨recorded_iff check_20d9fd2edc59_28 e, outcome_independent check_20d9fd2edc59_28 e f⟩
example : tests check_20d9fd2edc59_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
