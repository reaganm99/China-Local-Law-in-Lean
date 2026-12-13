import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十一条（节选）　自治区人民政府交通运输主管部门应当根据违法行为的事实、性质、情节、社会危害程度等因素制定全区交通运输行政处罚裁量规则及基准，并向社会公布。
同案两步履行核对
-/
def check_8c9d85b768dd_11 : Rule :=
  ⟨"自治区人民政府交通运输主管部门应当", "根据违法行为的事实、性质、情节、社会危害程度等因素制定全区交通运输行政处罚裁量规则及基准", "并", "向社会公布", .must⟩
theorem rule_8c9d85b768dd_11 (e : Evidence) :
    review check_8c9d85b768dd_11 e = .met ↔ complete check_8c9d85b768dd_11 e :=
  met_iff check_8c9d85b768dd_11 e
example : tests check_8c9d85b768dd_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十七条（节选）　尾水应当回收利用，不得直接排放。
同案履行及禁止核对
-/
def check_fb7cbc8ec7c5_27 : Rule :=
  ⟨"尾水应当", "回收利用", "不得", "直接排放", .mustNot⟩
theorem rule_fb7cbc8ec7c5_27 (e : Evidence) :
    review check_fb7cbc8ec7c5_27 e = .met ↔ complete check_fb7cbc8ec7c5_27 e :=
  met_iff check_fb7cbc8ec7c5_27 e
example : tests check_fb7cbc8ec7c5_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
