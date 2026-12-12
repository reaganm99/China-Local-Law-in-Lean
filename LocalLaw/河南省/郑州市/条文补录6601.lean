import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第六条（节选）　在农村财务管理工作中取得显着成绩的单位和个人，由人民政府或农业行政管理部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_ca8aee5d1914_6 : Rule :=
  ⟨"在农村财务管理工作中取得显着成绩的单位和个人，", "人民政府", "农业行政管理部门", "给予表彰、奖励"⟩
theorem rule_ca8aee5d1914_6 (e : Evidence) :
    review check_ca8aee5d1914_6 e = .found ↔ (e check_ca8aee5d1914_6).applicable = .yes ∧
      (documented check_ca8aee5d1914_6 e check_ca8aee5d1914_6.first ∨ documented check_ca8aee5d1914_6 e check_ca8aee5d1914_6.second) :=
  found_iff check_ca8aee5d1914_6 e
example : tests check_ca8aee5d1914_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十三条（节选）　按照国家、省规定，应当由上级人民政府或者投资主管部门审批的建设项目，
机关承办候选逐项核对
-/
def check_e6eb2030c465_13 : Rule :=
  ⟨"按照国家、省规定，应当", "上级人民政府", "投资主管部门", "审批的建设项目"⟩
theorem rule_e6eb2030c465_13 (e : Evidence) :
    review check_e6eb2030c465_13 e = .found ↔ (e check_e6eb2030c465_13).applicable = .yes ∧
      (documented check_e6eb2030c465_13 e check_e6eb2030c465_13.first ∨ documented check_e6eb2030c465_13 e check_e6eb2030c465_13.second) :=
  found_iff check_e6eb2030c465_13 e
example : tests check_e6eb2030c465_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第七条（节选）　对在科普工作中做出突出贡献的集体和个人，由各级人民政府或科学技术行政主管部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_0ed205d25778_7 : Rule :=
  ⟨"对在科普工作中做出突出贡献的集体和个人，", "各级人民政府", "科学技术行政主管部门", "给予表彰、奖励"⟩
theorem rule_0ed205d25778_7 (e : Evidence) :
    review check_0ed205d25778_7 e = .found ↔ (e check_0ed205d25778_7).applicable = .yes ∧
      (documented check_0ed205d25778_7 e check_0ed205d25778_7.first ∨ documented check_0ed205d25778_7 e check_0ed205d25778_7.second) :=
  found_iff check_0ed205d25778_7 e
example : tests check_0ed205d25778_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第四十二条（节选）　国家机关工作人员或者科普工作者参加封建迷信、伪科学、反科学活动的，由其所在单位或者上级机关责令改正；
机关承办候选逐项核对
-/
def check_0ed205d25778_42 : Rule :=
  ⟨"国家机关工作人员或者科普工作者参加封建迷信、伪科学、反科学活动的，", "其所在单位", "上级机关", "责令改正"⟩
theorem rule_0ed205d25778_42 (e : Evidence) :
    review check_0ed205d25778_42 e = .found ↔ (e check_0ed205d25778_42).applicable = .yes ∧
      (documented check_0ed205d25778_42 e check_0ed205d25778_42.first ∨ documented check_0ed205d25778_42 e check_0ed205d25778_42.second) :=
  found_iff check_0ed205d25778_42 e
example : tests check_0ed205d25778_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十四条（节选）　违反本条例规定，不履行预防职务犯罪工作职责的单位，由其上级机关或者主管部门责令限期改正；
机关承办候选逐项核对
-/
def check_16219c7d61df_24 : Rule :=
  ⟨"违反本条例规定，不履行预防职务犯罪工作职责的单位，", "其上级机关", "主管部门", "责令限期改正"⟩
theorem rule_16219c7d61df_24 (e : Evidence) :
    review check_16219c7d61df_24 e = .found ↔ (e check_16219c7d61df_24).applicable = .yes ∧
      (documented check_16219c7d61df_24 e check_16219c7d61df_24.first ∨ documented check_16219c7d61df_24 e check_16219c7d61df_24.second) :=
  found_iff check_16219c7d61df_24 e
example : tests check_16219c7d61df_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十六条（节选）　违反本条例规定，不履行预防职务犯罪工作职责的国家工作人员，由单位或者主管部门责令改正；
机关承办候选逐项核对
-/
def check_16219c7d61df_26 : Rule :=
  ⟨"违反本条例规定，不履行预防职务犯罪工作职责的国家工作人员，", "单位", "主管部门", "责令改正"⟩
theorem rule_16219c7d61df_26 (e : Evidence) :
    review check_16219c7d61df_26 e = .found ↔ (e check_16219c7d61df_26).applicable = .yes ∧
      (documented check_16219c7d61df_26 e check_16219c7d61df_26.first ∨ documented check_16219c7d61df_26 e check_16219c7d61df_26.second) :=
  found_iff check_16219c7d61df_26 e
example : tests check_16219c7d61df_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
