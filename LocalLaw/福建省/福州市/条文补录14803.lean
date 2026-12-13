import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第十四条（节选）　违反本办法规定，无采矿许可证开采寿山石或者在禁采区开采寿山石的，由福州市国土资源行政主管部门责令停止开采，赔偿损失，强制关闭矿硐，没收违法所得和开采的寿山石，可以并处五万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_48bfa20e89df_14 : Rule :=
  ⟨"违反本办法规定，无采矿许可证开采寿山石或者在禁采区开采寿山石的", "由福州市国土资源行政主管部门责令停止开采，赔偿损失，强制关闭矿硐，没收违法所得和开采的寿山石，可以并处五万元以上十万元以下的罚款", .rectify⟩
theorem rule_48bfa20e89df_14 (e : Evidence) :
    inspectCase check_48bfa20e89df_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48bfa20e89df_14.situation = .yes ∧ e.responseScope check_48bfa20e89df_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48bfa20e89df_14.branch e = .yes ∧
    e.record check_48bfa20e89df_14.branch check_48bfa20e89df_14.response = .yes :=
  documented_iff check_48bfa20e89df_14 e
example : tests check_48bfa20e89df_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第十七条（节选）　违反本办法第十二条规定，未经批准，擅自转让勘查许可证、采矿许可证的，由福州市国土资源行政主管部门责令改正、没收违法所得，并处以三万元以上十万元以下的罚款；情节严重的，吊销勘查许可证、采矿许可证。
责令事项及前提核对
-/
def check_48bfa20e89df_17 : Rule :=
  ⟨"违反本办法第十二条规定，未经批准，擅自转让勘查许可证、采矿许可证的", "由福州市国土资源行政主管部门责令改正、没收违法所得，并处以三万元以上十万元以下的罚款", .rectify⟩
theorem rule_48bfa20e89df_17 (e : Evidence) :
    inspectCase check_48bfa20e89df_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48bfa20e89df_17.situation = .yes ∧ e.responseScope check_48bfa20e89df_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48bfa20e89df_17.branch e = .yes ∧
    e.record check_48bfa20e89df_17.branch check_48bfa20e89df_17.response = .yes :=
  documented_iff check_48bfa20e89df_17 e
example : tests check_48bfa20e89df_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第十九条（节选）　福州市国土资源等行政管理部门管理人员玩忽职守、滥用职权、徇私枉法的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_48bfa20e89df_19 : Rule :=
  ⟨"福州市国土资源等行政管理部门管理人员玩忽职守、滥用职权、徇私枉法的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_48bfa20e89df_19 (e : Evidence) :
    inspectCase check_48bfa20e89df_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_48bfa20e89df_19.situation = .yes ∧ e.responseScope check_48bfa20e89df_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_48bfa20e89df_19.branch e = .yes ∧
    e.record check_48bfa20e89df_19.branch check_48bfa20e89df_19.response = .yes :=
  documented_iff check_48bfa20e89df_19 e
example : tests check_48bfa20e89df_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
