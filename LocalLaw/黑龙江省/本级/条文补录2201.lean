import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第十三条（节选）　涉及地方政府规章的，由制定机关依法办理。
办理管理主体
-/
def check_113d7b3ae463_13 : Rule := ⟨"涉及地方政府规章的，", "制定机关", .administer, "办理", true, false⟩
theorem rule_113d7b3ae463_13 (e : Evidence) :
    review check_113d7b3ae463_13 e = .missing ↔ gap check_113d7b3ae463_13 e :=
  gap_iff check_113d7b3ae463_13 e
example : tests check_113d7b3ae463_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第十七条（节选）　涉外专利纠纷的调解和处理，由省专利管理部门受理。
办理管理主体
-/
def check_5798946539f6_17 : Rule := ⟨"涉外专利纠纷的调解和处理，", "省专利管理部门", .administer, "受理", false, false⟩
theorem rule_5798946539f6_17 (e : Evidence) :
    review check_5798946539f6_17 e = .missing ↔ gap check_5798946539f6_17 e :=
  gap_iff check_5798946539f6_17 e
example : tests check_5798946539f6_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十一条（节选）　主席团、乡镇人民政府提出的议案，由主席团决定提交本级人民代表大会审议。
决定审批主体
-/
def check_a5e50f10c443_11 : Rule := ⟨"主席团、乡镇人民政府提出的议案，", "主席团决定提交本级人民代表大会", .decide, "审议", false, false⟩
theorem rule_a5e50f10c443_11 (e : Evidence) :
    review check_a5e50f10c443_11 e = .missing ↔ gap check_a5e50f10c443_11 e :=
  gap_iff check_a5e50f10c443_11 e
example : tests check_a5e50f10c443_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十六条（节选）　法规案由有关专门委员会提出审议意见书面印发会议，
制定编制主体
-/
def check_0637f9d1bc83_16 : Rule := ⟨"法规案", "有关专门委员会", .prepare, "提出审议意见书面印发会议", false, false⟩
theorem rule_0637f9d1bc83_16 (e : Evidence) :
    review check_0637f9d1bc83_16 e = .missing ↔ gap check_0637f9d1bc83_16 e :=
  gap_iff check_0637f9d1bc83_16 e
example : tests check_0637f9d1bc83_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十条（节选）　闭会期间提出的代表建议、批评和意见由省人大人事委员会受理。
办理管理主体
-/
def check_9ec88050963a_10 : Rule := ⟨"闭会期间提出的代表建议、批评和意见", "省人大人事委员会", .administer, "受理", false, false⟩
theorem rule_9ec88050963a_10 (e : Evidence) :
    review check_9ec88050963a_10 e = .missing ↔ gap check_9ec88050963a_10 e :=
  gap_iff check_9ec88050963a_10 e
example : tests check_9ec88050963a_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十一条（节选）　代表在省人民代表大会会议之前参加集中视察提出的建议、批评和意见，由省、市人大常委会和地区人大工委办事机构负责收集，
办理管理主体
-/
def check_9ec88050963a_11 : Rule := ⟨"代表在省人民代表大会会议之前参加集中视察提出的建议、批评和意见，", "省、市人大常委会和地区人大工委办事机构", .administer, "负责收集", false, false⟩
theorem rule_9ec88050963a_11 (e : Evidence) :
    review check_9ec88050963a_11 e = .missing ↔ gap check_9ec88050963a_11 e :=
  gap_iff check_9ec88050963a_11 e
example : tests check_9ec88050963a_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十三条（节选）　办理结果由主办单位负责答复代表。
办理管理主体
-/
def check_9ec88050963a_13 : Rule := ⟨"办理结果", "主办单位", .administer, "负责答复代表", false, false⟩
theorem rule_9ec88050963a_13 (e : Evidence) :
    review check_9ec88050963a_13 e = .missing ↔ gap check_9ec88050963a_13 e :=
  gap_iff check_9ec88050963a_13 e
example : tests check_9ec88050963a_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十一条（节选）　列入省人民代表大会会议议程的法规案，由有关专门委员会审议，
决定审批主体
-/
def check_56ec4f7d4708_41 : Rule := ⟨"列入省人民代表大会会议议程的法规案，", "有关专门委员会", .decide, "审议", false, false⟩
theorem rule_56ec4f7d4708_41 (e : Evidence) :
    review check_56ec4f7d4708_41 e = .missing ↔ gap check_56ec4f7d4708_41 e :=
  gap_iff check_56ec4f7d4708_41 e
example : tests check_56ec4f7d4708_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十六条（节选）　省人民代表大会制定的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_56ec4f7d4708_46 : Rule := ⟨"省人民代表大会制定的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_56ec4f7d4708_46 (e : Evidence) :
    review check_56ec4f7d4708_46 e = .missing ↔ gap check_56ec4f7d4708_46 e :=
  gap_iff check_56ec4f7d4708_46 e
