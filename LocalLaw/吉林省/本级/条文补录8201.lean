import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十九条（节选）　提质询案的代表对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_d63fdf5fb53d_59 : Rule :=
  ⟨"提质询案的代表对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_d63fdf5fb53d_59 (e : Evidence) :
    review check_d63fdf5fb53d_59 e = present check_d63fdf5fb53d_59.mode ↔ matched check_d63fdf5fb53d_59 e :=
  present_iff check_d63fdf5fb53d_59 e
example : tests check_d63fdf5fb53d_59 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十七条（节选）　提出质询案的常务委员会组成人员的过半数对答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_8c311be551e7_57 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对答复不满意", .condition, .option, "提出要求"⟩
theorem rule_8c311be551e7_57 (e : Evidence) :
    review check_8c311be551e7_57 e = present check_8c311be551e7_57.mode ↔ matched check_8c311be551e7_57 e :=
  present_iff check_8c311be551e7_57 e
example : tests check_8c311be551e7_57 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十一条（节选）　新建、改建、扩建水利工程需要建设或者改造水文测站和水文监测设施的，应当与主体工程同时设计、同时施工、同时投入使用，
条件与行为同案核对
-/
def check_fdf66984b7a3_11 : Rule :=
  ⟨"新建、改建、扩建水利工程需要建设或者改造水文测站和水文监测设施", .condition, .duty, "与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_fdf66984b7a3_11 (e : Evidence) :
    review check_fdf66984b7a3_11 e = present check_fdf66984b7a3_11.mode ↔ matched check_fdf66984b7a3_11 e :=
  present_iff check_fdf66984b7a3_11 e
example : tests check_fdf66984b7a3_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十九条（节选）　非电力设施建设单位因建设需要，确需对已规划的电力设施用地、架空电力线路走廊和电力线缆通道的位置等进行调整的，应当征求电力企业、其他电力设施所有人或者管理人意见，
条件与行为同案核对
-/
def check_d70b7ebaa6e2_39 : Rule :=
  ⟨"非电力设施建设单位因建设需要，确需对已规划的电力设施用地、架空电力线路走廊和电力线缆通道的位置等进行调整", .condition, .duty, "征求电力企业、其他电力设施所有人或者管理人意见"⟩
theorem rule_d70b7ebaa6e2_39 (e : Evidence) :
    review check_d70b7ebaa6e2_39 e = present check_d70b7ebaa6e2_39.mode ↔ matched check_d70b7ebaa6e2_39 e :=
  present_iff check_d70b7ebaa6e2_39 e
example : tests check_d70b7ebaa6e2_39 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十三条（节选）　确因科学研究需要进入自然保护区核心区从事科学研究观测、调查活动的，必须事先向自然保护区管理机构提交申请和活动计划，
条件与行为同案核对
-/
def check_28637dc7c46c_13 : Rule :=
  ⟨"确因科学研究需要进入自然保护区核心区从事科学研究观测、调查活动", .condition, .duty, "事先向自然保护区管理机构提交申请和活动计划"⟩
theorem rule_28637dc7c46c_13 (e : Evidence) :
    review check_28637dc7c46c_13 e = present check_28637dc7c46c_13.mode ↔ matched check_28637dc7c46c_13 e :=
  present_iff check_28637dc7c46c_13 e
example : tests check_28637dc7c46c_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
