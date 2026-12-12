import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十九条（节选）　没有明确土地使用权人的，由旗县级以上人民政府依法确定。
决定审批主体
-/
def check_8070c128766c_19 : Rule := ⟨"没有明确土地使用权人的，", "旗县级以上人民政府", .decide, "确定", true, false⟩
theorem rule_8070c128766c_19 (e : Evidence) :
    review check_8070c128766c_19 e = .missing ↔ gap check_8070c128766c_19 e :=
  gap_iff check_8070c128766c_19 e
example : tests check_8070c128766c_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十一条（节选）　协商不成的，由上级气象主管机构商有关人民政府确定。
决定审批主体
-/
def check_7472505594c4_21 : Rule := ⟨"协商不成的，", "上级气象主管机构商有关人民政府", .decide, "确定", false, false⟩
theorem rule_7472505594c4_21 (e : Evidence) :
    review check_7472505594c4_21 e = .missing ↔ gap check_7472505594c4_21 e :=
  gap_iff check_7472505594c4_21 e
example : tests check_7472505594c4_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第十三条（节选）　代表建议、批评和意见的收集、登记、批办等项工作，在自治区人民代表大会会议期间，由大会有关工作机构负责。
办理管理主体
-/
def check_9fc243516b90_13 : Rule := ⟨"代表建议、批评和意见的收集、登记、批办等项工作，在自治区人民代表大会会议期间，", "大会有关工作机构", .administer, "负责", false, false⟩
theorem rule_9fc243516b90_13 (e : Evidence) :
    review check_9fc243516b90_13 e = .missing ↔ gap check_9fc243516b90_13 e :=
  gap_iff check_9fc243516b90_13 e
example : tests check_9fc243516b90_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十一条（节选）　大会会议期间代表提出议案的截止时间由大会主席团决定。
决定审批主体
-/
def check_6e1a6b7767d7_11 : Rule := ⟨"大会会议期间代表提出议案的截止时间", "大会主席团", .decide, "决定", false, false⟩
theorem rule_6e1a6b7767d7_11 (e : Evidence) :
    review check_6e1a6b7767d7_11 e = .missing ↔ gap check_6e1a6b7767d7_11 e :=
  gap_iff check_6e1a6b7767d7_11 e
example : tests check_6e1a6b7767d7_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_da16ed88b4cb_8 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_da16ed88b4cb_8 (e : Evidence) :
    review check_da16ed88b4cb_8 e = .missing ↔ gap check_da16ed88b4cb_8 e :=
  gap_iff check_da16ed88b4cb_8 e
example : tests check_da16ed88b4cb_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十七条（节选）　自治区人民代表大会通过的地方性法规，由大会主席团发布公告予以公布。
公告发布主体
-/
def check_da16ed88b4cb_27 : Rule := ⟨"自治区人民代表大会通过的地方性法规，", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_da16ed88b4cb_27 (e : Evidence) :
    review check_da16ed88b4cb_27 e = .missing ↔ gap check_da16ed88b4cb_27 e :=
  gap_iff check_da16ed88b4cb_27 e
example : tests check_da16ed88b4cb_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十九条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_da16ed88b4cb_49 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_da16ed88b4cb_49 (e : Evidence) :
    review check_da16ed88b4cb_49 e = .missing ↔ gap check_da16ed88b4cb_49 e :=
  gap_iff check_da16ed88b4cb_49 e
example : tests check_da16ed88b4cb_49 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十三条（节选）　常务委员会会议审查报请批准的地方性法规、自治条例和单行条例时，报请机关负责人在全体会议上作说明，由常务委员会分组会议审查。
决定审批主体
-/
def check_da16ed88b4cb_53 : Rule := ⟨"常务委员会会议审查报请批准的地方性法规、自治条例和单行条例时，报请机关负责人在全体会议上作说明，", "常务委员会分组会议", .decide, "审查", false, false⟩
theorem rule_da16ed88b4cb_53 (e : Evidence) :
    review check_da16ed88b4cb_53 e = .missing ↔ gap check_da16ed88b4cb_53 e :=
  gap_iff check_da16ed88b4cb_53 e
example : tests check_da16ed88b4cb_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十八条（节选）　有关决议草案由常务委员会主任会议决定提请常务委员会全体会议表决；
决定审批主体
-/
def check_da16ed88b4cb_58 : Rule := ⟨"有关决议草案", "常务委员会主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_da16ed88b4cb_58 (e : Evidence) :
    review check_da16ed88b4cb_58 e = .missing ↔ gap check_da16ed88b4cb_58 e :=
  gap_iff check_da16ed88b4cb_58 e
example : tests check_da16ed88b4cb_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第五条（节选）　决定代理检察长，由自治区人民检察院报最高人民检察院和全国人民代表大会常务委员会备案。
办理管理主体
-/
def check_297a9f0ac344_5 : Rule := ⟨"决定代理检察长，", "自治区人民检察院报最高人民检察院和全国人民代表大会常务委员会", .administer, "备案", false, false⟩
theorem rule_297a9f0ac344_5 (e : Evidence) :
    review check_297a9f0ac344_5 e = .missing ↔ gap check_297a9f0ac344_5 e :=
  gap_iff check_297a9f0ac344_5 e
example : tests check_297a9f0ac344_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十条（节选）　对自治区人民代表大会常务委员会任命的盟工作委员会副主任、委员，由盟工作委员会组织进行宪法宣誓。
组织实施主体
-/
def check_74bbc57e69f8_10 : Rule := ⟨"对自治区人民代表大会常务委员会任命的盟工作委员会副主任、委员，", "盟工作委员会", .organize, "组织进行宪法宣誓", false, false⟩
theorem rule_74bbc57e69f8_10 (e : Evidence) :
    review check_74bbc57e69f8_10 e = .missing ↔ gap check_74bbc57e69f8_10 e :=
  gap_iff check_74bbc57e69f8_10 e
example : tests check_74bbc57e69f8_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第五条（节选）　常务委员会会议召开的日期由主任会议决定。
决定审批主体
-/
def check_b034799a37f9_5 : Rule := ⟨"常务委员会会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_b034799a37f9_5 (e : Evidence) :
    review check_b034799a37f9_5 e = .missing ↔ gap check_b034799a37f9_5 e :=
  gap_iff check_b034799a37f9_5 e
