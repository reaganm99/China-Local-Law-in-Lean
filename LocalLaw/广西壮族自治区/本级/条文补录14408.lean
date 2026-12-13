import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_3caa8f7fb4e6_51 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_3caa8f7fb4e6_51 (e : Evidence) :
    inspectCase check_3caa8f7fb4e6_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3caa8f7fb4e6_51.situation = .yes ∧ e.responseScope check_3caa8f7fb4e6_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3caa8f7fb4e6_51.branch e = .yes ∧
    e.record check_3caa8f7fb4e6_51.branch check_3caa8f7fb4e6_51.response = .yes :=
  documented_iff check_3caa8f7fb4e6_51 e
example : tests check_3caa8f7fb4e6_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_4857007dc93b_36 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_4857007dc93b_36 (e : Evidence) :
    inspectCase check_4857007dc93b_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4857007dc93b_36.situation = .yes ∧ e.responseScope check_4857007dc93b_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4857007dc93b_36.branch e = .yes ∧
    e.record check_4857007dc93b_36.branch check_4857007dc93b_36.response = .yes :=
  documented_iff check_4857007dc93b_36 e
example : tests check_4857007dc93b_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第六十四条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_c72ecc48ed37_64 : Rule :=
  ⟨"违反本办法规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_c72ecc48ed37_64 (e : Evidence) :
    inspectCase check_c72ecc48ed37_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c72ecc48ed37_64.situation = .yes ∧ e.responseScope check_c72ecc48ed37_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c72ecc48ed37_64.branch e = .yes ∧
    e.record check_c72ecc48ed37_64.branch check_c72ecc48ed37_64.response = .yes :=
  documented_iff check_c72ecc48ed37_64 e
example : tests check_c72ecc48ed37_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_a57812cb04a6_29 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_a57812cb04a6_29 (e : Evidence) :
    inspectCase check_a57812cb04a6_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a57812cb04a6_29.situation = .yes ∧ e.responseScope check_a57812cb04a6_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a57812cb04a6_29.branch e = .yes ∧
    e.record check_a57812cb04a6_29.branch check_a57812cb04a6_29.response = .yes :=
  documented_iff check_a57812cb04a6_29 e
example : tests check_a57812cb04a6_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_fc4f32a08667_68 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_fc4f32a08667_68 (e : Evidence) :
    inspectCase check_fc4f32a08667_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc4f32a08667_68.situation = .yes ∧ e.responseScope check_fc4f32a08667_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc4f32a08667_68.branch e = .yes ∧
    e.record check_fc4f32a08667_68.branch check_fc4f32a08667_68.response = .yes :=
  documented_iff check_fc4f32a08667_68 e
example : tests check_fc4f32a08667_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十一条（节选）　违反本条例第十七条第三款规定，组织、运送无有效证件人员出入边境管理区的，处一千元以上五千元以下罚款；协助无有效证件人员出入边境管理区的，处五百元以上一千元以下罚款；在边境管理区收留、雇用、安置无有效证件人员的，处二百元以上一千元以下罚款。
处罚条件及认定核对
-/
def check_a3235f4120e7_31 : Rule :=
  ⟨"违反本条例第十七条第三款规定，组织、运送无有效证件人员出入边境管理区的", "处一千元以上五千元以下罚款", .impose⟩
theorem rule_a3235f4120e7_31 (e : Evidence) :
    inspectCase check_a3235f4120e7_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3235f4120e7_31.situation = .yes ∧ e.responseScope check_a3235f4120e7_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3235f4120e7_31.branch e = .yes ∧
    e.record check_a3235f4120e7_31.branch check_a3235f4120e7_31.response = .yes :=
  documented_iff check_a3235f4120e7_31 e
example : tests check_a3235f4120e7_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_f0b12360e673_30 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_f0b12360e673_30 (e : Evidence) :
    inspectCase check_f0b12360e673_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0b12360e673_30.situation = .yes ∧ e.responseScope check_f0b12360e673_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0b12360e673_30.branch e = .yes ∧
    e.record check_f0b12360e673_30.branch check_f0b12360e673_30.response = .yes :=
  documented_iff check_f0b12360e673_30 e
example : tests check_f0b12360e673_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
