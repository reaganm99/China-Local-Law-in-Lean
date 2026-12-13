import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十二条（节选）　各级工商行政管理部门应依照国家有关广告管理的规定，严格审查广告内容的真实性。
义务履行逐份记录核对
-/
def check_8eac5d407c67_22 : Rule :=
  ⟨"各级工商行政管理部门", .duty, "依照国家有关广告管理的规定，严格审查广告内容的真实性"⟩
theorem rule_8eac5d407c67_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_8eac5d407c67_22 s allSeen xs = positive check_8eac5d407c67_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8eac5d407c67_22 x) ∧
    (review check_8eac5d407c67_22 s allSeen xs = negative check_8eac5d407c67_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8eac5d407c67_22 xs = .no) :=
  ⟨positive_iff check_8eac5d407c67_22 s allSeen xs, negative_iff check_8eac5d407c67_22 s allSeen xs⟩
example : tests check_8eac5d407c67_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十条（节选）　用户、消费者组织应依法对产品生产、销售进行监督，受理用户、消费者就产品质量问题的投诉，协同行政管理部门对产品质量进行监督检查。
义务履行逐份记录核对
-/
def check_8eac5d407c67_30 : Rule :=
  ⟨"用户、消费者组织", .duty, "依法对产品生产、销售进行监督，受理用户、消费者就产品质量问题的投诉，协同行政管理部门对产品质量进行监督检查"⟩
theorem rule_8eac5d407c67_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_8eac5d407c67_30 s allSeen xs = positive check_8eac5d407c67_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8eac5d407c67_30 x) ∧
    (review check_8eac5d407c67_30 s allSeen xs = negative check_8eac5d407c67_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8eac5d407c67_30 xs = .no) :=
  ⟨positive_iff check_8eac5d407c67_30 s allSeen xs, negative_iff check_8eac5d407c67_30 s allSeen xs⟩
example : tests check_8eac5d407c67_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十二条（节选）　有关机关应当将研究处理情况由其办事机构送交有关专门委员会或者工作委员会征求意见后，向常务委员会提出书面报告。
义务履行逐份记录核对
-/
def check_b244498400a5_32 : Rule :=
  ⟨"有关机关", .duty, "将研究处理情况由其办事机构送交有关专门委员会或者工作委员会征求意见后，向常务委员会提出书面报告"⟩
theorem rule_b244498400a5_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_b244498400a5_32 s allSeen xs = positive check_b244498400a5_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b244498400a5_32 x) ∧
    (review check_b244498400a5_32 s allSeen xs = negative check_b244498400a5_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b244498400a5_32 xs = .no) :=
  ⟨positive_iff check_b244498400a5_32 s allSeen xs, negative_iff check_b244498400a5_32 s allSeen xs⟩
example : tests check_b244498400a5_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第五十二条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_b244498400a5_52 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_b244498400a5_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_b244498400a5_52 s allSeen xs = positive check_b244498400a5_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b244498400a5_52 x) ∧
    (review check_b244498400a5_52 s allSeen xs = negative check_b244498400a5_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b244498400a5_52 xs = .no) :=
  ⟨positive_iff check_b244498400a5_52 s allSeen xs, negative_iff check_b244498400a5_52 s allSeen xs⟩
example : tests check_b244498400a5_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十二条（节选）　企业协商代表与职工方协商代表不得相互兼任。
禁止行为逐份记录核对
-/
def check_bc12a371715c_12 : Rule :=
  ⟨"企业协商代表与职工方协商代表", .ban, "相互兼任"⟩
theorem rule_bc12a371715c_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc12a371715c_12 s allSeen xs = positive check_bc12a371715c_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc12a371715c_12 x) ∧
    (review check_bc12a371715c_12 s allSeen xs = negative check_bc12a371715c_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc12a371715c_12 xs = .no) :=
  ⟨positive_iff check_bc12a371715c_12 s allSeen xs, negative_iff check_bc12a371715c_12 s allSeen xs⟩
example : tests check_bc12a371715c_12 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第十五条（节选）　省和地级以上市人民政府有关部门应当加强指导，优先支持其申报国家产业投资基金。
义务履行逐份记录核对
-/
def check_f9501bf9e19b_15 : Rule :=
  ⟨"省和地级以上市人民政府有关部门", .duty, "加强指导，优先支持其申报国家产业投资基金"⟩
