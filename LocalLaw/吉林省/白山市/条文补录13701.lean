import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二十四条（节选）　损坏环境卫生设施的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_042c20f82110_24 : Rule :=
  ⟨"损坏环境卫生设施的", "依法承担赔偿责任", .compensate⟩
theorem rule_042c20f82110_24 (e : Evidence) :
    inspectCase check_042c20f82110_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_042c20f82110_24.situation = .yes ∧ e.responseScope check_042c20f82110_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_042c20f82110_24.branch e = .yes ∧
    e.record check_042c20f82110_24.branch check_042c20f82110_24.response = .yes :=
  documented_iff check_042c20f82110_24 e
example : tests check_042c20f82110_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第十七条（节选）　违反本条例规定，侵占、破坏室外公共体育设施的，由体育主管部门会同有关部门予以制止，责令改正，并可处实际损失五倍以下的罚款。
责令事项及前提核对
-/
def check_c542d4b2f023_17 : Rule :=
  ⟨"违反本条例规定，侵占、破坏室外公共体育设施的", "由体育主管部门会同有关部门予以制止，责令改正，并可处实际损失五倍以下的罚款", .rectify⟩
theorem rule_c542d4b2f023_17 (e : Evidence) :
    inspectCase check_c542d4b2f023_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c542d4b2f023_17.situation = .yes ∧ e.responseScope check_c542d4b2f023_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c542d4b2f023_17.branch e = .yes ∧
    e.record check_c542d4b2f023_17.branch check_c542d4b2f023_17.response = .yes :=
  documented_iff check_c542d4b2f023_17 e
example : tests check_c542d4b2f023_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
