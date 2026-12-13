import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十九条（节选）　省有关单位、各片区管理机构应当真实、准确、完整、及时报送有关统计资料。
义务履行逐份记录核对
-/
def check_9698b9dfea35_19 : Rule :=
  ⟨"省有关单位、各片区管理机构", .duty, "真实、准确、完整、及时报送有关统计资料"⟩
theorem rule_9698b9dfea35_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_9698b9dfea35_19 s allSeen xs = positive check_9698b9dfea35_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9698b9dfea35_19 x) ∧
    (review check_9698b9dfea35_19 s allSeen xs = negative check_9698b9dfea35_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9698b9dfea35_19 xs = .no) :=
  ⟨positive_iff check_9698b9dfea35_19 s allSeen xs, negative_iff check_9698b9dfea35_19 s allSeen xs⟩
example : tests check_9698b9dfea35_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第二十六条（节选）　各代表团应当按照会议日程进行审议。
义务履行逐份记录核对
-/
def check_718df954bca4_26 : Rule :=
  ⟨"各代表团", .duty, "按照会议日程进行审议"⟩
theorem rule_718df954bca4_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_718df954bca4_26 s allSeen xs = positive check_718df954bca4_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_718df954bca4_26 x) ∧
    (review check_718df954bca4_26 s allSeen xs = negative check_718df954bca4_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_718df954bca4_26 xs = .no) :=
  ⟨positive_iff check_718df954bca4_26 s allSeen xs, negative_iff check_718df954bca4_26 s allSeen xs⟩
example : tests check_718df954bca4_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第九条（节选）　县级以下一定区域内或者行业内若干小微企业，可以通过选举代表联合建立区域、行业职工代表大会制度。
可选行为逐份记录核对
-/
def check_a57eea822575_9 : Rule :=
  ⟨"县级以下一定区域内或者行业内若干小微企业", .permission, "通过选举代表联合建立区域、行业职工代表大会制度"⟩
theorem rule_a57eea822575_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_a57eea822575_9 s allSeen xs = positive check_a57eea822575_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a57eea822575_9 x) ∧
    (review check_a57eea822575_9 s allSeen xs = negative check_a57eea822575_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a57eea822575_9 xs = .no) :=
  ⟨positive_iff check_a57eea822575_9 s allSeen xs, negative_iff check_a57eea822575_9 s allSeen xs⟩
example : tests check_a57eea822575_9 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十二条（节选）　企业应当确定相应机构或者专人负责企业事务公开的日常工作。
义务履行逐份记录核对
-/
def check_a57eea822575_32 : Rule :=
  ⟨"企业", .duty, "确定相应机构或者专人负责企业事务公开的日常工作"⟩
theorem rule_a57eea822575_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_a57eea822575_32 s allSeen xs = positive check_a57eea822575_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a57eea822575_32 x) ∧
    (review check_a57eea822575_32 s allSeen xs = negative check_a57eea822575_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a57eea822575_32 xs = .no) :=
  ⟨positive_iff check_a57eea822575_32 s allSeen xs, negative_iff check_a57eea822575_32 s allSeen xs⟩
example : tests check_a57eea822575_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十三条（节选）　预拌混凝土、预拌砂浆和水泥制品（构件）生产企业应当全部使用散装水泥。
义务履行逐份记录核对
-/
def check_ac211aa3058c_23 : Rule :=
  ⟨"预拌混凝土、预拌砂浆和水泥制品（构件）生产企业", .duty, "全部使用散装水泥"⟩
theorem rule_ac211aa3058c_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_ac211aa3058c_23 s allSeen xs = positive check_ac211aa3058c_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ac211aa3058c_23 x) ∧
    (review check_ac211aa3058c_23 s allSeen xs = negative check_ac211aa3058c_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ac211aa3058c_23 xs = .no) :=
  ⟨positive_iff check_ac211aa3058c_23 s allSeen xs, negative_iff check_ac211aa3058c_23 s allSeen xs⟩
example : tests check_ac211aa3058c_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第五条（节选）　各级检察机关和监察机关应及时办理公民的举报，并将办理情况告知署名举报人。
义务履行逐份记录核对
-/
def check_16e73e429b23_5 : Rule :=
  ⟨"各级检察机关和监察机关", .duty, "及时办理公民的举报，并将办理情况告知署名举报人"⟩
