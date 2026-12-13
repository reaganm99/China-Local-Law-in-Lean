import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第三十五条（节选）　城市供水企业的电工、变电设备检修工、水生产处理工等关键岗位人员，应当经过培训合格后，持证上岗。
义务履行逐份记录核对
-/
def check_7b8391d0e3f8_35 : Rule :=
  ⟨"城市供水企业的电工、变电设备检修工、水生产处理工等关键岗位人员", .duty, "经过培训合格后，持证上岗"⟩
theorem rule_7b8391d0e3f8_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_7b8391d0e3f8_35 s allSeen xs = positive check_7b8391d0e3f8_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7b8391d0e3f8_35 x) ∧
    (review check_7b8391d0e3f8_35 s allSeen xs = negative check_7b8391d0e3f8_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7b8391d0e3f8_35 xs = .no) :=
  ⟨positive_iff check_7b8391d0e3f8_35 s allSeen xs, negative_iff check_7b8391d0e3f8_35 s allSeen xs⟩
example : tests check_7b8391d0e3f8_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十一条（节选）　工业、商业、粮食、服务部门应当重视生产、经营老年人需要的商品、食品，逐步扩大为老年人服务的项目，方便老年人的生活。
义务履行逐份记录核对
-/
def check_80470668d3a0_21 : Rule :=
  ⟨"工业、商业、粮食、服务部门", .duty, "重视生产、经营老年人需要的商品、食品，逐步扩大为老年人服务的项目，方便老年人的生活"⟩
theorem rule_80470668d3a0_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_80470668d3a0_21 s allSeen xs = positive check_80470668d3a0_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_80470668d3a0_21 x) ∧
    (review check_80470668d3a0_21 s allSeen xs = negative check_80470668d3a0_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_80470668d3a0_21 xs = .no) :=
  ⟨positive_iff check_80470668d3a0_21 s allSeen xs, negative_iff check_80470668d3a0_21 s allSeen xs⟩
example : tests check_80470668d3a0_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十八条（节选）　乡、村两级集体经济组织应当从其举办的企业以工补农、建农的资金中，提取一定数额，用于本乡、村农业技术推广的投入。
义务履行逐份记录核对
-/
def check_f2cfa542b52f_28 : Rule :=
  ⟨"乡、村两级集体经济组织", .duty, "从其举办的企业以工补农、建农的资金中，提取一定数额，用于本乡、村农业技术推广的投入"⟩
theorem rule_f2cfa542b52f_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_f2cfa542b52f_28 s allSeen xs = positive check_f2cfa542b52f_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f2cfa542b52f_28 x) ∧
    (review check_f2cfa542b52f_28 s allSeen xs = negative check_f2cfa542b52f_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f2cfa542b52f_28 xs = .no) :=
  ⟨positive_iff check_f2cfa542b52f_28 s allSeen xs, negative_iff check_f2cfa542b52f_28 s allSeen xs⟩
example : tests check_f2cfa542b52f_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六十六条（节选）　市、县（市）、乡（镇）人民政府应当向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督。
义务履行逐份记录核对
-/
def check_5152916e18a2_66 : Rule :=
  ⟨"市、县（市）、乡（镇）人民政府", .duty, "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督"⟩
theorem rule_5152916e18a2_66 (s allSeen : Fact) (xs : List Entry) :
    (review check_5152916e18a2_66 s allSeen xs = positive check_5152916e18a2_66.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5152916e18a2_66 x) ∧
    (review check_5152916e18a2_66 s allSeen xs = negative check_5152916e18a2_66.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5152916e18a2_66 xs = .no) :=
  ⟨positive_iff check_5152916e18a2_66 s allSeen xs, negative_iff check_5152916e18a2_66 s allSeen xs⟩
example : tests check_5152916e18a2_66 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第十八条（节选）　县（市）、双阳区、九台区城建档案管理机构应当在每年3月31日前，向市城建档案管理机构报送上年度城建档案目录。
义务履行逐份记录核对
-/
def check_36271675561a_18 : Rule :=
  ⟨"县（市）、双阳区、九台区城建档案管理机构", .duty, "在每年3月31日前，向市城建档案管理机构报送上年度城建档案目录"⟩
theorem rule_36271675561a_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_36271675561a_18 s allSeen xs = positive check_36271675561a_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_36271675561a_18 x) ∧
    (review check_36271675561a_18 s allSeen xs = negative check_36271675561a_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_36271675561a_18 xs = .no) :=
  ⟨positive_iff check_36271675561a_18 s allSeen xs, negative_iff check_36271675561a_18 s allSeen xs⟩
example : tests check_36271675561a_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第七条（节选）　房屋安全责任人应当按照房屋设计用途合理使用房屋，保证房屋原有的整体性、抗震性和结构安全。
义务履行逐份记录核对
-/
def check_f9676546c285_7 : Rule :=
  ⟨"房屋安全责任人", .duty, "按照房屋设计用途合理使用房屋，保证房屋原有的整体性、抗震性和结构安全"⟩
