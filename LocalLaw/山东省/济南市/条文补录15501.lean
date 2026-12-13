import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第四十二条（节选）　来电人恶意反复使用、故意长时间占用热线资源干扰市民服务热线正常运行，经工作人员劝阻无效，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_55188a4fd589_42 : Rule :=
  ⟨"来电人恶意反复使用、故意长时间占用热线资源干扰市民服务热线正常运行，经工作人员劝阻无效，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_55188a4fd589_42 (e : Evidence) :
    inspectCase check_55188a4fd589_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55188a4fd589_42.situation = .yes ∧ e.responseScope check_55188a4fd589_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55188a4fd589_42.branch e = .yes ∧
    e.record check_55188a4fd589_42.branch check_55188a4fd589_42.response = .yes :=
  documented_iff check_55188a4fd589_42 e
example : tests check_55188a4fd589_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第二十一条（节选）　对重大事项应报未报、报告不实，或者在答复询问、质询和接受特定问题调查中隐瞒实情的，由有权机关依法追究相关人员的责任。
明示条件分句·追责前提及认定核对
-/
def check_a7862a613140_21 : Rule :=
  ⟨"对重大事项应报未报、报告不实，或者在答复询问、质询和接受特定问题调查中隐瞒实情的", "由有权机关依法追究相关人员的责任", .liability⟩
theorem rule_a7862a613140_21 (e : Evidence) :
    inspectCase check_a7862a613140_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7862a613140_21.situation = .yes ∧ e.responseScope check_a7862a613140_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7862a613140_21.branch e = .yes ∧
    e.record check_a7862a613140_21.branch check_a7862a613140_21.response = .yes :=
  documented_iff check_a7862a613140_21 e
example : tests check_a7862a613140_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第四十三条（节选）　机动车停放违反本条例第二十八条第一项规定，机动车驾驶员不在现场或者在现场拒绝驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门处以一百元罚款，并可以将该机动车拖移至不妨碍交通的地点或者指定场所。
明示条件分句·处罚条件及认定核对
-/
def check_097c51d32d21_43 : Rule :=
  ⟨"机动车停放违反本条例第二十八条第一项规定，机动车驾驶员不在现场或者在现场拒绝驶离，妨碍其他车辆、行人通行的", "由公安机关交通管理部门处以一百元罚款，并可以将该机动车拖移至不妨碍交通的地点或者指定场所", .impose⟩
theorem rule_097c51d32d21_43 (e : Evidence) :
    inspectCase check_097c51d32d21_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_097c51d32d21_43.situation = .yes ∧ e.responseScope check_097c51d32d21_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_097c51d32d21_43.branch e = .yes ∧
    e.record check_097c51d32d21_43.branch check_097c51d32d21_43.response = .yes :=
  documented_iff check_097c51d32d21_43 e
example : tests check_097c51d32d21_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第四十九条（节选）　对违反水利、卫生健康、生态环境、住房城乡建设等管理规定的，按照有关法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_9af1d8333214_49 : Rule :=
  ⟨"对违反水利、卫生健康、生态环境、住房城乡建设等管理规定的", "按照有关法律、法规的规定处理", .refer⟩
theorem rule_9af1d8333214_49 (e : Evidence) :
    inspectCase check_9af1d8333214_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9af1d8333214_49.situation = .yes ∧ e.responseScope check_9af1d8333214_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9af1d8333214_49.branch e = .yes ∧
    e.record check_9af1d8333214_49.branch check_9af1d8333214_49.response = .yes :=
  documented_iff check_9af1d8333214_49 e
example : tests check_9af1d8333214_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第四十五条（节选）　违反本条例第三十八条规定，户外广告和牌匾标识设置人未履行维护和安全管理义务，造成他人人身伤害或者财产损失的，依法承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_3dd15d4afca7_45 : Rule :=
  ⟨"违反本条例第三十八条规定，户外广告和牌匾标识设置人未履行维护和安全管理义务，造成他人人身伤害或者财产损失的", "依法承担法律责任", .liability⟩
theorem rule_3dd15d4afca7_45 (e : Evidence) :
    inspectCase check_3dd15d4afca7_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3dd15d4afca7_45.situation = .yes ∧ e.responseScope check_3dd15d4afca7_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3dd15d4afca7_45.branch e = .yes ∧
    e.record check_3dd15d4afca7_45.branch check_3dd15d4afca7_45.response = .yes :=
  documented_iff check_3dd15d4afca7_45 e
