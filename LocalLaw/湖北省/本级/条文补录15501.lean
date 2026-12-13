import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第五十九条（节选）　违反本条例第二十六条第二款规定的，由县级以上人民政府药品监督管理部门按照《中华人民共和国药品管理法》的规定处理。
明示条件分句·处理依据转引核对
-/
def check_b4d0975baf0a_59 : Rule :=
  ⟨"违反本条例第二十六条第二款规定的", "由县级以上人民政府药品监督管理部门按照《中华人民共和国药品管理法》的规定处理", .refer⟩
theorem rule_b4d0975baf0a_59 (e : Evidence) :
    inspectCase check_b4d0975baf0a_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4d0975baf0a_59.situation = .yes ∧ e.responseScope check_b4d0975baf0a_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4d0975baf0a_59.branch e = .yes ∧
    e.record check_b4d0975baf0a_59.branch check_b4d0975baf0a_59.response = .yes :=
  documented_iff check_b4d0975baf0a_59 e
example : tests check_b4d0975baf0a_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第四十五条（节选）　违反本条例第十九条第二款，未经批准在公路建筑控制区内设置广告牌、宣传牌等非公路标志的，由公路管理机构责令限期拆除；
明示条件分句·责令事项及前提核对
-/
def check_90ef4a6a5fc5_45 : Rule :=
  ⟨"违反本条例第十九条第二款，未经批准在公路建筑控制区内设置广告牌、宣传牌等非公路标志的", "由公路管理机构责令限期拆除", .rectify⟩
theorem rule_90ef4a6a5fc5_45 (e : Evidence) :
    inspectCase check_90ef4a6a5fc5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_90ef4a6a5fc5_45.situation = .yes ∧ e.responseScope check_90ef4a6a5fc5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_90ef4a6a5fc5_45.branch e = .yes ∧
    e.record check_90ef4a6a5fc5_45.branch check_90ef4a6a5fc5_45.response = .yes :=
  documented_iff check_90ef4a6a5fc5_45 e
example : tests check_90ef4a6a5fc5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第四十条（节选）　幼儿园、学校、村（居）民委员会、医疗机构、救助管理机构、社会工作服务机构、福利机构及其工作人员，违反本条例第十八条规定，未向公安机关报案，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_6a402c77fa88_40 : Rule :=
  ⟨"幼儿园、学校、村（居）民委员会、医疗机构、救助管理机构、社会工作服务机构、福利机构及其工作人员，违反本条例第十八条规定，未向公安机关报案，造成严重后果的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_6a402c77fa88_40 (e : Evidence) :
    inspectCase check_6a402c77fa88_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a402c77fa88_40.situation = .yes ∧ e.responseScope check_6a402c77fa88_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a402c77fa88_40.branch e = .yes ∧
    e.record check_6a402c77fa88_40.branch check_6a402c77fa88_40.response = .yes :=
  documented_iff check_6a402c77fa88_40 e
example : tests check_6a402c77fa88_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五十八条（节选）　司法鉴定机构、司法鉴定人在执业过程中，因故意或者重大过失给当事人造成损失的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_8d9affa2c75a_58 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人在执业过程中，因故意或者重大过失给当事人造成损失的", "依法承担民事责任", .liability⟩
theorem rule_8d9affa2c75a_58 (e : Evidence) :
    inspectCase check_8d9affa2c75a_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d9affa2c75a_58.situation = .yes ∧ e.responseScope check_8d9affa2c75a_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d9affa2c75a_58.branch e = .yes ∧
    e.record check_8d9affa2c75a_58.branch check_8d9affa2c75a_58.response = .yes :=
  documented_iff check_8d9affa2c75a_58 e
example : tests check_8d9affa2c75a_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第四十九条（节选）　罚款必须在规定的期限内缴纳，逾期不缴纳的，每日按罚款数额3％加处罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4631bcea6ac5_49 : Rule :=
  ⟨"罚款必须在规定的期限内缴纳，逾期不缴纳的", "每日按罚款数额3％加处罚款", .impose⟩
