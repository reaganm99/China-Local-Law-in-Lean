import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十七条（节选）　使用单位负责延安革命遗址建筑物、构筑物及附属文物的安全、保养和修缮。
指定主体实际经办的核对
-/
def check_da67c7d32c61_17 : Rule :=
  ⟨"使用单位", "使用单位", "负责延安革命遗址建筑物、构筑物及附属文物的安全、保养和修缮", .routine⟩
theorem rule_da67c7d32c61_17 (e : Evidence) :
    completed check_da67c7d32c61_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_da67c7d32c61_17.scope = .yes ∧
    e.identity check_da67c7d32c61_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da67c7d32c61_17.office check_da67c7d32c61_17.task = .yes ∧
    e.recorded check_da67c7d32c61_17.office check_da67c7d32c61_17.task = .yes ∧ routeCheck check_da67c7d32c61_17.route e = .yes :=
  completed_iff check_da67c7d32c61_17 e
example : tests check_da67c7d32c61_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十四条（节选）　〔司法机关信用信息〕省高级人民法院、省人民检察院根据本条例规定，建立完善业务管理信息系统，制定司法机关公共信用信息征集提供的具体办法，实现公共信用信息共享。
指定主体实际经办的核对
-/
def check_dc5012fa6e24_14 : Rule :=
  ⟨"〔司法机关信用信息〕省高级人民法院、省人民检察院", "〔司法机关信用信息〕省高级人民法院、省人民检察院", "根据本条例规定，建立完善业务管理信息系统，制定司法机关公共信用信息征集提供的具体办法，实现公共信用信息共享", .routine⟩
theorem rule_dc5012fa6e24_14 (e : Evidence) :
    completed check_dc5012fa6e24_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_dc5012fa6e24_14.scope = .yes ∧
    e.identity check_dc5012fa6e24_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dc5012fa6e24_14.office check_dc5012fa6e24_14.task = .yes ∧
    e.recorded check_dc5012fa6e24_14.office check_dc5012fa6e24_14.task = .yes ∧ routeCheck check_dc5012fa6e24_14.route e = .yes :=
  completed_iff check_dc5012fa6e24_14 e
example : tests check_dc5012fa6e24_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十八条（节选）　各级人民政府对安排残疾人就业达到、超过规定比例或者集中安排残疾人就业的用人单位和从事个体经营的残疾人，给予税收优惠，并在生产、经营、技术、资金、物资、场地等方面给予扶持。
指定主体实际经办的核对
-/
def check_bed25dc007e5_28 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对安排残疾人就业达到、超过规定比例或者集中安排残疾人就业的用人单位和从事个体经营的残疾人，给予税收优惠，并在生产、经营、技术、资金、物资、场地等方面给予扶持", .routine⟩
theorem rule_bed25dc007e5_28 (e : Evidence) :
    completed check_bed25dc007e5_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_bed25dc007e5_28.scope = .yes ∧
    e.identity check_bed25dc007e5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bed25dc007e5_28.office check_bed25dc007e5_28.task = .yes ∧
    e.recorded check_bed25dc007e5_28.office check_bed25dc007e5_28.task = .yes ∧ routeCheck check_bed25dc007e5_28.route e = .yes :=
  completed_iff check_bed25dc007e5_28 e
example : tests check_bed25dc007e5_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
