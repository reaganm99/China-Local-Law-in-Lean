import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第三十二条（节选）　在城市道路上行驶的机动车辆应当保持车身整洁，不得污损路面。
同案履行及禁止核对
-/
def check_76ff025e8a28_32 : Rule :=
  ⟨"在城市道路上行驶的机动车辆应当", "保持车身整洁", "不得", "污损路面", .mustNot⟩
theorem rule_76ff025e8a28_32 (e : Evidence) :
    review check_76ff025e8a28_32 e = .met ↔ complete check_76ff025e8a28_32 e :=
  met_iff check_76ff025e8a28_32 e
example : tests check_76ff025e8a28_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十条（节选）　装饰装修房屋过程中产生的建筑垃圾应当与生活垃圾分别收集，并倾倒到指定地点。
同案两步履行核对
-/
def check_76ff025e8a28_40 : Rule :=
  ⟨"装饰装修房屋过程中产生的建筑垃圾应当", "与生活垃圾分别收集", "并", "倾倒到指定地点", .must⟩
theorem rule_76ff025e8a28_40 (e : Evidence) :
    review check_76ff025e8a28_40 e = .met ↔ complete check_76ff025e8a28_40 e :=
  met_iff check_76ff025e8a28_40 e
example : tests check_76ff025e8a28_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二十六条（节选）　在湖区水域航行的船舶应当配备污水、垃圾等收集设施，不得向湖区水体排放、倾倒废水、垃圾等废弃物；
同案履行及禁止核对
-/
def check_4ee2f5f66ba0_26 : Rule :=
  ⟨"在湖区水域航行的船舶应当", "配备污水、垃圾等收集设施", "不得", "向湖区水体排放、倾倒废水、垃圾等废弃物", .mustNot⟩
theorem rule_4ee2f5f66ba0_26 (e : Evidence) :
    review check_4ee2f5f66ba0_26 e = .met ↔ complete check_4ee2f5f66ba0_26 e :=
  met_iff check_4ee2f5f66ba0_26 e
example : tests check_4ee2f5f66ba0_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第二十四条（节选）　饮用水水源一级保护区应当设置隔离设施，实行封闭式管理。
并列行动分别核对
-/
def check_8c227f46cd81_24 : Rule :=
  ⟨"饮用水水源一级保护区应当", "设置隔离设施", "", "实行封闭式管理", .must⟩
theorem rule_8c227f46cd81_24 (e : Evidence) :
    review check_8c227f46cd81_24 e = .met ↔ complete check_8c227f46cd81_24 e :=
  met_iff check_8c227f46cd81_24 e
example : tests check_8c227f46cd81_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
