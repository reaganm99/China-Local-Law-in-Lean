import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第六十一条（节选）　违反本条例规定，在中药材种植过程中超过标准使用农药、化肥等农业投入品的，依照有关法律、法规规定给予处罚。
明示条件分句·处理依据转引核对
-/
def check_ff926fcc50f5_61 : Rule :=
  ⟨"违反本条例规定，在中药材种植过程中超过标准使用农药、化肥等农业投入品的", "依照有关法律、法规规定给予处罚", .refer⟩
theorem rule_ff926fcc50f5_61 (e : Evidence) :
    inspectCase check_ff926fcc50f5_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff926fcc50f5_61.situation = .yes ∧ e.responseScope check_ff926fcc50f5_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff926fcc50f5_61.branch e = .yes ∧
    e.record check_ff926fcc50f5_61.branch check_ff926fcc50f5_61.response = .yes :=
  documented_iff check_ff926fcc50f5_61 e
example : tests check_ff926fcc50f5_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十七条（节选）　生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出和未售出的产品，下同）货值金额1倍以上3倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d5e72f3df432_27 : Rule :=
  ⟨"生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出和未售出的产品，下同）货值金额1倍以上3倍以下的罚款", .impose⟩
theorem rule_d5e72f3df432_27 (e : Evidence) :
    inspectCase check_d5e72f3df432_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_27.situation = .yes ∧ e.responseScope check_d5e72f3df432_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_27.branch e = .yes ∧
    e.record check_d5e72f3df432_27.branch check_d5e72f3df432_27.response = .yes :=
  documented_iff check_d5e72f3df432_27 e
example : tests check_d5e72f3df432_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十八条（节选）　产品标识不符合本条例第十九条、第二十条、第二十一条规定的，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_d5e72f3df432_28 : Rule :=
  ⟨"产品标识不符合本条例第十九条、第二十条、第二十一条规定的", "责令改正", .rectify⟩
theorem rule_d5e72f3df432_28 (e : Evidence) :
    inspectCase check_d5e72f3df432_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_28.situation = .yes ∧ e.responseScope check_d5e72f3df432_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_28.branch e = .yes ∧
    e.record check_d5e72f3df432_28.branch check_d5e72f3df432_28.response = .yes :=
  documented_iff check_d5e72f3df432_28 e
example : tests check_d5e72f3df432_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十九条（节选）　在产品中掺杂、掺假，以假充真、以次充好，或者以不合格产品冒充合格产品的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额50％以上3倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d5e72f3df432_29 : Rule :=
  ⟨"在产品中掺杂、掺假，以假充真、以次充好，或者以不合格产品冒充合格产品的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额50％以上3倍以下的罚款", .impose⟩
theorem rule_d5e72f3df432_29 (e : Evidence) :
    inspectCase check_d5e72f3df432_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_29.situation = .yes ∧ e.responseScope check_d5e72f3df432_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_29.branch e = .yes ∧
    e.record check_d5e72f3df432_29.branch check_d5e72f3df432_29.response = .yes :=
  documented_iff check_d5e72f3df432_29 e
example : tests check_d5e72f3df432_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十六条（节选）　在以单方质量检验结论为结算依据的购销活动中，不执行有关标准或者标样的规定，提等提级、压等压级的，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_d5e72f3df432_36 : Rule :=
  ⟨"在以单方质量检验结论为结算依据的购销活动中，不执行有关标准或者标样的规定，提等提级、压等压级的", "没收违法所得", .impose⟩
theorem rule_d5e72f3df432_36 (e : Evidence) :
    inspectCase check_d5e72f3df432_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_36.situation = .yes ∧ e.responseScope check_d5e72f3df432_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_36.branch e = .yes ∧
    e.record check_d5e72f3df432_36.branch check_d5e72f3df432_36.response = .yes :=
  documented_iff check_d5e72f3df432_36 e
example : tests check_d5e72f3df432_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十条（节选）　拒绝接受依法进行的产品质量监督检查的，给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_d5e72f3df432_40 : Rule :=
  ⟨"拒绝接受依法进行的产品质量监督检查的", "给予警告，责令改正", .impose⟩
theorem rule_d5e72f3df432_40 (e : Evidence) :
    inspectCase check_d5e72f3df432_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_40.situation = .yes ∧ e.responseScope check_d5e72f3df432_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_40.branch e = .yes ∧
    e.record check_d5e72f3df432_40.branch check_d5e72f3df432_40.response = .yes :=
  documented_iff check_d5e72f3df432_40 e
example : tests check_d5e72f3df432_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十二条（节选）　产品质量监督行政执法人员泄露被检查者的商业秘密，给被检查者造成损失的，依法赔偿损失，并对直接责任人员给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_d5e72f3df432_42 : Rule :=
  ⟨"产品质量监督行政执法人员泄露被检查者的商业秘密，给被检查者造成损失的", "依法赔偿损失，并对直接责任人员给予行政处分", .discipline⟩
theorem rule_d5e72f3df432_42 (e : Evidence) :
    inspectCase check_d5e72f3df432_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_42.situation = .yes ∧ e.responseScope check_d5e72f3df432_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_42.branch e = .yes ∧
    e.record check_d5e72f3df432_42.branch check_d5e72f3df432_42.response = .yes :=
  documented_iff check_d5e72f3df432_42 e
example : tests check_d5e72f3df432_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十三条（节选）　产品质量检验机构伪造检验结果或者出具虚假证明的，责令改正，对单位处5万元以上10万元以下的罚款，对直接负责的主管人员和其他直接责任人员处1万元以上5万元以下的罚款，有违法所得的并处没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_d5e72f3df432_43 : Rule :=
  ⟨"产品质量检验机构伪造检验结果或者出具虚假证明的", "责令改正，对单位处5万元以上10万元以下的罚款，对直接负责的主管人员和其他直接责任人员处1万元以上5万元以下的罚款，有违法所得的并处没收违法所得", .impose⟩
theorem rule_d5e72f3df432_43 (e : Evidence) :
    inspectCase check_d5e72f3df432_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_43.situation = .yes ∧ e.responseScope check_d5e72f3df432_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_43.branch e = .yes ∧
    e.record check_d5e72f3df432_43.branch check_d5e72f3df432_43.response = .yes :=
  documented_iff check_d5e72f3df432_43 e
