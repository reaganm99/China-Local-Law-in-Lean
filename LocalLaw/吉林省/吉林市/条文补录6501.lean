import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十九条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_ee55bc2ed5d7_29 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_ee55bc2ed5d7_29 (e : Evidence) :
    review check_ee55bc2ed5d7_29 e = .matched ↔ confirmed check_ee55bc2ed5d7_29 e :=
  matched_iff check_ee55bc2ed5d7_29 e
example : tests check_ee55bc2ed5d7_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第五条（节选）　市人民代表大会会议，由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_f5f90def05f0_5 : Rule :=
  ⟨"市人民代表大会会议，", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_f5f90def05f0_5 (e : Evidence) :
    review check_f5f90def05f0_5 e = .matched ↔ confirmed check_f5f90def05f0_5 e :=
  matched_iff check_f5f90def05f0_5 e
example : tests check_f5f90def05f0_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十三条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_f5f90def05f0_13 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_f5f90def05f0_13 (e : Evidence) :
    review check_f5f90def05f0_13 e = .matched ↔ confirmed check_f5f90def05f0_13 e :=
  matched_iff check_f5f90def05f0_13 e
example : tests check_f5f90def05f0_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十三条（节选）　见面的方式、范围，由主席团决定。
明示承办与办理环节
-/
def check_f5f90def05f0_33 : Rule :=
  ⟨"见面的方式、范围，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_f5f90def05f0_33 (e : Evidence) :
    review check_f5f90def05f0_33 e = .matched ↔ confirmed check_f5f90def05f0_33 e :=
  matched_iff check_f5f90def05f0_33 e
example : tests check_f5f90def05f0_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十四条（节选）　选举或者表决结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_f5f90def05f0_34 : Rule :=
  ⟨"选举或者表决结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_f5f90def05f0_34 (e : Evidence) :
    review check_f5f90def05f0_34 e = .matched ↔ confirmed check_f5f90def05f0_34 e :=
  matched_iff check_f5f90def05f0_34 e
example : tests check_f5f90def05f0_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十条（节选）　罢免案提交大会表决前，被提出罢免的人员有权在主席团会议和大会全体会议上进行申辩，或者向主席团提出书面申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_f5f90def05f0_40 : Rule :=
  ⟨"罢免案提交大会表决前，被提出罢免的人员有权在主席团会议和大会全体会议上进行申辩，或者向主席团提出书面申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_f5f90def05f0_40 (e : Evidence) :
    review check_f5f90def05f0_40 e = .matched ↔ confirmed check_f5f90def05f0_40 e :=
  matched_iff check_f5f90def05f0_40 e
example : tests check_f5f90def05f0_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十八条（节选）　因场地原因，无法保证建筑物倒塌半径安全距离的，应将口部引入楼内，留出单独房间，由人防部门负责管理。
明示承办与办理环节
-/
def check_905357760079_18 : Rule :=
  ⟨"因场地原因，无法保证建筑物倒塌半径安全距离的，应将口部引入楼内，留出单独房间，", false, .department, "人防部门", .operation, "负责管理"⟩
theorem rule_905357760079_18 (e : Evidence) :
    review check_905357760079_18 e = .matched ↔ confirmed check_905357760079_18 e :=
  matched_iff check_905357760079_18 e
example : tests check_905357760079_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第三十六条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_905357760079_36 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_905357760079_36 (e : Evidence) :
    review check_905357760079_36 e = .matched ↔ confirmed check_905357760079_36 e :=
  matched_iff check_905357760079_36 e
example : tests check_905357760079_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第十四条（节选）　具体缴存比例由市住房公积金管理委员会拟订，
明示承办与办理环节
-/
def check_47b0e6591889_14 : Rule :=
  ⟨"具体缴存比例", false, .committee, "市住房公积金管理委员会", .drafting, "拟订"⟩
