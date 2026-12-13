import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六十八条（节选）　司法机关、仲裁委员会发生法律效力的文书或者行政机关有效证明文件，证明当事人以隐瞒真实情况、提交虚假材料等非法手段获取房屋权属证书或者登记证明的，登记机构可以撤销原房屋登记，收回房屋权属证书、登记证明或者公告作废。但房屋权利为他人善意取得的除外。
选择分支的明文例外
-/
def check_d00e61dcbfa1_68 : Rule :=
  ⟨"司法机关、仲裁委员会发生法律效力的文书或者行政机关有效证明文件，证明当事人以隐瞒真实情况、提交虚假材料等非法手段获取房屋权属证书或者登记证明的，登记机构可以撤销原房屋登记，收回房屋权属证书、登记证明或者公告作废。但房屋权利为他人善意取得的除外。", "司法机关、仲裁委员会发生法律效力的文书或者行政机关有效证明文件，证明当事人以隐瞒真实情况、提交虚假材料等非法手段获取房屋权属证书或者登记证明的，登记机构可以撤销原房屋登记，收回房屋权属证书、登记证明或者公告作废", "房屋权利为他人善意取得的", .option⟩
theorem rule_d00e61dcbfa1_68 (e : Evidence) :
    (review check_d00e61dcbfa1_68 e = .setAside ↔ e.generalCase check_d00e61dcbfa1_68.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d00e61dcbfa1_68.exception = .yes) ∧
    (e.generalCase check_d00e61dcbfa1_68.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d00e61dcbfa1_68.exception = .no → review check_d00e61dcbfa1_68 e = active check_d00e61dcbfa1_68 e) :=
  ⟨exception_iff check_d00e61dcbfa1_68 e, ordinary check_d00e61dcbfa1_68 e⟩
example : tests check_d00e61dcbfa1_68 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
