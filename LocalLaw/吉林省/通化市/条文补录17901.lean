import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第三十八条（节选）　实行“通化英才卡”制度，人才凭卡在落户、出入境、居留、医疗、交通、子女教育、配偶安置、社会保险等方面享受便利服务。
制度和政策行动的记录与成效分核
-/
def check_34d62b761880_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "“通化英才卡”制度，人才凭卡在落户、出入境、居留、医疗、交通、子女教育、配偶安置、社会保险等方面享受便利服务"⟩
theorem rule_34d62b761880_38 (e : Evidence) (f : String → Fact) :
    ((review check_34d62b761880_38 e).1 = .recorded ↔
      check_34d62b761880_38.verbs ≠ [] ∧ e.scope check_34d62b761880_38.context = .yes ∧
      e.sameSubject check_34d62b761880_38.subject = .yes ∧
      ∀ v ∈ check_34d62b761880_38.verbs, e.measure v check_34d62b761880_38.subject = .yes) ∧
    review check_34d62b761880_38 {e with outcome := f} = ((review check_34d62b761880_38 e).1, f check_34d62b761880_38.subject) :=
  ⟨recorded_iff check_34d62b761880_38 e, outcome_independent check_34d62b761880_38 e f⟩
example : tests check_34d62b761880_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十三条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_f389d2a4726d_13 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩
theorem rule_f389d2a4726d_13 (e : Evidence) (f : String → Fact) :
    ((review check_f389d2a4726d_13 e).1 = .recorded ↔
      check_f389d2a4726d_13.verbs ≠ [] ∧ e.scope check_f389d2a4726d_13.context = .yes ∧
      e.sameSubject check_f389d2a4726d_13.subject = .yes ∧
      ∀ v ∈ check_f389d2a4726d_13.verbs, e.measure v check_f389d2a4726d_13.subject = .yes) ∧
    review check_f389d2a4726d_13 {e with outcome := f} = ((review check_f389d2a4726d_13 e).1, f check_f389d2a4726d_13.subject) :=
  ⟨recorded_iff check_f389d2a4726d_13 e, outcome_independent check_f389d2a4726d_13 e f⟩
example : tests check_f389d2a4726d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