theorem rule_f9501bf9e19b_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9501bf9e19b_15 s allSeen xs = positive check_f9501bf9e19b_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9501bf9e19b_15 x) ∧
    (review check_f9501bf9e19b_15 s allSeen xs = negative check_f9501bf9e19b_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9501bf9e19b_15 xs = .no) :=
  ⟨positive_iff check_f9501bf9e19b_15 s allSeen xs, negative_iff check_f9501bf9e19b_15 s allSeen xs⟩
example : tests check_f9501bf9e19b_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第四十一条（节选）　省、沿海地级以上市人民政府应当加强与周边沿海同级人民政府在港航、渔业、旅游、海事等领域的合作，促进生产要素跨区域流动，共同构建海洋产业链、供应链。
义务履行逐份记录核对
-/
def check_16d08a6506ba_41 : Rule :=
  ⟨"省、沿海地级以上市人民政府", .duty, "加强与周边沿海同级人民政府在港航、渔业、旅游、海事等领域的合作，促进生产要素跨区域流动，共同构建海洋产业链、供应链"⟩
theorem rule_16d08a6506ba_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_16d08a6506ba_41 s allSeen xs = positive check_16d08a6506ba_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_16d08a6506ba_41 x) ∧
    (review check_16d08a6506ba_41 s allSeen xs = negative check_16d08a6506ba_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_16d08a6506ba_41 xs = .no) :=
  ⟨positive_iff check_16d08a6506ba_41 s allSeen xs, negative_iff check_16d08a6506ba_41 s allSeen xs⟩
example : tests check_16d08a6506ba_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第十三条（节选）　县级以上人民政府有关部门以及乡镇人民政府、街道办事处应当整合利用闲置场地和设施，建设养老服务设施；
义务履行逐份记录核对
-/
def check_5097f06455cc_13 : Rule :=
  ⟨"县级以上人民政府有关部门以及乡镇人民政府、街道办事处", .duty, "整合利用闲置场地和设施，建设养老服务设施"⟩
theorem rule_5097f06455cc_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_5097f06455cc_13 s allSeen xs = positive check_5097f06455cc_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5097f06455cc_13 x) ∧
    (review check_5097f06455cc_13 s allSeen xs = negative check_5097f06455cc_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5097f06455cc_13 xs = .no) :=
  ⟨positive_iff check_5097f06455cc_13 s allSeen xs, negative_iff check_5097f06455cc_13 s allSeen xs⟩
example : tests check_5097f06455cc_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十一条（节选）　县级以上人民政府有关部门、乡镇人民政府、街道办事处应当掌握农村集体资产管理状况和集体经济组织基本情况，了解农村集体经济发展动态，做好指导监督工作。
义务履行逐份记录核对
-/
def check_4726bd58a5b3_31 : Rule :=
  ⟨"县级以上人民政府有关部门、乡镇人民政府、街道办事处", .duty, "掌握农村集体资产管理状况和集体经济组织基本情况，了解农村集体经济发展动态，做好指导监督工作"⟩
theorem rule_4726bd58a5b3_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_4726bd58a5b3_31 s allSeen xs = positive check_4726bd58a5b3_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4726bd58a5b3_31 x) ∧
    (review check_4726bd58a5b3_31 s allSeen xs = negative check_4726bd58a5b3_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4726bd58a5b3_31 xs = .no) :=
  ⟨positive_iff check_4726bd58a5b3_31 s allSeen xs, negative_iff check_4726bd58a5b3_31 s allSeen xs⟩
example : tests check_4726bd58a5b3_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十八条（节选）　国家机关、国有企事业单位和使用财政性资金的其他组织应当带头使用节能、节水、节地、节材和有利于保护环境的产品、设备和设施，减少使用一次性办公用品，推广无纸化办公。
义务履行逐份记录核对
-/
def check_f58a6e422c0b_18 : Rule :=
  ⟨"国家机关、国有企事业单位和使用财政性资金的其他组织", .duty, "带头使用节能、节水、节地、节材和有利于保护环境的产品、设备和设施，减少使用一次性办公用品，推广无纸化办公"⟩
theorem rule_f58a6e422c0b_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_f58a6e422c0b_18 s allSeen xs = positive check_f58a6e422c0b_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f58a6e422c0b_18 x) ∧
    (review check_f58a6e422c0b_18 s allSeen xs = negative check_f58a6e422c0b_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f58a6e422c0b_18 xs = .no) :=
  ⟨positive_iff check_f58a6e422c0b_18 s allSeen xs, negative_iff check_f58a6e422c0b_18 s allSeen xs⟩
