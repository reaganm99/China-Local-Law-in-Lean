import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第六条（节选）　省、市、县体育行政部门会同有关部门具体组织实施全民健身计划。
会同机构与办理环节
-/
def check_8524f5f043c9_6 : Rule :=
  ⟨"省、市、县体育行政部门", "有关部门", "具体组织实施全民健身计划", false⟩
theorem rule_8524f5f043c9_6 (e : Evidence) :
    review check_8524f5f043c9_6 e = .matched ↔ confirmed check_8524f5f043c9_6 e :=
  matched_iff check_8524f5f043c9_6 e
example : tests check_8524f5f043c9_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十三条（节选）　地名标志的样式、规格由省民政部门会同有关部门制定。
会同机构与办理环节
-/
def check_30a7c90e68c7_23 : Rule :=
  ⟨"地名标志的样式、规格由省民政部门", "有关部门", "制定", false⟩
theorem rule_30a7c90e68c7_23 (e : Evidence) :
    review check_30a7c90e68c7_23 e = .matched ↔ confirmed check_30a7c90e68c7_23 e :=
  matched_iff check_30a7c90e68c7_23 e
example : tests check_30a7c90e68c7_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二十六条（节选）　大伙房水库输水工程水源保护区划定方案由省环境保护行政主管部门会同省水行政、发展改革、国土资源、建设、卫生等部门提出，
会同机构与办理环节
-/
def check_f03923fd2e64_26 : Rule :=
  ⟨"大伙房水库输水工程水源保护区划定方案由省环境保护行政主管部门", "省水行政、发展改革、国土资源、建设、卫生等部门", "提出", false⟩
theorem rule_f03923fd2e64_26 (e : Evidence) :
    review check_f03923fd2e64_26 e = .matched ↔ confirmed check_f03923fd2e64_26 e :=
  matched_iff check_f03923fd2e64_26 e
example : tests check_f03923fd2e64_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第四条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_d70e081f13f4_4 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_d70e081f13f4_4 (e : Evidence) :
    review check_d70e081f13f4_4 e = .matched ↔ confirmed check_d70e081f13f4_4 e :=
  matched_iff check_d70e081f13f4_4 e
example : tests check_d70e081f13f4_4 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十三条（节选）　具体标准由省教育行政部门会同财政部门制定。
会同机构与办理环节
-/
def check_1f943f699e04_13 : Rule :=
  ⟨"具体标准由省教育行政部门", "财政部门", "制定", false⟩
theorem rule_1f943f699e04_13 (e : Evidence) :
    review check_1f943f699e04_13 e = .matched ↔ confirmed check_1f943f699e04_13 e :=
  matched_iff check_1f943f699e04_13 e
example : tests check_1f943f699e04_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十六条（节选）　全省高新技术企业和高新技术产品的认定标准，由省科学技术行政部门会同有关部门制定。
会同机构与办理环节
-/
def check_6624395082bc_26 : Rule :=
  ⟨"全省高新技术企业和高新技术产品的认定标准，由省科学技术行政部门", "有关部门", "制定", false⟩
theorem rule_6624395082bc_26 (e : Evidence) :
    review check_6624395082bc_26 e = .matched ↔ confirmed check_6624395082bc_26 e :=
  matched_iff check_6624395082bc_26 e
example : tests check_6624395082bc_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第十九条（节选）　对于在乡（镇）、村开办的文化经营项目和农村电影放映活动，实行扶持和优惠政策，具体办法由省文化和旅游行政部门会同有关部门制定。
会同机构与办理环节
-/
def check_808fd3eea8c1_19 : Rule :=
  ⟨"对于在乡（镇）、村开办的文化经营项目和农村电影放映活动，实行扶持和优惠政策，具体办法由省文化和旅游行政部门", "有关部门", "制定", false⟩
theorem rule_808fd3eea8c1_19 (e : Evidence) :
    review check_808fd3eea8c1_19 e = .matched ↔ confirmed check_808fd3eea8c1_19 e :=
  matched_iff check_808fd3eea8c1_19 e
example : tests check_808fd3eea8c1_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第九条（节选）　省人民政府生态环境主管部门会同同级有关部门和相关市、县人民政府拟定本省行政区域内跨市江河、湖泊的水功能区划，
会同机构与办理环节
-/
def check_759fe2726129_9 : Rule :=
  ⟨"省人民政府生态环境主管部门", "同级有关部门和相关市、县人民政府", "拟定本省行政区域内跨市江河、湖泊的水功能区划", false⟩
theorem rule_759fe2726129_9 (e : Evidence) :
    review check_759fe2726129_9 e = .matched ↔ confirmed check_759fe2726129_9 e :=
  matched_iff check_759fe2726129_9 e
example : tests check_759fe2726129_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十七条（节选）　省教育、人力资源社会保障行政部门应当会同有关部门、行业组织建立适应职业教育特点的质量评价体系，
会同机构与办理环节
-/
def check_b0b24fbeb586_17 : Rule :=
  ⟨"省教育、人力资源社会保障行政部门应当", "有关部门、行业组织", "建立适应职业教育特点的质量评价体系", false⟩
theorem rule_b0b24fbeb586_17 (e : Evidence) :
    review check_b0b24fbeb586_17 e = .matched ↔ confirmed check_b0b24fbeb586_17 e :=
  matched_iff check_b0b24fbeb586_17 e
example : tests check_b0b24fbeb586_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十九条（节选）　省教育、人力资源社会保障行政部门会同有关部门制定促进职业教育产教融合激励措施，
会同机构与办理环节
-/
def check_b0b24fbeb586_39 : Rule :=
  ⟨"省教育、人力资源社会保障行政部门", "有关部门", "制定促进职业教育产教融合激励措施", false⟩
theorem rule_b0b24fbeb586_39 (e : Evidence) :
    review check_b0b24fbeb586_39 e = .matched ↔ confirmed check_b0b24fbeb586_39 e :=
  matched_iff check_b0b24fbeb586_39 e
example : tests check_b0b24fbeb586_39 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
