import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三条（节选）　乡村人居环境治理坚持政府主导、部门联动、村民主体、社会参与、规划先行、因地制宜、分类推进的原则。
制度和政策行动的记录与成效分核
-/
def check_e42f7b6b9aee_3 : Rule :=
  ⟨"乡村人居环境治理", ["坚持"], "政府主导、部门联动、村民主体、社会参与、规划先行、因地制宜、分类推进的原则"⟩
theorem rule_e42f7b6b9aee_3 (e : Evidence) (f : String → Fact) :
    ((review check_e42f7b6b9aee_3 e).1 = .recorded ↔
      check_e42f7b6b9aee_3.verbs ≠ [] ∧ e.scope check_e42f7b6b9aee_3.context = .yes ∧
      e.sameSubject check_e42f7b6b9aee_3.subject = .yes ∧
      ∀ v ∈ check_e42f7b6b9aee_3.verbs, e.measure v check_e42f7b6b9aee_3.subject = .yes) ∧
    review check_e42f7b6b9aee_3 {e with outcome := f} = ((review check_e42f7b6b9aee_3 e).1, f check_e42f7b6b9aee_3.subject) :=
  ⟨recorded_iff check_e42f7b6b9aee_3 e, outcome_independent check_e42f7b6b9aee_3 e f⟩
example : tests check_e42f7b6b9aee_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议的人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_8c9aadab148a_20 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议的人员履职提供便利和服务"⟩
theorem rule_8c9aadab148a_20 (e : Evidence) (f : String → Fact) :
    ((review check_8c9aadab148a_20 e).1 = .recorded ↔
      check_8c9aadab148a_20.verbs ≠ [] ∧ e.scope check_8c9aadab148a_20.context = .yes ∧
      e.sameSubject check_8c9aadab148a_20.subject = .yes ∧
      ∀ v ∈ check_8c9aadab148a_20.verbs, e.measure v check_8c9aadab148a_20.subject = .yes) ∧
    review check_8c9aadab148a_20 {e with outcome := f} = ((review check_8c9aadab148a_20 e).1, f check_8c9aadab148a_20.subject) :=
  ⟨recorded_iff check_8c9aadab148a_20 e, outcome_independent check_8c9aadab148a_20 e f⟩
example : tests check_8c9aadab148a_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
