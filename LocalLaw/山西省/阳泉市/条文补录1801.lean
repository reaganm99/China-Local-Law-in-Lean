import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十七条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_88a1a68cbcbc_27 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_88a1a68cbcbc_27 (e : Evidence) :
    review check_88a1a68cbcbc_27 e = .missing ↔ gap check_88a1a68cbcbc_27 e :=
  gap_iff check_88a1a68cbcbc_27 e
example : tests check_88a1a68cbcbc_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第十九条（节选）　市、县（区）规划和自然资源行政主管部门应当根据有关规定，遵循管道、线路、交通安全的原则和树木正常生长的自然规律，
依明示要求办理
-/
def check_6b9dbf899700_19 : Rule := ⟨"市、县（区）规划和自然资源行政主管部门", .instruction, "根据有关规定", "遵循管道、线路、交通安全的原则和树木正常生长的自然规律"⟩
theorem rule_6b9dbf899700_19 (e : Evidence) :
    review check_6b9dbf899700_19 e = .missing ↔ gap check_6b9dbf899700_19 e :=
  gap_iff check_6b9dbf899700_19 e
example : tests check_6b9dbf899700_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十二条（节选）　向大气排放持久性有机污染物的企业事业单位和其他生产经营者，应当按照有关规定，采取有利于减少持久性有机污染物排放的技术方法和工艺，
依明示要求办理
-/
def check_e7df511470a1_32 : Rule := ⟨"向大气排放持久性有机污染物的企业事业单位和其他生产经营者，", .instruction, "按照有关规定", "采取有利于减少持久性有机污染物排放的技术方法和工艺"⟩
theorem rule_e7df511470a1_32 (e : Evidence) :
    review check_e7df511470a1_32 e = .missing ↔ gap check_e7df511470a1_32 e :=
  gap_iff check_e7df511470a1_32 e
example : tests check_e7df511470a1_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十三条（节选）　加油加气站、储油储气库和油罐车、气罐车等，应当按照有关规定，安装油气回收装置并保持正常使用。
依明示要求办理
-/
def check_e7df511470a1_33 : Rule := ⟨"加油加气站、储油储气库和油罐车、气罐车等，", .instruction, "按照有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_e7df511470a1_33 (e : Evidence) :
    review check_e7df511470a1_33 e = .missing ↔ gap check_e7df511470a1_33 e :=
  gap_iff check_e7df511470a1_33 e
example : tests check_e7df511470a1_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第二十一条（节选）　市、县（区）人民政府农业农村、市场监督管理等部门应当按照各自职责，建立健全违法行为投诉举报处理机制，
依明示要求办理
-/
def check_ae9c86965c4f_21 : Rule := ⟨"市、县（区）人民政府农业农村、市场监督管理等部门", .instruction, "按照各自职责", "建立健全违法行为投诉举报处理机制"⟩
theorem rule_ae9c86965c4f_21 (e : Evidence) :
    review check_ae9c86965c4f_21 e = .missing ↔ gap check_ae9c86965c4f_21 e :=
  gap_iff check_ae9c86965c4f_21 e
example : tests check_ae9c86965c4f_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第十二条（节选）　工会、共青团、妇联等团体应当结合自身特点，组织开展对职工、青少年、妇女等特定群体的健康教育和健康促进活动。
结合特定情况办理
-/
def check_3ae52e018cc5_12 : Rule := ⟨"工会、共青团、妇联等团体", .consider, "结合自身特点", "组织开展对职工、青少年、妇女等特定群体的健康教育和健康促进活动"⟩
theorem rule_3ae52e018cc5_12 (e : Evidence) :
    review check_3ae52e018cc5_12 e = .missing ↔ gap check_3ae52e018cc5_12 e :=
  gap_iff check_3ae52e018cc5_12 e
example : tests check_3ae52e018cc5_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第十一条（节选）　市、县（区）人民政府应当根据红色文化资源保护的需求，合理划定保护范围。
根据实际情况办理
-/
def check_c71f2b232db9_11 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据红色文化资源保护的需求", "合理划定保护范围"⟩
theorem rule_c71f2b232db9_11 (e : Evidence) :
    review check_c71f2b232db9_11 e = .missing ↔ gap check_c71f2b232db9_11 e :=
  gap_iff check_c71f2b232db9_11 e
example : tests check_c71f2b232db9_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第二十六条（节选）　市、县人民政府价格行政主管部门应当依据供热社会平均成本和市场供求状况、国民经济与社会发展要求以及社会承受能力，开展价格、成本调查，
根据实际情况办理
-/
def check_574e8e95fe28_26 : Rule := ⟨"市、县人民政府价格行政主管部门", .circumstance, "依据供热社会平均成本和市场供求状况、国民经济与社会发展要求以及社会承受能力", "开展价格、成本调查"⟩
theorem rule_574e8e95fe28_26 (e : Evidence) :
    review check_574e8e95fe28_26 e = .missing ↔ gap check_574e8e95fe28_26 e :=
  gap_iff check_574e8e95fe28_26 e
example : tests check_574e8e95fe28_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十一条（节选）　市、县（区）人民政府文化和旅游主管部门应当根据非物质文化遗产代表性项目传承发展情况，组织制定保护规划，
根据实际情况办理
-/
def check_3fc70492ab2d_11 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", .circumstance, "根据非物质文化遗产代表性项目传承发展情况", "组织制定保护规划"⟩
theorem rule_3fc70492ab2d_11 (e : Evidence) :
    review check_3fc70492ab2d_11 e = .missing ↔ gap check_3fc70492ab2d_11 e :=
  gap_iff check_3fc70492ab2d_11 e
example : tests check_3fc70492ab2d_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第十七条（节选）　市、县（区）人民政府应当根据非物质文化遗产保护的需要，建立和完善具有传承、体验、教育、培训、旅游等功能的非物质文化遗产传承体验设施，
根据实际情况办理
-/
def check_3fc70492ab2d_17 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据非物质文化遗产保护的需要", "建立和完善具有传承、体验、教育、培训、旅游等功能的非物质文化遗产传承体验设施"⟩
theorem rule_3fc70492ab2d_17 (e : Evidence) :
    review check_3fc70492ab2d_17 e = .missing ↔ gap check_3fc70492ab2d_17 e :=
  gap_iff check_3fc70492ab2d_17 e
example : tests check_3fc70492ab2d_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
