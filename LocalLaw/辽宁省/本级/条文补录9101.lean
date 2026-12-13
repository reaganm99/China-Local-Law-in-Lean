import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第四十八条（节选）　上级人民政府应当对下级人民政府实施乡村振兴战略的目标完成情况等进行考核。
义务履行逐份记录核对
-/
def check_eb0bbe4c8b6d_48 : Rule :=
  ⟨"上级人民政府", .duty, "对下级人民政府实施乡村振兴战略的目标完成情况等进行考核"⟩
theorem rule_eb0bbe4c8b6d_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb0bbe4c8b6d_48 s allSeen xs = positive check_eb0bbe4c8b6d_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb0bbe4c8b6d_48 x) ∧
    (review check_eb0bbe4c8b6d_48 s allSeen xs = negative check_eb0bbe4c8b6d_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb0bbe4c8b6d_48 xs = .no) :=
  ⟨positive_iff check_eb0bbe4c8b6d_48 s allSeen xs, negative_iff check_eb0bbe4c8b6d_48 s allSeen xs⟩
example : tests check_eb0bbe4c8b6d_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第三条（节选）　有关机关和组织应当认真办理，及时向代表作出负责的答复。
义务履行逐份记录核对
-/
def check_e9a340d2d2fb_3 : Rule :=
  ⟨"有关机关和组织", .duty, "认真办理，及时向代表作出负责的答复"⟩
theorem rule_e9a340d2d2fb_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_e9a340d2d2fb_3 s allSeen xs = positive check_e9a340d2d2fb_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e9a340d2d2fb_3 x) ∧
    (review check_e9a340d2d2fb_3 s allSeen xs = negative check_e9a340d2d2fb_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e9a340d2d2fb_3 xs = .no) :=
  ⟨positive_iff check_e9a340d2d2fb_3 s allSeen xs, negative_iff check_e9a340d2d2fb_3 s allSeen xs⟩
example : tests check_e9a340d2d2fb_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构、办事机构，应当根据法规草案的内容，将法规草案发送相关领域的省人民代表大会代表、市或者县（含县级市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
义务履行逐份记录核对
-/
def check_98337048664b_40 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构、办事机构", .duty, "根据法规草案的内容，将法规草案发送相关领域的省人民代表大会代表、市或者县（含县级市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见"⟩
theorem rule_98337048664b_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_98337048664b_40 s allSeen xs = positive check_98337048664b_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98337048664b_40 x) ∧
    (review check_98337048664b_40 s allSeen xs = negative check_98337048664b_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98337048664b_40 xs = .no) :=
  ⟨positive_iff check_98337048664b_40 s allSeen xs, negative_iff check_98337048664b_40 s allSeen xs⟩
example : tests check_98337048664b_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十五条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_fce6857bffaa_45 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_fce6857bffaa_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_fce6857bffaa_45 s allSeen xs = positive check_fce6857bffaa_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fce6857bffaa_45 x) ∧
    (review check_fce6857bffaa_45 s allSeen xs = negative check_fce6857bffaa_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fce6857bffaa_45 xs = .no) :=
  ⟨positive_iff check_fce6857bffaa_45 s allSeen xs, negative_iff check_fce6857bffaa_45 s allSeen xs⟩
example : tests check_fce6857bffaa_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十五条（节选）　人力资源和社会保障主管部门、工会组织和企业代表组织应当对企业履行工资专项集体合同情况进行检查。
义务履行逐份记录核对
-/
def check_872e9c994410_45 : Rule :=
  ⟨"人力资源和社会保障主管部门、工会组织和企业代表组织", .duty, "对企业履行工资专项集体合同情况进行检查"⟩
theorem rule_872e9c994410_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_872e9c994410_45 s allSeen xs = positive check_872e9c994410_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_872e9c994410_45 x) ∧
    (review check_872e9c994410_45 s allSeen xs = negative check_872e9c994410_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_872e9c994410_45 xs = .no) :=
  ⟨positive_iff check_872e9c994410_45 s allSeen xs, negative_iff check_872e9c994410_45 s allSeen xs⟩
example : tests check_872e9c994410_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十一条（节选）　省、市、县人民政府应当将辅警的招聘、薪酬保障、公用经费、被装装备、教育培训、表彰奖励、抚恤等相关经费，列入本级财政预算予以保障。
义务履行逐份记录核对
-/
def check_5a79a9060513_21 : Rule :=
  ⟨"省、市、县人民政府", .duty, "将辅警的招聘、薪酬保障、公用经费、被装装备、教育培训、表彰奖励、抚恤等相关经费，列入本级财政预算予以保障"⟩
theorem rule_5a79a9060513_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_5a79a9060513_21 s allSeen xs = positive check_5a79a9060513_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5a79a9060513_21 x) ∧
    (review check_5a79a9060513_21 s allSeen xs = negative check_5a79a9060513_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5a79a9060513_21 xs = .no) :=
  ⟨positive_iff check_5a79a9060513_21 s allSeen xs, negative_iff check_5a79a9060513_21 s allSeen xs⟩
example : tests check_5a79a9060513_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第五十九条（节选）　省、市、县人民政府应当构建并完善县级统筹指导、乡镇（街道）区域联动、村（社区）便民就近的三级养老服务网络，为老年人提供高质量的居家和社区养老服务。
义务履行逐份记录核对
-/
def check_a83ad8cdf931_59 : Rule :=
  ⟨"省、市、县人民政府", .duty, "构建并完善县级统筹指导、乡镇（街道）区域联动、村（社区）便民就近的三级养老服务网络，为老年人提供高质量的居家和社区养老服务"⟩
