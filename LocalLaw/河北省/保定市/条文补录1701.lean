import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第三十七条（节选）　教育、城乡规划、城市管理行政执法等行政主管部门应当加强建设项目审批后的监督检查，
加强工作
-/
def check_8fee1b776d0f_37 : Rule := ⟨"教育、城乡规划、城市管理行政执法等行政主管部门", .strengthen, "建设项目审批后的监督检查"⟩
theorem rule_8fee1b776d0f_37 (e : Evidence) :
    review check_8fee1b776d0f_37 e = .missing ↔ gap check_8fee1b776d0f_37 e :=
  gap_iff check_8fee1b776d0f_37 e
example : tests check_8fee1b776d0f_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十三条（节选）　市、县级人民政府应当加强节能诊断和节能监察，
加强工作
-/
def check_d4e44bd3c51c_13 : Rule := ⟨"市、县级人民政府", .strengthen, "节能诊断和节能监察"⟩
theorem rule_d4e44bd3c51c_13 (e : Evidence) :
    review check_d4e44bd3c51c_13 e = .missing ↔ gap check_d4e44bd3c51c_13 e :=
  gap_iff check_d4e44bd3c51c_13 e
example : tests check_d4e44bd3c51c_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第十九条（节选）　市、县级人民政府应当加强全民健身设施的规划、建设和管理，
加强工作
-/
def check_1191758c33a3_19 : Rule := ⟨"市、县级人民政府", .strengthen, "全民健身设施的规划、建设和管理"⟩
theorem rule_1191758c33a3_19 (e : Evidence) :
    review check_1191758c33a3_19 e = .missing ↔ gap check_1191758c33a3_19 e :=
  gap_iff check_1191758c33a3_19 e
example : tests check_1191758c33a3_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第三十七条（节选）　市、县级人民政府及其有关部门应当加强全民健身文化建设，
加强工作
-/
def check_1191758c33a3_37 : Rule := ⟨"市、县级人民政府及其有关部门", .strengthen, "全民健身文化建设"⟩
theorem rule_1191758c33a3_37 (e : Evidence) :
    review check_1191758c33a3_37 e = .missing ↔ gap check_1191758c33a3_37 e :=
  gap_iff check_1191758c33a3_37 e
example : tests check_1191758c33a3_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十六条（节选）　市、县级人民政府及有关部门应当加强特色文化资源的搜集、整理、研究、展示和传播，
加强工作
-/
def check_58cdca8ade8f_46 : Rule := ⟨"市、县级人民政府及有关部门", .strengthen, "特色文化资源的搜集、整理、研究、展示和传播"⟩
theorem rule_58cdca8ade8f_46 (e : Evidence) :
    review check_58cdca8ade8f_46 e = .missing ↔ gap check_58cdca8ade8f_46 e :=
  gap_iff check_58cdca8ade8f_46 e
example : tests check_58cdca8ade8f_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十八条（节选）　市、县（市）人民政府应当加强公园城市建设。
加强工作
-/
def check_c0c1300d0bb2_28 : Rule := ⟨"市、县（市）人民政府", .strengthen, "公园城市建设"⟩
theorem rule_c0c1300d0bb2_28 (e : Evidence) :
    review check_c0c1300d0bb2_28 e = .missing ↔ gap check_c0c1300d0bb2_28 e :=
  gap_iff check_c0c1300d0bb2_28 e
example : tests check_c0c1300d0bb2_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当实施全域绿道网建设，
实施事项
-/
def check_c0c1300d0bb2_35 : Rule := ⟨"市、县（市、区）人民政府", .implement, "全域绿道网建设"⟩
theorem rule_c0c1300d0bb2_35 (e : Evidence) :
    review check_c0c1300d0bb2_35 e = .missing ↔ gap check_c0c1300d0bb2_35 e :=
  gap_iff check_c0c1300d0bb2_35 e
example : tests check_c0c1300d0bb2_35 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第四十九条（节选）　园林绿化主管部门应当组织对古树名木和古树后备资源进行普查鉴定，
组织活动
-/
def check_c0c1300d0bb2_49 : Rule := ⟨"园林绿化主管部门", .organize, "对古树名木和古树后备资源进行普查鉴定"⟩
theorem rule_c0c1300d0bb2_49 (e : Evidence) :
    review check_c0c1300d0bb2_49 e = .missing ↔ gap check_c0c1300d0bb2_49 e :=
  gap_iff check_c0c1300d0bb2_49 e
