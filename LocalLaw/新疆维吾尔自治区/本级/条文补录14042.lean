import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十五条（节选）　提交勘察成果文件应当明确保证公路建设工程质量的适用措施，
明确事项核对
-/
def check_296239ff5565_15 : Rule := ⟨"提交勘察成果文件", .specify, none, "明确", "保证公路建设工程质量的适用措施", []⟩
theorem rule_296239ff5565_15 (e : Evidence) :
    review check_296239ff5565_15 e = .unmet ↔ deficient check_296239ff5565_15 e :=
  gap_iff check_296239ff5565_15 e
example : tests check_296239ff5565_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第七条（节选）　委托代理人代为登记的，应当出具委托书；
文书及材料核对
-/
def check_9305dbd0e8f0_7 : Rule := ⟨"委托代理人代为登记的，", .submit, none, "出具", "委托书", []⟩
theorem rule_9305dbd0e8f0_7 (e : Evidence) :
    review check_9305dbd0e8f0_7 e = .unmet ↔ deficient check_9305dbd0e8f0_7 e :=
  gap_iff check_9305dbd0e8f0_7 e
example : tests check_9305dbd0e8f0_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十九条（节选）　生鲜乳购销双方应当依法签订书面合同，
签署事项核对
-/
def check_501be4bbe817_19 : Rule := ⟨"生鲜乳购销双方", .sign, some "依法", "签订", "书面合同", []⟩
theorem rule_501be4bbe817_19 (e : Evidence) :
    review check_501be4bbe817_19 e = .unmet ↔ deficient check_501be4bbe817_19 e :=
  gap_iff check_501be4bbe817_19 e
example : tests check_501be4bbe817_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
