import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第二十四条（节选）　单位或个人以虚报、冒领等手段骗取专利专项资金的，由有关部门按照国务院《财政违法行为处罚处分条例》的规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_515045575a24_24 : Rule :=
  ⟨"单位或个人以虚报、冒领等手段骗取专利专项资金的", "由有关部门按照国务院《财政违法行为处罚处分条例》的规定进行处罚", .impose⟩
theorem rule_515045575a24_24 (e : Evidence) :
    inspectCase check_515045575a24_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_515045575a24_24.situation = .yes ∧ e.responseScope check_515045575a24_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_515045575a24_24.branch e = .yes ∧
    e.record check_515045575a24_24.branch check_515045575a24_24.response = .yes :=
  documented_iff check_515045575a24_24 e
example : tests check_515045575a24_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第四十八条（节选）　工资集体协商代表或者其他参与人员违反本条例规定，泄露在协商过程中获知的商业秘密的，依法承担相应的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_e54f0ca5cc62_48 : Rule :=
  ⟨"工资集体协商代表或者其他参与人员违反本条例规定，泄露在协商过程中获知的商业秘密的", "依法承担相应的法律责任", .liability⟩
theorem rule_e54f0ca5cc62_48 (e : Evidence) :
    inspectCase check_e54f0ca5cc62_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e54f0ca5cc62_48.situation = .yes ∧ e.responseScope check_e54f0ca5cc62_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e54f0ca5cc62_48.branch e = .yes ∧
    e.record check_e54f0ca5cc62_48.branch check_e54f0ca5cc62_48.response = .yes :=
  documented_iff check_e54f0ca5cc62_48 e
example : tests check_e54f0ca5cc62_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第二十五条（节选）　警务辅助人员违反本规定的，按照有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_b9024af08017_25 : Rule :=
  ⟨"警务辅助人员违反本规定的", "按照有关规定处理", .refer⟩
theorem rule_b9024af08017_25 (e : Evidence) :
    inspectCase check_b9024af08017_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b9024af08017_25.situation = .yes ∧ e.responseScope check_b9024af08017_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b9024af08017_25.branch e = .yes ∧
    e.record check_b9024af08017_25.branch check_b9024af08017_25.response = .yes :=
  documented_iff check_b9024af08017_25 e
example : tests check_b9024af08017_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第四十条（节选）　违反本条例第十三条、第十四条规定的，由市城市绿化行政主管部门或其委托的市城市绿化管理机构、市城市绿化质量安全监督机构按照《中华人民共和国招标投标法》、《建设工程质量管理条例》、《建设工程安全生产管理条例》等法律法规处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1b4dd39acc1e_40 : Rule :=
  ⟨"违反本条例第十三条、第十四条规定的", "由市城市绿化行政主管部门或其委托的市城市绿化管理机构、市城市绿化质量安全监督机构按照《中华人民共和国招标投标法》、《建设工程质量管理条例》、《建设工程安全生产管理条例》等法律法规处罚", .impose⟩
theorem rule_1b4dd39acc1e_40 (e : Evidence) :
    inspectCase check_1b4dd39acc1e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1b4dd39acc1e_40.situation = .yes ∧ e.responseScope check_1b4dd39acc1e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1b4dd39acc1e_40.branch e = .yes ∧
    e.record check_1b4dd39acc1e_40.branch check_1b4dd39acc1e_40.response = .yes :=
  documented_iff check_1b4dd39acc1e_40 e
example : tests check_1b4dd39acc1e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第四十一条（节选）　特许经营者在经营活动中违反有关法律、法规、规章规定的，由有关部门按照相关法律、法规、规章的规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e7856c8760e3_41 : Rule :=
  ⟨"特许经营者在经营活动中违反有关法律、法规、规章规定的", "由有关部门按照相关法律、法规、规章的规定进行处罚", .impose⟩
theorem rule_e7856c8760e3_41 (e : Evidence) :
    inspectCase check_e7856c8760e3_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7856c8760e3_41.situation = .yes ∧ e.responseScope check_e7856c8760e3_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7856c8760e3_41.branch e = .yes ∧
    e.record check_e7856c8760e3_41.branch check_e7856c8760e3_41.response = .yes :=
  documented_iff check_e7856c8760e3_41 e
example : tests check_e7856c8760e3_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第三十八条（节选）　违反本条例第二十七条第一款规定，未按照规定定期对大型户外广告设施进行安全检测和检查，或者未按照规定提交安全检测报告的，处二千元以上二万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_614877fca674_38 : Rule :=
  ⟨"违反本条例第二十七条第一款规定，未按照规定定期对大型户外广告设施进行安全检测和检查，或者未按照规定提交安全检测报告的", "处二千元以上二万元以下罚款", .impose⟩