theorem rule_16e73e429b23_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_16e73e429b23_5 s allSeen xs = positive check_16e73e429b23_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_16e73e429b23_5 x) ∧
    (review check_16e73e429b23_5 s allSeen xs = negative check_16e73e429b23_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_16e73e429b23_5 xs = .no) :=
  ⟨positive_iff check_16e73e429b23_5 s allSeen xs, negative_iff check_16e73e429b23_5 s allSeen xs⟩
example : tests check_16e73e429b23_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十七条（节选）　地方各级人民代表大会常务委员会应支持、监督地方各级人民政府和检察机关依法制裁打击报复举报人的行为，切实保护举报人的合法权益。
义务履行逐份记录核对
-/
def check_16e73e429b23_17 : Rule :=
  ⟨"地方各级人民代表大会常务委员会", .duty, "支持、监督地方各级人民政府和检察机关依法制裁打击报复举报人的行为，切实保护举报人的合法权益"⟩
theorem rule_16e73e429b23_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_16e73e429b23_17 s allSeen xs = positive check_16e73e429b23_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_16e73e429b23_17 x) ∧
    (review check_16e73e429b23_17 s allSeen xs = negative check_16e73e429b23_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_16e73e429b23_17 xs = .no) :=
  ⟨positive_iff check_16e73e429b23_17 s allSeen xs, negative_iff check_16e73e429b23_17 s allSeen xs⟩
example : tests check_16e73e429b23_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第四条（节选）　各级人民政府应加强对义务植树工作的领导，把义务植树工作纳入国民经济和社会发展规划。
义务履行逐份记录核对
-/
def check_79391f39f5c7_4 : Rule :=
  ⟨"各级人民政府", .duty, "加强对义务植树工作的领导，把义务植树工作纳入国民经济和社会发展规划"⟩
theorem rule_79391f39f5c7_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_79391f39f5c7_4 s allSeen xs = positive check_79391f39f5c7_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79391f39f5c7_4 x) ∧
    (review check_79391f39f5c7_4 s allSeen xs = negative check_79391f39f5c7_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79391f39f5c7_4 xs = .no) :=
  ⟨positive_iff check_79391f39f5c7_4 s allSeen xs, negative_iff check_79391f39f5c7_4 s allSeen xs⟩
example : tests check_79391f39f5c7_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第六条（节选）　各级人民政府应鼓励单位和个人义务种植纪念树，营造纪念林，并提供植树场所。
义务履行逐份记录核对
-/
def check_79391f39f5c7_6 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励单位和个人义务种植纪念树，营造纪念林，并提供植树场所"⟩
theorem rule_79391f39f5c7_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_79391f39f5c7_6 s allSeen xs = positive check_79391f39f5c7_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79391f39f5c7_6 x) ∧
    (review check_79391f39f5c7_6 s allSeen xs = negative check_79391f39f5c7_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79391f39f5c7_6 xs = .no) :=
  ⟨positive_iff check_79391f39f5c7_6 s allSeen xs, negative_iff check_79391f39f5c7_6 s allSeen xs⟩
example : tests check_79391f39f5c7_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十六条（节选）　各级农村能源主管部门和技术推广机构应当有计划地对农村能源技术推广人员进行技术培训，提高业务水平。
义务履行逐份记录核对
-/
def check_4d620c48defe_26 : Rule :=
  ⟨"各级农村能源主管部门和技术推广机构", .duty, "有计划地对农村能源技术推广人员进行技术培训，提高业务水平"⟩
theorem rule_4d620c48defe_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_4d620c48defe_26 s allSeen xs = positive check_4d620c48defe_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4d620c48defe_26 x) ∧
    (review check_4d620c48defe_26 s allSeen xs = negative check_4d620c48defe_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4d620c48defe_26 xs = .no) :=
  ⟨positive_iff check_4d620c48defe_26 s allSeen xs, negative_iff check_4d620c48defe_26 s allSeen xs⟩
example : tests check_4d620c48defe_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第三十二条（节选）　马鞍山市人民政府可以依照本条例制定实施细则。
可选行为逐份记录核对
-/
def check_a3468dc7078a_32 : Rule :=
  ⟨"马鞍山市人民政府", .permission, "依照本条例制定实施细则"⟩
theorem rule_a3468dc7078a_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_a3468dc7078a_32 s allSeen xs = positive check_a3468dc7078a_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a3468dc7078a_32 x) ∧
    (review check_a3468dc7078a_32 s allSeen xs = negative check_a3468dc7078a_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a3468dc7078a_32 xs = .no) :=
  ⟨positive_iff check_a3468dc7078a_32 s allSeen xs, negative_iff check_a3468dc7078a_32 s allSeen xs⟩
