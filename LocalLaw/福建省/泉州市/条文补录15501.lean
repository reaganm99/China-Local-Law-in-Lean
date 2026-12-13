import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第四十三条（节选）　违反本条例第三十一条、第三十二条规定，未在规定的地点、时间停放车辆，临时停车妨碍其他车辆、行人通行，或者在禁停路段停车的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等有关法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e27151783690_43 : Rule :=
  ⟨"违反本条例第三十一条、第三十二条规定，未在规定的地点、时间停放车辆，临时停车妨碍其他车辆、行人通行，或者在禁停路段停车的", "由公安机关交通管理部门依照《中华人民共和国道路交通安全法》等有关法律、法规予以处罚", .impose⟩
theorem rule_e27151783690_43 (e : Evidence) :
    inspectCase check_e27151783690_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e27151783690_43.situation = .yes ∧ e.responseScope check_e27151783690_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e27151783690_43.branch e = .yes ∧
    e.record check_e27151783690_43.branch check_e27151783690_43.response = .yes :=
  documented_iff check_e27151783690_43 e
example : tests check_e27151783690_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
