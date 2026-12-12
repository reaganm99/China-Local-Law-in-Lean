import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第四十二条（节选）　国家机关及其工作人员违反本条例第十二条第二款、第三十六条、第三十七条规定的，由同级人民政府或者其上级主管部门责令改正；
机关承办候选逐项核对
-/
def check_2b3f3302ce0d_42 : Rule :=
  ⟨"国家机关及其工作人员违反本条例第十二条第二款、第三十六条、第三十七条规定的，", "同级人民政府", "其上级主管部门", "责令改正"⟩
theorem rule_2b3f3302ce0d_42 (e : Evidence) :
    review check_2b3f3302ce0d_42 e = .found ↔ (e check_2b3f3302ce0d_42).applicable = .yes ∧
      (documented check_2b3f3302ce0d_42 e check_2b3f3302ce0d_42.first ∨ documented check_2b3f3302ce0d_42 e check_2b3f3302ce0d_42.second) :=
  found_iff check_2b3f3302ce0d_42 e
example : tests check_2b3f3302ce0d_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十八条（节选）　各级人民政府、城乡规划主管部门在城乡规划编制、审批、实施、管理工作中，有违反本条例规定行为的，由上级人民政府或者有关部门责令改正、通报批评，
机关承办候选逐项核对
-/
def check_ec7ce2025d74_58 : Rule :=
  ⟨"各级人民政府、城乡规划主管部门在城乡规划编制、审批、实施、管理工作中，有违反本条例规定行为的，", "上级人民政府", "有关部门", "责令改正、通报批评"⟩
theorem rule_ec7ce2025d74_58 (e : Evidence) :
    review check_ec7ce2025d74_58 e = .found ↔ (e check_ec7ce2025d74_58).applicable = .yes ∧
      (documented check_ec7ce2025d74_58 e check_ec7ce2025d74_58.first ∨ documented check_ec7ce2025d74_58 e check_ec7ce2025d74_58.second) :=
  found_iff check_ec7ce2025d74_58 e
example : tests check_ec7ce2025d74_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第八条（节选）　村民委员会的会计、出纳或者记账人员的人选由村民会议或者村民代表会议讨论确定。
会议承办候选逐项核对
-/
def check_30bb1f1dd100_8 : Rule :=
  ⟨"村民委员会的会计、出纳或者记账人员的人选", "村民会议", "村民代表会议", "讨论确定"⟩
theorem rule_30bb1f1dd100_8 (e : Evidence) :
    review check_30bb1f1dd100_8 e = .found ↔ (e check_30bb1f1dd100_8).applicable = .yes ∧
      (documented check_30bb1f1dd100_8 e check_30bb1f1dd100_8.first ∨ documented check_30bb1f1dd100_8 e check_30bb1f1dd100_8.second) :=
  found_iff check_30bb1f1dd100_8 e
example : tests check_30bb1f1dd100_8 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第四十一条（节选）　村民委员会办理本村公益事业所需的经费，由村民会议或者村民代表会议讨论，
会议承办候选逐项核对
-/
def check_30bb1f1dd100_41 : Rule :=
  ⟨"村民委员会办理本村公益事业所需的经费，", "村民会议", "村民代表会议", "讨论"⟩
theorem rule_30bb1f1dd100_41 (e : Evidence) :
    review check_30bb1f1dd100_41 e = .found ↔ (e check_30bb1f1dd100_41).applicable = .yes ∧
      (documented check_30bb1f1dd100_41 e check_30bb1f1dd100_41.first ∨ documented check_30bb1f1dd100_41 e check_30bb1f1dd100_41.second) :=
  found_iff check_30bb1f1dd100_41 e
example : tests check_30bb1f1dd100_41 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十三条（节选）　县级以上农业农村、林业行政主管部门及其他有关部门未履行本办法规定的职责的，由本级人民政府或者上级人民政府有关部门责令改正，
机关承办候选逐项核对
-/
def check_ca61f025824a_33 : Rule :=
  ⟨"县级以上农业农村、林业行政主管部门及其他有关部门未履行本办法规定的职责的，", "本级人民政府", "上级人民政府有关部门", "责令改正"⟩
theorem rule_ca61f025824a_33 (e : Evidence) :
    review check_ca61f025824a_33 e = .found ↔ (e check_ca61f025824a_33).applicable = .yes ∧
      (documented check_ca61f025824a_33 e check_ca61f025824a_33.first ∨ documented check_ca61f025824a_33 e check_ca61f025824a_33.second) :=
  found_iff check_ca61f025824a_33 e