example : tests check_d5e72f3df432_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第九十六条（节选）　公用企事业单位、金融机构、政府性融资担保机构、中介机构和行业协会、商会违反本条例规定、损害营商环境的，除依照有关法律、法规给予行政处罚外，各行业主管部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施。
明示条件分句·处罚条件及认定核对
-/
def check_d525f3e32ae3_96 : Rule :=
  ⟨"公用企事业单位、金融机构、政府性融资担保机构、中介机构和行业协会、商会违反本条例规定、损害营商环境的", "除依照有关法律、法规给予行政处罚外，各行业主管部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施", .impose⟩
theorem rule_d525f3e32ae3_96 (e : Evidence) :
    inspectCase check_d525f3e32ae3_96 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d525f3e32ae3_96.situation = .yes ∧ e.responseScope check_d525f3e32ae3_96.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d525f3e32ae3_96.branch e = .yes ∧
    e.record check_d525f3e32ae3_96.branch check_d525f3e32ae3_96.response = .yes :=
  documented_iff check_d525f3e32ae3_96 e
example : tests check_d525f3e32ae3_96 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十四条（节选）　在体育场所建设、管理、使用中，违反城市规划建设、土地管理、公安、消防、卫生等法律、法规、规章的，由有关部门按各自职责依法进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_c19d20ccd193_24 : Rule :=
  ⟨"在体育场所建设、管理、使用中，违反城市规划建设、土地管理、公安、消防、卫生等法律、法规、规章的", "由有关部门按各自职责依法进行处罚", .impose⟩
theorem rule_c19d20ccd193_24 (e : Evidence) :
    inspectCase check_c19d20ccd193_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c19d20ccd193_24.situation = .yes ∧ e.responseScope check_c19d20ccd193_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c19d20ccd193_24.branch e = .yes ∧
    e.record check_c19d20ccd193_24.branch check_c19d20ccd193_24.response = .yes :=
  documented_iff check_c19d20ccd193_24 e
example : tests check_c19d20ccd193_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二十四条（节选）　违反市场监督管理、税务、公安、生态环境、价格等方面法律和法规的，由有关部门按各自职责依法进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_cb96892ab8e8_24 : Rule :=
  ⟨"违反市场监督管理、税务、公安、生态环境、价格等方面法律和法规的", "由有关部门按各自职责依法进行处罚", .impose⟩
theorem rule_cb96892ab8e8_24 (e : Evidence) :
    inspectCase check_cb96892ab8e8_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb96892ab8e8_24.situation = .yes ∧ e.responseScope check_cb96892ab8e8_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb96892ab8e8_24.branch e = .yes ∧
    e.record check_cb96892ab8e8_24.branch check_cb96892ab8e8_24.response = .yes :=
  documented_iff check_cb96892ab8e8_24 e
example : tests check_cb96892ab8e8_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第三十一条（节选）　公共场所和特种行业经营者、从业人员违反本条例的，由公安机关依照《公安机关办理行政案件程序规定》和本条例的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_864f6caba34a_31 : Rule :=
  ⟨"公共场所和特种行业经营者、从业人员违反本条例的", "由公安机关依照《公安机关办理行政案件程序规定》和本条例的规定予以处罚", .impose⟩
theorem rule_864f6caba34a_31 (e : Evidence) :
    inspectCase check_864f6caba34a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_864f6caba34a_31.situation = .yes ∧ e.responseScope check_864f6caba34a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_864f6caba34a_31.branch e = .yes ∧
    e.record check_864f6caba34a_31.branch check_864f6caba34a_31.response = .yes :=
  documented_iff check_864f6caba34a_31 e
example : tests check_864f6caba34a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第三十五条（节选）　违反本条例第十三条规定的，责令拆除，并按照《中华人民共和国治安管理处罚法》的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4291c2ce2b84_35 : Rule :=
  ⟨"违反本条例第十三条规定的", "责令拆除，并按照《中华人民共和国治安管理处罚法》的规定予以处罚", .impose⟩
theorem rule_4291c2ce2b84_35 (e : Evidence) :
    inspectCase check_4291c2ce2b84_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4291c2ce2b84_35.situation = .yes ∧ e.responseScope check_4291c2ce2b84_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4291c2ce2b84_35.branch e = .yes ∧
    e.record check_4291c2ce2b84_35.branch check_4291c2ce2b84_35.response = .yes :=
  documented_iff check_4291c2ce2b84_35 e
example : tests check_4291c2ce2b84_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十六条（节选）　辅警违纪违法的，公安机关应当参照《中华人民共和国公职人员政务处分法》《公安机关人民警察纪律条令》等相关规定，给予相应处分或者处理。
明示条件分句·处分对象及认定核对
-/
def check_1c05df9149d2_46 : Rule :=
  ⟨"辅警违纪违法的", "公安机关应当参照《中华人民共和国公职人员政务处分法》《公安机关人民警察纪律条令》等相关规定，给予相应处分或者处理", .discipline⟩
theorem rule_1c05df9149d2_46 (e : Evidence) :
    inspectCase check_1c05df9149d2_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c05df9149d2_46.situation = .yes ∧ e.responseScope check_1c05df9149d2_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c05df9149d2_46.branch e = .yes ∧
    e.record check_1c05df9149d2_46.branch check_1c05df9149d2_46.response = .yes :=
  documented_iff check_1c05df9149d2_46 e
example : tests check_1c05df9149d2_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第四十三条（节选）　违反本条例规定，向塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物的，依照环境保护有关法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_342de8a767b8_43 : Rule :=
  ⟨"违反本条例规定，向塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物的", "依照环境保护有关法律、法规的规定处理", .refer⟩
theorem rule_342de8a767b8_43 (e : Evidence) :
    inspectCase check_342de8a767b8_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_342de8a767b8_43.situation = .yes ∧ e.responseScope check_342de8a767b8_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_342de8a767b8_43.branch e = .yes ∧
    e.record check_342de8a767b8_43.branch check_342de8a767b8_43.response = .yes :=
  documented_iff check_342de8a767b8_43 e
example : tests check_342de8a767b8_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十五条（节选）　拒绝、阻碍物价监督检查人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_5381e953ac77_15 : Rule :=
  ⟨"拒绝、阻碍物价监督检查人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处罚", .impose⟩
