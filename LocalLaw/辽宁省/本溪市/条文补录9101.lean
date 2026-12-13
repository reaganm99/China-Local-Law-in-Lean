import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三十九条（节选）　市人民政府可以依据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_3f46e00aabba_39 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定实施细则"⟩
theorem rule_3f46e00aabba_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_3f46e00aabba_39 s allSeen xs = positive check_3f46e00aabba_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3f46e00aabba_39 x) ∧
    (review check_3f46e00aabba_39 s allSeen xs = negative check_3f46e00aabba_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3f46e00aabba_39 xs = .no) :=
  ⟨positive_iff check_3f46e00aabba_39 s allSeen xs, negative_iff check_3f46e00aabba_39 s allSeen xs⟩
example : tests check_3f46e00aabba_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第五条（节选）　各机关、企业、事业单位应积极开展群众性戒烟活动，鼓励创建各种无烟场所。
义务履行逐份记录核对
-/
def check_00c9a1bca066_5 : Rule :=
  ⟨"各机关、企业、事业单位", .duty, "积极开展群众性戒烟活动，鼓励创建各种无烟场所"⟩
theorem rule_00c9a1bca066_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_00c9a1bca066_5 s allSeen xs = positive check_00c9a1bca066_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_00c9a1bca066_5 x) ∧
    (review check_00c9a1bca066_5 s allSeen xs = negative check_00c9a1bca066_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_00c9a1bca066_5 xs = .no) :=
  ⟨positive_iff check_00c9a1bca066_5 s allSeen xs, negative_iff check_00c9a1bca066_5 s allSeen xs⟩
example : tests check_00c9a1bca066_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第十四条（节选）　各行业主管部门应根据编制总体规划和分区规划的需要，在城市规划行政主管部门指导下，负责编制本行业的专业规划。
义务履行逐份记录核对
-/
def check_2665932de1b0_14 : Rule :=
  ⟨"各行业主管部门", .duty, "根据编制总体规划和分区规划的需要，在城市规划行政主管部门指导下，负责编制本行业的专业规划"⟩
theorem rule_2665932de1b0_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_2665932de1b0_14 s allSeen xs = positive check_2665932de1b0_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2665932de1b0_14 x) ∧
    (review check_2665932de1b0_14 s allSeen xs = negative check_2665932de1b0_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2665932de1b0_14 xs = .no) :=
  ⟨positive_iff check_2665932de1b0_14 s allSeen xs, negative_iff check_2665932de1b0_14 s allSeen xs⟩
example : tests check_2665932de1b0_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十五条（节选）　市、自治县、区人民政府应当多渠道筹集创业扶持资金，设立创业孵化基地和创业园区等，为劳动者创业提供低价或者免费的经营场地。
义务履行逐份记录核对
-/
def check_95bc22e31300_15 : Rule :=
  ⟨"市、自治县、区人民政府", .duty, "多渠道筹集创业扶持资金，设立创业孵化基地和创业园区等，为劳动者创业提供低价或者免费的经营场地"⟩
theorem rule_95bc22e31300_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_95bc22e31300_15 s allSeen xs = positive check_95bc22e31300_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95bc22e31300_15 x) ∧
    (review check_95bc22e31300_15 s allSeen xs = negative check_95bc22e31300_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95bc22e31300_15 xs = .no) :=
  ⟨positive_iff check_95bc22e31300_15 s allSeen xs, negative_iff check_95bc22e31300_15 s allSeen xs⟩
example : tests check_95bc22e31300_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十九条（节选）　居民委员会、村民委员会、社会组织，应当在居民公约、村规民约、行业服务规范中对文明行为相关内容进行约定。
义务履行逐份记录核对
-/
def check_757fea11c5aa_19 : Rule :=
  ⟨"居民委员会、村民委员会、社会组织", .duty, "在居民公约、村规民约、行业服务规范中对文明行为相关内容进行约定"⟩
theorem rule_757fea11c5aa_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_757fea11c5aa_19 s allSeen xs = positive check_757fea11c5aa_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_757fea11c5aa_19 x) ∧
    (review check_757fea11c5aa_19 s allSeen xs = negative check_757fea11c5aa_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_757fea11c5aa_19 xs = .no) :=
  ⟨positive_iff check_757fea11c5aa_19 s allSeen xs, negative_iff check_757fea11c5aa_19 s allSeen xs⟩
example : tests check_757fea11c5aa_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第七条（节选）　机关、团体、企事业单位和城乡群众自治组织应当教育和引导公民遵守本条例，移风易俗，文明、节俭办丧事。
义务履行逐份记录核对
-/
def check_8e4aec44149c_7 : Rule :=
  ⟨"机关、团体、企事业单位和城乡群众自治组织", .duty, "教育和引导公民遵守本条例，移风易俗，文明、节俭办丧事"⟩
theorem rule_8e4aec44149c_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_8e4aec44149c_7 s allSeen xs = positive check_8e4aec44149c_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8e4aec44149c_7 x) ∧
    (review check_8e4aec44149c_7 s allSeen xs = negative check_8e4aec44149c_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8e4aec44149c_7 xs = .no) :=
  ⟨positive_iff check_8e4aec44149c_7 s allSeen xs, negative_iff check_8e4aec44149c_7 s allSeen xs⟩
