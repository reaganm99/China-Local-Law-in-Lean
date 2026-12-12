import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十二条（节选）　招标投标和政府采购等公共资源交易活动应当公开透明、公平公正，
公示公开要求
-/
def check_3f81740941e3_12 : Rule := ⟨"招标投标和政府采购等公共资源交易活动", none, "", none, .publish, "公开", "透明、公平公正"⟩
theorem rule_3f81740941e3_12 (e : Evidence) :
    review check_3f81740941e3_12 e = .missing ↔ gap check_3f81740941e3_12 e :=
  gap_iff check_3f81740941e3_12 e
example : tests check_3f81740941e3_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c6e29f0666d5_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c6e29f0666d5_38 (e : Evidence) :
    review check_c6e29f0666d5_38 e = .missing ↔ gap check_c6e29f0666d5_38 e :=
  gap_iff check_c6e29f0666d5_38 e
example : tests check_c6e29f0666d5_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十九条（节选）　地方性法规标题的题注应当载明通过机关、通过日期和批准机关、批准日期。
登记备案要求
-/
def check_c6e29f0666d5_49 : Rule := ⟨"地方性法规标题的题注", none, "", none, .register, "载明", "通过机关、通过日期和批准机关、批准日期"⟩
theorem rule_c6e29f0666d5_49 (e : Evidence) :
    review check_c6e29f0666d5_49 e = .missing ↔ gap check_c6e29f0666d5_49 e :=
  gap_iff check_c6e29f0666d5_49 e
example : tests check_c6e29f0666d5_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第十七条（节选）　建设单位应当在开工的十五日前向供水主管部门报告。
报告报送要求
-/
def check_9af1d8333214_17 : Rule := ⟨"建设单位", none, "在开工的十五日前向供水主管部门", none, .report, "报告", ""⟩
theorem rule_9af1d8333214_17 (e : Evidence) :
    review check_9af1d8333214_17 e = .missing ↔ gap check_9af1d8333214_17 e :=
  gap_iff check_9af1d8333214_17 e
example : tests check_9af1d8333214_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十五条（节选）　宗教团体、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_4ffb1ac4cf33_15 : Rule := ⟨"宗教团体、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_4ffb1ac4cf33_15 (e : Evidence) :
    review check_4ffb1ac4cf33_15 e = .missing ↔ gap check_4ffb1ac4cf33_15 e :=
  gap_iff check_4ffb1ac4cf33_15 e
example : tests check_4ffb1ac4cf33_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第三十一条（节选）　买卖的房屋为住宅楼、商住楼的，按国家规定须缴纳公用部位维修基金的，还应当提交公用部位维修基金凭证。
报告报送要求
-/
def check_94a182d77e32_31 : Rule := ⟨"买卖的房屋为住宅楼、商住楼的，按国家规定须缴纳公用部位维修基金的，还", none, "", none, .report, "提交", "公用部位维修基金凭证"⟩
theorem rule_94a182d77e32_31 (e : Evidence) :
    review check_94a182d77e32_31 e = .missing ↔ gap check_94a182d77e32_31 e :=
  gap_iff check_94a182d77e32_31 e
example : tests check_94a182d77e32_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第五十八条（节选）　以国有土地上的房屋、在建房屋、预购商品房和以集体土地上的乡（镇）、村企业的厂房等建筑物设定最高额抵押权的，抵押人和抵押权人应当向房屋登记机构申请最高额抵押权登记。
登记备案要求
-/
def check_94a182d77e32_58 : Rule := ⟨"以国有土地上的房屋、在建房屋、预购商品房和以集体土地上的乡（镇）、村企业的厂房等建筑物设定最高额抵押权的，抵押人和抵押权人", none, "向房屋登记机构申请最高额抵押权", none, .register, "登记", ""⟩
theorem rule_94a182d77e32_58 (e : Evidence) :
    review check_94a182d77e32_58 e = .missing ↔ gap check_94a182d77e32_58 e :=
  gap_iff check_94a182d77e32_58 e
example : tests check_94a182d77e32_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四条（节选）　市、区县人民政府应当将管理区的具体范围向社会公布。
公示公开要求
-/
def check_d8558067ceb3_4 : Rule := ⟨"市、区县人民政府", none, "将管理区的具体范围", some "向社会", .publish, "公布", ""⟩
theorem rule_d8558067ceb3_4 (e : Evidence) :
    review check_d8558067ceb3_4 e = .missing ↔ gap check_d8558067ceb3_4 e :=
  gap_iff check_d8558067ceb3_4 e
