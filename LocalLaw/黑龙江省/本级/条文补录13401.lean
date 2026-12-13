import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十条（节选）　省人民代表大会会议应当运用现代信息技术，推进会议文件资料电子化，必要时采用网络视频等方式为代表履职提供便利和服务。
机构身份与应办事项记录
-/
def check_812790524f39_30 : Rule :=
  ⟨"省人民代表大会会议", "运用现代信息技术，推进会议文件资料电子化，必要时采用网络视频等方式为代表履职提供便利和服务", .duty⟩
theorem rule_812790524f39_30 (e : Evidence) :
    review check_812790524f39_30 e = finding check_812790524f39_30.role true ↔ e.sameCase = true ∧
    e.identity check_812790524f39_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_812790524f39_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_812790524f39_30.office check_812790524f39_30.remit = .yes :=
  seen_iff check_812790524f39_30 e
example : tests check_812790524f39_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第四条（节选）　县级以上人民政府及其有关部门负责监督检查本条例的执行。
机构身份与职责记录
-/
def check_6093593b1cdf_4 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "监督检查本条例的执行", .responsible⟩
theorem rule_6093593b1cdf_4 (e : Evidence) :
    review check_6093593b1cdf_4 e = finding check_6093593b1cdf_4.role true ↔ e.sameCase = true ∧
    e.identity check_6093593b1cdf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6093593b1cdf_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6093593b1cdf_4.office check_6093593b1cdf_4.remit = .yes :=
  seen_iff check_6093593b1cdf_4 e
example : tests check_6093593b1cdf_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第五十七条（节选）　县级以上人民政府应当定期组织对促进中小企业发展工作情况进行监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为，及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
机构身份与应办事项记录
-/
def check_579466a734db_57 : Rule :=
  ⟨"县级以上人民政府", "定期组织对促进中小企业发展工作情况进行监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为，及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分", .duty⟩
theorem rule_579466a734db_57 (e : Evidence) :
    review check_579466a734db_57 e = finding check_579466a734db_57.role true ↔ e.sameCase = true ∧
    e.identity check_579466a734db_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_579466a734db_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_579466a734db_57.office check_579466a734db_57.remit = .yes :=
  seen_iff check_579466a734db_57 e
example : tests check_579466a734db_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第五十八条（节选）　县级以上人民政府有关部门应当在各自职责范围内，对违反《中华人民共和国中小企业促进法》和本条例规定，侵犯中小企业合法权益的行为进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分。
机构身份与应办事项记录
-/
def check_579466a734db_58 : Rule :=
  ⟨"县级以上人民政府有关部门", "在各自职责范围内，对违反《中华人民共和国中小企业促进法》和本条例规定，侵犯中小企业合法权益的行为进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分", .duty⟩
theorem rule_579466a734db_58 (e : Evidence) :
    review check_579466a734db_58 e = finding check_579466a734db_58.role true ↔ e.sameCase = true ∧
    e.identity check_579466a734db_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_579466a734db_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_579466a734db_58.office check_579466a734db_58.remit = .yes :=
  seen_iff check_579466a734db_58 e
example : tests check_579466a734db_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第四条（节选）　农村集体经济组织应当依法经营，诚实守信，节约资源，保护生态环境，承担社会责任，接受有关部门的监督和管理。
机构身份与应办事项记录
-/
def check_dfdb2f762c2a_4 : Rule :=
  ⟨"农村集体经济组织", "依法经营，诚实守信，节约资源，保护生态环境，承担社会责任，接受有关部门的监督和管理", .duty⟩
theorem rule_dfdb2f762c2a_4 (e : Evidence) :
    review check_dfdb2f762c2a_4 e = finding check_dfdb2f762c2a_4.role true ↔ e.sameCase = true ∧
    e.identity check_dfdb2f762c2a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dfdb2f762c2a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dfdb2f762c2a_4.office check_dfdb2f762c2a_4.remit = .yes :=
  seen_iff check_dfdb2f762c2a_4 e