example : tests check_a3468dc7078a_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十三条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级常务委员会提出报告专项工作的要求，或者提出对有关法律法规实施情况进行检查的建议。
可选行为逐份记录核对
-/
def check_4c700194e7f5_13 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院", .permission, "向本级常务委员会提出报告专项工作的要求，或者提出对有关法律法规实施情况进行检查的建议"⟩
theorem rule_4c700194e7f5_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_4c700194e7f5_13 s allSeen xs = positive check_4c700194e7f5_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4c700194e7f5_13 x) ∧
    (review check_4c700194e7f5_13 s allSeen xs = negative check_4c700194e7f5_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4c700194e7f5_13 xs = .no) :=
  ⟨positive_iff check_4c700194e7f5_13 s allSeen xs, negative_iff check_4c700194e7f5_13 s allSeen xs⟩
example : tests check_4c700194e7f5_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十八条（节选）　人民政府、监察委员会、人民法院和人民检察院应当在规定期限内，将执行决议情况、审议意见研究处理情况，向常务委员会报告。
义务履行逐份记录核对
-/
def check_4c700194e7f5_18 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院", .duty, "在规定期限内，将执行决议情况、审议意见研究处理情况，向常务委员会报告"⟩
theorem rule_4c700194e7f5_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_4c700194e7f5_18 s allSeen xs = positive check_4c700194e7f5_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4c700194e7f5_18 x) ∧
    (review check_4c700194e7f5_18 s allSeen xs = negative check_4c700194e7f5_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4c700194e7f5_18 xs = .no) :=
  ⟨positive_iff check_4c700194e7f5_18 s allSeen xs, negative_iff check_4c700194e7f5_18 s allSeen xs⟩
example : tests check_4c700194e7f5_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十八条（节选）　城市人民政府应当有计划地发展煤气、液化气、天然气和其他清洁能源，改变燃料结构；
义务履行逐份记录核对
-/
def check_1c86b9f9bc44_28 : Rule :=
  ⟨"城市人民政府", .duty, "有计划地发展煤气、液化气、天然气和其他清洁能源，改变燃料结构"⟩
theorem rule_1c86b9f9bc44_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c86b9f9bc44_28 s allSeen xs = positive check_1c86b9f9bc44_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c86b9f9bc44_28 x) ∧
    (review check_1c86b9f9bc44_28 s allSeen xs = negative check_1c86b9f9bc44_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c86b9f9bc44_28 xs = .no) :=
  ⟨positive_iff check_1c86b9f9bc44_28 s allSeen xs, negative_iff check_1c86b9f9bc44_28 s allSeen xs⟩
example : tests check_1c86b9f9bc44_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第四十九条（节选）　市、县（市、区）人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_1c86b9f9bc44_49 : Rule :=
  ⟨"市、县（市、区）人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_1c86b9f9bc44_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c86b9f9bc44_49 s allSeen xs = positive check_1c86b9f9bc44_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c86b9f9bc44_49 x) ∧
    (review check_1c86b9f9bc44_49 s allSeen xs = negative check_1c86b9f9bc44_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c86b9f9bc44_49 xs = .no) :=
  ⟨positive_iff check_1c86b9f9bc44_49 s allSeen xs, negative_iff check_1c86b9f9bc44_49 s allSeen xs⟩
example : tests check_1c86b9f9bc44_49 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第六条（节选）　建设监察主管部门可以在其法定权限内委托符合本条例第七条规定条件的组织（以下称建设监察组织）履行建设监察职责。
可选行为逐份记录核对
-/
def check_3ba6a20c9171_6 : Rule :=
  ⟨"建设监察主管部门", .permission, "在其法定权限内委托符合本条例第七条规定条件的组织（以下称建设监察组织）履行建设监察职责"⟩
theorem rule_3ba6a20c9171_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_3ba6a20c9171_6 s allSeen xs = positive check_3ba6a20c9171_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3ba6a20c9171_6 x) ∧
    (review check_3ba6a20c9171_6 s allSeen xs = negative check_3ba6a20c9171_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3ba6a20c9171_6 xs = .no) :=
  ⟨positive_iff check_3ba6a20c9171_6 s allSeen xs, negative_iff check_3ba6a20c9171_6 s allSeen xs⟩