example : tests check_56ec4f7d4708_46 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十一条（节选）　设区的市、自治县报请批准地方性法规、自治条例和单行条例，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_56ec4f7d4708_81 : Rule := ⟨"设区的市、自治县报请批准地方性法规、自治条例和单行条例，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_56ec4f7d4708_81 (e : Evidence) :
    review check_56ec4f7d4708_81 e = .missing ↔ gap check_56ec4f7d4708_81 e :=
  gap_iff check_56ec4f7d4708_81 e
example : tests check_56ec4f7d4708_81 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十二条（节选）　由民族侨务外事委员会提出对自治条例、单行条例和涉及民族事务的地方性法规审议意见的报告。
制定编制主体
-/
def check_56ec4f7d4708_82 : Rule := ⟨"", "民族侨务外事委员会", .prepare, "提出对自治条例、单行条例和涉及民族事务的地方性法规审议意见的报告", false, false⟩
theorem rule_56ec4f7d4708_82 (e : Evidence) :
    review check_56ec4f7d4708_82 e = .missing ↔ gap check_56ec4f7d4708_82 e :=
  gap_iff check_56ec4f7d4708_82 e
example : tests check_56ec4f7d4708_82 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十二条（节选）　地方性法规解释草案由常务委员会法制工作机构拟订，
制定编制主体
-/
def check_56ec4f7d4708_92 : Rule := ⟨"地方性法规解释草案", "常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_56ec4f7d4708_92 (e : Evidence) :
    review check_56ec4f7d4708_92 e = .missing ↔ gap check_56ec4f7d4708_92 e :=
  gap_iff check_56ec4f7d4708_92 e
example : tests check_56ec4f7d4708_92 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零五条（节选）　地方性法规编纂、译审工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_56ec4f7d4708_105 : Rule := ⟨"地方性法规编纂、译审工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_56ec4f7d4708_105 (e : Evidence) :
    review check_56ec4f7d4708_105 e = .missing ↔ gap check_56ec4f7d4708_105 e :=
  gap_iff check_56ec4f7d4708_105 e
example : tests check_56ec4f7d4708_105 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第六条（节选）　常务委员会会议召开的日期由主任会议决定。
决定审批主体
-/
def check_7e6495edd671_6 : Rule := ⟨"常务委员会会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_7e6495edd671_6 (e : Evidence) :
    review check_7e6495edd671_6 e = .missing ↔ gap check_7e6495edd671_6 e :=
  gap_iff check_7e6495edd671_6 e
example : tests check_7e6495edd671_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第八条（节选）　会议日程由主任会议决定。
决定审批主体
-/
def check_7e6495edd671_8 : Rule := ⟨"会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_7e6495edd671_8 (e : Evidence) :
    review check_7e6495edd671_8 e = .missing ↔ gap check_7e6495edd671_8 e :=
  gap_iff check_7e6495edd671_8 e
example : tests check_7e6495edd671_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十七条（节选）　常务委员会审查批准的设区的市地方性法规，由有关设区的市人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_7e6495edd671_57 : Rule := ⟨"常务委员会审查批准的设区的市地方性法规，", "有关设区的市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_7e6495edd671_57 (e : Evidence) :
    review check_7e6495edd671_57 e = .missing ↔ gap check_7e6495edd671_57 e :=
  gap_iff check_7e6495edd671_57 e
example : tests check_7e6495edd671_57 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四条（节选）　会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_812790524f39_4 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_812790524f39_4 (e : Evidence) :
    review check_812790524f39_4 e = .missing ↔ gap check_812790524f39_4 e :=
  gap_iff check_812790524f39_4 e
example : tests check_812790524f39_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十五条（节选）　旁听办法由省人民代表大会常务委员会办事机构制定。
制定编制主体
-/
def check_812790524f39_25 : Rule := ⟨"旁听办法", "省人民代表大会常务委员会办事机构", .prepare, "制定", false, false⟩
theorem rule_812790524f39_25 (e : Evidence) :
    review check_812790524f39_25 e = .missing ↔ gap check_812790524f39_25 e :=
  gap_iff check_812790524f39_25 e
example : tests check_812790524f39_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十七条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_812790524f39_27 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_812790524f39_27 (e : Evidence) :
    review check_812790524f39_27 e = .missing ↔ gap check_812790524f39_27 e :=
  gap_iff check_812790524f39_27 e
example : tests check_812790524f39_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十八条（节选）　省人民代表大会通过的法规，由省人民代表大会公告予以公布。
公告发布主体
-/
def check_812790524f39_68 : Rule := ⟨"省人民代表大会通过的法规，", "省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_812790524f39_68 (e : Evidence) :
    review check_812790524f39_68 e = .missing ↔ gap check_812790524f39_68 e :=
  gap_iff check_812790524f39_68 e
example : tests check_812790524f39_68 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第三十三条（节选）　前期物业服务合同生效之日至出售房屋交付之日发生的物业费用，由建设单位承担；
办理管理主体
-/
def check_e2ed5c52b1e0_33 : Rule := ⟨"前期物业服务合同生效之日至出售房屋交付之日发生的物业费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_e2ed5c52b1e0_33 (e : Evidence) :
    review check_e2ed5c52b1e0_33 e = .missing ↔ gap check_e2ed5c52b1e0_33 e :=
  gap_iff check_e2ed5c52b1e0_33 e
