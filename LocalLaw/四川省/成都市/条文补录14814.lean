import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五条（节选）　各级人民政府领导有关部门做好未成年人安全保护工作，接受对侵犯未成年人安全行为的投诉、举报，并进行调查、处理。
指定主体实际经办的核对
-/
def check_999769ae7558_5 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "领导有关部门做好未成年人安全保护工作，接受对侵犯未成年人安全行为的投诉、举报，并进行调查、处理", .routine⟩
theorem rule_999769ae7558_5 (e : Evidence) :
    completed check_999769ae7558_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_999769ae7558_5.scope = .yes ∧
    e.identity check_999769ae7558_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_999769ae7558_5.office check_999769ae7558_5.task = .yes ∧
    e.recorded check_999769ae7558_5.office check_999769ae7558_5.task = .yes ∧ routeCheck check_999769ae7558_5.route e = .yes :=
  completed_iff check_999769ae7558_5 e
example : tests check_999769ae7558_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十七条（节选）　本市鼓励企业管理者、高技能人才到职业院校兼职从教，职业院校教师到企业实践，校长到企业挂职等校企双向互动。
指定主体实际经办的核对
-/
def check_76cf1a8fa0d1_37 : Rule :=
  ⟨"本市鼓励企业", "本市鼓励企业", "管理者、高技能人才到职业院校兼职从教，职业院校教师到企业实践，校长到企业挂职等校企双向互动", .routine⟩
theorem rule_76cf1a8fa0d1_37 (e : Evidence) :
    completed check_76cf1a8fa0d1_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_76cf1a8fa0d1_37.scope = .yes ∧
    e.identity check_76cf1a8fa0d1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_76cf1a8fa0d1_37.office check_76cf1a8fa0d1_37.task = .yes ∧
    e.recorded check_76cf1a8fa0d1_37.office check_76cf1a8fa0d1_37.task = .yes ∧ routeCheck check_76cf1a8fa0d1_37.route e = .yes :=
  completed_iff check_76cf1a8fa0d1_37 e
example : tests check_76cf1a8fa0d1_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第六条（节选）　支持农产品行业协会制定并推行食用农产品生产销售的行业规范，为会员提供信息和技术指导服务，督促会员依法从事食用农产的生产销售活动，发挥行业自律作用。
指定主体实际经办的核对
-/
def check_1c42001855f0_6 : Rule :=
  ⟨"支持农产品行业协会", "支持农产品行业协会", "制定并推行食用农产品生产销售的行业规范，为会员提供信息和技术指导服务，督促会员依法从事食用农产的生产销售活动，发挥行业自律作用", .routine⟩
theorem rule_1c42001855f0_6 (e : Evidence) :
    completed check_1c42001855f0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c42001855f0_6.scope = .yes ∧
    e.identity check_1c42001855f0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c42001855f0_6.office check_1c42001855f0_6.task = .yes ∧
    e.recorded check_1c42001855f0_6.office check_1c42001855f0_6.task = .yes ∧ routeCheck check_1c42001855f0_6.route e = .yes :=
  completed_iff check_1c42001855f0_6 e
example : tests check_1c42001855f0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
