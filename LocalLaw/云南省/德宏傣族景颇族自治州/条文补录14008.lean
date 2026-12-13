import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十八条（节选）　违反本条例规定的行为，其他法律法规有专门规定处罚的，从其规定。
处理依据转引核对
-/
def check_15fd050bfd24_28 : Rule :=
  ⟨"违反本条例规定的行为，其他法律法规有专门规定处罚的", "从其规定", .refer⟩
theorem rule_15fd050bfd24_28 (e : Evidence) :
    inspectCase check_15fd050bfd24_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_15fd050bfd24_28.situation = .yes ∧ e.responseScope check_15fd050bfd24_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_15fd050bfd24_28.branch e = .yes ∧
    e.record check_15fd050bfd24_28.branch check_15fd050bfd24_28.response = .yes :=
  documented_iff check_15fd050bfd24_28 e
example : tests check_15fd050bfd24_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第二十九条（节选）　公职人员或者其他有关人员在乡村清洁管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_15fd050bfd24_29 : Rule :=
  ⟨"公职人员或者其他有关人员在乡村清洁管理工作中玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管机关或者监察机关依法给予处分", .discipline⟩
theorem rule_15fd050bfd24_29 (e : Evidence) :
    inspectCase check_15fd050bfd24_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_15fd050bfd24_29.situation = .yes ∧ e.responseScope check_15fd050bfd24_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_15fd050bfd24_29.branch e = .yes ∧
    e.record check_15fd050bfd24_29.branch check_15fd050bfd24_29.response = .yes :=
  documented_iff check_15fd050bfd24_29 e
example : tests check_15fd050bfd24_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第二十一条（节选）　公职人员或者其他有关人员在乡村绿化工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_86d9aa2f4eb2_21 : Rule :=
  ⟨"公职人员或者其他有关人员在乡村绿化工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_86d9aa2f4eb2_21 (e : Evidence) :
    inspectCase check_86d9aa2f4eb2_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86d9aa2f4eb2_21.situation = .yes ∧ e.responseScope check_86d9aa2f4eb2_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86d9aa2f4eb2_21.branch e = .yes ∧
    e.record check_86d9aa2f4eb2_21.branch check_86d9aa2f4eb2_21.response = .yes :=
  documented_iff check_86d9aa2f4eb2_21 e
example : tests check_86d9aa2f4eb2_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第二十二条（节选）　（二）违反本条例第十九条规定，造成绿化林木毁坏的，责令停止违法行为，限期在原地或者异地补种毁坏株数1倍以上3倍以下的林木，可以处毁坏林木价值5倍以下的罚款。
责令事项及前提核对
-/
def check_86d9aa2f4eb2_22 : Rule :=
  ⟨"（二）违反本条例第十九条规定，造成绿化林木毁坏的", "责令停止违法行为，限期在原地或者异地补种毁坏株数1倍以上3倍以下的林木，可以处毁坏林木价值5倍以下的罚款", .rectify⟩
theorem rule_86d9aa2f4eb2_22 (e : Evidence) :
    inspectCase check_86d9aa2f4eb2_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86d9aa2f4eb2_22.situation = .yes ∧ e.responseScope check_86d9aa2f4eb2_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86d9aa2f4eb2_22.branch e = .yes ∧
    e.record check_86d9aa2f4eb2_22.branch check_86d9aa2f4eb2_22.response = .yes :=
  documented_iff check_86d9aa2f4eb2_22 e
example : tests check_86d9aa2f4eb2_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_86d9aa2f4eb2_23 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_86d9aa2f4eb2_23 (e : Evidence) :
    inspectCase check_86d9aa2f4eb2_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86d9aa2f4eb2_23.situation = .yes ∧ e.responseScope check_86d9aa2f4eb2_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86d9aa2f4eb2_23.branch e = .yes ∧
    e.record check_86d9aa2f4eb2_23.branch check_86d9aa2f4eb2_23.response = .yes :=
  documented_iff check_86d9aa2f4eb2_23 e
example : tests check_86d9aa2f4eb2_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第二十九条（节选）　国家机关工作人员和有关人员在网格化服务管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_689f1197be44_29 : Rule :=
  ⟨"国家机关工作人员和有关人员在网格化服务管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_689f1197be44_29 (e : Evidence) :
    inspectCase check_689f1197be44_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_689f1197be44_29.situation = .yes ∧ e.responseScope check_689f1197be44_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_689f1197be44_29.branch e = .yes ∧
    e.record check_689f1197be44_29.branch check_689f1197be44_29.response = .yes :=
  documented_iff check_689f1197be44_29 e
example : tests check_689f1197be44_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第三十条（节选）　网格员在网格化服务工作中违反本条例规定的，依照法律、法规的规定追究责任。
处理依据转引核对
-/
def check_689f1197be44_30 : Rule :=
  ⟨"网格员在网格化服务工作中违反本条例规定的", "依照法律、法规的规定追究责任", .refer⟩
theorem rule_689f1197be44_30 (e : Evidence) :
    inspectCase check_689f1197be44_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_689f1197be44_30.situation = .yes ∧ e.responseScope check_689f1197be44_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_689f1197be44_30.branch e = .yes ∧
    e.record check_689f1197be44_30.branch check_689f1197be44_30.response = .yes :=
  documented_iff check_689f1197be44_30 e
