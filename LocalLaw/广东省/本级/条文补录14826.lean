import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第四条（节选）　县级以上农业机械化主管部门主管本行政区域的农业机械管理工作。
机构身份与职责记录
-/
def check_4180d4cc159d_4 : Rule :=
  ⟨"县级以上农业机械化主管部门", "本行政区域的农业机械管理工作", .responsible⟩
theorem rule_4180d4cc159d_4 (e : Evidence) :
    review check_4180d4cc159d_4 e = finding check_4180d4cc159d_4.role true ↔ e.sameCase = true ∧
    e.identity check_4180d4cc159d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4180d4cc159d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4180d4cc159d_4.office check_4180d4cc159d_4.remit = .yes :=
  seen_iff check_4180d4cc159d_4 e
example : tests check_4180d4cc159d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十一条（节选）　选举委员会应当及时公布选举信息。
机构身份与应办事项记录
-/
def check_de57a38d7235_11 : Rule :=
  ⟨"选举委员会", "及时公布选举信息", .duty⟩
theorem rule_de57a38d7235_11 (e : Evidence) :
    review check_de57a38d7235_11 e = finding check_de57a38d7235_11.role true ↔ e.sameCase = true ∧
    e.identity check_de57a38d7235_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_de57a38d7235_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_de57a38d7235_11.office check_de57a38d7235_11.remit = .yes :=
  seen_iff check_de57a38d7235_11 e
example : tests check_de57a38d7235_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四条（节选）　县级以上人民政府负责市场监督管理的部门是登记机关。
机构身份与职责记录
-/
def check_9722add26f57_4 : Rule :=
  ⟨"县级以上人民政府", "市场监督管理的部门是登记机关", .responsible⟩
theorem rule_9722add26f57_4 (e : Evidence) :
    review check_9722add26f57_4 e = finding check_9722add26f57_4.role true ↔ e.sameCase = true ∧
    e.identity check_9722add26f57_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9722add26f57_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9722add26f57_4.office check_9722add26f57_4.remit = .yes :=
  seen_iff check_9722add26f57_4 e
example : tests check_9722add26f57_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十七条（节选）　公司、合伙企业、个人独资企业应当指定人员或者机构负责法律文件接收、内部文件保管、商事登记、年度报告及其他信息公示等工作。
机构身份与应办事项记录
-/
def check_9722add26f57_27 : Rule :=
  ⟨"公司、合伙企业、个人独资企业", "指定人员或者机构负责法律文件接收、内部文件保管、商事登记、年度报告及其他信息公示等工作", .duty⟩
theorem rule_9722add26f57_27 (e : Evidence) :
    review check_9722add26f57_27 e = finding check_9722add26f57_27.role true ↔ e.sameCase = true ∧
    e.identity check_9722add26f57_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9722add26f57_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9722add26f57_27.office check_9722add26f57_27.remit = .yes :=
  seen_iff check_9722add26f57_27 e
example : tests check_9722add26f57_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十五条（节选）　登记机关应当开放商事主体名称数据库，建立名称申请系统，公开名称规则。
机构身份与应办事项记录
-/
def check_9722add26f57_35 : Rule :=
  ⟨"登记机关", "开放商事主体名称数据库，建立名称申请系统，公开名称规则", .duty⟩
theorem rule_9722add26f57_35 (e : Evidence) :
    review check_9722add26f57_35 e = finding check_9722add26f57_35.role true ↔ e.sameCase = true ∧
    e.identity check_9722add26f57_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9722add26f57_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9722add26f57_35.office check_9722add26f57_35.remit = .yes :=
  seen_iff check_9722add26f57_35 e
example : tests check_9722add26f57_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十三条（节选）　登记机关、许可部门和其他相关监管部门应当统一在商事主体信用信息公示系统，公示商事主体登记、许可和监督管理信息，实现本行政区域内商事主体信息的互联共享。
机构身份与应办事项记录
-/
def check_9722add26f57_53 : Rule :=
  ⟨"登记机关、许可部门和其他相关监管部门", "统一在商事主体信用信息公示系统，公示商事主体登记、许可和监督管理信息，实现本行政区域内商事主体信息的互联共享", .duty⟩
