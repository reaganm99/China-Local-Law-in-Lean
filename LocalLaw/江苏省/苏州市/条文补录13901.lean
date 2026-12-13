import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第四条（节选）　各不设区的市、市辖区人民政府负责所属苏州园林的保护和管理，业务上受市园林主管部门指导。
指定主体实际经办的核对
-/
def check_86ca08137400_4 : Rule :=
  ⟨"各不设区的市、市辖区人民政府", "各不设区的市、市辖区人民政府", "负责所属苏州园林的保护和管理，业务上受市园林主管部门指导", .routine⟩
theorem rule_86ca08137400_4 (e : Evidence) :
    completed check_86ca08137400_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_86ca08137400_4.scope = .yes ∧
    e.identity check_86ca08137400_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86ca08137400_4.office check_86ca08137400_4.task = .yes ∧
    e.recorded check_86ca08137400_4.office check_86ca08137400_4.task = .yes ∧ routeCheck check_86ca08137400_4.route e = .yes :=
  completed_iff check_86ca08137400_4 e
example : tests check_86ca08137400_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第四条（节选）　学校依法负有对学生进行安全教育、管理和保护的责任。
指定主体实际经办的核对
-/
def check_a34320c337fa_4 : Rule :=
  ⟨"学校", "学校", "依法负有对学生进行安全教育、管理和保护的责任", .routine⟩
theorem rule_a34320c337fa_4 (e : Evidence) :
    completed check_a34320c337fa_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a34320c337fa_4.scope = .yes ∧
    e.identity check_a34320c337fa_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a34320c337fa_4.office check_a34320c337fa_4.task = .yes ∧
    e.recorded check_a34320c337fa_4.office check_a34320c337fa_4.task = .yes ∧ routeCheck check_a34320c337fa_4.route e = .yes :=
  completed_iff check_a34320c337fa_4 e
example : tests check_a34320c337fa_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第十条（节选）　人力资源和社会保障、文化广电和旅游、体育等部门按照职责，负责所属学校的心理健康教育工作。
指定主体实际经办的核对
-/
def check_fc0418839e1d_10 : Rule :=
  ⟨"人力资源和社会保障、文化广电和旅游、体育等部门", "人力资源和社会保障、文化广电和旅游、体育等部门", "按照职责，负责所属学校的心理健康教育工作", .routine⟩
theorem rule_fc0418839e1d_10 (e : Evidence) :
    completed check_fc0418839e1d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc0418839e1d_10.scope = .yes ∧
    e.identity check_fc0418839e1d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc0418839e1d_10.office check_fc0418839e1d_10.task = .yes ∧
    e.recorded check_fc0418839e1d_10.office check_fc0418839e1d_10.task = .yes ∧ routeCheck check_fc0418839e1d_10.route e = .yes :=
  completed_iff check_fc0418839e1d_10 e
example : tests check_fc0418839e1d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十七条（节选）　市、县级市（区）人民政府与人民法院建立企业破产处置协调联动机制，运用破产审判管理系统，统筹推进企业破产过程中的税务协调、信息共享、财产处置、信用修复、职工安置、融资支持和风险防范等工作，及时协调解决企业破产过程中的有关问题。
指定主体实际经办的核对
-/
def check_2395f509a9ed_57 : Rule :=
  ⟨"市、县级市（区）人民政府与人民法院", "市、县级市（区）人民政府与人民法院", "建立企业破产处置协调联动机制，运用破产审判管理系统，统筹推进企业破产过程中的税务协调、信息共享、财产处置、信用修复、职工安置、融资支持和风险防范等工作，及时协调解决企业破产过程中的有关问题", .routine⟩
theorem rule_2395f509a9ed_57 (e : Evidence) :
    completed check_2395f509a9ed_57 e = true ↔ e.sameMatter = true ∧ e.conditions check_2395f509a9ed_57.scope = .yes ∧
    e.identity check_2395f509a9ed_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2395f509a9ed_57.office check_2395f509a9ed_57.task = .yes ∧
    e.recorded check_2395f509a9ed_57.office check_2395f509a9ed_57.task = .yes ∧ routeCheck check_2395f509a9ed_57.route e = .yes :=
  completed_iff check_2395f509a9ed_57 e
example : tests check_2395f509a9ed_57 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第五条（节选）　市城乡规划主管部门负责组织编制古城墙保护规划，将其纳入苏州历史文化名城保护规划，并对规划实施情况进行监督检查。
指定主体实际经办的核对
-/
def check_1c723a84d3c9_5 : Rule :=
  ⟨"市城乡规划主管部门", "市城乡规划主管部门", "负责组织编制古城墙保护规划，将其纳入苏州历史文化名城保护规划，并对规划实施情况进行监督检查", .routine⟩
theorem rule_1c723a84d3c9_5 (e : Evidence) :
    completed check_1c723a84d3c9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c723a84d3c9_5.scope = .yes ∧
    e.identity check_1c723a84d3c9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c723a84d3c9_5.office check_1c723a84d3c9_5.task = .yes ∧
    e.recorded check_1c723a84d3c9_5.office check_1c723a84d3c9_5.task = .yes ∧ routeCheck check_1c723a84d3c9_5.route e = .yes :=
  completed_iff check_1c723a84d3c9_5 e
example : tests check_1c723a84d3c9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第十四条（节选）　网约车经营者线下服务管理具体规定由市交通运输部门另行制定。
指定主体实际经办的核对
-/
def check_b777bb285ffe_14 : Rule :=
  ⟨"网约车经营者线下服务管理具体规定由", "市交通运输部门", "另行制定", .routine⟩
