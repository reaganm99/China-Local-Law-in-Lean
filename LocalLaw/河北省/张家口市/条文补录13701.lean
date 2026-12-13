import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第四十五条（节选）　其他违反本条例规定的行为，本条例未作出处罚的，依照相关法律、法规的处罚规定执行。
处理依据转引核对
-/
def check_7241e41a0088_45 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚的", "依照相关法律、法规的处罚规定执行", .refer⟩
theorem rule_7241e41a0088_45 (e : Evidence) :
    inspectCase check_7241e41a0088_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7241e41a0088_45.situation = .yes ∧ e.responseScope check_7241e41a0088_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7241e41a0088_45.branch e = .yes ∧
    e.record check_7241e41a0088_45.branch check_7241e41a0088_45.response = .yes :=
  documented_iff check_7241e41a0088_45 e
example : tests check_7241e41a0088_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第三十九条（节选）　其他违反本条例规定的行为，本条例未作出处罚规定的，依照相关法律、法规的规定执行。
处理依据转引核对
-/
def check_8b7e3df0e11c_39 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚规定的", "依照相关法律、法规的规定执行", .refer⟩
theorem rule_8b7e3df0e11c_39 (e : Evidence) :
    inspectCase check_8b7e3df0e11c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b7e3df0e11c_39.situation = .yes ∧ e.responseScope check_8b7e3df0e11c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b7e3df0e11c_39.branch e = .yes ∧
    e.record check_8b7e3df0e11c_39.branch check_8b7e3df0e11c_39.response = .yes :=
  documented_iff check_8b7e3df0e11c_39 e
example : tests check_8b7e3df0e11c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第四十一条（节选）　其他违反本条例规定的行为，本条例未作出处罚规定的，依照相关法律、法规的处罚规定执行。
处理依据转引核对
-/
def check_7ffe1730425c_41 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚规定的", "依照相关法律、法规的处罚规定执行", .refer⟩
theorem rule_7ffe1730425c_41 (e : Evidence) :
    inspectCase check_7ffe1730425c_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ffe1730425c_41.situation = .yes ∧ e.responseScope check_7ffe1730425c_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ffe1730425c_41.branch e = .yes ∧
    e.record check_7ffe1730425c_41.branch check_7ffe1730425c_41.response = .yes :=
  documented_iff check_7ffe1730425c_41 e
example : tests check_7ffe1730425c_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第四十五条（节选）　违反本条例规定的其他行为，依据有关法律法规的规定处罚。
处理依据转引核对
-/
def check_2d43a677dec4_45 : Rule :=
  ⟨"违反本条例规定的其他行为", "依据有关法律法规的规定处罚", .refer⟩
theorem rule_2d43a677dec4_45 (e : Evidence) :
    inspectCase check_2d43a677dec4_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2d43a677dec4_45.situation = .yes ∧ e.responseScope check_2d43a677dec4_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2d43a677dec4_45.branch e = .yes ∧
    e.record check_2d43a677dec4_45.branch check_2d43a677dec4_45.response = .yes :=
  documented_iff check_2d43a677dec4_45 e
example : tests check_2d43a677dec4_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第七十一条（节选）　其他违反本条例规定的行为，本条例未作出处罚的，依照相关法律、法规的处罚规定执行。
处理依据转引核对
-/
def check_499e39475d2a_71 : Rule :=
  ⟨"其他违反本条例规定的行为，本条例未作出处罚的", "依照相关法律、法规的处罚规定执行", .refer⟩
theorem rule_499e39475d2a_71 (e : Evidence) :
    inspectCase check_499e39475d2a_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_499e39475d2a_71.situation = .yes ∧ e.responseScope check_499e39475d2a_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_499e39475d2a_71.branch e = .yes ∧
    e.record check_499e39475d2a_71.branch check_499e39475d2a_71.response = .yes :=
  documented_iff check_499e39475d2a_71 e
example : tests check_499e39475d2a_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
