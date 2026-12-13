import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第八条（节选）　县级以上人民政府教育督导机构在本级人民政府领导下，负责对本级人民政府有关部门、下级人民政府以及实施义务教育的学校执行义务教育法律法规情况、教师队伍建设情况、素质教育情况、义务教育经费保障和使用情况、教育教学质量以及义务教育均衡发展状况等进行督导，督导报告向社会公布。
分句明示机构与承办事项
-/
def check_2df52d3c7884_8 : Rule :=
  ⟨"县级以上人民政府教育督导机构在本级人民政府", "领导下，负责对本级人民政府有关部门、下级人民政府以及实施义务教育的学校执行义务教育法律法规情况、教师队伍建设情况、素质教育情况、义务教育经费保障和使用情况、教育教学质量以及义务教育均衡发展状况等进行督导，督导报告向社会公布", .responsible⟩
theorem rule_2df52d3c7884_8 (e : Evidence) :
    review check_2df52d3c7884_8 e = finding check_2df52d3c7884_8.role true ↔ e.sameCase = true ∧
    e.identity check_2df52d3c7884_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2df52d3c7884_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2df52d3c7884_8.office check_2df52d3c7884_8.remit = .yes :=
  seen_iff check_2df52d3c7884_8 e
example : tests check_2df52d3c7884_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十五条（节选）　县级以上人民政府根据教职工编制标准、工资标准、学校建设标准、学生人均公用经费标准以及家庭经济困难学生资助、学校安全保卫等所需开支，按照一般性经费按月、专项经费按进度的原则及时足额拨付义务教育经费，确保学校教育教学活动的正常开展。
分句明示机构与承办事项
-/
def check_2df52d3c7884_55 : Rule :=
  ⟨"县级以上人民政府", "根据教职工编制标准、工资标准、学校建设标准、学生人均公用经费标准以及家庭经济困难学生资助、学校安全保卫等所需开支，按照一般性经费按月、专项经费按进度的原则及时足额拨付义务教育经费，确保学校教育教学活动的正常开展", .responsible⟩
theorem rule_2df52d3c7884_55 (e : Evidence) :
    review check_2df52d3c7884_55 e = finding check_2df52d3c7884_55.role true ↔ e.sameCase = true ∧
    e.identity check_2df52d3c7884_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2df52d3c7884_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2df52d3c7884_55.office check_2df52d3c7884_55.remit = .yes :=
  seen_iff check_2df52d3c7884_55 e
example : tests check_2df52d3c7884_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十八条（节选）　代表资格审查委员会依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向人民代表大会主席团报告。
分句明示机构与承办事项
-/
def check_7056a9596333_28 : Rule :=
  ⟨"代表资格审查委员会", "依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向人民代表大会主席团报告", .responsible⟩
theorem rule_7056a9596333_28 (e : Evidence) :
    review check_7056a9596333_28 e = finding check_7056a9596333_28.role true ↔ e.sameCase = true ∧
    e.identity check_7056a9596333_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7056a9596333_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7056a9596333_28.office check_7056a9596333_28.remit = .yes :=
  seen_iff check_7056a9596333_28 e
example : tests check_7056a9596333_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第四十四条（节选）　出版行业的行业协会按照其章程，在社会团体登记管理机关和出版行政部门的指导下开展活动，对会员实行自律管理。
分句明示机构与承办事项
-/
def check_246ea1019564_44 : Rule :=
  ⟨"出版行业的行业协会", "按照其章程，在社会团体登记管理机关和出版行政部门的指导下开展活动，对会员实行自律管理", .responsible⟩
theorem rule_246ea1019564_44 (e : Evidence) :
    review check_246ea1019564_44 e = finding check_246ea1019564_44.role true ↔ e.sameCase = true ∧
    e.identity check_246ea1019564_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_246ea1019564_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_246ea1019564_44.office check_246ea1019564_44.remit = .yes :=
  seen_iff check_246ea1019564_44 e
example : tests check_246ea1019564_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第四条（节选）　省人民政府住房城乡建设部门统筹、协调全省城市更新工作，研究制定城市更新政策、指导规范等，指导和监督设区的市、县（市、区）做好城市体检、城市更新工作。
分句明示机构与承办事项
-/
def check_17ff11528cde_4 : Rule :=
  ⟨"省人民政府住房城乡建设部门", "统筹、协调全省城市更新工作，研究制定城市更新政策、指导规范等，指导和监督设区的市、县（市、区）做好城市体检、城市更新工作", .responsible⟩