example : tests check_b034799a37f9_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十二条（节选）　常务委员会组成人员在会议上提出的重大问题，经主任会议决定，由常务委员会办公厅交有关部门办理，
办理管理主体
-/
def check_b034799a37f9_12 : Rule := ⟨"常务委员会组成人员在会议上提出的重大问题，经主任会议决定，", "常务委员会办公厅交有关部门", .administer, "办理", false, false⟩
theorem rule_b034799a37f9_12 (e : Evidence) :
    review check_b034799a37f9_12 e = .missing ↔ gap check_b034799a37f9_12 e :=
  gap_iff check_b034799a37f9_12 e
example : tests check_b034799a37f9_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第二十八条（节选）　常务委员会组成人员在常务委员会会议上对各方面工作提出的建议、批评和意见，由常务委员会办公厅交有关部门办理，
办理管理主体
-/
def check_b034799a37f9_28 : Rule := ⟨"常务委员会组成人员在常务委员会会议上对各方面工作提出的建议、批评和意见，", "常务委员会办公厅交有关部门", .administer, "办理", false, false⟩
theorem rule_b034799a37f9_28 (e : Evidence) :
    review check_b034799a37f9_28 e = .missing ↔ gap check_b034799a37f9_28 e :=
  gap_iff check_b034799a37f9_28 e
example : tests check_b034799a37f9_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五条（节选）　会议召开日期由自治区人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_f3c0ede61e6b_5 : Rule := ⟨"会议召开日期", "自治区人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_f3c0ede61e6b_5 (e : Evidence) :
    review check_f3c0ede61e6b_5 e = .missing ↔ gap check_f3c0ede61e6b_5 e :=
  gap_iff check_f3c0ede61e6b_5 e
example : tests check_f3c0ede61e6b_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十一条（节选）　大会全体会议通过的议案，由有关机关实施。
组织实施主体
-/
def check_f3c0ede61e6b_31 : Rule := ⟨"大会全体会议通过的议案，", "有关机关", .organize, "实施", false, false⟩
theorem rule_f3c0ede61e6b_31 (e : Evidence) :
    review check_f3c0ede61e6b_31 e = .missing ↔ gap check_f3c0ede61e6b_31 e :=
  gap_iff check_f3c0ede61e6b_31 e
example : tests check_f3c0ede61e6b_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第三十九条（节选）　各项决议草案，经主席团讨论，由各代表团审议。
决定审批主体
-/
def check_f3c0ede61e6b_39 : Rule := ⟨"各项决议草案，经主席团讨论，", "各代表团", .decide, "审议", false, false⟩
theorem rule_f3c0ede61e6b_39 (e : Evidence) :
    review check_f3c0ede61e6b_39 e = .missing ↔ gap check_f3c0ede61e6b_39 e :=
  gap_iff check_f3c0ede61e6b_39 e
example : tests check_f3c0ede61e6b_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十八条（节选）　选举办法由本级人民代表大会决定。
决定审批主体
-/
def check_f3c0ede61e6b_48 : Rule := ⟨"选举办法", "本级人民代表大会", .decide, "决定", false, false⟩
theorem rule_f3c0ede61e6b_48 (e : Evidence) :
    review check_f3c0ede61e6b_48 e = .missing ↔ gap check_f3c0ede61e6b_48 e :=
  gap_iff check_f3c0ede61e6b_48 e
example : tests check_f3c0ede61e6b_48 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第八条（节选）　尚未建立工会的企业，由上级工会指导职工推举的代表与企业开展工资集体协商。
办理管理主体
-/
def check_4a1dbb6d9782_8 : Rule := ⟨"尚未建立工会的企业，", "上级工会", .administer, "指导职工推举的代表与企业开展工资集体协商", false, false⟩
theorem rule_4a1dbb6d9782_8 (e : Evidence) :
    review check_4a1dbb6d9782_8 e = .missing ↔ gap check_4a1dbb6d9782_8 e :=
  gap_iff check_4a1dbb6d9782_8 e
example : tests check_4a1dbb6d9782_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第二十五条（节选）　区域性、行业性集体协商的职工方协商代表，由区域、行业工会组织职工民主推选并公示后产生，
组织实施主体
-/
def check_71cb23cbecdd_25 : Rule := ⟨"区域性、行业性集体协商的职工方协商代表，", "区域、行业工会", .organize, "组织职工民主推选并公示后产生", false, false⟩
theorem rule_71cb23cbecdd_25 (e : Evidence) :
    review check_71cb23cbecdd_25 e = .missing ↔ gap check_71cb23cbecdd_25 e :=
  gap_iff check_71cb23cbecdd_25 e
example : tests check_71cb23cbecdd_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十四条（节选）　人工费用占工程款的比例由自治区相关行业工程建设主管部门确定。
决定审批主体
-/
def check_fc13c1e6f29c_14 : Rule := ⟨"人工费用占工程款的比例", "自治区相关行业工程建设主管部门", .decide, "确定", false, false⟩
theorem rule_fc13c1e6f29c_14 (e : Evidence) :
    review check_fc13c1e6f29c_14 e = .missing ↔ gap check_fc13c1e6f29c_14 e :=
  gap_iff check_fc13c1e6f29c_14 e
example : tests check_fc13c1e6f29c_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十四条（节选）　学校体育设施开放期间的物耗费用，由旗县级以上人民政府承担，
办理管理主体
-/
def check_1ed447b22618_34 : Rule := ⟨"学校体育设施开放期间的物耗费用，", "旗县级以上人民政府", .administer, "承担", false, false⟩
theorem rule_1ed447b22618_34 (e : Evidence) :
    review check_1ed447b22618_34 e = .missing ↔ gap check_1ed447b22618_34 e :=
  gap_iff check_1ed447b22618_34 e
example : tests check_1ed447b22618_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十五条（节选）　利用体育彩票公益金配建的全民健身设施，由受赠单位负责日常管理和维护，
办理管理主体
-/
def check_1ed447b22618_35 : Rule := ⟨"利用体育彩票公益金配建的全民健身设施，", "受赠单位", .administer, "负责日常管理和维护", false, false⟩
theorem rule_1ed447b22618_35 (e : Evidence) :
    review check_1ed447b22618_35 e = .missing ↔ gap check_1ed447b22618_35 e :=
  gap_iff check_1ed447b22618_35 e