theorem rule_4631bcea6ac5_49 (e : Evidence) :
    inspectCase check_4631bcea6ac5_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4631bcea6ac5_49.situation = .yes ∧ e.responseScope check_4631bcea6ac5_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4631bcea6ac5_49.branch e = .yes ∧
    e.record check_4631bcea6ac5_49.branch check_4631bcea6ac5_49.response = .yes :=
  documented_iff check_4631bcea6ac5_49 e
example : tests check_4631bcea6ac5_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第五十一条（节选）　任何单位和个人违反本条例规定，侵害他人人身财产权益、扰乱学校教育教学秩序或者阻挠、干涉学校安全事故调查处理，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_baff3bd55a11_51 : Rule :=
  ⟨"任何单位和个人违反本条例规定，侵害他人人身财产权益、扰乱学校教育教学秩序或者阻挠、干涉学校安全事故调查处理，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_baff3bd55a11_51 (e : Evidence) :
    inspectCase check_baff3bd55a11_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_baff3bd55a11_51.situation = .yes ∧ e.responseScope check_baff3bd55a11_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_baff3bd55a11_51.branch e = .yes ∧
    e.record check_baff3bd55a11_51.branch check_baff3bd55a11_51.response = .yes :=
  documented_iff check_baff3bd55a11_51 e
example : tests check_baff3bd55a11_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第六十一条（节选）　违反本条例规定，任何组织或者个人有以下行为之一的，由宗教事务部门会同相关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_eb60720ae008_61 : Rule :=
  ⟨"违反本条例规定，任何组织或者个人有以下行为之一的", "由宗教事务部门会同相关部门责令改正", .rectify⟩
theorem rule_eb60720ae008_61 (e : Evidence) :
    inspectCase check_eb60720ae008_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb60720ae008_61.situation = .yes ∧ e.responseScope check_eb60720ae008_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb60720ae008_61.branch e = .yes ∧
    e.record check_eb60720ae008_61.branch check_eb60720ae008_61.response = .yes :=
  documented_iff check_eb60720ae008_61 e
example : tests check_eb60720ae008_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第二十七条（节选）　生产、销售不符合保障人体健康和人身、财产安全的国家标准和行业标准的产品的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出的和未售出的产品，下同）货值金额等值以上三倍以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_eb8144c73feb_27 : Rule :=
  ⟨"生产、销售不符合保障人体健康和人身、财产安全的国家标准和行业标准的产品的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出的和未售出的产品，下同）货值金额等值以上三倍以下的罚款", .impose⟩
theorem rule_eb8144c73feb_27 (e : Evidence) :
    inspectCase check_eb8144c73feb_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb8144c73feb_27.situation = .yes ∧ e.responseScope check_eb8144c73feb_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb8144c73feb_27.branch e = .yes ∧
    e.record check_eb8144c73feb_27.branch check_eb8144c73feb_27.response = .yes :=
  documented_iff check_eb8144c73feb_27 e
example : tests check_eb8144c73feb_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十九条（节选）　违反本办法，造成文物灭失、损毁的，依法承担赔偿、修复等民事责任；
明示条件分句·赔偿和致损归属核对
-/
def check_803b2cd5f430_29 : Rule :=
  ⟨"违反本办法，造成文物灭失、损毁的", "依法承担赔偿、修复等民事责任", .compensate⟩
theorem rule_803b2cd5f430_29 (e : Evidence) :
    inspectCase check_803b2cd5f430_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_803b2cd5f430_29.situation = .yes ∧ e.responseScope check_803b2cd5f430_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_803b2cd5f430_29.branch e = .yes ∧
    e.record check_803b2cd5f430_29.branch check_803b2cd5f430_29.response = .yes :=
  documented_iff check_803b2cd5f430_29 e
example : tests check_803b2cd5f430_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第五十条（节选）　用人单位违反本办法规定，未按照规定缴纳残疾人就业保障金的，由财政部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_b335d74bc9ca_50 : Rule :=
  ⟨"用人单位违反本办法规定，未按照规定缴纳残疾人就业保障金的", "由财政部门给予警告，责令限期缴纳", .impose⟩
