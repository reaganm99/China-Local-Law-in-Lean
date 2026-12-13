import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十四条（节选）　主席团应当将批准计划和预算的决议草案提请市人民代表大会全体会议表决。
义务履行逐份记录核对
-/
def check_553514854e2c_14 : Rule :=
  ⟨"主席团", .duty, "将批准计划和预算的决议草案提请市人民代表大会全体会议表决"⟩
theorem rule_553514854e2c_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_553514854e2c_14 s allSeen xs = positive check_553514854e2c_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_553514854e2c_14 x) ∧
    (review check_553514854e2c_14 s allSeen xs = negative check_553514854e2c_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_553514854e2c_14 xs = .no) :=
  ⟨positive_iff check_553514854e2c_14 s allSeen xs, negative_iff check_553514854e2c_14 s allSeen xs⟩
example : tests check_553514854e2c_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十六条（节选）　房产、工商、税务、劳动保障和统计等有关行政管理部门应当向管理中心提供单位及其职工的相关信息。
义务履行逐份记录核对
-/
def check_3bb4f3e4859a_36 : Rule :=
  ⟨"房产、工商、税务、劳动保障和统计等有关行政管理部门", .duty, "向管理中心提供单位及其职工的相关信息"⟩
theorem rule_3bb4f3e4859a_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_3bb4f3e4859a_36 s allSeen xs = positive check_3bb4f3e4859a_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3bb4f3e4859a_36 x) ∧
    (review check_3bb4f3e4859a_36 s allSeen xs = negative check_3bb4f3e4859a_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3bb4f3e4859a_36 xs = .no) :=
  ⟨positive_iff check_3bb4f3e4859a_36 s allSeen xs, negative_iff check_3bb4f3e4859a_36 s allSeen xs⟩
example : tests check_3bb4f3e4859a_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第二十五条（节选）　居家和社区养老服务组织应当配备与服务项目相适应的设施设备、场所和工作人员；
义务履行逐份记录核对
-/
def check_bec7f38206cb_25 : Rule :=
  ⟨"居家和社区养老服务组织", .duty, "配备与服务项目相适应的设施设备、场所和工作人员"⟩
theorem rule_bec7f38206cb_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_bec7f38206cb_25 s allSeen xs = positive check_bec7f38206cb_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bec7f38206cb_25 x) ∧
    (review check_bec7f38206cb_25 s allSeen xs = negative check_bec7f38206cb_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bec7f38206cb_25 xs = .no) :=
  ⟨positive_iff check_bec7f38206cb_25 s allSeen xs, negative_iff check_bec7f38206cb_25 s allSeen xs⟩
example : tests check_bec7f38206cb_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十六条（节选）　符合条件的华侨投资企业、华侨社会组织，可以承接政府购买的服务项目。
可选行为逐份记录核对
-/
def check_1e1b99f27bb0_16 : Rule :=
  ⟨"符合条件的华侨投资企业、华侨社会组织", .permission, "承接政府购买的服务项目"⟩
theorem rule_1e1b99f27bb0_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_1e1b99f27bb0_16 s allSeen xs = positive check_1e1b99f27bb0_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1e1b99f27bb0_16 x) ∧
    (review check_1e1b99f27bb0_16 s allSeen xs = negative check_1e1b99f27bb0_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1e1b99f27bb0_16 xs = .no) :=
  ⟨positive_iff check_1e1b99f27bb0_16 s allSeen xs, negative_iff check_1e1b99f27bb0_16 s allSeen xs⟩
example : tests check_1e1b99f27bb0_16 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第七条（节选）　市、区人民政府和江北新区管理机构应当为国家公祭活动、国家公祭设施的保护和管理以及南京大屠杀史实研究、展览与传播工作，提供政策保障和经费支持。
义务履行逐份记录核对
-/
def check_b818cb4a569f_7 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .duty, "为国家公祭活动、国家公祭设施的保护和管理以及南京大屠杀史实研究、展览与传播工作，提供政策保障和经费支持"⟩
theorem rule_b818cb4a569f_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b818cb4a569f_7 s allSeen xs = positive check_b818cb4a569f_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b818cb4a569f_7 x) ∧
    (review check_b818cb4a569f_7 s allSeen xs = negative check_b818cb4a569f_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b818cb4a569f_7 xs = .no) :=
  ⟨positive_iff check_b818cb4a569f_7 s allSeen xs, negative_iff check_b818cb4a569f_7 s allSeen xs⟩
