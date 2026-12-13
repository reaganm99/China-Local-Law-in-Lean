import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三十八条（节选）　投标人、招标代理机构违反本条例第二十条、第二十一条规定的，由有关行政监督部门依法处罚；情节严重的，由综合监督管理机构取消投标人、招标代理机构三年进入公共资源交易中心参与交易活动的资格；情节特别严重的，取消永久进入公共资源交易中心参与交易活动的资格；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_f89ec83c9176_38 : Rule :=
  ⟨"投标人、招标代理机构违反本条例第二十条、第二十一条规定的", "由有关行政监督部门依法处罚", .impose⟩
theorem rule_f89ec83c9176_38 (e : Evidence) :
    inspectCase check_f89ec83c9176_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f89ec83c9176_38.situation = .yes ∧ e.responseScope check_f89ec83c9176_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f89ec83c9176_38.branch e = .yes ∧
    e.record check_f89ec83c9176_38.branch check_f89ec83c9176_38.response = .yes :=
  documented_iff check_f89ec83c9176_38 e
example : tests check_f89ec83c9176_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第六十条（节选）　违反本条例第三十条规定，农产品生产企业、农民专业合作社、规模化生产农户未按照规定开具承诺达标合格证的，由农业农村主管部门予以批评教育，责令改正；逾期不改正的，处100元以上1千元以下罚款。
责令事项及前提核对
-/
def check_c543ab12af9d_60 : Rule :=
  ⟨"违反本条例第三十条规定，农产品生产企业、农民专业合作社、规模化生产农户未按照规定开具承诺达标合格证的", "由农业农村主管部门予以批评教育，责令改正", .rectify⟩
theorem rule_c543ab12af9d_60 (e : Evidence) :
    inspectCase check_c543ab12af9d_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c543ab12af9d_60.situation = .yes ∧ e.responseScope check_c543ab12af9d_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c543ab12af9d_60.branch e = .yes ∧
    e.record check_c543ab12af9d_60.branch check_c543ab12af9d_60.response = .yes :=
  documented_iff check_c543ab12af9d_60 e
example : tests check_c543ab12af9d_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十七条（节选）　违反本条例规定，造成集体资产重大损失、构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_bf2ee9bb75b2_27 : Rule :=
  ⟨"违反本条例规定，造成集体资产重大损失、构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_bf2ee9bb75b2_27 (e : Evidence) :
    inspectCase check_bf2ee9bb75b2_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf2ee9bb75b2_27.situation = .yes ∧ e.responseScope check_bf2ee9bb75b2_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf2ee9bb75b2_27.branch e = .yes ∧
    e.record check_bf2ee9bb75b2_27.branch check_bf2ee9bb75b2_27.response = .yes :=
  documented_iff check_bf2ee9bb75b2_27 e
example : tests check_bf2ee9bb75b2_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十二条（节选）　情节严重的，由行政主管部门或监察机关追究责任单位主要负责人和直接责任人的责任。
追责前提及认定核对
-/
def check_65e679f0a48d_32 : Rule :=
  ⟨"情节严重的", "由行政主管部门或监察机关追究责任单位主要负责人和直接责任人的责任", .liability⟩
theorem rule_65e679f0a48d_32 (e : Evidence) :
    inspectCase check_65e679f0a48d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65e679f0a48d_32.situation = .yes ∧ e.responseScope check_65e679f0a48d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65e679f0a48d_32.branch e = .yes ∧
    e.record check_65e679f0a48d_32.branch check_65e679f0a48d_32.response = .yes :=
  documented_iff check_65e679f0a48d_32 e
example : tests check_65e679f0a48d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十五条（节选）　构成犯罪的，由司法机关追究刑事责任。
追责前提及认定核对
-/
def check_65e679f0a48d_35 : Rule :=
  ⟨"构成犯罪的", "由司法机关追究刑事责任", .liability⟩
theorem rule_65e679f0a48d_35 (e : Evidence) :
    inspectCase check_65e679f0a48d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65e679f0a48d_35.situation = .yes ∧ e.responseScope check_65e679f0a48d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65e679f0a48d_35.branch e = .yes ∧
    e.record check_65e679f0a48d_35.branch check_65e679f0a48d_35.response = .yes :=
  documented_iff check_65e679f0a48d_35 e
