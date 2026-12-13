import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第三十五条（节选）　违反本条例第十七条第三款规定，擅自划设道路临时停车泊位的，由市公安机关交通管理部门责令改正，对个人处五千元罚款，对单位处二万元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_f0c272dc9683_35 : Rule :=
  ⟨"违反本条例第十七条第三款规定，擅自划设道路临时停车泊位的", "由市公安机关交通管理部门责令改正，对个人处五千元罚款，对单位处二万元罚款", .impose⟩
theorem rule_f0c272dc9683_35 (e : Evidence) :
    inspectCase check_f0c272dc9683_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0c272dc9683_35.situation = .yes ∧ e.responseScope check_f0c272dc9683_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0c272dc9683_35.branch e = .yes ∧
    e.record check_f0c272dc9683_35.branch check_f0c272dc9683_35.response = .yes :=
  documented_iff check_f0c272dc9683_35 e
example : tests check_f0c272dc9683_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第四十五条（节选）　违反本条例第二十六条规定，饮用水厂在取水口未配置应急监测或者应急防护等设备的，依法追究直接负责的主管人员和其他直接责任人员的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_a0789d8a85d8_45 : Rule :=
  ⟨"违反本条例第二十六条规定，饮用水厂在取水口未配置应急监测或者应急防护等设备的", "依法追究直接负责的主管人员和其他直接责任人员的法律责任", .liability⟩
theorem rule_a0789d8a85d8_45 (e : Evidence) :
    inspectCase check_a0789d8a85d8_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0789d8a85d8_45.situation = .yes ∧ e.responseScope check_a0789d8a85d8_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0789d8a85d8_45.branch e = .yes ∧
    e.record check_a0789d8a85d8_45.branch check_a0789d8a85d8_45.response = .yes :=
  documented_iff check_a0789d8a85d8_45 e
example : tests check_a0789d8a85d8_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