theorem rule_5381e953ac77_15 (e : Evidence) :
    inspectCase check_5381e953ac77_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5381e953ac77_15.situation = .yes ∧ e.responseScope check_5381e953ac77_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5381e953ac77_15.branch e = .yes ∧
    e.record check_5381e953ac77_15.branch check_5381e953ac77_15.response = .yes :=
  documented_iff check_5381e953ac77_15 e
example : tests check_5381e953ac77_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第五十九条（节选）　违反本条例规定，医疗保障经办机构未依法履行经办职责的，由县级以上人民政府医疗保障行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_afcbd31cdcbd_59 : Rule :=
  ⟨"违反本条例规定，医疗保障经办机构未依法履行经办职责的", "由县级以上人民政府医疗保障行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_afcbd31cdcbd_59 (e : Evidence) :
    inspectCase check_afcbd31cdcbd_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_afcbd31cdcbd_59.situation = .yes ∧ e.responseScope check_afcbd31cdcbd_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_afcbd31cdcbd_59.branch e = .yes ∧
    e.record check_afcbd31cdcbd_59.branch check_afcbd31cdcbd_59.response = .yes :=
  documented_iff check_afcbd31cdcbd_59 e
example : tests check_afcbd31cdcbd_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第三十六条（节选）　当事人拒绝、阻碍工商行政管理部门或者其他有关部门工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_edfff2d48ad5_36 : Rule :=
  ⟨"当事人拒绝、阻碍工商行政管理部门或者其他有关部门工作人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚", .impose⟩
theorem rule_edfff2d48ad5_36 (e : Evidence) :
    inspectCase check_edfff2d48ad5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edfff2d48ad5_36.situation = .yes ∧ e.responseScope check_edfff2d48ad5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edfff2d48ad5_36.branch e = .yes ∧
    e.record check_edfff2d48ad5_36.branch check_edfff2d48ad5_36.response = .yes :=
  documented_iff check_edfff2d48ad5_36 e
example : tests check_edfff2d48ad5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十九条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十一条规定向公安部门报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_b1f945b5241f_39 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十一条规定向公安部门报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b1f945b5241f_39 (e : Evidence) :
    inspectCase check_b1f945b5241f_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1f945b5241f_39.situation = .yes ∧ e.responseScope check_b1f945b5241f_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1f945b5241f_39.branch e = .yes ∧
    e.record check_b1f945b5241f_39.branch check_b1f945b5241f_39.response = .yes :=
  documented_iff check_b1f945b5241f_39 e
example : tests check_b1f945b5241f_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第四十条（节选）　违反本条例情节严重的，产权单位提出处理建议，由当事人的主管部门给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_3cb78e362f64_40 : Rule :=
  ⟨"违反本条例情节严重的", "产权单位提出处理建议，由当事人的主管部门给予行政处分", .discipline⟩
theorem rule_3cb78e362f64_40 (e : Evidence) :
    inspectCase check_3cb78e362f64_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cb78e362f64_40.situation = .yes ∧ e.responseScope check_3cb78e362f64_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cb78e362f64_40.branch e = .yes ∧
    e.record check_3cb78e362f64_40.branch check_3cb78e362f64_40.response = .yes :=
  documented_iff check_3cb78e362f64_40 e
example : tests check_3cb78e362f64_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第六十四条（节选）　违反本条例规定，行驶的机动车向大气排放污染物超过规定的排放标准，或者排放黑烟等明显可视大气污染物的，由公安机关交通管理部门暂扣车辆行驶证，责令维修，并处二百元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_97badc8bd6e7_64 : Rule :=
  ⟨"违反本条例规定，行驶的机动车向大气排放污染物超过规定的排放标准，或者排放黑烟等明显可视大气污染物的", "由公安机关交通管理部门暂扣车辆行驶证，责令维修，并处二百元的罚款", .impose⟩
theorem rule_97badc8bd6e7_64 (e : Evidence) :
    inspectCase check_97badc8bd6e7_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97badc8bd6e7_64.situation = .yes ∧ e.responseScope check_97badc8bd6e7_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97badc8bd6e7_64.branch e = .yes ∧
    e.record check_97badc8bd6e7_64.branch check_97badc8bd6e7_64.response = .yes :=
  documented_iff check_97badc8bd6e7_64 e
example : tests check_97badc8bd6e7_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第六十五条（节选）　违反本条例规定，高排放机动车在限制或者禁止通行时间、区域上道路行驶的，由公安机关交通管理部门责令改正，并处一百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_97badc8bd6e7_65 : Rule :=
  ⟨"违反本条例规定，高排放机动车在限制或者禁止通行时间、区域上道路行驶的", "由公安机关交通管理部门责令改正，并处一百元的罚款", .impose⟩
theorem rule_97badc8bd6e7_65 (e : Evidence) :
    inspectCase check_97badc8bd6e7_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97badc8bd6e7_65.situation = .yes ∧ e.responseScope check_97badc8bd6e7_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97badc8bd6e7_65.branch e = .yes ∧
    e.record check_97badc8bd6e7_65.branch check_97badc8bd6e7_65.response = .yes :=
  documented_iff check_97badc8bd6e7_65 e
example : tests check_97badc8bd6e7_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十二条（节选）　违反本办法第二十二条规定，用人单位未与工会或者女职工协商，强迫女职工延长工作时间的，由劳动和社会保障行政部门给予警告，责令限期改正，并对单位按照受侵害的女职工每人100元以上500元以下的标准处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_2e9ac0e0265f_42 : Rule :=
  ⟨"违反本办法第二十二条规定，用人单位未与工会或者女职工协商，强迫女职工延长工作时间的", "由劳动和社会保障行政部门给予警告，责令限期改正，并对单位按照受侵害的女职工每人100元以上500元以下的标准处以罚款", .impose⟩
theorem rule_2e9ac0e0265f_42 (e : Evidence) :
    inspectCase check_2e9ac0e0265f_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e9ac0e0265f_42.situation = .yes ∧ e.responseScope check_2e9ac0e0265f_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e9ac0e0265f_42.branch e = .yes ∧
    e.record check_2e9ac0e0265f_42.branch check_2e9ac0e0265f_42.response = .yes :=
  documented_iff check_2e9ac0e0265f_42 e
