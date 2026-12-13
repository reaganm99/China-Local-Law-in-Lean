import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第三十条（节选）　单位和个人违反本条例第十九条第二款规定的，由国土资源行政部门、规划行政部门依据各自职权给予处罚，并责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_3a09da08384f_30 : Rule :=
  ⟨"单位和个人违反本条例第十九条第二款规定的", "由国土资源行政部门、规划行政部门依据各自职权给予处罚，并责令限期改正", .impose⟩
theorem rule_3a09da08384f_30 (e : Evidence) :
    inspectCase check_3a09da08384f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3a09da08384f_30.situation = .yes ∧ e.responseScope check_3a09da08384f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3a09da08384f_30.branch e = .yes ∧
    e.record check_3a09da08384f_30.branch check_3a09da08384f_30.response = .yes :=
  documented_iff check_3a09da08384f_30 e
example : tests check_3a09da08384f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十四条（节选）　非本市城乡规划编制单位，承担本市城乡规划编制任务未按照本条例规定进行备案的，由市城乡规划主管部门给予警告，责令其补办备案手续，并纳入信用档案管理。
明示条件分句·处罚条件及认定核对
-/
def check_67ab0d795a1d_74 : Rule :=
  ⟨"非本市城乡规划编制单位，承担本市城乡规划编制任务未按照本条例规定进行备案的", "由市城乡规划主管部门给予警告，责令其补办备案手续，并纳入信用档案管理", .impose⟩
theorem rule_67ab0d795a1d_74 (e : Evidence) :
    inspectCase check_67ab0d795a1d_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67ab0d795a1d_74.situation = .yes ∧ e.responseScope check_67ab0d795a1d_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67ab0d795a1d_74.branch e = .yes ∧
    e.record check_67ab0d795a1d_74.branch check_67ab0d795a1d_74.response = .yes :=
  documented_iff check_67ab0d795a1d_74 e
example : tests check_67ab0d795a1d_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第三十一条（节选）　违反本条例规定，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ea45c1d5c9d0_31 : Rule :=
  ⟨"违反本条例规定，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_ea45c1d5c9d0_31 (e : Evidence) :
    inspectCase check_ea45c1d5c9d0_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea45c1d5c9d0_31.situation = .yes ∧ e.responseScope check_ea45c1d5c9d0_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea45c1d5c9d0_31.branch e = .yes ∧
    e.record check_ea45c1d5c9d0_31.branch check_ea45c1d5c9d0_31.response = .yes :=
  documented_iff check_ea45c1d5c9d0_31 e
example : tests check_ea45c1d5c9d0_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第四十六条（节选）　承担城市市政工程设施养护维修的单位，违反本条例的规定，未定期对市政工程进行养护、维修或者未按照规定期限修复竣工，拒绝接受监督检查的，由市政工程设施主管部门责令其限期改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_935e61382b9c_46 : Rule :=
  ⟨"承担城市市政工程设施养护维修的单位，违反本条例的规定，未定期对市政工程进行养护、维修或者未按照规定期限修复竣工，拒绝接受监督检查的", "由市政工程设施主管部门责令其限期改正，给予警告", .impose⟩
theorem rule_935e61382b9c_46 (e : Evidence) :
    inspectCase check_935e61382b9c_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_935e61382b9c_46.situation = .yes ∧ e.responseScope check_935e61382b9c_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_935e61382b9c_46.branch e = .yes ∧
    e.record check_935e61382b9c_46.branch check_935e61382b9c_46.response = .yes :=
  documented_iff check_935e61382b9c_46 e
example : tests check_935e61382b9c_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十八条（节选）　市、县级人民政府有关部门及其工作人员、其他公职人员违反本条例规定，不履行或者不正确履行法定职责的，依法对直接责任人员及其他责任人员，由其所在单位、上级机关或者监察机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_bd806be771ec_48 : Rule :=
  ⟨"市、县级人民政府有关部门及其工作人员、其他公职人员违反本条例规定，不履行或者不正确履行法定职责的", "依法对直接责任人员及其他责任人员，由其所在单位、上级机关或者监察机关责令改正", .rectify⟩
theorem rule_bd806be771ec_48 (e : Evidence) :
    inspectCase check_bd806be771ec_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd806be771ec_48.situation = .yes ∧ e.responseScope check_bd806be771ec_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd806be771ec_48.branch e = .yes ∧
    e.record check_bd806be771ec_48.branch check_bd806be771ec_48.response = .yes :=
  documented_iff check_bd806be771ec_48 e
example : tests check_bd806be771ec_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第五十条（节选）　建设、设计、审查、勘察、施工、工程监理等单位的工作人员因调动工作、退休等原因离开单位后，被发现在该单位工作期间违反国家及本条例中有关管理规定，造成工程事故的，依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_514c960d3cd1_50 : Rule :=
  ⟨"建设、设计、审查、勘察、施工、工程监理等单位的工作人员因调动工作、退休等原因离开单位后，被发现在该单位工作期间违反国家及本条例中有关管理规定，造成工程事故的", "依法追究法律责任", .liability⟩
theorem rule_514c960d3cd1_50 (e : Evidence) :
    inspectCase check_514c960d3cd1_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_514c960d3cd1_50.situation = .yes ∧ e.responseScope check_514c960d3cd1_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_514c960d3cd1_50.branch e = .yes ∧
    e.record check_514c960d3cd1_50.branch check_514c960d3cd1_50.response = .yes :=
  documented_iff check_514c960d3cd1_50 e
example : tests check_514c960d3cd1_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