theorem rule_b335d74bc9ca_50 (e : Evidence) :
    inspectCase check_b335d74bc9ca_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b335d74bc9ca_50.situation = .yes ∧ e.responseScope check_b335d74bc9ca_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b335d74bc9ca_50.branch e = .yes ∧
    e.record check_b335d74bc9ca_50.branch check_b335d74bc9ca_50.response = .yes :=
  documented_iff check_b335d74bc9ca_50 e
example : tests check_b335d74bc9ca_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十三条（节选）　用能单位阻碍或者拒绝接受节能监督检查的，由县级以上人民政府节能行政主管部门予以警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_60eb3371f326_43 : Rule :=
  ⟨"用能单位阻碍或者拒绝接受节能监督检查的", "由县级以上人民政府节能行政主管部门予以警告，责令限期改正", .impose⟩
theorem rule_60eb3371f326_43 (e : Evidence) :
    inspectCase check_60eb3371f326_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60eb3371f326_43.situation = .yes ∧ e.responseScope check_60eb3371f326_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60eb3371f326_43.branch e = .yes ∧
    e.record check_60eb3371f326_43.branch check_60eb3371f326_43.response = .yes :=
  documented_iff check_60eb3371f326_43 e
example : tests check_60eb3371f326_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十四条（节选）　用能单位超过单位产品能耗限额标准用能，情节严重，经限期治理逾期不治理或者没有达到治理要求的，可以由节能行政主管部门提出意见，报请本级人民政府按照规定的权限责令停业整顿或者关闭。
明示条件分句·责令事项及前提核对
-/
def check_60eb3371f326_44 : Rule :=
  ⟨"用能单位超过单位产品能耗限额标准用能，情节严重，经限期治理逾期不治理或者没有达到治理要求的", "可以由节能行政主管部门提出意见，报请本级人民政府按照规定的权限责令停业整顿或者关闭", .rectify⟩
theorem rule_60eb3371f326_44 (e : Evidence) :
    inspectCase check_60eb3371f326_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60eb3371f326_44.situation = .yes ∧ e.responseScope check_60eb3371f326_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60eb3371f326_44.branch e = .yes ∧
    e.record check_60eb3371f326_44.branch check_60eb3371f326_44.response = .yes :=
  documented_iff check_60eb3371f326_44 e
example : tests check_60eb3371f326_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十八条（节选）　机动车发生交通事故造成人身伤亡、财产损失，造成交通事故的车辆已参加机动车交通事故责任强制保险的，由保险公司在机动车交通事故责任强制保险责任限额范围内赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_c95c89e21102_48 : Rule :=
  ⟨"机动车发生交通事故造成人身伤亡、财产损失，造成交通事故的车辆已参加机动车交通事故责任强制保险的", "由保险公司在机动车交通事故责任强制保险责任限额范围内赔偿", .compensate⟩
theorem rule_c95c89e21102_48 (e : Evidence) :
    inspectCase check_c95c89e21102_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c95c89e21102_48.situation = .yes ∧ e.responseScope check_c95c89e21102_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c95c89e21102_48.branch e = .yes ∧
    e.record check_c95c89e21102_48.branch check_c95c89e21102_48.response = .yes :=
  documented_iff check_c95c89e21102_48 e
example : tests check_c95c89e21102_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四十九条（节选）　机动车发生交通事故造成人身伤亡、财产损失，超出机动车交通事故责任强制保险责任限额的部分，属于机动车之间发生交通事故的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_c95c89e21102_49 : Rule :=
  ⟨"机动车发生交通事故造成人身伤亡、财产损失，超出机动车交通事故责任强制保险责任限额的部分，属于机动车之间发生交通事故的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_c95c89e21102_49 (e : Evidence) :
    inspectCase check_c95c89e21102_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c95c89e21102_49.situation = .yes ∧ e.responseScope check_c95c89e21102_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c95c89e21102_49.branch e = .yes ∧
    e.record check_c95c89e21102_49.branch check_c95c89e21102_49.response = .yes :=
  documented_iff check_c95c89e21102_49 e