example : tests check_f58a6e422c0b_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_50cc24033005_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_50cc24033005_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_50cc24033005_4 s allSeen xs = positive check_50cc24033005_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50cc24033005_4 x) ∧
    (review check_50cc24033005_4 s allSeen xs = negative check_50cc24033005_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50cc24033005_4 xs = .no) :=
  ⟨positive_iff check_50cc24033005_4 s allSeen xs, negative_iff check_50cc24033005_4 s allSeen xs⟩
example : tests check_50cc24033005_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第九条（节选）　代表应当围绕会议议题发表意见，遵守议事规则。
义务履行逐份记录核对
-/
def check_50cc24033005_9 : Rule :=
  ⟨"代表", .duty, "围绕会议议题发表意见，遵守议事规则"⟩
theorem rule_50cc24033005_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_50cc24033005_9 s allSeen xs = positive check_50cc24033005_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50cc24033005_9 x) ∧
    (review check_50cc24033005_9 s allSeen xs = negative check_50cc24033005_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50cc24033005_9 xs = .no) :=
  ⟨positive_iff check_50cc24033005_9 s allSeen xs, negative_iff check_50cc24033005_9 s allSeen xs⟩
example : tests check_50cc24033005_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第八条（节选）　大众传播媒介及其工作人员不得对经营者或者其商品作虚假的宣传报道。
禁止行为逐份记录核对
-/
def check_1cd413525f61_8 : Rule :=
  ⟨"大众传播媒介及其工作人员", .ban, "对经营者或者其商品作虚假的宣传报道"⟩
theorem rule_1cd413525f61_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_1cd413525f61_8 s allSeen xs = positive check_1cd413525f61_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1cd413525f61_8 x) ∧
    (review check_1cd413525f61_8 s allSeen xs = negative check_1cd413525f61_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1cd413525f61_8 xs = .no) :=
  ⟨positive_iff check_1cd413525f61_8 s allSeen xs, negative_iff check_1cd413525f61_8 s allSeen xs⟩
example : tests check_1cd413525f61_8 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第四条（节选）　有关部门和单位应当给予支持。
义务履行逐份记录核对
-/
def check_abc328e3d9af_4 : Rule :=
  ⟨"有关部门和单位", .duty, "给予支持"⟩
theorem rule_abc328e3d9af_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_abc328e3d9af_4 s allSeen xs = positive check_abc328e3d9af_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_abc328e3d9af_4 x) ∧
    (review check_abc328e3d9af_4 s allSeen xs = negative check_abc328e3d9af_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_abc328e3d9af_4 xs = .no) :=
  ⟨positive_iff check_abc328e3d9af_4 s allSeen xs, negative_iff check_abc328e3d9af_4 s allSeen xs⟩
example : tests check_abc328e3d9af_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十七条（节选）　国家机关、群团组织、企业事业单位和社会组织，可以通过妇女权益保护服务热线、维权服务站点为妇女提供法律帮助、心理辅导、救助帮扶等服务。
可选行为逐份记录核对
-/
def check_085a7ebd5578_57 : Rule :=
  ⟨"国家机关、群团组织、企业事业单位和社会组织", .permission, "通过妇女权益保护服务热线、维权服务站点为妇女提供法律帮助、心理辅导、救助帮扶等服务"⟩
theorem rule_085a7ebd5578_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_085a7ebd5578_57 s allSeen xs = positive check_085a7ebd5578_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_085a7ebd5578_57 x) ∧
    (review check_085a7ebd5578_57 s allSeen xs = negative check_085a7ebd5578_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_085a7ebd5578_57 xs = .no) :=
  ⟨positive_iff check_085a7ebd5578_57 s allSeen xs, negative_iff check_085a7ebd5578_57 s allSeen xs⟩
example : tests check_085a7ebd5578_57 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第四十二条（节选）　人力资源和社会保障主管部门、共产主义青年团等单位应当指导和协调青年职业见习工作，及时发布见习岗位信息，协助有意向参加见习的人员到相关工作岗位训练。
义务履行逐份记录核对
-/
def check_2445601d2c54_42 : Rule :=
  ⟨"人力资源和社会保障主管部门、共产主义青年团等单位", .duty, "指导和协调青年职业见习工作，及时发布见习岗位信息，协助有意向参加见习的人员到相关工作岗位训练"⟩