example : tests check_65e679f0a48d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十四条（节选）　持有、储存本办法禁止销售的产品数量超过合理自用数一倍以上、拒不如实提供其来源及有关情况的，按违法销售处理。
处理依据转引核对
-/
def check_eb8144c73feb_24 : Rule :=
  ⟨"持有、储存本办法禁止销售的产品数量超过合理自用数一倍以上、拒不如实提供其来源及有关情况的", "按违法销售处理", .refer⟩
theorem rule_eb8144c73feb_24 (e : Evidence) :
    inspectCase check_eb8144c73feb_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_24.situation = .yes ∧ e.responseScope check_eb8144c73feb_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_24.branch e = .yes ∧
    e.record check_eb8144c73feb_24.branch check_eb8144c73feb_24.response = .yes :=
  documented_iff check_eb8144c73feb_24 e
example : tests check_eb8144c73feb_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十六条（节选）　产品质量违法行为，《产品质量法》及有关法律法规已作出行政处罚规定的，从其规定。
处理依据转引核对
-/
def check_eb8144c73feb_26 : Rule :=
  ⟨"产品质量违法行为，《产品质量法》及有关法律法规已作出行政处罚规定的", "从其规定", .refer⟩
theorem rule_eb8144c73feb_26 (e : Evidence) :
    inspectCase check_eb8144c73feb_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_26.situation = .yes ∧ e.responseScope check_eb8144c73feb_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_26.branch e = .yes ∧
    e.record check_eb8144c73feb_26.branch check_eb8144c73feb_26.response = .yes :=
  documented_iff check_eb8144c73feb_26 e
example : tests check_eb8144c73feb_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十八条（节选）　生产、销售国家明令禁止生产、销售的产品的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_eb8144c73feb_28 : Rule :=
  ⟨"生产、销售国家明令禁止生产、销售的产品的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款", .rectify⟩
theorem rule_eb8144c73feb_28 (e : Evidence) :
    inspectCase check_eb8144c73feb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_28.situation = .yes ∧ e.responseScope check_eb8144c73feb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_28.branch e = .yes ∧
    e.record check_eb8144c73feb_28.branch check_eb8144c73feb_28.response = .yes :=
  documented_iff check_eb8144c73feb_28 e
example : tests check_eb8144c73feb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十九条（节选）　生产者、销售者伪造、冒用商品条码的，责令改正，处5千元以上3万元以下的罚款。
责令事项及前提核对
-/
def check_eb8144c73feb_29 : Rule :=
  ⟨"生产者、销售者伪造、冒用商品条码的", "责令改正，处5千元以上3万元以下的罚款", .rectify⟩
theorem rule_eb8144c73feb_29 (e : Evidence) :
    inspectCase check_eb8144c73feb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_29.situation = .yes ∧ e.responseScope check_eb8144c73feb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_29.branch e = .yes ∧
    e.record check_eb8144c73feb_29.branch check_eb8144c73feb_29.response = .yes :=
  documented_iff check_eb8144c73feb_29 e
example : tests check_eb8144c73feb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十七条（节选）　有义务协助代表执行代表职务而拒绝履行义务的，有关单位应当予以批评教育，直至给予处分。
处分对象及认定核对
-/
def check_8ce4bcdbcd26_57 : Rule :=
  ⟨"有义务协助代表执行代表职务而拒绝履行义务的", "有关单位应当予以批评教育，直至给予处分", .discipline⟩
theorem rule_8ce4bcdbcd26_57 (e : Evidence) :
    inspectCase check_8ce4bcdbcd26_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ce4bcdbcd26_57.situation = .yes ∧ e.responseScope check_8ce4bcdbcd26_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ce4bcdbcd26_57.branch e = .yes ∧
    e.record check_8ce4bcdbcd26_57.branch check_8ce4bcdbcd26_57.response = .yes :=
  documented_iff check_8ce4bcdbcd26_57 e
