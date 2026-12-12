import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第十五条（节选）　自治区人民代表大会闭会期间的代表建议、批评和意见，常务委员会代表工作委员会应当及时交办。
履行时间限定核对
-/
def check_9fc243516b90_15 : Rule :=
  ⟨"自治区人民代表大会闭会期间的代表建议、批评和意见，常务委员会代表工作委员会应当", "交办", .timely, none⟩
theorem rule_9fc243516b90_15 (e : Evidence) :
    review check_9fc243516b90_15 e = .met ↔ fulfilled check_9fc243516b90_15 e :=
  met_iff check_9fc243516b90_15 e
example : tests check_9fc243516b90_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十四条（节选）　供销合作社应当主动适应农村牧区劳动力转移和农牧业专业化分工要求，
履行方式限定核对
-/
def check_a4a016223cd9_14 : Rule :=
  ⟨"供销合作社应当", "适应农村牧区劳动力转移和农牧业专业化分工要求", .proactive, none⟩
theorem rule_a4a016223cd9_14 (e : Evidence) :
    review check_a4a016223cd9_14 e = .met ↔ fulfilled check_a4a016223cd9_14 e :=
  met_iff check_a4a016223cd9_14 e
example : tests check_a4a016223cd9_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第六十五条（节选）　任何组织或者个人有权制止和举报破坏民族团结的违法行为，有关部门接到举报后应当及时依法处理。
履行时间限定核对
-/
def check_097263a8fa0a_65 : Rule :=
  ⟨"任何组织或者个人有权制止和举报破坏民族团结的违法行为，有关部门接到举报后应当", "依法处理", .timely, none⟩
theorem rule_097263a8fa0a_65 (e : Evidence) :
    review check_097263a8fa0a_65 e = .met ↔ fulfilled check_097263a8fa0a_65 e :=
  met_iff check_097263a8fa0a_65 e
example : tests check_097263a8fa0a_65 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十五条（节选）　因自然灾害等原因造成农村牧区公路交通受阻或者中断的，旗县级人民政府、苏木乡镇人民政府应当及时将灾害情况逐级上报，
履行时间限定核对
-/
def check_96b796410faf_45 : Rule :=
  ⟨"因自然灾害等原因造成农村牧区公路交通受阻或者中断的，旗县级人民政府、苏木乡镇人民政府应当", "将灾害情况逐级上报", .timely, none⟩
theorem rule_96b796410faf_45 (e : Evidence) :
    review check_96b796410faf_45 e = .met ↔ fulfilled check_96b796410faf_45 e :=
  met_iff check_96b796410faf_45 e
example : tests check_96b796410faf_45 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十二条（节选）　机关、企业事业单位、社会团体等办公场所，应当优先采购可循环利用、有利于保护环境的产品、设备和设施，
履行方式限定核对
-/
def check_e14b1fca1121_22 : Rule :=
  ⟨"机关、企业事业单位、社会团体等办公场所，应当", "采购可循环利用、有利于保护环境的产品、设备和设施", .priority, none⟩
theorem rule_e14b1fca1121_22 (e : Evidence) :
    review check_e14b1fca1121_22 e = .met ↔ fulfilled check_e14b1fca1121_22 e :=
  met_iff check_e14b1fca1121_22 e
example : tests check_e14b1fca1121_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区基层综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174ddca250515c3
原文节选
第十五条（节选）　受移送的旗县级人民政府有关部门或者基层综合行政执法机构应当及时处理，
履行时间限定核对
-/
def check_498c1b783817_15 : Rule :=
  ⟨"受移送的旗县级人民政府有关部门或者基层综合行政执法机构应当", "处理", .timely, none⟩
theorem rule_498c1b783817_15 (e : Evidence) :
    review check_498c1b783817_15 e = .met ↔ fulfilled check_498c1b783817_15 e :=
  met_iff check_498c1b783817_15 e
example : tests check_498c1b783817_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二十三条（节选）　遭受网络侵权的妇女及其近亲属有权通知网络产品和服务提供者采取必要措施维护妇女或者受害者合法权益，网络产品和服务提供者接到通知后，应当及时采取必要措施予以制止，
履行时间限定核对
-/
def check_f4b089e6a679_23 : Rule :=
  ⟨"遭受网络侵权的妇女及其近亲属有权通知网络产品和服务提供者采取必要措施维护妇女或者受害者合法权益，网络产品和服务提供者接到通知后，应当", "采取必要措施予以制止", .timely, none⟩
theorem rule_f4b089e6a679_23 (e : Evidence) :
    review check_f4b089e6a679_23 e = .met ↔ fulfilled check_f4b089e6a679_23 e :=
  met_iff check_f4b089e6a679_23 e
example : tests check_f4b089e6a679_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十六条（节选）　工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，有关单位应当如实反映情况和提供材料，
履行方式限定核对
-/
def check_f543a1a9dfc6_26 : Rule :=
  ⟨"工会有权对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查，有关单位应当", "反映情况和提供材料", .truthful, none⟩
theorem rule_f543a1a9dfc6_26 (e : Evidence) :
    review check_f543a1a9dfc6_26 e = .met ↔ fulfilled check_f543a1a9dfc6_26 e :=
  met_iff check_f543a1a9dfc6_26 e
example : tests check_f543a1a9dfc6_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第二十六条（节选）　建设单位、设计单位和施工单位应当优先采用国家和自治区推广应用的民用建筑节能新技术、新工艺、新材料和新设备，
履行方式限定核对
-/
def check_10b765ff0dd5_26 : Rule :=
  ⟨"建设单位、设计单位和施工单位应当", "采用国家和自治区推广应用的民用建筑节能新技术、新工艺、新材料和新设备", .priority, none⟩
theorem rule_10b765ff0dd5_26 (e : Evidence) :
    review check_10b765ff0dd5_26 e = .met ↔ fulfilled check_10b765ff0dd5_26 e :=
  met_iff check_10b765ff0dd5_26 e
example : tests check_10b765ff0dd5_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二十五条（节选）　红十字会在执行应急救援、救助、救护任务时，依法标有红十字标志的人员、物资和交通工具应当优先通行，
履行方式限定核对
-/
def check_6d56e5c5938b_25 : Rule :=
  ⟨"红十字会在执行应急救援、救助、救护任务时，依法标有红十字标志的人员、物资和交通工具应当", "通行", .priority, none⟩
theorem rule_6d56e5c5938b_25 (e : Evidence) :
    review check_6d56e5c5938b_25 e = .met ↔ fulfilled check_6d56e5c5938b_25 e :=
  met_iff check_6d56e5c5938b_25 e
example : tests check_6d56e5c5938b_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
