import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十八条（节选）　对违反本条例行为的处罚，已经实施综合行政执法管理的，从其规定。
处理依据转引核对
-/
def check_3f7d5215997a_28 : Rule :=
  ⟨"对违反本条例行为的处罚，已经实施综合行政执法管理的", "从其规定", .refer⟩
theorem rule_3f7d5215997a_28 (e : Evidence) :
    inspectCase check_3f7d5215997a_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f7d5215997a_28.situation = .yes ∧ e.responseScope check_3f7d5215997a_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f7d5215997a_28.branch e = .yes ∧
    e.record check_3f7d5215997a_28.branch check_3f7d5215997a_28.response = .yes :=
  documented_iff check_3f7d5215997a_28 e
example : tests check_3f7d5215997a_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十二条（节选）　违反规定的，由县级以上人民政府环境保护主管部门责令限期治理，可以处五万元以下的罚款。
责令事项及前提核对
-/
def check_062b51c15ee9_52 : Rule :=
  ⟨"违反规定的", "由县级以上人民政府环境保护主管部门责令限期治理，可以处五万元以下的罚款", .rectify⟩
theorem rule_062b51c15ee9_52 (e : Evidence) :
    inspectCase check_062b51c15ee9_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_062b51c15ee9_52.situation = .yes ∧ e.responseScope check_062b51c15ee9_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_062b51c15ee9_52.branch e = .yes ∧
    e.record check_062b51c15ee9_52.branch check_062b51c15ee9_52.response = .yes :=
  documented_iff check_062b51c15ee9_52 e
example : tests check_062b51c15ee9_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第三十一条（节选）　对违反本规定行为的处罚，已经实施综合行政执法管理的，从其规定。
处理依据转引核对
-/
def check_b021d08ccdaf_31 : Rule :=
  ⟨"对违反本规定行为的处罚，已经实施综合行政执法管理的", "从其规定", .refer⟩
theorem rule_b021d08ccdaf_31 (e : Evidence) :
    inspectCase check_b021d08ccdaf_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b021d08ccdaf_31.situation = .yes ∧ e.responseScope check_b021d08ccdaf_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b021d08ccdaf_31.branch e = .yes ∧
    e.record check_b021d08ccdaf_31.branch check_b021d08ccdaf_31.response = .yes :=
  documented_iff check_b021d08ccdaf_31 e
example : tests check_b021d08ccdaf_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第十四条（节选）　有关国家机关、事业单位、社会团体未依法减收或者免收费用的，由其上级主管部门责令限期退还违法收取的费用。
责令事项及前提核对
-/
def check_0b01b1ab2899_14 : Rule :=
  ⟨"有关国家机关、事业单位、社会团体未依法减收或者免收费用的", "由其上级主管部门责令限期退还违法收取的费用", .rectify⟩
theorem rule_0b01b1ab2899_14 (e : Evidence) :
    inspectCase check_0b01b1ab2899_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b01b1ab2899_14.situation = .yes ∧ e.responseScope check_0b01b1ab2899_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b01b1ab2899_14.branch e = .yes ∧
    e.record check_0b01b1ab2899_14.branch check_0b01b1ab2899_14.response = .yes :=
  documented_iff check_0b01b1ab2899_14 e
example : tests check_0b01b1ab2899_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第十七条（节选）　邮政企业在寄递处理邮件过程中，发生丢失、损毁、内件短少，或者邮件收发人员和邮件代收人造成给据邮件丢失、损毁或者内件短少的，应当依照邮政法律、法规的规定，采取补救措施或者予以赔偿。
处理依据转引核对
-/
def check_54f7ec134c97_17 : Rule :=
  ⟨"邮政企业在寄递处理邮件过程中，发生丢失、损毁、内件短少，或者邮件收发人员和邮件代收人造成给据邮件丢失、损毁或者内件短少的", "应当依照邮政法律、法规的规定，采取补救措施或者予以赔偿", .refer⟩
theorem rule_54f7ec134c97_17 (e : Evidence) :
    inspectCase check_54f7ec134c97_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_54f7ec134c97_17.situation = .yes ∧ e.responseScope check_54f7ec134c97_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_54f7ec134c97_17.branch e = .yes ∧
    e.record check_54f7ec134c97_17.branch check_54f7ec134c97_17.response = .yes :=
  documented_iff check_54f7ec134c97_17 e
example : tests check_54f7ec134c97_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
