import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第十四条（节选）　非公有制经济组织对各级人民政府及有关行政管理部门制定的与非公有制经济组织权益相关的政策措施，享有知情权和建议权。
指定主体实际经办的核对
-/
def check_00995239f6f3_14 : Rule :=
  ⟨"非公有制经济组织", "非公有制经济组织", "对各级人民政府及有关行政管理部门制定的与非公有制经济组织权益相关的政策措施，享有知情权和建议权", .routine⟩
theorem rule_00995239f6f3_14 (e : Evidence) :
    completed check_00995239f6f3_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_00995239f6f3_14.scope = .yes ∧
    e.identity check_00995239f6f3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_00995239f6f3_14.office check_00995239f6f3_14.task = .yes ∧
    e.recorded check_00995239f6f3_14.office check_00995239f6f3_14.task = .yes ∧ routeCheck check_00995239f6f3_14.route e = .yes :=
  completed_iff check_00995239f6f3_14 e
example : tests check_00995239f6f3_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十四条（节选）　非公有制经济组织依法向金融机构申请贷款，享有与国有企业同等待遇。
指定主体实际经办的核对
-/
def check_00995239f6f3_24 : Rule :=
  ⟨"非公有制经济组织", "非公有制经济组织", "依法向金融机构申请贷款，享有与国有企业同等待遇", .routine⟩
theorem rule_00995239f6f3_24 (e : Evidence) :
    completed check_00995239f6f3_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_00995239f6f3_24.scope = .yes ∧
    e.identity check_00995239f6f3_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_00995239f6f3_24.office check_00995239f6f3_24.task = .yes ∧
    e.recorded check_00995239f6f3_24.office check_00995239f6f3_24.task = .yes ∧ routeCheck check_00995239f6f3_24.route e = .yes :=
  completed_iff check_00995239f6f3_24 e
example : tests check_00995239f6f3_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第十条（节选）　用人单位的生产经营场所与该用人单位注册登记地不同的，由用人单位的生产经营场所所在地的县（区、市）人力资源和社会保障主管部门实施劳动保障监察。
指定主体实际经办的核对
-/
def check_c4e0bfa237bb_10 : Rule :=
  ⟨"用人单位的生产经营场所与该用人单位注册登记地不同的，由", "用人单位的生产经营场所所在地的县（区、市）人力资源和社会保障主管部门", "实施劳动保障监察", .routine⟩
theorem rule_c4e0bfa237bb_10 (e : Evidence) :
    completed check_c4e0bfa237bb_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4e0bfa237bb_10.scope = .yes ∧
    e.identity check_c4e0bfa237bb_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4e0bfa237bb_10.office check_c4e0bfa237bb_10.task = .yes ∧
    e.recorded check_c4e0bfa237bb_10.office check_c4e0bfa237bb_10.task = .yes ∧ routeCheck check_c4e0bfa237bb_10.route e = .yes :=
  completed_iff check_c4e0bfa237bb_10 e
example : tests check_c4e0bfa237bb_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第三条（节选）　市、县（市、区）人民政府对本行政区域声环境质量负责，采取有效措施，改善声环境质量，将噪声污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，制定噪声污染防治措施，噪声污染防治工作经费纳入本级政府预算。
指定主体实际经办的核对
-/
def check_7ce56fcc2d7c_3 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "对本行政区域声环境质量负责，采取有效措施，改善声环境质量，将噪声污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，制定噪声污染防治措施，噪声污染防治工作经费纳入本级政府预算", .routine⟩
theorem rule_7ce56fcc2d7c_3 (e : Evidence) :
    completed check_7ce56fcc2d7c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ce56fcc2d7c_3.scope = .yes ∧
    e.identity check_7ce56fcc2d7c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ce56fcc2d7c_3.office check_7ce56fcc2d7c_3.task = .yes ∧
    e.recorded check_7ce56fcc2d7c_3.office check_7ce56fcc2d7c_3.task = .yes ∧ routeCheck check_7ce56fcc2d7c_3.route e = .yes :=
  completed_iff check_7ce56fcc2d7c_3 e
