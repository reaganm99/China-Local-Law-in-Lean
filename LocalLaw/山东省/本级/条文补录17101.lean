import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十二条（节选）　技术交易活动应当符合国家的产业政策和技术政策，涉及国家安全和利益需要保密的，应当按照有关规定办理。
明列前提下的处理依据转引核对
-/
def check_65ecae6791f3_12 : Rule :=
  ⟨"技术交易活动应当符合国家的产业政策和技术政策，涉及国家安全和利益需要保密的", "应当按照有关规定办理", .refer⟩
theorem rule_65ecae6791f3_12 (e : Evidence) :
    inspectCase check_65ecae6791f3_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65ecae6791f3_12.situation = .yes ∧ e.responseScope check_65ecae6791f3_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65ecae6791f3_12.branch e = .yes ∧
    e.record check_65ecae6791f3_12.branch check_65ecae6791f3_12.response = .yes :=
  documented_iff check_65ecae6791f3_12 e
example : tests check_65ecae6791f3_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四十条（节选）　违反本条例，医疗机构及其医护人员拒绝、推诿或者拖延救治因见义勇为负伤人员的，由卫生部门对医疗机构责令改正；
明列前提下的责令事项及前提核对
-/
def check_0e08a8f891a9_40 : Rule :=
  ⟨"违反本条例，医疗机构及其医护人员拒绝、推诿或者拖延救治因见义勇为负伤人员的", "由卫生部门对医疗机构责令改正", .rectify⟩
theorem rule_0e08a8f891a9_40 (e : Evidence) :
    inspectCase check_0e08a8f891a9_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e08a8f891a9_40.situation = .yes ∧ e.responseScope check_0e08a8f891a9_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e08a8f891a9_40.branch e = .yes ∧
    e.record check_0e08a8f891a9_40.branch check_0e08a8f891a9_40.response = .yes :=
  documented_iff check_0e08a8f891a9_40 e
example : tests check_0e08a8f891a9_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第七十条（节选）　侵占、截留、挪用地震应急救援、地震灾后过渡性安置或者地震灾后恢复重建的资金、物资的，由财政部门、审计机关或者监察机关责令改正，追回被侵占、截留、挪用的资金、物资；
明列前提下的责令事项及前提核对
-/
def check_b9015641e74c_70 : Rule :=
  ⟨"侵占、截留、挪用地震应急救援、地震灾后过渡性安置或者地震灾后恢复重建的资金、物资的", "由财政部门、审计机关或者监察机关责令改正，追回被侵占、截留、挪用的资金、物资", .rectify⟩
theorem rule_b9015641e74c_70 (e : Evidence) :
    inspectCase check_b9015641e74c_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9015641e74c_70.situation = .yes ∧ e.responseScope check_b9015641e74c_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9015641e74c_70.branch e = .yes ∧
    e.record check_b9015641e74c_70.branch check_b9015641e74c_70.response = .yes :=
  documented_iff check_b9015641e74c_70 e
example : tests check_b9015641e74c_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第五十三条（节选）　交通主管部门、公路管理机构和公安交通管理机关的工作人员玩忽职守、徇私舞弊、滥用职权，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_f7c97ebb36e0_53 : Rule :=
  ⟨"交通主管部门、公路管理机构和公安交通管理机关的工作人员玩忽职守、徇私舞弊、滥用职权，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f7c97ebb36e0_53 (e : Evidence) :
    inspectCase check_f7c97ebb36e0_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7c97ebb36e0_53.situation = .yes ∧ e.responseScope check_f7c97ebb36e0_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7c97ebb36e0_53.branch e = .yes ∧
    e.record check_f7c97ebb36e0_53.branch check_f7c97ebb36e0_53.response = .yes :=
  documented_iff check_f7c97ebb36e0_53 e
example : tests check_f7c97ebb36e0_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第四十二条（节选）　阻碍、威胁防汛指挥机构以及从事黄河防汛的工作人员依法执行职务，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_cf0311615987_42 : Rule :=
  ⟨"阻碍、威胁防汛指挥机构以及从事黄河防汛的工作人员依法执行职务，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_cf0311615987_42 (e : Evidence) :
    inspectCase check_cf0311615987_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf0311615987_42.situation = .yes ∧ e.responseScope check_cf0311615987_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf0311615987_42.branch e = .yes ∧
    e.record check_cf0311615987_42.branch check_cf0311615987_42.response = .yes :=
  documented_iff check_cf0311615987_42 e
example : tests check_cf0311615987_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
