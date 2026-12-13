import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第四十一条（节选）　违反本条例第二十五条规定，产权人未对设在城市道路范围内各种管线的检查井、箱盖或者其他附属设施的丢失、损坏、移位及时补装、维修或者更换的，责令限期改正，处以1000元罚款；逾期未改正，情节严重的，处以5000元罚款。
责令事项及前提核对
-/
def check_e302e78354fc_41 : Rule :=
  ⟨"违反本条例第二十五条规定，产权人未对设在城市道路范围内各种管线的检查井、箱盖或者其他附属设施的丢失、损坏、移位及时补装、维修或者更换的", "责令限期改正，处以1000元罚款", .rectify⟩
theorem rule_e302e78354fc_41 (e : Evidence) :
    inspectCase check_e302e78354fc_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e302e78354fc_41.situation = .yes ∧ e.responseScope check_e302e78354fc_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e302e78354fc_41.branch e = .yes ∧
    e.record check_e302e78354fc_41.branch check_e302e78354fc_41.response = .yes :=
  documented_iff check_e302e78354fc_41 e
example : tests check_e302e78354fc_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第四十三条（节选）　违反本条例第二十七条第二款、第三款规定，擅自建设、设置公共停车场或者擅自关闭和改变公共停车场用途的，责令限期改正，恢复原状。
责令事项及前提核对
-/
def check_e302e78354fc_43 : Rule :=
  ⟨"违反本条例第二十七条第二款、第三款规定，擅自建设、设置公共停车场或者擅自关闭和改变公共停车场用途的", "责令限期改正，恢复原状", .rectify⟩
theorem rule_e302e78354fc_43 (e : Evidence) :
    inspectCase check_e302e78354fc_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e302e78354fc_43.situation = .yes ∧ e.responseScope check_e302e78354fc_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e302e78354fc_43.branch e = .yes ∧
    e.record check_e302e78354fc_43.branch check_e302e78354fc_43.response = .yes :=
  documented_iff check_e302e78354fc_43 e
example : tests check_e302e78354fc_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第四十四条（节选）　（二）在城市道路照明设施3米范围内搭棚围栏、挖坑取土、修建建筑物、堆放杂物、倾倒有腐蚀性的液体、废渣及擅自使用明火作业的，处以1000元罚款；（三）擅自架设、安装、悬挂、张贴广告、标牌、灯箱、条幅以及其他非道路照明使用设施的，处以1000元罚款；情节严重的，处以10000元罚款；（四）擅自接用、切断路灯电源的，处以2000元罚款；（五）擅自启闭城市道路照明设施的，处以500元罚款；（六）利用城市道路照明设施从事牵引作业的，处以2000元罚款。
处罚条件及认定核对
-/
def check_e302e78354fc_44 : Rule :=
  ⟨"（二）在城市道路照明设施3米范围内搭棚围栏、挖坑取土、修建建筑物、堆放杂物、倾倒有腐蚀性的液体、废渣及擅自使用明火作业的", "处以1000元罚款", .impose⟩
theorem rule_e302e78354fc_44 (e : Evidence) :
    inspectCase check_e302e78354fc_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e302e78354fc_44.situation = .yes ∧ e.responseScope check_e302e78354fc_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e302e78354fc_44.branch e = .yes ∧
    e.record check_e302e78354fc_44.branch check_e302e78354fc_44.response = .yes :=
  documented_iff check_e302e78354fc_44 e
example : tests check_e302e78354fc_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