theorem rule_a83ad8cdf931_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_a83ad8cdf931_59 s allSeen xs = positive check_a83ad8cdf931_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a83ad8cdf931_59 x) ∧
    (review check_a83ad8cdf931_59 s allSeen xs = negative check_a83ad8cdf931_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a83ad8cdf931_59 xs = .no) :=
  ⟨positive_iff check_a83ad8cdf931_59 s allSeen xs, negative_iff check_a83ad8cdf931_59 s allSeen xs⟩
example : tests check_a83ad8cdf931_59 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十一条（节选）　任何单位和个人应如实提供有关资料和情况。
义务履行逐份记录核对
-/
def check_fab2807a45f4_21 : Rule :=
  ⟨"任何单位和个人", .duty, "如实提供有关资料和情况"⟩
theorem rule_fab2807a45f4_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_fab2807a45f4_21 s allSeen xs = positive check_fab2807a45f4_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fab2807a45f4_21 x) ∧
    (review check_fab2807a45f4_21 s allSeen xs = negative check_fab2807a45f4_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fab2807a45f4_21 xs = .no) :=
  ⟨positive_iff check_fab2807a45f4_21 s allSeen xs, negative_iff check_fab2807a45f4_21 s allSeen xs⟩
example : tests check_fab2807a45f4_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十八条（节选）　各级人民政府应制定保护和恢复植被的生态工程规划。
义务履行逐份记录核对
-/
def check_fab2807a45f4_28 : Rule :=
  ⟨"各级人民政府", .duty, "制定保护和恢复植被的生态工程规划"⟩
theorem rule_fab2807a45f4_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_fab2807a45f4_28 s allSeen xs = positive check_fab2807a45f4_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fab2807a45f4_28 x) ∧
    (review check_fab2807a45f4_28 s allSeen xs = negative check_fab2807a45f4_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fab2807a45f4_28 xs = .no) :=
  ⟨positive_iff check_fab2807a45f4_28 s allSeen xs, negative_iff check_fab2807a45f4_28 s allSeen xs⟩
example : tests check_fab2807a45f4_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第三十二条（节选）　各级人民政府应重视气候资源的开发与保护。
义务履行逐份记录核对
-/
def check_fab2807a45f4_32 : Rule :=
  ⟨"各级人民政府", .duty, "重视气候资源的开发与保护"⟩
theorem rule_fab2807a45f4_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_fab2807a45f4_32 s allSeen xs = positive check_fab2807a45f4_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fab2807a45f4_32 x) ∧
    (review check_fab2807a45f4_32 s allSeen xs = negative check_fab2807a45f4_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fab2807a45f4_32 xs = .no) :=
  ⟨positive_iff check_fab2807a45f4_32 s allSeen xs, negative_iff check_fab2807a45f4_32 s allSeen xs⟩
example : tests check_fab2807a45f4_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二十条（节选）　科技成果转化的受益单位，可以从转化该项科技成果所取得的新增留利中，提取一定比例奖励对实施该项科技成果转化成功作出重要贡献的人员。
可选行为逐份记录核对
-/
def check_41c39ffe8a20_20 : Rule :=
  ⟨"科技成果转化的受益单位", .permission, "从转化该项科技成果所取得的新增留利中，提取一定比例奖励对实施该项科技成果转化成功作出重要贡献的人员"⟩
theorem rule_41c39ffe8a20_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_41c39ffe8a20_20 s allSeen xs = positive check_41c39ffe8a20_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41c39ffe8a20_20 x) ∧
    (review check_41c39ffe8a20_20 s allSeen xs = negative check_41c39ffe8a20_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41c39ffe8a20_20 xs = .no) :=
  ⟨positive_iff check_41c39ffe8a20_20 s allSeen xs, negative_iff check_41c39ffe8a20_20 s allSeen xs⟩
example : tests check_41c39ffe8a20_20 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二十一条（节选）　高等学校、科研机构应当规定或与科研人员约定兼职的权利和义务，实行科技人员兼职公示制度。
义务履行逐份记录核对
-/
def check_41c39ffe8a20_21 : Rule :=
  ⟨"高等学校、科研机构", .duty, "规定或与科研人员约定兼职的权利和义务，实行科技人员兼职公示制度"⟩
theorem rule_41c39ffe8a20_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_41c39ffe8a20_21 s allSeen xs = positive check_41c39ffe8a20_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41c39ffe8a20_21 x) ∧
    (review check_41c39ffe8a20_21 s allSeen xs = negative check_41c39ffe8a20_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41c39ffe8a20_21 xs = .no) :=
  ⟨positive_iff check_41c39ffe8a20_21 s allSeen xs, negative_iff check_41c39ffe8a20_21 s allSeen xs⟩
example : tests check_41c39ffe8a20_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第三条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_fb49ccef8641_3 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_fb49ccef8641_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_fb49ccef8641_3 s allSeen xs = positive check_fb49ccef8641_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fb49ccef8641_3 x) ∧
    (review check_fb49ccef8641_3 s allSeen xs = negative check_fb49ccef8641_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fb49ccef8641_3 xs = .no) :=
  ⟨positive_iff check_fb49ccef8641_3 s allSeen xs, negative_iff check_fb49ccef8641_3 s allSeen xs⟩
example : tests check_fb49ccef8641_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第七十条（节选）　常务委员会可以委托有关专门委员会或者常务委员会有关办事机构、工作机构采取召开座谈会等方式，征求对监督议题的意见和建议。
可选行为逐份记录核对
-/
def check_2f9819b82902_70 : Rule :=
  ⟨"常务委员会", .permission, "委托有关专门委员会或者常务委员会有关办事机构、工作机构采取召开座谈会等方式，征求对监督议题的意见和建议"⟩