example : tests check_2e9ac0e0265f_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十条（节选）　违反本条例规定，未能落实教师待遇的，上级人民政府应责令限期落实。
明示条件分句·责令事项及前提核对
-/
def check_34ed1c097421_30 : Rule :=
  ⟨"违反本条例规定，未能落实教师待遇的", "上级人民政府应责令限期落实", .rectify⟩
theorem rule_34ed1c097421_30 (e : Evidence) :
    inspectCase check_34ed1c097421_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34ed1c097421_30.situation = .yes ∧ e.responseScope check_34ed1c097421_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34ed1c097421_30.branch e = .yes ∧
    e.record check_34ed1c097421_30.branch check_34ed1c097421_30.response = .yes :=
  documented_iff check_34ed1c097421_30 e
example : tests check_34ed1c097421_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十一条（节选）　引进农作物品种、林木品种因适应性问题给种子使用者造成损失的，按照本条例第十九条规定赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_9c206fe880b5_11 : Rule :=
  ⟨"引进农作物品种、林木品种因适应性问题给种子使用者造成损失的", "按照本条例第十九条规定赔偿", .compensate⟩
theorem rule_9c206fe880b5_11 (e : Evidence) :
    inspectCase check_9c206fe880b5_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c206fe880b5_11.situation = .yes ∧ e.responseScope check_9c206fe880b5_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c206fe880b5_11.branch e = .yes ∧
    e.record check_9c206fe880b5_11.branch check_9c206fe880b5_11.response = .yes :=
  documented_iff check_9c206fe880b5_11 e
example : tests check_9c206fe880b5_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十六条（节选）　违反本条例第十九条规定的，由教育行政部门责令改正，没收办班或者授课所得，并取消其三年内评选先进、晋级资格；
明示条件分句·处罚条件及认定核对
-/
def check_8e306630cda0_56 : Rule :=
  ⟨"违反本条例第十九条规定的", "由教育行政部门责令改正，没收办班或者授课所得，并取消其三年内评选先进、晋级资格", .impose⟩
theorem rule_8e306630cda0_56 (e : Evidence) :
    inspectCase check_8e306630cda0_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e306630cda0_56.situation = .yes ∧ e.responseScope check_8e306630cda0_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e306630cda0_56.branch e = .yes ∧
    e.record check_8e306630cda0_56.branch check_8e306630cda0_56.response = .yes :=
  documented_iff check_8e306630cda0_56 e
example : tests check_8e306630cda0_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十四条（节选）　未依法缴纳残疾人就业保障金的，由财政、税务等部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_0c10d98d54c1_54 : Rule :=
  ⟨"未依法缴纳残疾人就业保障金的", "由财政、税务等部门给予警告，责令限期缴纳", .impose⟩
theorem rule_0c10d98d54c1_54 (e : Evidence) :
    inspectCase check_0c10d98d54c1_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c10d98d54c1_54.situation = .yes ∧ e.responseScope check_0c10d98d54c1_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c10d98d54c1_54.branch e = .yes ∧
    e.record check_0c10d98d54c1_54.branch check_0c10d98d54c1_54.response = .yes :=
  documented_iff check_0c10d98d54c1_54 e
example : tests check_0c10d98d54c1_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四十八条（节选）　擅自做胎儿性别鉴定的，由医疗保健机构对直接责任人给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_2faecfb8e650_48 : Rule :=
  ⟨"擅自做胎儿性别鉴定的", "由医疗保健机构对直接责任人给予行政处分", .discipline⟩
theorem rule_2faecfb8e650_48 (e : Evidence) :
    inspectCase check_2faecfb8e650_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2faecfb8e650_48.situation = .yes ∧ e.responseScope check_2faecfb8e650_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2faecfb8e650_48.branch e = .yes ∧
    e.record check_2faecfb8e650_48.branch check_2faecfb8e650_48.response = .yes :=
  documented_iff check_2faecfb8e650_48 e
example : tests check_2faecfb8e650_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第五十二条（节选）　当事人妨碍公务的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_22f965fc617c_52 : Rule :=
  ⟨"当事人妨碍公务的", "由公安机关依法予以处罚", .impose⟩
theorem rule_22f965fc617c_52 (e : Evidence) :
    inspectCase check_22f965fc617c_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22f965fc617c_52.situation = .yes ∧ e.responseScope check_22f965fc617c_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22f965fc617c_52.branch e = .yes ∧
    e.record check_22f965fc617c_52.branch check_22f965fc617c_52.response = .yes :=
  documented_iff check_22f965fc617c_52 e
example : tests check_22f965fc617c_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第三十三条（节选）　违反本条例规定，电信运营企业未无偿及时发送应急短信的，由县级以上气象主管机构给予警告，可以并处2万元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c50aadf5543a_33 : Rule :=
  ⟨"违反本条例规定，电信运营企业未无偿及时发送应急短信的", "由县级以上气象主管机构给予警告，可以并处2万元罚款", .impose⟩
theorem rule_c50aadf5543a_33 (e : Evidence) :
    inspectCase check_c50aadf5543a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c50aadf5543a_33.situation = .yes ∧ e.responseScope check_c50aadf5543a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c50aadf5543a_33.branch e = .yes ∧
    e.record check_c50aadf5543a_33.branch check_c50aadf5543a_33.response = .yes :=
  documented_iff check_c50aadf5543a_33 e
example : tests check_c50aadf5543a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三十二条（节选）　违反本条例第二十二条规定,雷电防护装置未经设计审核或者设计审核不合格施工的，未经竣工验收或者竣工验收不合格交付使用的,由县级以上气象主管机构按照权限责令停止违法行为，处五万元以上十万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_4d08e0b01843_32 : Rule :=
  ⟨"违反本条例第二十二条规定,雷电防护装置未经设计审核或者设计审核不合格施工的", "未经竣工验收或者竣工验收不合格交付使用的,由县级以上气象主管机构按照权限责令停止违法行为，处五万元以上十万元以下的罚款", .impose⟩
theorem rule_4d08e0b01843_32 (e : Evidence) :
    inspectCase check_4d08e0b01843_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d08e0b01843_32.situation = .yes ∧ e.responseScope check_4d08e0b01843_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d08e0b01843_32.branch e = .yes ∧
    e.record check_4d08e0b01843_32.branch check_4d08e0b01843_32.response = .yes :=
  documented_iff check_4d08e0b01843_32 e
