import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第六条（节选）　鼓励和支持城市绿化科学研究，推广先进技术和优良植物品种，保护自然资源和生物多样性。
同一事项的两项地方行动记录
-/
def check_4dd4e4997210_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "城市绿化科学研究，推广先进技术和优良植物品种，保护自然资源和生物多样性"⟩
theorem rule_4dd4e4997210_6 (e : Evidence) (f : String → Fact) :
    ((review check_4dd4e4997210_6 e).1 = .recorded ↔
      check_4dd4e4997210_6.verbs ≠ [] ∧ e.scope check_4dd4e4997210_6.context = .yes ∧
      e.sameSubject check_4dd4e4997210_6.subject = .yes ∧
      ∀ v ∈ check_4dd4e4997210_6.verbs, e.measure v check_4dd4e4997210_6.subject = .yes) ∧
    review check_4dd4e4997210_6 {e with outcome := f} = ((review check_4dd4e4997210_6 e).1, f check_4dd4e4997210_6.subject) :=
  ⟨recorded_iff check_4dd4e4997210_6 e, outcome_independent check_4dd4e4997210_6 e f⟩
example : tests check_4dd4e4997210_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第七条（节选）　鼓励社会力量开展消防公益宣传、火灾预防和消防安全救助等志愿服务活动。
地方行动与政策成效分开记录
-/
def check_7e65bc0b89c6_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量开展消防公益宣传、火灾预防和消防安全救助等志愿服务活动"⟩
theorem rule_7e65bc0b89c6_7 (e : Evidence) (f : String → Fact) :
    ((review check_7e65bc0b89c6_7 e).1 = .recorded ↔
      check_7e65bc0b89c6_7.verbs ≠ [] ∧ e.scope check_7e65bc0b89c6_7.context = .yes ∧
      e.sameSubject check_7e65bc0b89c6_7.subject = .yes ∧
      ∀ v ∈ check_7e65bc0b89c6_7.verbs, e.measure v check_7e65bc0b89c6_7.subject = .yes) ∧
    review check_7e65bc0b89c6_7 {e with outcome := f} = ((review check_7e65bc0b89c6_7 e).1, f check_7e65bc0b89c6_7.subject) :=
  ⟨recorded_iff check_7e65bc0b89c6_7 e, outcome_independent check_7e65bc0b89c6_7 e f⟩
example : tests check_7e65bc0b89c6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第八条（节选）　鼓励电梯生产、使用、维护保养等单位和检验检测机构投保电梯安全责任保险。
地方行动与政策成效分开记录
-/
def check_fc4a37c559f5_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "电梯生产、使用、维护保养等单位和检验检测机构投保电梯安全责任保险"⟩
theorem rule_fc4a37c559f5_8 (e : Evidence) (f : String → Fact) :
    ((review check_fc4a37c559f5_8 e).1 = .recorded ↔
      check_fc4a37c559f5_8.verbs ≠ [] ∧ e.scope check_fc4a37c559f5_8.context = .yes ∧
      e.sameSubject check_fc4a37c559f5_8.subject = .yes ∧
      ∀ v ∈ check_fc4a37c559f5_8.verbs, e.measure v check_fc4a37c559f5_8.subject = .yes) ∧
    review check_fc4a37c559f5_8 {e with outcome := f} = ((review check_fc4a37c559f5_8 e).1, f check_fc4a37c559f5_8.subject) :=
  ⟨recorded_iff check_fc4a37c559f5_8 e, outcome_independent check_fc4a37c559f5_8 e f⟩
example : tests check_fc4a37c559f5_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十四条（节选）　加大智慧交通基础设施投入，实施道路交通设施智能化改造，实现联网联控，加快智慧型城市交通大脑建设和运营。
地方行动与政策成效分开记录
-/
def check_3b38080ff161_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "智慧交通基础设施投入，实施道路交通设施智能化改造，实现联网联控，加快智慧型城市交通大脑建设和运营"⟩
theorem rule_3b38080ff161_24 (e : Evidence) (f : String → Fact) :
    ((review check_3b38080ff161_24 e).1 = .recorded ↔
      check_3b38080ff161_24.verbs ≠ [] ∧ e.scope check_3b38080ff161_24.context = .yes ∧
      e.sameSubject check_3b38080ff161_24.subject = .yes ∧
      ∀ v ∈ check_3b38080ff161_24.verbs, e.measure v check_3b38080ff161_24.subject = .yes) ∧
    review check_3b38080ff161_24 {e with outcome := f} = ((review check_3b38080ff161_24 e).1, f check_3b38080ff161_24.subject) :=
  ⟨recorded_iff check_3b38080ff161_24 e, outcome_independent check_3b38080ff161_24 e f⟩
example : tests check_3b38080ff161_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