theorem rule_2f9819b82902_70 (s allSeen : Fact) (xs : List Entry) :
    (review check_2f9819b82902_70 s allSeen xs = positive check_2f9819b82902_70.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2f9819b82902_70 x) ∧
    (review check_2f9819b82902_70 s allSeen xs = negative check_2f9819b82902_70.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2f9819b82902_70 xs = .no) :=
  ⟨positive_iff check_2f9819b82902_70 s allSeen xs, negative_iff check_2f9819b82902_70 s allSeen xs⟩
example : tests check_2f9819b82902_70 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第七条（节选）　省、市、县（区）人民政府应当根据国民经济和社会发展规划、国土空间规划、产业政策以及建设用地和土地利用等实际情况，依照上级下达的土地利用年度计划，编制本级土地利用年度计划。
义务履行逐份记录核对
-/
def check_95eea9813571_7 : Rule :=
  ⟨"省、市、县（区）人民政府", .duty, "根据国民经济和社会发展规划、国土空间规划、产业政策以及建设用地和土地利用等实际情况，依照上级下达的土地利用年度计划，编制本级土地利用年度计划"⟩
theorem rule_95eea9813571_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_95eea9813571_7 s allSeen xs = positive check_95eea9813571_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95eea9813571_7 x) ∧
    (review check_95eea9813571_7 s allSeen xs = negative check_95eea9813571_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95eea9813571_7 xs = .no) :=
  ⟨positive_iff check_95eea9813571_7 s allSeen xs, negative_iff check_95eea9813571_7 s allSeen xs⟩
example : tests check_95eea9813571_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位应当重视培养、选拔女干部。
义务履行逐份记录核对
-/
def check_41c4ef9adeeb_6 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, "重视培养、选拔女干部"⟩
theorem rule_41c4ef9adeeb_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_41c4ef9adeeb_6 s allSeen xs = positive check_41c4ef9adeeb_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_41c4ef9adeeb_6 x) ∧
    (review check_41c4ef9adeeb_6 s allSeen xs = negative check_41c4ef9adeeb_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_41c4ef9adeeb_6 xs = .no) :=
  ⟨positive_iff check_41c4ef9adeeb_6 s allSeen xs, negative_iff check_41c4ef9adeeb_6 s allSeen xs⟩
example : tests check_41c4ef9adeeb_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十四条（节选）　上级工会应当帮助、指导和监督检查企业工会与企业进行平等协商、签订集体合同。
义务履行逐份记录核对
-/
def check_d70e081f13f4_24 : Rule :=
  ⟨"上级工会", .duty, "帮助、指导和监督检查企业工会与企业进行平等协商、签订集体合同"⟩
theorem rule_d70e081f13f4_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_d70e081f13f4_24 s allSeen xs = positive check_d70e081f13f4_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d70e081f13f4_24 x) ∧
    (review check_d70e081f13f4_24 s allSeen xs = negative check_d70e081f13f4_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d70e081f13f4_24 xs = .no) :=
  ⟨positive_iff check_d70e081f13f4_24 s allSeen xs, negative_iff check_d70e081f13f4_24 s allSeen xs⟩
example : tests check_d70e081f13f4_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三十二条（节选）　县级以上各级人民政府可以与同级工会召开联席会议或者采取其他方式，向同级工会通报政府的重要工作部署和涉及职工权益的行政措施，研究解决工会反映的职工群众的意见和要求。
可选行为逐份记录核对
-/
def check_d70e081f13f4_32 : Rule :=
  ⟨"县级以上各级人民政府", .permission, "与同级工会召开联席会议或者采取其他方式，向同级工会通报政府的重要工作部署和涉及职工权益的行政措施，研究解决工会反映的职工群众的意见和要求"⟩
theorem rule_d70e081f13f4_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_d70e081f13f4_32 s allSeen xs = positive check_d70e081f13f4_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d70e081f13f4_32 x) ∧
    (review check_d70e081f13f4_32 s allSeen xs = negative check_d70e081f13f4_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d70e081f13f4_32 xs = .no) :=
  ⟨positive_iff check_d70e081f13f4_32 s allSeen xs, negative_iff check_d70e081f13f4_32 s allSeen xs⟩
example : tests check_d70e081f13f4_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第九条（节选）　省人民代表大会和归侨、侨眷人数较多的市、县人民代表大会应当有适当数量的归侨、侨眷代表。
义务履行逐份记录核对
-/
def check_81124c499603_9 : Rule :=
  ⟨"省人民代表大会和归侨、侨眷人数较多的市、县人民代表大会", .duty, "有适当数量的归侨、侨眷代表"⟩
theorem rule_81124c499603_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_81124c499603_9 s allSeen xs = positive check_81124c499603_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81124c499603_9 x) ∧
    (review check_81124c499603_9 s allSeen xs = negative check_81124c499603_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81124c499603_9 xs = .no) :=
  ⟨positive_iff check_81124c499603_9 s allSeen xs, negative_iff check_81124c499603_9 s allSeen xs⟩
example : tests check_81124c499603_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第八条（节选）　学校及其他教育机构，应根据上级有关部门确定的教师编制、教师职务结构比例，依照国家和省制定的教师职务条件及有关规定聘任教师。
义务履行逐份记录核对
-/
def check_1f943f699e04_8 : Rule :=
  ⟨"学校及其他教育机构", .duty, "根据上级有关部门确定的教师编制、教师职务结构比例，依照国家和省制定的教师职务条件及有关规定聘任教师"⟩
