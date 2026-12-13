import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第二十五条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_52afc730ab25_25 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_52afc730ab25_25 (e : Evidence) :
    (review check_52afc730ab25_25 e = .missing ∨ review check_52afc730ab25_25 e = .prohibited) ↔
    conflict check_52afc730ab25_25 e := conflict_iff check_52afc730ab25_25 e
example : tests check_52afc730ab25_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第九条（节选）　已有的集中式饮用水水源不符合国家有关水质标准等要求，并且不能保障供水安全的，应当重新确定集中式饮用水水源。
条件与规范方向核对
-/
def check_0e6a442b04a8_9 : Rule :=
  ⟨"已有的集中式饮用水水源不符合国家有关水质标准等要求，并且不能保障供水安全", .condition, "", .duty, "重新确定集中式饮用水水源"⟩
theorem rule_0e6a442b04a8_9 (e : Evidence) :
    (review check_0e6a442b04a8_9 e = .missing ∨ review check_0e6a442b04a8_9 e = .prohibited) ↔
    conflict check_0e6a442b04a8_9 e := conflict_iff check_0e6a442b04a8_9 e
example : tests check_0e6a442b04a8_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
