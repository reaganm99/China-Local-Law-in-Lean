import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十八条（节选）　对违反本条例规定的行为，由市、县（区）市容环境卫生行政主管部门按照本条例规定予以处罚。
处罚条件及认定核对
-/
def check_e96b4b3ef705_38 : Rule :=
  ⟨"对违反本条例规定的行为", "由市、县（区）市容环境卫生行政主管部门按照本条例规定予以处罚", .impose⟩
theorem rule_e96b4b3ef705_38 (e : Evidence) :
    inspectCase check_e96b4b3ef705_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e96b4b3ef705_38.situation = .yes ∧ e.responseScope check_e96b4b3ef705_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e96b4b3ef705_38.branch e = .yes ∧
    e.record check_e96b4b3ef705_38.branch check_e96b4b3ef705_38.response = .yes :=
  documented_iff check_e96b4b3ef705_38 e
example : tests check_e96b4b3ef705_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