example : tests check_689f1197be44_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第二十九条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_26adc26992a1_29 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_26adc26992a1_29 (e : Evidence) :
    inspectCase check_26adc26992a1_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26adc26992a1_29.situation = .yes ∧ e.responseScope check_26adc26992a1_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26adc26992a1_29.branch e = .yes ∧
    e.record check_26adc26992a1_29.branch check_26adc26992a1_29.response = .yes :=
  documented_iff check_26adc26992a1_29 e
example : tests check_26adc26992a1_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第三十一条（节选）　国家机关及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_26adc26992a1_31 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_26adc26992a1_31 (e : Evidence) :
    inspectCase check_26adc26992a1_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26adc26992a1_31.situation = .yes ∧ e.responseScope check_26adc26992a1_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26adc26992a1_31.branch e = .yes ∧
    e.record check_26adc26992a1_31.branch check_26adc26992a1_31.response = .yes :=
  documented_iff check_26adc26992a1_31 e
example : tests check_26adc26992a1_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三十四条（节选）　国家机关工作人员和有关人员在法治乡村建设中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_cbceb2a9c5d9_34 : Rule :=
  ⟨"国家机关工作人员和有关人员在法治乡村建设中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_cbceb2a9c5d9_34 (e : Evidence) :
    inspectCase check_cbceb2a9c5d9_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbceb2a9c5d9_34.situation = .yes ∧ e.responseScope check_cbceb2a9c5d9_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbceb2a9c5d9_34.branch e = .yes ∧
    e.record check_cbceb2a9c5d9_34.branch check_cbceb2a9c5d9_34.response = .yes :=
  documented_iff check_cbceb2a9c5d9_34 e
example : tests check_cbceb2a9c5d9_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_cbceb2a9c5d9_35 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_cbceb2a9c5d9_35 (e : Evidence) :
    inspectCase check_cbceb2a9c5d9_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbceb2a9c5d9_35.situation = .yes ∧ e.responseScope check_cbceb2a9c5d9_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbceb2a9c5d9_35.branch e = .yes ∧
    e.record check_cbceb2a9c5d9_35.branch check_cbceb2a9c5d9_35.response = .yes :=
  documented_iff check_cbceb2a9c5d9_35 e
example : tests check_cbceb2a9c5d9_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第二十条（节选）　公职人员或者其他有关人员在城中田园保护工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_75ff19f9805e_20 : Rule :=
  ⟨"公职人员或者其他有关人员在城中田园保护工作中玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管机关或者监察机关依法给予处分", .discipline⟩
theorem rule_75ff19f9805e_20 (e : Evidence) :
    inspectCase check_75ff19f9805e_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75ff19f9805e_20.situation = .yes ∧ e.responseScope check_75ff19f9805e_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75ff19f9805e_20.branch e = .yes ∧
    e.record check_75ff19f9805e_20.branch check_75ff19f9805e_20.response = .yes :=
  documented_iff check_75ff19f9805e_20 e
example : tests check_75ff19f9805e_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第二十一条（节选）　违反本条例规定行为的，按照有关法律法规予以处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_75ff19f9805e_21 : Rule :=
  ⟨"违反本条例规定行为的", "按照有关法律法规予以处罚", .refer⟩
theorem rule_75ff19f9805e_21 (e : Evidence) :
    inspectCase check_75ff19f9805e_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75ff19f9805e_21.situation = .yes ∧ e.responseScope check_75ff19f9805e_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75ff19f9805e_21.branch e = .yes ∧
    e.record check_75ff19f9805e_21.branch check_75ff19f9805e_21.response = .yes :=
  documented_iff check_75ff19f9805e_21 e
example : tests check_75ff19f9805e_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十六条（节选）　公职人员或者其他有关人员在野生鸟类及其栖息地保护管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5ae52315fb27_16 : Rule :=
  ⟨"公职人员或者其他有关人员在野生鸟类及其栖息地保护管理工作中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_5ae52315fb27_16 (e : Evidence) :
    inspectCase check_5ae52315fb27_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ae52315fb27_16.situation = .yes ∧ e.responseScope check_5ae52315fb27_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ae52315fb27_16.branch e = .yes ∧
    e.record check_5ae52315fb27_16.branch check_5ae52315fb27_16.response = .yes :=
  documented_iff check_5ae52315fb27_16 e
example : tests check_5ae52315fb27_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十八条（节选）　违反本条例规定的其他行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_5ae52315fb27_18 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_5ae52315fb27_18 (e : Evidence) :
    inspectCase check_5ae52315fb27_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ae52315fb27_18.situation = .yes ∧ e.responseScope check_5ae52315fb27_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ae52315fb27_18.branch e = .yes ∧
    e.record check_5ae52315fb27_18.branch check_5ae52315fb27_18.response = .yes :=
  documented_iff check_5ae52315fb27_18 e
example : tests check_5ae52315fb27_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十三条（节选）　公职人员或其他有关人员在非物质文化遗产保护工作中，玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管机关或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_1e943acc02a0_33 : Rule :=
  ⟨"公职人员或其他有关人员在非物质文化遗产保护工作中，玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管机关或者监察机关依法给予处分", .discipline⟩
theorem rule_1e943acc02a0_33 (e : Evidence) :
    inspectCase check_1e943acc02a0_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e943acc02a0_33.situation = .yes ∧ e.responseScope check_1e943acc02a0_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e943acc02a0_33.branch e = .yes ∧
    e.record check_1e943acc02a0_33.branch check_1e943acc02a0_33.response = .yes :=
  documented_iff check_1e943acc02a0_33 e
example : tests check_1e943acc02a0_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
