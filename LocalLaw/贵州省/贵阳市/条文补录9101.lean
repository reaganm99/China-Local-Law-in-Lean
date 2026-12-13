import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第二十四条（节选）　异地申请宅基地新建住宅的农村村民，应当按照农村宅基地使用承诺书将原有宅基地退回村级组织。
义务履行逐份记录核对
-/
def check_bb6772669a0f_24 : Rule :=
  ⟨"异地申请宅基地新建住宅的农村村民", .duty, "按照农村宅基地使用承诺书将原有宅基地退回村级组织"⟩
theorem rule_bb6772669a0f_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb6772669a0f_24 s allSeen xs = positive check_bb6772669a0f_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb6772669a0f_24 x) ∧
    (review check_bb6772669a0f_24 s allSeen xs = negative check_bb6772669a0f_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb6772669a0f_24 xs = .no) :=
  ⟨positive_iff check_bb6772669a0f_24 s allSeen xs, negative_iff check_bb6772669a0f_24 s allSeen xs⟩
example : tests check_bb6772669a0f_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十九条（节选）　农村集体经济组织可以从村级集体经济收入中提取一定比例的资金，通过一事一议的方式用于农村生活垃圾治理，并将资金使用情况公开。
可选行为逐份记录核对
-/
def check_5d5472d2cef0_19 : Rule :=
  ⟨"农村集体经济组织", .permission, "从村级集体经济收入中提取一定比例的资金，通过一事一议的方式用于农村生活垃圾治理，并将资金使用情况公开"⟩
theorem rule_5d5472d2cef0_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d5472d2cef0_19 s allSeen xs = positive check_5d5472d2cef0_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d5472d2cef0_19 x) ∧
    (review check_5d5472d2cef0_19 s allSeen xs = negative check_5d5472d2cef0_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d5472d2cef0_19 xs = .no) :=
  ⟨positive_iff check_5d5472d2cef0_19 s allSeen xs, negative_iff check_5d5472d2cef0_19 s allSeen xs⟩
example : tests check_5d5472d2cef0_19 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第二条（节选）　本市的机关、团体、企业事业单位及其他组织（以下简称单位）和个人，应当遵守本规定。
义务履行逐份记录核对
-/
def check_aeb66d2ed47f_2 : Rule :=
  ⟨"本市的机关、团体、企业事业单位及其他组织（以下简称单位）和个人", .duty, "遵守本规定"⟩
theorem rule_aeb66d2ed47f_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_aeb66d2ed47f_2 s allSeen xs = positive check_aeb66d2ed47f_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aeb66d2ed47f_2 x) ∧
    (review check_aeb66d2ed47f_2 s allSeen xs = negative check_aeb66d2ed47f_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aeb66d2ed47f_2 xs = .no) :=
  ⟨positive_iff check_aeb66d2ed47f_2 s allSeen xs, negative_iff check_aeb66d2ed47f_2 s allSeen xs⟩
example : tests check_aeb66d2ed47f_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第十条（节选）　社区服务管理机构应当围绕服务群众、凝聚人心、优化管理、维护稳定和促进和谐的要求，开展社区公共服务和社会管理相关工作。
义务履行逐份记录核对
-/
def check_9eca3a134421_10 : Rule :=
  ⟨"社区服务管理机构", .duty, "围绕服务群众、凝聚人心、优化管理、维护稳定和促进和谐的要求，开展社区公共服务和社会管理相关工作"⟩
theorem rule_9eca3a134421_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_9eca3a134421_10 s allSeen xs = positive check_9eca3a134421_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9eca3a134421_10 x) ∧
    (review check_9eca3a134421_10 s allSeen xs = negative check_9eca3a134421_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9eca3a134421_10 xs = .no) :=
  ⟨positive_iff check_9eca3a134421_10 s allSeen xs, negative_iff check_9eca3a134421_10 s allSeen xs⟩
example : tests check_9eca3a134421_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十条（节选）　农村各类经济组织、农业技术推广机构、农村专业技术协会应当结合推广先进适用技术，向农民提供科学技术咨询、技术推广、技术指导等服务。
义务履行逐份记录核对
-/
def check_c61c8de13d92_20 : Rule :=
  ⟨"农村各类经济组织、农业技术推广机构、农村专业技术协会", .duty, "结合推广先进适用技术，向农民提供科学技术咨询、技术推广、技术指导等服务"⟩
theorem rule_c61c8de13d92_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_c61c8de13d92_20 s allSeen xs = positive check_c61c8de13d92_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c61c8de13d92_20 x) ∧
    (review check_c61c8de13d92_20 s allSeen xs = negative check_c61c8de13d92_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c61c8de13d92_20 xs = .no) :=
  ⟨positive_iff check_c61c8de13d92_20 s allSeen xs, negative_iff check_c61c8de13d92_20 s allSeen xs⟩
example : tests check_c61c8de13d92_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十八条（节选）　街道办事处应当根据辖区居民需求，组织建设、协助有关职能部门或者引导市场主体和社会组织建设生鲜超市、惠民商铺、家政服务、社会志愿服务等设施、网点和平台，开展便民利民服务活动。
义务履行逐份记录核对
-/
def check_84d00649208b_18 : Rule :=
  ⟨"街道办事处", .duty, "根据辖区居民需求，组织建设、协助有关职能部门或者引导市场主体和社会组织建设生鲜超市、惠民商铺、家政服务、社会志愿服务等设施、网点和平台，开展便民利民服务活动"⟩
theorem rule_84d00649208b_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_84d00649208b_18 s allSeen xs = positive check_84d00649208b_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84d00649208b_18 x) ∧
    (review check_84d00649208b_18 s allSeen xs = negative check_84d00649208b_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84d00649208b_18 xs = .no) :=
  ⟨positive_iff check_84d00649208b_18 s allSeen xs, negative_iff check_84d00649208b_18 s allSeen xs⟩
example : tests check_84d00649208b_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十四条（节选）　街道办事处可以按照本条例第十四条规定的方式或者建立孵化基地，培育辖区服务管理和社会治理需要的组织。
可选行为逐份记录核对
-/
def check_84d00649208b_34 : Rule :=
  ⟨"街道办事处", .permission, "按照本条例第十四条规定的方式或者建立孵化基地，培育辖区服务管理和社会治理需要的组织"⟩
theorem rule_84d00649208b_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_84d00649208b_34 s allSeen xs = positive check_84d00649208b_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84d00649208b_34 x) ∧
    (review check_84d00649208b_34 s allSeen xs = negative check_84d00649208b_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84d00649208b_34 xs = .no) :=
  ⟨positive_iff check_84d00649208b_34 s allSeen xs, negative_iff check_84d00649208b_34 s allSeen xs⟩
example : tests check_84d00649208b_34 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第八条（节选）　生态环境、自然资源和规划、市场监管、税务等主管部门应当在综保区派驻机构或者派驻工作人员，依法履行职责。
义务履行逐份记录核对
-/
def check_61a23c41406f_8 : Rule :=
  ⟨"生态环境、自然资源和规划、市场监管、税务等主管部门", .duty, "在综保区派驻机构或者派驻工作人员，依法履行职责"⟩
theorem rule_61a23c41406f_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_61a23c41406f_8 s allSeen xs = positive check_61a23c41406f_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61a23c41406f_8 x) ∧
    (review check_61a23c41406f_8 s allSeen xs = negative check_61a23c41406f_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61a23c41406f_8 xs = .no) :=
  ⟨positive_iff check_61a23c41406f_8 s allSeen xs, negative_iff check_61a23c41406f_8 s allSeen xs⟩
example : tests check_61a23c41406f_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