example : tests check_1ed447b22618_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十七条（节选）　具体办法由自治区人民政府制定。
制定编制主体
-/
def check_39abc3102604_27 : Rule := ⟨"具体办法", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_39abc3102604_27 (e : Evidence) :
    review check_39abc3102604_27 e = .missing ↔ gap check_39abc3102604_27 e :=
  gap_iff check_39abc3102604_27 e
example : tests check_39abc3102604_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十五条（节选）　具体认定办法由自治区人民政府农牧主管部门制定。
制定编制主体
-/
def check_f5708e579131_15 : Rule := ⟨"具体认定办法", "自治区人民政府农牧主管部门", .prepare, "制定", false, false⟩
theorem rule_f5708e579131_15 (e : Evidence) :
    review check_f5708e579131_15 e = .missing ↔ gap check_f5708e579131_15 e :=
  gap_iff check_f5708e579131_15 e
example : tests check_f5708e579131_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十三条（节选）　从事主要农作物杂交种子及其亲本种子生产经营的，以及符合国务院农业农村主管部门规定条件的实行选育生产经营相结合的农作物种子企业的种子生产经营许可证，由自治区人民政府农牧主管部门核发。
办理管理主体
-/
def check_f5708e579131_23 : Rule := ⟨"从事主要农作物杂交种子及其亲本种子生产经营的，以及符合国务院农业农村主管部门规定条件的实行选育生产经营相结合的农作物种子企业的种子生产经营许可证，", "自治区人民政府农牧主管部门", .administer, "核发", false, false⟩
theorem rule_f5708e579131_23 (e : Evidence) :
    review check_f5708e579131_23 e = .missing ↔ gap check_f5708e579131_23 e :=
  gap_iff check_f5708e579131_23 e
example : tests check_f5708e579131_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第十一条（节选）　乡道规划和村道规划由旗县级人民政府交通运输主管部门协助苏木乡镇人民政府编制，
制定编制主体
-/
def check_96b796410faf_11 : Rule := ⟨"乡道规划和村道规划", "旗县级人民政府交通运输主管部门协助苏木乡镇人民政府", .prepare, "编制", false, false⟩
theorem rule_96b796410faf_11 (e : Evidence) :
    review check_96b796410faf_11 e = .missing ↔ gap check_96b796410faf_11 e :=
  gap_iff check_96b796410faf_11 e
example : tests check_96b796410faf_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十二条（节选）　重要农村牧区公路建设项目施工图设计文件由盟行政公署、设区的市人民政府交通运输主管部门批准，
决定审批主体
-/
def check_96b796410faf_22 : Rule := ⟨"重要农村牧区公路建设项目施工图设计文件", "盟行政公署、设区的市人民政府交通运输主管部门", .decide, "批准", false, false⟩
theorem rule_96b796410faf_22 (e : Evidence) :
    review check_96b796410faf_22 e = .missing ↔ gap check_96b796410faf_22 e :=
  gap_iff check_96b796410faf_22 e
example : tests check_96b796410faf_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十三条（节选）　县道的养护由旗县级人民政府交通运输主管部门组织实施。
组织实施主体
-/
def check_96b796410faf_43 : Rule := ⟨"县道的养护", "旗县级人民政府交通运输主管部门", .organize, "组织实施", false, false⟩
theorem rule_96b796410faf_43 (e : Evidence) :
    review check_96b796410faf_43 e = .missing ↔ gap check_96b796410faf_43 e :=
  gap_iff check_96b796410faf_43 e
example : tests check_96b796410faf_43 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第四十五条（节选）　农牧业机械事故处理办法由自治区人民政府制定。
制定编制主体
-/
def check_f030eb92fbd2_45 : Rule := ⟨"农牧业机械事故处理办法", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_f030eb92fbd2_45 (e : Evidence) :
    review check_f030eb92fbd2_45 e = .missing ↔ gap check_f030eb92fbd2_45 e :=
  gap_iff check_f030eb92fbd2_45 e
example : tests check_f030eb92fbd2_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第十条（节选）　对不具有合法经营资格的用人单位的劳动保障监察，由违法行为发生地的旗县级劳动保障行政部门实施。
组织实施主体
-/
def check_84d842b52e57_10 : Rule := ⟨"对不具有合法经营资格的用人单位的劳动保障监察，", "违法行为发生地的旗县级劳动保障行政部门", .organize, "实施", false, false⟩
theorem rule_84d842b52e57_10 (e : Evidence) :
    review check_84d842b52e57_10 e = .missing ↔ gap check_84d842b52e57_10 e :=
  gap_iff check_84d842b52e57_10 e
example : tests check_84d842b52e57_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第十一条（节选）　同一行政区域内两个以上制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
办理管理主体
-/
def check_db7642a8880c_11 : Rule := ⟨"同一行政区域内两个以上制定机关联合制定的规范性文件，", "牵头制定机关", .administer, "负责报送备案", false, false⟩
theorem rule_db7642a8880c_11 (e : Evidence) :
    review check_db7642a8880c_11 e = .missing ↔ gap check_db7642a8880c_11 e :=
  gap_iff check_db7642a8880c_11 e
example : tests check_db7642a8880c_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十四条（节选）　自治区人民代表大会代表的具体名额，依法由全国人民代表大会常务委员会确定。
决定审批主体
-/
def check_7af522fa468a_14 : Rule := ⟨"自治区人民代表大会代表的具体名额，依法", "全国人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_7af522fa468a_14 (e : Evidence) :
    review check_7af522fa468a_14 e = .missing ↔ gap check_7af522fa468a_14 e :=
  gap_iff check_7af522fa468a_14 e
example : tests check_7af522fa468a_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十三条（节选）　已建成使用的居民住宅区内电梯、水泵、变压器等共用设施设备由专业运营单位负责维护管理，
办理管理主体
-/
def check_66d365ca3cf3_23 : Rule := ⟨"已建成使用的居民住宅区内电梯、水泵、变压器等共用设施设备", "专业运营单位", .administer, "负责维护管理", false, false⟩
theorem rule_66d365ca3cf3_23 (e : Evidence) :
    review check_66d365ca3cf3_23 e = .missing ↔ gap check_66d365ca3cf3_23 e :=
  gap_iff check_66d365ca3cf3_23 e