theorem rule_17ff11528cde_4 (e : Evidence) :
    review check_17ff11528cde_4 e = finding check_17ff11528cde_4.role true ↔ e.sameCase = true ∧
    e.identity check_17ff11528cde_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_17ff11528cde_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_17ff11528cde_4.office check_17ff11528cde_4.remit = .yes :=
  seen_iff check_17ff11528cde_4 e
example : tests check_17ff11528cde_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第四条（节选）　村民委员会协助乡、民族乡、镇的人民政府开展工作。
分句明示机构与承办事项
-/
def check_a76189e16ff2_4 : Rule :=
  ⟨"村民委员会", "协助乡、民族乡、镇的人民政府开展工作", .responsible⟩
theorem rule_a76189e16ff2_4 (e : Evidence) :
    review check_a76189e16ff2_4 e = finding check_a76189e16ff2_4.role true ↔ e.sameCase = true ∧
    e.identity check_a76189e16ff2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a76189e16ff2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a76189e16ff2_4.office check_a76189e16ff2_4.remit = .yes :=
  seen_iff check_a76189e16ff2_4 e
example : tests check_a76189e16ff2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十七条（节选）　省煤矿安全监察机构负责煤矿设备、材料、仪器仪表的安全监察管理工作。
分句明示机构与承办事项
-/
def check_837e4969f6ce_17 : Rule :=
  ⟨"省煤矿安全监察机构", "负责煤矿设备、材料、仪器仪表的安全监察管理工作", .responsible⟩
theorem rule_837e4969f6ce_17 (e : Evidence) :
    review check_837e4969f6ce_17 e = finding check_837e4969f6ce_17.role true ↔ e.sameCase = true ∧
    e.identity check_837e4969f6ce_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_837e4969f6ce_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_837e4969f6ce_17.office check_837e4969f6ce_17.remit = .yes :=
  seen_iff check_837e4969f6ce_17 e
example : tests check_837e4969f6ce_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第二十条（节选）　妇女联合会承担家庭教育议事协调机构的日常工作。
分句明示机构与承办事项
-/
def check_54b4d3be4eb1_20 : Rule :=
  ⟨"妇女联合会", "承担家庭教育议事协调机构的日常工作", .responsible⟩
theorem rule_54b4d3be4eb1_20 (e : Evidence) :
    review check_54b4d3be4eb1_20 e = finding check_54b4d3be4eb1_20.role true ↔ e.sameCase = true ∧
    e.identity check_54b4d3be4eb1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b4d3be4eb1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b4d3be4eb1_20.office check_54b4d3be4eb1_20.remit = .yes :=
  seen_iff check_54b4d3be4eb1_20 e
example : tests check_54b4d3be4eb1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四条（节选）　用人单位依法享有自主用人的权利，依法保障劳动者的合法权益。
分句明示机构与承办事项
-/
def check_57e3d3b5b0ff_4 : Rule :=
  ⟨"用人单位", "依法享有自主用人的权利，依法保障劳动者的合法权益", .responsible⟩
theorem rule_57e3d3b5b0ff_4 (e : Evidence) :
    review check_57e3d3b5b0ff_4 e = finding check_57e3d3b5b0ff_4.role true ↔ e.sameCase = true ∧
    e.identity check_57e3d3b5b0ff_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57e3d3b5b0ff_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57e3d3b5b0ff_4.office check_57e3d3b5b0ff_4.remit = .yes :=
  seen_iff check_57e3d3b5b0ff_4 e
example : tests check_57e3d3b5b0ff_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第七条（节选）　市场监督管理部门依法对食用林产品、中药材进入批发、零售市场或者加工企业后和非食用林产品加工经营的质量安全进行监督管理。
分句明示机构与承办事项
-/
def check_cf7acbb8e847_7 : Rule :=
  ⟨"市场监督管理部门", "依法对食用林产品、中药材进入批发、零售市场或者加工企业后和非食用林产品加工经营的质量安全进行监督管理", .responsible⟩
theorem rule_cf7acbb8e847_7 (e : Evidence) :
    review check_cf7acbb8e847_7 e = finding check_cf7acbb8e847_7.role true ↔ e.sameCase = true ∧
    e.identity check_cf7acbb8e847_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cf7acbb8e847_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cf7acbb8e847_7.office check_cf7acbb8e847_7.remit = .yes :=
  seen_iff check_cf7acbb8e847_7 e
