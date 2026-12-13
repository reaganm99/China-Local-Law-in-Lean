import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十五条（节选）　处罚满三次的，强制收容犬只并吊销《养犬登记证》。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_484b83c44705_25 : Rule :=
  ⟨"处罚满三次的", "强制收容犬只并吊销《养犬登记证》", .impose⟩
theorem rule_484b83c44705_25 (e : Evidence) :
    inspectCase check_484b83c44705_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_484b83c44705_25.situation = .yes ∧ e.responseScope check_484b83c44705_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_484b83c44705_25.branch e = .yes ∧
    e.record check_484b83c44705_25.branch check_484b83c44705_25.response = .yes :=
  documented_iff check_484b83c44705_25 e
example : tests check_484b83c44705_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第三十九条（节选）　拒不改正的，对违法行为单位处一千元罚款，对违法行为个人处五百元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_5f807ff1a5ba_39 : Rule :=
  ⟨"拒不改正的", "对违法行为单位处一千元罚款，对违法行为个人处五百元罚款", .impose⟩
theorem rule_5f807ff1a5ba_39 (e : Evidence) :
    inspectCase check_5f807ff1a5ba_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f807ff1a5ba_39.situation = .yes ∧ e.responseScope check_5f807ff1a5ba_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f807ff1a5ba_39.branch e = .yes ∧
    e.record check_5f807ff1a5ba_39.branch check_5f807ff1a5ba_39.response = .yes :=
  documented_iff check_5f807ff1a5ba_39 e
example : tests check_5f807ff1a5ba_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十二条（节选）　有违法所得的，没收违法所得；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_c9f258317277_42 : Rule :=
  ⟨"有违法所得的", "没收违法所得", .impose⟩
theorem rule_c9f258317277_42 (e : Evidence) :
    inspectCase check_c9f258317277_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c9f258317277_42.situation = .yes ∧ e.responseScope check_c9f258317277_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c9f258317277_42.branch e = .yes ∧
    e.record check_c9f258317277_42.branch check_c9f258317277_42.response = .yes :=
  documented_iff check_c9f258317277_42 e
example : tests check_c9f258317277_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第四十三条（节选）　公安机关、司法行政部门或者其他有关主管部门的工作人员在禁毒工作中有下列行为之一的，依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_cb6b65fc9be5_43 : Rule :=
  ⟨"公安机关、司法行政部门或者其他有关主管部门的工作人员在禁毒工作中有下列行为之一的", "依法给予处分", .discipline⟩
theorem rule_cb6b65fc9be5_43 (e : Evidence) :
    inspectCase check_cb6b65fc9be5_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb6b65fc9be5_43.situation = .yes ∧ e.responseScope check_cb6b65fc9be5_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb6b65fc9be5_43.branch e = .yes ∧
    e.record check_cb6b65fc9be5_43.branch check_cb6b65fc9be5_43.response = .yes :=
  documented_iff check_cb6b65fc9be5_43 e
example : tests check_cb6b65fc9be5_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十二条（节选）　按照本条例规定，以违法所得为基数实施处罚的，处罚金额不足2000元按照2000元处罚，无违法所得或者违法所得难以计算的，处2000元至10万元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f7b27afeea21_42 : Rule :=
  ⟨"按照本条例规定，以违法所得为基数实施处罚的，处罚金额不足2000元按照2000元处罚，无违法所得或者违法所得难以计算的", "处2000元至10万元罚款", .impose⟩
theorem rule_f7b27afeea21_42 (e : Evidence) :
    inspectCase check_f7b27afeea21_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7b27afeea21_42.situation = .yes ∧ e.responseScope check_f7b27afeea21_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7b27afeea21_42.branch e = .yes ∧
    e.record check_f7b27afeea21_42.branch check_f7b27afeea21_42.response = .yes :=
  documented_iff check_f7b27afeea21_42 e
example : tests check_f7b27afeea21_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十四条（节选）　非法安装警报器、标志灯具的，处2000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_44 : Rule :=
  ⟨"非法安装警报器、标志灯具的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_44 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_44.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_44.branch e = .yes ∧
    e.record check_f9cae2df8ec3_44.branch check_f9cae2df8ec3_44.response = .yes :=
  documented_iff check_f9cae2df8ec3_44 e
example : tests check_f9cae2df8ec3_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第四十七条（节选）　在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，公安机关交通管理部门责令行为人排除妨碍后拒不执行的，处2000元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_f9cae2df8ec3_47 : Rule :=
  ⟨"在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，公安机关交通管理部门责令行为人排除妨碍后拒不执行的", "处2000元罚款", .impose⟩
theorem rule_f9cae2df8ec3_47 (e : Evidence) :
    inspectCase check_f9cae2df8ec3_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9cae2df8ec3_47.situation = .yes ∧ e.responseScope check_f9cae2df8ec3_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9cae2df8ec3_47.branch e = .yes ∧
    e.record check_f9cae2df8ec3_47.branch check_f9cae2df8ec3_47.response = .yes :=
  documented_iff check_f9cae2df8ec3_47 e
example : tests check_f9cae2df8ec3_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