example : tests check_8e4aec44149c_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十四条（节选）　市干部管理部门应制定具体科学技术进步考核指标，将推动科学技术进步作为考核干部的重要内容。
义务履行逐份记录核对
-/
def check_01507dc4aa16_14 : Rule :=
  ⟨"市干部管理部门", .duty, "制定具体科学技术进步考核指标，将推动科学技术进步作为考核干部的重要内容"⟩
theorem rule_01507dc4aa16_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_01507dc4aa16_14 s allSeen xs = positive check_01507dc4aa16_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01507dc4aa16_14 x) ∧
    (review check_01507dc4aa16_14 s allSeen xs = negative check_01507dc4aa16_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01507dc4aa16_14 xs = .no) :=
  ⟨positive_iff check_01507dc4aa16_14 s allSeen xs, negative_iff check_01507dc4aa16_14 s allSeen xs⟩
example : tests check_01507dc4aa16_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十一条（节选）　各级人民政府应鼓励并支持国内外各大专院校、科研单位向我市转让科研成果或建立试验基地，组成科研生产联合体，建立紧密的联合与协作关系。
义务履行逐份记录核对
-/
def check_01507dc4aa16_21 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励并支持国内外各大专院校、科研单位向我市转让科研成果或建立试验基地，组成科研生产联合体，建立紧密的联合与协作关系"⟩
theorem rule_01507dc4aa16_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_01507dc4aa16_21 s allSeen xs = positive check_01507dc4aa16_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01507dc4aa16_21 x) ∧
    (review check_01507dc4aa16_21 s allSeen xs = negative check_01507dc4aa16_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01507dc4aa16_21 xs = .no) :=
  ⟨positive_iff check_01507dc4aa16_21 s allSeen xs, negative_iff check_01507dc4aa16_21 s allSeen xs⟩
example : tests check_01507dc4aa16_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十五条（节选）　各级人民政府应重点推广节能、降耗、提高产品质量、保护环境、创汇、节汇以及能带动行业发展的科学技术成果，并从人力、物力、资金等方面予以支持。
义务履行逐份记录核对
-/
def check_01507dc4aa16_25 : Rule :=
  ⟨"各级人民政府", .duty, "重点推广节能、降耗、提高产品质量、保护环境、创汇、节汇以及能带动行业发展的科学技术成果，并从人力、物力、资金等方面予以支持"⟩
theorem rule_01507dc4aa16_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_01507dc4aa16_25 s allSeen xs = positive check_01507dc4aa16_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01507dc4aa16_25 x) ∧
    (review check_01507dc4aa16_25 s allSeen xs = negative check_01507dc4aa16_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01507dc4aa16_25 xs = .no) :=
  ⟨positive_iff check_01507dc4aa16_25 s allSeen xs, negative_iff check_01507dc4aa16_25 s allSeen xs⟩
example : tests check_01507dc4aa16_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四十一条（节选）　市人民政府应设立科学技术进步奖、科学技术兴市奖、星火奖、科学技术拔尖人才奖、优秀青年科学技术人才奖，分别授予在科学技术进步工作中取得显著成绩的组织或公民。
义务履行逐份记录核对
-/
def check_01507dc4aa16_41 : Rule :=
  ⟨"市人民政府", .duty, "设立科学技术进步奖、科学技术兴市奖、星火奖、科学技术拔尖人才奖、优秀青年科学技术人才奖，分别授予在科学技术进步工作中取得显著成绩的组织或公民"⟩
theorem rule_01507dc4aa16_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_01507dc4aa16_41 s allSeen xs = positive check_01507dc4aa16_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_01507dc4aa16_41 x) ∧
    (review check_01507dc4aa16_41 s allSeen xs = negative check_01507dc4aa16_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_01507dc4aa16_41 xs = .no) :=
  ⟨positive_iff check_01507dc4aa16_41 s allSeen xs, negative_iff check_01507dc4aa16_41 s allSeen xs⟩
example : tests check_01507dc4aa16_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第八条（节选）　市、自治县（区）人民政府应当在河道管护和治理中尊重自然，推广生态治理措施，保留天然滩地、湿地、浅滩、河湾等自然环境。
义务履行逐份记录核对
-/
def check_cb6c914ff5f0_8 : Rule :=
  ⟨"市、自治县（区）人民政府", .duty, "在河道管护和治理中尊重自然，推广生态治理措施，保留天然滩地、湿地、浅滩、河湾等自然环境"⟩
theorem rule_cb6c914ff5f0_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_cb6c914ff5f0_8 s allSeen xs = positive check_cb6c914ff5f0_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cb6c914ff5f0_8 x) ∧
    (review check_cb6c914ff5f0_8 s allSeen xs = negative check_cb6c914ff5f0_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cb6c914ff5f0_8 xs = .no) :=
  ⟨positive_iff check_cb6c914ff5f0_8 s allSeen xs, negative_iff check_cb6c914ff5f0_8 s allSeen xs⟩
example : tests check_cb6c914ff5f0_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
