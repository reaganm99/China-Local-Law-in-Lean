import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十条（节选）　东西山绿化范围内的企业、村庄等单位应当按照东西山绿化分期规划搞好本区域内的造林绿化。
义务履行逐份记录核对
-/
def check_12753e8c963d_10 : Rule :=
  ⟨"东西山绿化范围内的企业、村庄等单位", .duty, "按照东西山绿化分期规划搞好本区域内的造林绿化"⟩
theorem rule_12753e8c963d_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_12753e8c963d_10 s allSeen xs = positive check_12753e8c963d_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_12753e8c963d_10 x) ∧
    (review check_12753e8c963d_10 s allSeen xs = negative check_12753e8c963d_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_12753e8c963d_10 xs = .no) :=
  ⟨positive_iff check_12753e8c963d_10 s allSeen xs, negative_iff check_12753e8c963d_10 s allSeen xs⟩
example : tests check_12753e8c963d_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第十四条（节选）　教育、文化和科技等部门应当有计划地组织安排中小学生参加有教育意义的社会文化科技活动。
义务履行逐份记录核对
-/
def check_4a7065597de8_14 : Rule :=
  ⟨"教育、文化和科技等部门", .duty, "有计划地组织安排中小学生参加有教育意义的社会文化科技活动"⟩
theorem rule_4a7065597de8_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_4a7065597de8_14 s allSeen xs = positive check_4a7065597de8_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4a7065597de8_14 x) ∧
    (review check_4a7065597de8_14 s allSeen xs = negative check_4a7065597de8_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4a7065597de8_14 xs = .no) :=
  ⟨positive_iff check_4a7065597de8_14 s allSeen xs, negative_iff check_4a7065597de8_14 s allSeen xs⟩
example : tests check_4a7065597de8_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第二十一条（节选）　市、县（市、区）水行政主管部门应当结合兰村泉域水资源变化情况和利用状况，依法对泉域保护范围内取得取水权的单位和个人取水量进行调整。
义务履行逐份记录核对
-/
def check_d37420083469_21 : Rule :=
  ⟨"市、县（市、区）水行政主管部门", .duty, "结合兰村泉域水资源变化情况和利用状况，依法对泉域保护范围内取得取水权的单位和个人取水量进行调整"⟩
theorem rule_d37420083469_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_d37420083469_21 s allSeen xs = positive check_d37420083469_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d37420083469_21 x) ∧
    (review check_d37420083469_21 s allSeen xs = negative check_d37420083469_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d37420083469_21 xs = .no) :=
  ⟨positive_iff check_d37420083469_21 s allSeen xs, negative_iff check_d37420083469_21 s allSeen xs⟩
example : tests check_d37420083469_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第六十二条（节选）　县（市、区）人民政府应当根据本条例，结合本地实际制定农村自建房管理实施细则。
义务履行逐份记录核对
-/
def check_76cfd516c917_62 : Rule :=
  ⟨"县（市、区）人民政府", .duty, "根据本条例，结合本地实际制定农村自建房管理实施细则"⟩
theorem rule_76cfd516c917_62 (s allSeen : Fact) (xs : List Entry) :
    (review check_76cfd516c917_62 s allSeen xs = positive check_76cfd516c917_62.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76cfd516c917_62 x) ∧
    (review check_76cfd516c917_62 s allSeen xs = negative check_76cfd516c917_62.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76cfd516c917_62 xs = .no) :=
  ⟨positive_iff check_76cfd516c917_62 s allSeen xs, negative_iff check_76cfd516c917_62 s allSeen xs⟩
example : tests check_76cfd516c917_62 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281375755405
原文节选
第八条（节选）　街道工作委员会与街道办事处和区（市）人民政府所属部门派驻街道的工作机构应建立负责人联系制度，互相通报主要工作情况，讨论研究有关问题。
义务履行逐份记录核对
-/
def check_88cca4dc22a5_8 : Rule :=
  ⟨"街道工作委员会与街道办事处和区（市）人民政府所属部门派驻街道的工作机构", .duty, "建立负责人联系制度，互相通报主要工作情况，讨论研究有关问题"⟩
