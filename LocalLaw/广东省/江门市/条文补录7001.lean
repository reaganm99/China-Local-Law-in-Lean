import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十一条（节选）　产生的弃土和垃圾及时清运，不能及时清运的，应当采取覆盖、洒水等有效扬尘污染防治措施。
条件与规范方向核对
-/
def check_03891d383d89_21 : Rule :=
  ⟨"产生的弃土和垃圾及时清运，不能及时清运", .condition, "", .duty, "采取覆盖、洒水等有效扬尘污染防治措施"⟩
theorem rule_03891d383d89_21 (e : Evidence) :
    (review check_03891d383d89_21 e = .missing ∨ review check_03891d383d89_21 e = .prohibited) ↔
    conflict check_03891d383d89_21 e := conflict_iff check_03891d383d89_21 e
example : tests check_03891d383d89_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第四十二条（节选）　单位或者个人违反本条例，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，导致危害扩大，给他人人身、财产造成损害的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_253c90111840_42 : Rule :=
  ⟨"单位或者个人违反本条例，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，导致危害扩大，给他人人身、财产造成损害", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_253c90111840_42 (e : Evidence) :
    (review check_253c90111840_42 e = .missing ∨ review check_253c90111840_42 e = .prohibited) ↔
    conflict check_253c90111840_42 e := conflict_iff check_253c90111840_42 e
example : tests check_253c90111840_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第二十五条（节选）　海丝史迹用于拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者应当与保护机构或者专人签署协议，明确海丝史迹保护措施和责任。
条件与规范方向核对
-/
def check_a943fb54a33d_25 : Rule :=
  ⟨"海丝史迹用于拍摄电影、电视、广告和其他音像资料或者举办大型活动", .condition, "拍摄单位或者举办者", .duty, "与保护机构或者专人签署协议，明确海丝史迹保护措施和责任"⟩
theorem rule_a943fb54a33d_25 (e : Evidence) :
    (review check_a943fb54a33d_25 e = .missing ∨ review check_a943fb54a33d_25 e = .prohibited) ↔
    conflict check_a943fb54a33d_25 e := conflict_iff check_a943fb54a33d_25 e
example : tests check_a943fb54a33d_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