example : tests check_8ce4bcdbcd26_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十四条（节选）　违反本办法，房地产开发企业未到建设行政主管部门确定资质等级和业务范围，擅自从事房地产开发业务或不按资质等级和业务范围擅自扩大业务范围的，由市、县建设行政主管部门处以开发投资额1％到5％的罚款。
处罚条件及认定核对
-/
def check_fda55aeaff0f_34 : Rule :=
  ⟨"违反本办法，房地产开发企业未到建设行政主管部门确定资质等级和业务范围，擅自从事房地产开发业务或不按资质等级和业务范围擅自扩大业务范围的", "由市、县建设行政主管部门处以开发投资额1％到5％的罚款", .impose⟩
theorem rule_fda55aeaff0f_34 (e : Evidence) :
    inspectCase check_fda55aeaff0f_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fda55aeaff0f_34.situation = .yes ∧ e.responseScope check_fda55aeaff0f_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fda55aeaff0f_34.branch e = .yes ∧
    e.record check_fda55aeaff0f_34.branch check_fda55aeaff0f_34.response = .yes :=
  documented_iff check_fda55aeaff0f_34 e
example : tests check_fda55aeaff0f_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十五条（节选）　违反本办法，不申请房地产交易登记，不申报房地产转让成交价、瞒报或者作不实申报的，由市、县房产管理部门责令限期补办登记手续、申报成交价，可以并处罚款。
责令事项及前提核对
-/
def check_fda55aeaff0f_35 : Rule :=
  ⟨"违反本办法，不申请房地产交易登记，不申报房地产转让成交价、瞒报或者作不实申报的", "由市、县房产管理部门责令限期补办登记手续、申报成交价，可以并处罚款", .rectify⟩
theorem rule_fda55aeaff0f_35 (e : Evidence) :
    inspectCase check_fda55aeaff0f_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fda55aeaff0f_35.situation = .yes ∧ e.responseScope check_fda55aeaff0f_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fda55aeaff0f_35.branch e = .yes ∧
    e.record check_fda55aeaff0f_35.branch check_fda55aeaff0f_35.response = .yes :=
  documented_iff check_fda55aeaff0f_35 e
example : tests check_fda55aeaff0f_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十六条（节选）　违反本办法，未付清土地使用权出让金未取得土地使用权证书，或者未按照出让合同约定进行投资开发，转让土地使用权的，由县级以上人民政府土地管理部门没收违法所得，可以并处出让金额5％至10％的罚款。
处罚条件及认定核对
-/
def check_fda55aeaff0f_36 : Rule :=
  ⟨"违反本办法，未付清土地使用权出让金未取得土地使用权证书，或者未按照出让合同约定进行投资开发，转让土地使用权的", "由县级以上人民政府土地管理部门没收违法所得，可以并处出让金额5％至10％的罚款", .impose⟩
theorem rule_fda55aeaff0f_36 (e : Evidence) :
    inspectCase check_fda55aeaff0f_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fda55aeaff0f_36.situation = .yes ∧ e.responseScope check_fda55aeaff0f_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fda55aeaff0f_36.branch e = .yes ∧
    e.record check_fda55aeaff0f_36.branch check_fda55aeaff0f_36.response = .yes :=
  documented_iff check_fda55aeaff0f_36 e
example : tests check_fda55aeaff0f_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第四十条（节选）　当事人利用非法手段获得房地产权属证书的，由发证机关收回房地产权属证书或宣布其房地产权属证书作废，并处以五千元至一万元的罚款。
处罚条件及认定核对
-/
def check_fda55aeaff0f_40 : Rule :=
  ⟨"当事人利用非法手段获得房地产权属证书的", "由发证机关收回房地产权属证书或宣布其房地产权属证书作废，并处以五千元至一万元的罚款", .impose⟩
theorem rule_fda55aeaff0f_40 (e : Evidence) :
    inspectCase check_fda55aeaff0f_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fda55aeaff0f_40.situation = .yes ∧ e.responseScope check_fda55aeaff0f_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fda55aeaff0f_40.branch e = .yes ∧
    e.record check_fda55aeaff0f_40.branch check_fda55aeaff0f_40.response = .yes :=
  documented_iff check_fda55aeaff0f_40 e
example : tests check_fda55aeaff0f_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三十条（节选）　上列第一项施行终止妊娠手术造成严重后果的，依法追究刑事责任。
追责前提及认定核对
-/
def check_55aa4e3a1c75_30 : Rule :=
  ⟨"上列第一项施行终止妊娠手术造成严重后果的", "依法追究刑事责任", .liability⟩
