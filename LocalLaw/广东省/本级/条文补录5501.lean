import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三十五条（节选）　情节严重的，由行业组织的登记机关依法予以处罚。
依法办理主体核对
-/
def check_b2edb1bc5388_35 : Rule := ⟨"情节严重的，", "行业组织的登记机关", .assigned, "予以处罚"⟩
theorem rule_b2edb1bc5388_35 (e : Evidence) :
    review check_b2edb1bc5388_35 e = .confirmed ↔ verified check_b2edb1bc5388_35 e :=
  verified_iff check_b2edb1bc5388_35 e
example : tests check_b2edb1bc5388_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第四条（节选）　代表所在单位应当依法为代表建议、批评和意见工作提供保障。
依法履行事项核对
-/
def check_80a74871a5b7_4 : Rule := ⟨"", "代表所在单位", .duty, "为代表建议、批评和意见工作提供保障"⟩
theorem rule_80a74871a5b7_4 (e : Evidence) :
    review check_80a74871a5b7_4 e = .confirmed ↔ verified check_80a74871a5b7_4 e :=
  verified_iff check_80a74871a5b7_4 e
example : tests check_80a74871a5b7_4 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十三条（节选）　房屋出租人应当依法纳税。
依法履行事项核对
-/
def check_82befb60cb79_23 : Rule := ⟨"", "房屋出租人", .duty, "纳税"⟩
theorem rule_82befb60cb79_23 (e : Evidence) :
    review check_82befb60cb79_23 e = .confirmed ↔ verified check_82befb60cb79_23 e :=
  verified_iff check_82befb60cb79_23 e
example : tests check_82befb60cb79_23 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第五十条（节选）　有关部门应当依法吊销其有关证照。
依法履行事项核对
-/
def check_030df7071791_50 : Rule := ⟨"", "有关部门", .duty, "吊销其有关证照"⟩
theorem rule_030df7071791_50 (e : Evidence) :
    review check_030df7071791_50 e = .confirmed ↔ verified check_030df7071791_50 e :=
  verified_iff check_030df7071791_50 e
example : tests check_030df7071791_50 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十三条（节选）　不动产登记机构应当依法办理。
依法履行事项核对
-/
def check_085a7ebd5578_43 : Rule := ⟨"", "不动产登记机构", .duty, "办理"⟩
theorem rule_085a7ebd5578_43 (e : Evidence) :
    review check_085a7ebd5578_43 e = .confirmed ↔ verified check_085a7ebd5578_43 e :=
  verified_iff check_085a7ebd5578_43 e
example : tests check_085a7ebd5578_43 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十八条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_5a53884468f0_18 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_5a53884468f0_18 (e : Evidence) :
    review check_5a53884468f0_18 e = .confirmed ↔ verified check_5a53884468f0_18 e :=
  verified_iff check_5a53884468f0_18 e
example : tests check_5a53884468f0_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十六条（节选）　用人单位违反本办法第三十七条第一款规定以及其他劳动保障法律、法规、规章，侵犯残疾职工合法权益的，由县级以上人力资源社会保障部门依法处理。
依法办理主体核对
-/
def check_effc2d126e0f_76 : Rule := ⟨"用人单位违反本办法第三十七条第一款规定以及其他劳动保障法律、法规、规章，侵犯残疾职工合法权益的，", "县级以上人力资源社会保障部门", .assigned, "处理"⟩
theorem rule_effc2d126e0f_76 (e : Evidence) :
    review check_effc2d126e0f_76 e = .confirmed ↔ verified check_effc2d126e0f_76 e :=
  verified_iff check_effc2d126e0f_76 e
example : tests check_effc2d126e0f_76 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十八条（节选）　任何组织和个人违反本办法第六十六条第一款规定，损毁、擅自侵占无障碍设施或者擅自改变无障碍设施用途的，由有关部门依法处理。
依法办理主体核对
-/
def check_effc2d126e0f_78 : Rule := ⟨"任何组织和个人违反本办法第六十六条第一款规定，损毁、擅自侵占无障碍设施或者擅自改变无障碍设施用途的，", "有关部门", .assigned, "处理"⟩
theorem rule_effc2d126e0f_78 (e : Evidence) :
    review check_effc2d126e0f_78 e = .confirmed ↔ verified check_effc2d126e0f_78 e :=
  verified_iff check_effc2d126e0f_78 e
example : tests check_effc2d126e0f_78 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第九条（节选）　用人单位可以依法与本单位工会或者职工代表就工资支付有关事项进行集体协商，签订集体协议。
依法许可事项核对
-/
def check_f9550d03b971_9 : Rule := ⟨"", "用人单位", .permission, "与本单位工会或者职工代表就工资支付有关事项进行集体协商，签订集体协议"⟩
theorem rule_f9550d03b971_9 (e : Evidence) :
    review check_f9550d03b971_9 e = .confirmed ↔ verified check_f9550d03b971_9 e :=
  verified_iff check_f9550d03b971_9 e
example : tests check_f9550d03b971_9 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第八条（节选）　父母或者其他监护人应当依法履行监护职责和抚养义务，保障未成年人的人身、财产和其他合法权益。
依法履行事项核对
-/
def check_a2efe1393b67_8 : Rule := ⟨"", "父母或者其他监护人", .duty, "履行监护职责和抚养义务，保障未成年人的人身、财产和其他合法权益"⟩
theorem rule_a2efe1393b67_8 (e : Evidence) :
    review check_a2efe1393b67_8 e = .confirmed ↔ verified check_a2efe1393b67_8 e :=
  verified_iff check_a2efe1393b67_8 e
example : tests check_a2efe1393b67_8 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十七条（节选）　铁路建设单位和从事铁路建设工程勘察、设计、施工、监理等业务的单位违反铁路建设质量安全管理规定的，由铁路监督管理机构依法处罚。
依法办理主体核对
-/
def check_e0da50bc38ba_47 : Rule := ⟨"铁路建设单位和从事铁路建设工程勘察、设计、施工、监理等业务的单位违反铁路建设质量安全管理规定的，", "铁路监督管理机构", .assigned, "处罚"⟩
theorem rule_e0da50bc38ba_47 (e : Evidence) :
    review check_e0da50bc38ba_47 e = .confirmed ↔ verified check_e0da50bc38ba_47 e :=
  verified_iff check_e0da50bc38ba_47 e
example : tests check_e0da50bc38ba_47 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第二十八条（节选）　革命遗址保护有关主管部门应当依法处理。
依法履行事项核对
-/
def check_7bb08f1a1c01_28 : Rule := ⟨"", "革命遗址保护有关主管部门", .duty, "处理"⟩
theorem rule_7bb08f1a1c01_28 (e : Evidence) :
    review check_7bb08f1a1c01_28 e = .confirmed ↔ verified check_7bb08f1a1c01_28 e :=
  verified_iff check_7bb08f1a1c01_28 e
example : tests check_7bb08f1a1c01_28 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
