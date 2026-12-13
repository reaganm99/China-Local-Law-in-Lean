import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第二十四条（节选）　违反本条例规定的其他行为，按照《中华人民共和国食品安全法》等法律法规规定，予以处罚。
处理依据转引核对
-/
def check_0cfe4cb3aca7_24 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照《中华人民共和国食品安全法》等法律法规规定，予以处罚", .refer⟩
theorem rule_0cfe4cb3aca7_24 (e : Evidence) :
    inspectCase check_0cfe4cb3aca7_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cfe4cb3aca7_24.situation = .yes ∧ e.responseScope check_0cfe4cb3aca7_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cfe4cb3aca7_24.branch e = .yes ∧
    e.record check_0cfe4cb3aca7_24.branch check_0cfe4cb3aca7_24.response = .yes :=
  documented_iff check_0cfe4cb3aca7_24 e
example : tests check_0cfe4cb3aca7_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十四条（节选）　建设、设计、施工、监理等单位违反本条例相关规定的，依据《中华人民共和国建筑法》《建设工程质量管理条例》等相关法律法规予以处罚。
处理依据转引核对
-/
def check_4c81fa3ef5d0_24 : Rule :=
  ⟨"建设、设计、施工、监理等单位违反本条例相关规定的", "依据《中华人民共和国建筑法》《建设工程质量管理条例》等相关法律法规予以处罚", .refer⟩
theorem rule_4c81fa3ef5d0_24 (e : Evidence) :
    inspectCase check_4c81fa3ef5d0_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c81fa3ef5d0_24.situation = .yes ∧ e.responseScope check_4c81fa3ef5d0_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c81fa3ef5d0_24.branch e = .yes ∧
    e.record check_4c81fa3ef5d0_24.branch check_4c81fa3ef5d0_24.response = .yes :=
  documented_iff check_4c81fa3ef5d0_24 e
example : tests check_4c81fa3ef5d0_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十六条（节选）　违反本条例规定的其他行为，依照相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_4c81fa3ef5d0_26 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照相关法律、法规的规定处罚", .refer⟩
theorem rule_4c81fa3ef5d0_26 (e : Evidence) :
    inspectCase check_4c81fa3ef5d0_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4c81fa3ef5d0_26.situation = .yes ∧ e.responseScope check_4c81fa3ef5d0_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4c81fa3ef5d0_26.branch e = .yes ∧
    e.record check_4c81fa3ef5d0_26.branch check_4c81fa3ef5d0_26.response = .yes :=
  documented_iff check_4c81fa3ef5d0_26 e
example : tests check_4c81fa3ef5d0_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第四十四条（节选）　违反本条例规定的其他行为，依照相关法律法规的规定处罚。
处理依据转引核对
-/
def check_3cef652fa6bf_44 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照相关法律法规的规定处罚", .refer⟩
theorem rule_3cef652fa6bf_44 (e : Evidence) :
    inspectCase check_3cef652fa6bf_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cef652fa6bf_44.situation = .yes ∧ e.responseScope check_3cef652fa6bf_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cef652fa6bf_44.branch e = .yes ∧
    e.record check_3cef652fa6bf_44.branch check_3cef652fa6bf_44.response = .yes :=
  documented_iff check_3cef652fa6bf_44 e
example : tests check_3cef652fa6bf_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第十七条（节选）　违反本规定的其他行为，依照相关法律法规的规定处罚。
处理依据转引核对
-/
def check_46148f3ee559_17 : Rule :=
  ⟨"违反本规定的其他行为", "依照相关法律法规的规定处罚", .refer⟩
theorem rule_46148f3ee559_17 (e : Evidence) :
    inspectCase check_46148f3ee559_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46148f3ee559_17.situation = .yes ∧ e.responseScope check_46148f3ee559_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46148f3ee559_17.branch e = .yes ∧
    e.record check_46148f3ee559_17.branch check_46148f3ee559_17.response = .yes :=
  documented_iff check_46148f3ee559_17 e
example : tests check_46148f3ee559_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第三十一条（节选）　违反本条例规定的其他行为，依照相关法律法规的规定予以处罚。
处理依据转引核对
-/
def check_b33a8b7e0bf3_31 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照相关法律法规的规定予以处罚", .refer⟩
theorem rule_b33a8b7e0bf3_31 (e : Evidence) :
    inspectCase check_b33a8b7e0bf3_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b33a8b7e0bf3_31.situation = .yes ∧ e.responseScope check_b33a8b7e0bf3_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b33a8b7e0bf3_31.branch e = .yes ∧
    e.record check_b33a8b7e0bf3_31.branch check_b33a8b7e0bf3_31.response = .yes :=
  documented_iff check_b33a8b7e0bf3_31 e
example : tests check_b33a8b7e0bf3_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第四十五条（节选）　违反本条例规定的其他行为，依照相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_670cafe70ca9_45 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照相关法律、法规的规定处罚", .refer⟩
theorem rule_670cafe70ca9_45 (e : Evidence) :
    inspectCase check_670cafe70ca9_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_670cafe70ca9_45.situation = .yes ∧ e.responseScope check_670cafe70ca9_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_670cafe70ca9_45.branch e = .yes ∧
    e.record check_670cafe70ca9_45.branch check_670cafe70ca9_45.response = .yes :=
  documented_iff check_670cafe70ca9_45 e
example : tests check_670cafe70ca9_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
