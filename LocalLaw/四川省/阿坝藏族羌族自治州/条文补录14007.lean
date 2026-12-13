import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第三十四条（节选）　违反本条例有关规定实施不文明行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_14bbec03dc81_34 : Rule :=
  ⟨"违反本条例有关规定实施不文明行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_14bbec03dc81_34 (e : Evidence) :
    inspectCase check_14bbec03dc81_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14bbec03dc81_34.situation = .yes ∧ e.responseScope check_14bbec03dc81_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14bbec03dc81_34.branch e = .yes ∧
    e.record check_14bbec03dc81_34.branch check_14bbec03dc81_34.response = .yes :=
  documented_iff check_14bbec03dc81_34 e
example : tests check_14bbec03dc81_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_af0ef165764b_30 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_af0ef165764b_30 (e : Evidence) :
    inspectCase check_af0ef165764b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af0ef165764b_30.situation = .yes ∧ e.responseScope check_af0ef165764b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af0ef165764b_30.branch e = .yes ∧
    e.record check_af0ef165764b_30.branch check_af0ef165764b_30.response = .yes :=
  documented_iff check_af0ef165764b_30 e
example : tests check_af0ef165764b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《阿坝藏族羌族自治州文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017350764a184d8e
原文节选
第三十一条（节选）　文物行政部门、相关部门及其行政执法人员在履行职责过程中滥用职权、玩忽职守、徇私舞弊的，由有权机关按照管理权限对主管人员和其他直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_af0ef165764b_31 : Rule :=
  ⟨"文物行政部门、相关部门及其行政执法人员在履行职责过程中滥用职权、玩忽职守、徇私舞弊的", "由有权机关按照管理权限对主管人员和其他直接责任人员依法给予政务处分", .discipline⟩
theorem rule_af0ef165764b_31 (e : Evidence) :
    inspectCase check_af0ef165764b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af0ef165764b_31.situation = .yes ∧ e.responseScope check_af0ef165764b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af0ef165764b_31.branch e = .yes ∧
    e.record check_af0ef165764b_31.branch check_af0ef165764b_31.response = .yes :=
  documented_iff check_af0ef165764b_31 e
example : tests check_af0ef165764b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_16a9b8ecc40f_46 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_16a9b8ecc40f_46 (e : Evidence) :
    inspectCase check_16a9b8ecc40f_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16a9b8ecc40f_46.situation = .yes ∧ e.responseScope check_16a9b8ecc40f_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16a9b8ecc40f_46.branch e = .yes ∧
    e.record check_16a9b8ecc40f_46.branch check_16a9b8ecc40f_46.response = .yes :=
  documented_iff check_16a9b8ecc40f_46 e
example : tests check_16a9b8ecc40f_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第五十条（节选）　违反本条例第二十四条规定，破坏和侵占森林草原防火通道、标识标牌、瞭望台（塔）、隔离带等设施设备的，依法赔偿损失，由县级以上地方人民政府林业和草原行政主管部门责令停止违法行为，对个人处五百元以上两千元以下罚款，对单位处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_16a9b8ecc40f_50 : Rule :=
  ⟨"违反本条例第二十四条规定，破坏和侵占森林草原防火通道、标识标牌、瞭望台（塔）、隔离带等设施设备的", "依法赔偿损失，由县级以上地方人民政府林业和草原行政主管部门责令停止违法行为，对个人处五百元以上两千元以下罚款，对单位处一万元以上三万元以下罚款", .rectify⟩
theorem rule_16a9b8ecc40f_50 (e : Evidence) :
    inspectCase check_16a9b8ecc40f_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16a9b8ecc40f_50.situation = .yes ∧ e.responseScope check_16a9b8ecc40f_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16a9b8ecc40f_50.branch e = .yes ∧
    e.record check_16a9b8ecc40f_50.branch check_16a9b8ecc40f_50.response = .yes :=
  documented_iff check_16a9b8ecc40f_50 e
example : tests check_16a9b8ecc40f_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_2f393b72f51d_31 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_2f393b72f51d_31 (e : Evidence) :
    inspectCase check_2f393b72f51d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2f393b72f51d_31.situation = .yes ∧ e.responseScope check_2f393b72f51d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2f393b72f51d_31.branch e = .yes ∧
    e.record check_2f393b72f51d_31.branch check_2f393b72f51d_31.response = .yes :=
  documented_iff check_2f393b72f51d_31 e
example : tests check_2f393b72f51d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
