import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第二十条（节选）　期满后需要继续养犬的，养犬人、养犬单位应当在期满前三十日内，持犬只免疫证明和养犬登记证，办理养犬年检。
条件与规范方向核对
-/
def check_f11c667e11e8_20 : Rule :=
  ⟨"期满后需要继续养犬", .condition, "养犬人、养犬单位", .duty, "在期满前三十日内，持犬只免疫证明和养犬登记证，办理养犬年检"⟩
theorem rule_f11c667e11e8_20 (e : Evidence) :
    (review check_f11c667e11e8_20 e = .missing ∨ review check_f11c667e11e8_20 e = .prohibited) ↔
    conflict check_f11c667e11e8_20 e := conflict_iff check_f11c667e11e8_20 e
example : tests check_f11c667e11e8_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第二十条（节选）　因违法占用、开采、开垦、填埋、排污等活动，导致国家湿地公园破坏的，违法行为人应当负责修复。
条件与规范方向核对
-/
def check_fab9b548bbe1_20 : Rule :=
  ⟨"因违法占用、开采、开垦、填埋、排污等活动，导致国家湿地公园破坏", .condition, "违法行为人", .duty, "负责修复"⟩
theorem rule_fab9b548bbe1_20 (e : Evidence) :
    (review check_fab9b548bbe1_20 e = .missing ∨ review check_fab9b548bbe1_20 e = .prohibited) ↔
    conflict check_fab9b548bbe1_20 e := conflict_iff check_fab9b548bbe1_20 e
example : tests check_fab9b548bbe1_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
