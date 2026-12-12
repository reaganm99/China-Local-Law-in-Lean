import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十六条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_716516e12e56_46 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "省人民代表大会常务委员会", "予以公告"⟩
theorem rule_716516e12e56_46 (e : Evidence) :
    review check_716516e12e56_46 e = .found ↔ (e check_716516e12e56_46).applicable = .yes ∧
      (documented check_716516e12e56_46 e check_716516e12e56_46.first ∨ documented check_716516e12e56_46 e check_716516e12e56_46.second) :=
  found_iff check_716516e12e56_46 e
example : tests check_716516e12e56_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第三条（节选）　各级人民政府负责调处土地权属纠纷的负责人及工作人员在调处工作中作出显著成绩的，由同级人民政府或者上级人民政府给予奖励。
机关承办候选逐项核对
-/
def check_b7e614c390f1_3 : Rule :=
  ⟨"各级人民政府负责调处土地权属纠纷的负责人及工作人员在调处工作中作出显著成绩的，", "同级人民政府", "上级人民政府", "给予奖励"⟩
theorem rule_b7e614c390f1_3 (e : Evidence) :
    review check_b7e614c390f1_3 e = .found ↔ (e check_b7e614c390f1_3).applicable = .yes ∧
      (documented check_b7e614c390f1_3 e check_b7e614c390f1_3.first ∨ documented check_b7e614c390f1_3 e check_b7e614c390f1_3.second) :=
  found_iff check_b7e614c390f1_3 e
example : tests check_b7e614c390f1_3 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第十一条（节选）　补贴方案由村民会议或者村民代表会议根据本村经济状况和村民委员会成员的工作情况讨论决定，
会议承办候选逐项核对
-/
def check_232e4e643036_11 : Rule :=
  ⟨"补贴方案", "村民会议", "村民代表会议", "根据本村经济状况和村民委员会成员的工作情况讨论决定"⟩
theorem rule_232e4e643036_11 (e : Evidence) :
    review check_232e4e643036_11 e = .found ↔ (e check_232e4e643036_11).applicable = .yes ∧
      (documented check_232e4e643036_11 e check_232e4e643036_11.first ∨ documented check_232e4e643036_11 e check_232e4e643036_11.second) :=
  found_iff check_232e4e643036_11 e
example : tests check_232e4e643036_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第十七条（节选）　村民小组长的推选由村民选举委员会或者村民委员会主持，
机关承办候选逐项核对
-/
def check_232e4e643036_17 : Rule :=
  ⟨"村民小组长的推选", "村民选举委员会", "村民委员会", "主持"⟩
theorem rule_232e4e643036_17 (e : Evidence) :
    review check_232e4e643036_17 e = .found ↔ (e check_232e4e643036_17).applicable = .yes ∧
      (documented check_232e4e643036_17 e check_232e4e643036_17.first ∨ documented check_232e4e643036_17 e check_232e4e643036_17.second) :=
  found_iff check_232e4e643036_17 e
example : tests check_232e4e643036_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第二十九条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，由县级以上人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励。
机关承办候选逐项核对
-/
def check_2965f1952397_29 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，", "县级以上人民政府", "有关部门", "按照法律、法规和国家有关规定予以表彰、奖励"⟩
theorem rule_2965f1952397_29 (e : Evidence) :
    review check_2965f1952397_29 e = .found ↔ (e check_2965f1952397_29).applicable = .yes ∧
      (documented check_2965f1952397_29 e check_2965f1952397_29.first ∨ documented check_2965f1952397_29 e check_2965f1952397_29.second) :=
  found_iff check_2965f1952397_29 e
example : tests check_2965f1952397_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第二十七条（节选）　其他国家机关未按照本条例规定履行法治宣传教育工作职责的，由上级机关或者监察机关责令限期改正；
机关承办候选逐项核对
-/
def check_b7dbaa5b76f6_27 : Rule :=
  ⟨"其他国家机关未按照本条例规定履行法治宣传教育工作职责的，", "上级机关", "监察机关", "责令限期改正"⟩
