import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第四十一条（节选）　违反本条例第十条规定，单位不办理住房公积金缴存登记或者不为本单位职工办理住房公积金账户设立手续的，由管理中心责令限期办理；逾期不办理的，对单位处1万以上5万元以下罚款。
责令事项及前提核对
-/
def check_f9e05c0efb2a_41 : Rule :=
  ⟨"违反本条例第十条规定，单位不办理住房公积金缴存登记或者不为本单位职工办理住房公积金账户设立手续的", "由管理中心责令限期办理", .rectify⟩
theorem rule_f9e05c0efb2a_41 (e : Evidence) :
    inspectCase check_f9e05c0efb2a_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9e05c0efb2a_41.situation = .yes ∧ e.responseScope check_f9e05c0efb2a_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9e05c0efb2a_41.branch e = .yes ∧
    e.record check_f9e05c0efb2a_41.branch check_f9e05c0efb2a_41.response = .yes :=
  documented_iff check_f9e05c0efb2a_41 e
example : tests check_f9e05c0efb2a_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_7bbd16edca40_18 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "由有关部门依法予以处罚", .impose⟩
theorem rule_7bbd16edca40_18 (e : Evidence) :
    inspectCase check_7bbd16edca40_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7bbd16edca40_18.situation = .yes ∧ e.responseScope check_7bbd16edca40_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7bbd16edca40_18.branch e = .yes ∧
    e.record check_7bbd16edca40_18.branch check_7bbd16edca40_18.response = .yes :=
  documented_iff check_7bbd16edca40_18 e
example : tests check_7bbd16edca40_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规规定了行政处罚的，由有关部门依法处罚。
处罚条件及认定核对
-/
def check_ec0337586ab5_37 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规规定了行政处罚的", "由有关部门依法处罚", .impose⟩
theorem rule_ec0337586ab5_37 (e : Evidence) :
    inspectCase check_ec0337586ab5_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec0337586ab5_37.situation = .yes ∧ e.responseScope check_ec0337586ab5_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec0337586ab5_37.branch e = .yes ∧
    e.record check_ec0337586ab5_37.branch check_ec0337586ab5_37.response = .yes :=
  documented_iff check_ec0337586ab5_37 e
example : tests check_ec0337586ab5_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四十四条（节选）　违反本规定进行临时建设的，由市、县城乡规划主管部门责令停止建设、限期拆除，可以并处临时建设工程造价一倍以下罚款。
责令事项及前提核对
-/
def check_452da1ed019b_44 : Rule :=
  ⟨"违反本规定进行临时建设的", "由市、县城乡规划主管部门责令停止建设、限期拆除，可以并处临时建设工程造价一倍以下罚款", .rectify⟩
theorem rule_452da1ed019b_44 (e : Evidence) :
    inspectCase check_452da1ed019b_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_452da1ed019b_44.situation = .yes ∧ e.responseScope check_452da1ed019b_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_452da1ed019b_44.branch e = .yes ∧
    e.record check_452da1ed019b_44.branch check_452da1ed019b_44.response = .yes :=
  documented_iff check_452da1ed019b_44 e
example : tests check_452da1ed019b_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规、规章有处罚规定的，由有关行政管理部门依法处罚。
处罚条件及认定核对
-/
def check_76fc65901529_59 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规、规章有处罚规定的", "由有关行政管理部门依法处罚", .impose⟩
theorem rule_76fc65901529_59 (e : Evidence) :
    inspectCase check_76fc65901529_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_76fc65901529_59.situation = .yes ∧ e.responseScope check_76fc65901529_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_76fc65901529_59.branch e = .yes ∧
    e.record check_76fc65901529_59.branch check_76fc65901529_59.response = .yes :=
  documented_iff check_76fc65901529_59 e