theorem rule_f9676546c285_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9676546c285_7 s allSeen xs = positive check_f9676546c285_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9676546c285_7 x) ∧
    (review check_f9676546c285_7 s allSeen xs = negative check_f9676546c285_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9676546c285_7 xs = .no) :=
  ⟨positive_iff check_f9676546c285_7 s allSeen xs, negative_iff check_f9676546c285_7 s allSeen xs⟩
example : tests check_f9676546c285_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十条（节选）　市节约用水管理部门应将年度节约用水统计汇总表，报市节约用水行政主管部门，并抄报同级水行政主管部门。
义务履行逐份记录核对
-/
def check_fcab172d4a99_30 : Rule :=
  ⟨"市节约用水管理部门", .duty, "将年度节约用水统计汇总表，报市节约用水行政主管部门，并抄报同级水行政主管部门"⟩
theorem rule_fcab172d4a99_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcab172d4a99_30 s allSeen xs = positive check_fcab172d4a99_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcab172d4a99_30 x) ∧
    (review check_fcab172d4a99_30 s allSeen xs = negative check_fcab172d4a99_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcab172d4a99_30 xs = .no) :=
  ⟨positive_iff check_fcab172d4a99_30 s allSeen xs, negative_iff check_fcab172d4a99_30 s allSeen xs⟩
example : tests check_fcab172d4a99_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第七条（节选）　市、县（市）、双阳区、九台区人民政府水土保持主管部门应当依据水土流失调查结果划定并公告水土流失重点预防区和重点治理区。
义务履行逐份记录核对
-/
def check_1bdda1a1df97_7 : Rule :=
  ⟨"市、县（市）、双阳区、九台区人民政府水土保持主管部门", .duty, "依据水土流失调查结果划定并公告水土流失重点预防区和重点治理区"⟩
theorem rule_1bdda1a1df97_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_1bdda1a1df97_7 s allSeen xs = positive check_1bdda1a1df97_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1bdda1a1df97_7 x) ∧
    (review check_1bdda1a1df97_7 s allSeen xs = negative check_1bdda1a1df97_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1bdda1a1df97_7 xs = .no) :=
  ⟨positive_iff check_1bdda1a1df97_7 s allSeen xs, negative_iff check_1bdda1a1df97_7 s allSeen xs⟩
example : tests check_1bdda1a1df97_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十三条（节选）　取水单位或者个人应当在每年的十二月三十一日前向水行政主管部门报送本年度的取水情况和下一年度取水计划建议。
义务履行逐份记录核对
-/
def check_16ca5008cc00_33 : Rule :=
  ⟨"取水单位或者个人", .duty, "在每年的十二月三十一日前向水行政主管部门报送本年度的取水情况和下一年度取水计划建议"⟩
theorem rule_16ca5008cc00_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_16ca5008cc00_33 s allSeen xs = positive check_16ca5008cc00_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_16ca5008cc00_33 x) ∧
    (review check_16ca5008cc00_33 s allSeen xs = negative check_16ca5008cc00_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_16ca5008cc00_33 xs = .no) :=
  ⟨positive_iff check_16ca5008cc00_33 s allSeen xs, negative_iff check_16ca5008cc00_33 s allSeen xs⟩
example : tests check_16ca5008cc00_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第四十一条（节选）　长春市人民政府可以根据本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_ed6aa9107147_41 : Rule :=
  ⟨"长春市人民政府", .permission, "根据本条例制定具体实施办法"⟩
theorem rule_ed6aa9107147_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_ed6aa9107147_41 s allSeen xs = positive check_ed6aa9107147_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ed6aa9107147_41 x) ∧
    (review check_ed6aa9107147_41 s allSeen xs = negative check_ed6aa9107147_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ed6aa9107147_41 xs = .no) :=
  ⟨positive_iff check_ed6aa9107147_41 s allSeen xs, negative_iff check_ed6aa9107147_41 s allSeen xs⟩
example : tests check_ed6aa9107147_41 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十七条（节选）　市、县（市）区人民政府统计机构应当指导和规范统计调查对象建立统计台账。
义务履行逐份记录核对
-/
def check_b878de13e74a_37 : Rule :=
  ⟨"市、县（市）区人民政府统计机构", .duty, "指导和规范统计调查对象建立统计台账"⟩
theorem rule_b878de13e74a_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_b878de13e74a_37 s allSeen xs = positive check_b878de13e74a_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b878de13e74a_37 x) ∧
    (review check_b878de13e74a_37 s allSeen xs = negative check_b878de13e74a_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b878de13e74a_37 xs = .no) :=
  ⟨positive_iff check_b878de13e74a_37 s allSeen xs, negative_iff check_b878de13e74a_37 s allSeen xs⟩
