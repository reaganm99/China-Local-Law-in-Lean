import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第二十五条（节选）　违反本条例规定，按照历史文化名镇保护、城乡规划、文物保护、市容环境卫生管理、水污染防治、环境保护、河道管理等法律、法规应当予以处罚的，依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_bc246a44de47_25 : Rule :=
  ⟨"违反本条例规定，按照历史文化名镇保护、城乡规划、文物保护、市容环境卫生管理、水污染防治、环境保护、河道管理等法律、法规应当予以处罚的", "依法予以处罚", .impose⟩
theorem rule_bc246a44de47_25 (e : Evidence) :
    inspectCase check_bc246a44de47_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc246a44de47_25.situation = .yes ∧ e.responseScope check_bc246a44de47_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc246a44de47_25.branch e = .yes ∧
    e.record check_bc246a44de47_25.branch check_bc246a44de47_25.response = .yes :=
  documented_iff check_bc246a44de47_25 e
example : tests check_bc246a44de47_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第四十一条（节选）　违反本条例第十五条第二款规定，居家养老服务机构及其从业人员侵害老年人合法权益、造成居家老年人人身伤害或者财产损失的，由有关部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_de787ca0874e_41 : Rule :=
  ⟨"违反本条例第十五条第二款规定，居家养老服务机构及其从业人员侵害老年人合法权益、造成居家老年人人身伤害或者财产损失的", "由有关部门依法予以处罚", .impose⟩
theorem rule_de787ca0874e_41 (e : Evidence) :
    inspectCase check_de787ca0874e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de787ca0874e_41.situation = .yes ∧ e.responseScope check_de787ca0874e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de787ca0874e_41.branch e = .yes ∧
    e.record check_de787ca0874e_41.branch check_de787ca0874e_41.response = .yes :=
  documented_iff check_de787ca0874e_41 e
example : tests check_de787ca0874e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第六十二条（节选）　侮辱、殴打正在执行公务的行政执法人员或者拒绝、阻挠其执行公务的，由公安机关依据《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_de04d8fbddfd_62 : Rule :=
  ⟨"侮辱、殴打正在执行公务的行政执法人员或者拒绝、阻挠其执行公务的", "由公安机关依据《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_de04d8fbddfd_62 (e : Evidence) :
    inspectCase check_de04d8fbddfd_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de04d8fbddfd_62.situation = .yes ∧ e.responseScope check_de04d8fbddfd_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de04d8fbddfd_62.branch e = .yes ∧
    e.record check_de04d8fbddfd_62.branch check_de04d8fbddfd_62.response = .yes :=
  documented_iff check_de04d8fbddfd_62 e
example : tests check_de04d8fbddfd_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第二十二条（节选）　违反本办法第十九条规定，公务员拒不执行转任决定的，给予警告、记过或者记大过处分；
明示条件分句·处罚条件及认定核对
-/
def check_0f53aeecd945_22 : Rule :=
  ⟨"违反本办法第十九条规定，公务员拒不执行转任决定的", "给予警告、记过或者记大过处分", .impose⟩
theorem rule_0f53aeecd945_22 (e : Evidence) :
    inspectCase check_0f53aeecd945_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f53aeecd945_22.situation = .yes ∧ e.responseScope check_0f53aeecd945_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f53aeecd945_22.branch e = .yes ∧
    e.record check_0f53aeecd945_22.branch check_0f53aeecd945_22.response = .yes :=
  documented_iff check_0f53aeecd945_22 e
example : tests check_0f53aeecd945_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第二十四条（节选）　违反本条例第八条规定，驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处以二百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9fa3009e1518_24 : Rule :=
  ⟨"违反本条例第八条规定，驾驶排放检验不合格的机动车上道路行驶的", "由公安机关交通管理部门处以二百元的罚款", .impose⟩
theorem rule_9fa3009e1518_24 (e : Evidence) :
    inspectCase check_9fa3009e1518_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa3009e1518_24.situation = .yes ∧ e.responseScope check_9fa3009e1518_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa3009e1518_24.branch e = .yes ∧
    e.record check_9fa3009e1518_24.branch check_9fa3009e1518_24.response = .yes :=
  documented_iff check_9fa3009e1518_24 e
example : tests check_9fa3009e1518_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十九条（节选）　违反本条例第八条规定，驾驶未经公安机关交通管理部门依法登记的非机动车上道路行驶的，由公安机关交通管理部门处以警告或者五十元罚款，并可以扣留车辆至处罚执行完毕和违法行为人提供相应合法证明为止。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_49 : Rule :=
  ⟨"违反本条例第八条规定，驾驶未经公安机关交通管理部门依法登记的非机动车上道路行驶的", "由公安机关交通管理部门处以警告或者五十元罚款，并可以扣留车辆至处罚执行完毕和违法行为人提供相应合法证明为止", .impose⟩