example : tests check_76fc65901529_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第四十八条（节选）　市容环境卫生主管部门及其管理机构工作人员未按照本条例规定履行职责、管理不力、严重影响城市市容和环境卫生的，依法追究直接负责的主管人员和其他责任人员的行政责任；玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_839286ba6fc9_48 : Rule :=
  ⟨"市容环境卫生主管部门及其管理机构工作人员未按照本条例规定履行职责、管理不力、严重影响城市市容和环境卫生的", "依法追究直接负责的主管人员和其他责任人员的行政责任", .liability⟩
theorem rule_839286ba6fc9_48 (e : Evidence) :
    inspectCase check_839286ba6fc9_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_839286ba6fc9_48.situation = .yes ∧ e.responseScope check_839286ba6fc9_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_839286ba6fc9_48.branch e = .yes ∧
    e.record check_839286ba6fc9_48.branch check_839286ba6fc9_48.response = .yes :=
  documented_iff check_839286ba6fc9_48 e
example : tests check_839286ba6fc9_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_d6e0ab594e11_33 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "由有关部门依法予以处罚", .impose⟩
theorem rule_d6e0ab594e11_33 (e : Evidence) :
    inspectCase check_d6e0ab594e11_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6e0ab594e11_33.situation = .yes ∧ e.responseScope check_d6e0ab594e11_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6e0ab594e11_33.branch e = .yes ∧
    e.record check_d6e0ab594e11_33.branch check_d6e0ab594e11_33.response = .yes :=
  documented_iff check_d6e0ab594e11_33 e
example : tests check_d6e0ab594e11_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，由有关部门依法予以处罚。
处罚条件及认定核对
-/
def check_9618c25b6bd6_56 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有处罚规定的", "由有关部门依法予以处罚", .impose⟩
theorem rule_9618c25b6bd6_56 (e : Evidence) :
    inspectCase check_9618c25b6bd6_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9618c25b6bd6_56.situation = .yes ∧ e.responseScope check_9618c25b6bd6_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9618c25b6bd6_56.branch e = .yes ∧
    e.record check_9618c25b6bd6_56.branch check_9618c25b6bd6_56.response = .yes :=
  documented_iff check_9618c25b6bd6_56 e
example : tests check_9618c25b6bd6_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，由有关管理部门依法处罚。
处罚条件及认定核对
-/
def check_40c423ded152_51 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、法规有处罚规定的", "由有关管理部门依法处罚", .impose⟩
theorem rule_40c423ded152_51 (e : Evidence) :
    inspectCase check_40c423ded152_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_40c423ded152_51.situation = .yes ∧ e.responseScope check_40c423ded152_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_40c423ded152_51.branch e = .yes ∧
    e.record check_40c423ded152_51.branch check_40c423ded152_51.response = .yes :=
  documented_iff check_40c423ded152_51 e
example : tests check_40c423ded152_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四十条（节选）　违反本条例第十七条规定，生产经营单位未对从业人员进行安全生产教育和培训的，责令限期改正；逾期未改正的，责令停产停业整顿，可以并处罚款，罚款额按照未培训从业人员人数计算，每少培训一人罚款500元，最高不超过2万元。
责令事项及前提核对
-/
def check_4731334622b0_40 : Rule :=
  ⟨"违反本条例第十七条规定，生产经营单位未对从业人员进行安全生产教育和培训的", "责令限期改正", .rectify⟩
theorem rule_4731334622b0_40 (e : Evidence) :
    inspectCase check_4731334622b0_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4731334622b0_40.situation = .yes ∧ e.responseScope check_4731334622b0_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4731334622b0_40.branch e = .yes ∧
    e.record check_4731334622b0_40.branch check_4731334622b0_40.response = .yes :=
  documented_iff check_4731334622b0_40 e
example : tests check_4731334622b0_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第二十五条（节选）　违反本条例的行为，法律、法规、规章有处罚规定的，由有关行政管理部门依法处罚。
处罚条件及认定核对
-/
def check_6c695ef1562d_25 : Rule :=
  ⟨"违反本条例的行为，法律、法规、规章有处罚规定的", "由有关行政管理部门依法处罚", .impose⟩