theorem rule_55aa4e3a1c75_30 (e : Evidence) :
    inspectCase check_55aa4e3a1c75_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_55aa4e3a1c75_30.situation = .yes ∧ e.responseScope check_55aa4e3a1c75_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_55aa4e3a1c75_30.branch e = .yes ∧
    e.record check_55aa4e3a1c75_30.branch check_55aa4e3a1c75_30.response = .yes :=
  documented_iff check_55aa4e3a1c75_30 e
example : tests check_55aa4e3a1c75_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第二十四条（节选）　卫生行政部门及其工作人员在献血、用血的监督管理工作中，玩忽职守，尚不构成犯罪的，给予行政处分；造成严重后果，构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_464f23542bda_24 : Rule :=
  ⟨"卫生行政部门及其工作人员在献血、用血的监督管理工作中，玩忽职守，尚不构成犯罪的", "给予行政处分", .discipline⟩
theorem rule_464f23542bda_24 (e : Evidence) :
    inspectCase check_464f23542bda_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_464f23542bda_24.situation = .yes ∧ e.responseScope check_464f23542bda_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_464f23542bda_24.branch e = .yes ∧
    e.record check_464f23542bda_24.branch check_464f23542bda_24.response = .yes :=
  documented_iff check_464f23542bda_24 e
example : tests check_464f23542bda_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六十四条（节选）　本办法另有规定的，依照规定处罚。
处理依据转引核对
-/
def check_c95c89e21102_64 : Rule :=
  ⟨"本办法另有规定的", "依照规定处罚", .refer⟩
theorem rule_c95c89e21102_64 (e : Evidence) :
    inspectCase check_c95c89e21102_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c95c89e21102_64.situation = .yes ∧ e.responseScope check_c95c89e21102_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c95c89e21102_64.branch e = .yes ∧
    e.record check_c95c89e21102_64.branch check_c95c89e21102_64.response = .yes :=
  documented_iff check_c95c89e21102_64 e
example : tests check_c95c89e21102_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第三十七条（节选）　违反本办法第三十一条规定，截留、挤占、挪用防洪、救灾资金和物资，构成犯罪的，依法追究单位负责人和直接当事人的刑事责任；尚不构成犯罪的，给予处分。
追责前提及认定核对
-/
def check_b04108c9d107_37 : Rule :=
  ⟨"违反本办法第三十一条规定，截留、挤占、挪用防洪、救灾资金和物资，构成犯罪的", "依法追究单位负责人和直接当事人的刑事责任", .liability⟩
theorem rule_b04108c9d107_37 (e : Evidence) :
    inspectCase check_b04108c9d107_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b04108c9d107_37.situation = .yes ∧ e.responseScope check_b04108c9d107_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b04108c9d107_37.branch e = .yes ∧
    e.record check_b04108c9d107_37.branch check_b04108c9d107_37.response = .yes :=
  documented_iff check_b04108c9d107_37 e
example : tests check_b04108c9d107_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十三条（节选）　对违反《集会游行示威法》和本办法规定的，按照《集会游行示威法》的相应条款追究法律责任。
处理依据转引核对
-/
def check_f5ce9bba9c43_23 : Rule :=
  ⟨"对违反《集会游行示威法》和本办法规定的", "按照《集会游行示威法》的相应条款追究法律责任", .refer⟩
theorem rule_f5ce9bba9c43_23 (e : Evidence) :
    inspectCase check_f5ce9bba9c43_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5ce9bba9c43_23.situation = .yes ∧ e.responseScope check_f5ce9bba9c43_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5ce9bba9c43_23.branch e = .yes ∧
    e.record check_f5ce9bba9c43_23.branch check_f5ce9bba9c43_23.response = .yes :=
  documented_iff check_f5ce9bba9c43_23 e
example : tests check_f5ce9bba9c43_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十八条（节选）　国家机关及其工作人员在抗旱工作中滥用职权、玩忽职守、徇私舞弊的，由所在单位或者上级主管机关、监察机关责令改正；对负有责任的领导人员和直接责任人员依法给予处分；涉嫌犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_1adf542f1ca6_18 : Rule :=
  ⟨"国家机关及其工作人员在抗旱工作中滥用职权、玩忽职守、徇私舞弊的", "由所在单位或者上级主管机关、监察机关责令改正", .rectify⟩
