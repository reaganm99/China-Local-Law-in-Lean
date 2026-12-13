import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第八十二条（节选）　对违反本条例的行为，有权机关应当依法进行查处，及时予以纠正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_45549668c7df_82 : Rule :=
  ⟨"对违反本条例的行为", "有权机关应当依法进行查处，及时予以纠正，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_45549668c7df_82 (e : Evidence) :
    inspectCase check_45549668c7df_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_45549668c7df_82.situation = .yes ∧ e.responseScope check_45549668c7df_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_45549668c7df_82.branch e = .yes ∧
    e.record check_45549668c7df_82.branch check_45549668c7df_82.response = .yes :=
  documented_iff check_45549668c7df_82 e
example : tests check_45549668c7df_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第五十六条（节选）　有关主管部门、轨道交通建设单位、运营单位工作人员不履行职责，玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者相关部门依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2ed894ca30c5_56 : Rule :=
  ⟨"有关主管部门、轨道交通建设单位、运营单位工作人员不履行职责，玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者相关部门依法给予处分", .discipline⟩
theorem rule_2ed894ca30c5_56 (e : Evidence) :
    inspectCase check_2ed894ca30c5_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ed894ca30c5_56.situation = .yes ∧ e.responseScope check_2ed894ca30c5_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ed894ca30c5_56.branch e = .yes ∧
    e.record check_2ed894ca30c5_56.branch check_2ed894ca30c5_56.response = .yes :=
  documented_iff check_2ed894ca30c5_56 e
example : tests check_2ed894ca30c5_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
