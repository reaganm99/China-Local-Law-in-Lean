import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十四条（节选）　与农业气候资源密切相关的国家重点建设工程、重大区域性经济开发建设项目，大型太阳能、风能等气候资源开发利用建设项目以及确需进行气候可行性论证的省及其他重点建设工程，在开展气候可行性论证时，应当将对农业气候资源的影响作为重要论证内容。
事项发生阶段核对
-/
def check_efb98bcf45d6_14 : Rule :=
  ⟨"与农业气候资源密切相关的国家重点建设工程、重大区域性经济开发建设项目，大型太阳能、风能等气候资源开发利用建设项目以及确需进行气候可行性论证的省及其他重点建设工程，在开展气候可行性论证", .during, "", .duty, "将对农业气候资源的影响作为重要论证内容"⟩
theorem rule_efb98bcf45d6_14 (e : Evidence) :
    (review check_efb98bcf45d6_14 e = .missing ∨ review check_efb98bcf45d6_14 e = .prohibited) ↔
    conflict check_efb98bcf45d6_14 e := conflict_iff check_efb98bcf45d6_14 e
example : tests check_efb98bcf45d6_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十六条（节选）　单位或者个人违反本条例，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，导致危害扩大，给他人人身、财产造成损害的，应当依法承担民事责任。
条件与规范方向核对
-/
def check_6d983bd94006_36 : Rule :=
  ⟨"单位或者个人违反本条例，不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，导致危害扩大，给他人人身、财产造成损害", .condition, "", .duty, "依法承担民事责任"⟩
theorem rule_6d983bd94006_36 (e : Evidence) :
    (review check_6d983bd94006_36 e = .missing ∨ review check_6d983bd94006_36 e = .prohibited) ↔
    conflict check_6d983bd94006_36 e := conflict_iff check_6d983bd94006_36 e
example : tests check_6d983bd94006_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
