import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规，报请省人民代表大会常务委员会批准时，应当附上制定该地方性法规的说明、参阅资料及其他有关材料。
附件内容核对
-/
def check_2171a2ca3155_49 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，报请省人民代表大会常务委员会批准时，", .attach, none, "附上", "制定该地方性法规的说明、参阅资料及其他有关材料", []⟩
theorem rule_2171a2ca3155_49 (e : Evidence) :
    review check_2171a2ca3155_49 e = .unmet ↔ deficient check_2171a2ca3155_49 e :=
  gap_iff check_2171a2ca3155_49 e
example : tests check_2171a2ca3155_49 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第九条（节选）　城乡生活垃圾处理专项规划应当明确生活垃圾处理体系，
明确事项核对
-/
def check_a155eacb85eb_9 : Rule := ⟨"城乡生活垃圾处理专项规划", .specify, none, "明确", "生活垃圾处理体系", []⟩
theorem rule_a155eacb85eb_9 (e : Evidence) :
    review check_a155eacb85eb_9 e = .unmet ↔ deficient check_a155eacb85eb_9 e :=
  gap_iff check_a155eacb85eb_9 e
example : tests check_a155eacb85eb_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
