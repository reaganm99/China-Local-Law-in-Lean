import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十条（节选）　城建档案馆（室）实行有偿服务，公民、法人和其他组织利用城建档案，应当出具合法证明，
文书及材料核对
-/
def check_a064dd8dea17_20 : Rule := ⟨"城建档案馆（室）实行有偿服务，公民、法人和其他组织利用城建档案，", .submit, none, "出具", "合法证明", []⟩
theorem rule_a064dd8dea17_20 (e : Evidence) :
    review check_a064dd8dea17_20 e = .unmet ↔ deficient check_a064dd8dea17_20 e :=
  gap_iff check_a064dd8dea17_20 e
example : tests check_a064dd8dea17_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十六条（节选）　商品房销售应当订立书面合同，
签署事项核对
-/
def check_9fb75a0608cc_26 : Rule := ⟨"商品房销售", .sign, none, "订立", "书面合同", []⟩
theorem rule_9fb75a0608cc_26 (e : Evidence) :
    review check_9fb75a0608cc_26 e = .unmet ↔ deficient check_9fb75a0608cc_26 e :=
  gap_iff check_9fb75a0608cc_26 e
example : tests check_9fb75a0608cc_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十七条（节选）　委托他人投票的，应当出具合法有效的书面授权委托书，
文书及材料核对
-/
def check_0e50ab69a8e7_17 : Rule := ⟨"委托他人投票的，", .submit, none, "出具", "合法有效的书面授权委托书", []⟩
theorem rule_0e50ab69a8e7_17 (e : Evidence) :
    review check_0e50ab69a8e7_17 e = .unmet ↔ deficient check_0e50ab69a8e7_17 e :=
  gap_iff check_0e50ab69a8e7_17 e
example : tests check_0e50ab69a8e7_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第四十三条（节选）　物业交接双方应当签订物业交接验收协议，
签署事项核对
-/
def check_0e50ab69a8e7_43 : Rule := ⟨"物业交接双方", .sign, none, "签订", "物业交接验收协议", []⟩
theorem rule_0e50ab69a8e7_43 (e : Evidence) :
    review check_0e50ab69a8e7_43 e = .unmet ↔ deficient check_0e50ab69a8e7_43 e :=
  gap_iff check_0e50ab69a8e7_43 e
example : tests check_0e50ab69a8e7_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