example : tests check_3dd15d4afca7_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四十八条（节选）　阻碍养犬管理工作人员依法执行公务，构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》处理；
明示条件分句·处理依据转引核对
-/
def check_d8558067ceb3_48 : Rule :=
  ⟨"阻碍养犬管理工作人员依法执行公务，构成违反治安管理行为的", "依照《中华人民共和国治安管理处罚法》处理", .refer⟩
theorem rule_d8558067ceb3_48 (e : Evidence) :
    inspectCase check_d8558067ceb3_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8558067ceb3_48.situation = .yes ∧ e.responseScope check_d8558067ceb3_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8558067ceb3_48.branch e = .yes ∧
    e.record check_d8558067ceb3_48.branch check_d8558067ceb3_48.response = .yes :=
  documented_iff check_d8558067ceb3_48 e
example : tests check_d8558067ceb3_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十三条（节选）　有本条例第十八条规定行为之一，构成违反治安管理处罚的，由公安机关依据《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4a785150e67e_43 : Rule :=
  ⟨"有本条例第十八条规定行为之一，构成违反治安管理处罚的", "由公安机关依据《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_4a785150e67e_43 (e : Evidence) :
    inspectCase check_4a785150e67e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a785150e67e_43.situation = .yes ∧ e.responseScope check_4a785150e67e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a785150e67e_43.branch e = .yes ∧
    e.record check_4a785150e67e_43.branch check_4a785150e67e_43.response = .yes :=
  documented_iff check_4a785150e67e_43 e
example : tests check_4a785150e67e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十一条（节选）　违反本条例规定，机动车进入限制行驶区域及其他违反市人民政府防治大气污染交通管制措施规定的，由公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e93ddb2ef599_31 : Rule :=
  ⟨"违反本条例规定，机动车进入限制行驶区域及其他违反市人民政府防治大气污染交通管制措施规定的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_e93ddb2ef599_31 (e : Evidence) :
    inspectCase check_e93ddb2ef599_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e93ddb2ef599_31.situation = .yes ∧ e.responseScope check_e93ddb2ef599_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e93ddb2ef599_31.branch e = .yes ∧
    e.record check_e93ddb2ef599_31.branch check_e93ddb2ef599_31.response = .yes :=
  documented_iff check_e93ddb2ef599_31 e
example : tests check_e93ddb2ef599_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十八条（节选）　违反本条例第三十二条第一款规定窃电的，由电力行政主管部门责令停止违法行为，限期补交电费，并处应交电费五倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_65a54c721f6f_68 : Rule :=
  ⟨"违反本条例第三十二条第一款规定窃电的", "由电力行政主管部门责令停止违法行为，限期补交电费，并处应交电费五倍以下的罚款", .impose⟩
theorem rule_65a54c721f6f_68 (e : Evidence) :
    inspectCase check_65a54c721f6f_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65a54c721f6f_68.situation = .yes ∧ e.responseScope check_65a54c721f6f_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65a54c721f6f_68.branch e = .yes ∧
    e.record check_65a54c721f6f_68.branch check_65a54c721f6f_68.response = .yes :=
  documented_iff check_65a54c721f6f_68 e
example : tests check_65a54c721f6f_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第七十二条（节选）　违反本条例第四十三条、第四十四条规定，未经批准或者未采取安全措施进行作业，危及电力设施安全的，由电力行政主管部门责令停止作业、恢复原状并赔偿损失。
明示条件分句·责令事项及前提核对
-/
def check_65a54c721f6f_72 : Rule :=
  ⟨"违反本条例第四十三条、第四十四条规定，未经批准或者未采取安全措施进行作业，危及电力设施安全的", "由电力行政主管部门责令停止作业、恢复原状并赔偿损失", .rectify⟩
theorem rule_65a54c721f6f_72 (e : Evidence) :
    inspectCase check_65a54c721f6f_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65a54c721f6f_72.situation = .yes ∧ e.responseScope check_65a54c721f6f_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65a54c721f6f_72.branch e = .yes ∧
    e.record check_65a54c721f6f_72.branch check_65a54c721f6f_72.response = .yes :=
  documented_iff check_65a54c721f6f_72 e