example : tests check_c95c89e21102_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_c95c89e21102_50 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_c95c89e21102_50 (e : Evidence) :
    inspectCase check_c95c89e21102_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c95c89e21102_50.situation = .yes ∧ e.responseScope check_c95c89e21102_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c95c89e21102_50.branch e = .yes ∧
    e.record check_c95c89e21102_50.branch check_c95c89e21102_50.response = .yes :=
  documented_iff check_c95c89e21102_50 e
example : tests check_c95c89e21102_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十七条（节选）　擅自设置、占用、撤除道路停车泊位的，由公安机关交通管理部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_c95c89e21102_77 : Rule :=
  ⟨"擅自设置、占用、撤除道路停车泊位的", "由公安机关交通管理部门责令限期改正", .rectify⟩
theorem rule_c95c89e21102_77 (e : Evidence) :
    inspectCase check_c95c89e21102_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c95c89e21102_77.situation = .yes ∧ e.responseScope check_c95c89e21102_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c95c89e21102_77.branch e = .yes ∧
    e.record check_c95c89e21102_77.branch check_c95c89e21102_77.response = .yes :=
  documented_iff check_c95c89e21102_77 e
example : tests check_c95c89e21102_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十三条（节选）　因管理不善造成人员伤亡或其他损失的，由驯养单位或个人负责赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_5354f9d80627_23 : Rule :=
  ⟨"因管理不善造成人员伤亡或其他损失的", "由驯养单位或个人负责赔偿", .compensate⟩
theorem rule_5354f9d80627_23 (e : Evidence) :
    inspectCase check_5354f9d80627_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5354f9d80627_23.situation = .yes ∧ e.responseScope check_5354f9d80627_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5354f9d80627_23.branch e = .yes ∧
    e.record check_5354f9d80627_23.branch check_5354f9d80627_23.response = .yes :=
  documented_iff check_5354f9d80627_23 e
example : tests check_5354f9d80627_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十五条（节选）　违反本条例第九条、第十条、第十一条、第十二条、第十三条、第十六条、第十七条、第二十四条、第二十六条、第二十九条、第三十条规定的，由省科学技术行政部门予以警告、责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2128ffcf33db_35 : Rule :=
  ⟨"违反本条例第九条、第十条、第十一条、第十二条、第十三条、第十六条、第十七条、第二十四条、第二十六条、第二十九条、第三十条规定的", "由省科学技术行政部门予以警告、责令限期改正", .impose⟩
theorem rule_2128ffcf33db_35 (e : Evidence) :
    inspectCase check_2128ffcf33db_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2128ffcf33db_35.situation = .yes ∧ e.responseScope check_2128ffcf33db_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2128ffcf33db_35.branch e = .yes ∧
    e.record check_2128ffcf33db_35.branch check_2128ffcf33db_35.response = .yes :=
  documented_iff check_2128ffcf33db_35 e
example : tests check_2128ffcf33db_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十六条（节选）　违反本条例第七条、第十五条规定的，由省科学技术行政部门予以警告、责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2128ffcf33db_36 : Rule :=
  ⟨"违反本条例第七条、第十五条规定的", "由省科学技术行政部门予以警告、责令限期改正", .impose⟩
theorem rule_2128ffcf33db_36 (e : Evidence) :
    inspectCase check_2128ffcf33db_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2128ffcf33db_36.situation = .yes ∧ e.responseScope check_2128ffcf33db_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2128ffcf33db_36.branch e = .yes ∧
    e.record check_2128ffcf33db_36.branch check_2128ffcf33db_36.response = .yes :=
  documented_iff check_2128ffcf33db_36 e
example : tests check_2128ffcf33db_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十六条（节选）　工会劳动法律监督员违反本条例的规定，损害职工或者用人单位合法权益的，由同级工会责令改正；
明示条件分句·责令事项及前提核对
-/
def check_72726385ed4a_36 : Rule :=
  ⟨"工会劳动法律监督员违反本条例的规定，损害职工或者用人单位合法权益的", "由同级工会责令改正", .rectify⟩
