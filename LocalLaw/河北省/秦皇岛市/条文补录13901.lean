import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第九条（节选）　本市鼓励自然人、法人和非法人组织积极参与促进国际一流旅游城市建设工作，弘扬社会主义核心价值观，提高市民文明素质和社会文明程度，倡导人人争做国际一流旅游城市形象大使，全民参与塑造国际一流旅游城市品牌，形成讲文明、重礼仪、热情好客、诚信友善的社会风尚。
指定主体实际经办的核对
-/
def check_c2c9a1e27bee_9 : Rule :=
  ⟨"本市鼓励自然人、法人和非法人", "本市鼓励自然人、法人和非法人", "组织积极参与促进国际一流旅游城市建设工作，弘扬社会主义核心价值观，提高市民文明素质和社会文明程度，倡导人人争做国际一流旅游城市形象大使，全民参与塑造国际一流旅游城市品牌，形成讲文明、重礼仪、热情好客、诚信友善的社会风尚", .routine⟩
theorem rule_c2c9a1e27bee_9 (e : Evidence) :
    completed check_c2c9a1e27bee_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2c9a1e27bee_9.scope = .yes ∧
    e.identity check_c2c9a1e27bee_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2c9a1e27bee_9.office check_c2c9a1e27bee_9.task = .yes ∧
    e.recorded check_c2c9a1e27bee_9.office check_c2c9a1e27bee_9.task = .yes ∧ routeCheck check_c2c9a1e27bee_9.route e = .yes :=
  completed_iff check_c2c9a1e27bee_9 e
example : tests check_c2c9a1e27bee_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
