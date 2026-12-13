import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第三十二条（节选）　违反本条例规定实施不文明行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_dbdef0fec394_32 : Rule :=
  ⟨"违反本条例规定实施不文明行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_dbdef0fec394_32 (e : Evidence) :
    inspectCase check_dbdef0fec394_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dbdef0fec394_32.situation = .yes ∧ e.responseScope check_dbdef0fec394_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dbdef0fec394_32.branch e = .yes ∧
    e.record check_dbdef0fec394_32.branch check_dbdef0fec394_32.response = .yes :=
  documented_iff check_dbdef0fec394_32 e
example : tests check_dbdef0fec394_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第五十条（节选）　草原防火管制区内，拒不遵守县（市）人民政府发布的禁火令野外用火的，由县（市）人民政府林业和草原行政主管部门责令停止违法行为，并对个人处二百元以上二千元以下罚款，对单位处二千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_e735523eaed2_50 : Rule :=
  ⟨"草原防火管制区内，拒不遵守县（市）人民政府发布的禁火令野外用火的", "由县（市）人民政府林业和草原行政主管部门责令停止违法行为，并对个人处二百元以上二千元以下罚款，对单位处二千元以上二万元以下罚款", .rectify⟩
theorem rule_e735523eaed2_50 (e : Evidence) :
    inspectCase check_e735523eaed2_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e735523eaed2_50.situation = .yes ∧ e.responseScope check_e735523eaed2_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e735523eaed2_50.branch e = .yes ∧
    e.record check_e735523eaed2_50.branch check_e735523eaed2_50.response = .yes :=
  documented_iff check_e735523eaed2_50 e
example : tests check_e735523eaed2_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第五十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_e735523eaed2_51 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e735523eaed2_51 (e : Evidence) :
    inspectCase check_e735523eaed2_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e735523eaed2_51.situation = .yes ∧ e.responseScope check_e735523eaed2_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e735523eaed2_51.branch e = .yes ∧
    e.record check_e735523eaed2_51.branch check_e735523eaed2_51.response = .yes :=
  documented_iff check_e735523eaed2_51 e
example : tests check_e735523eaed2_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_723ccc214c44_26 : Rule :=
  ⟨"违反本条例规定，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_723ccc214c44_26 (e : Evidence) :
    inspectCase check_723ccc214c44_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_723ccc214c44_26.situation = .yes ∧ e.responseScope check_723ccc214c44_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_723ccc214c44_26.branch e = .yes ∧
    e.record check_723ccc214c44_26.branch check_723ccc214c44_26.response = .yes :=
  documented_iff check_723ccc214c44_26 e
example : tests check_723ccc214c44_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十七条（节选）　违反本条例规定，在饮用水水源一级保护区内组织进行徒步穿越、露营、温泉洗浴的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内徒步穿越、露营、温泉洗浴的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
责令事项及前提核对
-/
def check_723ccc214c44_27 : Rule :=
  ⟨"违反本条例规定，在饮用水水源一级保护区内组织进行徒步穿越、露营、温泉洗浴的", "由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款", .rectify⟩
theorem rule_723ccc214c44_27 (e : Evidence) :
    inspectCase check_723ccc214c44_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_723ccc214c44_27.situation = .yes ∧ e.responseScope check_723ccc214c44_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_723ccc214c44_27.branch e = .yes ∧
    e.record check_723ccc214c44_27.branch check_723ccc214c44_27.response = .yes :=
  documented_iff check_723ccc214c44_27 e
example : tests check_723ccc214c44_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十八条（节选）　违反本条例规定，擅自改变、破坏分散式饮用水水源保护区域标识标牌的，由生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处五百元以上一千元以下的罚款。
责令事项及前提核对
-/
def check_723ccc214c44_28 : Rule :=
  ⟨"违反本条例规定，擅自改变、破坏分散式饮用水水源保护区域标识标牌的", "由生态环境主管部门责令停止违法行为，恢复原状", .rectify⟩
theorem rule_723ccc214c44_28 (e : Evidence) :
    inspectCase check_723ccc214c44_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_723ccc214c44_28.situation = .yes ∧ e.responseScope check_723ccc214c44_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_723ccc214c44_28.branch e = .yes ∧
    e.record check_723ccc214c44_28.branch check_723ccc214c44_28.response = .yes :=
  documented_iff check_723ccc214c44_28 e
example : tests check_723ccc214c44_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