theorem rule_1f943f699e04_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_8 s allSeen xs = positive check_1f943f699e04_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_8 x) ∧
    (review check_1f943f699e04_8 s allSeen xs = negative check_1f943f699e04_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_8 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_8 s allSeen xs, negative_iff check_1f943f699e04_8 s allSeen xs⟩
example : tests check_1f943f699e04_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十条（节选）　省、市教育行政部门应根据本级人民政府行政区域内教师需求总量和地区分布情况，制定或者修订师资培养的规划和年度计划，逐步实现行政区域间和学科间师资的供需平衡。
义务履行逐份记录核对
-/
def check_1f943f699e04_10 : Rule :=
  ⟨"省、市教育行政部门", .duty, "根据本级人民政府行政区域内教师需求总量和地区分布情况，制定或者修订师资培养的规划和年度计划，逐步实现行政区域间和学科间师资的供需平衡"⟩
theorem rule_1f943f699e04_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_10 s allSeen xs = positive check_1f943f699e04_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_10 x) ∧
    (review check_1f943f699e04_10 s allSeen xs = negative check_1f943f699e04_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_10 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_10 s allSeen xs, negative_iff check_1f943f699e04_10 s allSeen xs⟩
example : tests check_1f943f699e04_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十一条（节选）　省、市人民政府应根据教育事业发展需要和国家标准建设师范院校。
义务履行逐份记录核对
-/
def check_1f943f699e04_11 : Rule :=
  ⟨"省、市人民政府", .duty, "根据教育事业发展需要和国家标准建设师范院校"⟩
theorem rule_1f943f699e04_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_11 s allSeen xs = positive check_1f943f699e04_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_11 x) ∧
    (review check_1f943f699e04_11 s allSeen xs = negative check_1f943f699e04_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_11 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_11 s allSeen xs, negative_iff check_1f943f699e04_11 s allSeen xs⟩
example : tests check_1f943f699e04_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十四条（节选）　省、市、县人民政府应增加对教师进修院校和培训基地的投入，并设立专项经费，保证培训需要。
义务履行逐份记录核对
-/
def check_1f943f699e04_14 : Rule :=
  ⟨"省、市、县人民政府", .duty, "增加对教师进修院校和培训基地的投入，并设立专项经费，保证培训需要"⟩
theorem rule_1f943f699e04_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_14 s allSeen xs = positive check_1f943f699e04_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_14 x) ∧
    (review check_1f943f699e04_14 s allSeen xs = negative check_1f943f699e04_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_14 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_14 s allSeen xs, negative_iff check_1f943f699e04_14 s allSeen xs⟩
example : tests check_1f943f699e04_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十七条（节选）　省、市、县教育行政部门应按照管理权限分别制定高等学校、中等职业学校、中小学及幼儿园教师考核的原则、内容、标准、程序和方法，并对考核工作进行指导、监督。
义务履行逐份记录核对
-/
def check_1f943f699e04_17 : Rule :=
  ⟨"省、市、县教育行政部门", .duty, "按照管理权限分别制定高等学校、中等职业学校、中小学及幼儿园教师考核的原则、内容、标准、程序和方法，并对考核工作进行指导、监督"⟩
theorem rule_1f943f699e04_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_17 s allSeen xs = positive check_1f943f699e04_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_17 x) ∧
    (review check_1f943f699e04_17 s allSeen xs = negative check_1f943f699e04_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_17 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_17 s allSeen xs, negative_iff check_1f943f699e04_17 s allSeen xs⟩
example : tests check_1f943f699e04_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十条（节选）　省、市和有条件的县人民政府应按国家有关规定建立教育或教师奖励基金组织，募集奖励基金，用于对教师的奖励、培训等活动。
义务履行逐份记录核对
-/
def check_1f943f699e04_20 : Rule :=
  ⟨"省、市和有条件的县人民政府", .duty, "按国家有关规定建立教育或教师奖励基金组织，募集奖励基金，用于对教师的奖励、培训等活动"⟩
theorem rule_1f943f699e04_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f943f699e04_20 s allSeen xs = positive check_1f943f699e04_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f943f699e04_20 x) ∧
    (review check_1f943f699e04_20 s allSeen xs = negative check_1f943f699e04_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f943f699e04_20 xs = .no) :=
  ⟨positive_iff check_1f943f699e04_20 s allSeen xs, negative_iff check_1f943f699e04_20 s allSeen xs⟩
example : tests check_1f943f699e04_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第四条（节选）　乡人民政府不得干预依法属于村民自治范围内的事项。
禁止行为逐份记录核对
-/
def check_c28e43681fd5_4 : Rule :=
  ⟨"乡人民政府", .ban, "干预依法属于村民自治范围内的事项"⟩
theorem rule_c28e43681fd5_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_c28e43681fd5_4 s allSeen xs = positive check_c28e43681fd5_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c28e43681fd5_4 x) ∧
    (review check_c28e43681fd5_4 s allSeen xs = negative check_c28e43681fd5_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c28e43681fd5_4 xs = .no) :=
  ⟨positive_iff check_c28e43681fd5_4 s allSeen xs, negative_iff check_c28e43681fd5_4 s allSeen xs⟩
example : tests check_c28e43681fd5_4 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十一条（节选）　省、市、县人民政府和有关部门应当推广残疾人群众性体育健身项目，增强残疾人体质。
义务履行逐份记录核对
-/
def check_2bc7a145b9b5_21 : Rule :=
  ⟨"省、市、县人民政府和有关部门", .duty, "推广残疾人群众性体育健身项目，增强残疾人体质"⟩
theorem rule_2bc7a145b9b5_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_2bc7a145b9b5_21 s allSeen xs = positive check_2bc7a145b9b5_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2bc7a145b9b5_21 x) ∧
    (review check_2bc7a145b9b5_21 s allSeen xs = negative check_2bc7a145b9b5_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2bc7a145b9b5_21 xs = .no) :=
  ⟨positive_iff check_2bc7a145b9b5_21 s allSeen xs, negative_iff check_2bc7a145b9b5_21 s allSeen xs⟩
