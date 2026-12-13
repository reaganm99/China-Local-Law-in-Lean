import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十二条（节选）　鼓励志愿服务组织、志愿者为老年人、残疾人、未成年人和其他特殊困难的社会群体或者个人提供志愿服务。
工作措施与目标分列核对
-/
def check_2965f1952397_12 : Rule :=
  ⟨"", ["鼓励"], "志愿服务组织、志愿者为老年人、残疾人、未成年人和其他特殊困难的社会群体或者个人提供志愿服务"⟩
theorem rule_2965f1952397_12 (e : Evidence) (f : String → Fact) :
    ((review check_2965f1952397_12 e).1 = .recorded ↔
      check_2965f1952397_12.verbs ≠ [] ∧ e.scope check_2965f1952397_12.context = .yes ∧
      e.sameSubject check_2965f1952397_12.subject = .yes ∧
      ∀ v ∈ check_2965f1952397_12.verbs, e.measure v check_2965f1952397_12.subject = .yes) ∧
    review check_2965f1952397_12 {e with outcome := f} = ((review check_2965f1952397_12 e).1, f check_2965f1952397_12.subject) :=
  ⟨recorded_iff check_2965f1952397_12 e, outcome_independent check_2965f1952397_12 e f⟩
example : tests check_2965f1952397_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四条（节选）　本省实行森林资源保护发展目标责任制和考核评价制度。
工作措施与目标分列核对
-/
def check_3dc273cf44ae_4 : Rule :=
  ⟨"本省", ["实行"], "森林资源保护发展目标责任制和考核评价制度"⟩
theorem rule_3dc273cf44ae_4 (e : Evidence) (f : String → Fact) :
    ((review check_3dc273cf44ae_4 e).1 = .recorded ↔
      check_3dc273cf44ae_4.verbs ≠ [] ∧ e.scope check_3dc273cf44ae_4.context = .yes ∧
      e.sameSubject check_3dc273cf44ae_4.subject = .yes ∧
      ∀ v ∈ check_3dc273cf44ae_4.verbs, e.measure v check_3dc273cf44ae_4.subject = .yes) ∧
    review check_3dc273cf44ae_4 {e with outcome := f} = ((review check_3dc273cf44ae_4 e).1, f check_3dc273cf44ae_4.subject) :=
  ⟨recorded_iff check_3dc273cf44ae_4 e, outcome_independent check_3dc273cf44ae_4 e f⟩
example : tests check_3dc273cf44ae_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五条（节选）　本省全面推行林长制，建立区域与自然生态系统相结合的省市县镇村五级林长体系，科学确定林长责任区域，加强林业主管部门队伍建设，充实基层执法力量。
工作措施与目标分列核对
-/
def check_3dc273cf44ae_5 : Rule :=
  ⟨"本省全面", ["推行"], "林长制，建立区域与自然生态系统相结合的省市县镇村五级林长体系，科学确定林长责任区域，加强林业主管部门队伍建设，充实基层执法力量"⟩
theorem rule_3dc273cf44ae_5 (e : Evidence) (f : String → Fact) :
    ((review check_3dc273cf44ae_5 e).1 = .recorded ↔
      check_3dc273cf44ae_5.verbs ≠ [] ∧ e.scope check_3dc273cf44ae_5.context = .yes ∧
      e.sameSubject check_3dc273cf44ae_5.subject = .yes ∧
      ∀ v ∈ check_3dc273cf44ae_5.verbs, e.measure v check_3dc273cf44ae_5.subject = .yes) ∧
    review check_3dc273cf44ae_5 {e with outcome := f} = ((review check_3dc273cf44ae_5 e).1, f check_3dc273cf44ae_5.subject) :=
  ⟨recorded_iff check_3dc273cf44ae_5 e, outcome_independent check_3dc273cf44ae_5 e f⟩
example : tests check_3dc273cf44ae_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
