import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十三条（节选）　上级人民政府自然资源主管部门会同有关部门组织对下级国土空间规划中各类管控边界、约束性指标等管控要求的落实情况进行监督检查。
会同机构与办理环节
-/
def check_9f8569187095_63 : Rule :=
  ⟨"上级人民政府自然资源主管部门", "有关部门", "组织对下级国土空间规划中各类管控边界、约束性指标等管控要求的落实情况进行监督检查", false⟩
theorem rule_9f8569187095_63 (e : Evidence) :
    review check_9f8569187095_63 e = .matched ↔ confirmed check_9f8569187095_63 e :=
  matched_iff check_9f8569187095_63 e
example : tests check_9f8569187095_63 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第七条（节选）　省人民政府生态环境主管部门会同自然资源、住房城乡建设、农业农村、水行政、卫生健康、林业等部门建立土壤环境信息共享机制，
会同机构与办理环节
-/
def check_f81f171ae96c_7 : Rule :=
  ⟨"省人民政府生态环境主管部门", "自然资源、住房城乡建设、农业农村、水行政、卫生健康、林业等部门", "建立土壤环境信息共享机制", false⟩
theorem rule_f81f171ae96c_7 (e : Evidence) :
    review check_f81f171ae96c_7 e = .matched ↔ confirmed check_f81f171ae96c_7 e :=
  matched_iff check_f81f171ae96c_7 e
example : tests check_f81f171ae96c_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十八条（节选）　城市规划区内水工程管理和保护范围，由水行政主管部门会同规划、城建、国土等部门划定，
会同机构与办理环节
-/
def check_8c4a1da34f05_18 : Rule :=
  ⟨"城市规划区内水工程管理和保护范围，由水行政主管部门", "规划、城建、国土等部门", "划定", false⟩
theorem rule_8c4a1da34f05_18 (e : Evidence) :
    review check_8c4a1da34f05_18 e = .matched ↔ confirmed check_8c4a1da34f05_18 e :=
  matched_iff check_8c4a1da34f05_18 e
example : tests check_8c4a1da34f05_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第九条（节选）　设区的市和县级人民政府交通运输行政主管部门会同有关部门对货运源头单位进行监督管理。
会同机构与办理环节
-/
def check_63873c4e4175_9 : Rule :=
  ⟨"设区的市和县级人民政府交通运输行政主管部门", "有关部门", "对货运源头单位进行监督管理", false⟩
theorem rule_63873c4e4175_9 (e : Evidence) :
    review check_63873c4e4175_9 e = .matched ↔ confirmed check_63873c4e4175_9 e :=
  matched_iff check_63873c4e4175_9 e
example : tests check_63873c4e4175_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第八条（节选）　具体保护名录由省人民政府水行政主管部门会同有关部门拟定，
会同机构与办理环节
-/
def check_859254ef0180_8 : Rule :=
  ⟨"具体保护名录由省人民政府水行政主管部门", "有关部门", "拟定", false⟩
theorem rule_859254ef0180_8 (e : Evidence) :
    review check_859254ef0180_8 e = .matched ↔ confirmed check_859254ef0180_8 e :=
  matched_iff check_859254ef0180_8 e
example : tests check_859254ef0180_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
