import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十五条（节选）　市营商环境建设主管部门应当统一全市政务服务标准，推进同一事项无差别受理、同标准办理；
义务履行逐份记录核对
-/
def check_1374f146715e_25 : Rule :=
  ⟨"市营商环境建设主管部门", .duty, "统一全市政务服务标准，推进同一事项无差别受理、同标准办理"⟩
theorem rule_1374f146715e_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_1374f146715e_25 s allSeen xs = positive check_1374f146715e_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1374f146715e_25 x) ∧
    (review check_1374f146715e_25 s allSeen xs = negative check_1374f146715e_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1374f146715e_25 xs = .no) :=
  ⟨positive_iff check_1374f146715e_25 s allSeen xs, negative_iff check_1374f146715e_25 s allSeen xs⟩
example : tests check_1374f146715e_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第十一条（节选）　单位应在每年7月份对住房公积金缴存基数进行调整。
义务履行逐份记录核对
-/
def check_6ea5e7686920_11 : Rule :=
  ⟨"单位", .duty, "在每年7月份对住房公积金缴存基数进行调整"⟩
theorem rule_6ea5e7686920_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_6ea5e7686920_11 s allSeen xs = positive check_6ea5e7686920_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6ea5e7686920_11 x) ∧
    (review check_6ea5e7686920_11 s allSeen xs = negative check_6ea5e7686920_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6ea5e7686920_11 xs = .no) :=
  ⟨positive_iff check_6ea5e7686920_11 s allSeen xs, negative_iff check_6ea5e7686920_11 s allSeen xs⟩
example : tests check_6ea5e7686920_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第三十八条（节选）　中小企业主管部门及有关部门应当在受理投诉、举报后按照规定办理或者答复。
义务履行逐份记录核对
-/
def check_47043b4c55d2_38 : Rule :=
  ⟨"中小企业主管部门及有关部门", .duty, "在受理投诉、举报后按照规定办理或者答复"⟩
theorem rule_47043b4c55d2_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_47043b4c55d2_38 s allSeen xs = positive check_47043b4c55d2_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_47043b4c55d2_38 x) ∧
    (review check_47043b4c55d2_38 s allSeen xs = negative check_47043b4c55d2_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_47043b4c55d2_38 xs = .no) :=
  ⟨positive_iff check_47043b4c55d2_38 s allSeen xs, negative_iff check_47043b4c55d2_38 s allSeen xs⟩
example : tests check_47043b4c55d2_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十八条（节选）　市人民政府应在每年的第三季度向市人民代表大会常务委员会作上半年国民经济和社会发展计划执行情况的报告。
义务履行逐份记录核对
-/
def check_aec289d514b4_18 : Rule :=
  ⟨"市人民政府", .duty, "在每年的第三季度向市人民代表大会常务委员会作上半年国民经济和社会发展计划执行情况的报告"⟩
theorem rule_aec289d514b4_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_aec289d514b4_18 s allSeen xs = positive check_aec289d514b4_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aec289d514b4_18 x) ∧
    (review check_aec289d514b4_18 s allSeen xs = negative check_aec289d514b4_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aec289d514b4_18 xs = .no) :=
  ⟨positive_iff check_aec289d514b4_18 s allSeen xs, negative_iff check_aec289d514b4_18 s allSeen xs⟩
example : tests check_aec289d514b4_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十五条（节选）　市和区、县（市）人民政府应当依托自然资源和地理空间基础信息库，加强地名地址信息管理；
义务履行逐份记录核对
-/
def check_d4a0d6f40023_15 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "依托自然资源和地理空间基础信息库，加强地名地址信息管理"⟩
theorem rule_d4a0d6f40023_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_d4a0d6f40023_15 s allSeen xs = positive check_d4a0d6f40023_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d4a0d6f40023_15 x) ∧
    (review check_d4a0d6f40023_15 s allSeen xs = negative check_d4a0d6f40023_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d4a0d6f40023_15 xs = .no) :=
  ⟨positive_iff check_d4a0d6f40023_15 s allSeen xs, negative_iff check_d4a0d6f40023_15 s allSeen xs⟩