theorem rule_1adf542f1ca6_18 (e : Evidence) :
    inspectCase check_1adf542f1ca6_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1adf542f1ca6_18.situation = .yes ∧ e.responseScope check_1adf542f1ca6_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1adf542f1ca6_18.branch e = .yes ∧
    e.record check_1adf542f1ca6_18.branch check_1adf542f1ca6_18.response = .yes :=
  documented_iff check_1adf542f1ca6_18 e
example : tests check_1adf542f1ca6_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十四条（节选）　违反本条例第十条的规定，擅自移动或者破坏林业服务标志和设施的，责令其限期恢复原状；逾期不恢复原状的，由县级以上林业主管部门代为恢复，所需费用由违法者支付。
责令事项及前提核对
-/
def check_c5379a1fe1a7_24 : Rule :=
  ⟨"违反本条例第十条的规定，擅自移动或者破坏林业服务标志和设施的", "责令其限期恢复原状", .rectify⟩
theorem rule_c5379a1fe1a7_24 (e : Evidence) :
    inspectCase check_c5379a1fe1a7_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5379a1fe1a7_24.situation = .yes ∧ e.responseScope check_c5379a1fe1a7_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5379a1fe1a7_24.branch e = .yes ∧
    e.record check_c5379a1fe1a7_24.branch check_c5379a1fe1a7_24.response = .yes :=
  documented_iff check_c5379a1fe1a7_24 e
example : tests check_c5379a1fe1a7_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第四十一条（节选）　在河道违法采砂的，由河道采砂主管部门按照本条例第三十八条规定处罚，并没收采砂船舶（机具）。
处罚条件及认定核对
-/
def check_4eae8bf072a2_41 : Rule :=
  ⟨"在河道违法采砂的", "由河道采砂主管部门按照本条例第三十八条规定处罚，并没收采砂船舶（机具）", .impose⟩
theorem rule_4eae8bf072a2_41 (e : Evidence) :
    inspectCase check_4eae8bf072a2_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4eae8bf072a2_41.situation = .yes ∧ e.responseScope check_4eae8bf072a2_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4eae8bf072a2_41.branch e = .yes ∧
    e.record check_4eae8bf072a2_41.branch check_4eae8bf072a2_41.response = .yes :=
  documented_iff check_4eae8bf072a2_41 e
example : tests check_4eae8bf072a2_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第四十五条（节选）　县级以上人民政府河道采砂主管部门及其他负有河道采砂监督管理职责的部门在查处采砂违法行为时，发现涉嫌犯罪的，应当依法移送司法机关追究刑事责任。
追责前提及认定核对
-/
def check_4eae8bf072a2_45 : Rule :=
  ⟨"县级以上人民政府河道采砂主管部门及其他负有河道采砂监督管理职责的部门在查处采砂违法行为时，发现涉嫌犯罪的", "应当依法移送司法机关追究刑事责任", .liability⟩
theorem rule_4eae8bf072a2_45 (e : Evidence) :
    inspectCase check_4eae8bf072a2_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4eae8bf072a2_45.situation = .yes ∧ e.responseScope check_4eae8bf072a2_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4eae8bf072a2_45.branch e = .yes ∧
    e.record check_4eae8bf072a2_45.branch check_4eae8bf072a2_45.response = .yes :=
  documented_iff check_4eae8bf072a2_45 e
example : tests check_4eae8bf072a2_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第五十五条（节选）　违反本条例规定，侵犯流动人口合法权益的，按照相关法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_176346ce7c47_55 : Rule :=
  ⟨"违反本条例规定，侵犯流动人口合法权益的", "按照相关法律、法规的规定进行处罚", .refer⟩
theorem rule_176346ce7c47_55 (e : Evidence) :
    inspectCase check_176346ce7c47_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_176346ce7c47_55.situation = .yes ∧ e.responseScope check_176346ce7c47_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_176346ce7c47_55.branch e = .yes ∧
    e.record check_176346ce7c47_55.branch check_176346ce7c47_55.response = .yes :=
  documented_iff check_176346ce7c47_55 e