example : tests check_4d08e0b01843_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十九条（节选）　任何单位和个人谎报险情或者夸大水上险情构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_918676760e8d_39 : Rule :=
  ⟨"任何单位和个人谎报险情或者夸大水上险情构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_918676760e8d_39 (e : Evidence) :
    inspectCase check_918676760e8d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_918676760e8d_39.situation = .yes ∧ e.responseScope check_918676760e8d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_918676760e8d_39.branch e = .yes ∧
    e.record check_918676760e8d_39.branch check_918676760e8d_39.response = .yes :=
  documented_iff check_918676760e8d_39 e
example : tests check_918676760e8d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三十二条（节选）　拒绝、阻碍爱国卫生监督员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_7ef417de5629_32 : Rule :=
  ⟨"拒绝、阻碍爱国卫生监督员依法执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》依法处罚", .impose⟩
theorem rule_7ef417de5629_32 (e : Evidence) :
    inspectCase check_7ef417de5629_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ef417de5629_32.situation = .yes ∧ e.responseScope check_7ef417de5629_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ef417de5629_32.branch e = .yes ∧
    e.record check_7ef417de5629_32.branch check_7ef417de5629_32.response = .yes :=
  documented_iff check_7ef417de5629_32 e
example : tests check_7ef417de5629_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第三十九条（节选）　对电信设施不符合建筑物荷载要求，或者未保证建筑物安全、正常使用的，由省电信管理机构根据实际情况责令立即改正或者责令拆除。
明示条件分句·责令事项及前提核对
-/
def check_dd381af9db56_39 : Rule :=
  ⟨"对电信设施不符合建筑物荷载要求，或者未保证建筑物安全、正常使用的", "由省电信管理机构根据实际情况责令立即改正或者责令拆除", .rectify⟩
theorem rule_dd381af9db56_39 (e : Evidence) :
    inspectCase check_dd381af9db56_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd381af9db56_39.situation = .yes ∧ e.responseScope check_dd381af9db56_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd381af9db56_39.branch e = .yes ∧
    e.record check_dd381af9db56_39.branch check_dd381af9db56_39.response = .yes :=
  documented_iff check_dd381af9db56_39 e
example : tests check_dd381af9db56_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四十九条（节选）　损害电力设施的，电力设施所有人或者其委托的管理人有权要求恢复原状、排除妨害、赔偿损失，电力行政主管部门可以责令侵权人赔偿损失。
明示条件分句·赔偿和致损归属核对
-/
def check_6609f2a8cf6b_49 : Rule :=
  ⟨"损害电力设施的", "电力设施所有人或者其委托的管理人有权要求恢复原状、排除妨害、赔偿损失，电力行政主管部门可以责令侵权人赔偿损失", .compensate⟩
theorem rule_6609f2a8cf6b_49 (e : Evidence) :
    inspectCase check_6609f2a8cf6b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6609f2a8cf6b_49.situation = .yes ∧ e.responseScope check_6609f2a8cf6b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6609f2a8cf6b_49.branch e = .yes ∧
    e.record check_6609f2a8cf6b_49.branch check_6609f2a8cf6b_49.response = .yes :=
  documented_iff check_6609f2a8cf6b_49 e
example : tests check_6609f2a8cf6b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十六条（节选）　违反本条例规定，驾驶未登记的电动自行车上道路行驶的，由设区的市、县（市）级人民政府公安机关交通管理部门予以警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_687c4032369b_26 : Rule :=
  ⟨"违反本条例规定，驾驶未登记的电动自行车上道路行驶的", "由设区的市、县（市）级人民政府公安机关交通管理部门予以警告，责令改正", .impose⟩
theorem rule_687c4032369b_26 (e : Evidence) :
    inspectCase check_687c4032369b_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_687c4032369b_26.situation = .yes ∧ e.responseScope check_687c4032369b_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_687c4032369b_26.branch e = .yes ∧
    e.record check_687c4032369b_26.branch check_687c4032369b_26.response = .yes :=
  documented_iff check_687c4032369b_26 e
example : tests check_687c4032369b_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十七条（节选）　违反本条例第十三条第一款规定，擅自进入油气勘探开发生产作业场地内经劝阻仍不离开的，由公安机关予以治安处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e1b3c5ba3ab0_37 : Rule :=
  ⟨"违反本条例第十三条第一款规定，擅自进入油气勘探开发生产作业场地内经劝阻仍不离开的", "由公安机关予以治安处罚", .impose⟩
theorem rule_e1b3c5ba3ab0_37 (e : Evidence) :
    inspectCase check_e1b3c5ba3ab0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e1b3c5ba3ab0_37.situation = .yes ∧ e.responseScope check_e1b3c5ba3ab0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e1b3c5ba3ab0_37.branch e = .yes ∧
    e.record check_e1b3c5ba3ab0_37.branch check_e1b3c5ba3ab0_37.response = .yes :=
  documented_iff check_e1b3c5ba3ab0_37 e
example : tests check_e1b3c5ba3ab0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十六条（节选）　未取得勘查许可证擅自进行勘查或者超越批准的勘查区块范围进行勘查的，责令停止违法行为，予以警告，可以并处１万元以上１０万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0ec45ceee83f_46 : Rule :=
  ⟨"未取得勘查许可证擅自进行勘查或者超越批准的勘查区块范围进行勘查的", "责令停止违法行为，予以警告，可以并处１万元以上１０万元以下的罚款", .impose⟩
theorem rule_0ec45ceee83f_46 (e : Evidence) :
    inspectCase check_0ec45ceee83f_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_46.situation = .yes ∧ e.responseScope check_0ec45ceee83f_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_46.branch e = .yes ∧
    e.record check_0ec45ceee83f_46.branch check_0ec45ceee83f_46.response = .yes :=
  documented_iff check_0ec45ceee83f_46 e
example : tests check_0ec45ceee83f_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十九条（节选）　擅自印制或者伪造、冒用勘查许可证、采矿许可证的，没收违法所得，可以并处１万元以上１０万元以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0ec45ceee83f_49 : Rule :=
  ⟨"擅自印制或者伪造、冒用勘查许可证、采矿许可证的", "没收违法所得，可以并处１万元以上１０万元以下的罚款", .impose⟩
