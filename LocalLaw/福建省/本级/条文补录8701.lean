import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第五十七条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_863a85107256_57 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的，由上级主管部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_863a85107256_57 (e : Evidence) :
    (review check_863a85107256_57 e = .supervisorBranch ∨ review check_863a85107256_57 e = .otherBranch) ↔
      identified check_863a85107256_57 e :=
  identified_iff check_863a85107256_57 e
example : tests check_863a85107256_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十四条（节选）　违反本条例规定，政府及有关部门工作人员有下列行为之一的，由相关部门对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_a8884e08eb54_34 : Rule :=
  ⟨"违反本条例规定，政府及有关部门工作人员有下列行为之一的，由相关部门", none, "依法给予处分"⟩
theorem rule_a8884e08eb54_34 (e : Evidence) :
    (review check_a8884e08eb54_34 e = .supervisorBranch ∨ review check_a8884e08eb54_34 e = .otherBranch) ↔
      identified check_a8884e08eb54_34 e :=
  identified_iff check_a8884e08eb54_34 e
example : tests check_a8884e08eb54_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第五十三条（节选）　违反本条例规定，城市、县人民政府因保护不力或者决策失误，导致已批准公布的历史文化名城、街区、名镇、名村，传统村落和历史建筑被列入濒危名单或者撤销称号的，由省人民政府予以通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_87beb5c038b7_53 : Rule :=
  ⟨"违反本条例规定，城市、县人民政府因保护不力或者决策失误，导致已批准公布的历史文化名城、街区、名镇、名村，传统村落和历史建筑被列入濒危名单或者撤销称号的，由省人民政府予以通报批评；", none, "依法给予处分"⟩
theorem rule_87beb5c038b7_53 (e : Evidence) :
    (review check_87beb5c038b7_53 e = .supervisorBranch ∨ review check_87beb5c038b7_53 e = .otherBranch) ↔
      identified check_87beb5c038b7_53 e :=
  identified_iff check_87beb5c038b7_53 e
example : tests check_87beb5c038b7_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十二条（节选）　违反本条例规定，有下列情形之一的，应当责令其限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_0f8ef197873c_32 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，应当责令其限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_0f8ef197873c_32 (e : Evidence) :
    (review check_0f8ef197873c_32 e = .supervisorBranch ∨ review check_0f8ef197873c_32 e = .otherBranch) ↔
      identified check_0f8ef197873c_32 e :=
  identified_iff check_0f8ef197873c_32 e
example : tests check_0f8ef197873c_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六十条（节选）　镇、乡人民政府违反本办法第五十九条第一款规定的，由有权机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8bb9819fece5_60 : Rule :=
  ⟨"镇、乡人民政府违反本办法第五十九条第一款规定的，由有权机关责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_8bb9819fece5_60 (e : Evidence) :
    (review check_8bb9819fece5_60 e = .supervisorBranch ∨ review check_8bb9819fece5_60 e = .otherBranch) ↔
      identified check_8bb9819fece5_60 e :=
  identified_iff check_8bb9819fece5_60 e
example : tests check_8bb9819fece5_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六十一条（节选）　县级以上地方人民政府城乡规划主管部门违反本办法第十六条第一款和第三款、第二十四条、第三十一条第一款、第三十二条第三款、第四十三条第二款规定的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8bb9819fece5_61 : Rule :=
  ⟨"县级以上地方人民政府城乡规划主管部门违反本办法第十六条第一款和第三款、第二十四条、第三十一条第一款、第三十二条第三款、第四十三条第二款规定的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_8bb9819fece5_61 (e : Evidence) :
    (review check_8bb9819fece5_61 e = .supervisorBranch ∨ review check_8bb9819fece5_61 e = .otherBranch) ↔
      identified check_8bb9819fece5_61 e :=
  identified_iff check_8bb9819fece5_61 e
