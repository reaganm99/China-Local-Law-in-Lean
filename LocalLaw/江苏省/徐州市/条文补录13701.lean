import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第五十一条（节选）　违反本条例其他规定，《江苏省城乡供水条例》已设定行政处罚的，依照该条例予以处罚。
处理依据转引核对
-/
def check_150bbff7aa16_51 : Rule :=
  ⟨"违反本条例其他规定，《江苏省城乡供水条例》已设定行政处罚的", "依照该条例予以处罚", .refer⟩
theorem rule_150bbff7aa16_51 (e : Evidence) :
    inspectCase check_150bbff7aa16_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_150bbff7aa16_51.situation = .yes ∧ e.responseScope check_150bbff7aa16_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_150bbff7aa16_51.branch e = .yes ∧
    e.record check_150bbff7aa16_51.branch check_150bbff7aa16_51.response = .yes :=
  documented_iff check_150bbff7aa16_51 e
example : tests check_150bbff7aa16_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文节选
第十五条（节选）　未依法获得批准占用景区国有建设用地或者改变其规划用途的，依照相关法律、法规规定予以处罚。
处理依据转引核对
-/
def check_60a15d8de365_15 : Rule :=
  ⟨"未依法获得批准占用景区国有建设用地或者改变其规划用途的", "依照相关法律、法规规定予以处罚", .refer⟩
theorem rule_60a15d8de365_15 (e : Evidence) :
    inspectCase check_60a15d8de365_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60a15d8de365_15.situation = .yes ∧ e.responseScope check_60a15d8de365_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60a15d8de365_15.branch e = .yes ∧
    e.record check_60a15d8de365_15.branch check_60a15d8de365_15.response = .yes :=
  documented_iff check_60a15d8de365_15 e
example : tests check_60a15d8de365_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第三十四条（节选）　市、县（市）、区农业农村主管部门和镇人民政府（街道办事处）有关机构及其工作人员，在村集体经济组织财务监督管理工作中玩忽职守、滥用职权、徇私舞弊的，对单位给予通报，对负有直接责任的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_430f518651dd_34 : Rule :=
  ⟨"市、县（市）、区农业农村主管部门和镇人民政府（街道办事处）有关机构及其工作人员，在村集体经济组织财务监督管理工作中玩忽职守、滥用职权、徇私舞弊的", "对单位给予通报，对负有直接责任的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_430f518651dd_34 (e : Evidence) :
    inspectCase check_430f518651dd_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_430f518651dd_34.situation = .yes ∧ e.responseScope check_430f518651dd_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_430f518651dd_34.branch e = .yes ∧
    e.record check_430f518651dd_34.branch check_430f518651dd_34.response = .yes :=
  documented_iff check_430f518651dd_34 e
example : tests check_430f518651dd_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第五十八条（节选）　对违反本条例规定的行为，法规、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_87418de26d2b_58 : Rule :=
  ⟨"对违反本条例规定的行为，法规、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_87418de26d2b_58 (e : Evidence) :
    inspectCase check_87418de26d2b_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_87418de26d2b_58.situation = .yes ∧ e.responseScope check_87418de26d2b_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_87418de26d2b_58.branch e = .yes ∧
    e.record check_87418de26d2b_58.branch check_87418de26d2b_58.response = .yes :=
  documented_iff check_87418de26d2b_58 e
example : tests check_87418de26d2b_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
