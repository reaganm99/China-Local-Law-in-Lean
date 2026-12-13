import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第六条（节选）　最低生活保障资金由市、区、镇(街道)财政分别按照比例负担，列入各级人民政府财政预算，确保足额支付。
指定主体实际经办的核对
-/
def check_1ae0a8d58382_6 : Rule :=
  ⟨"最低生活保障资金由", "市、区、镇(街道)财政", "分别按照比例负担，列入各级人民政府财政预算，确保足额支付", .routine⟩
theorem rule_1ae0a8d58382_6 (e : Evidence) :
    completed check_1ae0a8d58382_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1ae0a8d58382_6.scope = .yes ∧
    e.identity check_1ae0a8d58382_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1ae0a8d58382_6.office check_1ae0a8d58382_6.task = .yes ∧
    e.recorded check_1ae0a8d58382_6.office check_1ae0a8d58382_6.task = .yes ∧ routeCheck check_1ae0a8d58382_6.route e = .yes :=
  completed_iff check_1ae0a8d58382_6 e
example : tests check_1ae0a8d58382_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三条（节选）　海事机构承担海上搜救机构的日常工作。
指定主体实际经办的核对
-/
def check_476dde04e2fc_3 : Rule :=
  ⟨"海事机构", "海事机构", "承担海上搜救机构的日常工作", .routine⟩
theorem rule_476dde04e2fc_3 (e : Evidence) :
    completed check_476dde04e2fc_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_476dde04e2fc_3.scope = .yes ∧
    e.identity check_476dde04e2fc_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_476dde04e2fc_3.office check_476dde04e2fc_3.task = .yes ∧
    e.recorded check_476dde04e2fc_3.office check_476dde04e2fc_3.task = .yes ∧ routeCheck check_476dde04e2fc_3.route e = .yes :=
  completed_iff check_476dde04e2fc_3 e
example : tests check_476dde04e2fc_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二十七条（节选）　市人民政府根据厦门海域的生态环境和资源利用状况，完善海洋生态环境分区管控体系，优化管控单元和准入清单，实现海洋生态环境分区域差异化精准管控。
指定主体实际经办的核对
-/
def check_e3ad5a99602b_27 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据厦门海域的生态环境和资源利用状况，完善海洋生态环境分区管控体系，优化管控单元和准入清单，实现海洋生态环境分区域差异化精准管控", .routine⟩
theorem rule_e3ad5a99602b_27 (e : Evidence) :
    completed check_e3ad5a99602b_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_e3ad5a99602b_27.scope = .yes ∧
    e.identity check_e3ad5a99602b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e3ad5a99602b_27.office check_e3ad5a99602b_27.task = .yes ∧
    e.recorded check_e3ad5a99602b_27.office check_e3ad5a99602b_27.task = .yes ∧ routeCheck check_e3ad5a99602b_27.route e = .yes :=
  completed_iff check_e3ad5a99602b_27 e
example : tests check_e3ad5a99602b_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第十三条（节选）　市统计行政管理部门会同市节能行政主管部门，每年向社会公布上年度单位地区生产总值能耗、单位地区生产总值电耗，规模以上工业增加值能耗、规模以上工业增加值电耗，重点用能单位能源利用状况、节能指标完成情况等统计信息。
指定主体共同办理的核对
-/
def check_ea9fad361c4a_13 : Rule :=
  ⟨"市统计行政管理部门", "市统计行政管理部门", "会同市节能行政主管部门，每年向社会公布上年度单位地区生产总值能耗、单位地区生产总值电耗，规模以上工业增加值能耗、规模以上工业增加值电耗，重点用能单位能源利用状况、节能指标完成情况等统计信息", .coordination⟩
theorem rule_ea9fad361c4a_13 (e : Evidence) :
    completed check_ea9fad361c4a_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_ea9fad361c4a_13.scope = .yes ∧
    e.identity check_ea9fad361c4a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ea9fad361c4a_13.office check_ea9fad361c4a_13.task = .yes ∧
    e.recorded check_ea9fad361c4a_13.office check_ea9fad361c4a_13.task = .yes ∧ routeCheck check_ea9fad361c4a_13.route e = .yes :=
  completed_iff check_ea9fad361c4a_13 e
example : tests check_ea9fad361c4a_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
