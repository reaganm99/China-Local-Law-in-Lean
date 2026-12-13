import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四十八条（节选）　违反本条例规定，在公共场所随地吐痰的，由县级以上人民政府城市管理行政执法部门或者其依法委托的单位依据《山西省禁止公共场所随地吐痰的规定》予以处罚。
处罚条件及认定核对
-/
def check_f2d790909ac1_48 : Rule :=
  ⟨"违反本条例规定，在公共场所随地吐痰的", "由县级以上人民政府城市管理行政执法部门或者其依法委托的单位依据《山西省禁止公共场所随地吐痰的规定》予以处罚", .impose⟩
theorem rule_f2d790909ac1_48 (e : Evidence) :
    inspectCase check_f2d790909ac1_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2d790909ac1_48.situation = .yes ∧ e.responseScope check_f2d790909ac1_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2d790909ac1_48.branch e = .yes ∧
    e.record check_f2d790909ac1_48.branch check_f2d790909ac1_48.response = .yes :=
  documented_iff check_f2d790909ac1_48 e
example : tests check_f2d790909ac1_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四十四条（节选）　违反本条例规定，生产、销售不符合国家标准的电动自行车或者非法改装、拼装、加装影响安全的装置的电动自行车及其设备装置的，由市场监督管理部门依法予以处罚。
处罚条件及认定核对
-/
def check_b2dfcd624314_44 : Rule :=
  ⟨"违反本条例规定，生产、销售不符合国家标准的电动自行车或者非法改装、拼装、加装影响安全的装置的电动自行车及其设备装置的", "由市场监督管理部门依法予以处罚", .impose⟩
theorem rule_b2dfcd624314_44 (e : Evidence) :
    inspectCase check_b2dfcd624314_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2dfcd624314_44.situation = .yes ∧ e.responseScope check_b2dfcd624314_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2dfcd624314_44.branch e = .yes ∧
    e.record check_b2dfcd624314_44.branch check_b2dfcd624314_44.response = .yes :=
  documented_iff check_b2dfcd624314_44 e
example : tests check_b2dfcd624314_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