theorem rule_b777bb285ffe_14 (e : Evidence) :
    completed check_b777bb285ffe_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_b777bb285ffe_14.scope = .yes ∧
    e.identity check_b777bb285ffe_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b777bb285ffe_14.office check_b777bb285ffe_14.task = .yes ∧
    e.recorded check_b777bb285ffe_14.office check_b777bb285ffe_14.task = .yes ∧ routeCheck check_b777bb285ffe_14.route e = .yes :=
  completed_iff check_b777bb285ffe_14 e
example : tests check_b777bb285ffe_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第二十六条（节选）　鼓励自然人、法人和非法人组织为开展慈善活动提供场地支持、费用减免和其他便利。
指定主体实际经办的核对
-/
def check_e5161a844eab_26 : Rule :=
  ⟨"鼓励自然人、法人和非法人", "鼓励自然人、法人和非法人", "组织为开展慈善活动提供场地支持、费用减免和其他便利", .routine⟩
theorem rule_e5161a844eab_26 (e : Evidence) :
    completed check_e5161a844eab_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5161a844eab_26.scope = .yes ∧
    e.identity check_e5161a844eab_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5161a844eab_26.office check_e5161a844eab_26.task = .yes ∧
    e.recorded check_e5161a844eab_26.office check_e5161a844eab_26.task = .yes ∧ routeCheck check_e5161a844eab_26.route e = .yes :=
  completed_iff check_e5161a844eab_26 e
example : tests check_e5161a844eab_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六条（节选）　自然人、法人和非法人组织依法享有数据资源持有、数据加工使用、数据产品经营等权益，获取与其数据价值投入和贡献相匹配的合法收益。
指定主体实际经办的核对
-/
def check_d4fabcc0b2f3_6 : Rule :=
  ⟨"自然人、法人和非法人", "自然人、法人和非法人", "组织依法享有数据资源持有、数据加工使用、数据产品经营等权益，获取与其数据价值投入和贡献相匹配的合法收益", .routine⟩
theorem rule_d4fabcc0b2f3_6 (e : Evidence) :
    completed check_d4fabcc0b2f3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4fabcc0b2f3_6.scope = .yes ∧
    e.identity check_d4fabcc0b2f3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4fabcc0b2f3_6.office check_d4fabcc0b2f3_6.task = .yes ∧
    e.recorded check_d4fabcc0b2f3_6.office check_d4fabcc0b2f3_6.task = .yes ∧ routeCheck check_d4fabcc0b2f3_6.route e = .yes :=
  completed_iff check_d4fabcc0b2f3_6 e
example : tests check_d4fabcc0b2f3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三十条（节选）　市、县级市（区）人民政府统一负责旅游安全工作，建立健全旅游安全工作责任制。
指定主体实际经办的核对
-/
def check_9154d71e5356_30 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "统一负责旅游安全工作，建立健全旅游安全工作责任制", .routine⟩
theorem rule_9154d71e5356_30 (e : Evidence) :
    completed check_9154d71e5356_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_9154d71e5356_30.scope = .yes ∧
    e.identity check_9154d71e5356_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9154d71e5356_30.office check_9154d71e5356_30.task = .yes ∧
    e.recorded check_9154d71e5356_30.office check_9154d71e5356_30.task = .yes ∧ routeCheck check_9154d71e5356_30.route e = .yes :=
  completed_iff check_9154d71e5356_30 e
example : tests check_9154d71e5356_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第十二条（节选）　县级市（区）人民政府根据湿地面积总量管控目标，通过地形改造、水系疏通等生态修复方式形成湿地后备资源，保持湿地面积稳定，提升湿地生态功能。
指定主体实际经办的核对
-/
def check_e1a12cb1528a_12 : Rule :=
  ⟨"县级市（区）人民政府", "县级市（区）人民政府", "根据湿地面积总量管控目标，通过地形改造、水系疏通等生态修复方式形成湿地后备资源，保持湿地面积稳定，提升湿地生态功能", .routine⟩
theorem rule_e1a12cb1528a_12 (e : Evidence) :
    completed check_e1a12cb1528a_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_e1a12cb1528a_12.scope = .yes ∧
    e.identity check_e1a12cb1528a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e1a12cb1528a_12.office check_e1a12cb1528a_12.task = .yes ∧
    e.recorded check_e1a12cb1528a_12.office check_e1a12cb1528a_12.task = .yes ∧ routeCheck check_e1a12cb1528a_12.route e = .yes :=
  completed_iff check_e1a12cb1528a_12 e
example : tests check_e1a12cb1528a_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第五条（节选）　市、县级市（区）人民政府设立道路交通管理委员会，协调道路交通管理方面的重大事项。
指定主体实际经办的核对
-/
def check_8c99fac24514_5 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "设立道路交通管理委员会，协调道路交通管理方面的重大事项", .routine⟩
theorem rule_8c99fac24514_5 (e : Evidence) :
    completed check_8c99fac24514_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c99fac24514_5.scope = .yes ∧
    e.identity check_8c99fac24514_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c99fac24514_5.office check_8c99fac24514_5.task = .yes ∧
    e.recorded check_8c99fac24514_5.office check_8c99fac24514_5.task = .yes ∧ routeCheck check_8c99fac24514_5.route e = .yes :=
  completed_iff check_8c99fac24514_5 e
example : tests check_8c99fac24514_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
