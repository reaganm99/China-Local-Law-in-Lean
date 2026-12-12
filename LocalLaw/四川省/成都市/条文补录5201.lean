import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三十八条（节选）　三岔湖涉及水利工程建设、管理、利用、保护等方面事项，按照相关法律、法规规定执行。
两类引用要求核对
-/
def check_fd93cda3a578_38 : Rule :=
  ⟨"三岔湖涉及水利工程建设、管理、利用、保护等方面事项，", "按照相关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_fd93cda3a578_38 (e : Evidence) :
    review check_fd93cda3a578_38 e = .conforms ↔ aligned check_fd93cda3a578_38 e :=
  aligned_iff check_fd93cda3a578_38 e
example : tests check_fd93cda3a578_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十二条（节选）　市人大常委会接受公民对市人大常委会任命的国家机关工作人员的检举、揭发和控告，根据有关法律规定认真处理。
单类引用要求核对
-/
def check_fd803b1c39d5_32 : Rule :=
  ⟨"市人大常委会接受公民对市人大常委会任命的国家机关工作人员的检举、揭发和控告，", "根据有关法律规定", .laws, none, "认真处理"⟩
theorem rule_fd803b1c39d5_32 (e : Evidence) :
    review check_fd803b1c39d5_32 e = .conforms ↔ aligned check_fd803b1c39d5_32 e :=
  aligned_iff check_fd803b1c39d5_32 e
example : tests check_fd803b1c39d5_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_96e70077625b_10 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_96e70077625b_10 (e : Evidence) :
    review check_96e70077625b_10 e = .conforms ↔ aligned check_96e70077625b_10 e :=
  aligned_iff check_96e70077625b_10 e
example : tests check_96e70077625b_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第五条（节选）　市人民代表大会常务委员会按照法律、法规的规定，通过听取和审议市人民政府专项工作报告、开展执法检查等方式，对兴隆湖区域生态保护情况进行监督。
两类引用要求核对
-/
def check_4c9598dcd48e_5 : Rule :=
  ⟨"市人民代表大会常务委员会", "按照法律、法规的规定", .laws, (some .regulations), "通过听取和审议市人民政府专项工作报告、开展执法检查等方式，对兴隆湖区域生态保护情况进行监督"⟩
theorem rule_4c9598dcd48e_5 (e : Evidence) :
    review check_4c9598dcd48e_5 e = .conforms ↔ aligned check_4c9598dcd48e_5 e :=
  aligned_iff check_4c9598dcd48e_5 e
example : tests check_4c9598dcd48e_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第三十八条（节选）　市级历史文化名镇、名村和传统村落保护中，涉及文物、历史建筑、古树名木、红色资源、非物质文化遗产等保护对象的，按照相关法律、法规规定执行。
两类引用要求核对
-/
def check_9df9ff1376d5_38 : Rule :=
  ⟨"市级历史文化名镇、名村和传统村落保护中，涉及文物、历史建筑、古树名木、红色资源、非物质文化遗产等保护对象的，", "按照相关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_9df9ff1376d5_38 (e : Evidence) :
    review check_9df9ff1376d5_38 e = .conforms ↔ aligned check_9df9ff1376d5_38 e :=
  aligned_iff check_9df9ff1376d5_38 e
example : tests check_9df9ff1376d5_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十四条（节选）　在宗教活动场所内，宗教活动场所管理组织可以按照国家有关规定经营销售宗教用品、宗教艺术品和宗教书刊、音像制品。
单类引用要求核对
-/
def check_6703b884312d_14 : Rule :=
  ⟨"在宗教活动场所内，宗教活动场所管理组织可以", "按照国家有关规定", .national, none, "经营销售宗教用品、宗教艺术品和宗教书刊、音像制品"⟩
theorem rule_6703b884312d_14 (e : Evidence) :
    review check_6703b884312d_14 e = .conforms ↔ aligned check_6703b884312d_14 e :=
  aligned_iff check_6703b884312d_14 e
example : tests check_6703b884312d_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十八条（节选）　被列为文物保护单位或者位于风景名胜区内的宗教活动场所，应当按照有关法律、法规的规定，管理、保护文物和保护环境，并接受有关部门的指导、监督。
两类引用要求核对
-/
def check_6703b884312d_18 : Rule :=
  ⟨"被列为文物保护单位或者位于风景名胜区内的宗教活动场所，应当", "按照有关法律、法规的规定", .laws, (some .regulations), "管理、保护文物和保护环境，并接受有关部门的指导、监督"⟩
theorem rule_6703b884312d_18 (e : Evidence) :
    review check_6703b884312d_18 e = .conforms ↔ aligned check_6703b884312d_18 e :=
  aligned_iff check_6703b884312d_18 e
example : tests check_6703b884312d_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十二条（节选）　外国人、侨居国外的中国公民和港、澳、台同胞在本市行政区域内的宗教活动场所进行宗教活动和新闻采访，按照国家有关规定办理。
单类引用要求核对
-/
def check_6703b884312d_22 : Rule :=
  ⟨"外国人、侨居国外的中国公民和港、澳、台同胞在本市行政区域内的宗教活动场所进行宗教活动和新闻采访，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_6703b884312d_22 (e : Evidence) :
    review check_6703b884312d_22 e = .conforms ↔ aligned check_6703b884312d_22 e :=
  aligned_iff check_6703b884312d_22 e
example : tests check_6703b884312d_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十三条（节选）　鼓励和吸引国(境)内外人力资源服务机构按照国家有关规定，在本市设立分支机构或者中外合资(合作)机构，拓展人力资源服务高端项目，带动行业服务整体水平提升。
单类引用要求核对
-/
def check_b038cac912cf_53 : Rule :=
  ⟨"鼓励和吸引国(境)内外人力资源服务机构", "按照国家有关规定", .national, none, "在本市设立分支机构或者中外合资(合作)机构，拓展人力资源服务高端项目，带动行业服务整体水平提升"⟩
theorem rule_b038cac912cf_53 (e : Evidence) :
    review check_b038cac912cf_53 e = .conforms ↔ aligned check_b038cac912cf_53 e :=
  aligned_iff check_b038cac912cf_53 e
example : tests check_b038cac912cf_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十八条（节选）　涉案烟草制品的价格按照国家有关规定认定。
单类引用要求核对
-/
def check_ccabcc784b16_28 : Rule :=
  ⟨"涉案烟草制品的价格", "按照国家有关规定", .national, none, "认定"⟩
theorem rule_ccabcc784b16_28 (e : Evidence) :
    review check_ccabcc784b16_28 e = .conforms ↔ aligned check_ccabcc784b16_28 e :=
  aligned_iff check_ccabcc784b16_28 e
example : tests check_ccabcc784b16_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