theorem rule_c8b59d605363_49 (e : Evidence) :
    inspectCase check_c8b59d605363_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_49.situation = .yes ∧ e.responseScope check_c8b59d605363_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_49.branch e = .yes ∧
    e.record check_c8b59d605363_49.branch check_c8b59d605363_49.response = .yes :=
  documented_iff check_c8b59d605363_49 e
example : tests check_c8b59d605363_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五十一条（节选）　违反本条例第十一条第一款规定，从事运输建筑垃圾和预拌混凝土等的车辆，不按照规定喷涂、悬挂放大号牌的，由公安机关交通管理部门责令改正，并处以二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_51 : Rule :=
  ⟨"违反本条例第十一条第一款规定，从事运输建筑垃圾和预拌混凝土等的车辆，不按照规定喷涂、悬挂放大号牌的", "由公安机关交通管理部门责令改正，并处以二百元罚款", .impose⟩
theorem rule_c8b59d605363_51 (e : Evidence) :
    inspectCase check_c8b59d605363_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_51.situation = .yes ∧ e.responseScope check_c8b59d605363_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_51.branch e = .yes ∧
    e.record check_c8b59d605363_51.branch check_c8b59d605363_51.response = .yes :=
  documented_iff check_c8b59d605363_51 e
example : tests check_c8b59d605363_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五十六条（节选）　违反本条例第二十九条规定，设置转弯待行区的交叉路口，同方向直行车辆放行时，转弯车辆未依次进入待行区等候的，由公安机关交通管理部门责令改正，可以处以一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_56 : Rule :=
  ⟨"违反本条例第二十九条规定，设置转弯待行区的交叉路口，同方向直行车辆放行时，转弯车辆未依次进入待行区等候的", "由公安机关交通管理部门责令改正，可以处以一百元罚款", .impose⟩
theorem rule_c8b59d605363_56 (e : Evidence) :
    inspectCase check_c8b59d605363_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_56.situation = .yes ∧ e.responseScope check_c8b59d605363_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_56.branch e = .yes ∧
    e.record check_c8b59d605363_56.branch check_c8b59d605363_56.response = .yes :=
  documented_iff check_c8b59d605363_56 e
example : tests check_c8b59d605363_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五十七条（节选）　违反本条例第三十条第十项规定，叉车、轮式专用机械车未按照公安机关交通管理部门指定的时间和路线上道路行驶的，由公安机关交通管理部门责令改正，并处以一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_57 : Rule :=
  ⟨"违反本条例第三十条第十项规定，叉车、轮式专用机械车未按照公安机关交通管理部门指定的时间和路线上道路行驶的", "由公安机关交通管理部门责令改正，并处以一百元罚款", .impose⟩
theorem rule_c8b59d605363_57 (e : Evidence) :
    inspectCase check_c8b59d605363_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_57.situation = .yes ∧ e.responseScope check_c8b59d605363_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_57.branch e = .yes ∧
    e.record check_c8b59d605363_57.branch check_c8b59d605363_57.response = .yes :=
  documented_iff check_c8b59d605363_57 e
example : tests check_c8b59d605363_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五十八条（节选）　违反本条例第三十三条规定，取得黄色环保检验合格标志以及未取得环保检验合格标志的机动车，进入禁止通行区域行驶的，由公安机关交通管理部门责令驾驶人驶出禁止通行区域，并处以一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_58 : Rule :=
  ⟨"违反本条例第三十三条规定，取得黄色环保检验合格标志以及未取得环保检验合格标志的机动车，进入禁止通行区域行驶的", "由公安机关交通管理部门责令驾驶人驶出禁止通行区域，并处以一百元罚款", .impose⟩
theorem rule_c8b59d605363_58 (e : Evidence) :
    inspectCase check_c8b59d605363_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_58.situation = .yes ∧ e.responseScope check_c8b59d605363_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_58.branch e = .yes ∧
    e.record check_c8b59d605363_58.branch check_c8b59d605363_58.response = .yes :=
  documented_iff check_c8b59d605363_58 e
example : tests check_c8b59d605363_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五十九条（节选）　违反本条例第三十五条、第三十六条，驾驶公共汽车、出租车以及其他各类营运车辆违反规定行驶或者停车的，由公安机关交通管理部门处以一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_59 : Rule :=
  ⟨"违反本条例第三十五条、第三十六条，驾驶公共汽车、出租车以及其他各类营运车辆违反规定行驶或者停车的", "由公安机关交通管理部门处以一百元罚款", .impose⟩
theorem rule_c8b59d605363_59 (e : Evidence) :
    inspectCase check_c8b59d605363_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_59.situation = .yes ∧ e.responseScope check_c8b59d605363_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_59.branch e = .yes ∧
    e.record check_c8b59d605363_59.branch check_c8b59d605363_59.response = .yes :=
  documented_iff check_c8b59d605363_59 e
