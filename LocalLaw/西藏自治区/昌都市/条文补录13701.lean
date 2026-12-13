import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第三十二条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e4ea37d0610d_32 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_e4ea37d0610d_32 (e : Evidence) :
    inspectCase check_e4ea37d0610d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4ea37d0610d_32.situation = .yes ∧ e.responseScope check_e4ea37d0610d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4ea37d0610d_32.branch e = .yes ∧
    e.record check_e4ea37d0610d_32.branch check_e4ea37d0610d_32.response = .yes :=
  documented_iff check_e4ea37d0610d_32 e
example : tests check_e4ea37d0610d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第三十三条（节选）　违反本条例规定，实施不文明行为，情节恶劣的，有关部门、单位在依法予以行政处罚的同时，可以将行政处罚决定书抄送其所在单位或者村（居）民委员会。
处罚条件及认定核对
-/
def check_e4ea37d0610d_33 : Rule :=
  ⟨"违反本条例规定，实施不文明行为，情节恶劣的", "有关部门、单位在依法予以行政处罚的同时，可以将行政处罚决定书抄送其所在单位或者村（居）民委员会", .impose⟩
theorem rule_e4ea37d0610d_33 (e : Evidence) :
    inspectCase check_e4ea37d0610d_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4ea37d0610d_33.situation = .yes ∧ e.responseScope check_e4ea37d0610d_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4ea37d0610d_33.branch e = .yes ∧
    e.record check_e4ea37d0610d_33.branch check_e4ea37d0610d_33.response = .yes :=
  documented_iff check_e4ea37d0610d_33 e
example : tests check_e4ea37d0610d_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第三十六条（节选）　违反本条例规定，本条例未规定处罚的行为，其他法律法规已有规定的，从其规定。
处理依据转引核对
-/
def check_4524668c2df9_36 : Rule :=
  ⟨"违反本条例规定，本条例未规定处罚的行为，其他法律法规已有规定的", "从其规定", .refer⟩
theorem rule_4524668c2df9_36 (e : Evidence) :
    inspectCase check_4524668c2df9_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4524668c2df9_36.situation = .yes ∧ e.responseScope check_4524668c2df9_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4524668c2df9_36.branch e = .yes ∧
    e.record check_4524668c2df9_36.branch check_4524668c2df9_36.response = .yes :=
  documented_iff check_4524668c2df9_36 e
example : tests check_4524668c2df9_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
