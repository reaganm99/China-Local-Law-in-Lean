import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第八条（节选）　鼓励保险机构提供出租屋治安和消防安全责任方面的保险产品和服务，鼓励出租屋租赁当事人投保安全责任保险。
地方行动与政策成效分开记录
-/
def check_acdd724711be_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "保险机构提供出租屋治安和消防安全责任方面的保险产品和服务，鼓励出租屋租赁当事人投保安全责任保险"⟩
theorem rule_acdd724711be_8 (e : Evidence) (f : String → Fact) :
    ((review check_acdd724711be_8 e).1 = .recorded ↔
      check_acdd724711be_8.verbs ≠ [] ∧ e.scope check_acdd724711be_8.context = .yes ∧
      e.sameSubject check_acdd724711be_8.subject = .yes ∧
      ∀ v ∈ check_acdd724711be_8.verbs, e.measure v check_acdd724711be_8.subject = .yes) ∧
    review check_acdd724711be_8 {e with outcome := f} = ((review check_acdd724711be_8 e).1, f check_acdd724711be_8.subject) :=
  ⟨recorded_iff check_acdd724711be_8 e, outcome_independent check_acdd724711be_8 e f⟩
example : tests check_acdd724711be_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第十条（节选）　本市推动公民积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、家庭和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
地方行动与政策成效分开记录
-/
def check_a3288ac936e8_10 : Rule :=
  ⟨"本市", ["推动"], "公民积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、家庭和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_a3288ac936e8_10 (e : Evidence) (f : String → Fact) :
    ((review check_a3288ac936e8_10 e).1 = .recorded ↔
      check_a3288ac936e8_10.verbs ≠ [] ∧ e.scope check_a3288ac936e8_10.context = .yes ∧
      e.sameSubject check_a3288ac936e8_10.subject = .yes ∧
      ∀ v ∈ check_a3288ac936e8_10.verbs, e.measure v check_a3288ac936e8_10.subject = .yes) ∧
    review check_a3288ac936e8_10 {e with outcome := f} = ((review check_a3288ac936e8_10 e).1, f check_a3288ac936e8_10.subject) :=
  ⟨recorded_iff check_a3288ac936e8_10 e, outcome_independent check_a3288ac936e8_10 e f⟩
example : tests check_a3288ac936e8_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十三条（节选）　鼓励、支持企业和个人与科研机构、高等院校联合研究新技术、新工艺，以新会柑、新会陈皮为原料开发生产药品、食品、茶制品等衍生品，延长新会陈皮产业链，增加新会陈皮行业附加值；
同一事项的两项地方行动记录
-/
def check_ff05701a1763_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "企业和个人与科研机构、高等院校联合研究新技术、新工艺，以新会柑、新会陈皮为原料开发生产药品、食品、茶制品等衍生品，延长新会陈皮产业链，增加新会陈皮行业附加值"⟩
theorem rule_ff05701a1763_13 (e : Evidence) (f : String → Fact) :
    ((review check_ff05701a1763_13 e).1 = .recorded ↔
      check_ff05701a1763_13.verbs ≠ [] ∧ e.scope check_ff05701a1763_13.context = .yes ∧
      e.sameSubject check_ff05701a1763_13.subject = .yes ∧
      ∀ v ∈ check_ff05701a1763_13.verbs, e.measure v check_ff05701a1763_13.subject = .yes) ∧
    review check_ff05701a1763_13 {e with outcome := f} = ((review check_ff05701a1763_13 e).1, f check_ff05701a1763_13.subject) :=
  ⟨recorded_iff check_ff05701a1763_13 e, outcome_independent check_ff05701a1763_13 e f⟩
example : tests check_ff05701a1763_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