theorem rule_9722add26f57_53 (e : Evidence) :
    review check_9722add26f57_53 e = finding check_9722add26f57_53.role true ↔ e.sameCase = true ∧
    e.identity check_9722add26f57_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9722add26f57_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9722add26f57_53.office check_9722add26f57_53.remit = .yes :=
  seen_iff check_9722add26f57_53 e
example : tests check_9722add26f57_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十八条（节选）　各级人民政府应当设立专项奖励，奖励有突出贡献的教师。
机构身份与应办事项记录
-/
def check_af53c6979373_18 : Rule :=
  ⟨"各级人民政府", "设立专项奖励，奖励有突出贡献的教师", .duty⟩
theorem rule_af53c6979373_18 (e : Evidence) :
    review check_af53c6979373_18 e = finding check_af53c6979373_18.role true ↔ e.sameCase = true ∧
    e.identity check_af53c6979373_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af53c6979373_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af53c6979373_18.office check_af53c6979373_18.remit = .yes :=
  seen_iff check_af53c6979373_18 e
example : tests check_af53c6979373_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门负责本行政区域内水产品进入批发、零售市场或者生产加工企业后的质量安全监督管理工作。
机构身份与职责记录
-/
def check_60ca16bfb4cf_4 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "本行政区域内水产品进入批发、零售市场或者生产加工企业后的质量安全监督管理工作", .responsible⟩
theorem rule_60ca16bfb4cf_4 (e : Evidence) :
    review check_60ca16bfb4cf_4 e = finding check_60ca16bfb4cf_4.role true ↔ e.sameCase = true ∧
    e.identity check_60ca16bfb4cf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60ca16bfb4cf_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60ca16bfb4cf_4.office check_60ca16bfb4cf_4.remit = .yes :=
  seen_iff check_60ca16bfb4cf_4 e
example : tests check_60ca16bfb4cf_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十九条（节选）　省人民政府农业农村行政主管部门、市场监督管理部门应当建立健全与其他省、自治区、直辖市有关部门的合作机制，加强信息交流和共享，依法开展水产品质量安全监管和执法合作。
机构身份与应办事项记录
-/
def check_60ca16bfb4cf_39 : Rule :=
  ⟨"省人民政府农业农村行政主管部门、市场监督管理部门", "建立健全与其他省、自治区、直辖市有关部门的合作机制，加强信息交流和共享，依法开展水产品质量安全监管和执法合作", .duty⟩
theorem rule_60ca16bfb4cf_39 (e : Evidence) :
    review check_60ca16bfb4cf_39 e = finding check_60ca16bfb4cf_39.role true ↔ e.sameCase = true ∧
    e.identity check_60ca16bfb4cf_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60ca16bfb4cf_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60ca16bfb4cf_39.office check_60ca16bfb4cf_39.remit = .yes :=
  seen_iff check_60ca16bfb4cf_39 e
example : tests check_60ca16bfb4cf_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三条（节选）　县级以上水行政主管部门负责本行政区域内水利工程的统一管理工作和本条例的组织实施。
机构身份与职责记录
-/
def check_986893156eb5_3 : Rule :=
  ⟨"县级以上水行政主管部门", "本行政区域内水利工程的统一管理工作和本条例的组织实施", .responsible⟩
theorem rule_986893156eb5_3 (e : Evidence) :
    review check_986893156eb5_3 e = finding check_986893156eb5_3.role true ↔ e.sameCase = true ∧
    e.identity check_986893156eb5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_986893156eb5_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_986893156eb5_3.office check_986893156eb5_3.remit = .yes :=
  seen_iff check_986893156eb5_3 e
example : tests check_986893156eb5_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第九条（节选）　县级以上人民政府应当按照全省统一、资源整合、互联互通的原则，建立和完善流动人口综合服务管理信息系统和人口信息数据库，加强政府职能部门之间、地区之间的信息共享，为推进社会保险、住房公积金等转移接续制度，实现基本公共服务常住人口全覆盖提供信息支持，为流动人口办理有关事项和获取公共服务提供便利。
机构身份与应办事项记录
-/
def check_a6d1dc385501_9 : Rule :=
  ⟨"县级以上人民政府", "按照全省统一、资源整合、互联互通的原则，建立和完善流动人口综合服务管理信息系统和人口信息数据库，加强政府职能部门之间、地区之间的信息共享，为推进社会保险、住房公积金等转移接续制度，实现基本公共服务常住人口全覆盖提供信息支持，为流动人口办理有关事项和获取公共服务提供便利", .duty⟩