example : tests check_66d365ca3cf3_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第十八条（节选）　尾矿库污染防治和安全运营主体责任由运营、管理单位承担；
办理管理主体
-/
def check_9e57b1f6a8cd_18 : Rule := ⟨"尾矿库污染防治和安全运营主体责任", "运营、管理单位", .administer, "承担", false, false⟩
theorem rule_9e57b1f6a8cd_18 (e : Evidence) :
    review check_9e57b1f6a8cd_18 e = .missing ↔ gap check_9e57b1f6a8cd_18 e :=
  gap_iff check_9e57b1f6a8cd_18 e
example : tests check_9e57b1f6a8cd_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十四条（节选）　没有业主委员会、物业服务企业和单位的居住区，由居民委员会（社区）、物业管理委员会负责；
办理管理主体
-/
def check_e14b1fca1121_24 : Rule := ⟨"没有业主委员会、物业服务企业和单位的居住区，", "居民委员会（社区）、物业管理委员会", .administer, "负责", false, false⟩
theorem rule_e14b1fca1121_24 (e : Evidence) :
    review check_e14b1fca1121_24 e = .missing ↔ gap check_e14b1fca1121_24 e :=
  gap_iff check_e14b1fca1121_24 e
example : tests check_e14b1fca1121_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第十六条（节选）　其他城市的总体规划，由城市人民政府报自治区人民政府审批。
决定审批主体
-/
def check_cb61adabdd67_16 : Rule := ⟨"其他城市的总体规划，", "城市人民政府报自治区人民政府", .decide, "审批", false, false⟩
theorem rule_cb61adabdd67_16 (e : Evidence) :
    review check_cb61adabdd67_16 e = .missing ↔ gap check_cb61adabdd67_16 e :=
  gap_iff check_cb61adabdd67_16 e
example : tests check_cb61adabdd67_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四十一条（节选）　在苏木乡、嘎查村庄规划区内使用原有宅基地进行农牧民住宅建设的规划管理办法，由自治区人民政府制定。
制定编制主体
-/
def check_cb61adabdd67_41 : Rule := ⟨"在苏木乡、嘎查村庄规划区内使用原有宅基地进行农牧民住宅建设的规划管理办法，", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_cb61adabdd67_41 (e : Evidence) :
    review check_cb61adabdd67_41 e = .missing ↔ gap check_cb61adabdd67_41 e :=
  gap_iff check_cb61adabdd67_41 e
example : tests check_cb61adabdd67_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三十五条（节选）　热用户交纳基本热费的具体标准由盟行政公署、设区的市人民政府制定。
制定编制主体
-/
def check_bf8296c44935_35 : Rule := ⟨"热用户交纳基本热费的具体标准", "盟行政公署、设区的市人民政府", .prepare, "制定", false, false⟩
theorem rule_bf8296c44935_35 (e : Evidence) :
    review check_bf8296c44935_35 e = .missing ↔ gap check_bf8296c44935_35 e :=
  gap_iff check_bf8296c44935_35 e
example : tests check_bf8296c44935_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第十九条（节选）　寺观教堂及其他固定宗教活动处所的区分标准由自治区人民政府宗教事务部门另行制定，
制定编制主体
-/
def check_2e018201071f_19 : Rule := ⟨"寺观教堂及其他固定宗教活动处所的区分标准", "自治区人民政府宗教事务部门", .prepare, "制定", false, true⟩
theorem rule_2e018201071f_19 (e : Evidence) :
    review check_2e018201071f_19 e = .missing ↔ gap check_2e018201071f_19 e :=
  gap_iff check_2e018201071f_19 e
example : tests check_2e018201071f_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十一条（节选）　符合国家规定的语言文字测试机构，负责组织实施普通话水平测试和汉字应用水平等级测试，等级证书由自治区人民政府语言文字工作部门颁发。
办理管理主体
-/
def check_8b478eeaee30_21 : Rule := ⟨"符合国家规定的语言文字测试机构，负责组织实施普通话水平测试和汉字应用水平等级测试，等级证书", "自治区人民政府语言文字工作部门", .administer, "颁发", false, false⟩
theorem rule_8b478eeaee30_21 (e : Evidence) :
    review check_8b478eeaee30_21 e = .missing ↔ gap check_8b478eeaee30_21 e :=
  gap_iff check_8b478eeaee30_21 e
example : tests check_8b478eeaee30_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十条（节选）　自治区国土空间规划由自治区人民政府组织编制，
组织实施主体
-/
def check_6e04ed47fe64_10 : Rule := ⟨"自治区国土空间规划", "自治区人民政府", .organize, "组织编制", false, false⟩
theorem rule_6e04ed47fe64_10 (e : Evidence) :
    review check_6e04ed47fe64_10 e = .missing ↔ gap check_6e04ed47fe64_10 e :=
  gap_iff check_6e04ed47fe64_10 e
example : tests check_6e04ed47fe64_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十六条（节选）　不占用永久基本农田的，根据国务院授权，由自治区人民政府批准。
决定审批主体
-/
def check_6e04ed47fe64_26 : Rule := ⟨"不占用永久基本农田的，根据国务院授权，", "自治区人民政府", .decide, "批准", false, false⟩
theorem rule_6e04ed47fe64_26 (e : Evidence) :
    review check_6e04ed47fe64_26 e = .missing ↔ gap check_6e04ed47fe64_26 e :=
  gap_iff check_6e04ed47fe64_26 e
example : tests check_6e04ed47fe64_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第十一条（节选）　教师的继续教育工作由教育行政部门负责组织实施。
办理管理主体
-/
def check_ffca3d5b83f3_11 : Rule := ⟨"教师的继续教育工作", "教育行政部门", .administer, "负责组织实施", false, false⟩
theorem rule_ffca3d5b83f3_11 (e : Evidence) :
    review check_ffca3d5b83f3_11 e = .missing ↔ gap check_ffca3d5b83f3_11 e :=
  gap_iff check_ffca3d5b83f3_11 e
example : tests check_ffca3d5b83f3_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二十八条（节选）　具体选举形式由嘎查村民选举委员会确定。
决定审批主体
-/
def check_701d4899eb57_28 : Rule := ⟨"具体选举形式", "嘎查村民选举委员会", .decide, "确定", false, false⟩
theorem rule_701d4899eb57_28 (e : Evidence) :
    review check_701d4899eb57_28 e = .missing ↔ gap check_701d4899eb57_28 e :=
  gap_iff check_701d4899eb57_28 e
