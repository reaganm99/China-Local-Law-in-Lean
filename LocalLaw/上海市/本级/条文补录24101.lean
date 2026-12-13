import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十八条（节选）　本市建立基本医疗保险基金运行风险预警、风险管控应对机制，在基本医疗保险基金出现运行风险时，通过调整筹资水平或者待遇政策等方式，保障基本医疗保险基金收支平衡，在支付不足时给予补贴。
地方措施的行为与目标分别核实
-/
def check_ce5b2d44e722_28 : Rule :=
  ⟨"本市", ["建立"], "基本医疗保险基金运行风险预警、风险管控应对机制，在基本医疗保险基金出现运行风险时，通过调整筹资水平或者待遇政策等方式，保障基本医疗保险基金收支平衡，在支付不足时给予补贴"⟩
theorem rule_ce5b2d44e722_28 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_28 e).1 = .recorded ↔
      check_ce5b2d44e722_28.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_28.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_28.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_28.verbs, e.measure v check_ce5b2d44e722_28.subject = .yes) ∧
    review check_ce5b2d44e722_28 {e with outcome := f} = ((review check_ce5b2d44e722_28 e).1, f check_ce5b2d44e722_28.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_28 e, outcome_independent check_ce5b2d44e722_28 e f⟩
example : tests check_ce5b2d44e722_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十六条（节选）　本市推动大型企业集团、连锁经营企业总部等，根据本行业本单位生产经营服务特点，率先制定“无废城市细胞”建设方案，推动上下游供应链企业共同实施；
地方措施的行为与目标分别核实
-/
def check_041a6a6c507b_46 : Rule :=
  ⟨"本市", ["推动"], "大型企业集团、连锁经营企业总部等，根据本行业本单位生产经营服务特点，率先制定“无废城市细胞”建设方案，推动上下游供应链企业共同实施"⟩
theorem rule_041a6a6c507b_46 (e : Evidence) (f : String → Fact) :
    ((review check_041a6a6c507b_46 e).1 = .recorded ↔
      check_041a6a6c507b_46.verbs ≠ [] ∧ e.scope check_041a6a6c507b_46.context = .yes ∧
      e.sameSubject check_041a6a6c507b_46.subject = .yes ∧
      ∀ v ∈ check_041a6a6c507b_46.verbs, e.measure v check_041a6a6c507b_46.subject = .yes) ∧
    review check_041a6a6c507b_46 {e with outcome := f} = ((review check_041a6a6c507b_46 e).1, f check_041a6a6c507b_46.subject) :=
  ⟨recorded_iff check_041a6a6c507b_46 e, outcome_independent check_041a6a6c507b_46 e f⟩
example : tests check_041a6a6c507b_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五条（节选）　本市建立和完善以政府为主导，企业、事业单位，社会团体，其他社会组织及公民个人参与的多元化职业教育办学体制。
同一对象的两项工作措施分别核实
-/
def check_e2b9ecad8a81_5 : Rule :=
  ⟨"本市", ["建立", "完善"], "以政府为主导，企业、事业单位，社会团体，其他社会组织及公民个人参与的多元化职业教育办学体制"⟩
theorem rule_e2b9ecad8a81_5 (e : Evidence) (f : String → Fact) :
    ((review check_e2b9ecad8a81_5 e).1 = .recorded ↔
      check_e2b9ecad8a81_5.verbs ≠ [] ∧ e.scope check_e2b9ecad8a81_5.context = .yes ∧
      e.sameSubject check_e2b9ecad8a81_5.subject = .yes ∧
      ∀ v ∈ check_e2b9ecad8a81_5.verbs, e.measure v check_e2b9ecad8a81_5.subject = .yes) ∧
    review check_e2b9ecad8a81_5 {e with outcome := f} = ((review check_e2b9ecad8a81_5 e).1, f check_e2b9ecad8a81_5.subject) :=
  ⟨recorded_iff check_e2b9ecad8a81_5 e, outcome_independent check_e2b9ecad8a81_5 e f⟩
example : tests check_e2b9ecad8a81_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