theorem rule_0ec45ceee83f_49 (e : Evidence) :
    inspectCase check_0ec45ceee83f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_49.situation = .yes ∧ e.responseScope check_0ec45ceee83f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_49.branch e = .yes ∧
    e.record check_0ec45ceee83f_49.branch check_0ec45ceee83f_49.response = .yes :=
  documented_iff check_0ec45ceee83f_49 e
example : tests check_0ec45ceee83f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十五条（节选）　不按规定测绘矿山（井）采矿工程平面图或者井上、井下工程对照图或者不按规定报送图件的，予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_0ec45ceee83f_55 : Rule :=
  ⟨"不按规定测绘矿山（井）采矿工程平面图或者井上、井下工程对照图或者不按规定报送图件的", "予以警告，责令限期改正", .impose⟩
theorem rule_0ec45ceee83f_55 (e : Evidence) :
    inspectCase check_0ec45ceee83f_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_55.situation = .yes ∧ e.responseScope check_0ec45ceee83f_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_55.branch e = .yes ∧
    e.record check_0ec45ceee83f_55.branch check_0ec45ceee83f_55.response = .yes :=
  documented_iff check_0ec45ceee83f_55 e
example : tests check_0ec45ceee83f_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十六条（节选）　不按规定提交年度报告、办理年检手续的，予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_0ec45ceee83f_56 : Rule :=
  ⟨"不按规定提交年度报告、办理年检手续的", "予以警告，责令限期改正", .impose⟩
theorem rule_0ec45ceee83f_56 (e : Evidence) :
    inspectCase check_0ec45ceee83f_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ec45ceee83f_56.situation = .yes ∧ e.responseScope check_0ec45ceee83f_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ec45ceee83f_56.branch e = .yes ∧
    e.record check_0ec45ceee83f_56.branch check_0ec45ceee83f_56.response = .yes :=
  documented_iff check_0ec45ceee83f_56 e
example : tests check_0ec45ceee83f_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第四十五条（节选）　违反本条例第二十三条第一款规定，汽车租赁企业未按照规定期限保存相关信息的，由公安机关给予警告并责令整改；
明示条件分句·处罚条件及认定核对
-/
def check_f2c9fc2b78f2_45 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，汽车租赁企业未按照规定期限保存相关信息的", "由公安机关给予警告并责令整改", .impose⟩
theorem rule_f2c9fc2b78f2_45 (e : Evidence) :
    inspectCase check_f2c9fc2b78f2_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2c9fc2b78f2_45.situation = .yes ∧ e.responseScope check_f2c9fc2b78f2_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2c9fc2b78f2_45.branch e = .yes ∧
    e.record check_f2c9fc2b78f2_45.branch check_f2c9fc2b78f2_45.response = .yes :=
  documented_iff check_f2c9fc2b78f2_45 e
example : tests check_f2c9fc2b78f2_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第六十四条（节选）　违反本条例规定，侮辱、诽谤老年人或者家庭成员盗窃、诈骗、抢夺、侵占、勒索、故意损毁老年人财物，构成违反治安管理行为的，依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_73a0691bbe17_64 : Rule :=
  ⟨"违反本条例规定，侮辱、诽谤老年人或者家庭成员盗窃、诈骗、抢夺、侵占、勒索、故意损毁老年人财物，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_73a0691bbe17_64 (e : Evidence) :
    inspectCase check_73a0691bbe17_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_73a0691bbe17_64.situation = .yes ∧ e.responseScope check_73a0691bbe17_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_73a0691bbe17_64.branch e = .yes ∧
    e.record check_73a0691bbe17_64.branch check_73a0691bbe17_64.response = .yes :=
  documented_iff check_73a0691bbe17_64 e
example : tests check_73a0691bbe17_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十一条（节选）　违反本条例规定，未经批准开办职业学校或者职业培训机构的，分别由教育、劳动和社会保障行政部门会同有关行政部门予以取缔，并限期退还学生所缴费用，对直接负责的主管人员和其他责任人员给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_98b9df1fa250_41 : Rule :=
  ⟨"违反本条例规定，未经批准开办职业学校或者职业培训机构的", "分别由教育、劳动和社会保障行政部门会同有关行政部门予以取缔，并限期退还学生所缴费用，对直接负责的主管人员和其他责任人员给予行政处分", .discipline⟩
theorem rule_98b9df1fa250_41 (e : Evidence) :
    inspectCase check_98b9df1fa250_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98b9df1fa250_41.situation = .yes ∧ e.responseScope check_98b9df1fa250_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98b9df1fa250_41.branch e = .yes ∧
    e.record check_98b9df1fa250_41.branch check_98b9df1fa250_41.response = .yes :=
  documented_iff check_98b9df1fa250_41 e
example : tests check_98b9df1fa250_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第三十六条（节选）　违反本条例规定，未经批准在陆地国界附近操控无人驾驶航空器飞行的，由有关主管部门依照相关法律法规处罚。
明示条件分句·处罚条件及认定核对
-/
def check_745591c921d2_36 : Rule :=
  ⟨"违反本条例规定，未经批准在陆地国界附近操控无人驾驶航空器飞行的", "由有关主管部门依照相关法律法规处罚", .impose⟩
theorem rule_745591c921d2_36 (e : Evidence) :
    inspectCase check_745591c921d2_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_745591c921d2_36.situation = .yes ∧ e.responseScope check_745591c921d2_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_745591c921d2_36.branch e = .yes ∧
    e.record check_745591c921d2_36.branch check_745591c921d2_36.response = .yes :=
  documented_iff check_745591c921d2_36 e
example : tests check_745591c921d2_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百一十一条（节选）　机动车发生交通事故造成人身伤亡、财产损失的，由保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_d3f68cd1e21b_111 : Rule :=
  ⟨"机动车发生交通事故造成人身伤亡、财产损失的", "由保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿", .compensate⟩
theorem rule_d3f68cd1e21b_111 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_111 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_111.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_111.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_111.branch e = .yes ∧
    e.record check_d3f68cd1e21b_111.branch check_d3f68cd1e21b_111.response = .yes :=
  documented_iff check_d3f68cd1e21b_111 e