theorem rule_47b0e6591889_14 (e : Evidence) :
    review check_47b0e6591889_14 e = .matched ↔ confirmed check_47b0e6591889_14 e :=
  matched_iff check_47b0e6591889_14 e
example : tests check_47b0e6591889_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第三十条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_47b0e6591889_30 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_47b0e6591889_30 (e : Evidence) :
    review check_47b0e6591889_30 e = .matched ↔ confirmed check_47b0e6591889_30 e :=
  matched_iff check_47b0e6591889_30 e
example : tests check_47b0e6591889_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二十六条（节选）　复核评估费用由原评估机构承担。
明示承办与办理环节
-/
def check_8504fb5c92d5_26 : Rule :=
  ⟨"复核评估费用", false, .agency, "原评估机构", .operation, "承担"⟩
theorem rule_8504fb5c92d5_26 (e : Evidence) :
    review check_8504fb5c92d5_26 e = .matched ↔ confirmed check_8504fb5c92d5_26 e :=
  matched_iff check_8504fb5c92d5_26 e
example : tests check_8504fb5c92d5_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第三十三条（节选）　被征收人在补偿协议约定的期限内未履约，或者市、县级人民政府作出补偿决定的，由房屋征收部门指定安置层位。
明示承办与办理环节
-/
def check_8504fb5c92d5_33 : Rule :=
  ⟨"被征收人在补偿协议约定的期限内未履约，或者市、县级人民政府作出补偿决定的，", false, .department, "房屋征收部门", .decision, "指定安置层位"⟩
theorem rule_8504fb5c92d5_33 (e : Evidence) :
    review check_8504fb5c92d5_33 e = .matched ↔ confirmed check_8504fb5c92d5_33 e :=
  matched_iff check_8504fb5c92d5_33 e
example : tests check_8504fb5c92d5_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第七十二条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_8504fb5c92d5_72 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_8504fb5c92d5_72 (e : Evidence) :
    review check_8504fb5c92d5_72 e = .matched ↔ confirmed check_8504fb5c92d5_72 e :=
  matched_iff check_8504fb5c92d5_72 e
example : tests check_8504fb5c92d5_72 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第六条（节选）　国民经济和社会发展计划由市人民政府提请市人民代表大会审查、批准。
明示承办与办理环节
-/
def check_23b58d4111ba_6 : Rule :=
  ⟨"国民经济和社会发展计划", false, .government, "市人民政府", .submission, "提请市人民代表大会审查、批准"⟩
theorem rule_23b58d4111ba_6 (e : Evidence) :
    review check_23b58d4111ba_6 e = .matched ↔ confirmed check_23b58d4111ba_6 e :=
  matched_iff check_23b58d4111ba_6 e
example : tests check_23b58d4111ba_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十条（节选）　在市人民代表大会会议期间，市人民代表大会财政经济委员会根据代表的审议意见和有关专门委员会的意见对国民经济和社会发展计划草案作进一步审查，并向大会主席团作审查结果的报告，由主席团提请大会作出决议。
明示承办与办理环节
-/
def check_23b58d4111ba_10 : Rule :=
  ⟨"在市人民代表大会会议期间，市人民代表大会财政经济委员会根据代表的审议意见和有关专门委员会的意见对国民经济和社会发展计划草案作进一步审查，并向大会主席团作审查结果的报告，", false, .presidium, "主席团", .submission, "提请大会作出决议"⟩
theorem rule_23b58d4111ba_10 (e : Evidence) :
    review check_23b58d4111ba_10 e = .matched ↔ confirmed check_23b58d4111ba_10 e :=
  matched_iff check_23b58d4111ba_10 e
example : tests check_23b58d4111ba_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二十六条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_23b58d4111ba_26 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_23b58d4111ba_26 (e : Evidence) :
    review check_23b58d4111ba_26 e = .matched ↔ confirmed check_23b58d4111ba_26 e :=
  matched_iff check_23b58d4111ba_26 e
