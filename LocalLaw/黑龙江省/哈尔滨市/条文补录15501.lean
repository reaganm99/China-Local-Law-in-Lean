import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第二十三条（节选）　违反本条例规定，歪曲、丑化、亵渎、否定东北抗联精神、抗联英雄烈士事迹，构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_99afa30fb275_23 : Rule :=
  ⟨"违反本条例规定，歪曲、丑化、亵渎、否定东北抗联精神、抗联英雄烈士事迹，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_99afa30fb275_23 (e : Evidence) :
    inspectCase check_99afa30fb275_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99afa30fb275_23.situation = .yes ∧ e.responseScope check_99afa30fb275_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99afa30fb275_23.branch e = .yes ∧
    e.record check_99afa30fb275_23.branch check_99afa30fb275_23.response = .yes :=
  documented_iff check_99afa30fb275_23 e
example : tests check_99afa30fb275_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第五十四条（节选）　未取得养犬登记证书或者未经年检养犬的，由公安机关扣留犬只，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_fe3a14d16910_54 : Rule :=
  ⟨"未取得养犬登记证书或者未经年检养犬的", "由公安机关扣留犬只，责令限期改正", .rectify⟩
theorem rule_fe3a14d16910_54 (e : Evidence) :
    inspectCase check_fe3a14d16910_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe3a14d16910_54.situation = .yes ∧ e.responseScope check_fe3a14d16910_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe3a14d16910_54.branch e = .yes ∧
    e.record check_fe3a14d16910_54.branch check_fe3a14d16910_54.response = .yes :=
  documented_iff check_fe3a14d16910_54 e
example : tests check_fe3a14d16910_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第六十二条（节选）　养犬人违反本条例规定遗弃、虐待犬只的，由公安机关予以警告；
明示条件分句·处罚条件及认定核对
-/
def check_fe3a14d16910_62 : Rule :=
  ⟨"养犬人违反本条例规定遗弃、虐待犬只的", "由公安机关予以警告", .impose⟩
theorem rule_fe3a14d16910_62 (e : Evidence) :
    inspectCase check_fe3a14d16910_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe3a14d16910_62.situation = .yes ∧ e.responseScope check_fe3a14d16910_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe3a14d16910_62.branch e = .yes ∧
    e.record check_fe3a14d16910_62.branch check_fe3a14d16910_62.response = .yes :=
  documented_iff check_fe3a14d16910_62 e
example : tests check_fe3a14d16910_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第六十四条（节选）　违反本条例规定随意抛弃或者掩埋犬只尸体的，由公安机关处以一千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_fe3a14d16910_64 : Rule :=
  ⟨"违反本条例规定随意抛弃或者掩埋犬只尸体的", "由公安机关处以一千元罚款", .impose⟩
theorem rule_fe3a14d16910_64 (e : Evidence) :
    inspectCase check_fe3a14d16910_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe3a14d16910_64.situation = .yes ∧ e.responseScope check_fe3a14d16910_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe3a14d16910_64.branch e = .yes ∧
    e.record check_fe3a14d16910_64.branch check_fe3a14d16910_64.response = .yes :=
  documented_iff check_fe3a14d16910_64 e
example : tests check_fe3a14d16910_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第七十二条（节选）　违反本条例其他规定的，由有关行政管理部门依据相关法律、法规进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_74a9f6ad62ef_72 : Rule :=
  ⟨"违反本条例其他规定的", "由有关行政管理部门依据相关法律、法规进行处罚", .impose⟩
theorem rule_74a9f6ad62ef_72 (e : Evidence) :
    inspectCase check_74a9f6ad62ef_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_74a9f6ad62ef_72.situation = .yes ∧ e.responseScope check_74a9f6ad62ef_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_74a9f6ad62ef_72.branch e = .yes ∧
    e.record check_74a9f6ad62ef_72.branch check_74a9f6ad62ef_72.response = .yes :=
  documented_iff check_74a9f6ad62ef_72 e
example : tests check_74a9f6ad62ef_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第三十三条（节选）　违反本条例规定侵害妇女合法权益，应当予以行政处罚的，由有关部门按照法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_7cb2c352e524_33 : Rule :=
  ⟨"违反本条例规定侵害妇女合法权益，应当予以行政处罚的", "由有关部门按照法律、法规的规定处罚", .impose⟩
