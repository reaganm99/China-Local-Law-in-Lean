import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十五条（节选）　鼓励开展美丽庭院建设、环境卫生评比等活动，通过公布优秀、积分奖励等激励手段，引导村（居）民参与人居环境治理。
工作措施与目标分列核对
-/
def check_2d4b794c1475_35 : Rule :=
  ⟨"", ["鼓励"], "开展美丽庭院建设、环境卫生评比等活动，通过公布优秀、积分奖励等激励手段，引导村（居）民参与人居环境治理"⟩
theorem rule_2d4b794c1475_35 (e : Evidence) (f : String → Fact) :
    ((review check_2d4b794c1475_35 e).1 = .recorded ↔
      check_2d4b794c1475_35.verbs ≠ [] ∧ e.scope check_2d4b794c1475_35.context = .yes ∧
      e.sameSubject check_2d4b794c1475_35.subject = .yes ∧
      ∀ v ∈ check_2d4b794c1475_35.verbs, e.measure v check_2d4b794c1475_35.subject = .yes) ∧
    review check_2d4b794c1475_35 {e with outcome := f} = ((review check_2d4b794c1475_35 e).1, f check_2d4b794c1475_35.subject) :=
  ⟨recorded_iff check_2d4b794c1475_35 e, outcome_independent check_2d4b794c1475_35 e f⟩
example : tests check_2d4b794c1475_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十二条（节选）　市、县（市、区）人民政府住房城乡建设主管部门建立城市更新项目库，实行项目常态申报和动态调整机制，符合条件的纳入项目库，享受城市更新相关政策和资金支持。
工作措施与目标分列核对
-/
def check_bf961083adc0_12 : Rule :=
  ⟨"市、县（市、区）人民政府住房城乡建设主管部门", ["建立"], "城市更新项目库，实行项目常态申报和动态调整机制，符合条件的纳入项目库，享受城市更新相关政策和资金支持"⟩
theorem rule_bf961083adc0_12 (e : Evidence) (f : String → Fact) :
    ((review check_bf961083adc0_12 e).1 = .recorded ↔
      check_bf961083adc0_12.verbs ≠ [] ∧ e.scope check_bf961083adc0_12.context = .yes ∧
      e.sameSubject check_bf961083adc0_12.subject = .yes ∧
      ∀ v ∈ check_bf961083adc0_12.verbs, e.measure v check_bf961083adc0_12.subject = .yes) ∧
    review check_bf961083adc0_12 {e with outcome := f} = ((review check_bf961083adc0_12 e).1, f check_bf961083adc0_12.subject) :=
  ⟨recorded_iff check_bf961083adc0_12 e, outcome_independent check_bf961083adc0_12 e f⟩
example : tests check_bf961083adc0_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十八条（节选）　鼓励和支持国家机关、基层自治组织、企业事业单位和社会组织向社会免费开放本单位卫生间、停车泊位、体育设施、场地等。
两项措施逐项核对
-/
def check_ebc49b155cab_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、基层自治组织、企业事业单位和社会组织向社会免费开放本单位卫生间、停车泊位、体育设施、场地等"⟩
theorem rule_ebc49b155cab_28 (e : Evidence) (f : String → Fact) :
    ((review check_ebc49b155cab_28 e).1 = .recorded ↔
      check_ebc49b155cab_28.verbs ≠ [] ∧ e.scope check_ebc49b155cab_28.context = .yes ∧
      e.sameSubject check_ebc49b155cab_28.subject = .yes ∧
      ∀ v ∈ check_ebc49b155cab_28.verbs, e.measure v check_ebc49b155cab_28.subject = .yes) ∧
    review check_ebc49b155cab_28 {e with outcome := f} = ((review check_ebc49b155cab_28 e).1, f check_ebc49b155cab_28.subject) :=
  ⟨recorded_iff check_ebc49b155cab_28 e, outcome_independent check_ebc49b155cab_28 e f⟩
example : tests check_ebc49b155cab_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