example : tests check_23b58d4111ba_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第六十二条（节选）　本条例规定的热费减免及补贴、基础热费收取、室温检测及热费退还、应急接管等具体办法由市人民政府另行制定。
明示承办与办理环节
-/
def check_2e87e7ba3a0c_62 : Rule :=
  ⟨"本条例规定的热费减免及补贴、基础热费收取、室温检测及热费退还、应急接管等具体办法", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_2e87e7ba3a0c_62 (e : Evidence) :
    review check_2e87e7ba3a0c_62 e = .matched ↔ confirmed check_2e87e7ba3a0c_62 e :=
  matched_iff check_2e87e7ba3a0c_62 e
example : tests check_2e87e7ba3a0c_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第六十三条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_2e87e7ba3a0c_63 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_2e87e7ba3a0c_63 (e : Evidence) :
    review check_2e87e7ba3a0c_63 e = .matched ↔ confirmed check_2e87e7ba3a0c_63 e :=
  matched_iff check_2e87e7ba3a0c_63 e
example : tests check_2e87e7ba3a0c_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第二十三条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_c3481f729050_23 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_c3481f729050_23 (e : Evidence) :
    review check_c3481f729050_23 e = .matched ↔ confirmed check_c3481f729050_23 e :=
  matched_iff check_c3481f729050_23 e
example : tests check_c3481f729050_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第二十四条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_64316005f936_24 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_64316005f936_24 (e : Evidence) :
    review check_64316005f936_24 e = .matched ↔ confirmed check_64316005f936_24 e :=
  matched_iff check_64316005f936_24 e
example : tests check_64316005f936_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十七条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_0c7313950453_37 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_0c7313950453_37 (e : Evidence) :
    review check_0c7313950453_37 e = .matched ↔ confirmed check_0c7313950453_37 e :=
  matched_iff check_0c7313950453_37 e
example : tests check_0c7313950453_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十一条（节选）　违反本条例第十条规定，建设单位未按规定履行对房屋保修期间的保修责任或者合理使用期间质量缺陷治理责任的，由城乡建设行政主管部门责令其限期修理或者治理；
明示承办与办理环节
-/
def check_2b4bde82e44b_41 : Rule :=
  ⟨"违反本条例第十条规定，建设单位未按规定履行对房屋保修期间的保修责任或者合理使用期间质量缺陷治理责任的，", false, .department, "城乡建设行政主管部门", .order, "责令其限期修理或者治理"⟩
theorem rule_2b4bde82e44b_41 (e : Evidence) :
    review check_2b4bde82e44b_41 e = .matched ↔ confirmed check_2b4bde82e44b_41 e :=
  matched_iff check_2b4bde82e44b_41 e
example : tests check_2b4bde82e44b_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十二条（节选）　违反本条例第十一条第一款规定，建设单位未向购房人书面告知房屋主体结构、承重结构等有关事项的，由城乡建设行政主管部门责令其改正，
明示承办与办理环节
-/
def check_2b4bde82e44b_42 : Rule :=
  ⟨"违反本条例第十一条第一款规定，建设单位未向购房人书面告知房屋主体结构、承重结构等有关事项的，", false, .department, "城乡建设行政主管部门", .order, "责令其改正"⟩
theorem rule_2b4bde82e44b_42 (e : Evidence) :
    review check_2b4bde82e44b_42 e = .matched ↔ confirmed check_2b4bde82e44b_42 e :=
  matched_iff check_2b4bde82e44b_42 e
example : tests check_2b4bde82e44b_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第五十条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_2b4bde82e44b_50 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_2b4bde82e44b_50 (e : Evidence) :
    review check_2b4bde82e44b_50 e = .matched ↔ confirmed check_2b4bde82e44b_50 e :=
  matched_iff check_2b4bde82e44b_50 e