example : tests check_3ba6a20c9171_6 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第九条（节选）　房地产交易当事人应按负责房地产交易的管理部门确认的评估价格，依法缴纳税金或土地收益。
义务履行逐份记录核对
-/
def check_3134aba95732_9 : Rule :=
  ⟨"房地产交易当事人", .duty, "按负责房地产交易的管理部门确认的评估价格，依法缴纳税金或土地收益"⟩
theorem rule_3134aba95732_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_3134aba95732_9 s allSeen xs = positive check_3134aba95732_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3134aba95732_9 x) ∧
    (review check_3134aba95732_9 s allSeen xs = negative check_3134aba95732_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3134aba95732_9 xs = .no) :=
  ⟨positive_iff check_3134aba95732_9 s allSeen xs, negative_iff check_3134aba95732_9 s allSeen xs⟩
example : tests check_3134aba95732_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十四条（节选）　有关国家机关和社会组织应当在综治统筹协调部门协调下，建立工作联动机制，形成化解纠纷协同工作格局；
义务履行逐份记录核对
-/
def check_45e59abc919f_24 : Rule :=
  ⟨"有关国家机关和社会组织", .duty, "在综治统筹协调部门协调下，建立工作联动机制，形成化解纠纷协同工作格局"⟩
theorem rule_45e59abc919f_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_45e59abc919f_24 s allSeen xs = positive check_45e59abc919f_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_45e59abc919f_24 x) ∧
    (review check_45e59abc919f_24 s allSeen xs = negative check_45e59abc919f_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_45e59abc919f_24 xs = .no) :=
  ⟨positive_iff check_45e59abc919f_24 s allSeen xs, negative_iff check_45e59abc919f_24 s allSeen xs⟩
example : tests check_45e59abc919f_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第六条（节选）　代表可以被推选或者受邀请列席主席团会议、专门委员会会议，发表意见。
可选行为逐份记录核对
-/
def check_18ed021294cb_6 : Rule :=
  ⟨"代表", .permission, "被推选或者受邀请列席主席团会议、专门委员会会议，发表意见"⟩
theorem rule_18ed021294cb_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_18ed021294cb_6 s allSeen xs = positive check_18ed021294cb_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_18ed021294cb_6 x) ∧
    (review check_18ed021294cb_6 s allSeen xs = negative check_18ed021294cb_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_18ed021294cb_6 xs = .no) :=
  ⟨positive_iff check_18ed021294cb_6 s allSeen xs, negative_iff check_18ed021294cb_6 s allSeen xs⟩
example : tests check_18ed021294cb_6 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十五条（节选）　农村集体经济组织使用本集体土地兴办企业或者以土地使用权入股、联营等形式与其他单位、个人共同兴办企业，应当对原土地使用权人按照征地的补偿安置标准进行补偿安置。
义务履行逐份记录核对
-/
def check_9f8569187095_35 : Rule :=
  ⟨"农村集体经济组织使用本集体土地兴办企业或者以土地使用权入股、联营等形式与其他单位、个人共同兴办企业", .duty, "对原土地使用权人按照征地的补偿安置标准进行补偿安置"⟩
theorem rule_9f8569187095_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_9f8569187095_35 s allSeen xs = positive check_9f8569187095_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9f8569187095_35 x) ∧
    (review check_9f8569187095_35 s allSeen xs = negative check_9f8569187095_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9f8569187095_35 xs = .no) :=
  ⟨positive_iff check_9f8569187095_35 s allSeen xs, negative_iff check_9f8569187095_35 s allSeen xs⟩
example : tests check_9f8569187095_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十三条（节选）　企业、事业单位应当坚持和完善职工代表大会或职工大会以及其他形式的民主管理制度。
义务履行逐份记录核对
-/
def check_62a0a78be093_13 : Rule :=
  ⟨"企业、事业单位", .duty, "坚持和完善职工代表大会或职工大会以及其他形式的民主管理制度"⟩
theorem rule_62a0a78be093_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_62a0a78be093_13 s allSeen xs = positive check_62a0a78be093_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_62a0a78be093_13 x) ∧
    (review check_62a0a78be093_13 s allSeen xs = negative check_62a0a78be093_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_62a0a78be093_13 xs = .no) :=
  ⟨positive_iff check_62a0a78be093_13 s allSeen xs, negative_iff check_62a0a78be093_13 s allSeen xs⟩
