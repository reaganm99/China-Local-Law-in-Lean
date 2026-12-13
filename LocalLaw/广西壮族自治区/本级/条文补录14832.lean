import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十五条（节选）　自治区建立全区统一的名中医评审制度，定期开展评审。
工作措施与目标分列核对
-/
def check_3caa8f7fb4e6_35 : Rule :=
  ⟨"自治区", ["建立"], "全区统一的名中医评审制度，定期开展评审"⟩
theorem rule_3caa8f7fb4e6_35 (e : Evidence) (f : String → Fact) :
    ((review check_3caa8f7fb4e6_35 e).1 = .recorded ↔
      check_3caa8f7fb4e6_35.verbs ≠ [] ∧ e.scope check_3caa8f7fb4e6_35.context = .yes ∧
      e.sameSubject check_3caa8f7fb4e6_35.subject = .yes ∧
      ∀ v ∈ check_3caa8f7fb4e6_35.verbs, e.measure v check_3caa8f7fb4e6_35.subject = .yes) ∧
    review check_3caa8f7fb4e6_35 {e with outcome := f} = ((review check_3caa8f7fb4e6_35 e).1, f check_3caa8f7fb4e6_35.subject) :=
  ⟨recorded_iff check_3caa8f7fb4e6_35 e, outcome_independent check_3caa8f7fb4e6_35 e f⟩
example : tests check_3caa8f7fb4e6_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十一条（节选）　自治区建立破产案件财产处置联动机制。
工作措施与目标分列核对
-/
def check_07de1756cc35_71 : Rule :=
  ⟨"自治区", ["建立"], "破产案件财产处置联动机制"⟩
theorem rule_07de1756cc35_71 (e : Evidence) (f : String → Fact) :
    ((review check_07de1756cc35_71 e).1 = .recorded ↔
      check_07de1756cc35_71.verbs ≠ [] ∧ e.scope check_07de1756cc35_71.context = .yes ∧
      e.sameSubject check_07de1756cc35_71.subject = .yes ∧
      ∀ v ∈ check_07de1756cc35_71.verbs, e.measure v check_07de1756cc35_71.subject = .yes) ∧
    review check_07de1756cc35_71 {e with outcome := f} = ((review check_07de1756cc35_71 e).1, f check_07de1756cc35_71.subject) :=
  ⟨recorded_iff check_07de1756cc35_71 e, outcome_independent check_07de1756cc35_71 e f⟩
example : tests check_07de1756cc35_71 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第七条（节选）　县级以上人民政府建立城市管理综合执法协调机制，加强城市管理综合执法部门与有关行政主管部门之间的行政执法协调工作，研究解决城市管理综合执法工作中的重大问题。
工作措施与目标分列核对
-/
def check_168518b7c9d2_7 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "城市管理综合执法协调机制，加强城市管理综合执法部门与有关行政主管部门之间的行政执法协调工作，研究解决城市管理综合执法工作中的重大问题"⟩
theorem rule_168518b7c9d2_7 (e : Evidence) (f : String → Fact) :
    ((review check_168518b7c9d2_7 e).1 = .recorded ↔
      check_168518b7c9d2_7.verbs ≠ [] ∧ e.scope check_168518b7c9d2_7.context = .yes ∧
      e.sameSubject check_168518b7c9d2_7.subject = .yes ∧
      ∀ v ∈ check_168518b7c9d2_7.verbs, e.measure v check_168518b7c9d2_7.subject = .yes) ∧
    review check_168518b7c9d2_7 {e with outcome := f} = ((review check_168518b7c9d2_7 e).1, f check_168518b7c9d2_7.subject) :=
  ⟨recorded_iff check_168518b7c9d2_7 e, outcome_independent check_168518b7c9d2_7 e f⟩
example : tests check_168518b7c9d2_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十八条（节选）　县级以上人民政府加强法律援助信息化、智能化建设，运用现代信息技术为公民获得法律援助提供便利。
工作措施与目标分列核对
-/
def check_0418f6275e43_28 : Rule :=
  ⟨"县级以上人民政府", ["加强"], "法律援助信息化、智能化建设，运用现代信息技术为公民获得法律援助提供便利"⟩
theorem rule_0418f6275e43_28 (e : Evidence) (f : String → Fact) :
    ((review check_0418f6275e43_28 e).1 = .recorded ↔
      check_0418f6275e43_28.verbs ≠ [] ∧ e.scope check_0418f6275e43_28.context = .yes ∧
      e.sameSubject check_0418f6275e43_28.subject = .yes ∧
      ∀ v ∈ check_0418f6275e43_28.verbs, e.measure v check_0418f6275e43_28.subject = .yes) ∧
    review check_0418f6275e43_28 {e with outcome := f} = ((review check_0418f6275e43_28 e).1, f check_0418f6275e43_28.subject) :=
  ⟨recorded_iff check_0418f6275e43_28 e, outcome_independent check_0418f6275e43_28 e f⟩
example : tests check_0418f6275e43_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
