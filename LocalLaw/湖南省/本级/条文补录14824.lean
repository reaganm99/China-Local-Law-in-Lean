import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第八条（节选）　尚未建立工会的企业，职工方协商代表由地方工会或者行业工会指导企业职工民主推荐，并经半数以上职工同意。
指定主体实际经办的核对
-/
def check_89b834292f78_8 : Rule :=
  ⟨"尚未建立工会的企业，职工方协商代表由", "地方工会或者行业工会", "指导企业职工民主推荐，并经半数以上职工同意", .routine⟩
theorem rule_89b834292f78_8 (e : Evidence) :
    completed check_89b834292f78_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_89b834292f78_8.scope = .yes ∧
    e.identity check_89b834292f78_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89b834292f78_8.office check_89b834292f78_8.task = .yes ∧
    e.recorded check_89b834292f78_8.office check_89b834292f78_8.task = .yes ∧ routeCheck check_89b834292f78_8.route e = .yes :=
  completed_iff check_89b834292f78_8 e
example : tests check_89b834292f78_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十三条（节选）　职工方协商代表由行业工会组织或者区域内的工会组织选派。
指定主体实际经办的核对
-/
def check_89b834292f78_43 : Rule :=
  ⟨"职工方协商代表由", "行业工会组织或者区域内的工会", "组织选派", .routine⟩
theorem rule_89b834292f78_43 (e : Evidence) :
    completed check_89b834292f78_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_89b834292f78_43.scope = .yes ∧
    e.identity check_89b834292f78_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89b834292f78_43.office check_89b834292f78_43.task = .yes ∧
    e.recorded check_89b834292f78_43.office check_89b834292f78_43.task = .yes ∧ routeCheck check_89b834292f78_43.route e = .yes :=
  completed_iff check_89b834292f78_43 e
example : tests check_89b834292f78_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十三条（节选）　地方性法规草案表决稿由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
指定主体实际经办的核对
-/
def check_fc8a9b27dd84_33 : Rule :=
  ⟨"地方性法规草案表决稿由", "主任会议", "提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过", .routine⟩
theorem rule_fc8a9b27dd84_33 (e : Evidence) :
    completed check_fc8a9b27dd84_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc8a9b27dd84_33.scope = .yes ∧
    e.identity check_fc8a9b27dd84_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc8a9b27dd84_33.office check_fc8a9b27dd84_33.task = .yes ∧
    e.recorded check_fc8a9b27dd84_33.office check_fc8a9b27dd84_33.task = .yes ∧ routeCheck check_fc8a9b27dd84_33.route e = .yes :=
  completed_iff check_fc8a9b27dd84_33 e
example : tests check_fc8a9b27dd84_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十九条（节选）　常务委员会对地方性法规的解释与地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_fc8a9b27dd84_39 : Rule :=
  ⟨"常务委员会", "常务委员会", "对地方性法规的解释与地方性法规具有同等效力", .routine⟩
theorem rule_fc8a9b27dd84_39 (e : Evidence) :
    completed check_fc8a9b27dd84_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc8a9b27dd84_39.scope = .yes ∧
    e.identity check_fc8a9b27dd84_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc8a9b27dd84_39.office check_fc8a9b27dd84_39.task = .yes ∧
    e.recorded check_fc8a9b27dd84_39.office check_fc8a9b27dd84_39.task = .yes ∧ routeCheck check_fc8a9b27dd84_39.route e = .yes :=
  completed_iff check_fc8a9b27dd84_39 e
example : tests check_fc8a9b27dd84_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十七条（节选）　村民委员会成员的任期和离任经济责任审计，由县级人民政府农村经营管理机构、财政部门或者乡镇人民政府负责组织。
指定主体实际经办的核对
-/
def check_6e5d76538edc_17 : Rule :=
  ⟨"村民委员会成员的任期和离任经济责任审计，由", "县级人民政府农村经营管理机构、财政部门或者乡镇人民政府", "负责组织", .routine⟩
theorem rule_6e5d76538edc_17 (e : Evidence) :
    completed check_6e5d76538edc_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_6e5d76538edc_17.scope = .yes ∧
    e.identity check_6e5d76538edc_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6e5d76538edc_17.office check_6e5d76538edc_17.task = .yes ∧
    e.recorded check_6e5d76538edc_17.office check_6e5d76538edc_17.task = .yes ∧ routeCheck check_6e5d76538edc_17.route e = .yes :=
  completed_iff check_6e5d76538edc_17 e
example : tests check_6e5d76538edc_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第二十条（节选）　城市街道办事处依照本办法的有关规定指导、支持和帮助所辖村的村民委员会开展工作。
指定主体实际经办的核对
-/
def check_6e5d76538edc_20 : Rule :=
  ⟨"城市街道办事处", "城市街道办事处", "依照本办法的有关规定指导、支持和帮助所辖村的村民委员会开展工作", .routine⟩
theorem rule_6e5d76538edc_20 (e : Evidence) :
    completed check_6e5d76538edc_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_6e5d76538edc_20.scope = .yes ∧
    e.identity check_6e5d76538edc_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6e5d76538edc_20.office check_6e5d76538edc_20.task = .yes ∧
    e.recorded check_6e5d76538edc_20.office check_6e5d76538edc_20.task = .yes ∧ routeCheck check_6e5d76538edc_20.route e = .yes :=
  completed_iff check_6e5d76538edc_20 e
example : tests check_6e5d76538edc_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十七条（节选）　鼓励自然人、法人和其他组织对志愿服务组织、志愿服务基金会和志愿服务活动进行捐赠、资助。
指定主体实际经办的核对
-/
def check_5f2c037b88ce_27 : Rule :=
  ⟨"鼓励自然人、法人和其他组织", "鼓励自然人、法人和其他组织", "对志愿服务组织、志愿服务基金会和志愿服务活动进行捐赠、资助", .routine⟩
theorem rule_5f2c037b88ce_27 (e : Evidence) :
    completed check_5f2c037b88ce_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f2c037b88ce_27.scope = .yes ∧
    e.identity check_5f2c037b88ce_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f2c037b88ce_27.office check_5f2c037b88ce_27.task = .yes ∧
    e.recorded check_5f2c037b88ce_27.office check_5f2c037b88ce_27.task = .yes ∧ routeCheck check_5f2c037b88ce_27.route e = .yes :=
  completed_iff check_5f2c037b88ce_27 e
example : tests check_5f2c037b88ce_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
