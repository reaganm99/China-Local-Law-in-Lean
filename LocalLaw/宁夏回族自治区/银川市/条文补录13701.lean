import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第四十四条（节选）　违反本条例规定，未按照建设工程规划许可证的规定建设停车场的，由自然资源主管部门按照《中华人民共和国城乡规划法》的规定予以处罚。
处罚条件及认定核对
-/
def check_ed070bb04c60_44 : Rule :=
  ⟨"违反本条例规定，未按照建设工程规划许可证的规定建设停车场的", "由自然资源主管部门按照《中华人民共和国城乡规划法》的规定予以处罚", .impose⟩
theorem rule_ed070bb04c60_44 (e : Evidence) :
    inspectCase check_ed070bb04c60_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed070bb04c60_44.situation = .yes ∧ e.responseScope check_ed070bb04c60_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed070bb04c60_44.branch e = .yes ∧
    e.record check_ed070bb04c60_44.branch check_ed070bb04c60_44.response = .yes :=
  documented_iff check_ed070bb04c60_44 e
example : tests check_ed070bb04c60_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第五十条（节选）　对违反本条例的其他行为，法律、法规已有处罚规定的，按照有关法律、法规的规定执行。
处理依据转引核对
-/
def check_ed070bb04c60_50 : Rule :=
  ⟨"对违反本条例的其他行为，法律、法规已有处罚规定的", "按照有关法律、法规的规定执行", .refer⟩
theorem rule_ed070bb04c60_50 (e : Evidence) :
    inspectCase check_ed070bb04c60_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed070bb04c60_50.situation = .yes ∧ e.responseScope check_ed070bb04c60_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed070bb04c60_50.branch e = .yes ∧
    e.record check_ed070bb04c60_50.branch check_ed070bb04c60_50.response = .yes :=
  documented_iff check_ed070bb04c60_50 e
example : tests check_ed070bb04c60_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第二十九条（节选）　违反本条例其他规定，法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_e87cadd6622b_29 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_e87cadd6622b_29 (e : Evidence) :
    inspectCase check_e87cadd6622b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e87cadd6622b_29.situation = .yes ∧ e.responseScope check_e87cadd6622b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e87cadd6622b_29.branch e = .yes ∧
    e.record check_e87cadd6622b_29.branch check_e87cadd6622b_29.response = .yes :=
  documented_iff check_e87cadd6622b_29 e
example : tests check_e87cadd6622b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第十九条（节选）　违反本条例其他规定，法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_4396f13557cf_19 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_4396f13557cf_19 (e : Evidence) :
    inspectCase check_4396f13557cf_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4396f13557cf_19.situation = .yes ∧ e.responseScope check_4396f13557cf_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4396f13557cf_19.branch e = .yes ∧
    e.record check_4396f13557cf_19.branch check_4396f13557cf_19.response = .yes :=
  documented_iff check_4396f13557cf_19 e
example : tests check_4396f13557cf_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第三十四条（节选）　用人单位和劳动中介与服务机构，违反国家社会保险费征缴规定的，由人力资源和社会保障主管部门按照有关规定予以处罚。
处罚条件及认定核对
-/
def check_c4e0bfa237bb_34 : Rule :=
  ⟨"用人单位和劳动中介与服务机构，违反国家社会保险费征缴规定的", "由人力资源和社会保障主管部门按照有关规定予以处罚", .impose⟩
theorem rule_c4e0bfa237bb_34 (e : Evidence) :
    inspectCase check_c4e0bfa237bb_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4e0bfa237bb_34.situation = .yes ∧ e.responseScope check_c4e0bfa237bb_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4e0bfa237bb_34.branch e = .yes ∧
    e.record check_c4e0bfa237bb_34.branch check_c4e0bfa237bb_34.response = .yes :=
  documented_iff check_c4e0bfa237bb_34 e