example : tests check_8bb9819fece5_61 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六十二条（节选）　县级以上地方人民政府有关部门违反本办法第二十四条第二款、第四十五条第三款、第四十六条第二款规定的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8bb9819fece5_62 : Rule :=
  ⟨"县级以上地方人民政府有关部门违反本办法第二十四条第二款、第四十五条第三款、第四十六条第二款规定的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_8bb9819fece5_62 (e : Evidence) :
    (review check_8bb9819fece5_62 e = .supervisorBranch ∨ review check_8bb9819fece5_62 e = .otherBranch) ↔
      identified check_8bb9819fece5_62 e :=
  identified_iff check_8bb9819fece5_62 e
example : tests check_8bb9819fece5_62 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十六条（节选）　有关部门及其工作人员未履行本办法规定的保障残疾人合法权益职责的，由监察机关或者所在单位责令改正；情节严重的，由监察机关或者所在单位依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_1b7ae0a399a8_46 : Rule :=
  ⟨"有关部门及其工作人员未履行本办法规定的保障残疾人合法权益职责的，由监察机关或者所在单位责令改正；情节严重的，由监察机关或者所在单位依法", none, "给予处分"⟩
theorem rule_1b7ae0a399a8_46 (e : Evidence) :
    (review check_1b7ae0a399a8_46 e = .supervisorBranch ∨ review check_1b7ae0a399a8_46 e = .otherBranch) ↔
      identified check_1b7ae0a399a8_46 e :=
  identified_iff check_1b7ae0a399a8_46 e
example : tests check_1b7ae0a399a8_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第四十条（节选）　对指定、委派、撤换居民委员会成员或者擅自停止其工作和违反本办法规定拖延居民委员会选举的行为，由有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依照有关规定给予处分。
处分对象与直接责任核对
-/
def check_0e1c11fbaba7_40 : Rule :=
  ⟨"对指定、委派、撤换居民委员会成员或者擅自停止其工作和违反本办法规定拖延居民委员会选举的行为，由有关机关责令改正；情节严重的，", none, "依照有关规定给予处分"⟩
theorem rule_0e1c11fbaba7_40 (e : Evidence) :
    (review check_0e1c11fbaba7_40 e = .supervisorBranch ∨ review check_0e1c11fbaba7_40 e = .otherBranch) ↔
      identified check_0e1c11fbaba7_40 e :=
  identified_iff check_0e1c11fbaba7_40 e
example : tests check_0e1c11fbaba7_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第七十一条（节选）　县级以上地方人民政府及其有关部门和乡（镇）人民政府、街道办事处工作人员，在房屋使用安全管理工作中不履行本条例规定的职责，或者玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_acc8978a5a84_71 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门和乡（镇）人民政府、街道办事处工作人员，在房屋使用安全管理工作中不履行本条例规定的职责，或者玩忽职守、滥用职权、徇私舞弊的，", none, "依法给予处分"⟩
theorem rule_acc8978a5a84_71 (e : Evidence) :
    (review check_acc8978a5a84_71 e = .supervisorBranch ∨ review check_acc8978a5a84_71 e = .otherBranch) ↔
      identified check_acc8978a5a84_71 e :=
  identified_iff check_acc8978a5a84_71 e
example : tests check_acc8978a5a84_71 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十五条（节选）　对指定、委派、撤换村民委员会成员或者擅自停止其工作和违反本办法规定拖延村民委员会选举的行为，由上级人民政府或者有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依照有关规定给予处分。
处分对象与直接责任核对
-/
def check_ef70b5ebcc81_35 : Rule :=
  ⟨"对指定、委派、撤换村民委员会成员或者擅自停止其工作和违反本办法规定拖延村民委员会选举的行为，由上级人民政府或者有关部门责令改正；情节严重的，", none, "依照有关规定给予处分"⟩
theorem rule_ef70b5ebcc81_35 (e : Evidence) :
    (review check_ef70b5ebcc81_35 e = .supervisorBranch ∨ review check_ef70b5ebcc81_35 e = .otherBranch) ↔
      identified check_ef70b5ebcc81_35 e :=
  identified_iff check_ef70b5ebcc81_35 e
example : tests check_ef70b5ebcc81_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第三十四条（节选）　县级以上地方人民政府林业主管部门及其工作人员在林权登记工作中有下列行为之一的，依法对直接负责的主管人员和其他直接责任人员给予处分；
处分对象与直接责任核对
-/
def check_b1c0ba6a5e92_34 : Rule :=
  ⟨"县级以上地方人民政府林业主管部门及其工作人员在林权登记工作中有下列行为之一的，依法", none, "给予处分"⟩
