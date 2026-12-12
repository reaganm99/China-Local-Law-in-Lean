import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第九条（节选）　法规草案的说明应当包括制定该法规的必要性、立法依据和主要内容。
明确事项核对
-/
def check_314279e63fed_9 : Rule := ⟨"法规草案的说明", .specify, none, "包括", "制定该法规的必要性、立法依据和主要内容", []⟩
theorem rule_314279e63fed_9 (e : Evidence) :
    review check_314279e63fed_9 e = .unmet ↔ deficient check_314279e63fed_9 e :=
  gap_iff check_314279e63fed_9 e
example : tests check_314279e63fed_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第十条（节选）　自然资源和规划部门编制国土空间详细规划，应当明确城市更新相关规划管控和引导要求。
明确事项核对
-/
def check_3c89a3d34a41_10 : Rule := ⟨"自然资源和规划部门编制国土空间详细规划，", .specify, none, "明确", "城市更新相关规划管控和引导要求", []⟩
theorem rule_3c89a3d34a41_10 (e : Evidence) :
    review check_3c89a3d34a41_10 e = .unmet ↔ deficient check_3c89a3d34a41_10 e :=
  gap_iff check_3c89a3d34a41_10 e
example : tests check_3c89a3d34a41_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第十九条（节选）　建设项目竣工验收应当包含海绵设施的建设完成情况，
明确事项核对
-/
def check_b3a2da714978_19 : Rule := ⟨"建设项目竣工验收", .specify, none, "包含", "海绵设施的建设完成情况", []⟩
theorem rule_b3a2da714978_19 (e : Evidence) :
    review check_b3a2da714978_19 e = .unmet ↔ deficient check_b3a2da714978_19 e :=
  gap_iff check_b3a2da714978_19 e
example : tests check_b3a2da714978_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