example : tests check_c0c1300d0bb2_49 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第六条（节选）　市、县级人民政府应当加强城市市容和环境卫生法律法规和科学知识的宣传教育，
加强工作
-/
def check_85481e54e05b_6 : Rule := ⟨"市、县级人民政府", .strengthen, "城市市容和环境卫生法律法规和科学知识的宣传教育"⟩
theorem rule_85481e54e05b_6 (e : Evidence) :
    review check_85481e54e05b_6 e = .missing ↔ gap check_85481e54e05b_6 e :=
  gap_iff check_85481e54e05b_6 e
example : tests check_85481e54e05b_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十九条（节选）　市、县级人民政府应当加强对涉及公共利益、公共安全、产业提升等城市更新项目的财政资金支持。
加强工作
-/
def check_37a0abc9ece6_29 : Rule := ⟨"市、县级人民政府", .strengthen, "对涉及公共利益、公共安全、产业提升等城市更新项目的财政资金支持"⟩
theorem rule_37a0abc9ece6_29 (e : Evidence) :
    review check_37a0abc9ece6_29 e = .missing ↔ gap check_37a0abc9ece6_29 e :=
  gap_iff check_37a0abc9ece6_29 e
example : tests check_37a0abc9ece6_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第七条（节选）　市、县级人民政府及其相关部门应当加强大气环境保护宣传，
加强工作
-/
def check_a1c784951de7_7 : Rule := ⟨"市、县级人民政府及其相关部门", .strengthen, "大气环境保护宣传"⟩
theorem rule_a1c784951de7_7 (e : Evidence) :
    review check_a1c784951de7_7 e = .missing ↔ gap check_a1c784951de7_7 e :=
  gap_iff check_a1c784951de7_7 e
example : tests check_a1c784951de7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第十一条（节选）　市、县级人民政府应当加强空气质量监测体系建设，
加强工作
-/
def check_a1c784951de7_11 : Rule := ⟨"市、县级人民政府", .strengthen, "空气质量监测体系建设"⟩
theorem rule_a1c784951de7_11 (e : Evidence) :
    review check_a1c784951de7_11 e = .missing ↔ gap check_a1c784951de7_11 e :=
  gap_iff check_a1c784951de7_11 e
example : tests check_a1c784951de7_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十九条（节选）　市、县级人民政府应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_a1c784951de7_29 : Rule := ⟨"市、县级人民政府", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_a1c784951de7_29 (e : Evidence) :
    review check_a1c784951de7_29 e = .missing ↔ gap check_a1c784951de7_29 e :=
  gap_iff check_a1c784951de7_29 e
example : tests check_a1c784951de7_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十二条（节选）　市、县（市、区）人民政府公安机关交通管理、交通运输等部门和邮政管理部门应当加强协调配合，
加强工作
-/
def check_21a3c99fbc5d_12 : Rule := ⟨"市、县（市、区）人民政府公安机关交通管理、交通运输等部门和邮政管理部门", .strengthen, "协调配合"⟩
theorem rule_21a3c99fbc5d_12 (e : Evidence) :
    review check_21a3c99fbc5d_12 e = .missing ↔ gap check_21a3c99fbc5d_12 e :=
  gap_iff check_21a3c99fbc5d_12 e
example : tests check_21a3c99fbc5d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第四条（节选）　市、县级人民政府应当加强对河道管理工作的领导，
加强工作
-/
def check_75e68386fdae_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对河道管理工作的领导"⟩
theorem rule_75e68386fdae_4 (e : Evidence) :
    review check_75e68386fdae_4 e = .missing ↔ gap check_75e68386fdae_4 e :=
  gap_iff check_75e68386fdae_4 e
example : tests check_75e68386fdae_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第七条（节选）　市、县级、乡（镇）人民政府应当加强生态环境保护宣传工作，
加强工作
-/
def check_78435a9a53f3_7 : Rule := ⟨"市、县级、乡（镇）人民政府", .strengthen, "生态环境保护宣传工作"⟩
theorem rule_78435a9a53f3_7 (e : Evidence) :
    review check_78435a9a53f3_7 e = .missing ↔ gap check_78435a9a53f3_7 e :=
  gap_iff check_78435a9a53f3_7 e
example : tests check_78435a9a53f3_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第十三条（节选）　市、县级、乡（镇）人民政府应当加强禁牧宣传工作。
加强工作
-/
def check_c6b513582776_13 : Rule := ⟨"市、县级、乡（镇）人民政府", .strengthen, "禁牧宣传工作"⟩
theorem rule_c6b513582776_13 (e : Evidence) :
    review check_c6b513582776_13 e = .missing ↔ gap check_c6b513582776_13 e :=
  gap_iff check_c6b513582776_13 e
example : tests check_c6b513582776_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
