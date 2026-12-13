import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第三十二条（节选）　劳动和社会保障行政部门及其监察人员执法不严、违法不究以及玩忽职守，对应当受理的举报不受理，对已受理的举报不调查、不处理，对应当制止和查处的违法行为不制止、不查处，造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_d625ad9909b8_32 : Rule :=
  ⟨"劳动和社会保障行政部门及其监察人员执法不严、违法不究以及玩忽职守，对应当受理的举报不受理，对已受理的举报不调查、不处理，对应当制止和查处的违法行为不制止、不查处，造成严重后果的", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", .discipline⟩
theorem rule_d625ad9909b8_32 (e : Evidence) :
    inspectCase check_d625ad9909b8_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d625ad9909b8_32.situation = .yes ∧ e.responseScope check_d625ad9909b8_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d625ad9909b8_32.branch e = .yes ∧
    e.record check_d625ad9909b8_32.branch check_d625ad9909b8_32.response = .yes :=
  documented_iff check_d625ad9909b8_32 e
example : tests check_d625ad9909b8_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第七十四条（节选）　各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未按照本条例规定履行职责的，致使本地区生态环境质量问题突出、生态环境状况恶化的，应当对其负责人依法给予处分或者处理，并可以向社会公开。
本项后果与明列前提下的处分对象及认定核对
-/
def check_81c1a6dd6b79_74 : Rule :=
  ⟨"各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未按照本条例规定履行职责的，致使本地区生态环境质量问题突出、生态环境状况恶化的", "应当对其负责人依法给予处分或者处理，并可以向社会公开", .discipline⟩
theorem rule_81c1a6dd6b79_74 (e : Evidence) :
    inspectCase check_81c1a6dd6b79_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81c1a6dd6b79_74.situation = .yes ∧ e.responseScope check_81c1a6dd6b79_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81c1a6dd6b79_74.branch e = .yes ∧
    e.record check_81c1a6dd6b79_74.branch check_81c1a6dd6b79_74.response = .yes :=
  documented_iff check_81c1a6dd6b79_74 e
example : tests check_81c1a6dd6b79_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八十一条（节选）　临时建筑物、构筑物超过批准期限不自行拆除的，由县级以上人民政府城乡规划执法部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_0713ee63705a_81 : Rule :=
  ⟨"临时建筑物、构筑物超过批准期限不自行拆除的", "由县级以上人民政府城乡规划执法部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款", .impose⟩
theorem rule_0713ee63705a_81 (e : Evidence) :
    inspectCase check_0713ee63705a_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0713ee63705a_81.situation = .yes ∧ e.responseScope check_0713ee63705a_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0713ee63705a_81.branch e = .yes ∧
    e.record check_0713ee63705a_81.branch check_0713ee63705a_81.response = .yes :=
  documented_iff check_0713ee63705a_81 e
example : tests check_0713ee63705a_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第四十条（节选）　克扣、挪用教师工资构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_63b1c111e238_40 : Rule :=
  ⟨"克扣、挪用教师工资构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_63b1c111e238_40 (e : Evidence) :
    inspectCase check_63b1c111e238_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63b1c111e238_40.situation = .yes ∧ e.responseScope check_63b1c111e238_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63b1c111e238_40.branch e = .yes ∧
    e.record check_63b1c111e238_40.branch check_63b1c111e238_40.response = .yes :=
  documented_iff check_63b1c111e238_40 e
example : tests check_63b1c111e238_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十九条（节选）　违反本条例规定，有下列行为之一的，由县级人民政府农业等有关部门依据法律、法规规定的职责负责处理，并对责任人员处以一百元至二千元的罚款，造成损失的应予赔偿；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_59bcded3f42a_39 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由县级人民政府农业等有关部门依据法律、法规规定的职责负责处理，并对责任人员处以一百元至二千元的罚款，造成损失的应予赔偿", .impose⟩
theorem rule_59bcded3f42a_39 (e : Evidence) :
    inspectCase check_59bcded3f42a_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59bcded3f42a_39.situation = .yes ∧ e.responseScope check_59bcded3f42a_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59bcded3f42a_39.branch e = .yes ∧
    e.record check_59bcded3f42a_39.branch check_59bcded3f42a_39.response = .yes :=
  documented_iff check_59bcded3f42a_39 e
example : tests check_59bcded3f42a_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十八条（节选）　逾期不改正的，处以五千元罚款。
本项后果与明列前提下的处罚条件及认定核对
-/
def check_e832468b6ebf_68 : Rule :=
  ⟨"逾期不改正的", "处以五千元罚款", .impose⟩
theorem rule_e832468b6ebf_68 (e : Evidence) :
    inspectCase check_e832468b6ebf_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e832468b6ebf_68.situation = .yes ∧ e.responseScope check_e832468b6ebf_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e832468b6ebf_68.branch e = .yes ∧
    e.record check_e832468b6ebf_68.branch check_e832468b6ebf_68.response = .yes :=
  documented_iff check_e832468b6ebf_68 e
example : tests check_e832468b6ebf_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五十四条（节选）　直接负责的主管人员和其他直接责任人员的行为构成犯罪的，依法追究刑事责任。
本项后果与明列前提下的追责前提及认定核对
-/
def check_b321c6bf1871_54 : Rule :=
  ⟨"直接负责的主管人员和其他直接责任人员的行为构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b321c6bf1871_54 (e : Evidence) :
    inspectCase check_b321c6bf1871_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b321c6bf1871_54.situation = .yes ∧ e.responseScope check_b321c6bf1871_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b321c6bf1871_54.branch e = .yes ∧
    e.record check_b321c6bf1871_54.branch check_b321c6bf1871_54.response = .yes :=
  documented_iff check_b321c6bf1871_54 e
example : tests check_b321c6bf1871_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第三十条（节选）　情节严重的，建议有关部门或者报告同级人民政府对其直接负责的主管人员和其他直接责任人员给予行政处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_b40629d06a8d_30 : Rule :=
  ⟨"情节严重的", "建议有关部门或者报告同级人民政府对其直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_b40629d06a8d_30 (e : Evidence) :
    inspectCase check_b40629d06a8d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b40629d06a8d_30.situation = .yes ∧ e.responseScope check_b40629d06a8d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b40629d06a8d_30.branch e = .yes ∧
    e.record check_b40629d06a8d_30.branch check_b40629d06a8d_30.response = .yes :=
  documented_iff check_b40629d06a8d_30 e
example : tests check_b40629d06a8d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十五条（节选）　违反本条例第二十七条、第三十三条规定，在注销采矿许可证前擅自拆除和毁弃主要采矿生产设备、设施的，不按照规定履行储量注销审批手续的，处以一万元至十万元的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b5e7776a47e1_45 : Rule :=
  ⟨"违反本条例第二十七条、第三十三条规定，在注销采矿许可证前擅自拆除和毁弃主要采矿生产设备、设施的，不按照规定履行储量注销审批手续的", "处以一万元至十万元的罚款", .impose⟩
theorem rule_b5e7776a47e1_45 (e : Evidence) :
    inspectCase check_b5e7776a47e1_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b5e7776a47e1_45.situation = .yes ∧ e.responseScope check_b5e7776a47e1_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b5e7776a47e1_45.branch e = .yes ∧
    e.record check_b5e7776a47e1_45.branch check_b5e7776a47e1_45.response = .yes :=
  documented_iff check_b5e7776a47e1_45 e
example : tests check_b5e7776a47e1_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