theorem rule_72726385ed4a_36 (e : Evidence) :
    inspectCase check_72726385ed4a_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_72726385ed4a_36.situation = .yes ∧ e.responseScope check_72726385ed4a_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_72726385ed4a_36.branch e = .yes ∧
    e.record check_72726385ed4a_36.branch check_72726385ed4a_36.response = .yes :=
  documented_iff check_72726385ed4a_36 e
example : tests check_72726385ed4a_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第四十三条（节选）　违反本办法规定，未在规定时间内完成工作移交的，由乡镇人民政府责令改正；
明示条件分句·责令事项及前提核对
-/
def check_1fce0984abe0_43 : Rule :=
  ⟨"违反本办法规定，未在规定时间内完成工作移交的", "由乡镇人民政府责令改正", .rectify⟩
theorem rule_1fce0984abe0_43 (e : Evidence) :
    inspectCase check_1fce0984abe0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1fce0984abe0_43.situation = .yes ∧ e.responseScope check_1fce0984abe0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1fce0984abe0_43.branch e = .yes ∧
    e.record check_1fce0984abe0_43.branch check_1fce0984abe0_43.response = .yes :=
  documented_iff check_1fce0984abe0_43 e
example : tests check_1fce0984abe0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十七条（节选）　流入方未按照国家规定完成造林任务的，由县级以上人民政府林业主管部门责令限期完成造林任务；
明示条件分句·责令事项及前提核对
-/
def check_e2a8a2e390c8_27 : Rule :=
  ⟨"流入方未按照国家规定完成造林任务的", "由县级以上人民政府林业主管部门责令限期完成造林任务", .rectify⟩
theorem rule_e2a8a2e390c8_27 (e : Evidence) :
    inspectCase check_e2a8a2e390c8_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2a8a2e390c8_27.situation = .yes ∧ e.responseScope check_e2a8a2e390c8_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2a8a2e390c8_27.branch e = .yes ∧
    e.record check_e2a8a2e390c8_27.branch check_e2a8a2e390c8_27.response = .yes :=
  documented_iff check_e2a8a2e390c8_27 e
example : tests check_e2a8a2e390c8_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第三十八条（节选）　违反本条例规定，有关部门和单位不利用已有的基础测绘成果，擅自重复测绘，造成国家财产损失的，测绘行政主管部门责令停止测绘活动，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_ee0d4604dfa3_38 : Rule :=
  ⟨"违反本条例规定，有关部门和单位不利用已有的基础测绘成果，擅自重复测绘，造成国家财产损失的", "测绘行政主管部门责令停止测绘活动，给予警告", .impose⟩
theorem rule_ee0d4604dfa3_38 (e : Evidence) :
    inspectCase check_ee0d4604dfa3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee0d4604dfa3_38.situation = .yes ∧ e.responseScope check_ee0d4604dfa3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee0d4604dfa3_38.branch e = .yes ∧
    e.record check_ee0d4604dfa3_38.branch check_ee0d4604dfa3_38.response = .yes :=
  documented_iff check_ee0d4604dfa3_38 e
example : tests check_ee0d4604dfa3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第四十七条（节选）　经营者在集中交易场所租赁场地、设施、门店提供商品或者服务，损害消费者合法权益的，消费者有权向经营者要求赔偿，也可以向集中交易场所开办者要求赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_95bd2cc527c3_47 : Rule :=
  ⟨"经营者在集中交易场所租赁场地、设施、门店提供商品或者服务，损害消费者合法权益的", "消费者有权向经营者要求赔偿，也可以向集中交易场所开办者要求赔偿", .compensate⟩
theorem rule_95bd2cc527c3_47 (e : Evidence) :
    inspectCase check_95bd2cc527c3_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_95bd2cc527c3_47.situation = .yes ∧ e.responseScope check_95bd2cc527c3_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_95bd2cc527c3_47.branch e = .yes ∧
    e.record check_95bd2cc527c3_47.branch check_95bd2cc527c3_47.response = .yes :=
  documented_iff check_95bd2cc527c3_47 e
