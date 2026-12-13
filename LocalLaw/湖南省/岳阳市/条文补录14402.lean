import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十一条（节选）　市、县（市、区）、乡镇（街道）河（湖）长分级分段组织领导本行政区域内东洞庭湖的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，协调解决保护区生态环境保护中的重大问题。
指定主体实际经办的核对
-/
def check_6c24c17b7428_11 : Rule :=
  ⟨"市、县（市、区）、乡镇（街道）河（湖）长分级分段组织", "市、县（市、区）、乡镇（街道）河（湖）长分级分段组织", "领导本行政区域内东洞庭湖的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作，协调解决保护区生态环境保护中的重大问题", .routine⟩
theorem rule_6c24c17b7428_11 (e : Evidence) :
    completed check_6c24c17b7428_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_6c24c17b7428_11.scope = .yes ∧
    e.identity check_6c24c17b7428_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6c24c17b7428_11.office check_6c24c17b7428_11.task = .yes ∧
    e.recorded check_6c24c17b7428_11.office check_6c24c17b7428_11.task = .yes ∧ routeCheck check_6c24c17b7428_11.route e = .yes :=
  completed_iff check_6c24c17b7428_11 e
example : tests check_6c24c17b7428_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第四十二条（节选）　南湖新区、屈原管理区的管理机构在职权范围内履行文明行为促进工作职责。
指定主体实际经办的核对
-/
def check_b11a3c6d4e53_42 : Rule :=
  ⟨"南湖新区、屈原管理区的管理机构", "南湖新区、屈原管理区的管理机构", "在职权范围内履行文明行为促进工作职责", .routine⟩
theorem rule_b11a3c6d4e53_42 (e : Evidence) :
    completed check_b11a3c6d4e53_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_b11a3c6d4e53_42.scope = .yes ∧
    e.identity check_b11a3c6d4e53_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b11a3c6d4e53_42.office check_b11a3c6d4e53_42.task = .yes ∧
    e.recorded check_b11a3c6d4e53_42.office check_b11a3c6d4e53_42.task = .yes ∧ routeCheck check_b11a3c6d4e53_42.route e = .yes :=
  completed_iff check_b11a3c6d4e53_42 e
example : tests check_b11a3c6d4e53_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第四条（节选）　市、县（市、区）人民政府领导本行政区机动车停车治理工作，统筹动态交通和静态交通科学发展，同步推进路网建设与停车设施布局，建立管理职责和管辖权限综合协调机制。
指定主体实际经办的核对
-/
def check_32942594e3c1_4 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "领导本行政区机动车停车治理工作，统筹动态交通和静态交通科学发展，同步推进路网建设与停车设施布局，建立管理职责和管辖权限综合协调机制", .routine⟩
theorem rule_32942594e3c1_4 (e : Evidence) :
    completed check_32942594e3c1_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_32942594e3c1_4.scope = .yes ∧
    e.identity check_32942594e3c1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32942594e3c1_4.office check_32942594e3c1_4.task = .yes ∧
    e.recorded check_32942594e3c1_4.office check_32942594e3c1_4.task = .yes ∧ routeCheck check_32942594e3c1_4.route e = .yes :=
  completed_iff check_32942594e3c1_4 e
example : tests check_32942594e3c1_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