example : tests check_c4e0bfa237bb_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三十六条（节选）　违反本条例第二十一条规定，历史建筑保护责任人无正当理由拒不履行保护责任，致使历史建筑被列入濒危名单或者对历史建筑造成破坏性影响的，由市、县（市）区住房和城乡建设主管部门责令履行保护责任、限期恢复原状或者采取其他补救措施。
责令事项及前提核对
-/
def check_c0619fd4103b_36 : Rule :=
  ⟨"违反本条例第二十一条规定，历史建筑保护责任人无正当理由拒不履行保护责任，致使历史建筑被列入濒危名单或者对历史建筑造成破坏性影响的", "由市、县（市）区住房和城乡建设主管部门责令履行保护责任、限期恢复原状或者采取其他补救措施", .rectify⟩
theorem rule_c0619fd4103b_36 (e : Evidence) :
    inspectCase check_c0619fd4103b_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c0619fd4103b_36.situation = .yes ∧ e.responseScope check_c0619fd4103b_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c0619fd4103b_36.branch e = .yes ∧
    e.record check_c0619fd4103b_36.branch check_c0619fd4103b_36.response = .yes :=
  documented_iff check_c0619fd4103b_36 e
example : tests check_c0619fd4103b_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十七条（节选）　损坏古树名木标志和其他附属设施的，由古树名木管理部门责令其停止违法行为，并可处以五十元至二千元的罚款。
责令事项及前提核对
-/
def check_43ae04c9d50b_17 : Rule :=
  ⟨"损坏古树名木标志和其他附属设施的", "由古树名木管理部门责令其停止违法行为，并可处以五十元至二千元的罚款", .rectify⟩
theorem rule_43ae04c9d50b_17 (e : Evidence) :
    inspectCase check_43ae04c9d50b_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43ae04c9d50b_17.situation = .yes ∧ e.responseScope check_43ae04c9d50b_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43ae04c9d50b_17.branch e = .yes ∧
    e.record check_43ae04c9d50b_17.branch check_43ae04c9d50b_17.response = .yes :=
  documented_iff check_43ae04c9d50b_17 e
example : tests check_43ae04c9d50b_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第二十四条（节选）　砍伐、毁坏古树名木，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_43ae04c9d50b_24 : Rule :=
  ⟨"砍伐、毁坏古树名木，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_43ae04c9d50b_24 (e : Evidence) :
    inspectCase check_43ae04c9d50b_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43ae04c9d50b_24.situation = .yes ∧ e.responseScope check_43ae04c9d50b_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43ae04c9d50b_24.branch e = .yes ∧
    e.record check_43ae04c9d50b_24.branch check_43ae04c9d50b_24.response = .yes :=
  documented_iff check_43ae04c9d50b_24 e
example : tests check_43ae04c9d50b_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第五十条（节选）　违反本条例规定，生产、进口或者销售超过噪声限值的产品的，由市场监督管理部门、海关按照职责分工责令改正，没收违法所得，并处货值金额一倍以上五倍以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
责令事项及前提核对
-/
def check_7ce56fcc2d7c_50 : Rule :=
  ⟨"违反本条例规定，生产、进口或者销售超过噪声限值的产品的", "由市场监督管理部门、海关按照职责分工责令改正，没收违法所得，并处货值金额一倍以上五倍以下的罚款", .rectify⟩
theorem rule_7ce56fcc2d7c_50 (e : Evidence) :
    inspectCase check_7ce56fcc2d7c_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ce56fcc2d7c_50.situation = .yes ∧ e.responseScope check_7ce56fcc2d7c_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ce56fcc2d7c_50.branch e = .yes ∧
    e.record check_7ce56fcc2d7c_50.branch check_7ce56fcc2d7c_50.response = .yes :=
  documented_iff check_7ce56fcc2d7c_50 e
