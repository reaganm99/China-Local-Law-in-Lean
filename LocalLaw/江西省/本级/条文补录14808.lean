import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十五条（节选）　不愿恢复工作的，企业或者事业单位应当依照本人在本单位的工作年限，按每满一年发给一个月工资的经济补偿金，并责令给予本人年收入两倍的赔偿。
条件与规范方向核对
-/
def check_3d0fd4af6e80_45 : Rule :=
  ⟨"不愿恢复工作", .condition, "企业或者事业单位", .duty, "依照本人在本单位的工作年限，按每满一年发给一个月工资的经济补偿金，并责令给予本人年收入两倍的赔偿"⟩
theorem rule_3d0fd4af6e80_45 (e : Evidence) :
    (review check_3d0fd4af6e80_45 e = .missing ∨ review check_3d0fd4af6e80_45 e = .prohibited) ↔
    conflict check_3d0fd4af6e80_45 e := conflict_iff check_3d0fd4af6e80_45 e
example : tests check_3d0fd4af6e80_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