theorem rule_7cb2c352e524_33 (e : Evidence) :
    inspectCase check_7cb2c352e524_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7cb2c352e524_33.situation = .yes ∧ e.responseScope check_7cb2c352e524_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7cb2c352e524_33.branch e = .yes ∧
    e.record check_7cb2c352e524_33.branch check_7cb2c352e524_33.response = .yes :=
  documented_iff check_7cb2c352e524_33 e
example : tests check_7cb2c352e524_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第四十七条（节选）　违反本条例规定，客运经营服务质量考核结果连续两年不合格或者客运经营许可条件发生变化不符合本条例规定的，由交通运输部门吊销客运经营许可；
明示条件分句·处罚条件及认定核对
-/
def check_cde91cab2cd8_47 : Rule :=
  ⟨"违反本条例规定，客运经营服务质量考核结果连续两年不合格或者客运经营许可条件发生变化不符合本条例规定的", "由交通运输部门吊销客运经营许可", .impose⟩
theorem rule_cde91cab2cd8_47 (e : Evidence) :
    inspectCase check_cde91cab2cd8_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cde91cab2cd8_47.situation = .yes ∧ e.responseScope check_cde91cab2cd8_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cde91cab2cd8_47.branch e = .yes ∧
    e.record check_cde91cab2cd8_47.branch check_cde91cab2cd8_47.response = .yes :=
  documented_iff check_cde91cab2cd8_47 e
example : tests check_cde91cab2cd8_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四十二条（节选）　违反本条例规定，房地产经纪机构代收或者代保管存量房买卖资金的，由住房和城乡建设主管部门予以警告，责令限期退赔，并对房地产经纪机构处代收或者代保管资金百分之三十的罚款，对房地产经纪从业人员处代收或者代保管资金百分之五的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_149080b38a14_42 : Rule :=
  ⟨"违反本条例规定，房地产经纪机构代收或者代保管存量房买卖资金的", "由住房和城乡建设主管部门予以警告，责令限期退赔，并对房地产经纪机构处代收或者代保管资金百分之三十的罚款，对房地产经纪从业人员处代收或者代保管资金百分之五的罚款", .impose⟩
theorem rule_149080b38a14_42 (e : Evidence) :
    inspectCase check_149080b38a14_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_149080b38a14_42.situation = .yes ∧ e.responseScope check_149080b38a14_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_149080b38a14_42.branch e = .yes ∧
    e.record check_149080b38a14_42.branch check_149080b38a14_42.response = .yes :=
  documented_iff check_149080b38a14_42 e
example : tests check_149080b38a14_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四十三条（节选）　违反本条例规定，房地产经纪从业人员提供房地产经纪服务时未佩戴服务工牌，或者拒绝委托人查验服务工牌信息的，由住房和城乡建设主管部门予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_149080b38a14_43 : Rule :=
  ⟨"违反本条例规定，房地产经纪从业人员提供房地产经纪服务时未佩戴服务工牌，或者拒绝委托人查验服务工牌信息的", "由住房和城乡建设主管部门予以警告，责令限期改正", .impose⟩
theorem rule_149080b38a14_43 (e : Evidence) :
    inspectCase check_149080b38a14_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_149080b38a14_43.situation = .yes ∧ e.responseScope check_149080b38a14_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_149080b38a14_43.branch e = .yes ∧
    e.record check_149080b38a14_43.branch check_149080b38a14_43.response = .yes :=
  documented_iff check_149080b38a14_43 e
example : tests check_149080b38a14_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四十四条（节选）　房地产经纪从业人员违反本条例规定，有第四十条、第四十一条、第四十二条规定行为之一，逾期未改正的，由住房和城乡建设主管部门责令其暂停从事房地产经纪活动一年；
明示条件分句·责令事项及前提核对
-/
def check_149080b38a14_44 : Rule :=
  ⟨"房地产经纪从业人员违反本条例规定，有第四十条、第四十一条、第四十二条规定行为之一，逾期未改正的", "由住房和城乡建设主管部门责令其暂停从事房地产经纪活动一年", .rectify⟩
