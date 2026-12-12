import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第十四条（节选）　代表建议、批评和意见由自治区人民代表大会常务委员会或者常务委员会代表工作委员会依法交由有关机关、组织研究办理并负责答复。
机关承办候选逐项核对
-/
def check_9fc243516b90_14 : Rule :=
  ⟨"代表建议、批评和意见", "自治区人民代表大会常务委员会", "常务委员会代表工作委员会", "依法交由有关机关、组织研究办理并负责答复"⟩
theorem rule_9fc243516b90_14 (e : Evidence) :
    review check_9fc243516b90_14 e = .found ↔ (e check_9fc243516b90_14).applicable = .yes ∧
      (documented check_9fc243516b90_14 e check_9fc243516b90_14.first ∨ documented check_9fc243516b90_14 e check_9fc243516b90_14.second) :=
  found_iff check_9fc243516b90_14 e
example : tests check_9fc243516b90_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第十三条（节选）　立法规划和立法计划在执行中需要调整的，由有关机关或者部门提出报告，
机关承办候选逐项核对
-/
def check_da16ed88b4cb_13 : Rule :=
  ⟨"立法规划和立法计划在执行中需要调整的，", "有关机关", "部门", "提出报告"⟩
theorem rule_da16ed88b4cb_13 (e : Evidence) :
    review check_da16ed88b4cb_13 e = .found ↔ (e check_da16ed88b4cb_13).applicable = .yes ∧
      (documented check_da16ed88b4cb_13 e check_da16ed88b4cb_13.first ∨ documented check_da16ed88b4cb_13 e check_da16ed88b4cb_13.second) :=
  found_iff check_da16ed88b4cb_13 e
example : tests check_da16ed88b4cb_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十二条（节选）　自治区人民代表大会常务委员会组成人员、自治区人民代表大会专门委员会成员的代表职务被原选举单位罢免的，其自治区人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者自治区人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_f3c0ede61e6b_52 : Rule :=
  ⟨"自治区人民代表大会常务委员会组成人员、自治区人民代表大会专门委员会成员的代表职务被原选举单位罢免的，其自治区人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "自治区人民代表大会常务委员会", "予以公告"⟩
theorem rule_f3c0ede61e6b_52 (e : Evidence) :
    review check_f3c0ede61e6b_52 e = .found ↔ (e check_f3c0ede61e6b_52).applicable = .yes ∧
      (documented check_f3c0ede61e6b_52 e check_f3c0ede61e6b_52.first ∨ documented check_f3c0ede61e6b_52 e check_f3c0ede61e6b_52.second) :=
  found_iff check_f3c0ede61e6b_52 e
example : tests check_f3c0ede61e6b_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第十一条（节选）　公路与城市道路的划分，以城市发展规划区域或者城市市区扩大后的实际范围为界限，由交通运输主管部门或者城市道路行政主管部门提出申请，
机关承办候选逐项核对
-/
def check_4efbf2d4673e_11 : Rule :=
  ⟨"公路与城市道路的划分，以城市发展规划区域或者城市市区扩大后的实际范围为界限，", "交通运输主管部门", "城市道路行政主管部门", "提出申请"⟩
theorem rule_4efbf2d4673e_11 (e : Evidence) :
    review check_4efbf2d4673e_11 e = .found ↔ (e check_4efbf2d4673e_11).applicable = .yes ∧
      (documented check_4efbf2d4673e_11 e check_4efbf2d4673e_11.first ∨ documented check_4efbf2d4673e_11 e check_4efbf2d4673e_11.second) :=
  found_iff check_4efbf2d4673e_11 e
example : tests check_4efbf2d4673e_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二条（节选）　常务委员会执法检查工作由本级人民代表大会有关专门委员会或者常务委员会有关工作机构具体组织实施。
机关承办候选逐项核对
-/
def check_1c0ce60d7837_2 : Rule :=
  ⟨"常务委员会执法检查工作", "本级人民代表大会有关专门委员会", "常务委员会有关工作机构具体组织", "实施"⟩
theorem rule_1c0ce60d7837_2 (e : Evidence) :
    review check_1c0ce60d7837_2 e = .found ↔ (e check_1c0ce60d7837_2).applicable = .yes ∧
      (documented check_1c0ce60d7837_2 e check_1c0ce60d7837_2.first ∨ documented check_1c0ce60d7837_2 e check_1c0ce60d7837_2.second) :=
  found_iff check_1c0ce60d7837_2 e
example : tests check_1c0ce60d7837_2 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十条（节选）　本细则第十八条、第十九条所规定的少数民族代表名额的比例，由设区的市人民代表大会常务委员会或者自治区人民代表大会常务委员会盟工作委员会审定，
机关承办候选逐项核对
-/
def check_7af522fa468a_20 : Rule :=
  ⟨"本细则第十八条、第十九条所规定的少数民族代表名额的比例，", "设区的市人民代表大会常务委员会", "自治区人民代表大会常务委员会盟工作委员会", "审定"⟩
