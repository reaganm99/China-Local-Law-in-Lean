import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第三条（节选）　本条例所称草畜平衡，是指为保持天然草原生态系统良性循环，在一定区域和时间内，草原使用者或者承包经营者通过草原和其他途径提供的可利用饲草饲料总量与饲养牲畜所需的饲草饲料量保持动态平衡。
地方用语在完整释义下的个案归类
-/
def check_5d437548f3d9_3 : Rule :=
  ⟨"草畜平衡", "为保持天然草原生态系统良性循环，在一定区域和时间内，草原使用者或者承包经营者通过草原和其他途径提供的可利用饲草饲料总量与饲养牲畜所需的饲草饲料量保持动态平衡"⟩
theorem rule_5d437548f3d9_3 (e : Review) :
    assess check_5d437548f3d9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5d437548f3d9_3.term = .yes ∧
      ((e.description check_5d437548f3d9_3.meaning = .yes ∧ e.usage check_5d437548f3d9_3.term = .no) ∨
       (e.description check_5d437548f3d9_3.meaning = .no ∧ e.usage check_5d437548f3d9_3.term = .yes)) :=
  conflict_iff check_5d437548f3d9_3 e
example : tests check_5d437548f3d9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
