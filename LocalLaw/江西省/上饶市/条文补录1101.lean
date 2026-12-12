import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当完善老旧住宅小区配套基础设施和公共服务设施，加快老旧住宅小区整治改造。
并列两项任务
-/
def check_59faf37ad97a_54 : Rule := ⟨"市、县（市、区）人民政府", "完善老旧住宅小区配套基础设施和公共服务设施", "加快老旧住宅小区整治改造", []⟩
theorem rule_59faf37ad97a_54 (x : Record) :
    review check_59faf37ad97a_54 x = .missing ↔ gap check_59faf37ad97a_54 x :=
  missing_iff check_59faf37ad97a_54 x
example : tests check_59faf37ad97a_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第七十四条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当建立物业管理信用体系，加强行业诚信管理。
并列两项任务
-/
def check_59faf37ad97a_74 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设主管部门", "建立物业管理信用体系", "加强行业诚信管理", []⟩
theorem rule_59faf37ad97a_74 (x : Record) :
    review check_59faf37ad97a_74 x = .missing ↔ gap check_59faf37ad97a_74 x :=
  missing_iff check_59faf37ad97a_74 x
example : tests check_59faf37ad97a_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第十四条（节选）　市、县（市、区）人民政府体育主管部门应当加强对公共体育设施管理单位的培训，提高其管理和服务水平。
并列两项任务
-/
def check_1d4c3836d242_14 : Rule := ⟨"市、县（市、区）人民政府体育主管部门", "加强对公共体育设施管理单位的培训", "提高其管理和服务水平", []⟩
theorem rule_1d4c3836d242_14 (x : Record) :
    review check_1d4c3836d242_14 x = .missing ↔ gap check_1d4c3836d242_14 x :=
  missing_iff check_1d4c3836d242_14 x
example : tests check_1d4c3836d242_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第二十二条（节选）　市、县（市、区）人民政府文化主管部门应当推动弋阳腔文化培育开发，促进弋阳腔与旅游、文化创意等产业融合发展。
并列两项任务
-/
def check_40f0c8934f18_22 : Rule := ⟨"市、县（市、区）人民政府文化主管部门", "推动弋阳腔文化培育开发", "促进弋阳腔与旅游、文化创意等产业融合发展", []⟩
theorem rule_40f0c8934f18_22 (x : Record) :
    review check_40f0c8934f18_22 x = .missing ↔ gap check_40f0c8934f18_22 x :=
  missing_iff check_40f0c8934f18_22 x
example : tests check_40f0c8934f18_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十五条（节选）　教育主管部门应当指导、监督学校建立健全校车安全管理制度，落实校车安全管理责任。
并列两项任务
-/
def check_5d7f81370d13_15 : Rule := ⟨"教育主管部门", "指导、监督学校建立健全校车安全管理制度", "落实校车安全管理责任", []⟩
theorem rule_5d7f81370d13_15 (x : Record) :
    review check_5d7f81370d13_15 x = .missing ↔ gap check_5d7f81370d13_15 x :=
  missing_iff check_5d7f81370d13_15 x
example : tests check_5d7f81370d13_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十八条（节选）　外卖配送、快递企业应当加强从业人员道路交通安全教育和管理，强化车辆日常安全检查和维护，配备反光骑行服等必要的防护设施设备。
并列三项任务
-/
def check_5d7f81370d13_18 : Rule := ⟨"外卖配送、快递企业", "加强从业人员道路交通安全教育和管理", "强化车辆日常安全检查和维护", ["配备反光骑行服等必要的防护设施设备"]⟩
theorem rule_5d7f81370d13_18 (x : Record) :
    review check_5d7f81370d13_18 x = .missing ↔ gap check_5d7f81370d13_18 x :=
  missing_iff check_5d7f81370d13_18 x
example : tests check_5d7f81370d13_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当组织自然资源、公安机关交通管理、住房和城乡建设、交通运输、城市管理、公路等部门和机构定期研究道路交通安全和道路交通秩序状况，制定道路交通拥堵处置方案、治理措施并组织实施。
并列两项任务
-/
def check_5d7f81370d13_44 : Rule := ⟨"市、县（市、区）人民政府", "组织自然资源、公安机关交通管理、住房和城乡建设、交通运输、城市管理、公路等部门和机构定期研究道路交通安全和道路交通秩序状况", "制定道路交通拥堵处置方案、治理措施并组织实施", []⟩
theorem rule_5d7f81370d13_44 (x : Record) :
    review check_5d7f81370d13_44 x = .missing ↔ gap check_5d7f81370d13_44 x :=
  missing_iff check_5d7f81370d13_44 x
example : tests check_5d7f81370d13_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