example : tests check_7ce56fcc2d7c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十五条（节选）　自然资源主管部门对依法审批的建设活动进行监督检查及查处。
指定主体实际经办的核对
-/
def check_1b8f1ea5abd0_35 : Rule :=
  ⟨"自然资源主管部门", "自然资源主管部门", "对依法审批的建设活动进行监督检查及查处", .routine⟩
theorem rule_1b8f1ea5abd0_35 (e : Evidence) :
    completed check_1b8f1ea5abd0_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_1b8f1ea5abd0_35.scope = .yes ∧
    e.identity check_1b8f1ea5abd0_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1b8f1ea5abd0_35.office check_1b8f1ea5abd0_35.task = .yes ∧
    e.recorded check_1b8f1ea5abd0_35.office check_1b8f1ea5abd0_35.task = .yes ∧ routeCheck check_1b8f1ea5abd0_35.route e = .yes :=
  completed_iff check_1b8f1ea5abd0_35 e
example : tests check_1b8f1ea5abd0_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第四条（节选）　县（市）区人民政府统一领导、组织、协调本行政区域内学生校外休息就餐场所的卫生和食品安全管理工作。
指定主体实际经办的核对
-/
def check_d3559e3e08d8_4 : Rule :=
  ⟨"县（市）区人民政府", "县（市）区人民政府", "统一领导、组织、协调本行政区域内学生校外休息就餐场所的卫生和食品安全管理工作", .routine⟩
theorem rule_d3559e3e08d8_4 (e : Evidence) :
    completed check_d3559e3e08d8_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d3559e3e08d8_4.scope = .yes ∧
    e.identity check_d3559e3e08d8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d3559e3e08d8_4.office check_d3559e3e08d8_4.task = .yes ∧
    e.recorded check_d3559e3e08d8_4.office check_d3559e3e08d8_4.task = .yes ∧ routeCheck check_d3559e3e08d8_4.route e = .yes :=
  completed_iff check_d3559e3e08d8_4 e
example : tests check_d3559e3e08d8_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第十二条（节选）　市、县（市）区旅游主管部门会同新闻媒体宣传本地旅游文化、旅游资源、旅游产品及旅游节庆活动等。
指定主体共同办理的核对
-/
def check_1f28022bcdd8_12 : Rule :=
  ⟨"市、县（市）区旅游主管部门", "市、县（市）区旅游主管部门", "会同新闻媒体宣传本地旅游文化、旅游资源、旅游产品及旅游节庆活动等", .coordination⟩
theorem rule_1f28022bcdd8_12 (e : Evidence) :
    completed check_1f28022bcdd8_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_1f28022bcdd8_12.scope = .yes ∧
    e.identity check_1f28022bcdd8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1f28022bcdd8_12.office check_1f28022bcdd8_12.task = .yes ∧
    e.recorded check_1f28022bcdd8_12.office check_1f28022bcdd8_12.task = .yes ∧ routeCheck check_1f28022bcdd8_12.route e = .yes :=
  completed_iff check_1f28022bcdd8_12 e
example : tests check_1f28022bcdd8_12 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十七条（节选）　对散失在民间的贺兰山岩画，由岩画管理机构负责收回，可给予一定的经济补偿。
指定主体实际经办的核对
-/
def check_00cc04e32c86_17 : Rule :=
  ⟨"对散失在民间的贺兰山岩画，由", "岩画管理机构", "负责收回，可给予一定的经济补偿", .routine⟩
theorem rule_00cc04e32c86_17 (e : Evidence) :
    completed check_00cc04e32c86_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_00cc04e32c86_17.scope = .yes ∧
    e.identity check_00cc04e32c86_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_00cc04e32c86_17.office check_00cc04e32c86_17.task = .yes ∧
    e.recorded check_00cc04e32c86_17.office check_00cc04e32c86_17.task = .yes ∧ routeCheck check_00cc04e32c86_17.route e = .yes :=
  completed_iff check_00cc04e32c86_17 e
example : tests check_00cc04e32c86_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
