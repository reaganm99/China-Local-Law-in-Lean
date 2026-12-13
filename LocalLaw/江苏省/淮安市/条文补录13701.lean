import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文节选
第二十四条（节选）　违反本条例规定，在永久性绿地范围内倾倒、焚烧垃圾的，由市、县（区）生态环境主管部门、城镇排水主管部门、城市管理主管部门按照职责分工依照有关法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_9fdb08eda5ed_24 : Rule :=
  ⟨"违反本条例规定，在永久性绿地范围内倾倒、焚烧垃圾的", "由市、县（区）生态环境主管部门、城镇排水主管部门、城市管理主管部门按照职责分工依照有关法律、法规规定予以处罚", .impose⟩
theorem rule_9fdb08eda5ed_24 (e : Evidence) :
    inspectCase check_9fdb08eda5ed_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fdb08eda5ed_24.situation = .yes ∧ e.responseScope check_9fdb08eda5ed_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fdb08eda5ed_24.branch e = .yes ∧
    e.record check_9fdb08eda5ed_24.branch check_9fdb08eda5ed_24.response = .yes :=
  documented_iff check_9fdb08eda5ed_24 e
example : tests check_9fdb08eda5ed_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