example : tests check_2bc7a145b9b5_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十三条（节选）　省、市的财政、中小企业、科技等部门应当在政策、资金、技术等方面扶持自治县发展非公有制经济；
义务履行逐份记录核对
-/
def check_4d8ffbd0de34_13 : Rule :=
  ⟨"省、市的财政、中小企业、科技等部门", .duty, "在政策、资金、技术等方面扶持自治县发展非公有制经济"⟩
theorem rule_4d8ffbd0de34_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_4d8ffbd0de34_13 s allSeen xs = positive check_4d8ffbd0de34_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4d8ffbd0de34_13 x) ∧
    (review check_4d8ffbd0de34_13 s allSeen xs = negative check_4d8ffbd0de34_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4d8ffbd0de34_13 xs = .no) :=
  ⟨positive_iff check_4d8ffbd0de34_13 s allSeen xs, negative_iff check_4d8ffbd0de34_13 s allSeen xs⟩
example : tests check_4d8ffbd0de34_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第二十七条（节选）　水行政主管部门应当设专人负责防汛办事机构的日常工作。
义务履行逐份记录核对
-/
def check_74cae7631d21_27 : Rule :=
  ⟨"水行政主管部门", .duty, "设专人负责防汛办事机构的日常工作"⟩
theorem rule_74cae7631d21_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_74cae7631d21_27 s allSeen xs = positive check_74cae7631d21_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_74cae7631d21_27 x) ∧
    (review check_74cae7631d21_27 s allSeen xs = negative check_74cae7631d21_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_74cae7631d21_27 xs = .no) :=
  ⟨positive_iff check_74cae7631d21_27 s allSeen xs, negative_iff check_74cae7631d21_27 s allSeen xs⟩
example : tests check_74cae7631d21_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三十一条（节选）　普通高等学校、职业（技工）院校应当开设就业创业指导课程，推进毕业生就业创业服务信息网络建设，逐步实现与公共就业服务机构联网和信息共享。
义务履行逐份记录核对
-/
def check_baf4a6cf44c1_31 : Rule :=
  ⟨"普通高等学校、职业（技工）院校", .duty, "开设就业创业指导课程，推进毕业生就业创业服务信息网络建设，逐步实现与公共就业服务机构联网和信息共享"⟩
theorem rule_baf4a6cf44c1_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_baf4a6cf44c1_31 s allSeen xs = positive check_baf4a6cf44c1_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_baf4a6cf44c1_31 x) ∧
    (review check_baf4a6cf44c1_31 s allSeen xs = negative check_baf4a6cf44c1_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_baf4a6cf44c1_31 xs = .no) :=
  ⟨positive_iff check_baf4a6cf44c1_31 s allSeen xs, negative_iff check_baf4a6cf44c1_31 s allSeen xs⟩
example : tests check_baf4a6cf44c1_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第十三条（节选）　国家机关不得为当事人指定中介组织。
禁止行为逐份记录核对
-/
def check_08781e342b86_13 : Rule :=
  ⟨"国家机关", .ban, "为当事人指定中介组织"⟩
theorem rule_08781e342b86_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_08781e342b86_13 s allSeen xs = positive check_08781e342b86_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_08781e342b86_13 x) ∧
    (review check_08781e342b86_13 s allSeen xs = negative check_08781e342b86_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_08781e342b86_13 xs = .no) :=
  ⟨positive_iff check_08781e342b86_13 s allSeen xs, negative_iff check_08781e342b86_13 s allSeen xs⟩
example : tests check_08781e342b86_13 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第十五条（节选）　中介组织应当在其营业场所显著位置悬挂营业执照、税务登记证件、中介组织及其从业人员的资质（资格）证、执业许可证；
义务履行逐份记录核对
-/
def check_08781e342b86_15 : Rule :=
  ⟨"中介组织", .duty, "在其营业场所显著位置悬挂营业执照、税务登记证件、中介组织及其从业人员的资质（资格）证、执业许可证"⟩
theorem rule_08781e342b86_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_08781e342b86_15 s allSeen xs = positive check_08781e342b86_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_08781e342b86_15 x) ∧
    (review check_08781e342b86_15 s allSeen xs = negative check_08781e342b86_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_08781e342b86_15 xs = .no) :=
  ⟨positive_iff check_08781e342b86_15 s allSeen xs, negative_iff check_08781e342b86_15 s allSeen xs⟩
example : tests check_08781e342b86_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第四十条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_af4bfef039e4_40 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_af4bfef039e4_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_af4bfef039e4_40 s allSeen xs = positive check_af4bfef039e4_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af4bfef039e4_40 x) ∧
    (review check_af4bfef039e4_40 s allSeen xs = negative check_af4bfef039e4_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af4bfef039e4_40 xs = .no) :=
  ⟨positive_iff check_af4bfef039e4_40 s allSeen xs, negative_iff check_af4bfef039e4_40 s allSeen xs⟩
example : tests check_af4bfef039e4_40 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十二条（节选）　建设监理单位必须按其资质等级承担相应的监理项目；
义务履行逐份记录核对
-/
def check_9b8b0c46fd08_22 : Rule :=
  ⟨"建设监理单位", .duty, "按其资质等级承担相应的监理项目"⟩
theorem rule_9b8b0c46fd08_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b8b0c46fd08_22 s allSeen xs = positive check_9b8b0c46fd08_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b8b0c46fd08_22 x) ∧
    (review check_9b8b0c46fd08_22 s allSeen xs = negative check_9b8b0c46fd08_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b8b0c46fd08_22 xs = .no) :=
  ⟨positive_iff check_9b8b0c46fd08_22 s allSeen xs, negative_iff check_9b8b0c46fd08_22 s allSeen xs⟩
