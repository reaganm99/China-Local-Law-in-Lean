import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对传统村落保护工作的领导，
加强工作
-/
def check_1cb0576e86c9_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对传统村落保护工作的领导"⟩
theorem rule_1cb0576e86c9_4 (e : Evidence) :
    review check_1cb0576e86c9_4 e = .missing ↔ gap check_1cb0576e86c9_4 e :=
  gap_iff check_1cb0576e86c9_4 e
example : tests check_1cb0576e86c9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第十九条（节选）　市、卫河流域县级人民政府及其有关部门应当加强古桥梁、古码头和古水闸等水文化遗产的修缮和保护，
加强工作
-/
def check_83843349cb10_19 : Rule := ⟨"市、卫河流域县级人民政府及其有关部门", .strengthen, "古桥梁、古码头和古水闸等水文化遗产的修缮和保护"⟩
theorem rule_83843349cb10_19 (e : Evidence) :
    review check_83843349cb10_19 e = .missing ↔ gap check_83843349cb10_19 e :=
  gap_iff check_83843349cb10_19 e
example : tests check_83843349cb10_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第三十三条（节选）　市、卫河流域县级人民政府应当组织对卫河流域内河流水质不达标的河段进行治理和生态修复。
组织活动
-/
def check_83843349cb10_33 : Rule := ⟨"市、卫河流域县级人民政府", .organize, "对卫河流域内河流水质不达标的河段进行治理和生态修复"⟩
theorem rule_83843349cb10_33 (e : Evidence) :
    review check_83843349cb10_33 e = .missing ↔ gap check_83843349cb10_33 e :=
  gap_iff check_83843349cb10_33 e
example : tests check_83843349cb10_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第四十三条（节选）　市、卫河流域县级人民政府应当加强卫河干流及其共产主义渠等支流泥沙治理力度，
加强工作
-/
def check_83843349cb10_43 : Rule := ⟨"市、卫河流域县级人民政府", .strengthen, "卫河干流及其共产主义渠等支流泥沙治理力度"⟩
theorem rule_83843349cb10_43 (e : Evidence) :
    review check_83843349cb10_43 e = .missing ↔ gap check_83843349cb10_43 e :=
  gap_iff check_83843349cb10_43 e
example : tests check_83843349cb10_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第三条（节选）　市、县（市）、区人民政府应当加强对古树名木保护工作的组织领导，
加强工作
-/
def check_41c80db29a2b_3 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对古树名木保护工作的组织领导"⟩
theorem rule_41c80db29a2b_3 (e : Evidence) :
    review check_41c80db29a2b_3 e = .missing ↔ gap check_41c80db29a2b_3 e :=
  gap_iff check_41c80db29a2b_3 e
example : tests check_41c80db29a2b_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_c7acdcf67786_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_c7acdcf67786_4 (e : Evidence) :
    review check_c7acdcf67786_4 e = .missing ↔ gap check_c7acdcf67786_4 e :=
  gap_iff check_c7acdcf67786_4 e
example : tests check_c7acdcf67786_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十四条（节选）　城市绿化行政主管部门应当加强古树名木后备资源的保护，
加强工作
-/
def check_bb090d543ca6_34 : Rule := ⟨"城市绿化行政主管部门", .strengthen, "古树名木后备资源的保护"⟩
theorem rule_bb090d543ca6_34 (e : Evidence) :
    review check_bb090d543ca6_34 e = .missing ↔ gap check_bb090d543ca6_34 e :=
  gap_iff check_bb090d543ca6_34 e
example : tests check_bb090d543ca6_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十六条（节选）　市、县（市）人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_bb090d543ca6_36 : Rule := ⟨"市、县（市）人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_bb090d543ca6_36 (e : Evidence) :
    review check_bb090d543ca6_36 e = .missing ↔ gap check_bb090d543ca6_36 e :=
  gap_iff check_bb090d543ca6_36 e