example : tests check_2b4bde82e44b_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十九条（节选）　违反本条例规定，非法出租、抵押国有土地使用权的，由县级以上自然资源主管部门责令限期补办有关手续。
明示承办与办理环节
-/
def check_a7efacf4f037_59 : Rule :=
  ⟨"违反本条例规定，非法出租、抵押国有土地使用权的，", false, .department, "县级以上自然资源主管部门", .order, "责令限期补办有关手续"⟩
theorem rule_a7efacf4f037_59 (e : Evidence) :
    review check_a7efacf4f037_59 e = .matched ↔ confirmed check_a7efacf4f037_59 e :=
  matched_iff check_a7efacf4f037_59 e
example : tests check_a7efacf4f037_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第六十一条（节选）　当事人逾期不履行行政处罚决定的，由县级以上自然资源主管部门责令限期改正；
明示承办与办理环节
-/
def check_a7efacf4f037_61 : Rule :=
  ⟨"当事人逾期不履行行政处罚决定的，", false, .department, "县级以上自然资源主管部门", .order, "责令限期改正"⟩
theorem rule_a7efacf4f037_61 (e : Evidence) :
    review check_a7efacf4f037_61 e = .matched ↔ confirmed check_a7efacf4f037_61 e :=
  matched_iff check_a7efacf4f037_61 e
example : tests check_a7efacf4f037_61 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十六条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_0ecadfda04d0_66 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_0ecadfda04d0_66 (e : Evidence) :
    review check_0ecadfda04d0_66 e = .matched ↔ confirmed check_0ecadfda04d0_66 e :=
  matched_iff check_0ecadfda04d0_66 e
example : tests check_0ecadfda04d0_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十四条（节选）　登记机关工作人员玩忽职守、徇私舞弊、滥用职权虚假登记，造成权利人财产损失的，由登记机关依法承担赔偿责任，
明示承办与办理环节
-/
def check_eb81c31c59b4_54 : Rule :=
  ⟨"登记机关工作人员玩忽职守、徇私舞弊、滥用职权虚假登记，造成权利人财产损失的，", false, .body, "登记机关", .operation, "依法承担赔偿责任"⟩
theorem rule_eb81c31c59b4_54 (e : Evidence) :
    review check_eb81c31c59b4_54 e = .matched ↔ confirmed check_eb81c31c59b4_54 e :=
  matched_iff check_eb81c31c59b4_54 e
example : tests check_eb81c31c59b4_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十五条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_eb81c31c59b4_55 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_eb81c31c59b4_55 (e : Evidence) :
    review check_eb81c31c59b4_55 e = .matched ↔ confirmed check_eb81c31c59b4_55 e :=
  matched_iff check_eb81c31c59b4_55 e
example : tests check_eb81c31c59b4_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十条（节选）　制定或者调整旅游景区、景点门票及车（船）票价格时，由有关主管部门提出申请，
明示承办与办理环节
-/
def check_ef06595ad1cd_40 : Rule :=
  ⟨"制定或者调整旅游景区、景点门票及车（船）票价格时，", false, .department, "有关主管部门", .drafting, "提出申请"⟩
theorem rule_ef06595ad1cd_40 (e : Evidence) :
    review check_ef06595ad1cd_40 e = .matched ↔ confirmed check_ef06595ad1cd_40 e :=
  matched_iff check_ef06595ad1cd_40 e
example : tests check_ef06595ad1cd_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第六十二条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_ef06595ad1cd_62 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_ef06595ad1cd_62 (e : Evidence) :
    review check_ef06595ad1cd_62 e = .matched ↔ confirmed check_ef06595ad1cd_62 e :=
  matched_iff check_ef06595ad1cd_62 e
example : tests check_ef06595ad1cd_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
原文节选
第二十三条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_1a8e3840936e_23 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_1a8e3840936e_23 (e : Evidence) :
    review check_1a8e3840936e_23 e = .matched ↔ confirmed check_1a8e3840936e_23 e :=
  matched_iff check_1a8e3840936e_23 e
