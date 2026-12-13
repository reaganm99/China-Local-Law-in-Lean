import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十七条（节选）　建设单位取得商品房预售许可证后出现违反规划的建设行为的，由城乡规划主管部门依据本条例第五十一条对其进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_afed4ad3c930_57 : Rule :=
  ⟨"建设单位取得商品房预售许可证后出现违反规划的建设行为的", "由城乡规划主管部门依据本条例第五十一条对其进行处罚", .impose⟩
theorem rule_afed4ad3c930_57 (e : Evidence) :
    inspectCase check_afed4ad3c930_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_afed4ad3c930_57.situation = .yes ∧ e.responseScope check_afed4ad3c930_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_afed4ad3c930_57.branch e = .yes ∧
    e.record check_afed4ad3c930_57.branch check_afed4ad3c930_57.response = .yes :=
  documented_iff check_afed4ad3c930_57 e
example : tests check_afed4ad3c930_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十七条（节选）　违反第二十条规定，擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，妨碍机动车停放和行人通行的，车行道范围内由公安交管部门、人行道及其他公共区域由住建部门（城市管理综合行政执法部门）责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物二百元以上五百元以下的幅度，对违法者处以罚款；
明示条件分句·处罚条件及认定核对
-/
def check_29cafb5215a4_27 : Rule :=
  ⟨"违反第二十条规定，擅自在道路和其他公共区域设置地桩、地锁或者其他障碍物，妨碍机动车停放和行人通行的", "车行道范围内由公安交管部门、人行道及其他公共区域由住建部门（城市管理综合行政执法部门）责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物二百元以上五百元以下的幅度，对违法者处以罚款", .impose⟩
theorem rule_29cafb5215a4_27 (e : Evidence) :
    inspectCase check_29cafb5215a4_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_29cafb5215a4_27.situation = .yes ∧ e.responseScope check_29cafb5215a4_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_29cafb5215a4_27.branch e = .yes ∧
    e.record check_29cafb5215a4_27.branch check_29cafb5215a4_27.response = .yes :=
  documented_iff check_29cafb5215a4_27 e
example : tests check_29cafb5215a4_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