example : tests check_62a0a78be093_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十九条（节选）　各级人民政府应改善和提高国家补助、集体支付工资的中小学教师的待遇，逐步做到在工资收入上与国家支付工资的教师同工同酬。
义务履行逐份记录核对
-/
def check_1c27c6e89571_19 : Rule :=
  ⟨"各级人民政府", .duty, "改善和提高国家补助、集体支付工资的中小学教师的待遇，逐步做到在工资收入上与国家支付工资的教师同工同酬"⟩
theorem rule_1c27c6e89571_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c27c6e89571_19 s allSeen xs = positive check_1c27c6e89571_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c27c6e89571_19 x) ∧
    (review check_1c27c6e89571_19 s allSeen xs = negative check_1c27c6e89571_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c27c6e89571_19 xs = .no) :=
  ⟨positive_iff check_1c27c6e89571_19 s allSeen xs, negative_iff check_1c27c6e89571_19 s allSeen xs⟩
example : tests check_1c27c6e89571_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十三条（节选）　建设单位可以在招标文件中载明或者在合同中约定以审计结果作为竣工结算的依据。
可选行为逐份记录核对
-/
def check_21f3867fc71d_23 : Rule :=
  ⟨"建设单位", .permission, "在招标文件中载明或者在合同中约定以审计结果作为竣工结算的依据"⟩
theorem rule_21f3867fc71d_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_21f3867fc71d_23 s allSeen xs = positive check_21f3867fc71d_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_21f3867fc71d_23 x) ∧
    (review check_21f3867fc71d_23 s allSeen xs = negative check_21f3867fc71d_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_21f3867fc71d_23 xs = .no) :=
  ⟨positive_iff check_21f3867fc71d_23 s allSeen xs, negative_iff check_21f3867fc71d_23 s allSeen xs⟩
example : tests check_21f3867fc71d_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四条（节选）　国家机关、群团组织、企业事业单位、基层群众性自治组织应当为家庭教育工作提供支持。
义务履行逐份记录核对
-/
def check_129b2d25c469_4 : Rule :=
  ⟨"国家机关、群团组织、企业事业单位、基层群众性自治组织", .duty, "为家庭教育工作提供支持"⟩
theorem rule_129b2d25c469_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_129b2d25c469_4 s allSeen xs = positive check_129b2d25c469_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_129b2d25c469_4 x) ∧
    (review check_129b2d25c469_4 s allSeen xs = negative check_129b2d25c469_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_129b2d25c469_4 xs = .no) :=
  ⟨positive_iff check_129b2d25c469_4 s allSeen xs, negative_iff check_129b2d25c469_4 s allSeen xs⟩
example : tests check_129b2d25c469_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第二十三条（节选）　父母或者其他监护人应当注重将社会主义核心价值观融入家庭教育中，帮助未成年人树立正确的世界观、人生观、价值观；
义务履行逐份记录核对
-/
def check_129b2d25c469_23 : Rule :=
  ⟨"父母或者其他监护人", .duty, "注重将社会主义核心价值观融入家庭教育中，帮助未成年人树立正确的世界观、人生观、价值观"⟩
theorem rule_129b2d25c469_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_129b2d25c469_23 s allSeen xs = positive check_129b2d25c469_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_129b2d25c469_23 x) ∧
    (review check_129b2d25c469_23 s allSeen xs = negative check_129b2d25c469_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_129b2d25c469_23 xs = .no) :=
  ⟨positive_iff check_129b2d25c469_23 s allSeen xs, negative_iff check_129b2d25c469_23 s allSeen xs⟩
example : tests check_129b2d25c469_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十三条（节选）　幼儿园、中小学等学校应当根据未成年人不同年龄阶段生理、心理变化和认知能力、思想状况，指导未成年人的父母或者其他监护人掌握科学的家庭教育方法。
义务履行逐份记录核对
-/
def check_129b2d25c469_33 : Rule :=
  ⟨"幼儿园、中小学等学校", .duty, "根据未成年人不同年龄阶段生理、心理变化和认知能力、思想状况，指导未成年人的父母或者其他监护人掌握科学的家庭教育方法"⟩
theorem rule_129b2d25c469_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_129b2d25c469_33 s allSeen xs = positive check_129b2d25c469_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_129b2d25c469_33 x) ∧
    (review check_129b2d25c469_33 s allSeen xs = negative check_129b2d25c469_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_129b2d25c469_33 xs = .no) :=
  ⟨positive_iff check_129b2d25c469_33 s allSeen xs, negative_iff check_129b2d25c469_33 s allSeen xs⟩