example : tests check_176346ce7c47_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第二十七条（节选）　未依照本条例第七条、第九条的规定履行相应职责的，由同级爱卫会责令改正、通报批评，或者建议同级人民政府追究主管人员和直接责任人员的行政责任。
责令事项及前提核对
-/
def check_9b9720f8ac2b_27 : Rule :=
  ⟨"未依照本条例第七条、第九条的规定履行相应职责的", "由同级爱卫会责令改正、通报批评，或者建议同级人民政府追究主管人员和直接责任人员的行政责任", .rectify⟩
theorem rule_9b9720f8ac2b_27 (e : Evidence) :
    inspectCase check_9b9720f8ac2b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b9720f8ac2b_27.situation = .yes ∧ e.responseScope check_9b9720f8ac2b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b9720f8ac2b_27.branch e = .yes ∧
    e.record check_9b9720f8ac2b_27.branch check_9b9720f8ac2b_27.response = .yes :=
  documented_iff check_9b9720f8ac2b_27 e
example : tests check_9b9720f8ac2b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十五条（节选）　违反本条例规定采取破坏性开采方法开采矿产资源的，由省地质矿产部门处以相当于矿产资源损失价值20％以上50％以下罚款，并可由原发证机关吊销采矿许可证；造成矿产资源严重破坏，构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_5816917c217b_25 : Rule :=
  ⟨"违反本条例规定采取破坏性开采方法开采矿产资源的", "由省地质矿产部门处以相当于矿产资源损失价值20％以上50％以下罚款，并可由原发证机关吊销采矿许可证", .impose⟩
theorem rule_5816917c217b_25 (e : Evidence) :
    inspectCase check_5816917c217b_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5816917c217b_25.situation = .yes ∧ e.responseScope check_5816917c217b_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5816917c217b_25.branch e = .yes ∧
    e.record check_5816917c217b_25.branch check_5816917c217b_25.response = .yes :=
  documented_iff check_5816917c217b_25 e
example : tests check_5816917c217b_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十八条（节选）　违反本条例构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_a92d71086f35_18 : Rule :=
  ⟨"违反本条例构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_a92d71086f35_18 (e : Evidence) :
    inspectCase check_a92d71086f35_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a92d71086f35_18.situation = .yes ∧ e.responseScope check_a92d71086f35_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a92d71086f35_18.branch e = .yes ∧
    e.record check_a92d71086f35_18.branch check_a92d71086f35_18.response = .yes :=
  documented_iff check_a92d71086f35_18 e
example : tests check_a92d71086f35_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十三条（节选）　违反本条例第十九条第一项、第三项规定，在铁路线路安全保护区内拓荒或者焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质的，由铁路监管部门责令改正；拒不改正的，对单位处5千元以上5万元以下罚款，对个人处500元以上2千元以下罚款。
责令事项及前提核对
-/
def check_de1fa597a792_53 : Rule :=
  ⟨"违反本条例第十九条第一项、第三项规定，在铁路线路安全保护区内拓荒或者焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质的", "由铁路监管部门责令改正", .rectify⟩
theorem rule_de1fa597a792_53 (e : Evidence) :
    inspectCase check_de1fa597a792_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de1fa597a792_53.situation = .yes ∧ e.responseScope check_de1fa597a792_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de1fa597a792_53.branch e = .yes ∧
    e.record check_de1fa597a792_53.branch check_de1fa597a792_53.response = .yes :=
  documented_iff check_de1fa597a792_53 e
example : tests check_de1fa597a792_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十七条（节选）　学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责或者歧视、虐待相关未成年人的，由教育等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_cfc90dae5a2f_57 : Rule :=
  ⟨"学校及其教职员工违反本条例规定，不履行预防未成年人犯罪工作职责或者歧视、虐待相关未成年人的", "由教育等部门责令改正，通报批评", .rectify⟩
theorem rule_cfc90dae5a2f_57 (e : Evidence) :
    inspectCase check_cfc90dae5a2f_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cfc90dae5a2f_57.situation = .yes ∧ e.responseScope check_cfc90dae5a2f_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cfc90dae5a2f_57.branch e = .yes ∧
    e.record check_cfc90dae5a2f_57.branch check_cfc90dae5a2f_57.response = .yes :=
  documented_iff check_cfc90dae5a2f_57 e
example : tests check_cfc90dae5a2f_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