example : tests check_65a54c721f6f_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第十九条（节选）　承担电动自行车消防安全管理职责的部门和单位不依法履行职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法追究直接负责的主管人员和其他直接责任人员责任。
明示条件分句·追责前提及认定核对
-/
def check_34e99ad760b3_19 : Rule :=
  ⟨"承担电动自行车消防安全管理职责的部门和单位不依法履行职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "依法追究直接负责的主管人员和其他直接责任人员责任", .liability⟩
theorem rule_34e99ad760b3_19 (e : Evidence) :
    inspectCase check_34e99ad760b3_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34e99ad760b3_19.situation = .yes ∧ e.responseScope check_34e99ad760b3_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34e99ad760b3_19.branch e = .yes ∧
    e.record check_34e99ad760b3_19.branch check_34e99ad760b3_19.response = .yes :=
  documented_iff check_34e99ad760b3_19 e
example : tests check_34e99ad760b3_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十八条（节选）　违反本条例第十条规定的，由公安机关交通管理部门责令改正，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4e3e1f2a03cc_58 : Rule :=
  ⟨"违反本条例第十条规定的", "由公安机关交通管理部门责令改正，处二百元罚款", .impose⟩
theorem rule_4e3e1f2a03cc_58 (e : Evidence) :
    inspectCase check_4e3e1f2a03cc_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e3e1f2a03cc_58.situation = .yes ∧ e.responseScope check_4e3e1f2a03cc_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e3e1f2a03cc_58.branch e = .yes ∧
    e.record check_4e3e1f2a03cc_58.branch check_4e3e1f2a03cc_58.response = .yes :=
  documented_iff check_4e3e1f2a03cc_58 e
example : tests check_4e3e1f2a03cc_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第六十条（节选）　有违反本条例第二十七条规定行为之一的，由公安机关交通管理部门责令改正，处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4e3e1f2a03cc_60 : Rule :=
  ⟨"有违反本条例第二十七条规定行为之一的", "由公安机关交通管理部门责令改正，处五十元罚款", .impose⟩
theorem rule_4e3e1f2a03cc_60 (e : Evidence) :
    inspectCase check_4e3e1f2a03cc_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e3e1f2a03cc_60.situation = .yes ∧ e.responseScope check_4e3e1f2a03cc_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e3e1f2a03cc_60.branch e = .yes ∧
    e.record check_4e3e1f2a03cc_60.branch check_4e3e1f2a03cc_60.response = .yes :=
  documented_iff check_4e3e1f2a03cc_60 e
example : tests check_4e3e1f2a03cc_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第六十一条（节选）　有违反本条例第二十九条规定行为之一的，由公安机关交通管理部门处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4e3e1f2a03cc_61 : Rule :=
  ⟨"有违反本条例第二十九条规定行为之一的", "由公安机关交通管理部门处一百元罚款", .impose⟩
theorem rule_4e3e1f2a03cc_61 (e : Evidence) :
    inspectCase check_4e3e1f2a03cc_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e3e1f2a03cc_61.situation = .yes ∧ e.responseScope check_4e3e1f2a03cc_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e3e1f2a03cc_61.branch e = .yes ∧
    e.record check_4e3e1f2a03cc_61.branch check_4e3e1f2a03cc_61.response = .yes :=
  documented_iff check_4e3e1f2a03cc_61 e
example : tests check_4e3e1f2a03cc_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十六条（节选）　违反本条例规定，散布传播地震谣言，扰乱社会正常秩序，构成违反治安管理行为的，由公安部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6130f85cc416_46 : Rule :=
  ⟨"违反本条例规定，散布传播地震谣言，扰乱社会正常秩序，构成违反治安管理行为的", "由公安部门依法给予处罚", .impose⟩
theorem rule_6130f85cc416_46 (e : Evidence) :
    inspectCase check_6130f85cc416_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6130f85cc416_46.situation = .yes ∧ e.responseScope check_6130f85cc416_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6130f85cc416_46.branch e = .yes ∧
    e.record check_6130f85cc416_46.branch check_6130f85cc416_46.response = .yes :=
  documented_iff check_6130f85cc416_46 e
example : tests check_6130f85cc416_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
