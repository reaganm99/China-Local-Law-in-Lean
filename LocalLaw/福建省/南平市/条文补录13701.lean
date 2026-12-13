import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第三十三条（节选）　违反本办法第二十条第三款规定破坏城市道路路内停车泊位设施、设备的，由城市管理行政主管部门处二千元罚款；造成损失的，依法承担赔偿责任。
处罚条件及认定核对
-/
def check_c885bab9d078_33 : Rule :=
  ⟨"违反本办法第二十条第三款规定破坏城市道路路内停车泊位设施、设备的", "由城市管理行政主管部门处二千元罚款", .impose⟩
theorem rule_c885bab9d078_33 (e : Evidence) :
    inspectCase check_c885bab9d078_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c885bab9d078_33.situation = .yes ∧ e.responseScope check_c885bab9d078_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c885bab9d078_33.branch e = .yes ∧
    e.record check_c885bab9d078_33.branch check_c885bab9d078_33.response = .yes :=
  documented_iff check_c885bab9d078_33 e
example : tests check_c885bab9d078_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第十六条（节选）　擅自将绿线内用地改作他用或者侵占城市绿地的，由城市园林绿化行政主管部门责令限期改正，并按日每平方米三十元处以罚款；对已形成的建筑物、构筑物或者其他设施，责令限期拆除、恢复原状或者予以没收。
责令事项及前提核对
-/
def check_fb5617368fec_16 : Rule :=
  ⟨"擅自将绿线内用地改作他用或者侵占城市绿地的", "由城市园林绿化行政主管部门责令限期改正，并按日每平方米三十元处以罚款", .rectify⟩
theorem rule_fb5617368fec_16 (e : Evidence) :
    inspectCase check_fb5617368fec_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fb5617368fec_16.situation = .yes ∧ e.responseScope check_fb5617368fec_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fb5617368fec_16.branch e = .yes ∧
    e.record check_fb5617368fec_16.branch check_fb5617368fec_16.response = .yes :=
  documented_iff check_fb5617368fec_16 e
example : tests check_fb5617368fec_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第四十六条（节选）　国家机关、企事业单位及其工作人员违反本条例规定，不依法履行职责的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_f5323bec3bc2_46 : Rule :=
  ⟨"国家机关、企事业单位及其工作人员违反本条例规定，不依法履行职责的", "由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_f5323bec3bc2_46 (e : Evidence) :
    inspectCase check_f5323bec3bc2_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5323bec3bc2_46.situation = .yes ∧ e.responseScope check_f5323bec3bc2_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5323bec3bc2_46.branch e = .yes ∧
    e.record check_f5323bec3bc2_46.branch check_f5323bec3bc2_46.response = .yes :=
  documented_iff check_f5323bec3bc2_46 e
example : tests check_f5323bec3bc2_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