example : tests check_95bd2cc527c3_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第七十二条（节选）　业主、物业使用人违反本条例第五十八条第二款，携犬只出户未束犬链牵引的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_298c3d502484_72 : Rule :=
  ⟨"业主、物业使用人违反本条例第五十八条第二款，携犬只出户未束犬链牵引的", "由公安机关责令改正", .rectify⟩
theorem rule_298c3d502484_72 (e : Evidence) :
    inspectCase check_298c3d502484_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_298c3d502484_72.situation = .yes ∧ e.responseScope check_298c3d502484_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_298c3d502484_72.branch e = .yes ∧
    e.record check_298c3d502484_72.branch check_298c3d502484_72.response = .yes :=
  documented_iff check_298c3d502484_72 e
example : tests check_298c3d502484_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十六条（节选）　电力设施所有人、管理人违反本条例规定，在电力设施建设与保护过程中疏于管理、玩忽职守，造成电力设施损坏，导致电力运行事故，给他人造成损害的，应当追究相应责任，并依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_1bdfdbe77caf_56 : Rule :=
  ⟨"电力设施所有人、管理人违反本条例规定，在电力设施建设与保护过程中疏于管理、玩忽职守，造成电力设施损坏，导致电力运行事故，给他人造成损害的", "应当追究相应责任，并依法承担赔偿责任", .compensate⟩
theorem rule_1bdfdbe77caf_56 (e : Evidence) :
    inspectCase check_1bdfdbe77caf_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bdfdbe77caf_56.situation = .yes ∧ e.responseScope check_1bdfdbe77caf_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bdfdbe77caf_56.branch e = .yes ∧
    e.record check_1bdfdbe77caf_56.branch check_1bdfdbe77caf_56.response = .yes :=
  documented_iff check_1bdfdbe77caf_56 e
example : tests check_1bdfdbe77caf_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第五十一条（节选）　违反本条例第十九条规定，电梯乘用人携带电动自行车、电动摩托车或者其电池等可能影响电梯安全的物品的，由消防救援机构责令改正，给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_12ea15f0c5c4_51 : Rule :=
  ⟨"违反本条例第十九条规定，电梯乘用人携带电动自行车、电动摩托车或者其电池等可能影响电梯安全的物品的", "由消防救援机构责令改正，给予警告", .impose⟩
theorem rule_12ea15f0c5c4_51 (e : Evidence) :
    inspectCase check_12ea15f0c5c4_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12ea15f0c5c4_51.situation = .yes ∧ e.responseScope check_12ea15f0c5c4_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12ea15f0c5c4_51.branch e = .yes ∧
    e.record check_12ea15f0c5c4_51.branch check_12ea15f0c5c4_51.response = .yes :=
  documented_iff check_12ea15f0c5c4_51 e
example : tests check_12ea15f0c5c4_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第四十二条（节选）　违反本条例规定，在信用信息采集、归集、使用等过程中损害信用主体合法权益的，依法承担相应的民事责任。
明示条件分句·追责前提及认定核对
-/
def check_6b9207781be9_42 : Rule :=
  ⟨"违反本条例规定，在信用信息采集、归集、使用等过程中损害信用主体合法权益的", "依法承担相应的民事责任", .liability⟩
theorem rule_6b9207781be9_42 (e : Evidence) :
    inspectCase check_6b9207781be9_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b9207781be9_42.situation = .yes ∧ e.responseScope check_6b9207781be9_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b9207781be9_42.branch e = .yes ∧
    e.record check_6b9207781be9_42.branch check_6b9207781be9_42.response = .yes :=
  documented_iff check_6b9207781be9_42 e
example : tests check_6b9207781be9_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第二十九条（节选）　社会团体或者其他组织、个人在虚假广告中向公众推荐药品，使公众的合法权益受到损害的，依法承担连带责任。
明示条件分句·追责前提及认定核对
-/
def check_85d358200c7f_29 : Rule :=
  ⟨"社会团体或者其他组织、个人在虚假广告中向公众推荐药品，使公众的合法权益受到损害的", "依法承担连带责任", .liability⟩