example : tests check_b818cb4a569f_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十九条（节选）　街道办事处、镇人民政府应当对社区居民委员会、村民委员会报送的材料进行审核，提出审核意见，报送区、县民政部门。
义务履行逐份记录核对
-/
def check_70a9780dd790_19 : Rule :=
  ⟨"街道办事处、镇人民政府", .duty, "对社区居民委员会、村民委员会报送的材料进行审核，提出审核意见，报送区、县民政部门"⟩
theorem rule_70a9780dd790_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_70a9780dd790_19 s allSeen xs = positive check_70a9780dd790_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_70a9780dd790_19 x) ∧
    (review check_70a9780dd790_19 s allSeen xs = negative check_70a9780dd790_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_70a9780dd790_19 xs = .no) :=
  ⟨positive_iff check_70a9780dd790_19 s allSeen xs, negative_iff check_70a9780dd790_19 s allSeen xs⟩
example : tests check_70a9780dd790_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第二十二条（节选）　街道办事处、镇人民政府应当从批准享受之月起，按月发放最低生活保障金；
义务履行逐份记录核对
-/
def check_70a9780dd790_22 : Rule :=
  ⟨"街道办事处、镇人民政府", .duty, "从批准享受之月起，按月发放最低生活保障金"⟩
theorem rule_70a9780dd790_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_70a9780dd790_22 s allSeen xs = positive check_70a9780dd790_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_70a9780dd790_22 x) ∧
    (review check_70a9780dd790_22 s allSeen xs = negative check_70a9780dd790_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_70a9780dd790_22 xs = .no) :=
  ⟨positive_iff check_70a9780dd790_22 s allSeen xs, negative_iff check_70a9780dd790_22 s allSeen xs⟩
example : tests check_70a9780dd790_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十四条（节选）　市规划和自然资源行政主管部门应当在相关建设项目的规划审批中统筹地下管线的空间安排。
义务履行逐份记录核对
-/
def check_76c6519fcf02_14 : Rule :=
  ⟨"市规划和自然资源行政主管部门", .duty, "在相关建设项目的规划审批中统筹地下管线的空间安排"⟩
theorem rule_76c6519fcf02_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_76c6519fcf02_14 s allSeen xs = positive check_76c6519fcf02_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76c6519fcf02_14 x) ∧
    (review check_76c6519fcf02_14 s allSeen xs = negative check_76c6519fcf02_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76c6519fcf02_14 xs = .no) :=
  ⟨positive_iff check_76c6519fcf02_14 s allSeen xs, negative_iff check_76c6519fcf02_14 s allSeen xs⟩
example : tests check_76c6519fcf02_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四条（节选）　工会、共产主义青年团、残疾人联合会、科学技术协会、红十字会等群团组织应当在各自工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_b4f23f7b5c93_4 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会、科学技术协会、红十字会等群团组织", .duty, "在各自工作范围内，做好维护妇女权益的工作"⟩
theorem rule_b4f23f7b5c93_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_b4f23f7b5c93_4 s allSeen xs = positive check_b4f23f7b5c93_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b4f23f7b5c93_4 x) ∧
    (review check_b4f23f7b5c93_4 s allSeen xs = negative check_b4f23f7b5c93_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b4f23f7b5c93_4 xs = .no) :=
  ⟨positive_iff check_b4f23f7b5c93_4 s allSeen xs, negative_iff check_b4f23f7b5c93_4 s allSeen xs⟩
example : tests check_b4f23f7b5c93_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二十三条（节选）　生产经营单位应当关注从业人员的身体、心理状况和行为习惯；
义务履行逐份记录核对
-/
def check_6ccc1caf355f_23 : Rule :=
  ⟨"生产经营单位", .duty, "关注从业人员的身体、心理状况和行为习惯"⟩