example : tests check_ca61f025824a_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十八条（节选）　擅自改变公共养老设施用途的，由上级主管部门或者所在地人民政府责令改正。
机关承办候选逐项核对
-/
def check_d8db80da7842_68 : Rule :=
  ⟨"擅自改变公共养老设施用途的，", "上级主管部门", "所在地人民政府", "责令改正"⟩
theorem rule_d8db80da7842_68 (e : Evidence) :
    review check_d8db80da7842_68 e = .found ↔ (e check_d8db80da7842_68).applicable = .yes ∧
      (documented check_d8db80da7842_68 e check_d8db80da7842_68.first ∨ documented check_d8db80da7842_68 e check_d8db80da7842_68.second) :=
  found_iff check_d8db80da7842_68 e
example : tests check_d8db80da7842_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十八条（节选）　违反本条例规定，未落实促进就业政策、安排就业专项资金、建立公共就业服务机构、开展职业教育培训和就业援助工作的人民政府及其有关部门和单位，由上级人民政府或者主管部门按照管理权限责令限期改正，
机关承办候选逐项核对
-/
def check_561be661a124_58 : Rule :=
  ⟨"违反本条例规定，未落实促进就业政策、安排就业专项资金、建立公共就业服务机构、开展职业教育培训和就业援助工作的人民政府及其有关部门和单位，", "上级人民政府", "主管部门", "按照管理权限责令限期改正"⟩
theorem rule_561be661a124_58 (e : Evidence) :
    review check_561be661a124_58 e = .found ↔ (e check_561be661a124_58).applicable = .yes ∧
      (documented check_561be661a124_58 e check_561be661a124_58.first ∨ documented check_561be661a124_58 e check_561be661a124_58.second) :=
  found_iff check_561be661a124_58 e
example : tests check_561be661a124_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第五十六条（节选）　逾期仍未召开的，由街道办事处或者乡（镇）人民政府组织召开临时业主大会。
机关承办候选逐项核对
-/
def check_8fbd45f5ed53_56 : Rule :=
  ⟨"逾期仍未召开的，", "街道办事处", "乡（镇）人民政府", "组织召开临时业主大会"⟩
theorem rule_8fbd45f5ed53_56 (e : Evidence) :
    review check_8fbd45f5ed53_56 e = .found ↔ (e check_8fbd45f5ed53_56).applicable = .yes ∧
      (documented check_8fbd45f5ed53_56 e check_8fbd45f5ed53_56.first ∨ documented check_8fbd45f5ed53_56 e check_8fbd45f5ed53_56.second) :=
  found_iff check_8fbd45f5ed53_56 e
example : tests check_8fbd45f5ed53_56 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十二条（节选）　听证会由省财政部门或者价格主管部门主持，
机关承办候选逐项核对
-/
def check_3a6329e2eed0_12 : Rule :=
  ⟨"听证会", "省财政部门", "价格主管部门", "主持"⟩
theorem rule_3a6329e2eed0_12 (e : Evidence) :
    review check_3a6329e2eed0_12 e = .found ↔ (e check_3a6329e2eed0_12).applicable = .yes ∧
      (documented check_3a6329e2eed0_12 e check_3a6329e2eed0_12.first ∨ documented check_3a6329e2eed0_12 e check_3a6329e2eed0_12.second) :=
  found_iff check_3a6329e2eed0_12 e
example : tests check_3a6329e2eed0_12 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十六条（节选）　违反本条例规定的行为，国务院《风景名胜区条例》等有处罚规定的，由风景名胜区管理机构或者有关行政主管部门实施处罚。
机关承办候选逐项核对
-/
def check_d47ff023e80b_26 : Rule :=
  ⟨"违反本条例规定的行为，国务院《风景名胜区条例》等有处罚规定的，", "风景名胜区管理机构", "有关行政主管部门", "实施处罚"⟩
theorem rule_d47ff023e80b_26 (e : Evidence) :
    review check_d47ff023e80b_26 e = .found ↔ (e check_d47ff023e80b_26).applicable = .yes ∧
      (documented check_d47ff023e80b_26 e check_d47ff023e80b_26.first ∨ documented check_d47ff023e80b_26 e check_d47ff023e80b_26.second) :=
  found_iff check_d47ff023e80b_26 e
example : tests check_d47ff023e80b_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