example : tests check_9b8b0c46fd08_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第七条（节选）　民族乡人民政府配备工作人员，应当尽量配备建乡的民族和其他少数民族人员。
义务履行逐份记录核对
-/
def check_9c78eff26d9c_7 : Rule :=
  ⟨"民族乡人民政府配备工作人员", .duty, "尽量配备建乡的民族和其他少数民族人员"⟩
theorem rule_9c78eff26d9c_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_9c78eff26d9c_7 s allSeen xs = positive check_9c78eff26d9c_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9c78eff26d9c_7 x) ∧
    (review check_9c78eff26d9c_7 s allSeen xs = negative check_9c78eff26d9c_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9c78eff26d9c_7 xs = .no) :=
  ⟨positive_iff check_9c78eff26d9c_7 s allSeen xs, negative_iff check_9c78eff26d9c_7 s allSeen xs⟩
example : tests check_9c78eff26d9c_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当对其工作场所、营业场所或者服务区域内的不文明行为进行劝阻、制止。
义务履行逐份记录核对
-/
def check_20b8f0a91543_32 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .duty, "对其工作场所、营业场所或者服务区域内的不文明行为进行劝阻、制止"⟩
theorem rule_20b8f0a91543_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_20b8f0a91543_32 s allSeen xs = positive check_20b8f0a91543_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_20b8f0a91543_32 x) ∧
    (review check_20b8f0a91543_32 s allSeen xs = negative check_20b8f0a91543_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_20b8f0a91543_32 xs = .no) :=
  ⟨positive_iff check_20b8f0a91543_32 s allSeen xs, negative_iff check_20b8f0a91543_32 s allSeen xs⟩
example : tests check_20b8f0a91543_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第七条（节选）　县级以上渔业行政主管部门应当有计划地组织科研、教学和生产单位选育水产优良新品种；
义务履行逐份记录核对
-/
def check_24cfc3f36006_7 : Rule :=
  ⟨"县级以上渔业行政主管部门", .duty, "有计划地组织科研、教学和生产单位选育水产优良新品种"⟩
theorem rule_24cfc3f36006_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_24cfc3f36006_7 s allSeen xs = positive check_24cfc3f36006_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_24cfc3f36006_7 x) ∧
    (review check_24cfc3f36006_7 s allSeen xs = negative check_24cfc3f36006_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_24cfc3f36006_7 xs = .no) :=
  ⟨positive_iff check_24cfc3f36006_7 s allSeen xs, negative_iff check_24cfc3f36006_7 s allSeen xs⟩
example : tests check_24cfc3f36006_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三十二条（节选）　省、市、县人民政府应当根据农村不同区位条件、村庄人口聚集程度、污水产生规模等，科学确定乡村生活污水处理模式，推动城镇污水管网向周边村庄延伸覆盖；
义务履行逐份记录核对
-/
def check_759fe2726129_32 : Rule :=
  ⟨"省、市、县人民政府", .duty, "根据农村不同区位条件、村庄人口聚集程度、污水产生规模等，科学确定乡村生活污水处理模式，推动城镇污水管网向周边村庄延伸覆盖"⟩
theorem rule_759fe2726129_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_759fe2726129_32 s allSeen xs = positive check_759fe2726129_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_759fe2726129_32 x) ∧
    (review check_759fe2726129_32 s allSeen xs = negative check_759fe2726129_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_759fe2726129_32 xs = .no) :=
  ⟨positive_iff check_759fe2726129_32 s allSeen xs, negative_iff check_759fe2726129_32 s allSeen xs⟩
example : tests check_759fe2726129_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第十五条（节选）　河长制办公室应当根据需要召开会议，协调推进具体工作事项。
义务履行逐份记录核对
-/
def check_a4039624d036_15 : Rule :=
  ⟨"河长制办公室", .duty, "根据需要召开会议，协调推进具体工作事项"⟩
theorem rule_a4039624d036_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_a4039624d036_15 s allSeen xs = positive check_a4039624d036_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a4039624d036_15 x) ∧
    (review check_a4039624d036_15 s allSeen xs = negative check_a4039624d036_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a4039624d036_15 xs = .no) :=
  ⟨positive_iff check_a4039624d036_15 s allSeen xs, negative_iff check_a4039624d036_15 s allSeen xs⟩
example : tests check_a4039624d036_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十一条（节选）　清真食品生产经营单位和个人，应当在生产经营场所的显著位置悬挂《清真食品生产经营许可证》和统一清真标志。
义务履行逐份记录核对
-/
def check_1fad915e71b0_11 : Rule :=
  ⟨"清真食品生产经营单位和个人", .duty, "在生产经营场所的显著位置悬挂《清真食品生产经营许可证》和统一清真标志"⟩
theorem rule_1fad915e71b0_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_1fad915e71b0_11 s allSeen xs = positive check_1fad915e71b0_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1fad915e71b0_11 x) ∧
    (review check_1fad915e71b0_11 s allSeen xs = negative check_1fad915e71b0_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1fad915e71b0_11 xs = .no) :=
  ⟨positive_iff check_1fad915e71b0_11 s allSeen xs, negative_iff check_1fad915e71b0_11 s allSeen xs⟩
example : tests check_1fad915e71b0_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第七条（节选）　乡镇人民政府、街道办事处及各机关、团体、企业、事业单位应当指定人员，负责爱国卫生工作。
义务履行逐份记录核对
-/
def check_e67428e3329d_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处及各机关、团体、企业、事业单位", .duty, "指定人员，负责爱国卫生工作"⟩
theorem rule_e67428e3329d_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_e67428e3329d_7 s allSeen xs = positive check_e67428e3329d_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e67428e3329d_7 x) ∧
    (review check_e67428e3329d_7 s allSeen xs = negative check_e67428e3329d_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e67428e3329d_7 xs = .no) :=
  ⟨positive_iff check_e67428e3329d_7 s allSeen xs, negative_iff check_e67428e3329d_7 s allSeen xs⟩
