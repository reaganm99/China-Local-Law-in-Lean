import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第三十八条（节选）　违反本条例第二十一条规定，装载危险品的车辆进入非专用停车场的，由公安机关依照有关法律法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e342a16ff523_38 : Rule :=
  ⟨"违反本条例第二十一条规定，装载危险品的车辆进入非专用停车场的", "由公安机关依照有关法律法规予以处罚", .impose⟩
theorem rule_e342a16ff523_38 (e : Evidence) :
    inspectCase check_e342a16ff523_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e342a16ff523_38.situation = .yes ∧ e.responseScope check_e342a16ff523_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e342a16ff523_38.branch e = .yes ∧
    e.record check_e342a16ff523_38.branch check_e342a16ff523_38.response = .yes :=
  documented_iff check_e342a16ff523_38 e
example : tests check_e342a16ff523_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十九条（节选）　违法建设工程严重影响城市规划的，限期拆除或没收违法建筑物、构筑物和其他设施；
明示条件分句·处罚条件及认定核对
-/
def check_2665932de1b0_49 : Rule :=
  ⟨"违法建设工程严重影响城市规划的", "限期拆除或没收违法建筑物、构筑物和其他设施", .impose⟩
theorem rule_2665932de1b0_49 (e : Evidence) :
    inspectCase check_2665932de1b0_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2665932de1b0_49.situation = .yes ∧ e.responseScope check_2665932de1b0_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2665932de1b0_49.branch e = .yes ∧
    e.record check_2665932de1b0_49.branch check_2665932de1b0_49.response = .yes :=
  documented_iff check_2665932de1b0_49 e
example : tests check_2665932de1b0_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第五十条（节选）　临时建设工程逾期不拆除，或在使用期限内因城市规划建设需要拆除而拒不执行的，除由市、自治县（区）城市规划行政主管部门责令限期拆除，并按建筑面积每平方米每日1元计算处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2665932de1b0_50 : Rule :=
  ⟨"临时建设工程逾期不拆除，或在使用期限内因城市规划建设需要拆除而拒不执行的", "除由市、自治县（区）城市规划行政主管部门责令限期拆除，并按建筑面积每平方米每日1元计算处以罚款", .impose⟩
theorem rule_2665932de1b0_50 (e : Evidence) :
    inspectCase check_2665932de1b0_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2665932de1b0_50.situation = .yes ∧ e.responseScope check_2665932de1b0_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2665932de1b0_50.branch e = .yes ∧
    e.record check_2665932de1b0_50.branch check_2665932de1b0_50.response = .yes :=
  documented_iff check_2665932de1b0_50 e
example : tests check_2665932de1b0_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第三十条（节选）　违反本条例第二十条规定，擅自拆除、损毁或变卖具有历史价值的退产设备的，由本溪湖工业遗产群保护管理机构给予警告，并责令停止违法行为、限期恢复原状或者采取其他补救措施；
明示条件分句·处罚条件及认定核对
-/
def check_316188302870_30 : Rule :=
  ⟨"违反本条例第二十条规定，擅自拆除、损毁或变卖具有历史价值的退产设备的", "由本溪湖工业遗产群保护管理机构给予警告，并责令停止违法行为、限期恢复原状或者采取其他补救措施", .impose⟩
theorem rule_316188302870_30 (e : Evidence) :
    inspectCase check_316188302870_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_316188302870_30.situation = .yes ∧ e.responseScope check_316188302870_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_316188302870_30.branch e = .yes ∧
    e.record check_316188302870_30.branch check_316188302870_30.response = .yes :=
  documented_iff check_316188302870_30 e
example : tests check_316188302870_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
