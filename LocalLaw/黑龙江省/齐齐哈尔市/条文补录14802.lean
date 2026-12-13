import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第三十三条（节选）　再生资源回收利用管理部门或者相关部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e06515dc428c_33 : Rule :=
  ⟨"再生资源回收利用管理部门或者相关部门的工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门给予处分", .discipline⟩
theorem rule_e06515dc428c_33 (e : Evidence) :
    inspectCase check_e06515dc428c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e06515dc428c_33.situation = .yes ∧ e.responseScope check_e06515dc428c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e06515dc428c_33.branch e = .yes ∧
    e.record check_e06515dc428c_33.branch check_e06515dc428c_33.response = .yes :=
  documented_iff check_e06515dc428c_33 e
example : tests check_e06515dc428c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第四十一条（节选）　违反本条例第三十二条、第三十四条第一款规定之一的，由城市供水行政主管部门责令改正，可以处以三万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_1245f874bc44_41 : Rule :=
  ⟨"违反本条例第三十二条、第三十四条第一款规定之一的", "由城市供水行政主管部门责令改正，可以处以三万元以上五万元以下罚款", .rectify⟩
theorem rule_1245f874bc44_41 (e : Evidence) :
    inspectCase check_1245f874bc44_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1245f874bc44_41.situation = .yes ∧ e.responseScope check_1245f874bc44_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1245f874bc44_41.branch e = .yes ∧
    e.record check_1245f874bc44_41.branch check_1245f874bc44_41.response = .yes :=
  documented_iff check_1245f874bc44_41 e
example : tests check_1245f874bc44_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
