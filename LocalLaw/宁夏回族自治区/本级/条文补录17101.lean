import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第七条（节选）　公证机构是依法设立，不以营利为目的，依法独立行使公证职能、承担民事责任的证明机构。
明列前提下的追责前提及认定核对
-/
def check_84a55c1379d8_7 : Rule :=
  ⟨"公证机构是依法设立，不以营利为目的", "依法独立行使公证职能、承担民事责任的证明机构", .liability⟩
theorem rule_84a55c1379d8_7 (e : Evidence) :
    inspectCase check_84a55c1379d8_7 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84a55c1379d8_7.situation = .yes ∧ e.responseScope check_84a55c1379d8_7.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84a55c1379d8_7.branch e = .yes ∧
    e.record check_84a55c1379d8_7.branch check_84a55c1379d8_7.response = .yes :=
  documented_iff check_84a55c1379d8_7 e
example : tests check_84a55c1379d8_7 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三十九条（节选）　违反本条例第十六条、第十七条规定的，其中标无效，监督检查部门可根据情节处以一万元至二十万元的罚款。
明列前提下的处罚条件及认定核对
-/
def check_3d6bc906a97c_39 : Rule :=
  ⟨"违反本条例第十六条、第十七条规定的", "其中标无效，监督检查部门可根据情节处以一万元至二十万元的罚款", .impose⟩
theorem rule_3d6bc906a97c_39 (e : Evidence) :
    inspectCase check_3d6bc906a97c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d6bc906a97c_39.situation = .yes ∧ e.responseScope check_3d6bc906a97c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d6bc906a97c_39.branch e = .yes ∧
    e.record check_3d6bc906a97c_39.branch check_3d6bc906a97c_39.response = .yes :=
  documented_iff check_3d6bc906a97c_39 e
example : tests check_3d6bc906a97c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第二十六条（节选）　河长湖长制工作机构和成员单位不落实河湖管理保护职责的，对相关责任人给予通报批评并依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_2bc87f90eaa3_26 : Rule :=
  ⟨"河长湖长制工作机构和成员单位不落实河湖管理保护职责的", "对相关责任人给予通报批评并依法给予处分", .discipline⟩
theorem rule_2bc87f90eaa3_26 (e : Evidence) :
    inspectCase check_2bc87f90eaa3_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2bc87f90eaa3_26.situation = .yes ∧ e.responseScope check_2bc87f90eaa3_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2bc87f90eaa3_26.branch e = .yes ∧
    e.record check_2bc87f90eaa3_26.branch check_2bc87f90eaa3_26.response = .yes :=
  documented_iff check_2bc87f90eaa3_26 e
example : tests check_2bc87f90eaa3_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第九十四条（节选）　驾驶与驾驶证载明的准驾车型不相符合的车辆的，按未取得机动车驾驶证给予处罚。
明列前提下的处罚条件及认定核对
-/
def check_50e39f718b2e_94 : Rule :=
  ⟨"驾驶与驾驶证载明的准驾车型不相符合的车辆的", "按未取得机动车驾驶证给予处罚", .impose⟩
theorem rule_50e39f718b2e_94 (e : Evidence) :
    inspectCase check_50e39f718b2e_94 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_94.situation = .yes ∧ e.responseScope check_50e39f718b2e_94.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_94.branch e = .yes ∧
    e.record check_50e39f718b2e_94.branch check_50e39f718b2e_94.response = .yes :=
  documented_iff check_50e39f718b2e_94 e
example : tests check_50e39f718b2e_94 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一百零一条（节选）　机动车安全技术检验机构出具虚假检验结果的，处所收检验费用十倍的罚款。
明列前提下的处罚条件及认定核对
-/
def check_50e39f718b2e_101 : Rule :=
  ⟨"机动车安全技术检验机构出具虚假检验结果的", "处所收检验费用十倍的罚款", .impose⟩
theorem rule_50e39f718b2e_101 (e : Evidence) :
    inspectCase check_50e39f718b2e_101 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50e39f718b2e_101.situation = .yes ∧ e.responseScope check_50e39f718b2e_101.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50e39f718b2e_101.branch e = .yes ∧
    e.record check_50e39f718b2e_101.branch check_50e39f718b2e_101.response = .yes :=
  documented_iff check_50e39f718b2e_101 e
example : tests check_50e39f718b2e_101 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五十一条（节选）　邮政企业及其从业人员、快递企业及其服务人员在经营活动中有危害国家安全行为的，依法追究法律责任；
明列前提下的追责前提及认定核对
-/
def check_4014c059d9c5_51 : Rule :=
  ⟨"邮政企业及其从业人员、快递企业及其服务人员在经营活动中有危害国家安全行为的", "依法追究法律责任", .liability⟩
theorem rule_4014c059d9c5_51 (e : Evidence) :
    inspectCase check_4014c059d9c5_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4014c059d9c5_51.situation = .yes ∧ e.responseScope check_4014c059d9c5_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4014c059d9c5_51.branch e = .yes ∧
    e.record check_4014c059d9c5_51.branch check_4014c059d9c5_51.response = .yes :=
  documented_iff check_4014c059d9c5_51 e
example : tests check_4014c059d9c5_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十七条（节选）　侵占、截留、挪用地震应急救援、地震灾后过渡性安置或者地震灾后恢复重建的资金、物资的，由财政部门、审计机关在各自职责范围内责令改正，追回被侵占、截留、挪用的资金、物资；
明列前提下的责令事项及前提核对
-/
def check_32d46db29ecb_47 : Rule :=
  ⟨"侵占、截留、挪用地震应急救援、地震灾后过渡性安置或者地震灾后恢复重建的资金、物资的", "由财政部门、审计机关在各自职责范围内责令改正，追回被侵占、截留、挪用的资金、物资", .rectify⟩
theorem rule_32d46db29ecb_47 (e : Evidence) :
    inspectCase check_32d46db29ecb_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d46db29ecb_47.situation = .yes ∧ e.responseScope check_32d46db29ecb_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d46db29ecb_47.branch e = .yes ∧
    e.record check_32d46db29ecb_47.branch check_32d46db29ecb_47.response = .yes :=
  documented_iff check_32d46db29ecb_47 e
example : tests check_32d46db29ecb_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
