import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十九条（节选）　对违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_f9aa647760df_19 : Rule :=
  ⟨"对违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_f9aa647760df_19 (e : Evidence) :
    inspectCase check_f9aa647760df_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9aa647760df_19.situation = .yes ∧ e.responseScope check_f9aa647760df_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9aa647760df_19.branch e = .yes ∧
    e.record check_f9aa647760df_19.branch check_f9aa647760df_19.response = .yes :=
  documented_iff check_f9aa647760df_19 e
example : tests check_f9aa647760df_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十四条（节选）　国家机关及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_c051385cd0d4_44 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_c051385cd0d4_44 (e : Evidence) :
    inspectCase check_c051385cd0d4_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c051385cd0d4_44.situation = .yes ∧ e.responseScope check_c051385cd0d4_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c051385cd0d4_44.branch e = .yes ∧
    e.record check_c051385cd0d4_44.branch check_c051385cd0d4_44.response = .yes :=
  documented_iff check_c051385cd0d4_44 e
example : tests check_c051385cd0d4_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_c051385cd0d4_46 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_c051385cd0d4_46 (e : Evidence) :
    inspectCase check_c051385cd0d4_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c051385cd0d4_46.situation = .yes ∧ e.responseScope check_c051385cd0d4_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c051385cd0d4_46.branch e = .yes ∧
    e.record check_c051385cd0d4_46.branch check_c051385cd0d4_46.response = .yes :=
  documented_iff check_c051385cd0d4_46 e
example : tests check_c051385cd0d4_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十八条（节选）　国家机关工作人员和有关人员在养犬管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_448475a3e855_28 : Rule :=
  ⟨"国家机关工作人员和有关人员在养犬管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_448475a3e855_28 (e : Evidence) :
    inspectCase check_448475a3e855_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_448475a3e855_28.situation = .yes ∧ e.responseScope check_448475a3e855_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_448475a3e855_28.branch e = .yes ∧
    e.record check_448475a3e855_28.branch check_448475a3e855_28.response = .yes :=
  documented_iff check_448475a3e855_28 e
example : tests check_448475a3e855_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_448475a3e855_29 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_448475a3e855_29 (e : Evidence) :
    inspectCase check_448475a3e855_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_448475a3e855_29.situation = .yes ∧ e.responseScope check_448475a3e855_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_448475a3e855_29.branch e = .yes ∧
    e.record check_448475a3e855_29.branch check_448475a3e855_29.response = .yes :=
  documented_iff check_448475a3e855_29 e
example : tests check_448475a3e855_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第三十条（节选）　法律法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_118e54c98881_30 : Rule :=
  ⟨"法律法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_118e54c98881_30 (e : Evidence) :
    inspectCase check_118e54c98881_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_118e54c98881_30.situation = .yes ∧ e.responseScope check_118e54c98881_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_118e54c98881_30.branch e = .yes ∧
    e.record check_118e54c98881_30.branch check_118e54c98881_30.response = .yes :=
  documented_iff check_118e54c98881_30 e
example : tests check_118e54c98881_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第三十二条（节选）　国家机关及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_118e54c98881_32 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_118e54c98881_32 (e : Evidence) :
    inspectCase check_118e54c98881_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_118e54c98881_32.situation = .yes ∧ e.responseScope check_118e54c98881_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_118e54c98881_32.branch e = .yes ∧
    e.record check_118e54c98881_32.branch check_118e54c98881_32.response = .yes :=
  documented_iff check_118e54c98881_32 e
example : tests check_118e54c98881_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