example : tests check_701d4899eb57_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第三十四条（节选）　嘎查村民委员会选举结果由嘎查村民选举委员会报苏木、乡、民族乡、镇人民政府备案。
办理管理主体
-/
def check_701d4899eb57_34 : Rule := ⟨"嘎查村民委员会选举结果", "嘎查村民选举委员会报苏木、乡、民族乡、镇人民政府", .administer, "备案", false, false⟩
theorem rule_701d4899eb57_34 (e : Evidence) :
    review check_701d4899eb57_34 e = .missing ↔ gap check_701d4899eb57_34 e :=
  gap_iff check_701d4899eb57_34 e
example : tests check_701d4899eb57_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十四条（节选）　表决结果由嘎查村民委员会报苏木、乡、民族乡、镇人民政府备案。
办理管理主体
-/
def check_701d4899eb57_44 : Rule := ⟨"表决结果", "嘎查村民委员会报苏木、乡、民族乡、镇人民政府", .administer, "备案", false, false⟩
theorem rule_701d4899eb57_44 (e : Evidence) :
    review check_701d4899eb57_44 e = .missing ↔ gap check_701d4899eb57_44 e :=
  gap_iff check_701d4899eb57_44 e
example : tests check_701d4899eb57_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第六十二条（节选）　嘎查村民委员会不依照法律、法规的规定履行法定义务的，由苏木、乡、民族乡、镇人民政府责令改正。
责令改正主体
-/
def check_701d4899eb57_62 : Rule := ⟨"嘎查村民委员会不依照法律、法规的规定履行法定义务的，", "苏木、乡、民族乡、镇人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_701d4899eb57_62 (e : Evidence) :
    review check_701d4899eb57_62 e = .missing ↔ gap check_701d4899eb57_62 e :=
  gap_iff check_701d4899eb57_62 e
example : tests check_701d4899eb57_62 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十三条（节选）　灌木林的采伐管理办法由自治区人民政府林业和草原主管部门制定。
制定编制主体
-/
def check_b5fc6387a56f_43 : Rule := ⟨"灌木林的采伐管理办法", "自治区人民政府林业和草原主管部门", .prepare, "制定", false, false⟩
theorem rule_b5fc6387a56f_43 (e : Evidence) :
    review check_b5fc6387a56f_43 e = .missing ↔ gap check_b5fc6387a56f_43 e :=
  gap_iff check_b5fc6387a56f_43 e
example : tests check_b5fc6387a56f_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第七条（节选）　全区重点河流、湖泊、水库的防洪规划编制的期限由自治区水行政主管部门确定。
决定审批主体
-/
def check_0f110ce352aa_7 : Rule := ⟨"全区重点河流、湖泊、水库的防洪规划编制的期限", "自治区水行政主管部门", .decide, "确定", false, false⟩
theorem rule_0f110ce352aa_7 (e : Evidence) :
    review check_0f110ce352aa_7 e = .missing ↔ gap check_0f110ce352aa_7 e :=
  gap_iff check_0f110ce352aa_7 e
example : tests check_0f110ce352aa_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十五条（节选）　黄河、辽河、嫩江内蒙古段干流，在上级有关部门的统一领导下，由自治区水行政主管部门依法实施管理；
组织实施主体
-/
def check_0f110ce352aa_15 : Rule := ⟨"黄河、辽河、嫩江内蒙古段干流，在上级有关部门的统一领导下，", "自治区水行政主管部门", .organize, "实施管理", true, false⟩
theorem rule_0f110ce352aa_15 (e : Evidence) :
    review check_0f110ce352aa_15 e = .missing ↔ gap check_0f110ce352aa_15 e :=
  gap_iff check_0f110ce352aa_15 e
example : tests check_0f110ce352aa_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十七条（节选）　其他水库及水利枢纽的防御洪水方案，按照分级管理权限由旗县级以上防汛指挥机构制定，
制定编制主体
-/
def check_0f110ce352aa_27 : Rule := ⟨"其他水库及水利枢纽的防御洪水方案，按照分级管理权限", "旗县级以上防汛指挥机构", .prepare, "制定", false, false⟩
theorem rule_0f110ce352aa_27 (e : Evidence) :
    review check_0f110ce352aa_27 e = .missing ↔ gap check_0f110ce352aa_27 e :=
  gap_iff check_0f110ce352aa_27 e
example : tests check_0f110ce352aa_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十四条（节选）　逾期不清除的，由防汛指挥机构组织有关部门强行清除，
组织实施主体
-/
def check_0f110ce352aa_34 : Rule := ⟨"逾期不清除的，", "防汛指挥机构", .organize, "组织有关部门强行清除", false, false⟩
theorem rule_0f110ce352aa_34 (e : Evidence) :
    review check_0f110ce352aa_34 e = .missing ↔ gap check_0f110ce352aa_34 e :=
  gap_iff check_0f110ce352aa_34 e
example : tests check_0f110ce352aa_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十五条（节选）　征兵体格检查由征集地的旗县级以上人民政府征兵办公室统一组织，
组织实施主体
-/
def check_d6f02c8458f9_15 : Rule := ⟨"征兵体格检查", "征集地的旗县级以上人民政府征兵办公室", .organize, "统一组织", false, false⟩
theorem rule_d6f02c8458f9_15 (e : Evidence) :
    review check_d6f02c8458f9_15 e = .missing ↔ gap check_d6f02c8458f9_15 e :=
  gap_iff check_d6f02c8458f9_15 e
example : tests check_d6f02c8458f9_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十六条（节选）　未定级不可移动文物，由旗县级人民政府文物行政部门组织调查和初步审核，
组织实施主体
-/
def check_7a8372014cb8_16 : Rule := ⟨"未定级不可移动文物，", "旗县级人民政府文物行政部门", .organize, "组织调查和初步审核", false, false⟩
theorem rule_7a8372014cb8_16 (e : Evidence) :
    review check_7a8372014cb8_16 e = .missing ↔ gap check_7a8372014cb8_16 e :=
  gap_iff check_7a8372014cb8_16 e
