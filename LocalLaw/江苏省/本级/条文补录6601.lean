import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十七条（节选）　企业事业单位和其他社会组织违反本条例第十一条规定，不制定并组织实施本单位继续教育计划，不提供必要的经费和条件，不保障专业技术人员接受继续教育的时间和依法享有的其他权益的，由人力资源社会保障部门或者有关业务主管部门责令改正。
机关承办候选逐项核对
-/
def check_f57fb986f099_27 : Rule :=
  ⟨"企业事业单位和其他社会组织违反本条例第十一条规定，不制定并组织实施本单位继续教育计划，不提供必要的经费和条件，不保障专业技术人员接受继续教育的时间和依法享有的其他权益的，", "人力资源社会保障部门", "有关业务主管部门", "责令改正"⟩
theorem rule_f57fb986f099_27 (e : Evidence) :
    review check_f57fb986f099_27 e = .found ↔ (e check_f57fb986f099_27).applicable = .yes ∧
      (documented check_f57fb986f099_27 e check_f57fb986f099_27.first ∨ documented check_f57fb986f099_27 e check_f57fb986f099_27.second) :=
  found_iff check_f57fb986f099_27 e
example : tests check_f57fb986f099_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十一条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员的代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_294b2a91c307_51 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员的代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_294b2a91c307_51 (e : Evidence) :
    review check_294b2a91c307_51 e = .found ↔ (e check_294b2a91c307_51).applicable = .yes ∧
      (documented check_294b2a91c307_51 e check_294b2a91c307_51.first ∨ documented check_294b2a91c307_51 e check_294b2a91c307_51.second) :=
  found_iff check_294b2a91c307_51 e
example : tests check_294b2a91c307_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十八条（节选）　违反本条例规定，擅自改变或者不执行历史文化名城、名镇和历史文化保护区保护规划的，对有关负责人和直接责任人员由其所在单位或者上级主管机关给予行政处分。
机关承办候选逐项核对
-/
def check_2890a8c09f0c_38 : Rule :=
  ⟨"违反本条例规定，擅自改变或者不执行历史文化名城、名镇和历史文化保护区保护规划的，对有关负责人和直接责任人员", "其所在单位", "上级主管机关", "给予行政处分"⟩
theorem rule_2890a8c09f0c_38 (e : Evidence) :
    review check_2890a8c09f0c_38 e = .found ↔ (e check_2890a8c09f0c_38).applicable = .yes ∧
      (documented check_2890a8c09f0c_38 e check_2890a8c09f0c_38.first ∨ documented check_2890a8c09f0c_38 e check_2890a8c09f0c_38.second) :=
  found_iff check_2890a8c09f0c_38 e
example : tests check_2890a8c09f0c_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十一条（节选）　地方各级人民代表大会代表的活动、培训等经费应当由本级人民代表大会常务委员会或者乡级人民代表大会主席团编制年度预算，
机关承办候选逐项核对
-/
def check_082aca1a2496_31 : Rule :=
  ⟨"地方各级人民代表大会代表的活动、培训等经费应当", "本级人民代表大会常务委员会", "乡级人民代表大会主席团", "编制年度预算"⟩
theorem rule_082aca1a2496_31 (e : Evidence) :
    review check_082aca1a2496_31 e = .found ↔ (e check_082aca1a2496_31).applicable = .yes ∧
      (documented check_082aca1a2496_31 e check_082aca1a2496_31.first ∨ documented check_082aca1a2496_31 e check_082aca1a2496_31.second) :=
  found_iff check_082aca1a2496_31 e
example : tests check_082aca1a2496_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十六条（节选）　违反本办法第九条规定，学校聘任未取得教师资格的人员任教的，由教育行政部门或者有关部门责令改正；
机关承办候选逐项核对
-/
def check_59e9445b233c_36 : Rule :=
  ⟨"违反本办法第九条规定，学校聘任未取得教师资格的人员任教的，", "教育行政部门", "有关部门", "责令改正"⟩
theorem rule_59e9445b233c_36 (e : Evidence) :
    review check_59e9445b233c_36 e = .found ↔ (e check_59e9445b233c_36).applicable = .yes ∧
      (documented check_59e9445b233c_36 e check_59e9445b233c_36.first ∨ documented check_59e9445b233c_36 e check_59e9445b233c_36.second) :=
  found_iff check_59e9445b233c_36 e
example : tests check_59e9445b233c_36 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十九条（节选）　违反本办法第二十二条、第二十三条、第二十四条、第三十一条规定的，由上级人民政府或者上级有关部门责令限期改正；
机关承办候选逐项核对
-/
def check_59e9445b233c_39 : Rule :=
  ⟨"违反本办法第二十二条、第二十三条、第二十四条、第三十一条规定的，", "上级人民政府", "上级有关部门", "责令限期改正"⟩
theorem rule_59e9445b233c_39 (e : Evidence) :
    review check_59e9445b233c_39 e = .found ↔ (e check_59e9445b233c_39).applicable = .yes ∧
      (documented check_59e9445b233c_39 e check_59e9445b233c_39.first ∨ documented check_59e9445b233c_39 e check_59e9445b233c_39.second) :=
  found_iff check_59e9445b233c_39 e
example : tests check_59e9445b233c_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十八条（节选）　各级行政机关不履行各自职责的，由同级人民政府或者其上级主管部门给予通报批评并限期改正；
机关承办候选逐项核对
-/
def check_bad29c58b597_38 : Rule :=
  ⟨"各级行政机关不履行各自职责的，", "同级人民政府", "其上级主管部门", "给予通报批评并限期改正"⟩
theorem rule_bad29c58b597_38 (e : Evidence) :
    review check_bad29c58b597_38 e = .found ↔ (e check_bad29c58b597_38).applicable = .yes ∧
      (documented check_bad29c58b597_38 e check_bad29c58b597_38.first ∨ documented check_bad29c58b597_38 e check_bad29c58b597_38.second) :=
  found_iff check_bad29c58b597_38 e
example : tests check_bad29c58b597_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
