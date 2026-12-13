import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第三十七条（节选）　省和工程沿线市、县水行政主管部门和其他有关部门工作人员有滥用职权、徇私舞弊、玩忽职守行为，致使工程受到损坏、水源污染以及影响工程安全运行的，由其所在单位或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_16a55e2d1ea0_37 : Rule :=
  ⟨"省和工程沿线市、县水行政主管部门和其他有关部门工作人员有滥用职权、徇私舞弊、玩忽职守行为，致使工程受到损坏、水源污染以及影响工程安全运行的", "由其所在单位或者监察机关给予行政处分", .discipline⟩
theorem rule_16a55e2d1ea0_37 (e : Evidence) :
    inspectCase check_16a55e2d1ea0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16a55e2d1ea0_37.situation = .yes ∧ e.responseScope check_16a55e2d1ea0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16a55e2d1ea0_37.branch e = .yes ∧
    e.record check_16a55e2d1ea0_37.branch check_16a55e2d1ea0_37.response = .yes :=
  documented_iff check_16a55e2d1ea0_37 e
example : tests check_16a55e2d1ea0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十九条（节选）　违反本条例规定，《中华人民共和国律师法》和《法律援助条例》以及其他有关法律、法规已有处理规定的，从其规定。
处理依据转引核对
-/
def check_0d78b7c20544_39 : Rule :=
  ⟨"违反本条例规定，《中华人民共和国律师法》和《法律援助条例》以及其他有关法律、法规已有处理规定的", "从其规定", .refer⟩
theorem rule_0d78b7c20544_39 (e : Evidence) :
    inspectCase check_0d78b7c20544_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0d78b7c20544_39.situation = .yes ∧ e.responseScope check_0d78b7c20544_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0d78b7c20544_39.branch e = .yes ∧
    e.record check_0d78b7c20544_39.branch check_0d78b7c20544_39.response = .yes :=
  documented_iff check_0d78b7c20544_39 e
example : tests check_0d78b7c20544_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十四条（节选）　违反本条例第二十一条第二款规定的，由渔业行政主管部门所属的渔政机构责令改正，并处500元至1000元罚款。
责令事项及前提核对
-/
def check_4b4d8eff6f11_44 : Rule :=
  ⟨"违反本条例第二十一条第二款规定的", "由渔业行政主管部门所属的渔政机构责令改正，并处500元至1000元罚款", .rectify⟩
theorem rule_4b4d8eff6f11_44 (e : Evidence) :
    inspectCase check_4b4d8eff6f11_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b4d8eff6f11_44.situation = .yes ∧ e.responseScope check_4b4d8eff6f11_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b4d8eff6f11_44.branch e = .yes ∧
    e.record check_4b4d8eff6f11_44.branch check_4b4d8eff6f11_44.response = .yes :=
  documented_iff check_4b4d8eff6f11_44 e
example : tests check_4b4d8eff6f11_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十六条（节选）　违反本条例第十五条规定，买卖、出租、转让、涂改和擅自制造渔船证件的，由有关主管部门没收证件和非法所得，并处500元至4000元罚款。
处罚条件及认定核对
-/
def check_4b4d8eff6f11_46 : Rule :=
  ⟨"违反本条例第十五条规定，买卖、出租、转让、涂改和擅自制造渔船证件的", "由有关主管部门没收证件和非法所得，并处500元至4000元罚款", .impose⟩
theorem rule_4b4d8eff6f11_46 (e : Evidence) :
    inspectCase check_4b4d8eff6f11_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b4d8eff6f11_46.situation = .yes ∧ e.responseScope check_4b4d8eff6f11_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b4d8eff6f11_46.branch e = .yes ∧
    e.record check_4b4d8eff6f11_46.branch check_4b4d8eff6f11_46.response = .yes :=
  documented_iff check_4b4d8eff6f11_46 e
example : tests check_4b4d8eff6f11_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
