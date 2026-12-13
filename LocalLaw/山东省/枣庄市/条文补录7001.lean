import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第二十七条（节选）　依法利用电梯张贴、播放商业广告的收入，在征得相关业主、业主大会、物业服务企业同意后，可以优先用于电梯的修理、改造、更新以及电梯安全责任保险。
事项发生阶段核对
-/
def check_89b9dfa76827_27 : Rule :=
  ⟨"依法利用电梯张贴、播放商业广告的收入，在征得相关业主、业主大会、物业服务企业同意", .after, "", .option, "优先用于电梯的修理、改造、更新以及电梯安全责任保险"⟩
theorem rule_89b9dfa76827_27 (e : Evidence) :
    (review check_89b9dfa76827_27 e = .missing ∨ review check_89b9dfa76827_27 e = .prohibited) ↔
    conflict check_89b9dfa76827_27 e := conflict_iff check_89b9dfa76827_27 e
example : tests check_89b9dfa76827_27 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
