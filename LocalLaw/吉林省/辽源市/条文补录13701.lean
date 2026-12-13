import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第三十五条（节选）　违反本条例规定的不文明行为，由相关执法部门依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_4bd7faafca9d_35 : Rule :=
  ⟨"违反本条例规定的不文明行为", "由相关执法部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_4bd7faafca9d_35 (e : Evidence) :
    inspectCase check_4bd7faafca9d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bd7faafca9d_35.situation = .yes ∧ e.responseScope check_4bd7faafca9d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bd7faafca9d_35.branch e = .yes ∧
    e.record check_4bd7faafca9d_35.branch check_4bd7faafca9d_35.response = .yes :=
  documented_iff check_4bd7faafca9d_35 e
example : tests check_4bd7faafca9d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第四十六条（节选）　违反本条例规定，在保护区、准保护区内破坏水源涵养林、护岸林，擅自采伐林木，毁林开荒、放火烧荒、破坏植被，致使森林、林木受到毁坏的，依法赔偿损失，由县、区人民政府林业主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木，可处以毁坏林木价值五倍以下的罚款；造成林地毁坏的，由县、区人民政府林业主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
责令事项及前提核对
-/
def check_84ac870ae1df_46 : Rule :=
  ⟨"违反本条例规定，在保护区、准保护区内破坏水源涵养林、护岸林，擅自采伐林木，毁林开荒、放火烧荒、破坏植被，致使森林、林木受到毁坏的", "依法赔偿损失，由县、区人民政府林业主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数一倍以上三倍以下的树木，可处以毁坏林木价值五倍以下的罚款", .rectify⟩
theorem rule_84ac870ae1df_46 (e : Evidence) :
    inspectCase check_84ac870ae1df_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84ac870ae1df_46.situation = .yes ∧ e.responseScope check_84ac870ae1df_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84ac870ae1df_46.branch e = .yes ∧
    e.record check_84ac870ae1df_46.branch check_84ac870ae1df_46.response = .yes :=
  documented_iff check_84ac870ae1df_46 e
example : tests check_84ac870ae1df_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第三十一条（节选）　违反本条例规定的，由有关行政主管部门依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_4376fc22870e_31 : Rule :=
  ⟨"违反本条例规定的", "由有关行政主管部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_4376fc22870e_31 (e : Evidence) :
    inspectCase check_4376fc22870e_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4376fc22870e_31.situation = .yes ∧ e.responseScope check_4376fc22870e_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4376fc22870e_31.branch e = .yes ∧
    e.record check_4376fc22870e_31.branch check_4376fc22870e_31.response = .yes :=
  documented_iff check_4376fc22870e_31 e
example : tests check_4376fc22870e_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文节选
第十八条（节选）　违反本规定的行为，由相关执法部门依照有关法律法规规定予以处罚。
处罚条件及认定核对
-/
def check_cf05b6d92fd0_18 : Rule :=
  ⟨"违反本规定的行为", "由相关执法部门依照有关法律法规规定予以处罚", .impose⟩
theorem rule_cf05b6d92fd0_18 (e : Evidence) :
    inspectCase check_cf05b6d92fd0_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf05b6d92fd0_18.situation = .yes ∧ e.responseScope check_cf05b6d92fd0_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf05b6d92fd0_18.branch e = .yes ∧
    e.record check_cf05b6d92fd0_18.branch check_cf05b6d92fd0_18.response = .yes :=
  documented_iff check_cf05b6d92fd0_18 e
example : tests check_cf05b6d92fd0_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第十五条（节选）　市、县（区）人民政府有关部门、乡镇人民政府、街道办事处在辽河流域水环境协同保护工作中不履行或者不正确履行职责的，依照法律法规有关规定追究责任。
处理依据转引核对
-/
def check_a357b84ef0d0_15 : Rule :=
  ⟨"市、县（区）人民政府有关部门、乡镇人民政府、街道办事处在辽河流域水环境协同保护工作中不履行或者不正确履行职责的", "依照法律法规有关规定追究责任", .refer⟩
theorem rule_a357b84ef0d0_15 (e : Evidence) :
    inspectCase check_a357b84ef0d0_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a357b84ef0d0_15.situation = .yes ∧ e.responseScope check_a357b84ef0d0_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a357b84ef0d0_15.branch e = .yes ∧
    e.record check_a357b84ef0d0_15.branch check_a357b84ef0d0_15.response = .yes :=
  documented_iff check_a357b84ef0d0_15 e
example : tests check_a357b84ef0d0_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