example : tests check_129b2d25c469_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十二条（节选）　引江济淮工程建设运营单位应当根据批准的引江济淮工程水量分配方案、水量调度方案，会同引江济淮工程沿线设区的市人民政府水行政主管部门制定年度用水建议计划，依法报经批准后实施。
义务履行逐份记录核对
-/
def check_69948308459d_22 : Rule :=
  ⟨"引江济淮工程建设运营单位", .duty, "根据批准的引江济淮工程水量分配方案、水量调度方案，会同引江济淮工程沿线设区的市人民政府水行政主管部门制定年度用水建议计划，依法报经批准后实施"⟩
theorem rule_69948308459d_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_69948308459d_22 s allSeen xs = positive check_69948308459d_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69948308459d_22 x) ∧
    (review check_69948308459d_22 s allSeen xs = negative check_69948308459d_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69948308459d_22 xs = .no) :=
  ⟨positive_iff check_69948308459d_22 s allSeen xs, negative_iff check_69948308459d_22 s allSeen xs⟩
example : tests check_69948308459d_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十八条（节选）　引江济淮工程受水区内的设区的市、县（市）人民政府应当按照与引江济淮工程建设运营单位签订的供水协议，及时、足额支付水费。
义务履行逐份记录核对
-/
def check_69948308459d_28 : Rule :=
  ⟨"引江济淮工程受水区内的设区的市、县（市）人民政府", .duty, "按照与引江济淮工程建设运营单位签订的供水协议，及时、足额支付水费"⟩
theorem rule_69948308459d_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_69948308459d_28 s allSeen xs = positive check_69948308459d_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69948308459d_28 x) ∧
    (review check_69948308459d_28 s allSeen xs = negative check_69948308459d_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69948308459d_28 xs = .no) :=
  ⟨positive_iff check_69948308459d_28 s allSeen xs, negative_iff check_69948308459d_28 s allSeen xs⟩
example : tests check_69948308459d_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十二条（节选）　省人民政府应多渠道筹集资金，建立技术市场发展基金。
义务履行逐份记录核对
-/
def check_ddacd40fa304_22 : Rule :=
  ⟨"省人民政府", .duty, "多渠道筹集资金，建立技术市场发展基金"⟩
theorem rule_ddacd40fa304_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_ddacd40fa304_22 s allSeen xs = positive check_ddacd40fa304_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ddacd40fa304_22 x) ∧
    (review check_ddacd40fa304_22 s allSeen xs = negative check_ddacd40fa304_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ddacd40fa304_22 xs = .no) :=
  ⟨positive_iff check_ddacd40fa304_22 s allSeen xs, negative_iff check_ddacd40fa304_22 s allSeen xs⟩
example : tests check_ddacd40fa304_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第八条（节选）　无线电管理机构、生态环境主管部门以及相关单位应当加强无线电知识、电磁辐射知识的宣传普及，增强公众保护无线电电磁环境、电磁辐射环境以及无线电安全的意识，引导公众依法使用无线电频率。
义务履行逐份记录核对
-/
def check_679c8df46a00_8 : Rule :=
  ⟨"无线电管理机构、生态环境主管部门以及相关单位", .duty, "加强无线电知识、电磁辐射知识的宣传普及，增强公众保护无线电电磁环境、电磁辐射环境以及无线电安全的意识，引导公众依法使用无线电频率"⟩
theorem rule_679c8df46a00_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_679c8df46a00_8 s allSeen xs = positive check_679c8df46a00_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_679c8df46a00_8 x) ∧
    (review check_679c8df46a00_8 s allSeen xs = negative check_679c8df46a00_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_679c8df46a00_8 xs = .no) :=
  ⟨positive_iff check_679c8df46a00_8 s allSeen xs, negative_iff check_679c8df46a00_8 s allSeen xs⟩
example : tests check_679c8df46a00_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十九条（节选）　各级人民政府应当根据工农业生产需要和天气条件的可能，及时组织开展增雨、防雹、消雾和防霜冻等人工影响局部天气的科学试验和作业；
义务履行逐份记录核对
-/
def check_76b96af48ee4_19 : Rule :=
  ⟨"各级人民政府", .duty, "根据工农业生产需要和天气条件的可能，及时组织开展增雨、防雹、消雾和防霜冻等人工影响局部天气的科学试验和作业"⟩