example : tests check_d4a0d6f40023_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第二十六条（节选）　下沉人员可以按照居住地或者单位驻地进行下沉，配合居民委员会开展管理和服务工作。
可选行为逐份记录核对
-/
def check_d4a0d6f40023_26 : Rule :=
  ⟨"下沉人员", .permission, "按照居住地或者单位驻地进行下沉，配合居民委员会开展管理和服务工作"⟩
theorem rule_d4a0d6f40023_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_d4a0d6f40023_26 s allSeen xs = positive check_d4a0d6f40023_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d4a0d6f40023_26 x) ∧
    (review check_d4a0d6f40023_26 s allSeen xs = negative check_d4a0d6f40023_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d4a0d6f40023_26 xs = .no) :=
  ⟨positive_iff check_d4a0d6f40023_26 s allSeen xs, negative_iff check_d4a0d6f40023_26 s allSeen xs⟩
example : tests check_d4a0d6f40023_26 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十九条（节选）　市和区、县（市）人民政府应当根据城市道路设施量和国家、省确定的城市道路维护定额标准，按年度安排相应的资金用于城市道路的养护和维修。
义务履行逐份记录核对
-/
def check_986a460e49dd_19 : Rule :=
  ⟨"市和区、县（市）人民政府", .duty, "根据城市道路设施量和国家、省确定的城市道路维护定额标准，按年度安排相应的资金用于城市道路的养护和维修"⟩
theorem rule_986a460e49dd_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_986a460e49dd_19 s allSeen xs = positive check_986a460e49dd_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_986a460e49dd_19 x) ∧
    (review check_986a460e49dd_19 s allSeen xs = negative check_986a460e49dd_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_986a460e49dd_19 xs = .no) :=
  ⟨positive_iff check_986a460e49dd_19 s allSeen xs, negative_iff check_986a460e49dd_19 s allSeen xs⟩
example : tests check_986a460e49dd_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第六条（节选）　市和区、县（市）工会可以在本地区范围内组织开展综合或者专项劳动法律、法规执行情况的监督检查活动。
可选行为逐份记录核对
-/
def check_fe5935cf430c_6 : Rule :=
  ⟨"市和区、县（市）工会", .permission, "在本地区范围内组织开展综合或者专项劳动法律、法规执行情况的监督检查活动"⟩
theorem rule_fe5935cf430c_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_fe5935cf430c_6 s allSeen xs = positive check_fe5935cf430c_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fe5935cf430c_6 x) ∧
    (review check_fe5935cf430c_6 s allSeen xs = negative check_fe5935cf430c_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fe5935cf430c_6 xs = .no) :=
  ⟨positive_iff check_fe5935cf430c_6 s allSeen xs, negative_iff check_fe5935cf430c_6 s allSeen xs⟩
example : tests check_fe5935cf430c_6 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第十条（节选）　市工业和信息化、科技等有关主管部门应当合理布局通用数据中心、超算中心、智能计算中心、边缘数据中心建设，推进算力基础设施高质量发展，为数字经济发展注入新动能。
义务履行逐份记录核对
-/
def check_290cf068bc0e_10 : Rule :=
  ⟨"市工业和信息化、科技等有关主管部门", .duty, "合理布局通用数据中心、超算中心、智能计算中心、边缘数据中心建设，推进算力基础设施高质量发展，为数字经济发展注入新动能"⟩
theorem rule_290cf068bc0e_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_290cf068bc0e_10 s allSeen xs = positive check_290cf068bc0e_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_290cf068bc0e_10 x) ∧
    (review check_290cf068bc0e_10 s allSeen xs = negative check_290cf068bc0e_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_290cf068bc0e_10 xs = .no) :=
  ⟨positive_iff check_290cf068bc0e_10 s allSeen xs, negative_iff check_290cf068bc0e_10 s allSeen xs⟩
