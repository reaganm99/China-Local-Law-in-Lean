import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十四条（节选）　鼓励自然人、法人或者其他组织投资兴建全民健身设施，举办全民健身活动，为全民健身事业提供捐赠或者赞助。
工作措施与目标分列核对
-/
def check_b53a8b4113ec_24 : Rule :=
  ⟨"", ["鼓励"], "自然人、法人或者其他组织投资兴建全民健身设施，举办全民健身活动，为全民健身事业提供捐赠或者赞助"⟩
theorem rule_b53a8b4113ec_24 (e : Evidence) (f : String → Fact) :
    ((review check_b53a8b4113ec_24 e).1 = .recorded ↔
      check_b53a8b4113ec_24.verbs ≠ [] ∧ e.scope check_b53a8b4113ec_24.context = .yes ∧
      e.sameSubject check_b53a8b4113ec_24.subject = .yes ∧
      ∀ v ∈ check_b53a8b4113ec_24.verbs, e.measure v check_b53a8b4113ec_24.subject = .yes) ∧
    review check_b53a8b4113ec_24 {e with outcome := f} = ((review check_b53a8b4113ec_24 e).1, f check_b53a8b4113ec_24.subject) :=
  ⟨recorded_iff check_b53a8b4113ec_24 e, outcome_independent check_b53a8b4113ec_24 e f⟩
example : tests check_b53a8b4113ec_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第十二条（节选）　鼓励金融机构为旅游企业和旅游项目提供信贷产品、融资担保及支付结算等金融服务。
工作措施与目标分列核对
-/
def check_bfc04408d493_12 : Rule :=
  ⟨"", ["鼓励"], "金融机构为旅游企业和旅游项目提供信贷产品、融资担保及支付结算等金融服务"⟩
theorem rule_bfc04408d493_12 (e : Evidence) (f : String → Fact) :
    ((review check_bfc04408d493_12 e).1 = .recorded ↔
      check_bfc04408d493_12.verbs ≠ [] ∧ e.scope check_bfc04408d493_12.context = .yes ∧
      e.sameSubject check_bfc04408d493_12.subject = .yes ∧
      ∀ v ∈ check_bfc04408d493_12.verbs, e.measure v check_bfc04408d493_12.subject = .yes) ∧
    review check_bfc04408d493_12 {e with outcome := f} = ((review check_bfc04408d493_12 e).1, f check_bfc04408d493_12.subject) :=
  ⟨recorded_iff check_bfc04408d493_12 e, outcome_independent check_bfc04408d493_12 e f⟩
example : tests check_bfc04408d493_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第七条（节选）　鼓励工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体和事业单位，利用自身资源提供法律援助，并接受司法行政部门的指导、监督。
工作措施与目标分列核对
-/
def check_750fb3fb3356_7 : Rule :=
  ⟨"", ["鼓励"], "工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体和事业单位，利用自身资源提供法律援助，并接受司法行政部门的指导、监督"⟩
theorem rule_750fb3fb3356_7 (e : Evidence) (f : String → Fact) :
    ((review check_750fb3fb3356_7 e).1 = .recorded ↔
      check_750fb3fb3356_7.verbs ≠ [] ∧ e.scope check_750fb3fb3356_7.context = .yes ∧
      e.sameSubject check_750fb3fb3356_7.subject = .yes ∧
      ∀ v ∈ check_750fb3fb3356_7.verbs, e.measure v check_750fb3fb3356_7.subject = .yes) ∧
    review check_750fb3fb3356_7 {e with outcome := f} = ((review check_750fb3fb3356_7 e).1, f check_750fb3fb3356_7.subject) :=
  ⟨recorded_iff check_750fb3fb3356_7 e, outcome_independent check_750fb3fb3356_7 e f⟩
example : tests check_750fb3fb3356_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
