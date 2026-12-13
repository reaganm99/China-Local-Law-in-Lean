import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第二十四条（节选）　违反本条例第十四条规定，侵占、破坏公共全民健身场地设施的，由市、县（市）区体育行政主管部门会同有关部门予以制止，责令改正，并可以处以实际损失五倍以下的罚款。
责令事项及前提核对
-/
def check_f42f52b7c44c_24 : Rule :=
  ⟨"违反本条例第十四条规定，侵占、破坏公共全民健身场地设施的", "由市、县（市）区体育行政主管部门会同有关部门予以制止，责令改正，并可以处以实际损失五倍以下的罚款", .rectify⟩
theorem rule_f42f52b7c44c_24 (e : Evidence) :
    inspectCase check_f42f52b7c44c_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f42f52b7c44c_24.situation = .yes ∧ e.responseScope check_f42f52b7c44c_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f42f52b7c44c_24.branch e = .yes ∧
    e.record check_f42f52b7c44c_24.branch check_f42f52b7c44c_24.response = .yes :=
  documented_iff check_f42f52b7c44c_24 e
example : tests check_f42f52b7c44c_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第四十三条（节选）　市、县（市）区民政行政主管部门以及其他有关部门工作人员，在居家养老服务活动中不依法履行职责导致居家老年人合法权益受到损害的，依法追究其责任。
追责前提及认定核对
-/
def check_de787ca0874e_43 : Rule :=
  ⟨"市、县（市）区民政行政主管部门以及其他有关部门工作人员，在居家养老服务活动中不依法履行职责导致居家老年人合法权益受到损害的", "依法追究其责任", .liability⟩
theorem rule_de787ca0874e_43 (e : Evidence) :
    inspectCase check_de787ca0874e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de787ca0874e_43.situation = .yes ∧ e.responseScope check_de787ca0874e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de787ca0874e_43.branch e = .yes ∧
    e.record check_de787ca0874e_43.branch check_de787ca0874e_43.response = .yes :=
  documented_iff check_de787ca0874e_43 e
example : tests check_de787ca0874e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第二十一条（节选）　有关行政部门的工作人员违反本条例的规定，妨碍工会劳动法律监督工作的，由同级工会或者上级工会提请所在单位或者行政监察部门责令改正；情节严重的，给予行政处分。
责令事项及前提核对
-/
def check_d12ec12d1618_21 : Rule :=
  ⟨"有关行政部门的工作人员违反本条例的规定，妨碍工会劳动法律监督工作的", "由同级工会或者上级工会提请所在单位或者行政监察部门责令改正", .rectify⟩
theorem rule_d12ec12d1618_21 (e : Evidence) :
    inspectCase check_d12ec12d1618_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d12ec12d1618_21.situation = .yes ∧ e.responseScope check_d12ec12d1618_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d12ec12d1618_21.branch e = .yes ∧
    e.record check_d12ec12d1618_21.branch check_d12ec12d1618_21.response = .yes :=
  documented_iff check_d12ec12d1618_21 e
example : tests check_d12ec12d1618_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四十三条（节选）　违反市政工程规划、设计、施工、监理、验收规定的或无相应市政资质却承担市政工程规划、设计、施工、监理的，由市建设行政主管部门按照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_bf2c6b460b4e_43 : Rule :=
  ⟨"违反市政工程规划、设计、施工、监理、验收规定的或无相应市政资质却承担市政工程规划、设计、施工、监理的", "由市建设行政主管部门按照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_bf2c6b460b4e_43 (e : Evidence) :
    inspectCase check_bf2c6b460b4e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf2c6b460b4e_43.situation = .yes ∧ e.responseScope check_bf2c6b460b4e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf2c6b460b4e_43.branch e = .yes ∧
    e.record check_bf2c6b460b4e_43.branch check_bf2c6b460b4e_43.response = .yes :=
  documented_iff check_bf2c6b460b4e_43 e
example : tests check_bf2c6b460b4e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第五十一条（节选）　市政管理、城市管理行政执法部门工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或上级主管机关给予行政处分；情节严重，构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_bf2c6b460b4e_51 : Rule :=
  ⟨"市政管理、城市管理行政执法部门工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或上级主管机关给予行政处分", .discipline⟩
theorem rule_bf2c6b460b4e_51 (e : Evidence) :
    inspectCase check_bf2c6b460b4e_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf2c6b460b4e_51.situation = .yes ∧ e.responseScope check_bf2c6b460b4e_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf2c6b460b4e_51.branch e = .yes ∧
    e.record check_bf2c6b460b4e_51.branch check_bf2c6b460b4e_51.response = .yes :=
  documented_iff check_bf2c6b460b4e_51 e