example : tests check_e2ed5c52b1e0_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第十条（节选）　县级以上人民政府体育主管部门举办的综合性运动会，由本级人民政府批准。
决定审批主体
-/
def check_cb96892ab8e8_10 : Rule := ⟨"县级以上人民政府体育主管部门举办的综合性运动会，", "本级人民政府", .decide, "批准", false, false⟩
theorem rule_cb96892ab8e8_10 (e : Evidence) :
    review check_cb96892ab8e8_10 e = .missing ↔ gap check_cb96892ab8e8_10 e :=
  gap_iff check_cb96892ab8e8_10 e
example : tests check_cb96892ab8e8_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第五条（节选）　县级以上人民政府散装水泥行政主管部门负责本行政区域内推广散装水泥、预拌混凝土和预拌砂浆的监督管理工作,具体工作由各级散装水泥管理机构负责。
办理管理主体
-/
def check_7511d632e827_5 : Rule := ⟨"县级以上人民政府散装水泥行政主管部门负责本行政区域内推广散装水泥、预拌混凝土和预拌砂浆的监督管理工作,具体工作", "各级散装水泥管理机构", .administer, "负责", false, false⟩
theorem rule_7511d632e827_5 (e : Evidence) :
    review check_7511d632e827_5 e = .missing ↔ gap check_7511d632e827_5 e :=
  gap_iff check_7511d632e827_5 e
example : tests check_7511d632e827_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第七条（节选）　专用公路规划由专用公路的主管单位编制，
制定编制主体
-/
def check_847340ced319_7 : Rule := ⟨"专用公路规划", "专用公路的主管单位", .prepare, "编制", false, false⟩
theorem rule_847340ced319_7 (e : Evidence) :
    review check_847340ced319_7 e = .missing ↔ gap check_847340ced319_7 e :=
  gap_iff check_847340ced319_7 e
example : tests check_847340ced319_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十八条（节选）　国道、省道养护由省公路管理机构负责；
办理管理主体
-/
def check_847340ced319_18 : Rule := ⟨"国道、省道养护", "省公路管理机构", .administer, "负责", false, false⟩
theorem rule_847340ced319_18 (e : Evidence) :
    review check_847340ced319_18 e = .missing ↔ gap check_847340ced319_18 e :=
  gap_iff check_847340ced319_18 e
example : tests check_847340ced319_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第二十条（节选）　废弃的公路养护料场由公路管理机构负责采取水土保持措施。
办理管理主体
-/
def check_847340ced319_20 : Rule := ⟨"废弃的公路养护料场", "公路管理机构", .administer, "负责采取水土保持措施", false, false⟩
theorem rule_847340ced319_20 (e : Evidence) :
    review check_847340ced319_20 e = .missing ↔ gap check_847340ced319_20 e :=
  gap_iff check_847340ced319_20 e
example : tests check_847340ced319_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十八条（节选）　农村公路建设项目中的县道、大型以上桥梁建设项目完工后，由市级交通运输主管部门组织相关部门和单位验收；
组织实施主体
-/
def check_9f51e910a6a9_18 : Rule := ⟨"农村公路建设项目中的县道、大型以上桥梁建设项目完工后，", "市级交通运输主管部门", .organize, "组织相关部门和单位验收", false, false⟩
theorem rule_9f51e910a6a9_18 (e : Evidence) :
    review check_9f51e910a6a9_18 e = .missing ↔ gap check_9f51e910a6a9_18 e :=
  gap_iff check_9f51e910a6a9_18 e
example : tests check_9f51e910a6a9_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十三条（节选）　县道的日常养护由县级农村公路管理机构组织实施；
组织实施主体
-/
def check_9f51e910a6a9_23 : Rule := ⟨"县道的日常养护", "县级农村公路管理机构", .organize, "组织实施", false, false⟩
theorem rule_9f51e910a6a9_23 (e : Evidence) :
    review check_9f51e910a6a9_23 e = .missing ↔ gap check_9f51e910a6a9_23 e :=
  gap_iff check_9f51e910a6a9_23 e
example : tests check_9f51e910a6a9_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第二十五条（节选）　兴建农村可再生能源开发利用设施的具体优惠政策，由当地人民政府负责制定。
办理管理主体
-/
def check_fbffbd5cd8bd_25 : Rule := ⟨"兴建农村可再生能源开发利用设施的具体优惠政策，", "当地人民政府", .administer, "负责制定", false, false⟩
theorem rule_fbffbd5cd8bd_25 (e : Evidence) :
    review check_fbffbd5cd8bd_25 e = .missing ↔ gap check_fbffbd5cd8bd_25 e :=
  gap_iff check_fbffbd5cd8bd_25 e
example : tests check_fbffbd5cd8bd_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第二十四条（节选）　非法占用扶贫开发项目资产的，由有关部门责令限期改正；
责令改正主体
-/
def check_3fe91283670b_24 : Rule := ⟨"非法占用扶贫开发项目资产的，", "有关部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_3fe91283670b_24 (e : Evidence) :
    review check_3fe91283670b_24 e = .missing ↔ gap check_3fe91283670b_24 e :=
  gap_iff check_3fe91283670b_24 e
