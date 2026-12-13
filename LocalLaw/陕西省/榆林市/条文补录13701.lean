import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三十四条（节选）　违反本条例第十二条规定，新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，未按规定最低数量配建、增建停车场的，由自然资源规划部门依照有关法律、法规处罚，并责令其补建。
责令事项及前提核对
-/
def check_1e93dbdc540a_34 : Rule :=
  ⟨"违反本条例第十二条规定，新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，未按规定最低数量配建、增建停车场的", "由自然资源规划部门依照有关法律、法规处罚，并责令其补建", .rectify⟩
theorem rule_1e93dbdc540a_34 (e : Evidence) :
    inspectCase check_1e93dbdc540a_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e93dbdc540a_34.situation = .yes ∧ e.responseScope check_1e93dbdc540a_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e93dbdc540a_34.branch e = .yes ∧
    e.record check_1e93dbdc540a_34.branch check_1e93dbdc540a_34.response = .yes :=
  documented_iff check_1e93dbdc540a_34 e
example : tests check_1e93dbdc540a_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第三十二条（节选）　（二）排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全的，由文物行政部门依照有关法律法规予以处罚；造成破坏生态环境的，由生态环境行政部门依照有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_e57a31b82af3_32 : Rule :=
  ⟨"（二）排放污水、挖砂取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全的", "由文物行政部门依照有关法律法规予以处罚", .impose⟩
theorem rule_e57a31b82af3_32 (e : Evidence) :
    inspectCase check_e57a31b82af3_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e57a31b82af3_32.situation = .yes ∧ e.responseScope check_e57a31b82af3_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e57a31b82af3_32.branch e = .yes ∧
    e.record check_e57a31b82af3_32.branch check_e57a31b82af3_32.response = .yes :=
  documented_iff check_e57a31b82af3_32 e
example : tests check_e57a31b82af3_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
