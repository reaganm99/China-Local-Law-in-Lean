import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十二条（节选）　市、区县（自治县）人民政府应当构建政企沟通联系机制，建立健全诉求首接负责、分派、督办、反馈、评价制度，在规定的期限内响应中小企业诉求，解决中小企业生产经营中的困难和问题。
机构身份与应办事项记录
-/
def check_01a011b1d5d0_42 : Rule :=
  ⟨"市、区县（自治县）人民政府", "构建政企沟通联系机制，建立健全诉求首接负责、分派、督办、反馈、评价制度，在规定的期限内响应中小企业诉求，解决中小企业生产经营中的困难和问题", .duty⟩
theorem rule_01a011b1d5d0_42 (e : Evidence) :
    review check_01a011b1d5d0_42 e = finding check_01a011b1d5d0_42.role true ↔ e.sameCase = true ∧
    e.identity check_01a011b1d5d0_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01a011b1d5d0_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01a011b1d5d0_42.office check_01a011b1d5d0_42.remit = .yes :=
  seen_iff check_01a011b1d5d0_42 e
example : tests check_01a011b1d5d0_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第八条（节选）　各级人民政府应当依托乡村优势特色资源，发展县域富民产业，深化农业供给侧结构性改革，坚持实施科技兴农、质量兴农、绿色兴农、品牌强农，促进现代山地特色高效农业高质量发展，带动农民就地就近就业创业增收致富，推进农村一二三产业融合发展，构建完善现代乡村产业体系、生产体系和经营体系。
机构身份与应办事项记录
-/
def check_50f12768379e_8 : Rule :=
  ⟨"各级人民政府", "依托乡村优势特色资源，发展县域富民产业，深化农业供给侧结构性改革，坚持实施科技兴农、质量兴农、绿色兴农、品牌强农，促进现代山地特色高效农业高质量发展，带动农民就地就近就业创业增收致富，推进农村一二三产业融合发展，构建完善现代乡村产业体系、生产体系和经营体系", .duty⟩
theorem rule_50f12768379e_8 (e : Evidence) :
    review check_50f12768379e_8 e = finding check_50f12768379e_8.role true ↔ e.sameCase = true ∧
    e.identity check_50f12768379e_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50f12768379e_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50f12768379e_8.office check_50f12768379e_8.remit = .yes :=
  seen_iff check_50f12768379e_8 e
example : tests check_50f12768379e_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第五条（节选）　市、区县（自治县）供销合作社负责本行政区域内供销合作社的行业管理、政策协调、资产监管、教育培训，加强与成员社的联合合作，推进基层供销合作社建设和发展。
机构身份与职责记录
-/
def check_b6d4c568f101_5 : Rule :=
  ⟨"市、区县（自治县）供销合作社", "本行政区域内供销合作社的行业管理、政策协调、资产监管、教育培训，加强与成员社的联合合作，推进基层供销合作社建设和发展", .responsible⟩
theorem rule_b6d4c568f101_5 (e : Evidence) :
    review check_b6d4c568f101_5 e = finding check_b6d4c568f101_5.role true ↔ e.sameCase = true ∧
    e.identity check_b6d4c568f101_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6d4c568f101_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6d4c568f101_5.office check_b6d4c568f101_5.remit = .yes :=
  seen_iff check_b6d4c568f101_5 e
example : tests check_b6d4c568f101_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十七条（节选）　市人民政府应当将科技创新工作融入国家“一带一路”科技创新行动计划，推动政策制度创新，推进“一带一路”科技创新合作区和国际技术转移中心建设，定期举办“一带一路”科技交流大会，打造高层次国际科技创新交流平台品牌。
机构身份与应办事项记录
-/
def check_5d8cb914bc4c_47 : Rule :=
  ⟨"市人民政府", "将科技创新工作融入国家“一带一路”科技创新行动计划，推动政策制度创新，推进“一带一路”科技创新合作区和国际技术转移中心建设，定期举办“一带一路”科技交流大会，打造高层次国际科技创新交流平台品牌", .duty⟩
theorem rule_5d8cb914bc4c_47 (e : Evidence) :
    review check_5d8cb914bc4c_47 e = finding check_5d8cb914bc4c_47.role true ↔ e.sameCase = true ∧
    e.identity check_5d8cb914bc4c_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d8cb914bc4c_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d8cb914bc4c_47.office check_5d8cb914bc4c_47.remit = .yes :=
  seen_iff check_5d8cb914bc4c_47 e
example : tests check_5d8cb914bc4c_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第四条（节选）　市、区县（自治县）人民政府负责统一领导本行政区域内的防震减灾工作，建立健全防震减灾工作体系，将防震减灾工作纳入国民经济和社会发展规划，并将防震减灾工作经费列入财政预算，建立与经济社会发展水平相适应的防震减灾投入增长机制。
机构身份与职责记录
-/
def check_552d0ab6a9d8_4 : Rule :=
  ⟨"市、区县（自治县）人民政府", "统一领导本行政区域内的防震减灾工作，建立健全防震减灾工作体系，将防震减灾工作纳入国民经济和社会发展规划，并将防震减灾工作经费列入财政预算，建立与经济社会发展水平相适应的防震减灾投入增长机制", .responsible⟩
theorem rule_552d0ab6a9d8_4 (e : Evidence) :
    review check_552d0ab6a9d8_4 e = finding check_552d0ab6a9d8_4.role true ↔ e.sameCase = true ∧
    e.identity check_552d0ab6a9d8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_552d0ab6a9d8_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_552d0ab6a9d8_4.office check_552d0ab6a9d8_4.remit = .yes :=
  seen_iff check_552d0ab6a9d8_4 e
example : tests check_552d0ab6a9d8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第六条（节选）　市、区县（自治县）人民政府负责领导和推进集体协商和集体合同工作。
机构身份与职责记录
-/
def check_eb6d09f35f2d_6 : Rule :=
  ⟨"市、区县（自治县）人民政府", "领导和推进集体协商和集体合同工作", .responsible⟩
theorem rule_eb6d09f35f2d_6 (e : Evidence) :
    review check_eb6d09f35f2d_6 e = finding check_eb6d09f35f2d_6.role true ↔ e.sameCase = true ∧
    e.identity check_eb6d09f35f2d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eb6d09f35f2d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eb6d09f35f2d_6.office check_eb6d09f35f2d_6.remit = .yes :=
  seen_iff check_eb6d09f35f2d_6 e
example : tests check_eb6d09f35f2d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
