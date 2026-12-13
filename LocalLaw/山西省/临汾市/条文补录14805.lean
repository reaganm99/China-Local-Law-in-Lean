import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_d0f08edf5771_24 : Rule :=
  ⟨"违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_d0f08edf5771_24 (e : Evidence) :
    inspectCase check_d0f08edf5771_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0f08edf5771_24.situation = .yes ∧ e.responseScope check_d0f08edf5771_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0f08edf5771_24.branch e = .yes ∧
    e.record check_d0f08edf5771_24.branch check_d0f08edf5771_24.response = .yes :=
  documented_iff check_d0f08edf5771_24 e
example : tests check_d0f08edf5771_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二十五条（节选）　国家机关工作人员在岩溶泉域水资源保护管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_d0f08edf5771_25 : Rule :=
  ⟨"国家机关工作人员在岩溶泉域水资源保护管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_d0f08edf5771_25 (e : Evidence) :
    inspectCase check_d0f08edf5771_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0f08edf5771_25.situation = .yes ∧ e.responseScope check_d0f08edf5771_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0f08edf5771_25.branch e = .yes ∧
    e.record check_d0f08edf5771_25.branch check_d0f08edf5771_25.response = .yes :=
  documented_iff check_d0f08edf5771_25 e
example : tests check_d0f08edf5771_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_8fd637efd0d6_26 : Rule :=
  ⟨"违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_8fd637efd0d6_26 (e : Evidence) :
    inspectCase check_8fd637efd0d6_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fd637efd0d6_26.situation = .yes ∧ e.responseScope check_8fd637efd0d6_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fd637efd0d6_26.branch e = .yes ∧
    e.record check_8fd637efd0d6_26.branch check_8fd637efd0d6_26.response = .yes :=
  documented_iff check_8fd637efd0d6_26 e
example : tests check_8fd637efd0d6_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第二十八条（节选）　国家机关工作人员在海绵城市规划、建设、管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_8fd637efd0d6_28 : Rule :=
  ⟨"国家机关工作人员在海绵城市规划、建设、管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_8fd637efd0d6_28 (e : Evidence) :
    inspectCase check_8fd637efd0d6_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fd637efd0d6_28.situation = .yes ∧ e.responseScope check_8fd637efd0d6_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fd637efd0d6_28.branch e = .yes ∧
    e.record check_8fd637efd0d6_28.branch check_8fd637efd0d6_28.response = .yes :=
  documented_iff check_8fd637efd0d6_28 e
example : tests check_8fd637efd0d6_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
