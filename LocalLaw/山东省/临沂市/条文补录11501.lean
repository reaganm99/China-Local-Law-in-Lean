import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二十三条（节选）　修改特定区域规划的，除法律、法规另有规定外，应当按照原审批程序报批。
义务分支的明文例外
-/
def check_d85671a16a8c_23 : Rule :=
  ⟨"修改特定区域规划的，除法律、法规另有规定外，应当按照原审批程序报批。", "应当按照原审批程序报批", "法律、法规另有规定", .duty⟩
theorem rule_d85671a16a8c_23 (e : Evidence) :
    (review check_d85671a16a8c_23 e = .setAside ↔ e.generalCase check_d85671a16a8c_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d85671a16a8c_23.exception = .yes) ∧
    (e.generalCase check_d85671a16a8c_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d85671a16a8c_23.exception = .no → review check_d85671a16a8c_23 e = active check_d85671a16a8c_23 e) :=
  ⟨exception_iff check_d85671a16a8c_23 e, ordinary check_d85671a16a8c_23 e⟩
example : tests check_d85671a16a8c_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当定期公布村级合同清单，接受社会监督，但经济合同中涉及商业秘密的除外。
义务分支的明文例外
-/
def check_a625f311ba97_32 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当定期公布村级合同清单，接受社会监督，但经济合同中涉及商业秘密的除外。", "乡镇人民政府、街道办事处应当定期公布村级合同清单，接受社会监督", "经济合同中涉及商业秘密的", .duty⟩
theorem rule_a625f311ba97_32 (e : Evidence) :
    (review check_a625f311ba97_32 e = .setAside ↔ e.generalCase check_a625f311ba97_32.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a625f311ba97_32.exception = .yes) ∧
    (e.generalCase check_a625f311ba97_32.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a625f311ba97_32.exception = .no → review check_a625f311ba97_32 e = active check_a625f311ba97_32 e) :=
  ⟨exception_iff check_a625f311ba97_32 e, ordinary check_a625f311ba97_32 e⟩
example : tests check_a625f311ba97_32 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
