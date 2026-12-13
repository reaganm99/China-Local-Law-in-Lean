import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十四条（节选）　自贸试验区工作领导小组办事机构会同有关部门建立综合评估机制，
会同机构与办理环节
-/
def check_8238a70eabf2_14 : Rule :=
  ⟨"自贸试验区工作领导小组办事机构", "有关部门", "建立综合评估机制", false⟩
theorem rule_8238a70eabf2_14 (e : Evidence) :
    review check_8238a70eabf2_14 e = .matched ↔ confirmed check_8238a70eabf2_14 e :=
  matched_iff check_8238a70eabf2_14 e
example : tests check_8238a70eabf2_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第二十一条（节选）　企业发生停工事件，政府有关部门会同工会及时调查处理，
会同机构与办理环节
-/
def check_f623fb229e98_21 : Rule :=
  ⟨"企业发生停工事件，政府有关部门", "工会", "及时调查处理", false⟩
theorem rule_f623fb229e98_21 (e : Evidence) :
    review check_f623fb229e98_21 e = .matched ↔ confirmed check_f623fb229e98_21 e :=
  matched_iff check_f623fb229e98_21 e
example : tests check_f623fb229e98_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第四十条（节选）　具体办法由省人民政府科学技术行政部门会同有关部门另行制定。
会同机构与办理环节
-/
def check_36b1793e431f_40 : Rule :=
  ⟨"具体办法由省人民政府科学技术行政部门", "有关部门", "另行制定", false⟩
theorem rule_36b1793e431f_40 (e : Evidence) :
    review check_36b1793e431f_40 e = .matched ↔ confirmed check_36b1793e431f_40 e :=
  matched_iff check_36b1793e431f_40 e
example : tests check_36b1793e431f_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十条（节选）　县级以上地方人民政府农业农村、海洋与渔业、林业主管部门应当会同生态环境、自然资源等主管部门制定农产品产地安全监测计划，
会同机构与办理环节
-/
def check_7638779670e2_10 : Rule :=
  ⟨"县级以上地方人民政府农业农村、海洋与渔业、林业主管部门应当", "生态环境、自然资源等主管部门", "制定农产品产地安全监测计划", false⟩
theorem rule_7638779670e2_10 (e : Evidence) :
    review check_7638779670e2_10 e = .matched ↔ confirmed check_7638779670e2_10 e :=
  matched_iff check_7638779670e2_10 e
example : tests check_7638779670e2_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第五十一条（节选）　整改期限届满后，由省人民政府住房和城乡建设主管部门会同文化（文物）主管部门组织专家审核，
会同机构与办理环节
-/
def check_87beb5c038b7_51 : Rule :=
  ⟨"整改期限届满后，由省人民政府住房和城乡建设主管部门", "文化（文物）主管部门", "组织专家审核", false⟩
theorem rule_87beb5c038b7_51 (e : Evidence) :
    review check_87beb5c038b7_51 e = .matched ↔ confirmed check_87beb5c038b7_51 e :=
  matched_iff check_87beb5c038b7_51 e
example : tests check_87beb5c038b7_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十二条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_e6a3cf3b0c02_42 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_e6a3cf3b0c02_42 (e : Evidence) :
    review check_e6a3cf3b0c02_42 e = .matched ↔ confirmed check_e6a3cf3b0c02_42 e :=
  matched_iff check_e6a3cf3b0c02_42 e
example : tests check_e6a3cf3b0c02_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第十九条（节选）　县级以上地方人民政府质量技术监督管理部门会同旅游主管部门组织实施旅游行业的国家标准、行业标准和地方标准。
会同机构与办理环节
-/
def check_50df47bf24e8_19 : Rule :=
  ⟨"县级以上地方人民政府质量技术监督管理部门", "旅游主管部门", "组织实施旅游行业的国家标准、行业标准和地方标准", false⟩
theorem rule_50df47bf24e8_19 (e : Evidence) :
    review check_50df47bf24e8_19 e = .matched ↔ confirmed check_50df47bf24e8_19 e :=
  matched_iff check_50df47bf24e8_19 e
example : tests check_50df47bf24e8_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十二条（节选）　根据年度绩效考评结果实施奖惩，具体奖惩办法由机关效能建设工作机构会同有关部门制定。
会同机构与办理环节
-/
def check_711703063382_22 : Rule :=
  ⟨"根据年度绩效考评结果实施奖惩，具体奖惩办法由机关效能建设工作机构", "有关部门", "制定", false⟩
theorem rule_711703063382_22 (e : Evidence) :
    review check_711703063382_22 e = .matched ↔ confirmed check_711703063382_22 e :=
  matched_iff check_711703063382_22 e
example : tests check_711703063382_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第六条（节选）　县以上气象主管机构会同有关部门制定地方气象事业发展规划，
会同机构与办理环节
-/
def check_3ff2f7382de5_6 : Rule :=
  ⟨"县以上气象主管机构", "有关部门", "制定地方气象事业发展规划", false⟩
theorem rule_3ff2f7382de5_6 (e : Evidence) :
    review check_3ff2f7382de5_6 e = .matched ↔ confirmed check_3ff2f7382de5_6 e :=
  matched_iff check_3ff2f7382de5_6 e
example : tests check_3ff2f7382de5_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十一条（节选）　跨设区的市行政区域的流域水土保持规划，由省人民政府水行政主管部门会同相关设区的市人民政府编制，
会同机构与办理环节
-/
def check_2b2492101078_11 : Rule :=
  ⟨"跨设区的市行政区域的流域水土保持规划，由省人民政府水行政主管部门", "相关设区的市人民政府", "编制", false⟩
theorem rule_2b2492101078_11 (e : Evidence) :
    review check_2b2492101078_11 e = .matched ↔ confirmed check_2b2492101078_11 e :=
  matched_iff check_2b2492101078_11 e
example : tests check_2b2492101078_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第五十五条（节选）　县级以上地方人民政府发展改革、农业农村、粮食和储备主管部门会同自然资源、市场监督管理、统计等有关部门建立健全粮食安全监测预警体系和粮食安全信息发布机制，
会同机构与办理环节
-/
def check_3eec6a90b5bc_55 : Rule :=
  ⟨"县级以上地方人民政府发展改革、农业农村、粮食和储备主管部门", "自然资源、市场监督管理、统计等有关部门", "建立健全粮食安全监测预警体系和粮食安全信息发布机制", false⟩
theorem rule_3eec6a90b5bc_55 (e : Evidence) :
    review check_3eec6a90b5bc_55 e = .matched ↔ confirmed check_3eec6a90b5bc_55 e :=
  matched_iff check_3eec6a90b5bc_55 e
example : tests check_3eec6a90b5bc_55 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十条（节选）　省人民政府财政部门会同自然资源、水行政、生态环境等有关部门制定合理利用社会资金促进闽江、九龙江流域生态系统修复的政策措施。
会同机构与办理环节
-/
def check_c69bb6a47609_40 : Rule :=
  ⟨"省人民政府财政部门", "自然资源、水行政、生态环境等有关部门", "制定合理利用社会资金促进闽江、九龙江流域生态系统修复的政策措施", false⟩
theorem rule_c69bb6a47609_40 (e : Evidence) :
    review check_c69bb6a47609_40 e = .matched ↔ confirmed check_c69bb6a47609_40 e :=
  matched_iff check_c69bb6a47609_40 e
example : tests check_c69bb6a47609_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