example : tests check_7ce56fcc2d7c_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第五十七条（节选）　市、县（市）城市供水节水主管部门和相关部门及其工作人员，在城市供水节水管理工作中玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_148f56f02fb0_57 : Rule :=
  ⟨"市、县（市）城市供水节水主管部门和相关部门及其工作人员，在城市供水节水管理工作中玩忽职守、滥用职权、徇私舞弊构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_148f56f02fb0_57 (e : Evidence) :
    inspectCase check_148f56f02fb0_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_148f56f02fb0_57.situation = .yes ∧ e.responseScope check_148f56f02fb0_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_148f56f02fb0_57.branch e = .yes ∧
    e.record check_148f56f02fb0_57.branch check_148f56f02fb0_57.response = .yes :=
  documented_iff check_148f56f02fb0_57 e
example : tests check_148f56f02fb0_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第三十三条（节选）　违反本条例规定，未经审批擅自新建、扩建、改建供热工程及变更供热方式的，由供热行政主管部门处以工程造价百分之一以上百分之三以下的罚款。
处罚条件及认定核对
-/
def check_7643bc850a98_33 : Rule :=
  ⟨"违反本条例规定，未经审批擅自新建、扩建、改建供热工程及变更供热方式的", "由供热行政主管部门处以工程造价百分之一以上百分之三以下的罚款", .impose⟩
theorem rule_7643bc850a98_33 (e : Evidence) :
    inspectCase check_7643bc850a98_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7643bc850a98_33.situation = .yes ∧ e.responseScope check_7643bc850a98_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7643bc850a98_33.branch e = .yes ∧
    e.record check_7643bc850a98_33.branch check_7643bc850a98_33.response = .yes :=
  documented_iff check_7643bc850a98_33 e
example : tests check_7643bc850a98_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十七条（节选）　未经市容环境卫生行政主管部门批准，擅自在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施，影响市容的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以处一千元至五千元的罚款。
责令事项及前提核对
-/
def check_0375b653bad7_37 : Rule :=
  ⟨"未经市容环境卫生行政主管部门批准，擅自在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施，影响市容的", "责令其停止违法行为，限期清理、拆除或者采取其他补救措施，可以处一千元至五千元的罚款", .rectify⟩
theorem rule_0375b653bad7_37 (e : Evidence) :
    inspectCase check_0375b653bad7_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0375b653bad7_37.situation = .yes ∧ e.responseScope check_0375b653bad7_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0375b653bad7_37.branch e = .yes ∧
    e.record check_0375b653bad7_37.branch check_0375b653bad7_37.response = .yes :=
  documented_iff check_0375b653bad7_37 e
example : tests check_0375b653bad7_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十八条（节选）　违反本条例规定，单位或者个人在市区内饲养家畜家禽的，责令限期改正；逾期拒不改正的，处二百元至一千元的罚款。
责令事项及前提核对
-/
def check_0375b653bad7_38 : Rule :=
  ⟨"违反本条例规定，单位或者个人在市区内饲养家畜家禽的", "责令限期改正", .rectify⟩
theorem rule_0375b653bad7_38 (e : Evidence) :
    inspectCase check_0375b653bad7_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0375b653bad7_38.situation = .yes ∧ e.responseScope check_0375b653bad7_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0375b653bad7_38.branch e = .yes ∧
    e.record check_0375b653bad7_38.branch check_0375b653bad7_38.response = .yes :=
  documented_iff check_0375b653bad7_38 e
example : tests check_0375b653bad7_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十九条（节选）　违反本条例规定，未经批准擅自拆除环境卫生设施或者未按批准的拆迁方案进行拆迁的，责令停止违法行为，限期采取补救措施，对违法行为单位处十万元至一百万元的罚款。
责令事项及前提核对
-/
def check_0375b653bad7_39 : Rule :=
  ⟨"违反本条例规定，未经批准擅自拆除环境卫生设施或者未按批准的拆迁方案进行拆迁的", "责令停止违法行为，限期采取补救措施，对违法行为单位处十万元至一百万元的罚款", .rectify⟩
