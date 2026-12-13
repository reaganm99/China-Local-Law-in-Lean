import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十八条（节选）　建筑施工企业无图纸施工、不按照设计图纸施工或者擅自变更设计方案、图纸的，由县（市、区）住房和城乡建设主管部门责令停止施工，限期改正，并可处合同价款百分之二以上百分之四以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_714b3f54f059_38 : Rule :=
  ⟨"建筑施工企业无图纸施工、不按照设计图纸施工或者擅自变更设计方案、图纸的", "由县（市、区）住房和城乡建设主管部门责令停止施工，限期改正，并可处合同价款百分之二以上百分之四以下的罚款", .impose⟩
theorem rule_714b3f54f059_38 (e : Evidence) :
    inspectCase check_714b3f54f059_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_714b3f54f059_38.situation = .yes ∧ e.responseScope check_714b3f54f059_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_714b3f54f059_38.branch e = .yes ∧
    e.record check_714b3f54f059_38.branch check_714b3f54f059_38.response = .yes :=
  documented_iff check_714b3f54f059_38 e
example : tests check_714b3f54f059_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第三十五条（节选）　违反本规定第十四条规定，驾驶未悬挂临时通行标志或者临时通行标志有效期届满的不符合国家标准的电动自行车上道路行驶的，由公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_35 : Rule :=
  ⟨"违反本规定第十四条规定，驾驶未悬挂临时通行标志或者临时通行标志有效期届满的不符合国家标准的电动自行车上道路行驶的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_ea365291c51e_35 (e : Evidence) :
    inspectCase check_ea365291c51e_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_35.situation = .yes ∧ e.responseScope check_ea365291c51e_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_35.branch e = .yes ∧
    e.record check_ea365291c51e_35.branch check_ea365291c51e_35.response = .yes :=
  documented_iff check_ea365291c51e_35 e
example : tests check_ea365291c51e_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第三十七条（节选）　违反本规定第二十条规定，巡游出租车未按照规定停放的，由公安机关交通管理部门处一百五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_37 : Rule :=
  ⟨"违反本规定第二十条规定，巡游出租车未按照规定停放的", "由公安机关交通管理部门处一百五十元罚款", .impose⟩
theorem rule_ea365291c51e_37 (e : Evidence) :
    inspectCase check_ea365291c51e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_37.situation = .yes ∧ e.responseScope check_ea365291c51e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_37.branch e = .yes ∧
    e.record check_ea365291c51e_37.branch check_ea365291c51e_37.response = .yes :=
  documented_iff check_ea365291c51e_37 e
example : tests check_ea365291c51e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第三十八条（节选）　违反本规定第二十一条规定，摩托车不按照指定车道行驶的，由公安机关交通管理部门处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_38 : Rule :=
  ⟨"违反本规定第二十一条规定，摩托车不按照指定车道行驶的", "由公安机关交通管理部门处一百元罚款", .impose⟩
theorem rule_ea365291c51e_38 (e : Evidence) :
    inspectCase check_ea365291c51e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_38.situation = .yes ∧ e.responseScope check_ea365291c51e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_38.branch e = .yes ∧
    e.record check_ea365291c51e_38.branch check_ea365291c51e_38.response = .yes :=
  documented_iff check_ea365291c51e_38 e
example : tests check_ea365291c51e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十条（节选）　违反本规定第二十三条规定的，由公安机关交通管理部门参照摩托车进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_40 : Rule :=
  ⟨"违反本规定第二十三条规定的", "由公安机关交通管理部门参照摩托车进行处罚", .impose⟩
theorem rule_ea365291c51e_40 (e : Evidence) :
    inspectCase check_ea365291c51e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_40.situation = .yes ∧ e.responseScope check_ea365291c51e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_40.branch e = .yes ∧
    e.record check_ea365291c51e_40.branch check_ea365291c51e_40.response = .yes :=
  documented_iff check_ea365291c51e_40 e
example : tests check_ea365291c51e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十一条（节选）　违反本规定第二十四条规定的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_41 : Rule :=
  ⟨"违反本规定第二十四条规定的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_ea365291c51e_41 (e : Evidence) :
    inspectCase check_ea365291c51e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_41.situation = .yes ∧ e.responseScope check_ea365291c51e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_41.branch e = .yes ∧
    e.record check_ea365291c51e_41.branch check_ea365291c51e_41.response = .yes :=
  documented_iff check_ea365291c51e_41 e
example : tests check_ea365291c51e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十二条（节选）　违反本规定第二十五条第一项规定的，由公安机关交通管理部门处五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_42 : Rule :=
  ⟨"违反本规定第二十五条第一项规定的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_ea365291c51e_42 (e : Evidence) :
    inspectCase check_ea365291c51e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_42.situation = .yes ∧ e.responseScope check_ea365291c51e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_42.branch e = .yes ∧
    e.record check_ea365291c51e_42.branch check_ea365291c51e_42.response = .yes :=
  documented_iff check_ea365291c51e_42 e
