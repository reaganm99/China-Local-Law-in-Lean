import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十条（节选）　建设项目工程放线前，建设单位未在施工现场、销售场所醒目位置设置建设工程规划公示牌的，由市、县人民政府城乡规划主管部门或者镇、乡人民政府责令停止建设并限期改正。
明示条件分句·责令事项及前提核对
-/
def check_adfa622165bf_60 : Rule :=
  ⟨"建设项目工程放线前，建设单位未在施工现场、销售场所醒目位置设置建设工程规划公示牌的", "由市、县人民政府城乡规划主管部门或者镇、乡人民政府责令停止建设并限期改正", .rectify⟩
theorem rule_adfa622165bf_60 (e : Evidence) :
    inspectCase check_adfa622165bf_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_adfa622165bf_60.situation = .yes ∧ e.responseScope check_adfa622165bf_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_adfa622165bf_60.branch e = .yes ∧
    e.record check_adfa622165bf_60.branch check_adfa622165bf_60.response = .yes :=
  documented_iff check_adfa622165bf_60 e
example : tests check_adfa622165bf_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第五十二条（节选）　违反本条例第四十条第三项规定，供水单位迟报、谎报、瞒报、漏报水质突发事件或者水质信息的，由市、区县人民政府水行政主管部门给予警告，处三万元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_004236776583_52 : Rule :=
  ⟨"违反本条例第四十条第三项规定，供水单位迟报、谎报、瞒报、漏报水质突发事件或者水质信息的", "由市、区县人民政府水行政主管部门给予警告，处三万元罚款", .impose⟩
theorem rule_004236776583_52 (e : Evidence) :
    inspectCase check_004236776583_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_004236776583_52.situation = .yes ∧ e.responseScope check_004236776583_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_004236776583_52.branch e = .yes ∧
    e.record check_004236776583_52.branch check_004236776583_52.response = .yes :=
  documented_iff check_004236776583_52 e
example : tests check_004236776583_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