example : tests check_3fe91283670b_24 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第五十六条（节选）　农村集体经济组织选举办法，由省农业农村行政主管部门制定。
制定编制主体
-/
def check_dfdb2f762c2a_56 : Rule := ⟨"农村集体经济组织选举办法，", "省农业农村行政主管部门", .prepare, "制定", false, false⟩
theorem rule_dfdb2f762c2a_56 (e : Evidence) :
    review check_dfdb2f762c2a_56 e = .missing ↔ gap check_dfdb2f762c2a_56 e :=
  gap_iff check_dfdb2f762c2a_56 e
example : tests check_dfdb2f762c2a_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第三十七条（节选）　协商不成的，由共同的上一级人民政府裁决。
决定审批主体
-/
def check_342de8a767b8_37 : Rule := ⟨"协商不成的，", "共同的上一级人民政府", .decide, "裁决", false, false⟩
theorem rule_342de8a767b8_37 (e : Evidence) :
    review check_342de8a767b8_37 e = .missing ↔ gap check_342de8a767b8_37 e :=
  gap_iff check_342de8a767b8_37 e
example : tests check_342de8a767b8_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十九条（节选）　县级的人民代表大会代表的具体名额，由省人民代表大会常务委员会依法确定，
决定审批主体
-/
def check_187968d4aeae_19 : Rule := ⟨"县级的人民代表大会代表的具体名额，", "省人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_187968d4aeae_19 (e : Evidence) :
    review check_187968d4aeae_19 e = .missing ↔ gap check_187968d4aeae_19 e :=
  gap_iff check_187968d4aeae_19 e
example : tests check_187968d4aeae_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十三条（节选）　误差超出规定允许范围的，检定费用由供电企业承担。
办理管理主体
-/
def check_ad98c66443ab_13 : Rule := ⟨"误差超出规定允许范围的，检定费用", "供电企业", .administer, "承担", false, false⟩
theorem rule_ad98c66443ab_13 (e : Evidence) :
    review check_ad98c66443ab_13 e = .missing ↔ gap check_ad98c66443ab_13 e :=
  gap_iff check_ad98c66443ab_13 e
example : tests check_ad98c66443ab_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第四条（节选）　宣誓仪式由省人民代表大会会议主席团组织。
组织实施主体
-/
def check_eeac87be37d4_4 : Rule := ⟨"宣誓仪式", "省人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_eeac87be37d4_4 (e : Evidence) :
    review check_eeac87be37d4_4 e = .missing ↔ gap check_eeac87be37d4_4 e :=
  gap_iff check_eeac87be37d4_4 e
example : tests check_eeac87be37d4_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第五条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_eeac87be37d4_5 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_eeac87be37d4_5 (e : Evidence) :
    review check_eeac87be37d4_5 e = .missing ↔ gap check_eeac87be37d4_5 e :=
  gap_iff check_eeac87be37d4_5 e
example : tests check_eeac87be37d4_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第六条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_eeac87be37d4_6 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_eeac87be37d4_6 (e : Evidence) :
    review check_eeac87be37d4_6 e = .missing ↔ gap check_eeac87be37d4_6 e :=
  gap_iff check_eeac87be37d4_6 e
example : tests check_eeac87be37d4_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_eeac87be37d4_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_eeac87be37d4_8 (e : Evidence) :
    review check_eeac87be37d4_8 e = .missing ↔ gap check_eeac87be37d4_8 e :=
  gap_iff check_eeac87be37d4_8 e
example : tests check_eeac87be37d4_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第八条（节选）　哈尔滨市以及国务院指定城市的国土空间总体规划，经同级人民代表大会常务委员会审议后，由省人民政府审查同意，
决定审批主体
-/
def check_c35184502caf_8 : Rule := ⟨"哈尔滨市以及国务院指定城市的国土空间总体规划，经同级人民代表大会常务委员会审议后，", "省人民政府", .decide, "审查同意", false, false⟩
theorem rule_c35184502caf_8 (e : Evidence) :
    review check_c35184502caf_8 e = .missing ↔ gap check_c35184502caf_8 e :=
  gap_iff check_c35184502caf_8 e
example : tests check_c35184502caf_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十八条（节选）　《供热许可证》由市、县供热主管部门负责审查和发放。
办理管理主体
-/
def check_4e963ceef32e_18 : Rule := ⟨"《供热许可证》", "市、县供热主管部门", .administer, "负责审查和发放", false, false⟩
theorem rule_4e963ceef32e_18 (e : Evidence) :
    review check_4e963ceef32e_18 e = .missing ↔ gap check_4e963ceef32e_18 e :=
  gap_iff check_4e963ceef32e_18 e
example : tests check_4e963ceef32e_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五十二条（节选）　地板辐射采暖方式用户室内分水器等可见部分供热设施的维修和养护由供热单位负责。
办理管理主体
-/
def check_4e963ceef32e_52 : Rule := ⟨"地板辐射采暖方式用户室内分水器等可见部分供热设施的维修和养护", "供热单位", .administer, "负责", false, false⟩
theorem rule_4e963ceef32e_52 (e : Evidence) :
    review check_4e963ceef32e_52 e = .missing ↔ gap check_4e963ceef32e_52 e :=
  gap_iff check_4e963ceef32e_52 e
