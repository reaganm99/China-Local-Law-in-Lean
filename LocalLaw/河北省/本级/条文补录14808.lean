import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第三十三条（节选）　违反本条例规定，未按照规定缴纳散装水泥专项资金的，由县级以上人民政府散装水泥行政主管部门责令限期缴纳；拒不缴纳的，处以应当缴纳散装水泥专项资金一倍以上二倍以下罚款。
责令事项及前提核对
-/
def check_9a942f8bab6c_33 : Rule :=
  ⟨"违反本条例规定，未按照规定缴纳散装水泥专项资金的", "由县级以上人民政府散装水泥行政主管部门责令限期缴纳", .rectify⟩
theorem rule_9a942f8bab6c_33 (e : Evidence) :
    inspectCase check_9a942f8bab6c_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a942f8bab6c_33.situation = .yes ∧ e.responseScope check_9a942f8bab6c_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a942f8bab6c_33.branch e = .yes ∧
    e.record check_9a942f8bab6c_33.branch check_9a942f8bab6c_33.response = .yes :=
  documented_iff check_9a942f8bab6c_33 e
example : tests check_9a942f8bab6c_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五十九条（节选）　违反本条例规定的行为，其他有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_b321c6bf1871_59 : Rule :=
  ⟨"违反本条例规定的行为，其他有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_b321c6bf1871_59 (e : Evidence) :
    inspectCase check_b321c6bf1871_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b321c6bf1871_59.situation = .yes ∧ e.responseScope check_b321c6bf1871_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b321c6bf1871_59.branch e = .yes ∧
    e.record check_b321c6bf1871_59.branch check_b321c6bf1871_59.response = .yes :=
  documented_iff check_b321c6bf1871_59 e
example : tests check_b321c6bf1871_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规对处罚已有规定的，从其规定。
处理依据转引核对
-/
def check_4797477adf6c_60 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规对处罚已有规定的", "从其规定", .refer⟩
theorem rule_4797477adf6c_60 (e : Evidence) :
    inspectCase check_4797477adf6c_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4797477adf6c_60.situation = .yes ∧ e.responseScope check_4797477adf6c_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4797477adf6c_60.branch e = .yes ∧
    e.record check_4797477adf6c_60.branch check_4797477adf6c_60.response = .yes :=
  documented_iff check_4797477adf6c_60 e
example : tests check_4797477adf6c_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第九十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_907bf1a50a3d_99 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_907bf1a50a3d_99 (e : Evidence) :
    inspectCase check_907bf1a50a3d_99 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_907bf1a50a3d_99.situation = .yes ∧ e.responseScope check_907bf1a50a3d_99.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_907bf1a50a3d_99.branch e = .yes ∧
    e.record check_907bf1a50a3d_99.branch check_907bf1a50a3d_99.response = .yes :=
  documented_iff check_907bf1a50a3d_99 e
example : tests check_907bf1a50a3d_99 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
