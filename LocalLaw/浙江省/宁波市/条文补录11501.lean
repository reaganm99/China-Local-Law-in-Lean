import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第三十四条（节选）　除公共汽车和特种车辆外，公共汽车客运站点禁止其他车辆停放或者占用、堆放物品。
禁止分支的明文例外
-/
def check_0c395085d9ab_34 : Rule :=
  ⟨"除公共汽车和特种车辆外，公共汽车客运站点禁止其他车辆停放或者占用、堆放物品。", "公共汽车客运站点禁止其他车辆停放或者占用、堆放物品", "公共汽车和特种车辆", .ban⟩
theorem rule_0c395085d9ab_34 (e : Evidence) :
    (review check_0c395085d9ab_34 e = .setAside ↔ e.generalCase check_0c395085d9ab_34.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_0c395085d9ab_34.exception = .yes) ∧
    (e.generalCase check_0c395085d9ab_34.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_0c395085d9ab_34.exception = .no → review check_0c395085d9ab_34 e = active check_0c395085d9ab_34 e) :=
  ⟨exception_iff check_0c395085d9ab_34 e, ordinary check_0c395085d9ab_34 e⟩
example : tests check_0c395085d9ab_34 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在常务委员会会议举行的五日前，将地方性法规草案以及有关材料发给常务委员会组成人员。
义务分支的明文例外
-/
def check_ff1c158752a9_34 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在常务委员会会议举行的五日前，将地方性法规草案以及有关材料发给常务委员会组成人员。", "常务委员会办公厅应当在常务委员会会议举行的五日前，将地方性法规草案以及有关材料发给常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_ff1c158752a9_34 (e : Evidence) :
    (review check_ff1c158752a9_34 e = .setAside ↔ e.generalCase check_ff1c158752a9_34.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_ff1c158752a9_34.exception = .yes) ∧
    (e.generalCase check_ff1c158752a9_34.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_ff1c158752a9_34.exception = .no → review check_ff1c158752a9_34 e = active check_ff1c158752a9_34 e) :=
  ⟨exception_iff check_ff1c158752a9_34 e, ordinary check_ff1c158752a9_34 e⟩
example : tests check_ff1c158752a9_34 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十八条（节选）　禁止利用地下空间建设居住、学校、托幼、养老等项目，但与其有关的配套停车设施、设备用房等除外。
禁止分支的明文例外
-/
def check_f29068d5e79f_28 : Rule :=
  ⟨"禁止利用地下空间建设居住、学校、托幼、养老等项目，但与其有关的配套停车设施、设备用房等除外。", "禁止利用地下空间建设居住、学校、托幼、养老等项目", "与其有关的配套停车设施、设备用房等", .ban⟩
theorem rule_f29068d5e79f_28 (e : Evidence) :
    (review check_f29068d5e79f_28 e = .setAside ↔ e.generalCase check_f29068d5e79f_28.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f29068d5e79f_28.exception = .yes) ∧
    (e.generalCase check_f29068d5e79f_28.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f29068d5e79f_28.exception = .no → review check_f29068d5e79f_28 e = active check_f29068d5e79f_28 e) :=
  ⟨exception_iff check_f29068d5e79f_28 e, ordinary check_f29068d5e79f_28 e⟩
example : tests check_f29068d5e79f_28 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