theorem rule_88cca4dc22a5_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_88cca4dc22a5_8 s allSeen xs = positive check_88cca4dc22a5_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_88cca4dc22a5_8 x) ∧
    (review check_88cca4dc22a5_8 s allSeen xs = negative check_88cca4dc22a5_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_88cca4dc22a5_8 xs = .no) :=
  ⟨positive_iff check_88cca4dc22a5_8 s allSeen xs, negative_iff check_88cca4dc22a5_8 s allSeen xs⟩
example : tests check_88cca4dc22a5_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第三十五条（节选）　新型墙体材料行业协会应当发挥桥梁纽带作用，适时通报行业信息；
义务履行逐份记录核对
-/
def check_fa05841297a5_35 : Rule :=
  ⟨"新型墙体材料行业协会", .duty, "发挥桥梁纽带作用，适时通报行业信息"⟩
theorem rule_fa05841297a5_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_fa05841297a5_35 s allSeen xs = positive check_fa05841297a5_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fa05841297a5_35 x) ∧
    (review check_fa05841297a5_35 s allSeen xs = negative check_fa05841297a5_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fa05841297a5_35 xs = .no) :=
  ⟨positive_iff check_fa05841297a5_35 s allSeen xs, negative_iff check_fa05841297a5_35 s allSeen xs⟩
example : tests check_fa05841297a5_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第六条（节选）　工会、共青团、妇联、文联、科协、工商联、残联、红十字会等组织应当在各自职责范围内协同做好城乡社区治理工作。
义务履行逐份记录核对
-/
def check_d8e921adfebe_6 : Rule :=
  ⟨"工会、共青团、妇联、文联、科协、工商联、残联、红十字会等组织", .duty, "在各自职责范围内协同做好城乡社区治理工作"⟩
theorem rule_d8e921adfebe_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_d8e921adfebe_6 s allSeen xs = positive check_d8e921adfebe_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d8e921adfebe_6 x) ∧
    (review check_d8e921adfebe_6 s allSeen xs = negative check_d8e921adfebe_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d8e921adfebe_6 xs = .no) :=
  ⟨positive_iff check_d8e921adfebe_6 s allSeen xs, negative_iff check_d8e921adfebe_6 s allSeen xs⟩
example : tests check_d8e921adfebe_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十条（节选）　地下管线的产权单位或者管理单位应当重点改造超过使用年限、材质落后和漏损严重的供水、排水管线。
义务履行逐份记录核对
-/
def check_95e8e9156565_30 : Rule :=
  ⟨"地下管线的产权单位或者管理单位", .duty, "重点改造超过使用年限、材质落后和漏损严重的供水、排水管线"⟩
theorem rule_95e8e9156565_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_95e8e9156565_30 s allSeen xs = positive check_95e8e9156565_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_95e8e9156565_30 x) ∧
    (review check_95e8e9156565_30 s allSeen xs = negative check_95e8e9156565_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_95e8e9156565_30 xs = .no) :=
  ⟨positive_iff check_95e8e9156565_30 s allSeen xs, negative_iff check_95e8e9156565_30 s allSeen xs⟩
example : tests check_95e8e9156565_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第二十三条（节选）　供水、用水单位应当在供水和用水设备上安装计量水表，进行供水和用水单耗考核。
义务履行逐份记录核对
-/
def check_eb9b05a7743c_23 : Rule :=
  ⟨"供水、用水单位", .duty, "在供水和用水设备上安装计量水表，进行供水和用水单耗考核"⟩
theorem rule_eb9b05a7743c_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb9b05a7743c_23 s allSeen xs = positive check_eb9b05a7743c_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb9b05a7743c_23 x) ∧
    (review check_eb9b05a7743c_23 s allSeen xs = negative check_eb9b05a7743c_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb9b05a7743c_23 xs = .no) :=
  ⟨positive_iff check_eb9b05a7743c_23 s allSeen xs, negative_iff check_eb9b05a7743c_23 s allSeen xs⟩
