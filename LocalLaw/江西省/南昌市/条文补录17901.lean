import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十七条（节选）　鼓励市民将闲置不用、但仍有使用价值的物品，通过捐赠、义卖、旧货交易等形式转让给需要的市民继续使用。
制度和政策行动的记录与成效分核
-/
def check_ee196aaff2f9_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "市民将闲置不用、但仍有使用价值的物品，通过捐赠、义卖、旧货交易等形式转让给需要的市民继续使用"⟩
theorem rule_ee196aaff2f9_37 (e : Evidence) (f : String → Fact) :
    ((review check_ee196aaff2f9_37 e).1 = .recorded ↔
      check_ee196aaff2f9_37.verbs ≠ [] ∧ e.scope check_ee196aaff2f9_37.context = .yes ∧
      e.sameSubject check_ee196aaff2f9_37.subject = .yes ∧
      ∀ v ∈ check_ee196aaff2f9_37.verbs, e.measure v check_ee196aaff2f9_37.subject = .yes) ∧
    review check_ee196aaff2f9_37 {e with outcome := f} = ((review check_ee196aaff2f9_37 e).1, f check_ee196aaff2f9_37.subject) :=
  ⟨recorded_iff check_ee196aaff2f9_37 e, outcome_independent check_ee196aaff2f9_37 e f⟩
example : tests check_ee196aaff2f9_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第四条（节选）　娱乐场所治安管理实行属地管理，坚持预防为主、防治结合。
制度和政策行动的记录与成效分核
-/
def check_5a1376be7a81_4 : Rule :=
  ⟨"娱乐场所治安管理", ["实行"], "属地管理，坚持预防为主、防治结合"⟩
theorem rule_5a1376be7a81_4 (e : Evidence) (f : String → Fact) :
    ((review check_5a1376be7a81_4 e).1 = .recorded ↔
      check_5a1376be7a81_4.verbs ≠ [] ∧ e.scope check_5a1376be7a81_4.context = .yes ∧
      e.sameSubject check_5a1376be7a81_4.subject = .yes ∧
      ∀ v ∈ check_5a1376be7a81_4.verbs, e.measure v check_5a1376be7a81_4.subject = .yes) ∧
    review check_5a1376be7a81_4 {e with outcome := f} = ((review check_5a1376be7a81_4 e).1, f check_5a1376be7a81_4.subject) :=
  ⟨recorded_iff check_5a1376be7a81_4 e, outcome_independent check_5a1376be7a81_4 e f⟩
example : tests check_5a1376be7a81_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第五条（节选）　工会劳动法律监督工作遵循依法监督、实事求是、依靠群众、与相关部门密切配合的原则。
制度和政策行动的记录与成效分核
-/
def check_e02a24ca1f51_5 : Rule :=
  ⟨"工会劳动法律监督工作", ["遵循"], "依法监督、实事求是、依靠群众、与相关部门密切配合的原则"⟩
theorem rule_e02a24ca1f51_5 (e : Evidence) (f : String → Fact) :
    ((review check_e02a24ca1f51_5 e).1 = .recorded ↔
      check_e02a24ca1f51_5.verbs ≠ [] ∧ e.scope check_e02a24ca1f51_5.context = .yes ∧
      e.sameSubject check_e02a24ca1f51_5.subject = .yes ∧
      ∀ v ∈ check_e02a24ca1f51_5.verbs, e.measure v check_e02a24ca1f51_5.subject = .yes) ∧
    review check_e02a24ca1f51_5 {e with outcome := f} = ((review check_e02a24ca1f51_5 e).1, f check_e02a24ca1f51_5.subject) :=
  ⟨recorded_iff check_e02a24ca1f51_5 e, outcome_independent check_e02a24ca1f51_5 e f⟩
example : tests check_e02a24ca1f51_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第四条（节选）　职业教育实行政府主导、发挥行业和企业作用、社会力量积极参与、公办与民办共同发展的多元办学体制。
制度和政策行动的记录与成效分核
-/
def check_d4e08f31507b_4 : Rule :=
  ⟨"职业教育", ["实行"], "政府主导、发挥行业和企业作用、社会力量积极参与、公办与民办共同发展的多元办学体制"⟩