example : tests check_290cf068bc0e_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十条（节选）　国家机关、社会团体、企业事业单位应当支持、鼓励、组织本单位残疾人参加文化体育活动。
义务履行逐份记录核对
-/
def check_b8507bae058c_20 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, "支持、鼓励、组织本单位残疾人参加文化体育活动"⟩
theorem rule_b8507bae058c_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_b8507bae058c_20 s allSeen xs = positive check_b8507bae058c_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b8507bae058c_20 x) ∧
    (review check_b8507bae058c_20 s allSeen xs = negative check_b8507bae058c_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b8507bae058c_20 xs = .no) :=
  ⟨positive_iff check_b8507bae058c_20 s allSeen xs, negative_iff check_b8507bae058c_20 s allSeen xs⟩
example : tests check_b8507bae058c_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第二十一条（节选）　业主大会可以搭建实名制信息化投票平台，充分利用信息化手段，提高表决效率。
可选行为逐份记录核对
-/
def check_81d0ef21968e_21 : Rule :=
  ⟨"业主大会", .permission, "搭建实名制信息化投票平台，充分利用信息化手段，提高表决效率"⟩
theorem rule_81d0ef21968e_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_81d0ef21968e_21 s allSeen xs = positive check_81d0ef21968e_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81d0ef21968e_21 x) ∧
    (review check_81d0ef21968e_21 s allSeen xs = negative check_81d0ef21968e_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81d0ef21968e_21 xs = .no) :=
  ⟨positive_iff check_81d0ef21968e_21 s allSeen xs, negative_iff check_81d0ef21968e_21 s allSeen xs⟩
example : tests check_81d0ef21968e_21 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、居民委员会、村民委员会，应当动员和组织本单位或者本居住区的适龄公民参加献血。
义务履行逐份记录核对
-/
def check_ba83d0091929_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、居民委员会、村民委员会", .duty, "动员和组织本单位或者本居住区的适龄公民参加献血"⟩
theorem rule_ba83d0091929_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_ba83d0091929_7 s allSeen xs = positive check_ba83d0091929_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ba83d0091929_7 x) ∧
    (review check_ba83d0091929_7 s allSeen xs = negative check_ba83d0091929_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ba83d0091929_7 xs = .no) :=
  ⟨positive_iff check_ba83d0091929_7 s allSeen xs, negative_iff check_ba83d0091929_7 s allSeen xs⟩
example : tests check_ba83d0091929_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第十三条（节选）　各单位应建立职工学习现代科学知识和接受科普教育的制度。
义务履行逐份记录核对
-/
def check_8911e70accc4_13 : Rule :=
  ⟨"各单位", .duty, "建立职工学习现代科学知识和接受科普教育的制度"⟩
theorem rule_8911e70accc4_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_8911e70accc4_13 s allSeen xs = positive check_8911e70accc4_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8911e70accc4_13 x) ∧
    (review check_8911e70accc4_13 s allSeen xs = negative check_8911e70accc4_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8911e70accc4_13 xs = .no) :=
  ⟨positive_iff check_8911e70accc4_13 s allSeen xs, negative_iff check_8911e70accc4_13 s allSeen xs⟩
example : tests check_8911e70accc4_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第二十条（节选）　市人力资源和社会保障行政部门应当制作并公布集体合同示范文本。
义务履行逐份记录核对
-/
def check_eb56fef7b0da_20 : Rule :=
  ⟨"市人力资源和社会保障行政部门", .duty, "制作并公布集体合同示范文本"⟩
theorem rule_eb56fef7b0da_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb56fef7b0da_20 s allSeen xs = positive check_eb56fef7b0da_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb56fef7b0da_20 x) ∧
    (review check_eb56fef7b0da_20 s allSeen xs = negative check_eb56fef7b0da_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb56fef7b0da_20 xs = .no) :=
  ⟨positive_iff check_eb56fef7b0da_20 s allSeen xs, negative_iff check_eb56fef7b0da_20 s allSeen xs⟩
example : tests check_eb56fef7b0da_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