theorem rule_b1c0ba6a5e92_34 (e : Evidence) :
    (review check_b1c0ba6a5e92_34 e = .supervisorBranch ∨ review check_b1c0ba6a5e92_34 e = .otherBranch) ↔
      identified check_b1c0ba6a5e92_34 e :=
  identified_iff check_b1c0ba6a5e92_34 e
example : tests check_b1c0ba6a5e92_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七十五条（节选）　国家机关、事业单位、国有企业及其工作人员不履行、拖延履行法定职责或者实施本条例禁止行为的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7598e0f34fdd_75 : Rule :=
  ⟨"国家机关、事业单位、国有企业及其工作人员不履行、拖延履行法定职责或者实施本条例禁止行为的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_7598e0f34fdd_75 (e : Evidence) :
    (review check_7598e0f34fdd_75 e = .supervisorBranch ∨ review check_7598e0f34fdd_75 e = .otherBranch) ↔
      identified check_7598e0f34fdd_75 e :=
  identified_iff check_7598e0f34fdd_75 e
example : tests check_7598e0f34fdd_75 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第六十条（节选）　违反本条例第二十九条、第三十条、第三十一条、第五十二条规定，供电企业有下列行为之一的，由县级以上地方人民政府电力行政主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
处分对象与直接责任核对
-/
def check_e3195043a382_60 : Rule :=
  ⟨"违反本条例第二十九条、第三十条、第三十一条、第五十二条规定，供电企业有下列行为之一的，由县级以上地方人民政府电力行政主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e3195043a382_60 (e : Evidence) :
    (review check_e3195043a382_60 e = .supervisorBranch ∨ review check_e3195043a382_60 e = .otherBranch) ↔
      identified check_e3195043a382_60 e :=
  identified_iff check_e3195043a382_60 e
example : tests check_e3195043a382_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第四十四条（节选）　航道主管部门和有关部门及其工作人员违反本条例规定，有下列行为之一的，由上级行政机关或者有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_8279be21f511_44 : Rule :=
  ⟨"航道主管部门和有关部门及其工作人员违反本条例规定，有下列行为之一的，由上级行政机关或者有关部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_8279be21f511_44 (e : Evidence) :
    (review check_8279be21f511_44 e = .supervisorBranch ∨ review check_8279be21f511_44 e = .otherBranch) ↔
      identified check_8279be21f511_44 e :=
  identified_iff check_8279be21f511_44 e
example : tests check_8279be21f511_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十八条（节选）　县级以上地方人民政府负责管理地震工作的部门或者机构，以及其他依照本条例规定行使监督管理权的部门，未依照本条例规定履行防震减灾职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_184ed64d7549_48 : Rule :=
  ⟨"县级以上地方人民政府负责管理地震工作的部门或者机构，以及其他依照本条例规定行使监督管理权的部门，未依照本条例规定履行防震减灾职责的，", none, "依法给予处分"⟩
theorem rule_184ed64d7549_48 (e : Evidence) :
    (review check_184ed64d7549_48 e = .supervisorBranch ∨ review check_184ed64d7549_48 e = .otherBranch) ↔
      identified check_184ed64d7549_48 e :=
  identified_iff check_184ed64d7549_48 e
example : tests check_184ed64d7549_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五十二条（节选）　对县级以上地方人民政府及其有关部门有违反本条例的行为，由有权机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_d4eef2272051_52 : Rule :=
  ⟨"对县级以上地方人民政府及其有关部门有违反本条例的行为，由有权机关责令改正；", none, "依法给予处分"⟩
theorem rule_d4eef2272051_52 (e : Evidence) :
    (review check_d4eef2272051_52 e = .supervisorBranch ∨ review check_d4eef2272051_52 e = .otherBranch) ↔
      identified check_d4eef2272051_52 e :=
  identified_iff check_d4eef2272051_52 e
example : tests check_d4eef2272051_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