example : tests check_4e963ceef32e_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第九条（节选）　居民住宅区实行物业管理的，由物业服务单位负责。
办理管理主体
-/
def check_0de4efdd2590_9 : Rule := ⟨"居民住宅区实行物业管理的，", "物业服务单位", .administer, "负责", false, false⟩
theorem rule_0de4efdd2590_9 (e : Evidence) :
    review check_0de4efdd2590_9 e = .missing ↔ gap check_0de4efdd2590_9 e :=
  gap_iff check_0de4efdd2590_9 e
example : tests check_0de4efdd2590_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第六条（节选）　未设街道办事处的，由城市清除冰雪主管部门负责组织清扫。
办理管理主体
-/
def check_b7c3712e1ee0_6 : Rule := ⟨"未设街道办事处的，", "城市清除冰雪主管部门", .administer, "负责组织清扫", false, false⟩
theorem rule_b7c3712e1ee0_6 (e : Evidence) :
    review check_b7c3712e1ee0_6 e = .missing ↔ gap check_b7c3712e1ee0_6 e :=
  gap_iff check_b7c3712e1ee0_6 e
example : tests check_b7c3712e1ee0_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十条（节选）　过去拨用的公有房产，由使用单位负责修缮。
办理管理主体
-/
def check_3cb78e362f64_30 : Rule := ⟨"过去拨用的公有房产，", "使用单位", .administer, "负责修缮", false, false⟩
theorem rule_3cb78e362f64_30 (e : Evidence) :
    review check_3cb78e362f64_30 e = .missing ↔ gap check_3cb78e362f64_30 e :=
  gap_iff check_3cb78e362f64_30 e
example : tests check_3cb78e362f64_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十三条（节选）　失业保险调剂金的筹集、调剂使用以及地方财政补贴的具体办法，失业人员的职业培训、职业介绍补贴费用使用办法，由省人民政府规定。
制定编制主体
-/
def check_fe251720b6fc_23 : Rule := ⟨"失业保险调剂金的筹集、调剂使用以及地方财政补贴的具体办法，失业人员的职业培训、职业介绍补贴费用使用办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_fe251720b6fc_23 (e : Evidence) :
    review check_fe251720b6fc_23 e = .missing ↔ gap check_fe251720b6fc_23 e :=
  gap_iff check_fe251720b6fc_23 e
example : tests check_fe251720b6fc_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第十二条（节选）　对未参加生育保险的，按照女职工产假前的工资标准由用人单位支付。
办理管理主体
-/
def check_5fdd8cd342ff_12 : Rule := ⟨"对未参加生育保险的，按照女职工产假前的工资标准", "用人单位", .administer, "支付", false, false⟩
theorem rule_5fdd8cd342ff_12 (e : Evidence) :
    review check_5fdd8cd342ff_12 e = .missing ↔ gap check_5fdd8cd342ff_12 e :=
  gap_iff check_5fdd8cd342ff_12 e
example : tests check_5fdd8cd342ff_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第五条（节选）　县、市和省根据当地需要所建立的不属于国家统一布点的气象台站监测系统、气象服务系统、气象通信系统、天气预警系统，以及为农业综合开发、气象科技扶贫、抗旱、森林防火、防灾减灾的地方气象事业项目，其投资主要由本级财政承担。
办理管理主体
-/
def check_7e0b5c96dda3_5 : Rule := ⟨"县、市和省根据当地需要所建立的不属于国家统一布点的气象台站监测系统、气象服务系统、气象通信系统、天气预警系统，以及为农业综合开发、气象科技扶贫、抗旱、森林防火、防灾减灾的地方气象事业项目，其投资主要", "本级财政", .administer, "承担", false, false⟩
theorem rule_7e0b5c96dda3_5 (e : Evidence) :
    review check_7e0b5c96dda3_5 e = .missing ↔ gap check_7e0b5c96dda3_5 e :=
  gap_iff check_7e0b5c96dda3_5 e
example : tests check_7e0b5c96dda3_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第九条（节选）　在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_abb45b412ec9_9 : Rule := ⟨"在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_abb45b412ec9_9 (e : Evidence) :
    review check_abb45b412ec9_9 e = .missing ↔ gap check_abb45b412ec9_9 e :=
  gap_iff check_abb45b412ec9_9 e
example : tests check_abb45b412ec9_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十二条（节选）　根据汛情、险情，需要请求部队支援抗洪抢险的，由县级以上人民政府防汛指挥机构向省人民政府防汛指挥机构提出请求，
制定编制主体
-/
def check_d2e42380659c_32 : Rule := ⟨"根据汛情、险情，需要请求部队支援抗洪抢险的，", "县级以上人民政府防汛指挥机构向省人民政府防汛指挥机构", .prepare, "提出请求", false, false⟩
theorem rule_d2e42380659c_32 (e : Evidence) :
    review check_d2e42380659c_32 e = .missing ↔ gap check_d2e42380659c_32 e :=
  gap_iff check_d2e42380659c_32 e
