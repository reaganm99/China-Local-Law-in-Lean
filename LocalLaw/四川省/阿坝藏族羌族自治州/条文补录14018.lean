import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十六条（节选）　县（市）人民政府应当根据本条例的规定，建立健全协调联动综合整治工作机制，对突出问题开展重点监管、联合执法和专项整治。
机构身份与应办事项记录
-/
def check_14bbec03dc81_16 : Rule :=
  ⟨"县（市）人民政府", "根据本条例的规定，建立健全协调联动综合整治工作机制，对突出问题开展重点监管、联合执法和专项整治", .duty⟩
theorem rule_14bbec03dc81_16 (e : Evidence) :
    review check_14bbec03dc81_16 e = finding check_14bbec03dc81_16.role true ↔ e.sameCase = true ∧
    e.identity check_14bbec03dc81_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14bbec03dc81_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14bbec03dc81_16.office check_14bbec03dc81_16.remit = .yes :=
  seen_iff check_14bbec03dc81_16 e
example : tests check_14bbec03dc81_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第十七条（节选）　县（市）、乡（镇）人民政府应当指导、推动本行政区域内村（居）民委员会、业主委员会、行业协会等在村规民约（居民公约）、业主公约、行业协会章程中纳入促进文明行为的内容。
机构身份与应办事项记录
-/
def check_14bbec03dc81_17 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "指导、推动本行政区域内村（居）民委员会、业主委员会、行业协会等在村规民约（居民公约）、业主公约、行业协会章程中纳入促进文明行为的内容", .duty⟩
theorem rule_14bbec03dc81_17 (e : Evidence) :
    review check_14bbec03dc81_17 e = finding check_14bbec03dc81_17.role true ↔ e.sameCase = true ∧
    e.identity check_14bbec03dc81_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14bbec03dc81_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14bbec03dc81_17.office check_14bbec03dc81_17.remit = .yes :=
  seen_iff check_14bbec03dc81_17 e
example : tests check_14bbec03dc81_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在县（市）人民政府文物行政部门指导下做好辖区内的文物保护工作，明确相应的机构或者人员承担辖区内的文物保护工作，在文物相对集中或者有重要文物的地方聘请文物保护员。
机构身份与应办事项记录
-/
def check_af0ef165764b_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "在县（市）人民政府文物行政部门指导下做好辖区内的文物保护工作，明确相应的机构或者人员承担辖区内的文物保护工作，在文物相对集中或者有重要文物的地方聘请文物保护员", .duty⟩
theorem rule_af0ef165764b_4 (e : Evidence) :
    review check_af0ef165764b_4 e = finding check_af0ef165764b_4.role true ↔ e.sameCase = true ∧
    e.identity check_af0ef165764b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af0ef165764b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af0ef165764b_4.office check_af0ef165764b_4.remit = .yes :=
  seen_iff check_af0ef165764b_4 e
example : tests check_af0ef165764b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第十五条（节选）　公民、法人或者其他组织可以依法向自治州人民政府申请公开相关信息。
机构身份与可选事项记录
-/
def check_af0ef165764b_15 : Rule :=
  ⟨"公民、法人或者其他组织", "依法向自治州人民政府申请公开相关信息", .permission⟩
theorem rule_af0ef165764b_15 (e : Evidence) :
    review check_af0ef165764b_15 e = finding check_af0ef165764b_15.role true ↔ e.sameCase = true ∧
    e.identity check_af0ef165764b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af0ef165764b_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af0ef165764b_15.office check_af0ef165764b_15.remit = .yes :=
  seen_iff check_af0ef165764b_15 e
example : tests check_af0ef165764b_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第二十条（节选）　县（市）文物行政部门应当与不可移动文物的保护管理责任人签订文物保护责任书，明确其对不可移动文物的保护管理责任。
机构身份与应办事项记录
-/
def check_af0ef165764b_20 : Rule :=
  ⟨"县（市）文物行政部门", "与不可移动文物的保护管理责任人签订文物保护责任书，明确其对不可移动文物的保护管理责任", .duty⟩
theorem rule_af0ef165764b_20 (e : Evidence) :
    review check_af0ef165764b_20 e = finding check_af0ef165764b_20.role true ↔ e.sameCase = true ∧
    e.identity check_af0ef165764b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af0ef165764b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af0ef165764b_20.office check_af0ef165764b_20.remit = .yes :=
  seen_iff check_af0ef165764b_20 e
example : tests check_af0ef165764b_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第十二条（节选）　国家公园、风景名胜区、自然保护区等自然保护地的管理机构以及国有林场、国有牧场和国有林保护机构应当配备专职或兼职护林护草员。
机构身份与应办事项记录
-/
def check_16a9b8ecc40f_12 : Rule :=
  ⟨"国家公园、风景名胜区、自然保护区等自然保护地的管理机构以及国有林场、国有牧场和国有林保护机构", "配备专职或兼职护林护草员", .duty⟩