theorem rule_a6d1dc385501_9 (e : Evidence) :
    review check_a6d1dc385501_9 e = finding check_a6d1dc385501_9.role true ↔ e.sameCase = true ∧
    e.identity check_a6d1dc385501_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6d1dc385501_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6d1dc385501_9.office check_a6d1dc385501_9.remit = .yes :=
  seen_iff check_a6d1dc385501_9 e
example : tests check_a6d1dc385501_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第六条（节选）　县级以上人民政府渔业行政主管部门主管本行政区域内的渔业工作，组织实施本条例。
机构身份与职责记录
-/
def check_47305c5ca850_6 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "本行政区域内的渔业工作，组织实施本条例", .responsible⟩
theorem rule_47305c5ca850_6 (e : Evidence) :
    review check_47305c5ca850_6 e = finding check_47305c5ca850_6.role true ↔ e.sameCase = true ∧
    e.identity check_47305c5ca850_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47305c5ca850_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47305c5ca850_6.office check_47305c5ca850_6.remit = .yes :=
  seen_iff check_47305c5ca850_6 e
example : tests check_47305c5ca850_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第五十二条（节选）　省、地级以上市人民政府社会信用主管部门应当有序扩大公共信用信息对社会的开放，优化信用服务行业的发展环境。
机构身份与应办事项记录
-/
def check_f33edbcd2fa9_52 : Rule :=
  ⟨"省、地级以上市人民政府社会信用主管部门", "有序扩大公共信用信息对社会的开放，优化信用服务行业的发展环境", .duty⟩
theorem rule_f33edbcd2fa9_52 (e : Evidence) :
    review check_f33edbcd2fa9_52 e = finding check_f33edbcd2fa9_52.role true ↔ e.sameCase = true ∧
    e.identity check_f33edbcd2fa9_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f33edbcd2fa9_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f33edbcd2fa9_52.office check_f33edbcd2fa9_52.remit = .yes :=
  seen_iff check_f33edbcd2fa9_52 e
example : tests check_f33edbcd2fa9_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第三十条（节选）　财政、农业农村、审计等有关部门应当依法对政策性农业保险的承保、查勘、核损、理赔等环节和保费补贴资金的取得、使用等进行监督。
机构身份与应办事项记录
-/
def check_2602c837660d_30 : Rule :=
  ⟨"财政、农业农村、审计等有关部门", "依法对政策性农业保险的承保、查勘、核损、理赔等环节和保费补贴资金的取得、使用等进行监督", .duty⟩
theorem rule_2602c837660d_30 (e : Evidence) :
    review check_2602c837660d_30 e = finding check_2602c837660d_30.role true ↔ e.sameCase = true ∧
    e.identity check_2602c837660d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2602c837660d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2602c837660d_30.office check_2602c837660d_30.remit = .yes :=
  seen_iff check_2602c837660d_30 e
example : tests check_2602c837660d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十条（节选）　上课期间宣布停课的学校或者上班时间宣布停工、停产的用人单位应当为寄宿、在岗以及因天气原因滞留学校、单位的学生、工作人员提供安全避难场所或者措施。
机构身份与应办事项记录
-/
def check_86217c80e785_40 : Rule :=
  ⟨"上课期间宣布停课的学校或者上班时间宣布停工、停产的用人单位", "为寄宿、在岗以及因天气原因滞留学校、单位的学生、工作人员提供安全避难场所或者措施", .duty⟩
theorem rule_86217c80e785_40 (e : Evidence) :
    review check_86217c80e785_40 e = finding check_86217c80e785_40.role true ↔ e.sameCase = true ∧
    e.identity check_86217c80e785_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86217c80e785_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86217c80e785_40.office check_86217c80e785_40.remit = .yes :=
  seen_iff check_86217c80e785_40 e
example : tests check_86217c80e785_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
