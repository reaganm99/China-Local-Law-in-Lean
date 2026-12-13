import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十六条（节选）　提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，以及提请省人民代表大会常务委员会审议的重大决策，应当向社会公布，征求意见，但是经主任会议决定不公布的除外。
义务分支的明文例外
-/
def check_efa39aeb7dc5_16 : Rule :=
  ⟨"提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，以及提请省人民代表大会常务委员会审议的重大决策，应当向社会公布，征求意见，但是经主任会议决定不公布的除外。", "提请省人民代表大会常务委员会讨论、决定重大事项的议案或者报告，以及提请省人民代表大会常务委员会审议的重大决策，应当向社会公布，征求意见", "经主任会议决定不公布的", .duty⟩
theorem rule_efa39aeb7dc5_16 (e : Evidence) :
    (review check_efa39aeb7dc5_16 e = .setAside ↔ e.generalCase check_efa39aeb7dc5_16.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_efa39aeb7dc5_16.exception = .yes) ∧
    (e.generalCase check_efa39aeb7dc5_16.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_efa39aeb7dc5_16.exception = .no → review check_efa39aeb7dc5_16 e = active check_efa39aeb7dc5_16 e) :=
  ⟨exception_iff check_efa39aeb7dc5_16 e, ordinary check_efa39aeb7dc5_16 e⟩
example : tests check_efa39aeb7dc5_16 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第十三条（节选）　利用本省财政资金设立的研究开发机构、高等院校对其持有的科技成果享有自主处置权，可以自主决定实施、转让、许可或者作价投资等事项，相关主管部门不再审批或者备案，但涉及国家秘密、安全的除外。
选择分支的明文例外
-/
def check_f0cd6d75015f_13 : Rule :=
  ⟨"利用本省财政资金设立的研究开发机构、高等院校对其持有的科技成果享有自主处置权，可以自主决定实施、转让、许可或者作价投资等事项，相关主管部门不再审批或者备案，但涉及国家秘密、安全的除外。", "利用本省财政资金设立的研究开发机构、高等院校对其持有的科技成果享有自主处置权，可以自主决定实施、转让、许可或者作价投资等事项，相关主管部门不再审批或者备案", "涉及国家秘密、安全的", .option⟩
theorem rule_f0cd6d75015f_13 (e : Evidence) :
    (review check_f0cd6d75015f_13 e = .setAside ↔ e.generalCase check_f0cd6d75015f_13.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f0cd6d75015f_13.exception = .yes) ∧
    (e.generalCase check_f0cd6d75015f_13.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f0cd6d75015f_13.exception = .no → review check_f0cd6d75015f_13 e = active check_f0cd6d75015f_13 e) :=
  ⟨exception_iff check_f0cd6d75015f_13 e, ordinary check_f0cd6d75015f_13 e⟩
example : tests check_f0cd6d75015f_13 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十四条（节选）　建设与航道有关的工程，除国家另有规定外，建设单位应当按照国家和省有关规定，就建设项目对航道通航条件的影响作出评价。
义务分支的明文例外
-/
def check_ffaa3a4b6ce0_24 : Rule :=
  ⟨"建设与航道有关的工程，除国家另有规定外，建设单位应当按照国家和省有关规定，就建设项目对航道通航条件的影响作出评价。", "建设单位应当按照国家和省有关规定，就建设项目对航道通航条件的影响作出评价", "国家另有规定", .duty⟩
theorem rule_ffaa3a4b6ce0_24 (e : Evidence) :
    (review check_ffaa3a4b6ce0_24 e = .setAside ↔ e.generalCase check_ffaa3a4b6ce0_24.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ffaa3a4b6ce0_24.exception = .yes) ∧
    (e.generalCase check_ffaa3a4b6ce0_24.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ffaa3a4b6ce0_24.exception = .no → review check_ffaa3a4b6ce0_24 e = active check_ffaa3a4b6ce0_24 e) :=
  ⟨exception_iff check_ffaa3a4b6ce0_24 e, ordinary check_ffaa3a4b6ce0_24 e⟩
example : tests check_ffaa3a4b6ce0_24 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