theorem rule_6ccc1caf355f_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_6ccc1caf355f_23 s allSeen xs = positive check_6ccc1caf355f_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6ccc1caf355f_23 x) ∧
    (review check_6ccc1caf355f_23 s allSeen xs = negative check_6ccc1caf355f_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6ccc1caf355f_23 xs = .no) :=
  ⟨positive_iff check_6ccc1caf355f_23 s allSeen xs, negative_iff check_6ccc1caf355f_23 s allSeen xs⟩
example : tests check_6ccc1caf355f_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构应当将律师工作纳入国民经济和社会发展规划或者相关专项规划，支持和保障律师行业高质量发展。
义务履行逐份记录核对
-/
def check_b837f99564d0_4 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .duty, "将律师工作纳入国民经济和社会发展规划或者相关专项规划，支持和保障律师行业高质量发展"⟩
theorem rule_b837f99564d0_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_b837f99564d0_4 s allSeen xs = positive check_b837f99564d0_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b837f99564d0_4 x) ∧
    (review check_b837f99564d0_4 s allSeen xs = negative check_b837f99564d0_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b837f99564d0_4 xs = .no) :=
  ⟨positive_iff check_b837f99564d0_4 s allSeen xs, negative_iff check_b837f99564d0_4 s allSeen xs⟩
example : tests check_b837f99564d0_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第三十五条（节选）　市人民政府可以根据本条例制定实施细则，向社会公布后施行。
可选行为逐份记录核对
-/
def check_6746d94ace10_35 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则，向社会公布后施行"⟩
theorem rule_6746d94ace10_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_6746d94ace10_35 s allSeen xs = positive check_6746d94ace10_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6746d94ace10_35 x) ∧
    (review check_6746d94ace10_35 s allSeen xs = negative check_6746d94ace10_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6746d94ace10_35 xs = .no) :=
  ⟨positive_iff check_6746d94ace10_35 s allSeen xs, negative_iff check_6746d94ace10_35 s allSeen xs⟩
example : tests check_6746d94ace10_35 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三十六条（节选）　排水行政主管部门应当对公共排水设施设置保护标识。
义务履行逐份记录核对
-/
def check_6c0d80ebec7c_36 : Rule :=
  ⟨"排水行政主管部门", .duty, "对公共排水设施设置保护标识"⟩
theorem rule_6c0d80ebec7c_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_6c0d80ebec7c_36 s allSeen xs = positive check_6c0d80ebec7c_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6c0d80ebec7c_36 x) ∧
    (review check_6c0d80ebec7c_36 s allSeen xs = negative check_6c0d80ebec7c_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6c0d80ebec7c_36 xs = .no) :=
  ⟨positive_iff check_6c0d80ebec7c_36 s allSeen xs, negative_iff check_6c0d80ebec7c_36 s allSeen xs⟩
example : tests check_6c0d80ebec7c_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第五条（节选）　政府有关部门和其他相关单位、个人应当配合并协助审计机关实施政府投资建设项目审计监督工作。
义务履行逐份记录核对
-/
def check_b57331b048d5_5 : Rule :=
  ⟨"政府有关部门和其他相关单位、个人", .duty, "配合并协助审计机关实施政府投资建设项目审计监督工作"⟩
theorem rule_b57331b048d5_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_b57331b048d5_5 s allSeen xs = positive check_b57331b048d5_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b57331b048d5_5 x) ∧
    (review check_b57331b048d5_5 s allSeen xs = negative check_b57331b048d5_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b57331b048d5_5 xs = .no) :=
  ⟨positive_iff check_b57331b048d5_5 s allSeen xs, negative_iff check_b57331b048d5_5 s allSeen xs⟩
example : tests check_b57331b048d5_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第十九条（节选）　父母或者其他监护人应当根据未成年人不同阶段的生理和心理发育特点，正确实施教育。
义务履行逐份记录核对
-/
def check_5e2eff7eb2ce_19 : Rule :=
  ⟨"父母或者其他监护人", .duty, "根据未成年人不同阶段的生理和心理发育特点，正确实施教育"⟩
theorem rule_5e2eff7eb2ce_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_5e2eff7eb2ce_19 s allSeen xs = positive check_5e2eff7eb2ce_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5e2eff7eb2ce_19 x) ∧
    (review check_5e2eff7eb2ce_19 s allSeen xs = negative check_5e2eff7eb2ce_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5e2eff7eb2ce_19 xs = .no) :=
  ⟨positive_iff check_5e2eff7eb2ce_19 s allSeen xs, negative_iff check_5e2eff7eb2ce_19 s allSeen xs⟩