example : tests check_d3f68cd1e21b_111 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十二条（节选）　繁忙路段和交通流量高峰期，发生无人员伤亡、财产损失在机动车交通事故责任强制保险责任限额范围内的轻微交通事故后，驾驶人不及时固定证据、不按规定将车辆移至不阻碍其他车辆通行的位置和报警，争执不休，造成交通堵塞的，对双方当事人各处以二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_132 : Rule :=
  ⟨"繁忙路段和交通流量高峰期，发生无人员伤亡、财产损失在机动车交通事故责任强制保险责任限额范围内的轻微交通事故后，驾驶人不及时固定证据、不按规定将车辆移至不阻碍其他车辆通行的位置和报警，争执不休，造成交通堵塞的", "对双方当事人各处以二百元罚款", .impose⟩
theorem rule_d3f68cd1e21b_132 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_132 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_132.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_132.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_132.branch e = .yes ∧
    e.record check_d3f68cd1e21b_132.branch check_d3f68cd1e21b_132.response = .yes :=
  documented_iff check_d3f68cd1e21b_132 e
example : tests check_d3f68cd1e21b_132 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百三十五条（节选）　货车遗洒、飘散载运物情节严重的，公安机关交通管理部门应当将其移交给交通运输管理部门依照《中华人民共和国道路运输条例》第七十条规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_135 : Rule :=
  ⟨"货车遗洒、飘散载运物情节严重的", "公安机关交通管理部门应当将其移交给交通运输管理部门依照《中华人民共和国道路运输条例》第七十条规定处罚", .impose⟩
theorem rule_d3f68cd1e21b_135 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_135 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_135.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_135.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_135.branch e = .yes ∧
    e.record check_d3f68cd1e21b_135.branch check_d3f68cd1e21b_135.response = .yes :=
  documented_iff check_d3f68cd1e21b_135 e
example : tests check_d3f68cd1e21b_135 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十七条（节选）　伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，处以五千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_147 : Rule :=
  ⟨"伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的", "处以五千元罚款", .impose⟩
theorem rule_d3f68cd1e21b_147 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_147 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_147.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_147.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_147.branch e = .yes ∧
    e.record check_d3f68cd1e21b_147.branch check_d3f68cd1e21b_147.response = .yes :=
  documented_iff check_d3f68cd1e21b_147 e
example : tests check_d3f68cd1e21b_147 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十八条（节选）　违反规定施划城市道路范围内的停车泊位并收费的，由公安机关交通管理部门没收违法所得，并处以五千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_148 : Rule :=
  ⟨"违反规定施划城市道路范围内的停车泊位并收费的", "由公安机关交通管理部门没收违法所得，并处以五千元罚款", .impose⟩
theorem rule_d3f68cd1e21b_148 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_148 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_148.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_148.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_148.branch e = .yes ∧
    e.record check_d3f68cd1e21b_148.branch check_d3f68cd1e21b_148.response = .yes :=
  documented_iff check_d3f68cd1e21b_148 e
example : tests check_d3f68cd1e21b_148 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十条（节选）　使用未取得校车标牌的车辆提供校车服务，或者使用未取得校车驾驶资格的人员驾驶校车的，由公安机关交通管理部门处以二万元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_150 : Rule :=
  ⟨"使用未取得校车标牌的车辆提供校车服务，或者使用未取得校车驾驶资格的人员驾驶校车的", "由公安机关交通管理部门处以二万元罚款", .impose⟩
theorem rule_d3f68cd1e21b_150 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_150 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_150.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_150.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_150.branch e = .yes ∧
    e.record check_d3f68cd1e21b_150.branch check_d3f68cd1e21b_150.response = .yes :=
  documented_iff check_d3f68cd1e21b_150 e
example : tests check_d3f68cd1e21b_150 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十一条（节选）　机动车驾驶人未取得校车驾驶资格驾驶校车的，由公安机关交通管理部门处以三千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_151 : Rule :=
  ⟨"机动车驾驶人未取得校车驾驶资格驾驶校车的", "由公安机关交通管理部门处以三千元罚款", .impose⟩
theorem rule_d3f68cd1e21b_151 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_151 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_151.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_151.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_151.branch e = .yes ∧
    e.record check_d3f68cd1e21b_151.branch check_d3f68cd1e21b_151.response = .yes :=
  documented_iff check_d3f68cd1e21b_151 e
example : tests check_d3f68cd1e21b_151 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十三条（节选）　特种车辆违反法律、法规和规章规定的，除依法对车辆驾驶人予以行政处罚外，应当将其违法事实抄告其所在单位。
明示条件分句·处罚条件及认定核对
-/
def check_d3f68cd1e21b_153 : Rule :=
  ⟨"特种车辆违反法律、法规和规章规定的", "除依法对车辆驾驶人予以行政处罚外，应当将其违法事实抄告其所在单位", .impose⟩
theorem rule_d3f68cd1e21b_153 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_153 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_153.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_153.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_153.branch e = .yes ∧
    e.record check_d3f68cd1e21b_153.branch check_d3f68cd1e21b_153.response = .yes :=
  documented_iff check_d3f68cd1e21b_153 e
example : tests check_d3f68cd1e21b_153 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十九条（节选）　违反本条例规定，登记机构、接受机构及其工作人员未履行保密义务的，由有关部门对登记机构、接受机构给予警告并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_2890d68474e8_29 : Rule :=
  ⟨"违反本条例规定，登记机构、接受机构及其工作人员未履行保密义务的", "由有关部门对登记机构、接受机构给予警告并责令改正", .impose⟩
theorem rule_2890d68474e8_29 (e : Evidence) :
    inspectCase check_2890d68474e8_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890d68474e8_29.situation = .yes ∧ e.responseScope check_2890d68474e8_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890d68474e8_29.branch e = .yes ∧
    e.record check_2890d68474e8_29.branch check_2890d68474e8_29.response = .yes :=
  documented_iff check_2890d68474e8_29 e
example : tests check_2890d68474e8_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十一条（节选）　违反本条例规定，未按照规定时限接受遗体或者眼角膜的，由省卫生行政部门给予警告并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_2890d68474e8_31 : Rule :=
  ⟨"违反本条例规定，未按照规定时限接受遗体或者眼角膜的", "由省卫生行政部门给予警告并责令改正", .impose⟩
theorem rule_2890d68474e8_31 (e : Evidence) :
    inspectCase check_2890d68474e8_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890d68474e8_31.situation = .yes ∧ e.responseScope check_2890d68474e8_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890d68474e8_31.branch e = .yes ∧
    e.record check_2890d68474e8_31.branch check_2890d68474e8_31.response = .yes :=
  documented_iff check_2890d68474e8_31 e