theorem rule_0375b653bad7_39 (e : Evidence) :
    inspectCase check_0375b653bad7_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0375b653bad7_39.situation = .yes ∧ e.responseScope check_0375b653bad7_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0375b653bad7_39.branch e = .yes ∧
    e.record check_0375b653bad7_39.branch check_0375b653bad7_39.response = .yes :=
  documented_iff check_0375b653bad7_39 e
example : tests check_0375b653bad7_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第四十四条（节选）　房地产开发主管部门、自然资源主管部门以及其他有关主管部门的工作人员在房地产开发经营管理工作中，玩忽职守、徇私舞弊、滥用职权构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_1b968d79ad37_44 : Rule :=
  ⟨"房地产开发主管部门、自然资源主管部门以及其他有关主管部门的工作人员在房地产开发经营管理工作中，玩忽职守、徇私舞弊、滥用职权构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1b968d79ad37_44 (e : Evidence) :
    inspectCase check_1b968d79ad37_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b968d79ad37_44.situation = .yes ∧ e.responseScope check_1b968d79ad37_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b968d79ad37_44.branch e = .yes ∧
    e.record check_1b968d79ad37_44.branch check_1b968d79ad37_44.response = .yes :=
  documented_iff check_1b968d79ad37_44 e
example : tests check_1b968d79ad37_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第三十四条（节选）　建设、设计、施工图设计文件审查、施工、监理等单位违反本条例规定，法律、行政法规已有行政处罚的，从其规定。
处理依据转引核对
-/
def check_7a9044e63150_34 : Rule :=
  ⟨"建设、设计、施工图设计文件审查、施工、监理等单位违反本条例规定，法律、行政法规已有行政处罚的", "从其规定", .refer⟩
theorem rule_7a9044e63150_34 (e : Evidence) :
    inspectCase check_7a9044e63150_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a9044e63150_34.situation = .yes ∧ e.responseScope check_7a9044e63150_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a9044e63150_34.branch e = .yes ∧
    e.record check_7a9044e63150_34.branch check_7a9044e63150_34.response = .yes :=
  documented_iff check_7a9044e63150_34 e
example : tests check_7a9044e63150_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十三条（节选）　违反本条例第八条、第九条、第十条其他规定的，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_c8cd96b0ebe2_33 : Rule :=
  ⟨"违反本条例第八条、第九条、第十条其他规定的", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_c8cd96b0ebe2_33 (e : Evidence) :
    inspectCase check_c8cd96b0ebe2_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c8cd96b0ebe2_33.situation = .yes ∧ e.responseScope check_c8cd96b0ebe2_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c8cd96b0ebe2_33.branch e = .yes ∧
    e.record check_c8cd96b0ebe2_33.branch check_c8cd96b0ebe2_33.response = .yes :=
  documented_iff check_c8cd96b0ebe2_33 e
example : tests check_c8cd96b0ebe2_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第三十二条（节选）　违反本条例规定的行为，依照相关法律、法规和本条例的规定处罚。
处理依据转引核对
-/
def check_5d1210f9f77a_32 : Rule :=
  ⟨"违反本条例规定的行为", "依照相关法律、法规和本条例的规定处罚", .refer⟩
theorem rule_5d1210f9f77a_32 (e : Evidence) :
    inspectCase check_5d1210f9f77a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d1210f9f77a_32.situation = .yes ∧ e.responseScope check_5d1210f9f77a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d1210f9f77a_32.branch e = .yes ∧
    e.record check_5d1210f9f77a_32.branch check_5d1210f9f77a_32.response = .yes :=
  documented_iff check_5d1210f9f77a_32 e