example : tests check_7a8372014cb8_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十七条（节选）　全国重点文物保护单位的保护范围和记录档案，由自治区人民政府文物行政部门报国务院文物行政部门备案。
办理管理主体
-/
def check_7a8372014cb8_17 : Rule := ⟨"全国重点文物保护单位的保护范围和记录档案，", "自治区人民政府文物行政部门报国务院文物行政部门", .administer, "备案", false, false⟩
theorem rule_7a8372014cb8_17 (e : Evidence) :
    review check_7a8372014cb8_17 e = .missing ↔ gap check_7a8372014cb8_17 e :=
  gap_iff check_7a8372014cb8_17 e
example : tests check_7a8372014cb8_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第十条（节选）　旅游发展规划和专项规划由上一级人民政府旅游主管部门组织评审。
组织实施主体
-/
def check_0a3696357db0_10 : Rule := ⟨"旅游发展规划和专项规划", "上一级人民政府旅游主管部门", .organize, "组织评审", false, false⟩
theorem rule_0a3696357db0_10 (e : Evidence) :
    review check_0a3696357db0_10 e = .missing ↔ gap check_0a3696357db0_10 e :=
  gap_iff check_0a3696357db0_10 e
example : tests check_0a3696357db0_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第九条（节选）　苏木乡级的人民代表大会代表的具体名额，由旗县级的人民代表大会常务委员会依法确定，
决定审批主体
-/
def check_af4a7468d5b3_9 : Rule := ⟨"苏木乡级的人民代表大会代表的具体名额，", "旗县级的人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_af4a7468d5b3_9 (e : Evidence) :
    review check_af4a7468d5b3_9 e = .missing ↔ gap check_af4a7468d5b3_9 e :=
  gap_iff check_af4a7468d5b3_9 e
example : tests check_af4a7468d5b3_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十一条（节选）　常务委员会组成人员在会议上提出的重大问题和建议，经主任会议决定，由常务委员会办公室交有关部门办理，
办理管理主体
-/
def check_875b7914b391_11 : Rule := ⟨"常务委员会组成人员在会议上提出的重大问题和建议，经主任会议决定，", "常务委员会办公室交有关部门", .administer, "办理", false, false⟩
theorem rule_875b7914b391_11 (e : Evidence) :
    review check_875b7914b391_11 e = .missing ↔ gap check_875b7914b391_11 e :=
  gap_iff check_875b7914b391_11 e
example : tests check_875b7914b391_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第三十五条（节选）　本规则由内蒙古自治区人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_875b7914b391_35 : Rule := ⟨"本规则", "内蒙古自治区人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_875b7914b391_35 (e : Evidence) :
    review check_875b7914b391_35 e = .missing ↔ gap check_875b7914b391_35 e :=
  gap_iff check_875b7914b391_35 e
example : tests check_875b7914b391_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第十五条（节选）　人民代表大会审议议案和有关报告，由代表团全体会议审议。
决定审批主体
-/
def check_b0bcb7d13d80_15 : Rule := ⟨"人民代表大会审议议案和有关报告，", "代表团全体会议", .decide, "审议", false, false⟩
theorem rule_b0bcb7d13d80_15 (e : Evidence) :
    review check_b0bcb7d13d80_15 e = .missing ↔ gap check_b0bcb7d13d80_15 e :=
  gap_iff check_b0bcb7d13d80_15 e
example : tests check_b0bcb7d13d80_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第二十八条（节选）　旗县级人民代表大会举行会议的时候，本级人民代表大会常务委员会、人民政府、人民法院、人民检察院向大会作的工作报告，由各代表团审议。
决定审批主体
-/
def check_b0bcb7d13d80_28 : Rule := ⟨"旗县级人民代表大会举行会议的时候，本级人民代表大会常务委员会、人民政府、人民法院、人民检察院向大会作的工作报告，", "各代表团", .decide, "审议", false, false⟩
theorem rule_b0bcb7d13d80_28 (e : Evidence) :
    review check_b0bcb7d13d80_28 e = .missing ↔ gap check_b0bcb7d13d80_28 e :=
  gap_iff check_b0bcb7d13d80_28 e
example : tests check_b0bcb7d13d80_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第五十四条（节选）　本规则由自治区人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_b0bcb7d13d80_54 : Rule := ⟨"本规则", "自治区人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_b0bcb7d13d80_54 (e : Evidence) :
    review check_b0bcb7d13d80_54 e = .missing ↔ gap check_b0bcb7d13d80_54 e :=
  gap_iff check_b0bcb7d13d80_54 e
example : tests check_b0bcb7d13d80_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第三条（节选）　旗县级以上人民政府林业和草原主管部门主管本行政区域内的林木种子工作，其日常管理工作由林木种子管理机构负责。
办理管理主体
-/
def check_740fc5c5dd7d_3 : Rule := ⟨"旗县级以上人民政府林业和草原主管部门主管本行政区域内的林木种子工作，其日常管理工作", "林木种子管理机构", .administer, "负责", false, false⟩
theorem rule_740fc5c5dd7d_3 (e : Evidence) :
    review check_740fc5c5dd7d_3 e = .missing ↔ gap check_740fc5c5dd7d_3 e :=
  gap_iff check_740fc5c5dd7d_3 e
example : tests check_740fc5c5dd7d_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十条（节选）　林木种子质量检验机构考核认证管理办法由自治区人民政府有关主管部门制定。
制定编制主体
-/
def check_740fc5c5dd7d_20 : Rule := ⟨"林木种子质量检验机构考核认证管理办法", "自治区人民政府有关主管部门", .prepare, "制定", false, false⟩
theorem rule_740fc5c5dd7d_20 (e : Evidence) :
    review check_740fc5c5dd7d_20 e = .missing ↔ gap check_740fc5c5dd7d_20 e :=
  gap_iff check_740fc5c5dd7d_20 e
example : tests check_740fc5c5dd7d_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十二条（节选）　起火原因不清的，由起火单位支付；
办理管理主体
-/
def check_462d6246078b_52 : Rule := ⟨"起火原因不清的，", "起火单位", .administer, "支付", false, false⟩
theorem rule_462d6246078b_52 (e : Evidence) :
    review check_462d6246078b_52 e = .missing ↔ gap check_462d6246078b_52 e :=
  gap_iff check_462d6246078b_52 e