example : tests check_eb9b05a7743c_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十二条（节选）　市、县（市、区）水行政主管部门应当结合晋祠泉域水资源变化情况和利用状况，依法对泉域保护范围内取得取水权的单位和个人取水量进行调整。
义务履行逐份记录核对
-/
def check_5289593fbb88_22 : Rule :=
  ⟨"市、县（市、区）水行政主管部门", .duty, "结合晋祠泉域水资源变化情况和利用状况，依法对泉域保护范围内取得取水权的单位和个人取水量进行调整"⟩
theorem rule_5289593fbb88_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_5289593fbb88_22 s allSeen xs = positive check_5289593fbb88_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5289593fbb88_22 x) ∧
    (review check_5289593fbb88_22 s allSeen xs = negative check_5289593fbb88_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5289593fbb88_22 xs = .no) :=
  ⟨positive_iff check_5289593fbb88_22 s allSeen xs, negative_iff check_5289593fbb88_22 s allSeen xs⟩
example : tests check_5289593fbb88_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第十四条（节选）　物业管理区域内开发建设单位、物业服务企业及其他负有物业管理资料保管义务的单位及其工作人员，应当履行职责，防止资料遗失和信息泄露。
义务履行逐份记录核对
-/
def check_a9475638fdb3_14 : Rule :=
  ⟨"物业管理区域内开发建设单位、物业服务企业及其他负有物业管理资料保管义务的单位及其工作人员", .duty, "履行职责，防止资料遗失和信息泄露"⟩
theorem rule_a9475638fdb3_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_a9475638fdb3_14 s allSeen xs = positive check_a9475638fdb3_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a9475638fdb3_14 x) ∧
    (review check_a9475638fdb3_14 s allSeen xs = negative check_a9475638fdb3_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a9475638fdb3_14 xs = .no) :=
  ⟨positive_iff check_a9475638fdb3_14 s allSeen xs, negative_iff check_a9475638fdb3_14 s allSeen xs⟩
example : tests check_a9475638fdb3_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十四条（节选）　业主、物业服务企业或者其他管理人员应当予以配合。
义务履行逐份记录核对
-/
def check_a9475638fdb3_54 : Rule :=
  ⟨"业主、物业服务企业或者其他管理人员", .duty, "予以配合"⟩
theorem rule_a9475638fdb3_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_a9475638fdb3_54 s allSeen xs = positive check_a9475638fdb3_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a9475638fdb3_54 x) ∧
    (review check_a9475638fdb3_54 s allSeen xs = negative check_a9475638fdb3_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a9475638fdb3_54 xs = .no) :=
  ⟨positive_iff check_a9475638fdb3_54 s allSeen xs, negative_iff check_a9475638fdb3_54 s allSeen xs⟩
example : tests check_a9475638fdb3_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十一条（节选）　市、县（市、区）人民政府、开发区管理委员会应当从经济发展、社会进步、生态建设、政府管理等方面，建立绿色转型评价指标体系，定期进行评价。
义务履行逐份记录核对
-/
def check_85861e3d6f3a_11 : Rule :=
  ⟨"市、县（市、区）人民政府、开发区管理委员会", .duty, "从经济发展、社会进步、生态建设、政府管理等方面，建立绿色转型评价指标体系，定期进行评价"⟩
theorem rule_85861e3d6f3a_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_85861e3d6f3a_11 s allSeen xs = positive check_85861e3d6f3a_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_85861e3d6f3a_11 x) ∧
    (review check_85861e3d6f3a_11 s allSeen xs = negative check_85861e3d6f3a_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_85861e3d6f3a_11 xs = .no) :=
  ⟨positive_iff check_85861e3d6f3a_11 s allSeen xs, negative_iff check_85861e3d6f3a_11 s allSeen xs⟩
example : tests check_85861e3d6f3a_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