example : tests check_1a8e3840936e_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第三十九条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_a3aea6a8be44_39 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_a3aea6a8be44_39 (e : Evidence) :
    review check_a3aea6a8be44_39 e = .matched ↔ confirmed check_a3aea6a8be44_39 e :=
  matched_iff check_a3aea6a8be44_39 e
example : tests check_a3aea6a8be44_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第三十五条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_b19f1ba95a1e_35 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_b19f1ba95a1e_35 (e : Evidence) :
    review check_b19f1ba95a1e_35 e = .matched ↔ confirmed check_b19f1ba95a1e_35 e :=
  matched_iff check_b19f1ba95a1e_35 e
example : tests check_b19f1ba95a1e_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第八条（节选）　市、县级人民政府按照森林、林木、林地管辖权限核发《林权证》，确认所有权或者使用权，登记的具体工作由林业主管部门负责。
明示承办与办理环节
-/
def check_ccb04b3dc651_8 : Rule :=
  ⟨"市、县级人民政府按照森林、林木、林地管辖权限核发《林权证》，确认所有权或者使用权，登记的具体工作", false, .department, "林业主管部门", .operation, "负责"⟩
theorem rule_ccb04b3dc651_8 (e : Evidence) :
    review check_ccb04b3dc651_8 e = .matched ↔ confirmed check_ccb04b3dc651_8 e :=
  matched_iff check_ccb04b3dc651_8 e
example : tests check_ccb04b3dc651_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三十八条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_ccb04b3dc651_38 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_ccb04b3dc651_38 (e : Evidence) :
    review check_ccb04b3dc651_38 e = .matched ↔ confirmed check_ccb04b3dc651_38 e :=
  matched_iff check_ccb04b3dc651_38 e
example : tests check_ccb04b3dc651_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十六条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_2db5647f2741_26 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_2db5647f2741_26 (e : Evidence) :
    review check_2db5647f2741_26 e = .matched ↔ confirmed check_2db5647f2741_26 e :=
  matched_iff check_2db5647f2741_26 e
example : tests check_2db5647f2741_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第四十条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_a3f4c0a03ef0_40 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_a3f4c0a03ef0_40 (e : Evidence) :
    review check_a3f4c0a03ef0_40 e = .matched ↔ confirmed check_a3f4c0a03ef0_40 e :=
  matched_iff check_a3f4c0a03ef0_40 e
example : tests check_a3f4c0a03ef0_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十九条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_bc61d3ffe012_39 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_bc61d3ffe012_39 (e : Evidence) :
    review check_bc61d3ffe012_39 e = .matched ↔ confirmed check_bc61d3ffe012_39 e :=
  matched_iff check_bc61d3ffe012_39 e
example : tests check_bc61d3ffe012_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第六条（节选）　具体分工由市人民政府作出规定。
明示承办与办理环节
-/
def check_68580fe61262_6 : Rule :=
  ⟨"具体分工", false, .government, "市人民政府", .decision, "作出规定"⟩
theorem rule_68580fe61262_6 (e : Evidence) :
    review check_68580fe61262_6 e = .matched ↔ confirmed check_68580fe61262_6 e :=
  matched_iff check_68580fe61262_6 e
example : tests check_68580fe61262_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十四条（节选）　对阻水严重的码头、道路、管线、缆线、输水渠、拦河坝和其他跨河工程设施，根据河道的防洪标准，由河道主管部门提出意见并报经同级人民政府批准，
明示承办与办理环节
-/
def check_1730cf77969b_34 : Rule :=
  ⟨"对阻水严重的码头、道路、管线、缆线、输水渠、拦河坝和其他跨河工程设施，根据河道的防洪标准，", false, .department, "河道主管部门", .drafting, "提出意见并报经同级人民政府批准"⟩
theorem rule_1730cf77969b_34 (e : Evidence) :
    review check_1730cf77969b_34 e = .matched ↔ confirmed check_1730cf77969b_34 e :=
  matched_iff check_1730cf77969b_34 e
