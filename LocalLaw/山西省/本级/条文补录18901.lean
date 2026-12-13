import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第四十七条（节选）　本省执行全国统一的市场准入负面清单制度。
专门事项的工作原则与地方行动
-/
def check_1d01b2bea735_47 : Rule :=
  ⟨"本省", ["执行"], "全国统一的市场准入负面清单制度"⟩
theorem rule_1d01b2bea735_47 (e : Evidence) (f : String → Fact) :
    ((review check_1d01b2bea735_47 e).1 = .recorded ↔
      check_1d01b2bea735_47.verbs ≠ [] ∧ e.scope check_1d01b2bea735_47.context = .yes ∧
      e.sameSubject check_1d01b2bea735_47.subject = .yes ∧
      ∀ v ∈ check_1d01b2bea735_47.verbs, e.measure v check_1d01b2bea735_47.subject = .yes) ∧
    review check_1d01b2bea735_47 {e with outcome := f} = ((review check_1d01b2bea735_47 e).1, f check_1d01b2bea735_47.subject) :=
  ⟨recorded_iff check_1d01b2bea735_47 e, outcome_independent check_1d01b2bea735_47 e f⟩
example : tests check_1d01b2bea735_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第八条（节选）　本省实施禁毒大数据工程，通过禁毒大数据平台，提升禁毒工作的信息化、科技化、智能化水平。
专门事项的工作原则与地方行动
-/
def check_71629d58bdc4_8 : Rule :=
  ⟨"本省", ["实施"], "禁毒大数据工程，通过禁毒大数据平台，提升禁毒工作的信息化、科技化、智能化水平"⟩
theorem rule_71629d58bdc4_8 (e : Evidence) (f : String → Fact) :
    ((review check_71629d58bdc4_8 e).1 = .recorded ↔
      check_71629d58bdc4_8.verbs ≠ [] ∧ e.scope check_71629d58bdc4_8.context = .yes ∧
      e.sameSubject check_71629d58bdc4_8.subject = .yes ∧
      ∀ v ∈ check_71629d58bdc4_8.verbs, e.measure v check_71629d58bdc4_8.subject = .yes) ∧
    review check_71629d58bdc4_8 {e with outcome := f} = ((review check_71629d58bdc4_8 e).1, f check_71629d58bdc4_8.subject) :=
  ⟨recorded_iff check_71629d58bdc4_8 e, outcome_independent check_71629d58bdc4_8 e f⟩
example : tests check_71629d58bdc4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十一条（节选）　监事会对理事会、常务理事会、执行委员会执行有关法律、法规和中国红十字会章程，以及开展工作情况进行监督，并向理事会、常务理事会、执行委员会通报监督情况。
专门事项的工作原则与地方行动
-/
def check_ff18f64d3188_11 : Rule :=
  ⟨"监事会对理事会、常务理事会、执行委员会", ["执行"], "有关法律、法规和中国红十字会章程，以及开展工作情况进行监督，并向理事会、常务理事会、执行委员会通报监督情况"⟩
theorem rule_ff18f64d3188_11 (e : Evidence) (f : String → Fact) :
    ((review check_ff18f64d3188_11 e).1 = .recorded ↔
      check_ff18f64d3188_11.verbs ≠ [] ∧ e.scope check_ff18f64d3188_11.context = .yes ∧
      e.sameSubject check_ff18f64d3188_11.subject = .yes ∧
      ∀ v ∈ check_ff18f64d3188_11.verbs, e.measure v check_ff18f64d3188_11.subject = .yes) ∧
    review check_ff18f64d3188_11 {e with outcome := f} = ((review check_ff18f64d3188_11 e).1, f check_ff18f64d3188_11.subject) :=
  ⟨recorded_iff check_ff18f64d3188_11 e, outcome_independent check_ff18f64d3188_11 e f⟩
example : tests check_ff18f64d3188_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第八条（节选）　检察机关、监察机关和审计机关对预防职务犯罪工作依法履行指导、监督职责。
专门事项的工作原则与地方行动
-/
def check_cbf45a24c78a_8 : Rule :=
  ⟨"检察机关、监察机关和审计机关对预防职务犯罪工作依法", ["履行"], "指导、监督职责"⟩
theorem rule_cbf45a24c78a_8 (e : Evidence) (f : String → Fact) :
    ((review check_cbf45a24c78a_8 e).1 = .recorded ↔
      check_cbf45a24c78a_8.verbs ≠ [] ∧ e.scope check_cbf45a24c78a_8.context = .yes ∧
      e.sameSubject check_cbf45a24c78a_8.subject = .yes ∧
      ∀ v ∈ check_cbf45a24c78a_8.verbs, e.measure v check_cbf45a24c78a_8.subject = .yes) ∧
    review check_cbf45a24c78a_8 {e with outcome := f} = ((review check_cbf45a24c78a_8 e).1, f check_cbf45a24c78a_8.subject) :=
  ⟨recorded_iff check_cbf45a24c78a_8 e, outcome_independent check_cbf45a24c78a_8 e f⟩
example : tests check_cbf45a24c78a_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