theorem rule_2445601d2c54_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_2445601d2c54_42 s allSeen xs = positive check_2445601d2c54_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2445601d2c54_42 x) ∧
    (review check_2445601d2c54_42 s allSeen xs = negative check_2445601d2c54_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2445601d2c54_42 xs = .no) :=
  ⟨positive_iff check_2445601d2c54_42 s allSeen xs, negative_iff check_2445601d2c54_42 s allSeen xs⟩
example : tests check_2445601d2c54_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十五条（节选）　负有债务的民办学校，应当将年度办学结余首先用于偿还债务。
义务履行逐份记录核对
-/
def check_3af66db4b8d8_25 : Rule :=
  ⟨"负有债务的民办学校", .duty, "将年度办学结余首先用于偿还债务"⟩
theorem rule_3af66db4b8d8_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_3af66db4b8d8_25 s allSeen xs = positive check_3af66db4b8d8_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3af66db4b8d8_25 x) ∧
    (review check_3af66db4b8d8_25 s allSeen xs = negative check_3af66db4b8d8_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3af66db4b8d8_25 xs = .no) :=
  ⟨positive_iff check_3af66db4b8d8_25 s allSeen xs, negative_iff check_3af66db4b8d8_25 s allSeen xs⟩
example : tests check_3af66db4b8d8_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第九条（节选）　省、市人民政府及其财政部门应当通过一般性财政转移支付、专项财政转移支付、民族优惠政策财政转移支付以及激励型财政机制等方式，逐步加大对民族自治地方的财政转移支付力度。
义务履行逐份记录核对
-/
def check_20b9e05bf9b0_9 : Rule :=
  ⟨"省、市人民政府及其财政部门", .duty, "通过一般性财政转移支付、专项财政转移支付、民族优惠政策财政转移支付以及激励型财政机制等方式，逐步加大对民族自治地方的财政转移支付力度"⟩
theorem rule_20b9e05bf9b0_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_20b9e05bf9b0_9 s allSeen xs = positive check_20b9e05bf9b0_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_20b9e05bf9b0_9 x) ∧
    (review check_20b9e05bf9b0_9 s allSeen xs = negative check_20b9e05bf9b0_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_20b9e05bf9b0_9 xs = .no) :=
  ⟨positive_iff check_20b9e05bf9b0_9 s allSeen xs, negative_iff check_20b9e05bf9b0_9 s allSeen xs⟩
example : tests check_20b9e05bf9b0_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第五条（节选）　文联、工商联等人民团体应当在工艺美术保护和发展中发挥专业优势，参与做好相关工作。
义务履行逐份记录核对
-/
def check_b2616f76cfd7_5 : Rule :=
  ⟨"文联、工商联等人民团体", .duty, "在工艺美术保护和发展中发挥专业优势，参与做好相关工作"⟩
theorem rule_b2616f76cfd7_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_b2616f76cfd7_5 s allSeen xs = positive check_b2616f76cfd7_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b2616f76cfd7_5 x) ∧
    (review check_b2616f76cfd7_5 s allSeen xs = negative check_b2616f76cfd7_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b2616f76cfd7_5 xs = .no) :=
  ⟨positive_iff check_b2616f76cfd7_5 s allSeen xs, negative_iff check_b2616f76cfd7_5 s allSeen xs⟩
example : tests check_b2616f76cfd7_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十三条（节选）　成立房地产经纪事务（服务）机构，应当依法到市场监督管理部门申领营业执照后，向住房城乡建设主管部门备案。
义务履行逐份记录核对
-/
def check_b412aa7e86aa_23 : Rule :=
  ⟨"成立房地产经纪事务（服务）机构", .duty, "依法到市场监督管理部门申领营业执照后，向住房城乡建设主管部门备案"⟩
theorem rule_b412aa7e86aa_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_b412aa7e86aa_23 s allSeen xs = positive check_b412aa7e86aa_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b412aa7e86aa_23 x) ∧
    (review check_b412aa7e86aa_23 s allSeen xs = negative check_b412aa7e86aa_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b412aa7e86aa_23 xs = .no) :=
  ⟨positive_iff check_b412aa7e86aa_23 s allSeen xs, negative_iff check_b412aa7e86aa_23 s allSeen xs⟩
example : tests check_b412aa7e86aa_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第七条（节选）　散居少数民族人口较多地方的各级人民政府，应当有计划地选拔和培养少数民族干部和各种专业人才。
义务履行逐份记录核对
-/
def check_6476eff2df5f_7 : Rule :=
  ⟨"散居少数民族人口较多地方的各级人民政府", .duty, "有计划地选拔和培养少数民族干部和各种专业人才"⟩
