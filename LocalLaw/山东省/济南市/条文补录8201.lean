import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十六条（节选）　单位和个人在利用城建档案时，可以进行复制，
参照事件与行动次序核对
-/
def check_5c7b1c73ca37_16 : Rule :=
  ⟨"单位和个人在利用城建档案", .during, .option, "进行复制"⟩
theorem rule_5c7b1c73ca37_16 (e : Evidence) :
    review check_5c7b1c73ca37_16 e = present check_5c7b1c73ca37_16.mode ↔ matched check_5c7b1c73ca37_16 e :=
  present_iff check_5c7b1c73ca37_16 e
example : tests check_5c7b1c73ca37_16 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第十三条（节选）　房屋登记机构收到申请材料后，应当查验申请材料，
参照事件与行动次序核对
-/
def check_94a182d77e32_13 : Rule :=
  ⟨"房屋登记机构收到申请材料", .after, .duty, "查验申请材料"⟩
theorem rule_94a182d77e32_13 (e : Evidence) :
    review check_94a182d77e32_13 e = present check_94a182d77e32_13.mode ↔ matched check_94a182d77e32_13 e :=
  present_iff check_94a182d77e32_13 e
example : tests check_94a182d77e32_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第五十六条（节选）　电力行政主管部门执法人员进行监督检查时，应当出示执法证件，
参照事件与行动次序核对
-/
def check_65a54c721f6f_56 : Rule :=
  ⟨"电力行政主管部门执法人员进行监督检查", .during, .duty, "出示执法证件"⟩
theorem rule_65a54c721f6f_56 (e : Evidence) :
    review check_65a54c721f6f_56 e = present check_65a54c721f6f_56.mode ↔ matched check_65a54c721f6f_56 e :=
  present_iff check_65a54c721f6f_56 e
example : tests check_65a54c721f6f_56 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