example : tests check_462d6246078b_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第十九条（节选）　本办法应用中的具体问题由自治区水行政主管部门负责解释。
办理管理主体
-/
def check_8611bd47808c_19 : Rule := ⟨"本办法应用中的具体问题", "自治区水行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_8611bd47808c_19 (e : Evidence) :
    review check_8611bd47808c_19 e = .missing ↔ gap check_8611bd47808c_19 e :=
  gap_iff check_8611bd47808c_19 e
example : tests check_8611bd47808c_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第四十七条（节选）　饮用水水源保护区的划定，由有关盟行政公署、设区的市人民政府、旗县级人民政府提出划定方案，
制定编制主体
-/
def check_1e405dbf05f4_47 : Rule := ⟨"饮用水水源保护区的划定，", "有关盟行政公署、设区的市人民政府、旗县级人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_1e405dbf05f4_47 (e : Evidence) :
    review check_1e405dbf05f4_47 e = .missing ↔ gap check_1e405dbf05f4_47 e :=
  gap_iff check_1e405dbf05f4_47 e
example : tests check_1e405dbf05f4_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第八条（节选）　因建设、城市规划和科学研究的需要，中等城市、自治区重大工程项目和其他确需建立相对独立的平面坐标系统的，由自治区人民政府测绘行政主管部门批准。
决定审批主体
-/
def check_4b2772e0d3f8_8 : Rule := ⟨"因建设、城市规划和科学研究的需要，中等城市、自治区重大工程项目和其他确需建立相对独立的平面坐标系统的，", "自治区人民政府测绘行政主管部门", .decide, "批准", false, false⟩
theorem rule_4b2772e0d3f8_8 (e : Evidence) :
    review check_4b2772e0d3f8_8 e = .missing ↔ gap check_4b2772e0d3f8_8 e :=
  gap_iff check_4b2772e0d3f8_8 e
example : tests check_4b2772e0d3f8_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十六条（节选）　单位专职消防队、志愿消防队参加外单位火灾扑救和应急救援所损耗的燃料、灭火剂和器材、装备等，由火灾发生地的人民政府给予补偿。
办理管理主体
-/
def check_f1006d1b24f5_56 : Rule := ⟨"单位专职消防队、志愿消防队参加外单位火灾扑救和应急救援所损耗的燃料、灭火剂和器材、装备等，", "火灾发生地的人民政府", .administer, "给予补偿", false, false⟩
theorem rule_f1006d1b24f5_56 (e : Evidence) :
    review check_f1006d1b24f5_56 e = .missing ↔ gap check_f1006d1b24f5_56 e :=
  gap_iff check_f1006d1b24f5_56 e
example : tests check_f1006d1b24f5_56 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第八条（节选）　联席会议由苏木乡镇人民政府、街道办事处负责召集，
办理管理主体
-/
def check_3a4804a65aff_8 : Rule := ⟨"联席会议", "苏木乡镇人民政府、街道办事处", .administer, "负责召集", false, false⟩
theorem rule_3a4804a65aff_8 (e : Evidence) :
    review check_3a4804a65aff_8 e = .missing ↔ gap check_3a4804a65aff_8 e :=
  gap_iff check_3a4804a65aff_8 e
example : tests check_3a4804a65aff_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第六十条（节选）　未实行物业服务的物业管理区域，由嘎查村民委员会、居民委员会组织业主代表会议选聘保洁人员，
组织实施主体
-/
def check_3a4804a65aff_60 : Rule := ⟨"未实行物业服务的物业管理区域，", "嘎查村民委员会、居民委员会", .organize, "组织业主代表会议选聘保洁人员", false, false⟩
theorem rule_3a4804a65aff_60 (e : Evidence) :
    review check_3a4804a65aff_60 e = .missing ↔ gap check_3a4804a65aff_60 e :=
  gap_iff check_3a4804a65aff_60 e
example : tests check_3a4804a65aff_60 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第十九条（节选）　使用费的具体标准由自治区人民政府制定。
制定编制主体
-/
def check_4ec95f7c3ceb_19 : Rule := ⟨"使用费的具体标准", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_4ec95f7c3ceb_19 (e : Evidence) :
    review check_4ec95f7c3ceb_19 e = .missing ↔ gap check_4ec95f7c3ceb_19 e :=
  gap_iff check_4ec95f7c3ceb_19 e
example : tests check_4ec95f7c3ceb_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第十五条（节选）　矿业权出让收益按照矿业权属地征收，自治区与盟市之间的分成比例，由自治区人民政府确定；
决定审批主体
-/
def check_4b2c6d067d90_15 : Rule := ⟨"矿业权出让收益按照矿业权属地征收，自治区与盟市之间的分成比例，", "自治区人民政府", .decide, "确定", false, false⟩
theorem rule_4b2c6d067d90_15 (e : Evidence) :
    review check_4b2c6d067d90_15 e = .missing ↔ gap check_4b2c6d067d90_15 e :=
  gap_iff check_4b2c6d067d90_15 e
example : tests check_4b2c6d067d90_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第五十一条（节选）　跨行政区域的勘查、开采区域争议，由共同的上一级人民政府处理。
办理管理主体
-/
def check_4b2c6d067d90_51 : Rule := ⟨"跨行政区域的勘查、开采区域争议，", "共同的上一级人民政府", .administer, "处理", false, false⟩
theorem rule_4b2c6d067d90_51 (e : Evidence) :
    review check_4b2c6d067d90_51 e = .missing ↔ gap check_4b2c6d067d90_51 e :=
  gap_iff check_4b2c6d067d90_51 e
example : tests check_4b2c6d067d90_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第五条（节选）　会议召开的日期由苏木、乡、民族乡、镇的人民代表大会主席团决定，
决定审批主体
-/
def check_5f6b287f57d4_5 : Rule := ⟨"会议召开的日期", "苏木、乡、民族乡、镇的人民代表大会主席团", .decide, "决定", false, false⟩
theorem rule_5f6b287f57d4_5 (e : Evidence) :
    review check_5f6b287f57d4_5 e = .missing ↔ gap check_5f6b287f57d4_5 e :=
  gap_iff check_5f6b287f57d4_5 e