theorem rule_6476eff2df5f_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_6476eff2df5f_7 s allSeen xs = positive check_6476eff2df5f_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6476eff2df5f_7 x) ∧
    (review check_6476eff2df5f_7 s allSeen xs = negative check_6476eff2df5f_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6476eff2df5f_7 xs = .no) :=
  ⟨positive_iff check_6476eff2df5f_7 s allSeen xs, negative_iff check_6476eff2df5f_7 s allSeen xs⟩
example : tests check_6476eff2df5f_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十九条（节选）　省人民政府及科技、工业和信息化、通信管理等有关部门应当通过推动工业互联网平台、网络、标识解析、安全等关键技术突破，增强工业芯片、工业软件、工业操作系统等供给能力，实现工业制造技术和工艺数字化、软件化。
义务履行逐份记录核对
-/
def check_d52d99da2583_19 : Rule :=
  ⟨"省人民政府及科技、工业和信息化、通信管理等有关部门", .duty, "通过推动工业互联网平台、网络、标识解析、安全等关键技术突破，增强工业芯片、工业软件、工业操作系统等供给能力，实现工业制造技术和工艺数字化、软件化"⟩
theorem rule_d52d99da2583_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_d52d99da2583_19 s allSeen xs = positive check_d52d99da2583_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d52d99da2583_19 x) ∧
    (review check_d52d99da2583_19 s allSeen xs = negative check_d52d99da2583_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d52d99da2583_19 xs = .no) :=
  ⟨positive_iff check_d52d99da2583_19 s allSeen xs, negative_iff check_d52d99da2583_19 s allSeen xs⟩
example : tests check_d52d99da2583_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第十三条（节选）　父母或者其他监护人应当引导和监督未成年人正确选择和使用网络资源，防止未成年人沉迷网络或者电子游戏。
义务履行逐份记录核对
-/
def check_a2efe1393b67_13 : Rule :=
  ⟨"父母或者其他监护人", .duty, "引导和监督未成年人正确选择和使用网络资源，防止未成年人沉迷网络或者电子游戏"⟩
theorem rule_a2efe1393b67_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_a2efe1393b67_13 s allSeen xs = positive check_a2efe1393b67_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a2efe1393b67_13 x) ∧
    (review check_a2efe1393b67_13 s allSeen xs = negative check_a2efe1393b67_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a2efe1393b67_13 xs = .no) :=
  ⟨positive_iff check_a2efe1393b67_13 s allSeen xs, negative_iff check_a2efe1393b67_13 s allSeen xs⟩
example : tests check_a2efe1393b67_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十二条（节选）　国家机关、人民团体、企业事业单位和其他组织应当在每年国家宪法日、重要法律颁布实施纪念日和法治广东宣传教育周等活动期间，组织开展相应主题的法治宣传教育活动。
义务履行逐份记录核对
-/
def check_b7dbaa5b76f6_22 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织", .duty, "在每年国家宪法日、重要法律颁布实施纪念日和法治广东宣传教育周等活动期间，组织开展相应主题的法治宣传教育活动"⟩
theorem rule_b7dbaa5b76f6_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7dbaa5b76f6_22 s allSeen xs = positive check_b7dbaa5b76f6_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7dbaa5b76f6_22 x) ∧
    (review check_b7dbaa5b76f6_22 s allSeen xs = negative check_b7dbaa5b76f6_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7dbaa5b76f6_22 xs = .no) :=
  ⟨positive_iff check_b7dbaa5b76f6_22 s allSeen xs, negative_iff check_b7dbaa5b76f6_22 s allSeen xs⟩
example : tests check_b7dbaa5b76f6_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十四条（节选）　本级人民政府应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
义务履行逐份记录核对
-/
def check_1f31acfacfe0_24 : Rule :=
  ⟨"本级人民政府", .duty, "在决议规定的期限内，将执行决议的情况向常务委员会报告"⟩
theorem rule_1f31acfacfe0_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_1f31acfacfe0_24 s allSeen xs = positive check_1f31acfacfe0_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1f31acfacfe0_24 x) ∧
    (review check_1f31acfacfe0_24 s allSeen xs = negative check_1f31acfacfe0_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1f31acfacfe0_24 xs = .no) :=
  ⟨positive_iff check_1f31acfacfe0_24 s allSeen xs, negative_iff check_1f31acfacfe0_24 s allSeen xs⟩