example : tests check_e67428e3329d_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第十二条（节选）　省、朝阳市和牛河梁遗址所在地县级人民政府应当引导、鼓励牛河梁遗址保护范围内的居民调整农业产业结构，改善生态环境。
义务履行逐份记录核对
-/
def check_0d324779ffc9_12 : Rule :=
  ⟨"省、朝阳市和牛河梁遗址所在地县级人民政府", .duty, "引导、鼓励牛河梁遗址保护范围内的居民调整农业产业结构，改善生态环境"⟩
theorem rule_0d324779ffc9_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_0d324779ffc9_12 s allSeen xs = positive check_0d324779ffc9_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0d324779ffc9_12 x) ∧
    (review check_0d324779ffc9_12 s allSeen xs = negative check_0d324779ffc9_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0d324779ffc9_12 xs = .no) :=
  ⟨positive_iff check_0d324779ffc9_12 s allSeen xs, negative_iff check_0d324779ffc9_12 s allSeen xs⟩
example : tests check_0d324779ffc9_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第二十八条（节选）　业主大会应当在业主大会议事规则中约定车位、摊位等特定空间是否计入用于确定业主投票权数的专有部分面积。
义务履行逐份记录核对
-/
def check_c717c743a0b1_28 : Rule :=
  ⟨"业主大会", .duty, "在业主大会议事规则中约定车位、摊位等特定空间是否计入用于确定业主投票权数的专有部分面积"⟩
theorem rule_c717c743a0b1_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_c717c743a0b1_28 s allSeen xs = positive check_c717c743a0b1_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c717c743a0b1_28 x) ∧
    (review check_c717c743a0b1_28 s allSeen xs = negative check_c717c743a0b1_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c717c743a0b1_28 xs = .no) :=
  ⟨positive_iff check_c717c743a0b1_28 s allSeen xs, negative_iff check_c717c743a0b1_28 s allSeen xs⟩
example : tests check_c717c743a0b1_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八十一条（节选）　县物业行政主管部门、街道办事处或者乡镇人民政府应当督促、指导老旧住宅区成立业主大会，选举业主委员会，实行物业服务企业管理或者业主自行管理。
义务履行逐份记录核对
-/
def check_c717c743a0b1_81 : Rule :=
  ⟨"县物业行政主管部门、街道办事处或者乡镇人民政府", .duty, "督促、指导老旧住宅区成立业主大会，选举业主委员会，实行物业服务企业管理或者业主自行管理"⟩
theorem rule_c717c743a0b1_81 (s allSeen : Fact) (xs : List Entry) :
    (review check_c717c743a0b1_81 s allSeen xs = positive check_c717c743a0b1_81.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c717c743a0b1_81 x) ∧
    (review check_c717c743a0b1_81 s allSeen xs = negative check_c717c743a0b1_81.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c717c743a0b1_81 xs = .no) :=
  ⟨positive_iff check_c717c743a0b1_81 s allSeen xs, negative_iff check_c717c743a0b1_81 s allSeen xs⟩
example : tests check_c717c743a0b1_81 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第十九条（节选）　人民法院应当根据国家关于知识产权案件跨区域审理和法院案件指定管辖的相关规定，通过繁简分流、在线诉讼等方式，提高知识产权案件审判质量和效率。
义务履行逐份记录核对
-/
def check_250f920bf3a6_19 : Rule :=
  ⟨"人民法院", .duty, "根据国家关于知识产权案件跨区域审理和法院案件指定管辖的相关规定，通过繁简分流、在线诉讼等方式，提高知识产权案件审判质量和效率"⟩
theorem rule_250f920bf3a6_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_250f920bf3a6_19 s allSeen xs = positive check_250f920bf3a6_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_250f920bf3a6_19 x) ∧
    (review check_250f920bf3a6_19 s allSeen xs = negative check_250f920bf3a6_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_250f920bf3a6_19 xs = .no) :=
  ⟨positive_iff check_250f920bf3a6_19 s allSeen xs, negative_iff check_250f920bf3a6_19 s allSeen xs⟩
example : tests check_250f920bf3a6_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十七条（节选）　省、市、县人民政府应当确保为参加养老保险的老年人按时足额发放养老金。
义务履行逐份记录核对
-/
def check_02b3454c6206_17 : Rule :=
  ⟨"省、市、县人民政府", .duty, "确保为参加养老保险的老年人按时足额发放养老金"⟩
theorem rule_02b3454c6206_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_02b3454c6206_17 s allSeen xs = positive check_02b3454c6206_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_02b3454c6206_17 x) ∧
    (review check_02b3454c6206_17 s allSeen xs = negative check_02b3454c6206_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_02b3454c6206_17 xs = .no) :=
  ⟨positive_iff check_02b3454c6206_17 s allSeen xs, negative_iff check_02b3454c6206_17 s allSeen xs⟩
example : tests check_02b3454c6206_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第十五条（节选）　省、市、县人民政府应当加强对其所属行政审批部门、行业主管部门的监督，依法受理和查处中介服务机构或者申请人的投诉和举报，并将查处结果书面告知当事人。
义务履行逐份记录核对
-/
def check_01a393f85d34_15 : Rule :=
  ⟨"省、市、县人民政府", .duty, "加强对其所属行政审批部门、行业主管部门的监督，依法受理和查处中介服务机构或者申请人的投诉和举报，并将查处结果书面告知当事人"⟩