theorem rule_76b96af48ee4_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_76b96af48ee4_19 s allSeen xs = positive check_76b96af48ee4_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76b96af48ee4_19 x) ∧
    (review check_76b96af48ee4_19 s allSeen xs = negative check_76b96af48ee4_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76b96af48ee4_19 xs = .no) :=
  ⟨positive_iff check_76b96af48ee4_19 s allSeen xs, negative_iff check_76b96af48ee4_19 s allSeen xs⟩
example : tests check_76b96af48ee4_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十一条（节选）　法律援助人员应当勤勉尽责，恪守职业道德和执业纪律，提高法律援助服务质量。
义务履行逐份记录核对
-/
def check_fedb2f4f837a_11 : Rule :=
  ⟨"法律援助人员", .duty, "勤勉尽责，恪守职业道德和执业纪律，提高法律援助服务质量"⟩
theorem rule_fedb2f4f837a_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_fedb2f4f837a_11 s allSeen xs = positive check_fedb2f4f837a_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fedb2f4f837a_11 x) ∧
    (review check_fedb2f4f837a_11 s allSeen xs = negative check_fedb2f4f837a_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fedb2f4f837a_11 xs = .no) :=
  ⟨positive_iff check_fedb2f4f837a_11 s allSeen xs, negative_iff check_fedb2f4f837a_11 s allSeen xs⟩
example : tests check_fedb2f4f837a_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十一条（节选）　县级以上人民政府生活垃圾分类监督管理部门和有关部门应当畅通投诉举报渠道，向社会公布投诉举报的方式、处理流程和时限，并及时依法处理。
义务履行逐份记录核对
-/
def check_10eb88f5813f_41 : Rule :=
  ⟨"县级以上人民政府生活垃圾分类监督管理部门和有关部门", .duty, "畅通投诉举报渠道，向社会公布投诉举报的方式、处理流程和时限，并及时依法处理"⟩
theorem rule_10eb88f5813f_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_10eb88f5813f_41 s allSeen xs = positive check_10eb88f5813f_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_10eb88f5813f_41 x) ∧
    (review check_10eb88f5813f_41 s allSeen xs = negative check_10eb88f5813f_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_10eb88f5813f_41 xs = .no) :=
  ⟨positive_iff check_10eb88f5813f_41 s allSeen xs, negative_iff check_10eb88f5813f_41 s allSeen xs⟩
example : tests check_10eb88f5813f_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第十条（节选）　探矿权申请人必须是企事业法人。
义务履行逐份记录核对
-/
def check_a5e857bb1b65_10 : Rule :=
  ⟨"探矿权申请人", .duty, "是企事业法人"⟩
theorem rule_a5e857bb1b65_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_a5e857bb1b65_10 s allSeen xs = positive check_a5e857bb1b65_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a5e857bb1b65_10 x) ∧
    (review check_a5e857bb1b65_10 s allSeen xs = negative check_a5e857bb1b65_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a5e857bb1b65_10 xs = .no) :=
  ⟨positive_iff check_a5e857bb1b65_10 s allSeen xs, negative_iff check_a5e857bb1b65_10 s allSeen xs⟩
example : tests check_a5e857bb1b65_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处或者堤防管理部门应当在易感染地带设立警示标志。
义务履行逐份记录核对
-/
def check_8719fa7cbd7e_16 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处或者堤防管理部门", .duty, "在易感染地带设立警示标志"⟩
theorem rule_8719fa7cbd7e_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_8719fa7cbd7e_16 s allSeen xs = positive check_8719fa7cbd7e_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8719fa7cbd7e_16 x) ∧
    (review check_8719fa7cbd7e_16 s allSeen xs = negative check_8719fa7cbd7e_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8719fa7cbd7e_16 xs = .no) :=
  ⟨positive_iff check_8719fa7cbd7e_16 s allSeen xs, negative_iff check_8719fa7cbd7e_16 s allSeen xs⟩
example : tests check_8719fa7cbd7e_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十八条（节选）　血防区各级人民政府应当引导、组织、扶持村（居）民改造厕所。
义务履行逐份记录核对
-/
def check_8719fa7cbd7e_18 : Rule :=
  ⟨"血防区各级人民政府", .duty, "引导、组织、扶持村（居）民改造厕所"⟩
