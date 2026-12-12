import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第八条（节选）　机关、企事业单位和社会团体应当支持和鼓励公众参与城市河湖环境保护的宣传、巡查和监督等工作，依法支持因城市河湖环境污染或者环境破坏而受到损害的单位或者个人向人民法院提起诉讼。生态环境、住房和城乡建设、自然资源规划、城市管理、水行政等部门应当接受相关投诉、举报，及时查处。
两项义务分句核对
-/
def check_9be2a5f6bec0_8 : Rule :=
  ⟨⟨"机关、企事业单位和社会团体", .must, "支持和鼓励公众参与城市河湖环境保护的宣传、巡查和监督等工作，依法支持因城市河湖环境污染或者环境破坏而受到损害的单位或者个人向人民法院提起诉讼"⟩, ⟨"生态环境、住房和城乡建设、自然资源规划、城市管理、水行政等部门", .must, "接受相关投诉、举报，及时查处"⟩⟩
theorem rule_9be2a5f6bec0_8 (e : Evidence) :
    review check_9be2a5f6bec0_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9be2a5f6bec0_8.first = .yes ∧ e.happened true check_9be2a5f6bec0_8.first = desired .must) ∧
      (e.applies false check_9be2a5f6bec0_8.second = .yes ∧ e.happened false check_9be2a5f6bec0_8.second = desired .must) :=
  both_iff check_9be2a5f6bec0_8 e
example : tests check_9be2a5f6bec0_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
