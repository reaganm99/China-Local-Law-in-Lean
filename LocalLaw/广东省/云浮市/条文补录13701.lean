import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第五十四条（节选）　本市各级人民政府、排水等有关主管部门未依照法律法规和本条例规定履行职责的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_a17d194bf51c_54 : Rule :=
  ⟨"本市各级人民政府、排水等有关主管部门未依照法律法规和本条例规定履行职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_a17d194bf51c_54 (e : Evidence) :
    inspectCase check_a17d194bf51c_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a17d194bf51c_54.situation = .yes ∧ e.responseScope check_a17d194bf51c_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a17d194bf51c_54.branch e = .yes ∧
    e.record check_a17d194bf51c_54.branch check_a17d194bf51c_54.response = .yes :=
  documented_iff check_a17d194bf51c_54 e
example : tests check_a17d194bf51c_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第三十五条（节选）　本市各级人民政府、环境卫生等有关主管部门未依照法律法规和本条例规定履行职责的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_00da94801d25_35 : Rule :=
  ⟨"本市各级人民政府、环境卫生等有关主管部门未依照法律法规和本条例规定履行职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_00da94801d25_35 (e : Evidence) :
    inspectCase check_00da94801d25_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00da94801d25_35.situation = .yes ∧ e.responseScope check_00da94801d25_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00da94801d25_35.branch e = .yes ∧
    e.record check_00da94801d25_35.branch check_00da94801d25_35.response = .yes :=
  documented_iff check_00da94801d25_35 e
example : tests check_00da94801d25_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