theorem rule_8719fa7cbd7e_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_8719fa7cbd7e_18 s allSeen xs = positive check_8719fa7cbd7e_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8719fa7cbd7e_18 x) ∧
    (review check_8719fa7cbd7e_18 s allSeen xs = negative check_8719fa7cbd7e_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8719fa7cbd7e_18 xs = .no) :=
  ⟨positive_iff check_8719fa7cbd7e_18 s allSeen xs, negative_iff check_8719fa7cbd7e_18 s allSeen xs⟩
example : tests check_8719fa7cbd7e_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第二十五条（节选）　出租汽车客运经营者应当在出租汽车上标明基价、车公里运价等运费标准、经营者名称以及监督电话。
义务履行逐份记录核对
-/
def check_36842c2a0965_25 : Rule :=
  ⟨"出租汽车客运经营者", .duty, "在出租汽车上标明基价、车公里运价等运费标准、经营者名称以及监督电话"⟩
theorem rule_36842c2a0965_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_36842c2a0965_25 s allSeen xs = positive check_36842c2a0965_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_36842c2a0965_25 x) ∧
    (review check_36842c2a0965_25 s allSeen xs = negative check_36842c2a0965_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_36842c2a0965_25 xs = .no) :=
  ⟨positive_iff check_36842c2a0965_25 s allSeen xs, negative_iff check_36842c2a0965_25 s allSeen xs⟩
example : tests check_36842c2a0965_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十二条（节选）　客运经营者、货运经营者应当使用由税务部门监制的发票、车票。
义务履行逐份记录核对
-/
def check_36842c2a0965_32 : Rule :=
  ⟨"客运经营者、货运经营者", .duty, "使用由税务部门监制的发票、车票"⟩
theorem rule_36842c2a0965_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_36842c2a0965_32 s allSeen xs = positive check_36842c2a0965_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_36842c2a0965_32 x) ∧
    (review check_36842c2a0965_32 s allSeen xs = negative check_36842c2a0965_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_36842c2a0965_32 xs = .no) :=
  ⟨positive_iff check_36842c2a0965_32 s allSeen xs, negative_iff check_36842c2a0965_32 s allSeen xs⟩
example : tests check_36842c2a0965_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第十六条（节选）　邮政企业从业人员应当熟悉邮政业务，为用户提供规范的服务。
义务履行逐份记录核对
-/
def check_38ca8aab94c8_16 : Rule :=
  ⟨"邮政企业从业人员", .duty, "熟悉邮政业务，为用户提供规范的服务"⟩
theorem rule_38ca8aab94c8_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_38ca8aab94c8_16 s allSeen xs = positive check_38ca8aab94c8_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_38ca8aab94c8_16 x) ∧
    (review check_38ca8aab94c8_16 s allSeen xs = negative check_38ca8aab94c8_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_38ca8aab94c8_16 xs = .no) :=
  ⟨positive_iff check_38ca8aab94c8_16 s allSeen xs, negative_iff check_38ca8aab94c8_16 s allSeen xs⟩
example : tests check_38ca8aab94c8_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第三十条（节选）　执收单位应当按照财务隶属关系，向本级人民政府财政部门申领非税收入票据。
义务履行逐份记录核对
-/
def check_375558b297a5_30 : Rule :=
  ⟨"执收单位", .duty, "按照财务隶属关系，向本级人民政府财政部门申领非税收入票据"⟩
theorem rule_375558b297a5_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_375558b297a5_30 s allSeen xs = positive check_375558b297a5_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_375558b297a5_30 x) ∧
    (review check_375558b297a5_30 s allSeen xs = negative check_375558b297a5_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_375558b297a5_30 xs = .no) :=
  ⟨positive_iff check_375558b297a5_30 s allSeen xs, negative_iff check_375558b297a5_30 s allSeen xs⟩
example : tests check_375558b297a5_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第七条（节选）　各级人民政府、各部门、各单位应当坚持先有预算，后有支出，严格按预算支出。
义务履行逐份记录核对
-/
def check_b59635758246_7 : Rule :=
  ⟨"各级人民政府、各部门、各单位", .duty, "坚持先有预算，后有支出，严格按预算支出"⟩
theorem rule_b59635758246_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b59635758246_7 s allSeen xs = positive check_b59635758246_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b59635758246_7 x) ∧
    (review check_b59635758246_7 s allSeen xs = negative check_b59635758246_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b59635758246_7 xs = .no) :=
  ⟨positive_iff check_b59635758246_7 s allSeen xs, negative_iff check_b59635758246_7 s allSeen xs⟩
example : tests check_b59635758246_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
