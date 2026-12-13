import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三十五条（节选）　公用企事业单位、金融机构违反本条例规定、损害营商环境的，除依照有关法律、法规给予行政处罚外，政府有关部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施。
明示条件分句·处罚条件及认定核对
-/
def check_d031c4f9c2b2_35 : Rule :=
  ⟨"公用企事业单位、金融机构违反本条例规定、损害营商环境的", "除依照有关法律、法规给予行政处罚外，政府有关部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施", .impose⟩
theorem rule_d031c4f9c2b2_35 (e : Evidence) :
    inspectCase check_d031c4f9c2b2_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d031c4f9c2b2_35.situation = .yes ∧ e.responseScope check_d031c4f9c2b2_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d031c4f9c2b2_35.branch e = .yes ∧
    e.record check_d031c4f9c2b2_35.branch check_d031c4f9c2b2_35.response = .yes :=
  documented_iff check_d031c4f9c2b2_35 e
example : tests check_d031c4f9c2b2_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
