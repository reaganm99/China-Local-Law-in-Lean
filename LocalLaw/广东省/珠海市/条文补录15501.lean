import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三十六条（节选）　违反本条例其他有关规定的，分别由工商、公安、计量、物价、税务、食品卫生、畜牧兽医等行政部门依照有关法律、法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_301cf70e3713_36 : Rule :=
  ⟨"违反本条例其他有关规定的", "分别由工商、公安、计量、物价、税务、食品卫生、畜牧兽医等行政部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_301cf70e3713_36 (e : Evidence) :
    inspectCase check_301cf70e3713_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_301cf70e3713_36.situation = .yes ∧ e.responseScope check_301cf70e3713_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_301cf70e3713_36.branch e = .yes ∧
    e.record check_301cf70e3713_36.branch check_301cf70e3713_36.response = .yes :=
  documented_iff check_301cf70e3713_36 e
example : tests check_301cf70e3713_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第三十七条（节选）　违反本条例规定，港口经营人未按国家规定向港口主管部门报送统计报表的，由港口主管部门给予警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_4ad8bd349c7e_37 : Rule :=
  ⟨"违反本条例规定，港口经营人未按国家规定向港口主管部门报送统计报表的", "由港口主管部门给予警告，责令限期改正", .impose⟩
theorem rule_4ad8bd349c7e_37 (e : Evidence) :
    inspectCase check_4ad8bd349c7e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ad8bd349c7e_37.situation = .yes ∧ e.responseScope check_4ad8bd349c7e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ad8bd349c7e_37.branch e = .yes ∧
    e.record check_4ad8bd349c7e_37.branch check_4ad8bd349c7e_37.response = .yes :=
  documented_iff check_4ad8bd349c7e_37 e
example : tests check_4ad8bd349c7e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