example : tests check_b878de13e74a_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第六条（节选）　街道办事处应当不断提升社会治理效能，畅通和规范群众诉求表达、利益协调、权益保障通道，努力建设人人有责、人人尽责、人人享有的社会治理共同体。
义务履行逐份记录核对
-/
def check_f05c7bb461dc_6 : Rule :=
  ⟨"街道办事处", .duty, "不断提升社会治理效能，畅通和规范群众诉求表达、利益协调、权益保障通道，努力建设人人有责、人人尽责、人人享有的社会治理共同体"⟩
theorem rule_f05c7bb461dc_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_f05c7bb461dc_6 s allSeen xs = positive check_f05c7bb461dc_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f05c7bb461dc_6 x) ∧
    (review check_f05c7bb461dc_6 s allSeen xs = negative check_f05c7bb461dc_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f05c7bb461dc_6 xs = .no) :=
  ⟨positive_iff check_f05c7bb461dc_6 s allSeen xs, negative_iff check_f05c7bb461dc_6 s allSeen xs⟩
example : tests check_f05c7bb461dc_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十五条（节选）　街道办事处应当了解和反映辖区基本民生需求，组织落实有关保障政策，配合县（市）区人民政府有关部门、人民团体等做好低收入家庭和困境儿童、老年人、残疾人等特殊困难群体的权益保障工作。
义务履行逐份记录核对
-/
def check_f05c7bb461dc_15 : Rule :=
  ⟨"街道办事处", .duty, "了解和反映辖区基本民生需求，组织落实有关保障政策，配合县（市）区人民政府有关部门、人民团体等做好低收入家庭和困境儿童、老年人、残疾人等特殊困难群体的权益保障工作"⟩
theorem rule_f05c7bb461dc_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_f05c7bb461dc_15 s allSeen xs = positive check_f05c7bb461dc_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f05c7bb461dc_15 x) ∧
    (review check_f05c7bb461dc_15 s allSeen xs = negative check_f05c7bb461dc_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f05c7bb461dc_15 xs = .no) :=
  ⟨positive_iff check_f05c7bb461dc_15 s allSeen xs, negative_iff check_f05c7bb461dc_15 s allSeen xs⟩
example : tests check_f05c7bb461dc_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第十九条（节选）　街道办事处应当根据辖区居民需求，协助有关部门或者引导市场主体和社会组织建设惠民商铺、家政服务、社会志愿服务等设施、网点和平台，开展便民利民服务活动。
义务履行逐份记录核对
-/
def check_f05c7bb461dc_19 : Rule :=
  ⟨"街道办事处", .duty, "根据辖区居民需求，协助有关部门或者引导市场主体和社会组织建设惠民商铺、家政服务、社会志愿服务等设施、网点和平台，开展便民利民服务活动"⟩
theorem rule_f05c7bb461dc_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_f05c7bb461dc_19 s allSeen xs = positive check_f05c7bb461dc_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f05c7bb461dc_19 x) ∧
    (review check_f05c7bb461dc_19 s allSeen xs = negative check_f05c7bb461dc_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f05c7bb461dc_19 xs = .no) :=
  ⟨positive_iff check_f05c7bb461dc_19 s allSeen xs, negative_iff check_f05c7bb461dc_19 s allSeen xs⟩
example : tests check_f05c7bb461dc_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十五条（节选）　街道办事处应当指导、支持和帮助社区居民委员会开展居民自我管理、自我教育、自我服务等群众性自治活动。
义务履行逐份记录核对
-/
def check_f05c7bb461dc_35 : Rule :=
  ⟨"街道办事处", .duty, "指导、支持和帮助社区居民委员会开展居民自我管理、自我教育、自我服务等群众性自治活动"⟩
theorem rule_f05c7bb461dc_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_f05c7bb461dc_35 s allSeen xs = positive check_f05c7bb461dc_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f05c7bb461dc_35 x) ∧
    (review check_f05c7bb461dc_35 s allSeen xs = negative check_f05c7bb461dc_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f05c7bb461dc_35 xs = .no) :=
  ⟨positive_iff check_f05c7bb461dc_35 s allSeen xs, negative_iff check_f05c7bb461dc_35 s allSeen xs⟩
example : tests check_f05c7bb461dc_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第十二条（节选）　县（市）区野生动物保护主管部门应当在野生动物保护重点区域陆域边界设置区域标识。
义务履行逐份记录核对
-/
def check_0c94c44f86b9_12 : Rule :=
  ⟨"县（市）区野生动物保护主管部门", .duty, "在野生动物保护重点区域陆域边界设置区域标识"⟩
theorem rule_0c94c44f86b9_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c94c44f86b9_12 s allSeen xs = positive check_0c94c44f86b9_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c94c44f86b9_12 x) ∧
    (review check_0c94c44f86b9_12 s allSeen xs = negative check_0c94c44f86b9_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c94c44f86b9_12 xs = .no) :=
  ⟨positive_iff check_0c94c44f86b9_12 s allSeen xs, negative_iff check_0c94c44f86b9_12 s allSeen xs⟩
example : tests check_0c94c44f86b9_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
