import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四十四条（节选）　市人民政府、榕城区人民政府应当鼓励支持民间组织等社会力量对揭阳古城优秀传统文化、艺术、民俗等历史文化资源进行收集、整理、研究和利用，
鼓励职责核对
-/
def check_be9b879c95b4_44 : Rule := ⟨"市人民政府、榕城区人民政府", .promotion, "鼓励", "支持民间组织等社会力量对揭阳古城优秀传统文化、艺术、民俗等历史文化资源进行收集、整理、研究和利用"⟩
theorem rule_be9b879c95b4_44 (e : Evidence) :
    review check_be9b879c95b4_44 e = .met ↔ fulfilled check_be9b879c95b4_44 e :=
  met_iff check_be9b879c95b4_44 e
example : tests check_be9b879c95b4_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十条（节选）　市、县（市、区）人民政府新闻出版、文广旅游体育等主管部门，应当加强对农家书屋、社区书屋建设与管理工作的指导，
加强工作力度核对
-/
def check_83cae6f57241_10 : Rule := ⟨"市、县（市、区）人民政府新闻出版、文广旅游体育等主管部门，", .strengthen, "加强", "对农家书屋、社区书屋建设与管理工作的指导"⟩
theorem rule_83cae6f57241_10 (e : Evidence) :
    review check_83cae6f57241_10 e = .met ↔ fulfilled check_83cae6f57241_10 e :=
  met_iff check_83cae6f57241_10 e
example : tests check_83cae6f57241_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第三十条（节选）　市、县（市、区）人民政府新闻出版、文广旅游体育等主管部门，应当加强对全民阅读促进工作的监督检查，
加强工作力度核对
-/
def check_83cae6f57241_30 : Rule := ⟨"市、县（市、区）人民政府新闻出版、文广旅游体育等主管部门，", .strengthen, "加强", "对全民阅读促进工作的监督检查"⟩
theorem rule_83cae6f57241_30 (e : Evidence) :
    review check_83cae6f57241_30 e = .met ↔ fulfilled check_83cae6f57241_30 e :=
  met_iff check_83cae6f57241_30 e
example : tests check_83cae6f57241_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_7c8889f3aa24_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_7c8889f3aa24_30 (e : Evidence) :
    review check_7c8889f3aa24_30 e = .met ↔ fulfilled check_7c8889f3aa24_30 e :=
  met_iff check_7c8889f3aa24_30 e
example : tests check_7c8889f3aa24_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十三条（节选）　市人民代表大会常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_7c8889f3aa24_43 : Rule := ⟨"市人民代表大会常务委员会会议审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_7c8889f3aa24_43 (e : Evidence) :
    review check_7c8889f3aa24_43 e = .met ↔ fulfilled check_7c8889f3aa24_43 e :=
  met_iff check_7c8889f3aa24_43 e
example : tests check_7c8889f3aa24_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十二条（节选）　市人民代表大会常务委员会分组会议审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_7c8889f3aa24_52 : Rule := ⟨"市人民代表大会常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_7c8889f3aa24_52 (e : Evidence) :
    review check_7c8889f3aa24_52 e = .met ↔ fulfilled check_7c8889f3aa24_52 e :=
  met_iff check_7c8889f3aa24_52 e
example : tests check_7c8889f3aa24_52 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十五条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会有关专门委员会和常务委员会有关工作机构应当听取各方面的意见。
听取职责核对
-/
def check_7c8889f3aa24_55 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会有关专门委员会和常务委员会有关工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_7c8889f3aa24_55 (e : Evidence) :
    review check_7c8889f3aa24_55 e = .met ↔ fulfilled check_7c8889f3aa24_55 e :=
  met_iff check_7c8889f3aa24_55 e
example : tests check_7c8889f3aa24_55 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十六条（节选）　在干燥气候及污染天气等条件下，应当加大道路保洁力度，
加强工作力度核对
-/
def check_0657ce3964f6_16 : Rule := ⟨"在干燥气候及污染天气等条件下，", .strengthen, "加大", "道路保洁力度"⟩
theorem rule_0657ce3964f6_16 (e : Evidence) :
    review check_0657ce3964f6_16 e = .met ↔ fulfilled check_0657ce3964f6_16 e :=
  met_iff check_0657ce3964f6_16 e
example : tests check_0657ce3964f6_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十六条（节选）　市、县（市、区）人民政府及有关部门，应当加强对执法人员的管理和培训，
加强工作力度核对
-/
def check_649e66a8f6c7_16 : Rule := ⟨"市、县（市、区）人民政府及有关部门，", .strengthen, "加强", "对执法人员的管理和培训"⟩
theorem rule_649e66a8f6c7_16 (e : Evidence) :
    review check_649e66a8f6c7_16 e = .met ↔ fulfilled check_649e66a8f6c7_16 e :=
  met_iff check_649e66a8f6c7_16 e
example : tests check_649e66a8f6c7_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