theorem rule_149080b38a14_44 (e : Evidence) :
    inspectCase check_149080b38a14_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_149080b38a14_44.situation = .yes ∧ e.responseScope check_149080b38a14_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_149080b38a14_44.branch e = .yes ∧
    e.record check_149080b38a14_44.branch check_149080b38a14_44.response = .yes :=
  documented_iff check_149080b38a14_44 e
example : tests check_149080b38a14_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第十九条（节选）　校车驾驶人违反本条例规定，未按照经审核确定的线路行驶的，由公安机关交通管理部门责令改正，可以处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ed2472ebe6fb_19 : Rule :=
  ⟨"校车驾驶人违反本条例规定，未按照经审核确定的线路行驶的", "由公安机关交通管理部门责令改正，可以处二百元罚款", .impose⟩
theorem rule_ed2472ebe6fb_19 (e : Evidence) :
    inspectCase check_ed2472ebe6fb_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed2472ebe6fb_19.situation = .yes ∧ e.responseScope check_ed2472ebe6fb_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed2472ebe6fb_19.branch e = .yes ∧
    e.record check_ed2472ebe6fb_19.branch check_ed2472ebe6fb_19.response = .yes :=
  documented_iff check_ed2472ebe6fb_19 e
example : tests check_ed2472ebe6fb_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第二十条（节选）　校车服务提供者、配备校车的学校未依照本条例规定指派照管人员随校车全程照管乘车学生的，由公安机关交通管理部门责令改正，可以处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ed2472ebe6fb_20 : Rule :=
  ⟨"校车服务提供者、配备校车的学校未依照本条例规定指派照管人员随校车全程照管乘车学生的", "由公安机关交通管理部门责令改正，可以处五百元罚款", .impose⟩
theorem rule_ed2472ebe6fb_20 (e : Evidence) :
    inspectCase check_ed2472ebe6fb_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed2472ebe6fb_20.situation = .yes ∧ e.responseScope check_ed2472ebe6fb_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed2472ebe6fb_20.branch e = .yes ∧
    e.record check_ed2472ebe6fb_20.branch check_ed2472ebe6fb_20.response = .yes :=
  documented_iff check_ed2472ebe6fb_20 e
example : tests check_ed2472ebe6fb_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第二十一条（节选）　取得校车使用许可的学校、校车服务提供者违反本条例规定，情节严重的，作出许可决定的人民政府可以吊销其校车使用许可，由公安机关交通管理部门收回校车标牌。
明示条件分句·处罚条件及认定核对
-/
def check_ed2472ebe6fb_21 : Rule :=
  ⟨"取得校车使用许可的学校、校车服务提供者违反本条例规定，情节严重的", "作出许可决定的人民政府可以吊销其校车使用许可，由公安机关交通管理部门收回校车标牌", .impose⟩
theorem rule_ed2472ebe6fb_21 (e : Evidence) :
    inspectCase check_ed2472ebe6fb_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed2472ebe6fb_21.situation = .yes ∧ e.responseScope check_ed2472ebe6fb_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed2472ebe6fb_21.branch e = .yes ∧
    e.record check_ed2472ebe6fb_21.branch check_ed2472ebe6fb_21.response = .yes :=
  documented_iff check_ed2472ebe6fb_21 e
example : tests check_ed2472ebe6fb_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第四十一条（节选）　违反本条例规定未将采砂许可证正本留存在采砂地点备查的，由水行政主管部门给予警告或者处以二百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1011717703fe_41 : Rule :=
  ⟨"违反本条例规定未将采砂许可证正本留存在采砂地点备查的", "由水行政主管部门给予警告或者处以二百元的罚款", .impose⟩
theorem rule_1011717703fe_41 (e : Evidence) :
    inspectCase check_1011717703fe_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1011717703fe_41.situation = .yes ∧ e.responseScope check_1011717703fe_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1011717703fe_41.branch e = .yes ∧
    e.record check_1011717703fe_41.branch check_1011717703fe_41.response = .yes :=
  documented_iff check_1011717703fe_41 e
example : tests check_1011717703fe_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