example : tests check_1730cf77969b_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十九条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_1730cf77969b_39 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_1730cf77969b_39 (e : Evidence) :
    review check_1730cf77969b_39 e = .matched ↔ confirmed check_1730cf77969b_39 e :=
  matched_iff check_1730cf77969b_39 e
example : tests check_1730cf77969b_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
原文节选
第十五条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_fb00f18dead6_15 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_fb00f18dead6_15 (e : Evidence) :
    review check_fb00f18dead6_15 e = .matched ↔ confirmed check_fb00f18dead6_15 e :=
  matched_iff check_fb00f18dead6_15 e
example : tests check_fb00f18dead6_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第九十条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_eb7a7c354e0f_90 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_eb7a7c354e0f_90 (e : Evidence) :
    review check_eb7a7c354e0f_90 e = .matched ↔ confirmed check_eb7a7c354e0f_90 e :=
  matched_iff check_eb7a7c354e0f_90 e
example : tests check_eb7a7c354e0f_90 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第二十二条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_5f03ad9ae78d_22 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_5f03ad9ae78d_22 (e : Evidence) :
    review check_5f03ad9ae78d_22 e = .matched ↔ confirmed check_5f03ad9ae78d_22 e :=
  matched_iff check_5f03ad9ae78d_22 e
example : tests check_5f03ad9ae78d_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第五十二条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_86bf61c1e355_52 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_86bf61c1e355_52 (e : Evidence) :
    review check_86bf61c1e355_52 e = .matched ↔ confirmed check_86bf61c1e355_52 e :=
  matched_iff check_86bf61c1e355_52 e
example : tests check_86bf61c1e355_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第三十五条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_97a3e3e7b107_35 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_97a3e3e7b107_35 (e : Evidence) :
    review check_97a3e3e7b107_35 e = .matched ↔ confirmed check_97a3e3e7b107_35 e :=
  matched_iff check_97a3e3e7b107_35 e
example : tests check_97a3e3e7b107_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十二条（节选）　发现问题，应提出处理意见，并根据其管理权限，限期由各级人民政府组织落实。
明示承办与办理环节
-/
def check_79a6d7b4b86b_12 : Rule :=
  ⟨"发现问题，应提出处理意见，并根据其管理权限，限期", false, .government, "各级人民政府", .operation, "组织落实"⟩
theorem rule_79a6d7b4b86b_12 (e : Evidence) :
    review check_79a6d7b4b86b_12 e = .matched ↔ confirmed check_79a6d7b4b86b_12 e :=
  matched_iff check_79a6d7b4b86b_12 e
example : tests check_79a6d7b4b86b_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十四条（节选）　河道整治规划按河道管理权限由相应的水行政主管部门编制，
明示承办与办理环节
-/
def check_79a6d7b4b86b_14 : Rule :=
  ⟨"河道整治规划按河道管理权限", false, .department, "相应的水行政主管部门", .drafting, "编制"⟩
theorem rule_79a6d7b4b86b_14 (e : Evidence) :
    review check_79a6d7b4b86b_14 e = .matched ↔ confirmed check_79a6d7b4b86b_14 e :=
  matched_iff check_79a6d7b4b86b_14 e
example : tests check_79a6d7b4b86b_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二十九条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_dd1d8ebdf679_29 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_dd1d8ebdf679_29 (e : Evidence) :
    review check_dd1d8ebdf679_29 e = .matched ↔ confirmed check_dd1d8ebdf679_29 e :=
  matched_iff check_dd1d8ebdf679_29 e
example : tests check_dd1d8ebdf679_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第十六条（节选）　本条例由吉林市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_d67817f844a9_16 : Rule :=
  ⟨"本条例", false, .standing, "吉林市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_d67817f844a9_16 (e : Evidence) :
    review check_d67817f844a9_16 e = .matched ↔ confirmed check_d67817f844a9_16 e :=
  matched_iff check_d67817f844a9_16 e
example : tests check_d67817f844a9_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