example : tests check_cf7acbb8e847_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第六条（节选）　县级以上人民政府林业主管部门负责本行政区域森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_06fceebdb4c2_6 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "负责本行政区域森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_06fceebdb4c2_6 (e : Evidence) :
    review check_06fceebdb4c2_6 e = finding check_06fceebdb4c2_6.role true ↔ e.sameCase = true ∧
    e.identity check_06fceebdb4c2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06fceebdb4c2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06fceebdb4c2_6.office check_06fceebdb4c2_6.remit = .yes :=
  seen_iff check_06fceebdb4c2_6 e
example : tests check_06fceebdb4c2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第四条（节选）　县级以上人民政府渔业主管部门主管本行政区域内的水产种苗工作。
分句明示机构与承办事项
-/
def check_e4d6dc9cb056_4 : Rule :=
  ⟨"县级以上人民政府渔业主管部门", "主管本行政区域内的水产种苗工作", .responsible⟩
theorem rule_e4d6dc9cb056_4 (e : Evidence) :
    review check_e4d6dc9cb056_4 e = finding check_e4d6dc9cb056_4.role true ↔ e.sameCase = true ∧
    e.identity check_e4d6dc9cb056_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4d6dc9cb056_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4d6dc9cb056_4.office check_e4d6dc9cb056_4.remit = .yes :=
  seen_iff check_e4d6dc9cb056_4 e
example : tests check_e4d6dc9cb056_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第九条（节选）　县级以上人民政府价格主管部门的涉案物品价格鉴证机构按照国家规定的权限和范围接受委托单位的委托，从事涉案物品价格鉴证工作。
分句明示机构与承办事项
-/
def check_d005060d1f86_9 : Rule :=
  ⟨"县级以上人民政府价格主管部门的涉案物品价格鉴证机构", "按照国家规定的权限和范围接受委托单位的委托，从事涉案物品价格鉴证工作", .responsible⟩
theorem rule_d005060d1f86_9 (e : Evidence) :
    review check_d005060d1f86_9 e = finding check_d005060d1f86_9.role true ↔ e.sameCase = true ∧
    e.identity check_d005060d1f86_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d005060d1f86_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d005060d1f86_9.office check_d005060d1f86_9.remit = .yes :=
  seen_iff check_d005060d1f86_9 e
example : tests check_d005060d1f86_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第八条（节选）　发展改革、生态环境、住房和城乡建设、农业农村、教育、公安、民政、财政、人力资源和社会保障、交通运输、水行政、商务、文化和旅游、市场监督管理、体育、广播电视、疾病预防控制等有关单位按照各自职责做好爱国卫生工作。
分句明示机构与承办事项
-/
def check_980be898e706_8 : Rule :=
  ⟨"发展改革、生态环境、住房和城乡建设、农业农村、教育、公安、民政、财政、人力资源和社会保障、交通运输、水行政、商务、文化和旅游、市场监督管理、体育、广播电视、疾病预防控制等有关单位", "按照各自职责做好爱国卫生工作", .responsible⟩
theorem rule_980be898e706_8 (e : Evidence) :
    review check_980be898e706_8 e = finding check_980be898e706_8.role true ↔ e.sameCase = true ∧
    e.identity check_980be898e706_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_980be898e706_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_980be898e706_8.office check_980be898e706_8.remit = .yes :=
  seen_iff check_980be898e706_8 e
example : tests check_980be898e706_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责组织鄱阳湖流域种植业、畜禽与水产养殖业总磷污染源头减量等防控工作。
分句明示机构与承办事项
-/
def check_cee3b18c0e6e_6 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "负责组织鄱阳湖流域种植业、畜禽与水产养殖业总磷污染源头减量等防控工作", .responsible⟩
theorem rule_cee3b18c0e6e_6 (e : Evidence) :
    review check_cee3b18c0e6e_6 e = finding check_cee3b18c0e6e_6.role true ↔ e.sameCase = true ∧
    e.identity check_cee3b18c0e6e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cee3b18c0e6e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cee3b18c0e6e_6.office check_cee3b18c0e6e_6.remit = .yes :=
  seen_iff check_cee3b18c0e6e_6 e
example : tests check_cee3b18c0e6e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