example : tests check_d8558067ceb3_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第十四条（节选）　符合饲养大型导盲犬、扶助犬条件的，还应当提交残疾人证等材料。
报告报送要求
-/
def check_d8558067ceb3_14 : Rule := ⟨"符合饲养大型导盲犬、扶助犬条件的，还", none, "", none, .report, "提交", "残疾人证等材料"⟩
theorem rule_d8558067ceb3_14 (e : Evidence) :
    review check_d8558067ceb3_14 e = .missing ↔ gap check_d8558067ceb3_14 e :=
  gap_iff check_d8558067ceb3_14 e
example : tests check_d8558067ceb3_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第七条（节选）　标志应当载明文物名称、权属性质、登记日期和登记机关。
登记备案要求
-/
def check_6c4074b13540_7 : Rule := ⟨"标志", none, "", none, .register, "载明", "文物名称、权属性质、登记日期和登记机关"⟩
theorem rule_6c4074b13540_7 (e : Evidence) :
    review check_6c4074b13540_7 e = .missing ↔ gap check_6c4074b13540_7 e :=
  gap_iff check_6c4074b13540_7 e
example : tests check_6c4074b13540_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十八条（节选）　标牌上应当注明封育范围、封育类型、封育期限和保护管理责任人。
登记备案要求
-/
def check_600cb1eb0c98_18 : Rule := ⟨"标牌上", none, "", none, .register, "注明", "封育范围、封育类型、封育期限和保护管理责任人"⟩
theorem rule_600cb1eb0c98_18 (e : Evidence) :
    review check_600cb1eb0c98_18 e = .missing ↔ gap check_600cb1eb0c98_18 e :=
  gap_iff check_600cb1eb0c98_18 e
example : tests check_600cb1eb0c98_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十二条（节选）　在建设工程竣工验收通过之日起六个月内，建设单位应当将专用地震监测台网和强震动监测设施的建设情况报市地震工作主管部门备案。
登记备案要求
-/
def check_6130f85cc416_12 : Rule := ⟨"在建设工程竣工验收通过之日起六个月内，建设单位", none, "将专用地震监测台网和强震动监测设施的建设情况报市地震工作主管部门", none, .register, "备案", ""⟩
theorem rule_6130f85cc416_12 (e : Evidence) :
    review check_6130f85cc416_12 e = .missing ↔ gap check_6130f85cc416_12 e :=
  gap_iff check_6130f85cc416_12 e
example : tests check_6130f85cc416_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十六条（节选）　市人民政府地震应急预案应当报国务院和省地震工作主管部门备案；
登记备案要求
-/
def check_6130f85cc416_36 : Rule := ⟨"市人民政府地震应急预案", none, "报国务院和省地震工作主管部门", none, .register, "备案", ""⟩
theorem rule_6130f85cc416_36 (e : Evidence) :
    review check_6130f85cc416_36 e = .missing ↔ gap check_6130f85cc416_36 e :=
  gap_iff check_6130f85cc416_36 e
example : tests check_6130f85cc416_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第六条（节选）　受捐赠单位应当将捐赠资金、物资的使用及审计结果等向社会公示，
公示公开要求
-/
def check_cbf5d8cc7190_6 : Rule := ⟨"受捐赠单位", none, "将捐赠资金、物资的使用及审计结果等", some "向社会", .publish, "公示", ""⟩
theorem rule_cbf5d8cc7190_6 (e : Evidence) :
    review check_cbf5d8cc7190_6 e = .missing ↔ gap check_cbf5d8cc7190_6 e :=
  gap_iff check_cbf5d8cc7190_6 e
example : tests check_cbf5d8cc7190_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三十四条（节选）　评价结果应当向社会公布。
公示公开要求
-/
def check_cbf5d8cc7190_34 : Rule := ⟨"评价结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_cbf5d8cc7190_34 (e : Evidence) :
    review check_cbf5d8cc7190_34 e = .missing ↔ gap check_cbf5d8cc7190_34 e :=
  gap_iff check_cbf5d8cc7190_34 e
example : tests check_cbf5d8cc7190_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