theorem rule_b7dbaa5b76f6_27 (e : Evidence) :
    review check_b7dbaa5b76f6_27 e = .found ↔ (e check_b7dbaa5b76f6_27).applicable = .yes ∧
      (documented check_b7dbaa5b76f6_27 e check_b7dbaa5b76f6_27.first ∨ documented check_b7dbaa5b76f6_27 e check_b7dbaa5b76f6_27.second) :=
  found_iff check_b7dbaa5b76f6_27 e
example : tests check_b7dbaa5b76f6_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第二十条（节选）　违反本条例规定，未依法履行相关生态环境教育责任的，由其上级机关或者相关主管部门责令改正；
机关承办候选逐项核对
-/
def check_0e0f04755d60_20 : Rule :=
  ⟨"违反本条例规定，未依法履行相关生态环境教育责任的，", "其上级机关", "相关主管部门", "责令改正"⟩
theorem rule_0e0f04755d60_20 (e : Evidence) :
    review check_0e0f04755d60_20 e = .found ↔ (e check_0e0f04755d60_20).applicable = .yes ∧
      (documented check_0e0f04755d60_20 e check_0e0f04755d60_20.first ∨ documented check_0e0f04755d60_20 e check_0e0f04755d60_20.second) :=
  found_iff check_0e0f04755d60_20 e
example : tests check_0e0f04755d60_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十九条（节选）　违反本条例第十三条第一款、第十五条、第二十九条规定的，由盐业行政主管部门或者有关职能部门依照《广东省查处生产销售假冒伪劣商品违法行为条例》的有关规定处罚。
机关承办候选逐项核对
-/
def check_c7a0b5ac66f3_39 : Rule :=
  ⟨"违反本条例第十三条第一款、第十五条、第二十九条规定的，", "盐业行政主管部门", "有关职能部门", "依照《广东省查处生产销售假冒伪劣商品违法行为条例》的有关规定处罚"⟩
theorem rule_c7a0b5ac66f3_39 (e : Evidence) :
    review check_c7a0b5ac66f3_39 e = .found ↔ (e check_c7a0b5ac66f3_39).applicable = .yes ∧
      (documented check_c7a0b5ac66f3_39 e check_c7a0b5ac66f3_39.first ∨ documented check_c7a0b5ac66f3_39 e check_c7a0b5ac66f3_39.second) :=
  found_iff check_c7a0b5ac66f3_39 e
example : tests check_c7a0b5ac66f3_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十二条（节选）　违反本条例第十八条规定，在铁路线路安全保护区内实施危及铁路安全的行为的，由铁路监督管理机构或者县级以上人民政府有关部门依照相关法律法规的规定进行处罚。
机关承办候选逐项核对
-/
def check_e0da50bc38ba_42 : Rule :=
  ⟨"违反本条例第十八条规定，在铁路线路安全保护区内实施危及铁路安全的行为的，", "铁路监督管理机构", "县级以上人民政府有关部门", "依照相关法律法规的规定进行处罚"⟩
theorem rule_e0da50bc38ba_42 (e : Evidence) :
    review check_e0da50bc38ba_42 e = .found ↔ (e check_e0da50bc38ba_42).applicable = .yes ∧
      (documented check_e0da50bc38ba_42 e check_e0da50bc38ba_42.first ∨ documented check_e0da50bc38ba_42 e check_e0da50bc38ba_42.second) :=
  found_iff check_e0da50bc38ba_42 e
example : tests check_e0da50bc38ba_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第二十二条（节选）　审计机关违反本条例第十二条第一款、第十四条第三款、第十五条规定的，由上级审计机关或者同级人民政府责令改正。
机关承办候选逐项核对
-/
def check_25e18ebc5137_22 : Rule :=
  ⟨"审计机关违反本条例第十二条第一款、第十四条第三款、第十五条规定的，", "上级审计机关", "同级人民政府", "责令改正"⟩
theorem rule_25e18ebc5137_22 (e : Evidence) :
    review check_25e18ebc5137_22 e = .found ↔ (e check_25e18ebc5137_22).applicable = .yes ∧
      (documented check_25e18ebc5137_22 e check_25e18ebc5137_22.first ∨ documented check_25e18ebc5137_22 e check_25e18ebc5137_22.second) :=
  found_iff check_25e18ebc5137_22 e
example : tests check_25e18ebc5137_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
