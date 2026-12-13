import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第二十条（节选）　违反本条例规定的行为，本条例未规定法律责任的，依照有关法律、法规的规定追究法律责任。
处理依据转引核对
-/
def check_d9fef56c45ff_20 : Rule :=
  ⟨"违反本条例规定的行为，本条例未规定法律责任的", "依照有关法律、法规的规定追究法律责任", .refer⟩
theorem rule_d9fef56c45ff_20 (e : Evidence) :
    inspectCase check_d9fef56c45ff_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9fef56c45ff_20.situation = .yes ∧ e.responseScope check_d9fef56c45ff_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9fef56c45ff_20.branch e = .yes ∧
    e.record check_d9fef56c45ff_20.branch check_d9fef56c45ff_20.response = .yes :=
  documented_iff check_d9fef56c45ff_20 e
example : tests check_d9fef56c45ff_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第十八条（节选）　违反本条例规定的行为，依照有关法律、法规的规定追究法律责任。
处理依据转引核对
-/
def check_a29ee4c416a5_18 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定追究法律责任", .refer⟩
theorem rule_a29ee4c416a5_18 (e : Evidence) :
    inspectCase check_a29ee4c416a5_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a29ee4c416a5_18.situation = .yes ∧ e.responseScope check_a29ee4c416a5_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a29ee4c416a5_18.branch e = .yes ∧
    e.record check_a29ee4c416a5_18.branch check_a29ee4c416a5_18.response = .yes :=
  documented_iff check_a29ee4c416a5_18 e
example : tests check_a29ee4c416a5_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十八条（节选）　违反本条例规定的行为，依照有关法律、法规的规定追究法律责任。
处理依据转引核对
-/
def check_83f7e081f7a3_18 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定追究法律责任", .refer⟩
theorem rule_83f7e081f7a3_18 (e : Evidence) :
    inspectCase check_83f7e081f7a3_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83f7e081f7a3_18.situation = .yes ∧ e.responseScope check_83f7e081f7a3_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83f7e081f7a3_18.branch e = .yes ∧
    e.record check_83f7e081f7a3_18.branch check_83f7e081f7a3_18.response = .yes :=
  documented_iff check_83f7e081f7a3_18 e
example : tests check_83f7e081f7a3_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十九条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定追究法律责任。
处理依据转引核对
-/
def check_305e53522c2a_19 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定追究法律责任", .refer⟩
theorem rule_305e53522c2a_19 (e : Evidence) :
    inspectCase check_305e53522c2a_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_305e53522c2a_19.situation = .yes ∧ e.responseScope check_305e53522c2a_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_305e53522c2a_19.branch e = .yes ∧
    e.record check_305e53522c2a_19.branch check_305e53522c2a_19.response = .yes :=
  documented_iff check_305e53522c2a_19 e
example : tests check_305e53522c2a_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第三条（节选）　法律、法规对饮用水水源有相关保护和处罚规定的，依照其规定。
处理依据转引核对
-/
def check_393c663015b8_3 : Rule :=
  ⟨"法律、法规对饮用水水源有相关保护和处罚规定的", "依照其规定", .refer⟩
theorem rule_393c663015b8_3 (e : Evidence) :
    inspectCase check_393c663015b8_3 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_393c663015b8_3.situation = .yes ∧ e.responseScope check_393c663015b8_3.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_393c663015b8_3.branch e = .yes ∧
    e.record check_393c663015b8_3.branch check_393c663015b8_3.response = .yes :=
  documented_iff check_393c663015b8_3 e
example : tests check_393c663015b8_3 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
