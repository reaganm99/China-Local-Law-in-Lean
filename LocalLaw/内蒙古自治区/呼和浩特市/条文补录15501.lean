import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第二十三条（节选）　对违反本规定第十五条、第十六条，违法养犬的，由公安机关没收其犬只，并对单位处以3000元罚款，对个人处以1000元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_56534298c201_23 : Rule :=
  ⟨"对违反本规定第十五条、第十六条，违法养犬的", "由公安机关没收其犬只，并对单位处以3000元罚款，对个人处以1000元罚款", .impose⟩
theorem rule_56534298c201_23 (e : Evidence) :
    inspectCase check_56534298c201_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56534298c201_23.situation = .yes ∧ e.responseScope check_56534298c201_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56534298c201_23.branch e = .yes ∧
    e.record check_56534298c201_23.branch check_56534298c201_23.response = .yes :=
  documented_iff check_56534298c201_23 e
example : tests check_56534298c201_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十条（节选）　热源供应单位、燃气供应单位应当提供与供热单位合同约定规模的热源和符合燃气锅炉运行标准的气源，因热源供应单位、燃气供应单位原因造成供热温度不达标、停供等的，由其按照供用热合同依法承担相应责任。
明示条件分句·追责前提及认定核对
-/
def check_56ef24c27cfe_10 : Rule :=
  ⟨"热源供应单位、燃气供应单位应当提供与供热单位合同约定规模的热源和符合燃气锅炉运行标准的气源，因热源供应单位、燃气供应单位原因造成供热温度不达标、停供等的", "由其按照供用热合同依法承担相应责任", .liability⟩
theorem rule_56ef24c27cfe_10 (e : Evidence) :
    inspectCase check_56ef24c27cfe_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56ef24c27cfe_10.situation = .yes ∧ e.responseScope check_56ef24c27cfe_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56ef24c27cfe_10.branch e = .yes ∧
    e.record check_56ef24c27cfe_10.branch check_56ef24c27cfe_10.response = .yes :=
  documented_iff check_56ef24c27cfe_10 e
example : tests check_56ef24c27cfe_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第三十三条（节选）　违反本条例规定，由于城市道路设施养护维修不及时，给他人造成人身伤害或者财产损失的，市市政设施管理部门应当依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_096d2dc21377_33 : Rule :=
  ⟨"违反本条例规定，由于城市道路设施养护维修不及时，给他人造成人身伤害或者财产损失的", "市市政设施管理部门应当依法承担赔偿责任", .compensate⟩
theorem rule_096d2dc21377_33 (e : Evidence) :
    inspectCase check_096d2dc21377_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_096d2dc21377_33.situation = .yes ∧ e.responseScope check_096d2dc21377_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_096d2dc21377_33.branch e = .yes ∧
    e.record check_096d2dc21377_33.branch check_096d2dc21377_33.response = .yes :=
  documented_iff check_096d2dc21377_33 e
example : tests check_096d2dc21377_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第三十条（节选）　违反本条例规定，向基本菜田和灌溉渠系内倾倒或者排放有害物质的，由环境保护行政主管部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e87c20c9ba9e_30 : Rule :=
  ⟨"违反本条例规定，向基本菜田和灌溉渠系内倾倒或者排放有害物质的", "由环境保护行政主管部门依法给予处罚", .impose⟩
theorem rule_e87c20c9ba9e_30 (e : Evidence) :
    inspectCase check_e87c20c9ba9e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e87c20c9ba9e_30.situation = .yes ∧ e.responseScope check_e87c20c9ba9e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e87c20c9ba9e_30.branch e = .yes ∧
    e.record check_e87c20c9ba9e_30.branch check_e87c20c9ba9e_30.response = .yes :=
  documented_iff check_e87c20c9ba9e_30 e
example : tests check_e87c20c9ba9e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国基本医疗卫生与健康促进法》、国务院《医疗机构管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_46212efc5109_32 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国基本医疗卫生与健康促进法》、国务院《医疗机构管理条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_46212efc5109_32 (e : Evidence) :
    inspectCase check_46212efc5109_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46212efc5109_32.situation = .yes ∧ e.responseScope check_46212efc5109_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46212efc5109_32.branch e = .yes ∧
    e.record check_46212efc5109_32.branch check_46212efc5109_32.response = .yes :=
  documented_iff check_46212efc5109_32 e
example : tests check_46212efc5109_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
