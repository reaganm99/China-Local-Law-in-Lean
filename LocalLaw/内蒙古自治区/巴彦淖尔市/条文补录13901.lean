import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。
指定主体实际经办的核对
-/
def check_d40e41838301_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的地方性法规的解释权属于常务委员会", .routine⟩
theorem rule_d40e41838301_50 (e : Evidence) :
    completed check_d40e41838301_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_d40e41838301_50.scope = .yes ∧
    e.identity check_d40e41838301_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d40e41838301_50.office check_d40e41838301_50.task = .yes ∧
    e.recorded check_d40e41838301_50.office check_d40e41838301_50.task = .yes ∧ routeCheck check_d40e41838301_50.route e = .yes :=
  completed_iff check_d40e41838301_50 e
example : tests check_d40e41838301_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第三十三条（节选）　城市人民政府市容和环境卫生行政主管部门对城市生活废弃物的收集、运输和处理实施监督管理。
指定主体实际经办的核对
-/
def check_08783636acd4_33 : Rule :=
  ⟨"城市人民政府市容和环境卫生行政主管部门", "城市人民政府市容和环境卫生行政主管部门", "对城市生活废弃物的收集、运输和处理实施监督管理", .routine⟩
theorem rule_08783636acd4_33 (e : Evidence) :
    completed check_08783636acd4_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_08783636acd4_33.scope = .yes ∧
    e.identity check_08783636acd4_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_08783636acd4_33.office check_08783636acd4_33.task = .yes ∧
    e.recorded check_08783636acd4_33.office check_08783636acd4_33.task = .yes ∧ routeCheck check_08783636acd4_33.route e = .yes :=
  completed_iff check_08783636acd4_33 e
example : tests check_08783636acd4_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第三十条（节选）　嘎查村民委员会、居民委员会协助有关主管部门依法做好饮用水水源保护相关工作，鼓励在村规民约或者居民公约中规定村（居）民保护饮用水水源的义务，鼓励和引导村（居）民保护饮用水水源。
指定主体实际经办的核对
-/
def check_53f7e8d3f7b3_30 : Rule :=
  ⟨"嘎查村民委员会、居民委员会协助有关主管部门", "嘎查村民委员会、居民委员会协助有关主管部门", "依法做好饮用水水源保护相关工作，鼓励在村规民约或者居民公约中规定村（居）民保护饮用水水源的义务，鼓励和引导村（居）民保护饮用水水源", .routine⟩
theorem rule_53f7e8d3f7b3_30 (e : Evidence) :
    completed check_53f7e8d3f7b3_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_53f7e8d3f7b3_30.scope = .yes ∧
    e.identity check_53f7e8d3f7b3_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_53f7e8d3f7b3_30.office check_53f7e8d3f7b3_30.task = .yes ∧
    e.recorded check_53f7e8d3f7b3_30.office check_53f7e8d3f7b3_30.task = .yes ∧ routeCheck check_53f7e8d3f7b3_30.route e = .yes :=
  completed_iff check_53f7e8d3f7b3_30 e
example : tests check_53f7e8d3f7b3_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
