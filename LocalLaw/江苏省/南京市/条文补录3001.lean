import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三十六条（节选）　建设单位与物业买受人签订的商品房买卖合同的附件应当包括前期物业服务合同和临时管理规约。
明确事项核对
-/
def check_0d36b2fd5de1_36 : Rule := ⟨"建设单位与物业买受人签订的商品房买卖合同的附件", .specify, none, "包括", "前期物业服务合同和临时管理规约", []⟩
theorem rule_0d36b2fd5de1_36 (e : Evidence) :
    review check_0d36b2fd5de1_36 e = .unmet ↔ deficient check_0d36b2fd5de1_36 e :=
  gap_iff check_0d36b2fd5de1_36 e
example : tests check_0d36b2fd5de1_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十二条（节选）　当事人进行技术转移应当签订书面合同，
签署事项核对
-/
def check_69fd8b4c0f87_42 : Rule := ⟨"当事人进行技术转移", .sign, none, "签订", "书面合同", []⟩
theorem rule_69fd8b4c0f87_42 (e : Evidence) :
    review check_69fd8b4c0f87_42 e = .unmet ↔ deficient check_69fd8b4c0f87_42 e :=
  gap_iff check_69fd8b4c0f87_42 e
example : tests check_69fd8b4c0f87_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十八条（节选）　近期实施规划应当明确各类空间整体布局和开发保护时序，
明确事项核对
-/
def check_569a40208a01_18 : Rule := ⟨"近期实施规划", .specify, none, "明确", "各类空间整体布局和开发保护时序", []⟩
theorem rule_569a40208a01_18 (e : Evidence) :
    review check_569a40208a01_18 e = .unmet ↔ deficient check_569a40208a01_18 e :=
  gap_iff check_569a40208a01_18 e
example : tests check_569a40208a01_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十三条（节选）　住宅区管理规约应当包含规范生活垃圾分类投放的内容。
明确事项核对
-/
def check_ed9d801dc2e4_33 : Rule := ⟨"住宅区管理规约", .specify, none, "包含", "规范生活垃圾分类投放的内容", []⟩
theorem rule_ed9d801dc2e4_33 (e : Evidence) :
    review check_ed9d801dc2e4_33 e = .unmet ↔ deficient check_ed9d801dc2e4_33 e :=
  gap_iff check_ed9d801dc2e4_33 e
example : tests check_ed9d801dc2e4_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