example : tests check_d2e42380659c_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第三十二条（节选）　建设标准设计图集由省建设行政主管部门负责审查、批准。
办理管理主体
-/
def check_c2c080fa5a85_32 : Rule := ⟨"建设标准设计图集", "省建设行政主管部门", .administer, "负责审查、批准", false, false⟩
theorem rule_c2c080fa5a85_32 (e : Evidence) :
    review check_c2c080fa5a85_32 e = .missing ↔ gap check_c2c080fa5a85_32 e :=
  gap_iff check_c2c080fa5a85_32 e
example : tests check_c2c080fa5a85_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第六条（节选）　省建设行政主管部门负责本省建设工程质量检测单位的资质管理工作，具体组织实施工作由省工程质量监督机构负责。
办理管理主体
-/
def check_751d72f078e2_6 : Rule := ⟨"省建设行政主管部门负责本省建设工程质量检测单位的资质管理工作，具体组织实施工作", "省工程质量监督机构", .administer, "负责", false, false⟩
theorem rule_751d72f078e2_6 (e : Evidence) :
    review check_751d72f078e2_6 e = .missing ↔ gap check_751d72f078e2_6 e :=
  gap_iff check_751d72f078e2_6 e
example : tests check_751d72f078e2_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十四条（节选）　跨辖区执行扑火任务的森林火灾扑救队伍，由上一级森林防火指挥机构协调调度，
组织实施主体
-/
def check_ca5fde6b4452_34 : Rule := ⟨"跨辖区执行扑火任务的森林火灾扑救队伍，", "上一级森林防火指挥机构", .organize, "协调调度", false, false⟩
theorem rule_ca5fde6b4452_34 (e : Evidence) :
    review check_ca5fde6b4452_34 e = .missing ↔ gap check_ca5fde6b4452_34 e :=
  gap_iff check_ca5fde6b4452_34 e
example : tests check_ca5fde6b4452_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十七条（节选）　森林火灾扑灭后，一般、较大森林火灾由县级林业主管部门组织评估；
组织实施主体
-/
def check_ca5fde6b4452_37 : Rule := ⟨"森林火灾扑灭后，一般、较大森林火灾", "县级林业主管部门", .organize, "组织评估", false, false⟩
theorem rule_ca5fde6b4452_37 (e : Evidence) :
    review check_ca5fde6b4452_37 e = .missing ↔ gap check_ca5fde6b4452_37 e :=
  gap_iff check_ca5fde6b4452_37 e
example : tests check_ca5fde6b4452_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十八条（节选）　起火原因不清的，由起火单位支付。
办理管理主体
-/
def check_ca5fde6b4452_38 : Rule := ⟨"起火原因不清的，", "起火单位", .administer, "支付", false, false⟩
theorem rule_ca5fde6b4452_38 (e : Evidence) :
    review check_ca5fde6b4452_38 e = .missing ↔ gap check_ca5fde6b4452_38 e :=
  gap_iff check_ca5fde6b4452_38 e
example : tests check_ca5fde6b4452_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十九条（节选）　村民委员会解决奖励和待遇确有困难的，由乡镇人民政府协调解决。
组织实施主体
-/
def check_2faecfb8e650_39 : Rule := ⟨"村民委员会解决奖励和待遇确有困难的，", "乡镇人民政府", .organize, "协调解决", false, false⟩
theorem rule_2faecfb8e650_39 (e : Evidence) :
    review check_2faecfb8e650_39 e = .missing ↔ gap check_2faecfb8e650_39 e :=
  gap_iff check_2faecfb8e650_39 e
example : tests check_2faecfb8e650_39 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十四条（节选）　气象信息传播信用标识具体管理办法，由省气象主管机构另行制定。
制定编制主体
-/
def check_c50aadf5543a_24 : Rule := ⟨"气象信息传播信用标识具体管理办法，", "省气象主管机构", .prepare, "制定", false, true⟩
theorem rule_c50aadf5543a_24 (e : Evidence) :
    review check_c50aadf5543a_24 e = .missing ↔ gap check_c50aadf5543a_24 e :=
  gap_iff check_c50aadf5543a_24 e
example : tests check_c50aadf5543a_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十五条（节选）　通车路面由公路管理单位负责维修养护；
办理管理主体
-/
def check_8db6c6f9919e_25 : Rule := ⟨"通车路面", "公路管理单位", .administer, "负责维修养护", false, false⟩
theorem rule_8db6c6f9919e_25 (e : Evidence) :
    review check_8db6c6f9919e_25 e = .missing ↔ gap check_8db6c6f9919e_25 e :=
  gap_iff check_8db6c6f9919e_25 e
example : tests check_8db6c6f9919e_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第三十六条（节选）　省人民政府司法行政部门负责统筹指导全省法律援助志愿者开展法律服务工作，具体由省法律援助中心组织实施。
组织实施主体
-/
def check_f3f7af0b30d0_36 : Rule := ⟨"省人民政府司法行政部门负责统筹指导全省法律援助志愿者开展法律服务工作，具体", "省法律援助中心组织", .organize, "实施", false, false⟩
theorem rule_f3f7af0b30d0_36 (e : Evidence) :
    review check_f3f7af0b30d0_36 e = .missing ↔ gap check_f3f7af0b30d0_36 e :=
  gap_iff check_f3f7af0b30d0_36 e
