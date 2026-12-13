import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第五十二条（节选）　房屋征收中涉及国防设施、文物古迹、历史建筑、宗教活动场所的，依照有关法律法规的规定办理。
明列前提下的处理依据转引核对
-/
def check_4379b9a28128_52 : Rule :=
  ⟨"房屋征收中涉及国防设施、文物古迹、历史建筑、宗教活动场所的", "依照有关法律法规的规定办理", .refer⟩
theorem rule_4379b9a28128_52 (e : Evidence) :
    inspectCase check_4379b9a28128_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4379b9a28128_52.situation = .yes ∧ e.responseScope check_4379b9a28128_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4379b9a28128_52.branch e = .yes ∧
    e.record check_4379b9a28128_52.branch check_4379b9a28128_52.response = .yes :=
  documented_iff check_4379b9a28128_52 e
example : tests check_4379b9a28128_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五十八条（节选）　省、市（州）人民政府统筹协调事故调查处理和督办工作，发现下级人民政府负责的生产安全事故调查处理事实不清、责任不明或者包庇、袒护有关事故责任单位和人员的，责令纠正或者建议重新组织调查。
明列前提下的责令事项及前提核对
-/
def check_4a0c77326696_58 : Rule :=
  ⟨"省、市（州）人民政府统筹协调事故调查处理和督办工作，发现下级人民政府负责的生产安全事故调查处理事实不清、责任不明或者包庇、袒护有关事故责任单位和人员的", "责令纠正或者建议重新组织调查", .rectify⟩
theorem rule_4a0c77326696_58 (e : Evidence) :
    inspectCase check_4a0c77326696_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a0c77326696_58.situation = .yes ∧ e.responseScope check_4a0c77326696_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a0c77326696_58.branch e = .yes ∧
    e.record check_4a0c77326696_58.branch check_4a0c77326696_58.response = .yes :=
  documented_iff check_4a0c77326696_58 e
example : tests check_4a0c77326696_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十一条（节选）　对破坏选举或者妨碍居民行使选举权和被选举权的，视情节轻重给予批评、处罚，直至报请司法机关依法处理。
明列前提下的处罚条件及认定核对
-/
def check_2e3d8934cd13_11 : Rule :=
  ⟨"对破坏选举或者妨碍居民行使选举权和被选举权的", "视情节轻重给予批评、处罚，直至报请司法机关依法处理", .impose⟩
theorem rule_2e3d8934cd13_11 (e : Evidence) :
    inspectCase check_2e3d8934cd13_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e3d8934cd13_11.situation = .yes ∧ e.responseScope check_2e3d8934cd13_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e3d8934cd13_11.branch e = .yes ∧
    e.record check_2e3d8934cd13_11.branch check_2e3d8934cd13_11.response = .yes :=
  documented_iff check_2e3d8934cd13_11 e
example : tests check_2e3d8934cd13_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十九条（节选）　环境保护监督管理人员滥用职权、玩忽职守、徇私舞弊的，视其情节和后果由其所在单位或者上级主管部门给予行政处分；
明列前提下的处分对象及认定核对
-/
def check_3bce4ed058a1_29 : Rule :=
  ⟨"环境保护监督管理人员滥用职权、玩忽职守、徇私舞弊的", "视其情节和后果由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_3bce4ed058a1_29 (e : Evidence) :
    inspectCase check_3bce4ed058a1_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bce4ed058a1_29.situation = .yes ∧ e.responseScope check_3bce4ed058a1_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bce4ed058a1_29.branch e = .yes ∧
    e.record check_3bce4ed058a1_29.branch check_3bce4ed058a1_29.response = .yes :=
  documented_iff check_3bce4ed058a1_29 e
example : tests check_3bce4ed058a1_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第四十条（节选）　矿山企业主管人员违章指挥、强令工人冒险作业，对矿山事故隐患不采取措施，因而发生重大伤亡事故的，由司法机关依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_92ee84967417_40 : Rule :=
  ⟨"矿山企业主管人员违章指挥、强令工人冒险作业，对矿山事故隐患不采取措施，因而发生重大伤亡事故的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_92ee84967417_40 (e : Evidence) :
    inspectCase check_92ee84967417_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92ee84967417_40.situation = .yes ∧ e.responseScope check_92ee84967417_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92ee84967417_40.branch e = .yes ∧
    e.record check_92ee84967417_40.branch check_92ee84967417_40.response = .yes :=
  documented_iff check_92ee84967417_40 e
example : tests check_92ee84967417_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
