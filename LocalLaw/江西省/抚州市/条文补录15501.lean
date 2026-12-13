import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第二十八条（节选）　市、县（区）人民政府公安、农业农村、城市管理等部门及其工作人员在养犬管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_ed088fda0b03_28 : Rule :=
  ⟨"市、县（区）人民政府公安、农业农村、城市管理等部门及其工作人员在养犬管理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ed088fda0b03_28 (e : Evidence) :
    inspectCase check_ed088fda0b03_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed088fda0b03_28.situation = .yes ∧ e.responseScope check_ed088fda0b03_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed088fda0b03_28.branch e = .yes ∧
    e.record check_ed088fda0b03_28.branch check_ed088fda0b03_28.response = .yes :=
  documented_iff check_ed088fda0b03_28 e
example : tests check_ed088fda0b03_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