theorem rule_d4e08f31507b_4 (e : Evidence) (f : String → Fact) :
    ((review check_d4e08f31507b_4 e).1 = .recorded ↔
      check_d4e08f31507b_4.verbs ≠ [] ∧ e.scope check_d4e08f31507b_4.context = .yes ∧
      e.sameSubject check_d4e08f31507b_4.subject = .yes ∧
      ∀ v ∈ check_d4e08f31507b_4.verbs, e.measure v check_d4e08f31507b_4.subject = .yes) ∧
    review check_d4e08f31507b_4 {e with outcome := f} = ((review check_d4e08f31507b_4 e).1, f check_d4e08f31507b_4.subject) :=
  ⟨recorded_iff check_d4e08f31507b_4 e, outcome_independent check_d4e08f31507b_4 e f⟩
example : tests check_d4e08f31507b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第四条（节选）　对见义勇为人员实行精神鼓励与物质奖励相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_9d688e19a9fb_4 : Rule :=
  ⟨"对见义勇为人员", ["实行"], "精神鼓励与物质奖励相结合的原则"⟩
theorem rule_9d688e19a9fb_4 (e : Evidence) (f : String → Fact) :
    ((review check_9d688e19a9fb_4 e).1 = .recorded ↔
      check_9d688e19a9fb_4.verbs ≠ [] ∧ e.scope check_9d688e19a9fb_4.context = .yes ∧
      e.sameSubject check_9d688e19a9fb_4.subject = .yes ∧
      ∀ v ∈ check_9d688e19a9fb_4.verbs, e.measure v check_9d688e19a9fb_4.subject = .yes) ∧
    review check_9d688e19a9fb_4 {e with outcome := f} = ((review check_9d688e19a9fb_4 e).1, f check_9d688e19a9fb_4.subject) :=
  ⟨recorded_iff check_9d688e19a9fb_4 e, outcome_independent check_9d688e19a9fb_4 e f⟩
example : tests check_9d688e19a9fb_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十一条（节选）　开发区每年从可支配收益中安排一定比例的资金，扶持高新技术和高新技术产业的研究、开发，促进高新技术产业化。
制度和政策行动的记录与成效分核
-/
def check_7a9ee90f8115_21 : Rule :=
  ⟨"开发区每年从可支配收益中安排一定比例的资金，", ["扶持"], "高新技术和高新技术产业的研究、开发，促进高新技术产业化"⟩
theorem rule_7a9ee90f8115_21 (e : Evidence) (f : String → Fact) :
    ((review check_7a9ee90f8115_21 e).1 = .recorded ↔
      check_7a9ee90f8115_21.verbs ≠ [] ∧ e.scope check_7a9ee90f8115_21.context = .yes ∧
      e.sameSubject check_7a9ee90f8115_21.subject = .yes ∧
      ∀ v ∈ check_7a9ee90f8115_21.verbs, e.measure v check_7a9ee90f8115_21.subject = .yes) ∧
    review check_7a9ee90f8115_21 {e with outcome := f} = ((review check_7a9ee90f8115_21 e).1, f check_7a9ee90f8115_21.subject) :=
  ⟨recorded_iff check_7a9ee90f8115_21 e, outcome_independent check_7a9ee90f8115_21 e f⟩
example : tests check_7a9ee90f8115_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第九条（节选）　高新区管理机构是市人民政府的派出机构，享有市人民政府依法授予的管理权限，对高新区实行统一管理。
制度和政策行动的记录与成效分核
-/
def check_047e107cf487_9 : Rule :=
  ⟨"高新区管理机构是市人民政府的派出机构，享有市人民政府依法授予的管理权限，对高新区", ["实行"], "统一管理"⟩
theorem rule_047e107cf487_9 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_9 e).1 = .recorded ↔
      check_047e107cf487_9.verbs ≠ [] ∧ e.scope check_047e107cf487_9.context = .yes ∧
      e.sameSubject check_047e107cf487_9.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_9.verbs, e.measure v check_047e107cf487_9.subject = .yes) ∧
    review check_047e107cf487_9 {e with outcome := f} = ((review check_047e107cf487_9 e).1, f check_047e107cf487_9.subject) :=
  ⟨recorded_iff check_047e107cf487_9 e, outcome_independent check_047e107cf487_9 e f⟩
example : tests check_047e107cf487_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