example : tests check_5e2eff7eb2ce_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十一条（节选）　审批部门应当对建设单位恢复或者重建湿地的情况进行监督。
义务履行逐份记录核对
-/
def check_917950f65257_21 : Rule :=
  ⟨"审批部门", .duty, "对建设单位恢复或者重建湿地的情况进行监督"⟩
theorem rule_917950f65257_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_917950f65257_21 s allSeen xs = positive check_917950f65257_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_917950f65257_21 x) ∧
    (review check_917950f65257_21 s allSeen xs = negative check_917950f65257_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_917950f65257_21 xs = .no) :=
  ⟨positive_iff check_917950f65257_21 s allSeen xs, negative_iff check_917950f65257_21 s allSeen xs⟩
example : tests check_917950f65257_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十二条（节选）　区人民政府、江北新区管理机构和市有关行政主管部门应当根据市环境卫生专项规划，结合城市基础设施建设进度和生活垃圾管理需要，及时组织建设生活垃圾收集、储存、分拣、转运、处置等设施。
义务履行逐份记录核对
-/
def check_ed9d801dc2e4_12 : Rule :=
  ⟨"区人民政府、江北新区管理机构和市有关行政主管部门", .duty, "根据市环境卫生专项规划，结合城市基础设施建设进度和生活垃圾管理需要，及时组织建设生活垃圾收集、储存、分拣、转运、处置等设施"⟩
theorem rule_ed9d801dc2e4_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_ed9d801dc2e4_12 s allSeen xs = positive check_ed9d801dc2e4_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ed9d801dc2e4_12 x) ∧
    (review check_ed9d801dc2e4_12 s allSeen xs = negative check_ed9d801dc2e4_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ed9d801dc2e4_12 xs = .no) :=
  ⟨positive_iff check_ed9d801dc2e4_12 s allSeen xs, negative_iff check_ed9d801dc2e4_12 s allSeen xs⟩
example : tests check_ed9d801dc2e4_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第十条（节选）　市、区人民政府、江北新区管理机构以及相关部门应当科学、民主、依法决策，实行决策、执行、管理、服务、结果公开，提高政府工作透明度。
义务履行逐份记录核对
-/
def check_515e0fb155dc_10 : Rule :=
  ⟨"市、区人民政府、江北新区管理机构以及相关部门", .duty, "科学、民主、依法决策，实行决策、执行、管理、服务、结果公开，提高政府工作透明度"⟩
theorem rule_515e0fb155dc_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_515e0fb155dc_10 s allSeen xs = positive check_515e0fb155dc_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_515e0fb155dc_10 x) ∧
    (review check_515e0fb155dc_10 s allSeen xs = negative check_515e0fb155dc_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_515e0fb155dc_10 xs = .no) :=
  ⟨positive_iff check_515e0fb155dc_10 s allSeen xs, negative_iff check_515e0fb155dc_10 s allSeen xs⟩
example : tests check_515e0fb155dc_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第三十一条（节选）　宣传、党史、文化和旅游等部门应当鼓励和支持以雨花英烈事迹与精神为题材的文艺创作，打造文学、影视、戏剧、美术、音乐等文艺精品。
义务履行逐份记录核对
-/
def check_3cadbf8f573a_31 : Rule :=
  ⟨"宣传、党史、文化和旅游等部门", .duty, "鼓励和支持以雨花英烈事迹与精神为题材的文艺创作，打造文学、影视、戏剧、美术、音乐等文艺精品"⟩
theorem rule_3cadbf8f573a_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_3cadbf8f573a_31 s allSeen xs = positive check_3cadbf8f573a_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3cadbf8f573a_31 x) ∧
    (review check_3cadbf8f573a_31 s allSeen xs = negative check_3cadbf8f573a_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3cadbf8f573a_31 xs = .no) :=
  ⟨positive_iff check_3cadbf8f573a_31 s allSeen xs, negative_iff check_3cadbf8f573a_31 s allSeen xs⟩
example : tests check_3cadbf8f573a_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