example : tests check_f3f7af0b30d0_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第四十二条（节选）　其他行政处罚，由县级以上人民政府测绘地理信息主管部门决定。
决定审批主体
-/
def check_e6885318f8d5_42 : Rule := ⟨"其他行政处罚，", "县级以上人民政府测绘地理信息主管部门", .decide, "决定", false, false⟩
theorem rule_e6885318f8d5_42 (e : Evidence) :
    review check_e6885318f8d5_42 e = .missing ↔ gap check_e6885318f8d5_42 e :=
  gap_iff check_e6885318f8d5_42 e
example : tests check_e6885318f8d5_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十五条（节选）　单位专职消防队、志愿消防队参加扑救外单位火灾所损耗的燃料、灭火剂和器材、装备等，由火灾发生地的人民政府给予补偿。
办理管理主体
-/
def check_b3b514684164_35 : Rule := ⟨"单位专职消防队、志愿消防队参加扑救外单位火灾所损耗的燃料、灭火剂和器材、装备等，", "火灾发生地的人民政府", .administer, "给予补偿", false, false⟩
theorem rule_b3b514684164_35 (e : Evidence) :
    review check_b3b514684164_35 e = .missing ↔ gap check_b3b514684164_35 e :=
  gap_iff check_b3b514684164_35 e
example : tests check_b3b514684164_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第十三条（节选）　在清真食品的生产、经营中，有其他违法行为的，由有关部门依法处理。
办理管理主体
-/
def check_08b29f66ad82_13 : Rule := ⟨"在清真食品的生产、经营中，有其他违法行为的，", "有关部门", .administer, "处理", true, false⟩
theorem rule_08b29f66ad82_13 (e : Evidence) :
    review check_08b29f66ad82_13 e = .missing ↔ gap check_08b29f66ad82_13 e :=
  gap_iff check_08b29f66ad82_13 e
example : tests check_08b29f66ad82_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十六条（节选）　大中城市市区内严格限制养犬，具体管理办法由省人民政府另行制定。
制定编制主体
-/
def check_7ef417de5629_16 : Rule := ⟨"大中城市市区内严格限制养犬，具体管理办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_7ef417de5629_16 (e : Evidence) :
    review check_7ef417de5629_16 e = .missing ↔ gap check_7ef417de5629_16 e :=
  gap_iff check_7ef417de5629_16 e
example : tests check_7ef417de5629_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十条（节选）　聘任办法由省爱国卫生运动委员会制定。
制定编制主体
-/
def check_7ef417de5629_20 : Rule := ⟨"聘任办法", "省爱国卫生运动委员会", .prepare, "制定", false, false⟩
theorem rule_7ef417de5629_20 (e : Evidence) :
    review check_7ef417de5629_20 e = .missing ↔ gap check_7ef417de5629_20 e :=
  gap_iff check_7ef417de5629_20 e
example : tests check_7ef417de5629_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第八条（节选）　在勘查、开发、保护矿产资源和进行科学技术研究等方面成绩显著的单位和个人，由各级人民政府给予奖励。
办理管理主体
-/
def check_0ec45ceee83f_8 : Rule := ⟨"在勘查、开发、保护矿产资源和进行科学技术研究等方面成绩显著的单位和个人，", "各级人民政府", .administer, "给予奖励", false, false⟩
theorem rule_0ec45ceee83f_8 (e : Evidence) :
    review check_0ec45ceee83f_8 e = .missing ↔ gap check_0ec45ceee83f_8 e :=
  gap_iff check_0ec45ceee83f_8 e
example : tests check_0ec45ceee83f_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十六条（节选）　边探边采办法，由省人民政府地质矿产主管部门另行规定。
制定编制主体
-/
def check_0ec45ceee83f_16 : Rule := ⟨"边探边采办法，", "省人民政府地质矿产主管部门", .prepare, "规定", false, true⟩
theorem rule_0ec45ceee83f_16 (e : Evidence) :
    review check_0ec45ceee83f_16 e = .missing ↔ gap check_0ec45ceee83f_16 e :=
  gap_iff check_0ec45ceee83f_16 e
example : tests check_0ec45ceee83f_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十九条（节选）　擅自将政府投资建设的科普场所改为他用妨碍开展科普活动的，由上级主管部门责令限期改正；
责令改正主体
-/
def check_5fb3084b58f7_49 : Rule := ⟨"擅自将政府投资建设的科普场所改为他用妨碍开展科普活动的，", "上级主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_5fb3084b58f7_49 (e : Evidence) :
    review check_5fb3084b58f7_49 e = .missing ↔ gap check_5fb3084b58f7_49 e :=
  gap_iff check_5fb3084b58f7_49 e