example : tests check_5f6b287f57d4_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十一条（节选）　新的一届人民代表大会代表的代表资格，由上一届人民代表大会代表资格审查委员会审查。
决定审批主体
-/
def check_5f6b287f57d4_11 : Rule := ⟨"新的一届人民代表大会代表的代表资格，", "上一届人民代表大会代表资格审查委员会", .decide, "审查", false, false⟩
theorem rule_5f6b287f57d4_11 (e : Evidence) :
    review check_5f6b287f57d4_11 e = .missing ↔ gap check_5f6b287f57d4_11 e :=
  gap_iff check_5f6b287f57d4_11 e
example : tests check_5f6b287f57d4_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十七条（节选）　基本草原划定、调整技术规范，由自治区人民政府草原行政主管部门制定。
制定编制主体
-/
def check_0a9b6a3c3d84_27 : Rule := ⟨"基本草原划定、调整技术规范，", "自治区人民政府草原行政主管部门", .prepare, "制定", false, false⟩
theorem rule_0a9b6a3c3d84_27 (e : Evidence) :
    review check_0a9b6a3c3d84_27 e = .missing ↔ gap check_0a9b6a3c3d84_27 e :=
  gap_iff check_0a9b6a3c3d84_27 e
example : tests check_0a9b6a3c3d84_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五十一条（节选）　在草原上修建直接为草原保护和畜牧业生产服务的工程设施，需要使用草原面积不足100亩的，由旗县级人民政府草原行政主管部门批准；
决定审批主体
-/
def check_0a9b6a3c3d84_51 : Rule := ⟨"在草原上修建直接为草原保护和畜牧业生产服务的工程设施，需要使用草原面积不足100亩的，", "旗县级人民政府草原行政主管部门", .decide, "批准", false, false⟩
theorem rule_0a9b6a3c3d84_51 (e : Evidence) :
    review check_0a9b6a3c3d84_51 e = .missing ↔ gap check_0a9b6a3c3d84_51 e :=
  gap_iff check_0a9b6a3c3d84_51 e
example : tests check_0a9b6a3c3d84_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第十二条（节选）　具体调整办法由自治区人民政府制定。
制定编制主体
-/
def check_f8399a4da9b8_12 : Rule := ⟨"具体调整办法", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_f8399a4da9b8_12 (e : Evidence) :
    review check_f8399a4da9b8_12 e = .missing ↔ gap check_f8399a4da9b8_12 e :=
  gap_iff check_f8399a4da9b8_12 e
example : tests check_f8399a4da9b8_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十一条（节选）　扣发的草原生态保护补助奖励资金，由旗县级人民政府统筹安排，
组织实施主体
-/
def check_f8399a4da9b8_31 : Rule := ⟨"扣发的草原生态保护补助奖励资金，", "旗县级人民政府", .organize, "统筹安排", false, false⟩
theorem rule_f8399a4da9b8_31 (e : Evidence) :
    review check_f8399a4da9b8_31 e = .missing ↔ gap check_f8399a4da9b8_31 e :=
  gap_iff check_f8399a4da9b8_31 e
example : tests check_f8399a4da9b8_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十二条（节选）　行政执法责任制具体实施办法由自治区人民政府另行制定。
制定编制主体
-/
def check_b978bc9677f3_12 : Rule := ⟨"行政执法责任制具体实施办法", "自治区人民政府", .prepare, "制定", false, true⟩
theorem rule_b978bc9677f3_12 (e : Evidence) :
    review check_b978bc9677f3_12 e = .missing ↔ gap check_b978bc9677f3_12 e :=
  gap_iff check_b978bc9677f3_12 e
example : tests check_b978bc9677f3_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十四条（节选）　行政执法人员资格认证办法由自治区人民政府另行制定。
制定编制主体
-/
def check_b978bc9677f3_14 : Rule := ⟨"行政执法人员资格认证办法", "自治区人民政府", .prepare, "制定", false, true⟩
theorem rule_b978bc9677f3_14 (e : Evidence) :
    review check_b978bc9677f3_14 e = .missing ↔ gap check_b978bc9677f3_14 e :=
  gap_iff check_b978bc9677f3_14 e
example : tests check_b978bc9677f3_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第二十五条（节选）　行政执法部门之间在行政执法活动中发生争议的，由本级人民政府司法行政部门负责协调；
办理管理主体
-/
def check_b978bc9677f3_25 : Rule := ⟨"行政执法部门之间在行政执法活动中发生争议的，", "本级人民政府司法行政部门", .administer, "负责协调", false, false⟩
theorem rule_b978bc9677f3_25 (e : Evidence) :
    review check_b978bc9677f3_25 e = .missing ↔ gap check_b978bc9677f3_25 e :=
  gap_iff check_b978bc9677f3_25 e
example : tests check_b978bc9677f3_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第十三条（节选）　自治区级的地震监测台网，由自治区人民政府地震工作主管部门管理，
办理管理主体
-/
def check_92768b507d8b_13 : Rule := ⟨"自治区级的地震监测台网，", "自治区人民政府地震工作主管部门", .administer, "管理", false, false⟩
theorem rule_92768b507d8b_13 (e : Evidence) :
    review check_92768b507d8b_13 e = .missing ↔ gap check_92768b507d8b_13 e :=
  gap_iff check_92768b507d8b_13 e
example : tests check_92768b507d8b_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第三条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩的具体认定办法由自治区人民政府食品安全监督管理部门制定，
制定编制主体
-/
def check_0c1b0e5c5225_3 : Rule := ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩的具体认定办法", "自治区人民政府食品安全监督管理部门", .prepare, "制定", false, false⟩
theorem rule_0c1b0e5c5225_3 (e : Evidence) :
    review check_0c1b0e5c5225_3 e = .missing ↔ gap check_0c1b0e5c5225_3 e :=
  gap_iff check_0c1b0e5c5225_3 e
example : tests check_0c1b0e5c5225_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第十二条（节选）　饮用水水源保护区的划定，由有关盟行政公署、设区的市人民政府、旗县级人民政府提出划定方案，
制定编制主体
-/
def check_c8d78feeb680_12 : Rule := ⟨"饮用水水源保护区的划定，", "有关盟行政公署、设区的市人民政府、旗县级人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_c8d78feeb680_12 (e : Evidence) :
    review check_c8d78feeb680_12 e = .missing ↔ gap check_c8d78feeb680_12 e :=
  gap_iff check_c8d78feeb680_12 e
example : tests check_c8d78feeb680_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