example : tests check_bb090d543ca6_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十一条（节选）　市、县（市）人民政府应当加强城市周边交通路网建设，
加强工作
-/
def check_91996095d3f3_21 : Rule := ⟨"市、县（市）人民政府", .strengthen, "城市周边交通路网建设"⟩
theorem rule_91996095d3f3_21 (e : Evidence) :
    review check_91996095d3f3_21 e = .missing ↔ gap check_91996095d3f3_21 e :=
  gap_iff check_91996095d3f3_21 e
example : tests check_91996095d3f3_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二十五条（节选）　运输单位和个人应当加强对车辆密闭装置的维护。
加强工作
-/
def check_91996095d3f3_25 : Rule := ⟨"运输单位和个人", .strengthen, "对车辆密闭装置的维护"⟩
theorem rule_91996095d3f3_25 (e : Evidence) :
    review check_91996095d3f3_25 e = .missing ↔ gap check_91996095d3f3_25 e :=
  gap_iff check_91996095d3f3_25 e
example : tests check_91996095d3f3_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内居民住宅区消防安全管理工作的领导，
加强工作
-/
def check_589576e42ca4_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内居民住宅区消防安全管理工作的领导"⟩
theorem rule_589576e42ca4_4 (e : Evidence) :
    review check_589576e42ca4_4 e = .missing ↔ gap check_589576e42ca4_4 e :=
  gap_iff check_589576e42ca4_4 e
example : tests check_589576e42ca4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第九条（节选）　市、县（市、区）人民政府应急管理部门应当加强消防法律、法规的宣传，
加强工作
-/
def check_589576e42ca4_9 : Rule := ⟨"市、县（市、区）人民政府应急管理部门", .strengthen, "消防法律、法规的宣传"⟩
theorem rule_589576e42ca4_9 (e : Evidence) :
    review check_589576e42ca4_9 e = .missing ↔ gap check_589576e42ca4_9 e :=
  gap_iff check_589576e42ca4_9 e
example : tests check_589576e42ca4_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对政务服务工作的领导，
加强工作
-/
def check_2ddb49be5c22_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对政务服务工作的领导"⟩
theorem rule_2ddb49be5c22_4 (e : Evidence) :
    review check_2ddb49be5c22_4 e = .missing ↔ gap check_2ddb49be5c22_4 e :=
  gap_iff check_2ddb49be5c22_4 e
example : tests check_2ddb49be5c22_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第六条（节选）　市、县（市）、区人民政府应当加强政务服务中心标准化建设，
加强工作
-/
def check_2ddb49be5c22_6 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "政务服务中心标准化建设"⟩
theorem rule_2ddb49be5c22_6 (e : Evidence) :
    review check_2ddb49be5c22_6 e = .missing ↔ gap check_2ddb49be5c22_6 e :=
  gap_iff check_2ddb49be5c22_6 e
example : tests check_2ddb49be5c22_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当加强水利工程建设，
加强工作
-/
def check_1804721f0bae_27 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "水利工程建设"⟩
theorem rule_1804721f0bae_27 (e : Evidence) :
    review check_1804721f0bae_27 e = .missing ↔ gap check_1804721f0bae_27 e :=
  gap_iff check_1804721f0bae_27 e
example : tests check_1804721f0bae_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当加强引黄工程沉沙的治理力度，
加强工作
-/
def check_1804721f0bae_31 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "引黄工程沉沙的治理力度"⟩
theorem rule_1804721f0bae_31 (e : Evidence) :
    review check_1804721f0bae_31 e = .missing ↔ gap check_1804721f0bae_31 e :=
  gap_iff check_1804721f0bae_31 e
example : tests check_1804721f0bae_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十二条（节选）　市、县（市）、区人民政府及其有关部门应当加强城镇污水处理设施及配套管网建设，
加强工作
-/
def check_1804721f0bae_32 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .strengthen, "城镇污水处理设施及配套管网建设"⟩
theorem rule_1804721f0bae_32 (e : Evidence) :
    review check_1804721f0bae_32 e = .missing ↔ gap check_1804721f0bae_32 e :=
  gap_iff check_1804721f0bae_32 e
example : tests check_1804721f0bae_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