theorem rule_16a9b8ecc40f_12 (e : Evidence) :
    review check_16a9b8ecc40f_12 e = finding check_16a9b8ecc40f_12.role true ↔ e.sameCase = true ∧
    e.identity check_16a9b8ecc40f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16a9b8ecc40f_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16a9b8ecc40f_12.office check_16a9b8ecc40f_12.remit = .yes :=
  seen_iff check_16a9b8ecc40f_12 e
example : tests check_16a9b8ecc40f_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第六条（节选）　工会、共青团、妇联等社会团体应当配合有关部门，组织开展红色资源保护传承工作。
机构身份与应办事项记录
-/
def check_2f393b72f51d_6 : Rule :=
  ⟨"工会、共青团、妇联等社会团体", "配合有关部门，组织开展红色资源保护传承工作", .duty⟩
theorem rule_2f393b72f51d_6 (e : Evidence) :
    review check_2f393b72f51d_6 e = finding check_2f393b72f51d_6.role true ↔ e.sameCase = true ∧
    e.identity check_2f393b72f51d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f393b72f51d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f393b72f51d_6.office check_2f393b72f51d_6.remit = .yes :=
  seen_iff check_2f393b72f51d_6 e
example : tests check_2f393b72f51d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第八条（节选）　有关部门应当通过电话、网络等多种方式受理投诉、举报并依法及时处理。
机构身份与应办事项记录
-/
def check_2f393b72f51d_8 : Rule :=
  ⟨"有关部门", "通过电话、网络等多种方式受理投诉、举报并依法及时处理", .duty⟩
theorem rule_2f393b72f51d_8 (e : Evidence) :
    review check_2f393b72f51d_8 e = finding check_2f393b72f51d_8.role true ↔ e.sameCase = true ∧
    e.identity check_2f393b72f51d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f393b72f51d_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f393b72f51d_8.office check_2f393b72f51d_8.remit = .yes :=
  seen_iff check_2f393b72f51d_8 e
example : tests check_2f393b72f51d_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十八条（节选）　有关部门应当加强对修缮、修复的指导。
机构身份与应办事项记录
-/
def check_2f393b72f51d_28 : Rule :=
  ⟨"有关部门", "加强对修缮、修复的指导", .duty⟩
theorem rule_2f393b72f51d_28 (e : Evidence) :
    review check_2f393b72f51d_28 e = finding check_2f393b72f51d_28.role true ↔ e.sameCase = true ∧
    e.identity check_2f393b72f51d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f393b72f51d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f393b72f51d_28.office check_2f393b72f51d_28.remit = .yes :=
  seen_iff check_2f393b72f51d_28 e
example : tests check_2f393b72f51d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十条（节选）　有关部门应当严格以旧址、史实为基础对展陈和讲解词内容进行审核，确保展陈及讲解内容的准确性、完整性和权威性。
机构身份与应办事项记录
-/
def check_2f393b72f51d_40 : Rule :=
  ⟨"有关部门", "严格以旧址、史实为基础对展陈和讲解词内容进行审核，确保展陈及讲解内容的准确性、完整性和权威性", .duty⟩
theorem rule_2f393b72f51d_40 (e : Evidence) :
    review check_2f393b72f51d_40 e = finding check_2f393b72f51d_40.role true ↔ e.sameCase = true ∧
    e.identity check_2f393b72f51d_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f393b72f51d_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f393b72f51d_40.office check_2f393b72f51d_40.remit = .yes :=
  seen_iff check_2f393b72f51d_40 e
example : tests check_2f393b72f51d_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十一条（节选）　红色资源展览展示单位应当引导社会公众庄严有序开展参观活动。
机构身份与应办事项记录
-/
def check_2f393b72f51d_41 : Rule :=
  ⟨"红色资源展览展示单位", "引导社会公众庄严有序开展参观活动", .duty⟩
theorem rule_2f393b72f51d_41 (e : Evidence) :
    review check_2f393b72f51d_41 e = finding check_2f393b72f51d_41.role true ↔ e.sameCase = true ∧
    e.identity check_2f393b72f51d_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f393b72f51d_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f393b72f51d_41.office check_2f393b72f51d_41.remit = .yes :=
  seen_iff check_2f393b72f51d_41 e
example : tests check_2f393b72f51d_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第四十三条（节选）　新闻出版等部门应当支持红色资源研究成果、红色主题出版物的出版发行和宣传推广。
机构身份与应办事项记录
-/
def check_2f393b72f51d_43 : Rule :=
  ⟨"新闻出版等部门", "支持红色资源研究成果、红色主题出版物的出版发行和宣传推广", .duty⟩
theorem rule_2f393b72f51d_43 (e : Evidence) :
    review check_2f393b72f51d_43 e = finding check_2f393b72f51d_43.role true ↔ e.sameCase = true ∧
    e.identity check_2f393b72f51d_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f393b72f51d_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f393b72f51d_43.office check_2f393b72f51d_43.remit = .yes :=
  seen_iff check_2f393b72f51d_43 e
example : tests check_2f393b72f51d_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