example : tests check_5fb3084b58f7_49 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十五条（节选）　通航河流已建闸坝、桥梁和其他建筑物，造成断航、碍航和航道淤积的，由省交通主管部门提出复航计划和意见，
制定编制主体
-/
def check_05babb19b552_15 : Rule := ⟨"通航河流已建闸坝、桥梁和其他建筑物，造成断航、碍航和航道淤积的，", "省交通主管部门", .prepare, "提出复航计划和意见", false, false⟩
theorem rule_05babb19b552_15 (e : Evidence) :
    review check_05babb19b552_15 e = .missing ↔ gap check_05babb19b552_15 e :=
  gap_iff check_05babb19b552_15 e
example : tests check_05babb19b552_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第十五条（节选）　固定资产投资项目节能评估和审查办法由省人民政府另行制定。
制定编制主体
-/
def check_bfb2189f743e_15 : Rule := ⟨"固定资产投资项目节能评估和审查办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_bfb2189f743e_15 (e : Evidence) :
    review check_bfb2189f743e_15 e = .missing ↔ gap check_bfb2189f743e_15 e :=
  gap_iff check_bfb2189f743e_15 e
example : tests check_bfb2189f743e_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十六条（节选）　节能建筑经过检测和评估，达到建筑节能标准的，由省建设行政主管部门核发节能建筑标识。
办理管理主体
-/
def check_bfb2189f743e_36 : Rule := ⟨"节能建筑经过检测和评估，达到建筑节能标准的，", "省建设行政主管部门", .administer, "核发节能建筑标识", false, false⟩
theorem rule_bfb2189f743e_36 (e : Evidence) :
    review check_bfb2189f743e_36 e = .missing ↔ gap check_bfb2189f743e_36 e :=
  gap_iff check_bfb2189f743e_36 e
example : tests check_bfb2189f743e_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第二十八条（节选）　实行垂直领导的行政执法部门接受同级人民政府的监督，发生争议的，由上级人民政府裁决。
决定审批主体
-/
def check_ab04127999c6_28 : Rule := ⟨"实行垂直领导的行政执法部门接受同级人民政府的监督，发生争议的，", "上级人民政府", .decide, "裁决", false, false⟩
theorem rule_ab04127999c6_28 (e : Evidence) :
    review check_ab04127999c6_28 e = .missing ↔ gap check_ab04127999c6_28 e :=
  gap_iff check_ab04127999c6_28 e
example : tests check_ab04127999c6_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十三条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_1ee7c0d77968_13 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1ee7c0d77968_13 (e : Evidence) :
    review check_1ee7c0d77968_13 e = .missing ↔ gap check_1ee7c0d77968_13 e :=
  gap_iff check_1ee7c0d77968_13 e
example : tests check_1ee7c0d77968_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第五条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作由地震工作管理部门承担。
办理管理主体
-/
def check_8120980145dc_5 : Rule := ⟨"县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作", "地震工作管理部门", .administer, "承担", false, false⟩
theorem rule_8120980145dc_5 (e : Evidence) :
    review check_8120980145dc_5 e = .missing ↔ gap check_8120980145dc_5 e :=
  gap_iff check_8120980145dc_5 e
example : tests check_8120980145dc_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第十八条（节选）　对代表性传承人实行动态管理，具体办法由省文化主管部门制定。
制定编制主体
-/
def check_6ca64c738f2d_18 : Rule := ⟨"对代表性传承人实行动态管理，具体办法", "省文化主管部门", .prepare, "制定", false, false⟩
theorem rule_6ca64c738f2d_18 (e : Evidence) :
    review check_6ca64c738f2d_18 e = .missing ↔ gap check_6ca64c738f2d_18 e :=
  gap_iff check_6ca64c738f2d_18 e
example : tests check_6ca64c738f2d_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十六条（节选）　本省行政区域的食品安全风险评估结果由省人民政府卫生健康行政部门统一管理。
办理管理主体
-/
def check_0060519ef94d_16 : Rule := ⟨"本省行政区域的食品安全风险评估结果", "省人民政府卫生健康行政部门", .administer, "统一管理", false, false⟩
theorem rule_0060519ef94d_16 (e : Evidence) :
    review check_0060519ef94d_16 e = .missing ↔ gap check_0060519ef94d_16 e :=
  gap_iff check_0060519ef94d_16 e
example : tests check_0060519ef94d_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百三十二条（节选）　农村集体聚餐活动食品安全的具体管理办法由省人民政府市场监督管理部门制定。
制定编制主体
-/
def check_0060519ef94d_132 : Rule := ⟨"农村集体聚餐活动食品安全的具体管理办法", "省人民政府市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_0060519ef94d_132 (e : Evidence) :
    review check_0060519ef94d_132 e = .missing ↔ gap check_0060519ef94d_132 e :=
  gap_iff check_0060519ef94d_132 e
example : tests check_0060519ef94d_132 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第六条（节选）　企业建设经营的高速公路由高速公路经营企业负责高速公路的收费、养护、经营。
办理管理主体
-/
def check_41a05fc83c29_6 : Rule := ⟨"企业建设经营的高速公路", "高速公路经营企业", .administer, "负责高速公路的收费、养护、经营", false, false⟩
theorem rule_41a05fc83c29_6 (e : Evidence) :
    review check_41a05fc83c29_6 e = .missing ↔ gap check_41a05fc83c29_6 e :=
  gap_iff check_41a05fc83c29_6 e
example : tests check_41a05fc83c29_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
