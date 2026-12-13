import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第三十四条（节选）　本条例规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_b5a4d57e07a4_34 : Rule :=
  ⟨"本条例规定的违法行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .refer⟩
theorem rule_b5a4d57e07a4_34 (e : Evidence) :
    inspectCase check_b5a4d57e07a4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5a4d57e07a4_34.situation = .yes ∧ e.responseScope check_b5a4d57e07a4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5a4d57e07a4_34.branch e = .yes ∧
    e.record check_b5a4d57e07a4_34.branch check_b5a4d57e07a4_34.response = .yes :=
  documented_iff check_b5a4d57e07a4_34 e
example : tests check_b5a4d57e07a4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三十七条（节选）　违反本条例第二十四条规定，乡村民宿工作人员未按照有关规定对住客进行登记并上报的，由公安机关依照有关法律、法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c97512fdbe0e_37 : Rule :=
  ⟨"违反本条例第二十四条规定，乡村民宿工作人员未按照有关规定对住客进行登记并上报的", "由公安机关依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_c97512fdbe0e_37 (e : Evidence) :
    inspectCase check_c97512fdbe0e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c97512fdbe0e_37.situation = .yes ∧ e.responseScope check_c97512fdbe0e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c97512fdbe0e_37.branch e = .yes ∧
    e.record check_c97512fdbe0e_37.branch check_c97512fdbe0e_37.response = .yes :=
  documented_iff check_c97512fdbe0e_37 e
example : tests check_c97512fdbe0e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