example : tests check_bf2c6b460b4e_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第三十二条（节选）　违反本条例第二十八条规定,对挪用志愿服务活动经费的单位和个人，由有关行政主管部门或司法机关依法追究其责任。
追责前提及认定核对
-/
def check_badc40058ed6_32 : Rule :=
  ⟨"违反本条例第二十八条规定,对挪用志愿服务活动经费的单位和个人", "由有关行政主管部门或司法机关依法追究其责任", .liability⟩
theorem rule_badc40058ed6_32 (e : Evidence) :
    inspectCase check_badc40058ed6_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_badc40058ed6_32.situation = .yes ∧ e.responseScope check_badc40058ed6_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_badc40058ed6_32.branch e = .yes ∧
    e.record check_badc40058ed6_32.branch check_badc40058ed6_32.response = .yes :=
  documented_iff check_badc40058ed6_32 e
example : tests check_badc40058ed6_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第三十三条（节选）　违反本条例规定的其他行为，由有关行政主管部门依法追究其相关责任。
追责前提及认定核对
-/
def check_badc40058ed6_33 : Rule :=
  ⟨"违反本条例规定的其他行为", "由有关行政主管部门依法追究其相关责任", .liability⟩
theorem rule_badc40058ed6_33 (e : Evidence) :
    inspectCase check_badc40058ed6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_badc40058ed6_33.situation = .yes ∧ e.responseScope check_badc40058ed6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_badc40058ed6_33.branch e = .yes ∧
    e.record check_badc40058ed6_33.branch check_badc40058ed6_33.response = .yes :=
  documented_iff check_badc40058ed6_33 e
example : tests check_badc40058ed6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十七条（节选）　教育行政主管部门和其他有关部门及其工作人员玩忽职守、弄虚作假、未履行应有责任造成学生辍学的，由同级人民政府视情况给予通报批评，并追究相关人员责任。
追责前提及认定核对
-/
def check_0ae5cfdd4786_17 : Rule :=
  ⟨"教育行政主管部门和其他有关部门及其工作人员玩忽职守、弄虚作假、未履行应有责任造成学生辍学的", "由同级人民政府视情况给予通报批评，并追究相关人员责任", .liability⟩
theorem rule_0ae5cfdd4786_17 (e : Evidence) :
    inspectCase check_0ae5cfdd4786_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ae5cfdd4786_17.situation = .yes ∧ e.responseScope check_0ae5cfdd4786_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ae5cfdd4786_17.branch e = .yes ∧
    e.record check_0ae5cfdd4786_17.branch check_0ae5cfdd4786_17.response = .yes :=
  documented_iff check_0ae5cfdd4786_17 e
example : tests check_0ae5cfdd4786_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第二十四条（节选）　违反本条例第九条规定，滥伐森林或者其他林木，情节轻微的，由林业主管部门责令补种滥伐株数五倍的树木，并处以违法所得二至五倍的罚款；情节严重的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_5f508ca6ec35_24 : Rule :=
  ⟨"违反本条例第九条规定，滥伐森林或者其他林木，情节轻微的", "由林业主管部门责令补种滥伐株数五倍的树木，并处以违法所得二至五倍的罚款", .impose⟩
theorem rule_5f508ca6ec35_24 (e : Evidence) :
    inspectCase check_5f508ca6ec35_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5f508ca6ec35_24.situation = .yes ∧ e.responseScope check_5f508ca6ec35_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5f508ca6ec35_24.branch e = .yes ∧
    e.record check_5f508ca6ec35_24.branch check_5f508ca6ec35_24.response = .yes :=
  documented_iff check_5f508ca6ec35_24 e
example : tests check_5f508ca6ec35_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十五条（节选）　负有水环境保护职责的国家机关及其工作人员违反本条例规定未履行监督管理职责或者其他义务的，对直接负责的主管人员和直接责任人员依法追究行政责任。
追责前提及认定核对
-/
def check_9dc5c5065217_15 : Rule :=
  ⟨"负有水环境保护职责的国家机关及其工作人员违反本条例规定未履行监督管理职责或者其他义务的", "对直接负责的主管人员和直接责任人员依法追究行政责任", .liability⟩
theorem rule_9dc5c5065217_15 (e : Evidence) :
    inspectCase check_9dc5c5065217_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dc5c5065217_15.situation = .yes ∧ e.responseScope check_9dc5c5065217_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dc5c5065217_15.branch e = .yes ∧
    e.record check_9dc5c5065217_15.branch check_9dc5c5065217_15.response = .yes :=
  documented_iff check_9dc5c5065217_15 e
example : tests check_9dc5c5065217_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