example : tests check_c8b59d605363_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十条（节选）　违反本条例第三十七条、第三十八条规定，非机动车、行人进入下穿道路通行的，由公安机关交通管理部门责令改正，并处以警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_60 : Rule :=
  ⟨"违反本条例第三十七条、第三十八条规定，非机动车、行人进入下穿道路通行的", "由公安机关交通管理部门责令改正，并处以警告或者五十元罚款", .impose⟩
theorem rule_c8b59d605363_60 (e : Evidence) :
    inspectCase check_c8b59d605363_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_60.situation = .yes ∧ e.responseScope check_c8b59d605363_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_60.branch e = .yes ∧
    e.record check_c8b59d605363_60.branch check_c8b59d605363_60.response = .yes :=
  documented_iff check_c8b59d605363_60 e
example : tests check_c8b59d605363_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十一条（节选）　驾驶摩托车、非标准车、残疾人机动轮椅车、人力三轮车以及加装动力装置的非机动车在市区禁止通行的道路上行驶或者违反规定带人的，公安机关交通管理部门可以扣留车辆，并对驾驶人依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c8b59d605363_61 : Rule :=
  ⟨"驾驶摩托车、非标准车、残疾人机动轮椅车、人力三轮车以及加装动力装置的非机动车在市区禁止通行的道路上行驶或者违反规定带人的", "公安机关交通管理部门可以扣留车辆，并对驾驶人依法予以处罚", .impose⟩
theorem rule_c8b59d605363_61 (e : Evidence) :
    inspectCase check_c8b59d605363_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_61.situation = .yes ∧ e.responseScope check_c8b59d605363_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_61.branch e = .yes ∧
    e.record check_c8b59d605363_61.branch check_c8b59d605363_61.response = .yes :=
  documented_iff check_c8b59d605363_61 e
example : tests check_c8b59d605363_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十五条（节选）　公安机关交通管理部门及其交通警察不严格执法或者有违法违纪行为的，依据《中华人民共和国道路交通安全法》第一百一十五条的规定，对直接负责的主管人员和其他直接责任人员给予相应的行政处分。
明示条件分句·处分对象及认定核对
-/
def check_c8b59d605363_65 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察不严格执法或者有违法违纪行为的", "依据《中华人民共和国道路交通安全法》第一百一十五条的规定，对直接负责的主管人员和其他直接责任人员给予相应的行政处分", .discipline⟩
theorem rule_c8b59d605363_65 (e : Evidence) :
    inspectCase check_c8b59d605363_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_65.situation = .yes ∧ e.responseScope check_c8b59d605363_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_65.branch e = .yes ∧
    e.record check_c8b59d605363_65.branch check_c8b59d605363_65.response = .yes :=
  documented_iff check_c8b59d605363_65 e
example : tests check_c8b59d605363_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第六十六条（节选）　公安机关交通管理部门、安全生产、交通、规划、环保、城市管理、园林、教育、农业（农业机械）、卫生、质量技术监督、工商等部门以及开发区管理机构及其工作人员，不履行相关职责，造成重特大交通事故或者其他严重后果的，对直接负责的主管人员和直接责任人员依法给予相应的行政处分。
明示条件分句·处分对象及认定核对
-/
def check_c8b59d605363_66 : Rule :=
  ⟨"公安机关交通管理部门、安全生产、交通、规划、环保、城市管理、园林、教育、农业（农业机械）、卫生、质量技术监督、工商等部门以及开发区管理机构及其工作人员，不履行相关职责，造成重特大交通事故或者其他严重后果的", "对直接负责的主管人员和直接责任人员依法给予相应的行政处分", .discipline⟩
theorem rule_c8b59d605363_66 (e : Evidence) :
    inspectCase check_c8b59d605363_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8b59d605363_66.situation = .yes ∧ e.responseScope check_c8b59d605363_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8b59d605363_66.branch e = .yes ∧
    e.record check_c8b59d605363_66.branch check_c8b59d605363_66.response = .yes :=
  documented_iff check_c8b59d605363_66 e
example : tests check_c8b59d605363_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第三十条（节选）　违反本条例第十四条第一款规定，驾驶拼装、加装、改装的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，并按照《安徽省电动自行车管理条例》有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a761f4bb454d_30 : Rule :=
  ⟨"违反本条例第十四条第一款规定，驾驶拼装、加装、改装的电动自行车上道路行驶的", "由公安机关交通管理部门责令改正，并按照《安徽省电动自行车管理条例》有关规定予以处罚", .impose⟩
theorem rule_a761f4bb454d_30 (e : Evidence) :
    inspectCase check_a761f4bb454d_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a761f4bb454d_30.situation = .yes ∧ e.responseScope check_a761f4bb454d_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a761f4bb454d_30.branch e = .yes ∧
    e.record check_a761f4bb454d_30.branch check_a761f4bb454d_30.response = .yes :=
  documented_iff check_a761f4bb454d_30 e
example : tests check_a761f4bb454d_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