theorem rule_01a393f85d34_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_01a393f85d34_15 s allSeen xs = positive check_01a393f85d34_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01a393f85d34_15 x) ∧
    (review check_01a393f85d34_15 s allSeen xs = negative check_01a393f85d34_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01a393f85d34_15 xs = .no) :=
  ⟨positive_iff check_01a393f85d34_15 s allSeen xs, negative_iff check_01a393f85d34_15 s allSeen xs⟩
example : tests check_01a393f85d34_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第九条（节选）　计量检定机构应当自接到受检计量器具之日起连续7个工作日内完成检定工作；
义务履行逐份记录核对
-/
def check_f7b27afeea21_9 : Rule :=
  ⟨"计量检定机构", .duty, "自接到受检计量器具之日起连续7个工作日内完成检定工作"⟩
theorem rule_f7b27afeea21_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_f7b27afeea21_9 s allSeen xs = positive check_f7b27afeea21_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f7b27afeea21_9 x) ∧
    (review check_f7b27afeea21_9 s allSeen xs = negative check_f7b27afeea21_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f7b27afeea21_9 xs = .no) :=
  ⟨positive_iff check_f7b27afeea21_9 s allSeen xs, negative_iff check_f7b27afeea21_9 s allSeen xs⟩
example : tests check_f7b27afeea21_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十二条（节选）　企业、事业单位应当配备与生产、科研、经营相适应的计量检测设施，制定具体的管理办法和规章制度，保证计量数据准确可靠。
义务履行逐份记录核对
-/
def check_f7b27afeea21_22 : Rule :=
  ⟨"企业、事业单位", .duty, "配备与生产、科研、经营相适应的计量检测设施，制定具体的管理办法和规章制度，保证计量数据准确可靠"⟩
theorem rule_f7b27afeea21_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_f7b27afeea21_22 s allSeen xs = positive check_f7b27afeea21_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f7b27afeea21_22 x) ∧
    (review check_f7b27afeea21_22 s allSeen xs = negative check_f7b27afeea21_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f7b27afeea21_22 xs = .no) :=
  ⟨positive_iff check_f7b27afeea21_22 s allSeen xs, negative_iff check_f7b27afeea21_22 s allSeen xs⟩
example : tests check_f7b27afeea21_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十六条（节选）　货运经营者应当进入货运站场停车待货。
义务履行逐份记录核对
-/
def check_6d5bdf5144eb_16 : Rule :=
  ⟨"货运经营者", .duty, "进入货运站场停车待货"⟩
theorem rule_6d5bdf5144eb_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_6d5bdf5144eb_16 s allSeen xs = positive check_6d5bdf5144eb_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6d5bdf5144eb_16 x) ∧
    (review check_6d5bdf5144eb_16 s allSeen xs = negative check_6d5bdf5144eb_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6d5bdf5144eb_16 xs = .no) :=
  ⟨positive_iff check_6d5bdf5144eb_16 s allSeen xs, negative_iff check_6d5bdf5144eb_16 s allSeen xs⟩
example : tests check_6d5bdf5144eb_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十四条（节选）　省、市、县人民政府财政部门应当在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人民代表大会有关专门委员会进行初步审查；
义务履行逐份记录核对
-/
def check_1310e570443d_14 : Rule :=
  ⟨"省、市、县人民政府财政部门", .duty, "在本级人民代表大会会议举行的三十日前，将本级预算草案的初步方案提交本级人民代表大会有关专门委员会进行初步审查"⟩
theorem rule_1310e570443d_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_1310e570443d_14 s allSeen xs = positive check_1310e570443d_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1310e570443d_14 x) ∧
    (review check_1310e570443d_14 s allSeen xs = negative check_1310e570443d_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1310e570443d_14 xs = .no) :=
  ⟨positive_iff check_1310e570443d_14 s allSeen xs, negative_iff check_1310e570443d_14 s allSeen xs⟩
example : tests check_1310e570443d_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十六条（节选）　省、市、县人民代表大会及其常务委员会应当围绕政府预算草案、预算调整方案、决算草案的审查和批准以及预算执行监督，加强对政府债务的审查监督。
义务履行逐份记录核对
-/
def check_1310e570443d_36 : Rule :=
  ⟨"省、市、县人民代表大会及其常务委员会", .duty, "围绕政府预算草案、预算调整方案、决算草案的审查和批准以及预算执行监督，加强对政府债务的审查监督"⟩
theorem rule_1310e570443d_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_1310e570443d_36 s allSeen xs = positive check_1310e570443d_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1310e570443d_36 x) ∧
    (review check_1310e570443d_36 s allSeen xs = negative check_1310e570443d_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1310e570443d_36 xs = .no) :=
  ⟨positive_iff check_1310e570443d_36 s allSeen xs, negative_iff check_1310e570443d_36 s allSeen xs⟩
example : tests check_1310e570443d_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十五条（节选）　县市场监督管理部门应当对集中交易市场以及展销会等进行食品安全监督管理和指导。
义务履行逐份记录核对
-/
def check_7eb974fe22eb_25 : Rule :=
  ⟨"县市场监督管理部门", .duty, "对集中交易市场以及展销会等进行食品安全监督管理和指导"⟩
theorem rule_7eb974fe22eb_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_7eb974fe22eb_25 s allSeen xs = positive check_7eb974fe22eb_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7eb974fe22eb_25 x) ∧
    (review check_7eb974fe22eb_25 s allSeen xs = negative check_7eb974fe22eb_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7eb974fe22eb_25 xs = .no) :=
  ⟨positive_iff check_7eb974fe22eb_25 s allSeen xs, negative_iff check_7eb974fe22eb_25 s allSeen xs⟩
example : tests check_7eb974fe22eb_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