example : tests check_5d1210f9f77a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十八条（节选）　违反本条例第九条第（二）项规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_00cc04e32c86_18 : Rule :=
  ⟨"违反本条例第九条第（二）项规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_00cc04e32c86_18 (e : Evidence) :
    inspectCase check_00cc04e32c86_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00cc04e32c86_18.situation = .yes ∧ e.responseScope check_00cc04e32c86_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00cc04e32c86_18.branch e = .yes ∧
    e.record check_00cc04e32c86_18.branch check_00cc04e32c86_18.response = .yes :=
  documented_iff check_00cc04e32c86_18 e
example : tests check_00cc04e32c86_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第十九条（节选）　违反本条例第十条第（三）项规定，移动、损坏贺兰山岩画保护标志、界桩及其他保护设施的，由市文物行政部门责令恢复原状或者赔偿损失，处以一千元罚款。
责令事项及前提核对
-/
def check_00cc04e32c86_19 : Rule :=
  ⟨"违反本条例第十条第（三）项规定，移动、损坏贺兰山岩画保护标志、界桩及其他保护设施的", "由市文物行政部门责令恢复原状或者赔偿损失，处以一千元罚款", .rectify⟩
theorem rule_00cc04e32c86_19 (e : Evidence) :
    inspectCase check_00cc04e32c86_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00cc04e32c86_19.situation = .yes ∧ e.responseScope check_00cc04e32c86_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00cc04e32c86_19.branch e = .yes ∧
    e.record check_00cc04e32c86_19.branch check_00cc04e32c86_19.response = .yes :=
  documented_iff check_00cc04e32c86_19 e
example : tests check_00cc04e32c86_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十四条（节选）　违反本条例规定，造成贺兰山岩画及其他文物灭失、损毁的，依法承担民事赔偿责任；构成犯罪的依法追究刑事责任。
赔偿和致损归属核对
-/
def check_00cc04e32c86_24 : Rule :=
  ⟨"违反本条例规定，造成贺兰山岩画及其他文物灭失、损毁的", "依法承担民事赔偿责任", .compensate⟩
theorem rule_00cc04e32c86_24 (e : Evidence) :
    inspectCase check_00cc04e32c86_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00cc04e32c86_24.situation = .yes ∧ e.responseScope check_00cc04e32c86_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00cc04e32c86_24.branch e = .yes ∧
    e.record check_00cc04e32c86_24.branch check_00cc04e32c86_24.response = .yes :=
  documented_iff check_00cc04e32c86_24 e
example : tests check_00cc04e32c86_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十九条（节选）　侵占、私分或者挪用青年志愿者协会资产的，按有关规定追究责任；构或犯罪的，由司法机关依法追究刑事责任。
处理依据转引核对
-/
def check_c05034812ede_29 : Rule :=
  ⟨"侵占、私分或者挪用青年志愿者协会资产的", "按有关规定追究责任", .refer⟩
theorem rule_c05034812ede_29 (e : Evidence) :
    inspectCase check_c05034812ede_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c05034812ede_29.situation = .yes ∧ e.responseScope check_c05034812ede_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c05034812ede_29.branch e = .yes ∧
    e.record check_c05034812ede_29.branch check_c05034812ede_29.response = .yes :=
  documented_iff check_c05034812ede_29 e
example : tests check_c05034812ede_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第三十三条（节选）　从事餐厨垃圾经营性处置服务的企业违反本条例第十九条规定的，由市场监管主管部门依照相关法律法规的规定予以处罚。
处罚条件及认定核对
-/
def check_9ae426393193_33 : Rule :=
  ⟨"从事餐厨垃圾经营性处置服务的企业违反本条例第十九条规定的", "由市场监管主管部门依照相关法律法规的规定予以处罚", .impose⟩
theorem rule_9ae426393193_33 (e : Evidence) :
    inspectCase check_9ae426393193_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ae426393193_33.situation = .yes ∧ e.responseScope check_9ae426393193_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ae426393193_33.branch e = .yes ∧
    e.record check_9ae426393193_33.branch check_9ae426393193_33.response = .yes :=
  documented_iff check_9ae426393193_33 e
example : tests check_9ae426393193_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