theorem rule_614877fca674_38 (e : Evidence) :
    inspectCase check_614877fca674_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_614877fca674_38.situation = .yes ∧ e.responseScope check_614877fca674_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_614877fca674_38.branch e = .yes ∧
    e.record check_614877fca674_38.branch check_614877fca674_38.response = .yes :=
  documented_iff check_614877fca674_38 e
example : tests check_614877fca674_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第六十四条（节选）　违反本条例第五十三条第三款规定，为旅行社提供交易服务的第三方网络交易平台未在旅游产品页面的显著位置标明旅行社业务许可证信息的，由市场监督管理部门予以警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_03816d55ea45_64 : Rule :=
  ⟨"违反本条例第五十三条第三款规定，为旅行社提供交易服务的第三方网络交易平台未在旅游产品页面的显著位置标明旅行社业务许可证信息的", "由市场监督管理部门予以警告，责令改正", .impose⟩
theorem rule_03816d55ea45_64 (e : Evidence) :
    inspectCase check_03816d55ea45_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03816d55ea45_64.situation = .yes ∧ e.responseScope check_03816d55ea45_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03816d55ea45_64.branch e = .yes ∧
    e.record check_03816d55ea45_64.branch check_03816d55ea45_64.response = .yes :=
  documented_iff check_03816d55ea45_64 e
example : tests check_03816d55ea45_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第十五条（节选）　违反本规定，构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的有关规定给予处罚。
明示条件分句·处理依据转引核对
-/
def check_77609b694217_15 : Rule :=
  ⟨"违反本规定，构成违反治安管理行为的", "依照《中华人民共和国治安管理处罚法》的有关规定给予处罚", .refer⟩
theorem rule_77609b694217_15 (e : Evidence) :
    inspectCase check_77609b694217_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77609b694217_15.situation = .yes ∧ e.responseScope check_77609b694217_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77609b694217_15.branch e = .yes ∧
    e.record check_77609b694217_15.branch check_77609b694217_15.response = .yes :=
  documented_iff check_77609b694217_15 e
example : tests check_77609b694217_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第二十三条（节选）　违反本条例规定，在西湖龙井茶基地和西湖龙井茶后备基地内倾倒、堆放和处置废弃物的，由环境保护或市容环卫行政执法部门按照有关法律和法规规定进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_175d35d3724c_23 : Rule :=
  ⟨"违反本条例规定，在西湖龙井茶基地和西湖龙井茶后备基地内倾倒、堆放和处置废弃物的", "由环境保护或市容环卫行政执法部门按照有关法律和法规规定进行处罚", .impose⟩
theorem rule_175d35d3724c_23 (e : Evidence) :
    inspectCase check_175d35d3724c_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_175d35d3724c_23.situation = .yes ∧ e.responseScope check_175d35d3724c_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_175d35d3724c_23.branch e = .yes ∧
    e.record check_175d35d3724c_23.branch check_175d35d3724c_23.response = .yes :=
  documented_iff check_175d35d3724c_23 e
example : tests check_175d35d3724c_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第六十条（节选）　违反本条例第十条规定，未安装、使用符合国家标准的行驶记录仪、车载卫星定位终端或者符合规定的转向可视系统的，由公安机关交通管理部门责令其限期改正，对车辆所有人或者驾驶人处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_77762c64847f_60 : Rule :=
  ⟨"违反本条例第十条规定，未安装、使用符合国家标准的行驶记录仪、车载卫星定位终端或者符合规定的转向可视系统的", "由公安机关交通管理部门责令其限期改正，对车辆所有人或者驾驶人处二百元罚款", .impose⟩
theorem rule_77762c64847f_60 (e : Evidence) :
    inspectCase check_77762c64847f_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77762c64847f_60.situation = .yes ∧ e.responseScope check_77762c64847f_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77762c64847f_60.branch e = .yes ∧
    e.record check_77762c64847f_60.branch check_77762c64847f_60.response = .yes :=
  documented_iff check_77762c64847f_60 e
example : tests check_77762c64847f_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第六十五条（节选）　违反本条例第十九条规定，在车辆上安装或者使用妨碍交通安全装置的，由公安机关交通管理部门收缴其非法装置，对机动车驾驶人处二百元罚款，对非机动车驾驶人处五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_77762c64847f_65 : Rule :=
  ⟨"违反本条例第十九条规定，在车辆上安装或者使用妨碍交通安全装置的", "由公安机关交通管理部门收缴其非法装置，对机动车驾驶人处二百元罚款，对非机动车驾驶人处五十元罚款", .impose⟩
theorem rule_77762c64847f_65 (e : Evidence) :
    inspectCase check_77762c64847f_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77762c64847f_65.situation = .yes ∧ e.responseScope check_77762c64847f_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77762c64847f_65.branch e = .yes ∧
    e.record check_77762c64847f_65.branch check_77762c64847f_65.response = .yes :=
  documented_iff check_77762c64847f_65 e
example : tests check_77762c64847f_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