example : tests check_ea365291c51e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十三条（节选）　违反本规定第二十六条第一至三项规定的，由公安机关交通管理部门处一百五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_43 : Rule :=
  ⟨"违反本规定第二十六条第一至三项规定的", "由公安机关交通管理部门处一百五十元罚款", .impose⟩
theorem rule_ea365291c51e_43 (e : Evidence) :
    inspectCase check_ea365291c51e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_43.situation = .yes ∧ e.responseScope check_ea365291c51e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_43.branch e = .yes ∧
    e.record check_ea365291c51e_43.branch check_ea365291c51e_43.response = .yes :=
  documented_iff check_ea365291c51e_43 e
example : tests check_ea365291c51e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十四条（节选）　违反本规定第二十七条规定，不按照告示牌的要求驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门处一百五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_44 : Rule :=
  ⟨"违反本规定第二十七条规定，不按照告示牌的要求驶离，妨碍其他车辆、行人通行的", "由公安机关交通管理部门处一百五十元罚款", .impose⟩
theorem rule_ea365291c51e_44 (e : Evidence) :
    inspectCase check_ea365291c51e_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_44.situation = .yes ∧ e.responseScope check_ea365291c51e_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_44.branch e = .yes ∧
    e.record check_ea365291c51e_44.branch check_ea365291c51e_44.response = .yes :=
  documented_iff check_ea365291c51e_44 e
example : tests check_ea365291c51e_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十六条（节选）　违反本规定第二十九条规定的，由公安机关交通管理部门、城市管理主管部门根据各自职责，依照道路交通安全法律法规的规定和本规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ea365291c51e_46 : Rule :=
  ⟨"违反本规定第二十九条规定的", "由公安机关交通管理部门、城市管理主管部门根据各自职责，依照道路交通安全法律法规的规定和本规定进行处罚", .impose⟩
theorem rule_ea365291c51e_46 (e : Evidence) :
    inspectCase check_ea365291c51e_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea365291c51e_46.situation = .yes ∧ e.responseScope check_ea365291c51e_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea365291c51e_46.branch e = .yes ∧
    e.record check_ea365291c51e_46.branch check_ea365291c51e_46.response = .yes :=
  documented_iff check_ea365291c51e_46 e
example : tests check_ea365291c51e_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十八条（节选）　违反本条例第二十三条第一项至第六项、第十项至第十二项规定的，依照《中华人民共和国道路交通安全法》《中华人民共和国消防法》，国务院《城市市容和环境卫生管理条例》和《赣州市城市管理条例》《赣州市城市道路车辆通行管理规定》等法律、法规的相关规定处罚。
明示条件分句·处理依据转引核对
-/
def check_f0eecf66679a_38 : Rule :=
  ⟨"违反本条例第二十三条第一项至第六项、第十项至第十二项规定的", "依照《中华人民共和国道路交通安全法》《中华人民共和国消防法》，国务院《城市市容和环境卫生管理条例》和《赣州市城市管理条例》《赣州市城市道路车辆通行管理规定》等法律、法规的相关规定处罚", .refer⟩
theorem rule_f0eecf66679a_38 (e : Evidence) :
    inspectCase check_f0eecf66679a_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0eecf66679a_38.situation = .yes ∧ e.responseScope check_f0eecf66679a_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0eecf66679a_38.branch e = .yes ∧
    e.record check_f0eecf66679a_38.branch check_f0eecf66679a_38.response = .yes :=
  documented_iff check_f0eecf66679a_38 e
example : tests check_f0eecf66679a_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第四十二条（节选）　违反本条例第二十五条规定的，依照《中华人民共和国野生动物保护法》《江西省实施〈中华人民共和国野生动物保护法〉办法》等法律、法规的相关规定处罚。
明示条件分句·处理依据转引核对
-/
def check_f0eecf66679a_42 : Rule :=
  ⟨"违反本条例第二十五条规定的", "依照《中华人民共和国野生动物保护法》《江西省实施〈中华人民共和国野生动物保护法〉办法》等法律、法规的相关规定处罚", .refer⟩
theorem rule_f0eecf66679a_42 (e : Evidence) :
    inspectCase check_f0eecf66679a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0eecf66679a_42.situation = .yes ∧ e.responseScope check_f0eecf66679a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0eecf66679a_42.branch e = .yes ∧
    e.record check_f0eecf66679a_42.branch check_f0eecf66679a_42.response = .yes :=
  documented_iff check_f0eecf66679a_42 e
example : tests check_f0eecf66679a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