theorem rule_85d358200c7f_29 (e : Evidence) :
    inspectCase check_85d358200c7f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85d358200c7f_29.situation = .yes ∧ e.responseScope check_85d358200c7f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85d358200c7f_29.branch e = .yes ∧
    e.record check_85d358200c7f_29.branch check_85d358200c7f_29.response = .yes :=
  documented_iff check_85d358200c7f_29 e
example : tests check_85d358200c7f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五十四条（节选）　邮政企业、快递企业违反本条例第三十九条第三款规定，未加盖验视专用章或者专门标识的，由邮政管理部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2c9507505cfe_54 : Rule :=
  ⟨"邮政企业、快递企业违反本条例第三十九条第三款规定，未加盖验视专用章或者专门标识的", "由邮政管理部门给予警告，责令限期改正", .impose⟩
theorem rule_2c9507505cfe_54 (e : Evidence) :
    inspectCase check_2c9507505cfe_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2c9507505cfe_54.situation = .yes ∧ e.responseScope check_2c9507505cfe_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2c9507505cfe_54.branch e = .yes ∧
    e.record check_2c9507505cfe_54.branch check_2c9507505cfe_54.response = .yes :=
  documented_iff check_2c9507505cfe_54 e
example : tests check_2c9507505cfe_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五十五条（节选）　邮政企业、快递企业违反本条例第四十六条规定，未按照规定报送有关情况、资料的，由邮政管理部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2c9507505cfe_55 : Rule :=
  ⟨"邮政企业、快递企业违反本条例第四十六条规定，未按照规定报送有关情况、资料的", "由邮政管理部门给予警告，责令限期改正", .impose⟩
theorem rule_2c9507505cfe_55 (e : Evidence) :
    inspectCase check_2c9507505cfe_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2c9507505cfe_55.situation = .yes ∧ e.responseScope check_2c9507505cfe_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2c9507505cfe_55.branch e = .yes ∧
    e.record check_2c9507505cfe_55.branch check_2c9507505cfe_55.response = .yes :=
  documented_iff check_2c9507505cfe_55 e
example : tests check_2c9507505cfe_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五十六条（节选）　邮政企业、快递企业违反本条例第四十七条规定，未在规定的时限内妥善处理用户投诉和邮政管理部门转办的申诉的，由邮政管理部门给予警告，责令限期改正；
明示条件分句·处罚条件及认定核对
-/
def check_2c9507505cfe_56 : Rule :=
  ⟨"邮政企业、快递企业违反本条例第四十七条规定，未在规定的时限内妥善处理用户投诉和邮政管理部门转办的申诉的", "由邮政管理部门给予警告，责令限期改正", .impose⟩
theorem rule_2c9507505cfe_56 (e : Evidence) :
    inspectCase check_2c9507505cfe_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2c9507505cfe_56.situation = .yes ∧ e.responseScope check_2c9507505cfe_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2c9507505cfe_56.branch e = .yes ∧
    e.record check_2c9507505cfe_56.branch check_2c9507505cfe_56.response = .yes :=
  documented_iff check_2c9507505cfe_56 e
example : tests check_2c9507505cfe_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四十五条（节选）　违反本条例规定，少交、逃交、拒交高速公路车辆通行费的，高速公路经营管理者有权拒绝其通行，并要求其补交应交车辆通行费，省人民政府交通运输主管部门可处以本省路网最远站至本站全程通行费2倍的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_b3ba3e7c2f82_45 : Rule :=
  ⟨"违反本条例规定，少交、逃交、拒交高速公路车辆通行费的", "高速公路经营管理者有权拒绝其通行，并要求其补交应交车辆通行费，省人民政府交通运输主管部门可处以本省路网最远站至本站全程通行费2倍的罚款", .impose⟩
theorem rule_b3ba3e7c2f82_45 (e : Evidence) :
    inspectCase check_b3ba3e7c2f82_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3ba3e7c2f82_45.situation = .yes ∧ e.responseScope check_b3ba3e7c2f82_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3ba3e7c2f82_45.branch e = .yes ∧
    e.record check_b3ba3e7c2f82_45.branch check_b3ba3e7c2f82_45.response = .yes :=
  documented_iff check_b3ba3e7c2f82_45 e
example : tests check_b3ba3e7c2f82_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