example : tests check_dfdb2f762c2a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第六十四条（节选）　县级以上人民政府及有关部门应当按照有关规定因地制宜推进智慧城市建设，推动城市公共基础设施数字化转型、智能升级、融合创新，以及城市治理、民生服务、生态宜居、产业发展等智能化创新应用，构建城市数据资源体系，加快推进城市运行“一网统管”，加强城市信息模型、数字孪生等新技术运用，提升城市治理科学化、精细化、智能化水平。
机构身份与应办事项记录
-/
def check_40d861e5aaf1_64 : Rule :=
  ⟨"县级以上人民政府及有关部门", "按照有关规定因地制宜推进智慧城市建设，推动城市公共基础设施数字化转型、智能升级、融合创新，以及城市治理、民生服务、生态宜居、产业发展等智能化创新应用，构建城市数据资源体系，加快推进城市运行“一网统管”，加强城市信息模型、数字孪生等新技术运用，提升城市治理科学化、精细化、智能化水平", .duty⟩
theorem rule_40d861e5aaf1_64 (e : Evidence) :
    review check_40d861e5aaf1_64 e = finding check_40d861e5aaf1_64.role true ↔ e.sameCase = true ∧
    e.identity check_40d861e5aaf1_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_40d861e5aaf1_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_40d861e5aaf1_64.office check_40d861e5aaf1_64.remit = .yes :=
  seen_iff check_40d861e5aaf1_64 e
example : tests check_40d861e5aaf1_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十五条（节选）　有关部门应当为个体工商户将享有的知识产权转移至“个转企”企业名下提供便利服务。
机构身份与应办事项记录
-/
def check_ed5cd00fb3b2_25 : Rule :=
  ⟨"有关部门", "为个体工商户将享有的知识产权转移至“个转企”企业名下提供便利服务", .duty⟩
theorem rule_ed5cd00fb3b2_25 (e : Evidence) :
    review check_ed5cd00fb3b2_25 e = finding check_ed5cd00fb3b2_25.role true ↔ e.sameCase = true ∧
    e.identity check_ed5cd00fb3b2_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed5cd00fb3b2_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed5cd00fb3b2_25.office check_ed5cd00fb3b2_25.remit = .yes :=
  seen_iff check_ed5cd00fb3b2_25 e
example : tests check_ed5cd00fb3b2_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十九条（节选）　工业和信息化部门应当完善创新型中小企业、专精特新中小企业、专精特新“小巨人”企业等优质民营中小企业梯度培育工作机制，建立优质民营中小企业培育库和中小企业特色产业集群梯度培育库，健全扶持政策体系，并按照有关规定给予企业认定奖励、园区培育奖励、用地用房保障等支持，培育专注于细分市场、聚焦主业、创新能力强、成长性好的优质民营中小企业，打造特色产业集群。
机构身份与应办事项记录
-/
def check_ed5cd00fb3b2_29 : Rule :=
  ⟨"工业和信息化部门", "完善创新型中小企业、专精特新中小企业、专精特新“小巨人”企业等优质民营中小企业梯度培育工作机制，建立优质民营中小企业培育库和中小企业特色产业集群梯度培育库，健全扶持政策体系，并按照有关规定给予企业认定奖励、园区培育奖励、用地用房保障等支持，培育专注于细分市场、聚焦主业、创新能力强、成长性好的优质民营中小企业，打造特色产业集群", .duty⟩
theorem rule_ed5cd00fb3b2_29 (e : Evidence) :
    review check_ed5cd00fb3b2_29 e = finding check_ed5cd00fb3b2_29.role true ↔ e.sameCase = true ∧
    e.identity check_ed5cd00fb3b2_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed5cd00fb3b2_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed5cd00fb3b2_29.office check_ed5cd00fb3b2_29.remit = .yes :=
  seen_iff check_ed5cd00fb3b2_29 e
example : tests check_ed5cd00fb3b2_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