example : tests check_1f31acfacfe0_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第十四条（节选）　社会科学类学会、协会、研究会等社会组织应当根据全省社会科学普及规划，通过创作社会科学普及作品、撰写社会科学普及读物以及举办讲座、论坛等公益活动的方式，开展社会科学普及活动。
义务履行逐份记录核对
-/
def check_c2e25f8bfe74_14 : Rule :=
  ⟨"社会科学类学会、协会、研究会等社会组织", .duty, "根据全省社会科学普及规划，通过创作社会科学普及作品、撰写社会科学普及读物以及举办讲座、论坛等公益活动的方式，开展社会科学普及活动"⟩
theorem rule_c2e25f8bfe74_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_c2e25f8bfe74_14 s allSeen xs = positive check_c2e25f8bfe74_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c2e25f8bfe74_14 x) ∧
    (review check_c2e25f8bfe74_14 s allSeen xs = negative check_c2e25f8bfe74_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c2e25f8bfe74_14 xs = .no) :=
  ⟨positive_iff check_c2e25f8bfe74_14 s allSeen xs, negative_iff check_c2e25f8bfe74_14 s allSeen xs⟩
example : tests check_c2e25f8bfe74_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第二十七条（节选）　工会、共青团、妇联等群团组织应当根据各自工作对象的特点，结合年度工作安排组织开展多种形式的科普活动，提升职工、青少年、妇女儿童的科学素质水平。
义务履行逐份记录核对
-/
def check_f0bfc5e30677_27 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", .duty, "根据各自工作对象的特点，结合年度工作安排组织开展多种形式的科普活动，提升职工、青少年、妇女儿童的科学素质水平"⟩
theorem rule_f0bfc5e30677_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0bfc5e30677_27 s allSeen xs = positive check_f0bfc5e30677_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0bfc5e30677_27 x) ∧
    (review check_f0bfc5e30677_27 s allSeen xs = negative check_f0bfc5e30677_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0bfc5e30677_27 xs = .no) :=
  ⟨positive_iff check_f0bfc5e30677_27 s allSeen xs, negative_iff check_f0bfc5e30677_27 s allSeen xs⟩
example : tests check_f0bfc5e30677_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十二条（节选）　超过节能标准或者单位产品能耗限额的用能单位，应当把降低能耗列为技术改造的重点。
义务履行逐份记录核对
-/
def check_50409fafc431_22 : Rule :=
  ⟨"超过节能标准或者单位产品能耗限额的用能单位", .duty, "把降低能耗列为技术改造的重点"⟩
theorem rule_50409fafc431_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_50409fafc431_22 s allSeen xs = positive check_50409fafc431_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50409fafc431_22 x) ∧
    (review check_50409fafc431_22 s allSeen xs = negative check_50409fafc431_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50409fafc431_22 xs = .no) :=
  ⟨positive_iff check_50409fafc431_22 s allSeen xs, negative_iff check_50409fafc431_22 s allSeen xs⟩
example : tests check_50409fafc431_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十九条（节选）　省人民政府可以依据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_42a641fe546f_49 : Rule :=
  ⟨"省人民政府", .permission, "依据本条例制定实施办法"⟩
theorem rule_42a641fe546f_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_42a641fe546f_49 s allSeen xs = positive check_42a641fe546f_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_42a641fe546f_49 x) ∧
    (review check_42a641fe546f_49 s allSeen xs = negative check_42a641fe546f_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_42a641fe546f_49 xs = .no) :=
  ⟨positive_iff check_42a641fe546f_49 s allSeen xs, negative_iff check_42a641fe546f_49 s allSeen xs⟩
example : tests check_42a641fe546f_49 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十七条（节选）　公民、法人和其他组织有权对行政许可的设定和实施，向行政许可的设定机关、实施机关或者机构编制管理机关提出意见和建议。
权利行使逐份记录核对
-/
def check_dcb392ab084b_27 : Rule :=
  ⟨"公民、法人和其他组织", .right, "对行政许可的设定和实施，向行政许可的设定机关、实施机关或者机构编制管理机关提出意见和建议"⟩
theorem rule_dcb392ab084b_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_dcb392ab084b_27 s allSeen xs = positive check_dcb392ab084b_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dcb392ab084b_27 x) ∧
    (review check_dcb392ab084b_27 s allSeen xs = negative check_dcb392ab084b_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dcb392ab084b_27 xs = .no) :=
  ⟨positive_iff check_dcb392ab084b_27 s allSeen xs, negative_iff check_dcb392ab084b_27 s allSeen xs⟩
example : tests check_dcb392ab084b_27 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
