import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十条（节选）　列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。
义务分支的明文例外
-/
def check_008ac7551bd8_20 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。", "列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案向社会公布，征求意见", "经主任会议决定不公布的", .duty⟩
theorem rule_008ac7551bd8_20 (e : Evidence) :
    (review check_008ac7551bd8_20 e = .setAside ↔ e.generalCase check_008ac7551bd8_20.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_008ac7551bd8_20.exception = .yes) ∧
    (e.generalCase check_008ac7551bd8_20.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_008ac7551bd8_20.exception = .no → review check_008ac7551bd8_20 e = active check_008ac7551bd8_20 e) :=
  ⟨exception_iff check_008ac7551bd8_20 e, ordinary check_008ac7551bd8_20 e⟩
example : tests check_008ac7551bd8_20 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
