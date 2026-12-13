import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第五十九条（节选）　城市公共供水单位的职工内外勾结，为违法用水提供条件或者帮助，巡查发现违法用水行为未报告的，由其所在单位或者上级机关给予处分；涉嫌犯罪的，依法移送司法机关处理。
处分对象及认定核对
-/
def check_32a51c9df1f8_59 : Rule :=
  ⟨"城市公共供水单位的职工内外勾结，为违法用水提供条件或者帮助，巡查发现违法用水行为未报告的", "由其所在单位或者上级机关给予处分", .discipline⟩
theorem rule_32a51c9df1f8_59 (e : Evidence) :
    inspectCase check_32a51c9df1f8_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32a51c9df1f8_59.situation = .yes ∧ e.responseScope check_32a51c9df1f8_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32a51c9df1f8_59.branch e = .yes ∧
    e.record check_32a51c9df1f8_59.branch check_32a51c9df1f8_59.response = .yes :=
  documented_iff check_32a51c9df1f8_59 e
example : tests check_32a51c9df1f8_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五十七条（节选）　违反本条例第三十八条第一款、第三十九条、第四十四条规定，未采取相应防尘措施的，由市、县（市）区生态环境、住房和城乡建设（城市管理综合执法）主管部门按照各自职责分工责令改正，处一万元罚款；情节较重的，处五万元罚款；情节严重的，处十万元罚款；拒不改正的，责令停工整治。
责令事项及前提核对
-/
def check_326ad5b7b7fa_57 : Rule :=
  ⟨"违反本条例第三十八条第一款、第三十九条、第四十四条规定，未采取相应防尘措施的", "由市、县（市）区生态环境、住房和城乡建设（城市管理综合执法）主管部门按照各自职责分工责令改正，处一万元罚款", .rectify⟩
theorem rule_326ad5b7b7fa_57 (e : Evidence) :
    inspectCase check_326ad5b7b7fa_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_326ad5b7b7fa_57.situation = .yes ∧ e.responseScope check_326ad5b7b7fa_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_326ad5b7b7fa_57.branch e = .yes ∧
    e.record check_326ad5b7b7fa_57.branch check_326ad5b7b7fa_57.response = .yes :=
  documented_iff check_326ad5b7b7fa_57 e
example : tests check_326ad5b7b7fa_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
