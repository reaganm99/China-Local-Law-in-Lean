import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十一条（节选）　物业服务人对物业的共用部位、共用设施设备及相关场地等进行查验时，应当和建设单位或者业主委员会签订承接查验协议，
参照事件与行动次序核对
-/
def check_1688784fbd3c_41 : Rule :=
  ⟨"物业服务人对物业的共用部位、共用设施设备及相关场地等进行查验", .during, .duty, "和建设单位或者业主委员会签订承接查验协议"⟩
theorem rule_1688784fbd3c_41 (e : Evidence) :
    review check_1688784fbd3c_41 e = present check_1688784fbd3c_41.mode ↔ matched check_1688784fbd3c_41 e :=
  present_iff check_1688784fbd3c_41 e
example : tests check_1688784fbd3c_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十五条（节选）　市人民政府及其有关部门在编制涉及黄河文化保护的相关规划时，应当加强与三市（州）人民政府及其有关部门的沟通，
参照事件与行动次序核对
-/
def check_e5b7f3e671d2_35 : Rule :=
  ⟨"市人民政府及其有关部门在编制涉及黄河文化保护的相关规划", .during, .duty, "加强与三市（州）人民政府及其有关部门的沟通"⟩
theorem rule_e5b7f3e671d2_35 (e : Evidence) :
    review check_e5b7f3e671d2_35 e = present check_e5b7f3e671d2_35.mode ↔ matched check_e5b7f3e671d2_35 e :=
  present_iff check_e5b7f3e671d2_35 e
example : tests check_e5b7f3e671d2_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