theorem rule_6c695ef1562d_25 (e : Evidence) :
    inspectCase check_6c695ef1562d_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c695ef1562d_25.situation = .yes ∧ e.responseScope check_6c695ef1562d_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c695ef1562d_25.branch e = .yes ∧
    e.record check_6c695ef1562d_25.branch check_6c695ef1562d_25.response = .yes :=
  documented_iff check_6c695ef1562d_25 e
example : tests check_6c695ef1562d_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十三条（节选）　违反本条例第十三条至第十六条规定，受到行政处罚的，行政执法部门可以将行政处罚决定告知行为人所在单位或者居（村）民委员会。
处罚条件及认定核对
-/
def check_ba6bf778f9ca_43 : Rule :=
  ⟨"违反本条例第十三条至第十六条规定，受到行政处罚的", "行政执法部门可以将行政处罚决定告知行为人所在单位或者居（村）民委员会", .impose⟩
theorem rule_ba6bf778f9ca_43 (e : Evidence) :
    inspectCase check_ba6bf778f9ca_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba6bf778f9ca_43.situation = .yes ∧ e.responseScope check_ba6bf778f9ca_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba6bf778f9ca_43.branch e = .yes ∧
    e.record check_ba6bf778f9ca_43.branch check_ba6bf778f9ca_43.response = .yes :=
  documented_iff check_ba6bf778f9ca_43 e
example : tests check_ba6bf778f9ca_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三十一条（节选）　违反本条例规定，虚报、冒领、贪污、挪用、截留财政性科学技术资金的，依照有关财政违法行为处罚处分的规定责令改正，追回有关财政性科学技术资金和违法所得，依法给予行政处罚；对直接负责的主管人员和其他直接责任人员依法给予处分。
处理依据转引核对
-/
def check_6314b74d9d4b_31 : Rule :=
  ⟨"违反本条例规定，虚报、冒领、贪污、挪用、截留财政性科学技术资金的", "依照有关财政违法行为处罚处分的规定责令改正，追回有关财政性科学技术资金和违法所得，依法给予行政处罚", .refer⟩
theorem rule_6314b74d9d4b_31 (e : Evidence) :
    inspectCase check_6314b74d9d4b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6314b74d9d4b_31.situation = .yes ∧ e.responseScope check_6314b74d9d4b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6314b74d9d4b_31.branch e = .yes ∧
    e.record check_6314b74d9d4b_31.branch check_6314b74d9d4b_31.response = .yes :=
  documented_iff check_6314b74d9d4b_31 e
example : tests check_6314b74d9d4b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三十四条（节选）　违反本条例，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_6314b74d9d4b_34 : Rule :=
  ⟨"违反本条例，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6314b74d9d4b_34 (e : Evidence) :
    inspectCase check_6314b74d9d4b_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6314b74d9d4b_34.situation = .yes ∧ e.responseScope check_6314b74d9d4b_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6314b74d9d4b_34.branch e = .yes ∧
    e.record check_6314b74d9d4b_34.branch check_6314b74d9d4b_34.response = .yes :=
  documented_iff check_6314b74d9d4b_34 e
example : tests check_6314b74d9d4b_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二十七条（节选）　粉煤灰综合利用管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_9c8449e245f8_27 : Rule :=
  ⟨"粉煤灰综合利用管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9c8449e245f8_27 (e : Evidence) :
    inspectCase check_9c8449e245f8_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c8449e245f8_27.situation = .yes ∧ e.responseScope check_9c8449e245f8_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c8449e245f8_27.branch e = .yes ∧
    e.record check_9c8449e245f8_27.branch check_9c8449e245f8_27.response = .yes :=
  documented_iff check_9c8449e245f8_27 e
example : tests check_9c8449e245f8_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
