import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第九条（节选）　法规草案的说明应当包括制定该法规的必要性、立法依据和主要内容。
明确事项核对
-/
def check_abeffa6fad7c_9 : Rule := ⟨"法规草案的说明", .specify, none, "包括", "制定该法规的必要性、立法依据和主要内容", []⟩
theorem rule_abeffa6fad7c_9 (e : Evidence) :
    review check_abeffa6fad7c_9 e = .unmet ↔ deficient check_abeffa6fad7c_9 e :=
  gap_iff check_abeffa6fad7c_9 e
example : tests check_abeffa6fad7c_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第三条（节选）　灌区水利工程应当明确运行维护主体，
明确事项核对
-/
def check_0ce4f9a2b610_3 : Rule := ⟨"灌区水利工程", .specify, none, "明确", "运行维护主体", []⟩
theorem rule_0ce4f9a2b610_3 (e : Evidence) :
    review check_0ce4f9a2b610_3 e = .unmet ↔ deficient check_0ce4f9a2b610_3 e :=
  gap_iff check_0ce4f9a2b610_3 e
example : tests check_0ce4f9a2b610_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