example : tests check_2890d68474e8_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十四条（节选）　违反本条例规定，接受机构未建立遗体和眼角膜利用制度，未建立真实、完整的利用情况档案，不按照规定备案的，由省卫生行政部门给予警告并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_2890d68474e8_34 : Rule :=
  ⟨"违反本条例规定，接受机构未建立遗体和眼角膜利用制度，未建立真实、完整的利用情况档案，不按照规定备案的", "由省卫生行政部门给予警告并责令改正", .impose⟩
theorem rule_2890d68474e8_34 (e : Evidence) :
    inspectCase check_2890d68474e8_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2890d68474e8_34.situation = .yes ∧ e.responseScope check_2890d68474e8_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2890d68474e8_34.branch e = .yes ∧
    e.record check_2890d68474e8_34.branch check_2890d68474e8_34.response = .yes :=
  documented_iff check_2890d68474e8_34 e
example : tests check_2890d68474e8_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第二十四条（节选）　县级以上人民政府及其野生动物保护主管部门，或者其他有关部门未按照本条例规定履行职责的，由有权机关对直接负责的主管人员和直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_1ee7c0d77968_24 : Rule :=
  ⟨"县级以上人民政府及其野生动物保护主管部门，或者其他有关部门未按照本条例规定履行职责的", "由有权机关对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_1ee7c0d77968_24 (e : Evidence) :
    inspectCase check_1ee7c0d77968_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ee7c0d77968_24.situation = .yes ∧ e.responseScope check_1ee7c0d77968_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ee7c0d77968_24.branch e = .yes ∧
    e.record check_1ee7c0d77968_24.branch check_1ee7c0d77968_24.response = .yes :=
  documented_iff check_1ee7c0d77968_24 e
example : tests check_1ee7c0d77968_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第二十六条（节选）　未取得采药证，违法采集、猎捕国家和省重点保护野生药材物种的，由县级以上负责野生药材资源保护工作的部门没收其野生药材，可以并处野生药材价值二倍以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_37a3203e9b91_26 : Rule :=
  ⟨"未取得采药证，违法采集、猎捕国家和省重点保护野生药材物种的", "由县级以上负责野生药材资源保护工作的部门没收其野生药材，可以并处野生药材价值二倍以下罚款", .impose⟩
theorem rule_37a3203e9b91_26 (e : Evidence) :
    inspectCase check_37a3203e9b91_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37a3203e9b91_26.situation = .yes ∧ e.responseScope check_37a3203e9b91_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37a3203e9b91_26.branch e = .yes ∧
    e.record check_37a3203e9b91_26.branch check_37a3203e9b91_26.response = .yes :=
  documented_iff check_37a3203e9b91_26 e
example : tests check_37a3203e9b91_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三十八条（节选）　违反本条例规定，公民、法人和其他组织在申报代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的，由文化主管部门给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_6ca64c738f2d_38 : Rule :=
  ⟨"违反本条例规定，公民、法人和其他组织在申报代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的", "由文化主管部门给予警告", .impose⟩
theorem rule_6ca64c738f2d_38 (e : Evidence) :
    inspectCase check_6ca64c738f2d_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ca64c738f2d_38.situation = .yes ∧ e.responseScope check_6ca64c738f2d_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ca64c738f2d_38.branch e = .yes ∧
    e.record check_6ca64c738f2d_38.branch check_6ca64c738f2d_38.response = .yes :=
  documented_iff check_6ca64c738f2d_38 e
example : tests check_6ca64c738f2d_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百三十条（节选）　因未履行食品安全责任或者履行食品安全责任不到位，在本区域内发生重大食品安全事故，或者影响恶劣的食品安全事件，使人民群众利益受到重大损失的，应当按照《地方党政领导干部食品安全责任制规定》，追究有关领导责任。
明示条件分句·追责前提及认定核对
-/
def check_0060519ef94d_130 : Rule :=
  ⟨"因未履行食品安全责任或者履行食品安全责任不到位，在本区域内发生重大食品安全事故，或者影响恶劣的食品安全事件，使人民群众利益受到重大损失的", "应当按照《地方党政领导干部食品安全责任制规定》，追究有关领导责任", .liability⟩
theorem rule_0060519ef94d_130 (e : Evidence) :
    inspectCase check_0060519ef94d_130 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0060519ef94d_130.situation = .yes ∧ e.responseScope check_0060519ef94d_130.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0060519ef94d_130.branch e = .yes ∧
    e.record check_0060519ef94d_130.branch check_0060519ef94d_130.response = .yes :=
  documented_iff check_0060519ef94d_130 e
example : tests check_0060519ef94d_130 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第五十一条（节选）　违反交通安全管理规定的，由公安机关交通管理部门依照道路交通安全的法律、法规规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_41a05fc83c29_51 : Rule :=
  ⟨"违反交通安全管理规定的", "由公安机关交通管理部门依照道路交通安全的法律、法规规定处罚", .impose⟩
theorem rule_41a05fc83c29_51 (e : Evidence) :
    inspectCase check_41a05fc83c29_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_41a05fc83c29_51.situation = .yes ∧ e.responseScope check_41a05fc83c29_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_41a05fc83c29_51.branch e = .yes ∧
    e.record check_41a05fc83c29_51.branch check_41a05fc83c29_51.response = .yes :=
  documented_iff check_41a05fc83c29_51 e
example : tests check_41a05fc83c29_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第十五条（节选）　违反本条例规定，拒不停止违法行为的，由当地公安机关依照《中华人民共和国治安管理处罚法》处理。
明示条件分句·处罚条件及认定核对
-/
def check_baa0f220def7_15 : Rule :=
  ⟨"违反本条例规定，拒不停止违法行为的", "由当地公安机关依照《中华人民共和国治安管理处罚法》处理", .impose⟩
theorem rule_baa0f220def7_15 (e : Evidence) :
    inspectCase check_baa0f220def7_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_baa0f220def7_15.situation = .yes ∧ e.responseScope check_baa0f220def7_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_baa0f220def7_15.branch e = .yes ∧
    e.record check_baa0f220def7_15.branch check_baa0f220def7_15.response = .yes :=
  documented_iff check_baa0f220def7_15 e
example : tests check_baa0f220def7_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