theorem rule_7af522fa468a_20 (e : Evidence) :
    review check_7af522fa468a_20 e = .found ↔ (e check_7af522fa468a_20).applicable = .yes ∧
      (documented check_7af522fa468a_20 e check_7af522fa468a_20.first ∨ documented check_7af522fa468a_20 e check_7af522fa468a_20.second) :=
  found_iff check_7af522fa468a_20 e
example : tests check_7af522fa468a_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十八条（节选）　当选代表名单由选举委员会或者人民代表大会主席团予以公布。
机关承办候选逐项核对
-/
def check_7af522fa468a_48 : Rule :=
  ⟨"当选代表名单", "选举委员会", "人民代表大会主席团", "予以公布"⟩
theorem rule_7af522fa468a_48 (e : Evidence) :
    review check_7af522fa468a_48 e = .found ↔ (e check_7af522fa468a_48).applicable = .yes ∧
      (documented check_7af522fa468a_48 e check_7af522fa468a_48.first ∨ documented check_7af522fa468a_48 e check_7af522fa468a_48.second) :=
  found_iff check_7af522fa468a_48 e
example : tests check_7af522fa468a_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二十四条（节选）　农业投入品生产者、销售者和使用者应当对包装废弃物进行集中收集、资源化利用，无法利用的交由专门的机构或者组织进行无害化处置。
机关承办候选逐项核对
-/
def check_36263f3e8730_24 : Rule :=
  ⟨"农业投入品生产者、销售者和使用者应当对包装废弃物进行集中收集、资源化利用，无法利用的交", "专门的机构", "组织", "进行无害化处置"⟩
theorem rule_36263f3e8730_24 (e : Evidence) :
    review check_36263f3e8730_24 e = .found ↔ (e check_36263f3e8730_24).applicable = .yes ∧
      (documented check_36263f3e8730_24 e check_36263f3e8730_24.first ∨ documented check_36263f3e8730_24 e check_36263f3e8730_24.second) :=
  found_iff check_36263f3e8730_24 e
example : tests check_36263f3e8730_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一百零八条（节选）　违反本条例规定，校外培训机构存在违规办学、价格欺诈、虚假宣传、未按规定收取培训费用等行为的，由教育行政部门或者市场监督管理部门责令整改；
机关承办候选逐项核对
-/
def check_b3f9693070ff_108 : Rule :=
  ⟨"违反本条例规定，校外培训机构存在违规办学、价格欺诈、虚假宣传、未按规定收取培训费用等行为的，", "教育行政部门", "市场监督管理部门", "责令整改"⟩
theorem rule_b3f9693070ff_108 (e : Evidence) :
    review check_b3f9693070ff_108 e = .found ↔ (e check_b3f9693070ff_108).applicable = .yes ∧
      (documented check_b3f9693070ff_108 e check_b3f9693070ff_108.first ∨ documented check_b3f9693070ff_108 e check_b3f9693070ff_108.second) :=
  found_iff check_b3f9693070ff_108 e
example : tests check_b3f9693070ff_108 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十二条（节选）　人民代表大会常务委员会组成人员、专门委员会成员的本级人民代表大会代表资格被原选区罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_b0bcb7d13d80_42 : Rule :=
  ⟨"人民代表大会常务委员会组成人员、专门委员会成员的本级人民代表大会代表资格被原选区罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_b0bcb7d13d80_42 (e : Evidence) :
    review check_b0bcb7d13d80_42 e = .found ↔ (e check_b0bcb7d13d80_42).applicable = .yes ∧
      (documented check_b0bcb7d13d80_42 e check_b0bcb7d13d80_42.first ∨ documented check_b0bcb7d13d80_42 e check_b0bcb7d13d80_42.second) :=
  found_iff check_b0bcb7d13d80_42 e
example : tests check_b0bcb7d13d80_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第三十条（节选）　林业和草原主管部门违反本条例规定，越权核发林木种子生产经营许可证的，越权部分无效，并对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管部门依法给予行政处分。
机关承办候选逐项核对
-/
def check_740fc5c5dd7d_30 : Rule :=
  ⟨"林业和草原主管部门违反本条例规定，越权核发林木种子生产经营许可证的，越权部分无效，并对直接负责的主管人员和其他直接责任人员，", "其所在单位", "上级主管部门", "依法给予行政处分"⟩
