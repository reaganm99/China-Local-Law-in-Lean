import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第三十六条（节选）　提请常务委员会审议的地方性法规案，有关专门委员会应当就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见，并在收到地方性法规案后六个月内向主任会议报告。
同案两步履行核对
-/
def check_5839faa4836e_36 : Rule :=
  ⟨"提请常务委员会审议的地方性法规案，有关专门委员会应当", "就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见", "并", "在收到地方性法规案后六个月内向主任会议报告", .must⟩
theorem rule_5839faa4836e_36 (e : Evidence) :
    review check_5839faa4836e_36 e = .met ↔ complete check_5839faa4836e_36 e :=
  met_iff check_5839faa4836e_36 e
example : tests check_5839faa4836e_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第三十一条（节选）　饲养犬类等宠物应当符合有关规定，不得影响环境卫生。
同案履行及禁止核对
-/
def check_c9df224107f8_31 : Rule :=
  ⟨"饲养犬类等宠物应当", "符合有关规定", "不得", "影响环境卫生", .mustNot⟩
theorem rule_c9df224107f8_31 (e : Evidence) :
    review check_c9df224107f8_31 e = .met ↔ complete check_c9df224107f8_31 e :=
  met_iff check_c9df224107f8_31 e
example : tests check_c9df224107f8_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第八条（节选）　居家社区养老服务设施应当设置在建筑物低层部分，不得设置在地下层、半地下层和夹层。
同案履行及禁止核对
-/
def check_cf4b205d10d3_8 : Rule :=
  ⟨"居家社区养老服务设施应当", "设置在建筑物低层部分", "不得", "设置在地下层、半地下层和夹层", .mustNot⟩
theorem rule_cf4b205d10d3_8 (e : Evidence) :
    review check_cf4b205d10d3_8 e = .met ↔ complete check_cf4b205d10d3_8 e :=
  met_iff check_cf4b205d10d3_8 e
example : tests check_cf4b205d10d3_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十九条（节选）　废弃物的再利用和再生利用应当安全、可靠，不得造成新的环境污染。
同案履行及禁止核对
-/
def check_815670e9a2aa_19 : Rule :=
  ⟨"废弃物的再利用和再生利用应当", "安全、可靠", "不得", "造成新的环境污染", .mustNot⟩
theorem rule_815670e9a2aa_19 (e : Evidence) :
    review check_815670e9a2aa_19 e = .met ↔ complete check_815670e9a2aa_19 e :=
  met_iff check_815670e9a2aa_19 e
example : tests check_815670e9a2aa_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十五条（节选）　城市水系滨水绿化控制线范围内的城市公共绿地应当设计湿塘、雨水湿地等设施调蓄、净化径流雨水，并与城市雨水管渠的水系入口、经过或者穿越水系的城市道路的排水口相衔接。
同案两步履行核对
-/
def check_815670e9a2aa_35 : Rule :=
  ⟨"城市水系滨水绿化控制线范围内的城市公共绿地应当", "设计湿塘、雨水湿地等设施调蓄、净化径流雨水", "并", "与城市雨水管渠的水系入口、经过或者穿越水系的城市道路的排水口相衔接", .must⟩
theorem rule_815670e9a2aa_35 (e : Evidence) :
    review check_815670e9a2aa_35 e = .met ↔ complete check_815670e9a2aa_35 e :=
  met_iff check_815670e9a2aa_35 e
example : tests check_815670e9a2aa_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
