import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三十一条（节选）　供热单位违反本条例第二十八条第一项、第二项、第三项、第四项规定的，由县（市）人民政府住房和城乡建设行政主管部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_81004d15fdac_31 : Rule :=
  ⟨"供热单位违反本条例第二十八条第一项、第二项、第三项、第四项规定的", "由县（市）人民政府住房和城乡建设行政主管部门给予警告，责令限期改正", .impose⟩
theorem rule_81004d15fdac_31 (e : Evidence) :
    inspectCase check_81004d15fdac_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81004d15fdac_31.situation = .yes ∧ e.responseScope check_81004d15fdac_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81004d15fdac_31.branch e = .yes ∧
    e.record check_81004d15fdac_31.branch check_81004d15fdac_31.response = .yes :=
  documented_iff check_81004d15fdac_31 e
example : tests check_81004d15fdac_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十五条（节选）　违反本条例第十八条第三款规定，擅自设置、撤除道路临时停车泊位、损毁泊位标志标线或者将停车泊位据为专用的，由县（市）人民政府公安机关交通管理部门责令停止违法行为，恢复原状，并处二百元以上二千元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2801b7164ddf_35 : Rule :=
  ⟨"违反本条例第十八条第三款规定，擅自设置、撤除道路临时停车泊位、损毁泊位标志标线或者将停车泊位据为专用的", "由县（市）人民政府公安机关交通管理部门责令停止违法行为，恢复原状，并处二百元以上二千元以下罚款", .impose⟩
theorem rule_2801b7164ddf_35 (e : Evidence) :
    inspectCase check_2801b7164ddf_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2801b7164ddf_35.situation = .yes ∧ e.responseScope check_2801b7164ddf_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2801b7164ddf_35.branch e = .yes ∧
    e.record check_2801b7164ddf_35.branch check_2801b7164ddf_35.response = .yes :=
  documented_iff check_2801b7164ddf_35 e
example : tests check_2801b7164ddf_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三十八条（节选）　违反本条例第二十七条规定，擅自在城市道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放和行人通行，擅自设置停车泊位或者利用公共免费停车泊位收取费用的，由县（市）人民政府公安机关交通管理部门和城市管理主管部门根据各自权限责令限期改正，并处二百元以上二千元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2801b7164ddf_38 : Rule :=
  ⟨"违反本条例第二十七条规定，擅自在城市道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放和行人通行，擅自设置停车泊位或者利用公共免费停车泊位收取费用的", "由县（市）人民政府公安机关交通管理部门和城市管理主管部门根据各自权限责令限期改正，并处二百元以上二千元以下罚款", .impose⟩
theorem rule_2801b7164ddf_38 (e : Evidence) :
    inspectCase check_2801b7164ddf_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2801b7164ddf_38.situation = .yes ∧ e.responseScope check_2801b7164ddf_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2801b7164ddf_38.branch e = .yes ∧
    e.record check_2801b7164ddf_38.branch check_2801b7164ddf_38.response = .yes :=
  documented_iff check_2801b7164ddf_38 e
example : tests check_2801b7164ddf_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