theorem rule_740fc5c5dd7d_30 (e : Evidence) :
    review check_740fc5c5dd7d_30 e = .found ↔ (e check_740fc5c5dd7d_30).applicable = .yes ∧
      (documented check_740fc5c5dd7d_30 e check_740fc5c5dd7d_30.first ∨ documented check_740fc5c5dd7d_30 e check_740fc5c5dd7d_30.second) :=
  found_iff check_740fc5c5dd7d_30 e
example : tests check_740fc5c5dd7d_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第三十一条（节选）　凡违反统计法律、法规，弄虚作假骗取优惠待遇或者骗取荣誉称号及奖金的，由旗县级以上人民政府统计机关提请有关部门或者单位予以撤销和追回。
机关承办候选逐项核对
-/
def check_1ff5b670963e_31 : Rule :=
  ⟨"凡违反统计法律、法规，弄虚作假骗取优惠待遇或者骗取荣誉称号及奖金的，", "旗县级以上人民政府统计机关提请有关部门", "单位", "予以撤销和追回"⟩
theorem rule_1ff5b670963e_31 (e : Evidence) :
    review check_1ff5b670963e_31 e = .found ↔ (e check_1ff5b670963e_31).applicable = .yes ∧
      (documented check_1ff5b670963e_31 e check_1ff5b670963e_31.first ∨ documented check_1ff5b670963e_31 e check_1ff5b670963e_31.second) :=
  found_iff check_1ff5b670963e_31 e
example : tests check_1ff5b670963e_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第十四条（节选）　苏木、乡、民族乡、镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由本级人民代表大会主席团交本级人民政府或者有关部门办理并负责答复。
机关承办候选逐项核对
-/
def check_5f6b287f57d4_14 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，", "本级人民代表大会主席团交本级人民政府", "有关部门", "办理并负责答复"⟩
theorem rule_5f6b287f57d4_14 (e : Evidence) :
    review check_5f6b287f57d4_14 e = .found ↔ (e check_5f6b287f57d4_14).applicable = .yes ∧
      (documented check_5f6b287f57d4_14 e check_5f6b287f57d4_14.first ∨ documented check_5f6b287f57d4_14 e check_5f6b287f57d4_14.second) :=
  found_iff check_5f6b287f57d4_14 e
example : tests check_5f6b287f57d4_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第六十三条（节选）　违反本条例规定，超过草原行政主管部门核定的载畜量的，由苏木乡镇人民政府或者街道办事处责令限期改正；
机关承办候选逐项核对
-/
def check_0a9b6a3c3d84_63 : Rule :=
  ⟨"违反本条例规定，超过草原行政主管部门核定的载畜量的，", "苏木乡镇人民政府", "街道办事处", "责令限期改正"⟩
theorem rule_0a9b6a3c3d84_63 (e : Evidence) :
    review check_0a9b6a3c3d84_63 e = .found ↔ (e check_0a9b6a3c3d84_63).applicable = .yes ∧
      (documented check_0a9b6a3c3d84_63 e check_0a9b6a3c3d84_63.first ∨ documented check_0a9b6a3c3d84_63 e check_0a9b6a3c3d84_63.second) :=
  found_iff check_0a9b6a3c3d84_63 e
example : tests check_0a9b6a3c3d84_63 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第三十六条（节选）　违反本条例第十七条规定，超过核定适宜载畜量放牧的，由苏木乡镇人民政府或者街道办事处责令限期改正；
机关承办候选逐项核对
-/
def check_f8399a4da9b8_36 : Rule :=
  ⟨"违反本条例第十七条规定，超过核定适宜载畜量放牧的，", "苏木乡镇人民政府", "街道办事处", "责令限期改正"⟩
theorem rule_f8399a4da9b8_36 (e : Evidence) :
    review check_f8399a4da9b8_36 e = .found ↔ (e check_f8399a4da9b8_36).applicable = .yes ∧
      (documented check_f8399a4da9b8_36 e check_f8399a4da9b8_36.first ∨ documented check_f8399a4da9b8_36 e check_f8399a4da9b8_36.second) :=
  found_iff check_f8399a4da9b8_36 e
example : tests check_f8399a4da9b8_36 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第五条（节选）　旗县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作由同级地震工作主管部门或者机构承担。
机关承办候选逐项核对
-/
def check_92768b507d8b_5 : Rule :=
  ⟨"旗县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，日常工作", "同级地震工作主管部门", "机构", "承担"⟩
theorem rule_92768b507d8b_5 (e : Evidence) :
    review check_92768b507d8b_5 e = .found ↔ (e check_92768b507d8b_5).applicable = .yes ∧
      (documented check_92768b507d8b_5 e check_92768b507d8b_5.first ∨ documented check_92768b507d8b_5 e check_92768b507d8b_5.second) :=
  found_iff check_92768b507d8b_5 e
example : tests check_92768b507d8b_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
