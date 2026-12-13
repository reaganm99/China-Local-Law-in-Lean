import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十四条（节选）　在接待旅客住宿的经营场所范围内，经营者未依前款规定采取措施，致使旅客的人身受到损害或者其携带的财物遭受损毁、灭失的，经营单位依法承担相应的责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_f7b9a5611aae_54 : Rule :=
  ⟨"在接待旅客住宿的经营场所范围内，经营者未依前款规定采取措施，致使旅客的人身受到损害或者其携带的财物遭受损毁、灭失的", "经营单位依法承担相应的责任", .liability⟩
theorem rule_f7b9a5611aae_54 (e : Evidence) :
    inspectCase check_f7b9a5611aae_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7b9a5611aae_54.situation = .yes ∧ e.responseScope check_f7b9a5611aae_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7b9a5611aae_54.branch e = .yes ∧
    e.record check_f7b9a5611aae_54.branch check_f7b9a5611aae_54.response = .yes :=
  documented_iff check_f7b9a5611aae_54 e
example : tests check_f7b9a5611aae_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十七条（节选）　违反本条例第二十三条第一款规定，绿化工程初步设计未经绿化行政主管部门审批的，或者未按照批准的绿化工程初步设计进行施工的，责令停止违法行为、限期改正或者采取其他补救措施。
本项后果与明列前提下的责令事项及前提核对
-/
def check_68e198947cb1_57 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，绿化工程初步设计未经绿化行政主管部门审批的，或者未按照批准的绿化工程初步设计进行施工的", "责令停止违法行为、限期改正或者采取其他补救措施", .rectify⟩
theorem rule_68e198947cb1_57 (e : Evidence) :
    inspectCase check_68e198947cb1_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_68e198947cb1_57.situation = .yes ∧ e.responseScope check_68e198947cb1_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_68e198947cb1_57.branch e = .yes ∧
    e.record check_68e198947cb1_57.branch check_68e198947cb1_57.response = .yes :=
  documented_iff check_68e198947cb1_57 e
example : tests check_68e198947cb1_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
