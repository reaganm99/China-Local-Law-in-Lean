import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十条（节选）　鼓励依法建立市容和环境卫生公益组织，倡导居（村）民委员会组织制定维护市容和环境卫生的公约，支持和动员志愿者、居（村）民、公益组织积极参加市容和环境卫生治理工作，共建整洁、优美、文明、和谐的城市环境。
工作措施与目标分列核对
-/
def check_7b42560fa6aa_10 : Rule :=
  ⟨"", ["鼓励"], "依法建立市容和环境卫生公益组织，倡导居（村）民委员会组织制定维护市容和环境卫生的公约，支持和动员志愿者、居（村）民、公益组织积极参加市容和环境卫生治理工作，共建整洁、优美、文明、和谐的城市环境"⟩
theorem rule_7b42560fa6aa_10 (e : Evidence) (f : String → Fact) :
    ((review check_7b42560fa6aa_10 e).1 = .recorded ↔
      check_7b42560fa6aa_10.verbs ≠ [] ∧ e.scope check_7b42560fa6aa_10.context = .yes ∧
      e.sameSubject check_7b42560fa6aa_10.subject = .yes ∧
      ∀ v ∈ check_7b42560fa6aa_10.verbs, e.measure v check_7b42560fa6aa_10.subject = .yes) ∧
    review check_7b42560fa6aa_10 {e with outcome := f} = ((review check_7b42560fa6aa_10 e).1, f check_7b42560fa6aa_10.subject) :=
  ⟨recorded_iff check_7b42560fa6aa_10 e, outcome_independent check_7b42560fa6aa_10 e f⟩
example : tests check_7b42560fa6aa_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十二条（节选）　市、县级人民政府支持和鼓励经营快递业务的企业在农村建立完善寄递配送中心，优化提升乡镇寄递服务场所，建设维护村级寄递物流综合服务站。
两项措施逐项核对
-/
def check_f974640b952f_12 : Rule :=
  ⟨"市、县级人民政府", ["支持", "鼓励"], "经营快递业务的企业在农村建立完善寄递配送中心，优化提升乡镇寄递服务场所，建设维护村级寄递物流综合服务站"⟩
theorem rule_f974640b952f_12 (e : Evidence) (f : String → Fact) :
    ((review check_f974640b952f_12 e).1 = .recorded ↔
      check_f974640b952f_12.verbs ≠ [] ∧ e.scope check_f974640b952f_12.context = .yes ∧
      e.sameSubject check_f974640b952f_12.subject = .yes ∧
      ∀ v ∈ check_f974640b952f_12.verbs, e.measure v check_f974640b952f_12.subject = .yes) ∧
    review check_f974640b952f_12 {e with outcome := f} = ((review check_f974640b952f_12 e).1, f check_f974640b952f_12.subject) :=
  ⟨recorded_iff check_f974640b952f_12 e, outcome_independent check_f974640b952f_12 e f⟩
example : tests check_f974640b952f_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第十五条（节选）　鼓励和支持国家机关、企业事业单位、社会组织和个人以提供资金、技术、劳动力、媒介资源等形式对文明行为促进活动提供支持。
两项措施逐项核对
-/
def check_f0b9aacd1562_15 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、企业事业单位、社会组织和个人以提供资金、技术、劳动力、媒介资源等形式对文明行为促进活动提供支持"⟩
theorem rule_f0b9aacd1562_15 (e : Evidence) (f : String → Fact) :
    ((review check_f0b9aacd1562_15 e).1 = .recorded ↔
      check_f0b9aacd1562_15.verbs ≠ [] ∧ e.scope check_f0b9aacd1562_15.context = .yes ∧
      e.sameSubject check_f0b9aacd1562_15.subject = .yes ∧
      ∀ v ∈ check_f0b9aacd1562_15.verbs, e.measure v check_f0b9aacd1562_15.subject = .yes) ∧
    review check_f0b9aacd1562_15 {e with outcome := f} = ((review check_f0b9aacd1562_15 e).1, f check_f0b9aacd1562_15.subject) :=
  ⟨recorded_iff check_f0b9aacd1562_15 e, outcome_independent check_f0b9aacd1562_15 e f⟩
example : tests check_f0b9aacd1562_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
