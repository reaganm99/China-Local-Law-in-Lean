import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十条（节选）　临街建(构)筑物需要与城市道路、广场设置分界的，除法律法规另有规定外，应当按照城市容貌标准和规划要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界。
义务分支的明文例外
-/
def check_cb7414ef6d48_20 : Rule :=
  ⟨"临街建(构)筑物需要与城市道路、广场设置分界的，除法律法规另有规定外，应当按照城市容貌标准和规划要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界。", "应当按照城市容貌标准和规划要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛、草坪等作为分界", "法律法规另有规定", .duty⟩
theorem rule_cb7414ef6d48_20 (e : Evidence) :
    (review check_cb7414ef6d48_20 e = .setAside ↔ e.generalCase check_cb7414ef6d48_20.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_cb7414ef6d48_20.exception = .yes) ∧
    (e.generalCase check_cb7414ef6d48_20.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_cb7414ef6d48_20.exception = .no → review check_cb7414ef6d48_20 e = active check_cb7414ef6d48_20 e) :=
  ⟨exception_iff check_cb7414ef6d48_20 e, ordinary check_cb7414ef6d48_20 e⟩
example : tests check_cb7414ef6d48_20 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
