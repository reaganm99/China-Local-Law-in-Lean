import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十一条（节选）　学校因容量限制导致接收学生困难的，应当向区县（自治县）教育行政部门报告，
报告报送要求
-/
def check_309203bf7c3a_11 : Rule := ⟨"学校因容量限制导致接收学生困难的，", none, "向区县（自治县）教育行政部门", none, .report, "报告", ""⟩
theorem rule_309203bf7c3a_11 (e : Evidence) :
    review check_309203bf7c3a_11 e = .missing ↔ gap check_309203bf7c3a_11 e :=
  gap_iff check_309203bf7c3a_11 e
example : tests check_309203bf7c3a_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第二十五条（节选）　承办单位对代表建议、批评和意见的答复函，应当抄送市人大常委会人代工委。
报告报送要求
-/
def check_4dde4c1cf394_25 : Rule := ⟨"承办单位对代表建议、批评和意见的答复函，", none, "", none, .report, "抄送", "市人大常委会人代工委"⟩
theorem rule_4dde4c1cf394_25 (e : Evidence) :
    review check_4dde4c1cf394_25 e = .missing ↔ gap check_4dde4c1cf394_25 e :=
  gap_iff check_4dde4c1cf394_25 e
example : tests check_4dde4c1cf394_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十九条（节选）　代表议案审议结果的报告和办理情况的报告，应当通过重庆市人大代表履职服务平台和《重庆市人民代表大会常务委员会公报》等向代表和社会公开。
公示公开要求
-/
def check_60e5784da9e6_29 : Rule := ⟨"代表议案审议结果的报告和办理情况的报告，", none, "通过重庆市人大代表履职服务平台和《重庆市人民代表大会常务委员会公报》等向代表和社会", none, .publish, "公开", ""⟩
theorem rule_60e5784da9e6_29 (e : Evidence) :
    review check_60e5784da9e6_29 e = .missing ↔ gap check_60e5784da9e6_29 e :=
  gap_iff check_60e5784da9e6_29 e
example : tests check_60e5784da9e6_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第三条（节选）　市人大常委会讨论决定重大事项的情况，应当向市人民代表大会报告。
报告报送要求
-/
def check_2fd623423ffc_3 : Rule := ⟨"市人大常委会讨论决定重大事项的情况，", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_2fd623423ffc_3 (e : Evidence) :
    review check_2fd623423ffc_3 e = .missing ↔ gap check_2fd623423ffc_3 e :=
  gap_iff check_2fd623423ffc_3 e
example : tests check_2fd623423ffc_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十五条（节选）　市人民代表大会罢免由市人民代表大会及其常务委员会选举的全国人民代表大会代表的决议，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_d51fe30272d4_55 : Rule := ⟨"市人民代表大会罢免由市人民代表大会及其常务委员会选举的全国人民代表大会代表的决议，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_d51fe30272d4_55 (e : Evidence) :
    review check_d51fe30272d4_55 e = .missing ↔ gap check_d51fe30272d4_55 e :=
  gap_iff check_d51fe30272d4_55 e
example : tests check_d51fe30272d4_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十八条（节选）　代表在市人民代表大会会议期间对市级国家机关提出的询问，有关机关应当在市人民代表大会会议期间作出答复。
通知告知要求
-/
def check_d51fe30272d4_58 : Rule := ⟨"代表在市人民代表大会会议期间对市级国家机关提出的询问，有关机关", none, "在市人民代表大会会议期间作出", none, .notify, "答复", ""⟩
theorem rule_d51fe30272d4_58 (e : Evidence) :
    review check_d51fe30272d4_58 e = .missing ↔ gap check_d51fe30272d4_58 e :=
  gap_iff check_d51fe30272d4_58 e
example : tests check_d51fe30272d4_58 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五十三条（节选）　税务机关应当公布税收优惠项目清单，
公示公开要求
-/
def check_f5a18c8da102_53 : Rule := ⟨"税务机关", none, "", none, .publish, "公布", "税收优惠项目清单"⟩
theorem rule_f5a18c8da102_53 (e : Evidence) :
    review check_f5a18c8da102_53 e = .missing ↔ gap check_f5a18c8da102_53 e :=
  gap_iff check_f5a18c8da102_53 e
example : tests check_f5a18c8da102_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十二条（节选）　考核评价结果应当向社会公布。
公示公开要求
-/
def check_6021afe05ab6_42 : Rule := ⟨"考核评价结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_6021afe05ab6_42 (e : Evidence) :
    review check_6021afe05ab6_42 e = .missing ↔ gap check_6021afe05ab6_42 e :=
  gap_iff check_6021afe05ab6_42 e
example : tests check_6021afe05ab6_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第二十九条（节选）　经营企业应当在暂停、终止经营前三十日向道路运输管理机构报告，
报告报送要求
-/
def check_e8bbcef12b25_29 : Rule := ⟨"经营企业", none, "在暂停、终止经营前三十日向道路运输管理机构", none, .report, "报告", ""⟩
theorem rule_e8bbcef12b25_29 (e : Evidence) :
    review check_e8bbcef12b25_29 e = .missing ↔ gap check_e8bbcef12b25_29 e :=
  gap_iff check_e8bbcef12b25_29 e
example : tests check_e8bbcef12b25_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十五条（节选）　农业机械试验鉴定机构应当公布具有适用性、安全性、可靠性的农业机械产品检测结果，
公示公开要求
-/
def check_546193f402a3_15 : Rule := ⟨"农业机械试验鉴定机构", none, "", none, .publish, "公布", "具有适用性、安全性、可靠性的农业机械产品检测结果"⟩
theorem rule_546193f402a3_15 (e : Evidence) :
    review check_546193f402a3_15 e = .missing ↔ gap check_546193f402a3_15 e :=
  gap_iff check_546193f402a3_15 e
example : tests check_546193f402a3_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十四条（节选）　被征收房屋因征收被依法强制执行的，区县（自治县）房屋征收部门应当通知不动产登记机构，
通知告知要求
-/
def check_5ece454ddfa6_44 : Rule := ⟨"被征收房屋因征收被依法强制执行的，区县（自治县）房屋征收部门", none, "", none, .notify, "通知", "不动产登记机构"⟩
theorem rule_5ece454ddfa6_44 (e : Evidence) :
    review check_5ece454ddfa6_44 e = .missing ↔ gap check_5ece454ddfa6_44 e :=
  gap_iff check_5ece454ddfa6_44 e
example : tests check_5ece454ddfa6_44 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十六条（节选）　委托他人申请土地房屋登记的，应当提交代理人的身份证明和授权委托书，
报告报送要求
-/
def check_093e81c0475a_16 : Rule := ⟨"委托他人申请土地房屋登记的，", none, "", none, .report, "提交", "代理人的身份证明和授权委托书"⟩
theorem rule_093e81c0475a_16 (e : Evidence) :
    review check_093e81c0475a_16 e = .missing ↔ gap check_093e81c0475a_16 e :=
  gap_iff check_093e81c0475a_16 e
example : tests check_093e81c0475a_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十三条（节选）　申请划拨国有土地使用权初始登记，应当提交批准用地文件、国有土地划拨决定书、用地红线图和土地勘测定界报告。
报告报送要求
-/
def check_093e81c0475a_33 : Rule := ⟨"申请划拨国有土地使用权初始登记，", none, "", none, .report, "提交", "批准用地文件、国有土地划拨决定书、用地红线图和土地勘测定界报告"⟩
theorem rule_093e81c0475a_33 (e : Evidence) :
    review check_093e81c0475a_33 e = .missing ↔ gap check_093e81c0475a_33 e :=
  gap_iff check_093e81c0475a_33 e
example : tests check_093e81c0475a_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十四条（节选）　申请出让国有建设用地使用权初始登记，应当提交土地出让红线图、土地出让合同、土地勘测定界报告。
报告报送要求
-/
def check_093e81c0475a_34 : Rule := ⟨"申请出让国有建设用地使用权初始登记，", none, "", none, .report, "提交", "土地出让红线图、土地出让合同、土地勘测定界报告"⟩
theorem rule_093e81c0475a_34 (e : Evidence) :
    review check_093e81c0475a_34 e = .missing ↔ gap check_093e81c0475a_34 e :=
  gap_iff check_093e81c0475a_34 e
example : tests check_093e81c0475a_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十六条（节选）　申请集体建设用地使用权初始登记，应当提交取得集体建设用地使用权的批准文件、土地勘测定界报告。
报告报送要求
-/
def check_093e81c0475a_36 : Rule := ⟨"申请集体建设用地使用权初始登记，", none, "", none, .report, "提交", "取得集体建设用地使用权的批准文件、土地勘测定界报告"⟩
theorem rule_093e81c0475a_36 (e : Evidence) :
    review check_093e81c0475a_36 e = .missing ↔ gap check_093e81c0475a_36 e :=
  gap_iff check_093e81c0475a_36 e
example : tests check_093e81c0475a_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十七条（节选）　申请农用地使用权初始登记，应当提交取得农用地使用权的证明材料和土地勘测定界报告。
报告报送要求
-/
def check_093e81c0475a_37 : Rule := ⟨"申请农用地使用权初始登记，", none, "", none, .report, "提交", "取得农用地使用权的证明材料和土地勘测定界报告"⟩
theorem rule_093e81c0475a_37 (e : Evidence) :
    review check_093e81c0475a_37 e = .missing ↔ gap check_093e81c0475a_37 e :=
  gap_iff check_093e81c0475a_37 e
example : tests check_093e81c0475a_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十八条（节选）　申请农村村民住宅土地房屋初始登记，应当提交宅基地批准证明材料，
报告报送要求
-/
def check_093e81c0475a_38 : Rule := ⟨"申请农村村民住宅土地房屋初始登记，", none, "", none, .report, "提交", "宅基地批准证明材料"⟩
theorem rule_093e81c0475a_38 (e : Evidence) :
    review check_093e81c0475a_38 e = .missing ↔ gap check_093e81c0475a_38 e :=
  gap_iff check_093e81c0475a_38 e
example : tests check_093e81c0475a_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十六条（节选）　申请房地产开发项目在建工程抵押权初始登记，应当提交建设工程规划许可证、主债权合同和抵押合同。
报告报送要求
-/
def check_093e81c0475a_46 : Rule := ⟨"申请房地产开发项目在建工程抵押权初始登记，", none, "", none, .report, "提交", "建设工程规划许可证、主债权合同和抵押合同"⟩
theorem rule_093e81c0475a_46 (e : Evidence) :
    review check_093e81c0475a_46 e = .missing ↔ gap check_093e81c0475a_46 e :=
  gap_iff check_093e81c0475a_46 e
example : tests check_093e81c0475a_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十九条（节选）　申请土地房屋转移登记，应当提交原不动产权属证书和土地房屋发生转移的证明材料。
报告报送要求
-/
def check_093e81c0475a_49 : Rule := ⟨"申请土地房屋转移登记，", none, "", none, .report, "提交", "原不动产权属证书和土地房屋发生转移的证明材料"⟩
theorem rule_093e81c0475a_49 (e : Evidence) :
    review check_093e81c0475a_49 e = .missing ↔ gap check_093e81c0475a_49 e :=
  gap_iff check_093e81c0475a_49 e
example : tests check_093e81c0475a_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十条（节选）　申请已抵押的土地房屋转移登记，应当提交原不动产权属证书、土地房屋转移的相应材料。
报告报送要求
-/
def check_093e81c0475a_50 : Rule := ⟨"申请已抵押的土地房屋转移登记，", none, "", none, .report, "提交", "原不动产权属证书、土地房屋转移的相应材料"⟩
theorem rule_093e81c0475a_50 (e : Evidence) :
    review check_093e81c0475a_50 e = .missing ↔ gap check_093e81c0475a_50 e :=
  gap_iff check_093e81c0475a_50 e
example : tests check_093e81c0475a_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十一条（节选）　申请地役权转移登记，应当提交原不动产权属证书和需役地土地使用权转移的证明材料。
报告报送要求
-/
def check_093e81c0475a_51 : Rule := ⟨"申请地役权转移登记，", none, "", none, .report, "提交", "原不动产权属证书和需役地土地使用权转移的证明材料"⟩
theorem rule_093e81c0475a_51 (e : Evidence) :
    review check_093e81c0475a_51 e = .missing ↔ gap check_093e81c0475a_51 e :=
  gap_iff check_093e81c0475a_51 e
example : tests check_093e81c0475a_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十四条（节选）　申请在建工程抵押权转移登记，应当提交原在建工程抵押权登记证明和在建工程抵押权发生转移的证明材料。
报告报送要求
-/
def check_093e81c0475a_54 : Rule := ⟨"申请在建工程抵押权转移登记，", none, "", none, .report, "提交", "原在建工程抵押权登记证明和在建工程抵押权发生转移的证明材料"⟩
theorem rule_093e81c0475a_54 (e : Evidence) :
    review check_093e81c0475a_54 e = .missing ↔ gap check_093e81c0475a_54 e :=
  gap_iff check_093e81c0475a_54 e
example : tests check_093e81c0475a_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十七条（节选）　申请土地房屋变更登记，应当提交原不动产权属证书和发生变更事实的证明材料。
报告报送要求
-/
def check_093e81c0475a_57 : Rule := ⟨"申请土地房屋变更登记，", none, "", none, .report, "提交", "原不动产权属证书和发生变更事实的证明材料"⟩
theorem rule_093e81c0475a_57 (e : Evidence) :
    review check_093e81c0475a_57 e = .missing ↔ gap check_093e81c0475a_57 e :=
  gap_iff check_093e81c0475a_57 e
example : tests check_093e81c0475a_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十二条（节选）　申请预购商品房抵押权预告登记，应当提交主债权合同、抵押合同和当事人关于预告登记的约定。
报告报送要求
-/
def check_093e81c0475a_62 : Rule := ⟨"申请预购商品房抵押权预告登记，", none, "", none, .report, "提交", "主债权合同、抵押合同和当事人关于预告登记的约定"⟩
theorem rule_093e81c0475a_62 (e : Evidence) :
    review check_093e81c0475a_62 e = .missing ↔ gap check_093e81c0475a_62 e :=
  gap_iff check_093e81c0475a_62 e
example : tests check_093e81c0475a_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第六十七条（节选）　异议登记申请书应当载明异议的事实和理由。
登记备案要求
-/
def check_093e81c0475a_67 : Rule := ⟨"异议登记申请书", none, "", none, .register, "载明", "异议的事实和理由"⟩
theorem rule_093e81c0475a_67 (e : Evidence) :
    review check_093e81c0475a_67 e = .missing ↔ gap check_093e81c0475a_67 e :=
  gap_iff check_093e81c0475a_67 e
example : tests check_093e81c0475a_67 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_01c5111672d9_5 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_01c5111672d9_5 (e : Evidence) :
    review check_01c5111672d9_5 e = .missing ↔ gap check_01c5111672d9_5 e :=
  gap_iff check_01c5111672d9_5 e
example : tests check_01c5111672d9_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十条（节选）　从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位应当将扬尘污染防治实施方案在开工前报负有扬尘污染防治监督管理职责的部门备案。
登记备案要求
-/
def check_01c5111672d9_50 : Rule := ⟨"从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位", none, "将扬尘污染防治实施方案在开工前报负有扬尘污染防治监督管理职责的部门", none, .register, "备案", ""⟩
theorem rule_01c5111672d9_50 (e : Evidence) :
    review check_01c5111672d9_50 e = .missing ↔ gap check_01c5111672d9_50 e :=
  gap_iff check_01c5111672d9_50 e
example : tests check_01c5111672d9_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二十二条（节选）　天然气经营许可证上应当载明企业名称、注册登记地址、法定代表人、经营类别、经营区域（站）、供应方式、许可证编号及有效期限等内容。
登记备案要求
-/
def check_bb459f0b56b4_22 : Rule := ⟨"天然气经营许可证上", none, "", none, .register, "载明", "企业名称、注册登记地址、法定代表人、经营类别、经营区域（站）、供应方式、许可证编号及有效期限等内容"⟩
theorem rule_bb459f0b56b4_22 (e : Evidence) :
    review check_bb459f0b56b4_22 e = .missing ↔ gap check_bb459f0b56b4_22 e :=
  gap_iff check_bb459f0b56b4_22 e
example : tests check_bb459f0b56b4_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十一条（节选）　代表联系群众平台的地点、开放时间、代表名单等信息应当向社会公开。
公示公开要求
-/
def check_a75e051f3c19_31 : Rule := ⟨"代表联系群众平台的地点、开放时间、代表名单等信息", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_a75e051f3c19_31 (e : Evidence) :
    review check_a75e051f3c19_31 e = .missing ↔ gap check_a75e051f3c19_31 e :=
  gap_iff check_a75e051f3c19_31 e
example : tests check_a75e051f3c19_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第二十九条（节选）　选民名单应当在选举日的二十日以前公布，
公示公开要求
-/
def check_2a1150c521ab_29 : Rule := ⟨"选民名单", none, "在选举日的二十日以前", none, .publish, "公布", ""⟩
theorem rule_2a1150c521ab_29 (e : Evidence) :
    review check_2a1150c521ab_29 e = .missing ↔ gap check_2a1150c521ab_29 e :=
  gap_iff check_2a1150c521ab_29 e
example : tests check_2a1150c521ab_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十五条（节选）　正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
公示公开要求
-/
def check_2a1150c521ab_35 : Rule := ⟨"正式代表候选人名单及代表候选人的基本情况", none, "在选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_2a1150c521ab_35 (e : Evidence) :
    review check_2a1150c521ab_35 e = .missing ↔ gap check_2a1150c521ab_35 e :=
  gap_iff check_2a1150c521ab_35 e
example : tests check_2a1150c521ab_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七条（节选）　人大常委会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_5da8a2c44507_7 : Rule := ⟨"人大常委会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_5da8a2c44507_7 (e : Evidence) :
    review check_5da8a2c44507_7 e = .missing ↔ gap check_5da8a2c44507_7 e :=
  gap_iff check_5da8a2c44507_7 e
example : tests check_5da8a2c44507_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十六条（节选）　调查结果应当向主任会议报告，
报告报送要求
-/
def check_5da8a2c44507_36 : Rule := ⟨"调查结果", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_5da8a2c44507_36 (e : Evidence) :
    review check_5da8a2c44507_36 e = .missing ↔ gap check_5da8a2c44507_36 e :=
  gap_iff check_5da8a2c44507_36 e
example : tests check_5da8a2c44507_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十条（节选）　受害的公民死亡，其继承人、其他有抚养关系的亲属以及死者生前扶养的未成年人和无劳动能力的人提出赔偿申请的，赔偿义务机关应当告知申请人通知同一顺序的继承人和其他有抚养、扶养关系的人一并提出。
通知告知要求
-/
def check_c9128369c006_10 : Rule := ⟨"受害的公民死亡，其继承人、其他有抚养关系的亲属以及死者生前扶养的未成年人和无劳动能力的人提出赔偿申请的，赔偿义务机关", none, "", none, .notify, "告知", "申请人通知同一顺序的继承人和其他有抚养、扶养关系的人一并提出"⟩
theorem rule_c9128369c006_10 (e : Evidence) :
    review check_c9128369c006_10 e = .missing ↔ gap check_c9128369c006_10 e :=
  gap_iff check_c9128369c006_10 e
example : tests check_c9128369c006_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十三条（节选）　区县（自治县）人民政府批准的水土保持总体规划，应当报市水行政主管部门备案。
登记备案要求
-/
def check_8216a44c56b8_13 : Rule := ⟨"区县（自治县）人民政府批准的水土保持总体规划，", none, "报市水行政主管部门", none, .register, "备案", ""⟩
theorem rule_8216a44c56b8_13 (e : Evidence) :
    review check_8216a44c56b8_13 e = .missing ↔ gap check_8216a44c56b8_13 e :=
  gap_iff check_8216a44c56b8_13 e
example : tests check_8216a44c56b8_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十五条（节选）　申请挖掘城市道路设施，应当提交申请书、施工方案和拟施工范围示意图；
报告报送要求
-/
def check_c13323a40263_25 : Rule := ⟨"申请挖掘城市道路设施，", none, "", none, .report, "提交", "申请书、施工方案和拟施工范围示意图"⟩
theorem rule_c13323a40263_25 (e : Evidence) :
    review check_c13323a40263_25 e = .missing ↔ gap check_c13323a40263_25 e :=
  gap_iff check_c13323a40263_25 e
example : tests check_c13323a40263_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三十五条（节选）　经检测评估判定为危桥的，市政设施维护管理单位应当向社会公告，
公示公开要求
-/
def check_c13323a40263_35 : Rule := ⟨"经检测评估判定为危桥的，市政设施维护管理单位", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_c13323a40263_35 (e : Evidence) :
    review check_c13323a40263_35 e = .missing ↔ gap check_c13323a40263_35 e :=
  gap_iff check_c13323a40263_35 e
example : tests check_c13323a40263_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第九条（节选）　区县（自治县）督学应当报市教育督导机构备案。
登记备案要求
-/
def check_c2f43f6bf354_9 : Rule := ⟨"区县（自治县）督学", none, "报市教育督导机构", none, .register, "备案", ""⟩
theorem rule_c2f43f6bf354_9 (e : Evidence) :
    review check_c2f43f6bf354_9 e = .missing ↔ gap check_c2f43f6bf354_9 e :=
  gap_iff check_c2f43f6bf354_9 e
example : tests check_c2f43f6bf354_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第二十三条（节选）　督导通知应当载明督导小组的基本情况、督导事项等内容。
登记备案要求
-/
def check_c2f43f6bf354_23 : Rule := ⟨"督导通知", none, "", none, .register, "载明", "督导小组的基本情况、督导事项等内容"⟩
theorem rule_c2f43f6bf354_23 (e : Evidence) :
    review check_c2f43f6bf354_23 e = .missing ↔ gap check_c2f43f6bf354_23 e :=
  gap_iff check_c2f43f6bf354_23 e
example : tests check_c2f43f6bf354_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第三十五条（节选）　市、区县（自治县）人民政府应当向本级人民代表大会常务委员会报告教育督导工作中发现的重大问题及其整改情况。
报告报送要求
-/
def check_c2f43f6bf354_35 : Rule := ⟨"市、区县（自治县）人民政府", none, "向本级人民代表大会常务委员会", none, .report, "报告", "教育督导工作中发现的重大问题及其整改情况"⟩
theorem rule_c2f43f6bf354_35 (e : Evidence) :
    review check_c2f43f6bf354_35 e = .missing ↔ gap check_c2f43f6bf354_35 e :=
  gap_iff check_c2f43f6bf354_35 e
example : tests check_c2f43f6bf354_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十六条（节选）　个人所有的林木及附着物补偿费应当交付本人；
文件送达要求
-/
def check_2e959ad86fb5_26 : Rule := ⟨"个人所有的林木及附着物补偿费", none, "", none, .deliver, "交付", "本人"⟩
theorem rule_2e959ad86fb5_26 (e : Evidence) :
    review check_2e959ad86fb5_26 e = .missing ↔ gap check_2e959ad86fb5_26 e :=
  gap_iff check_2e959ad86fb5_26 e
example : tests check_2e959ad86fb5_26 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十二条（节选）　市标准化行政主管部门应当将地方标准文本通过标准信息公共服务平台免费向社会统一公开。
公示公开要求
-/
def check_3439c55e06f6_22 : Rule := ⟨"市标准化行政主管部门", none, "将地方标准文本通过标准信息公共服务平台免费向社会统一", none, .publish, "公开", ""⟩
theorem rule_3439c55e06f6_22 (e : Evidence) :
    review check_3439c55e06f6_22 e = .missing ↔ gap check_3439c55e06f6_22 e :=
  gap_iff check_3439c55e06f6_22 e
example : tests check_3439c55e06f6_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十三条（节选）　地方国家档案馆和机关、群团组织、国有企业事业单位应当向同级档案主管部门报送本单位年度档案工作情况。
报告报送要求
-/
def check_c2fc4ef72123_43 : Rule := ⟨"地方国家档案馆和机关、群团组织、国有企业事业单位", none, "向同级档案主管部门", none, .report, "报送", "本单位年度档案工作情况"⟩
theorem rule_c2fc4ef72123_43 (e : Evidence) :
    review check_c2fc4ef72123_43 e = .missing ↔ gap check_c2fc4ef72123_43 e :=
  gap_iff check_c2fc4ef72123_43 e
example : tests check_c2fc4ef72123_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十九条（节选）　遇有紧急情况，需要在其他水域停泊的，应当向海事管理机构报告。
报告报送要求
-/
def check_9ab1719119f5_19 : Rule := ⟨"遇有紧急情况，需要在其他水域停泊的，", none, "向海事管理机构", none, .report, "报告", ""⟩
theorem rule_9ab1719119f5_19 (e : Evidence) :
    review check_9ab1719119f5_19 e = .missing ↔ gap check_9ab1719119f5_19 e :=
  gap_iff check_9ab1719119f5_19 e
example : tests check_9ab1719119f5_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第二十条（节选）　船舶、浮动设施进行明火作业，应当在作业前二十四小时报海事管理机构备案。
登记备案要求
-/
def check_9ab1719119f5_20 : Rule := ⟨"船舶、浮动设施进行明火作业，", none, "在作业前二十四小时报海事管理机构", none, .register, "备案", ""⟩
theorem rule_9ab1719119f5_20 (e : Evidence) :
    review check_9ab1719119f5_20 e = .missing ↔ gap check_9ab1719119f5_20 e :=
  gap_iff check_9ab1719119f5_20 e
example : tests check_9ab1719119f5_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十四条（节选）　市、区县（自治县）水行政主管部门应当公布获得批准的取水口布局情况，
公示公开要求
-/
def check_53a67d8c3adb_14 : Rule := ⟨"市、区县（自治县）水行政主管部门", none, "", none, .publish, "公布", "获得批准的取水口布局情况"⟩
theorem rule_53a67d8c3adb_14 (e : Evidence) :
    review check_53a67d8c3adb_14 e = .missing ↔ gap check_53a67d8c3adb_14 e :=
  gap_iff check_53a67d8c3adb_14 e
example : tests check_53a67d8c3adb_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十二条（节选）　水力发电工程，应当向取水审批机关报送其下一年度发电计划。
报告报送要求
-/
def check_53a67d8c3adb_32 : Rule := ⟨"水力发电工程，", none, "向取水审批机关", none, .report, "报送", "其下一年度发电计划"⟩
theorem rule_53a67d8c3adb_32 (e : Evidence) :
    review check_53a67d8c3adb_32 e = .missing ↔ gap check_53a67d8c3adb_32 e :=
  gap_iff check_53a67d8c3adb_32 e
example : tests check_53a67d8c3adb_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十九条（节选）　注册地不在本市的电梯维护保养单位在本市从事电梯维护保养活动，应当向市特种设备安全监督管理部门备案。
登记备案要求
-/
def check_27101f8a98b3_39 : Rule := ⟨"注册地不在本市的电梯维护保养单位在本市从事电梯维护保养活动，", none, "向市特种设备安全监督管理部门", none, .register, "备案", ""⟩
theorem rule_27101f8a98b3_39 (e : Evidence) :
    review check_27101f8a98b3_39 e = .missing ↔ gap check_27101f8a98b3_39 e :=
  gap_iff check_27101f8a98b3_39 e
example : tests check_27101f8a98b3_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十五条（节选）　人力资源和社会保障部门应当主动公开社会保障卡的申领条件、办理网点、服务流程、办理时限等事项，
公示公开要求
-/
def check_c0ee4c4494de_15 : Rule := ⟨"人力资源和社会保障部门", some "主动", "", none, .publish, "公开", "社会保障卡的申领条件、办理网点、服务流程、办理时限等事项"⟩
theorem rule_c0ee4c4494de_15 (e : Evidence) :
    review check_c0ee4c4494de_15 e = .missing ↔ gap check_c0ee4c4494de_15 e :=
  gap_iff check_c0ee4c4494de_15 e
example : tests check_c0ee4c4494de_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十七条（节选）　有关收取行政事业性费用的规范性文件及附件应当公开发布。
公示公开要求
-/
def check_e2af3ded93f5_17 : Rule := ⟨"有关收取行政事业性费用的规范性文件及附件", none, "", none, .publish, "公开", "发布"⟩
theorem rule_e2af3ded93f5_17 (e : Evidence) :
    review check_e2af3ded93f5_17 e = .missing ↔ gap check_e2af3ded93f5_17 e :=
  gap_iff check_e2af3ded93f5_17 e
example : tests check_e2af3ded93f5_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十六条（节选）　科普设施管理单位应当将服务项目、开放时间等有关规定在科普场所显著位置予以公告。
公示公开要求
-/
def check_2d5068a3b091_26 : Rule := ⟨"科普设施管理单位", none, "将服务项目、开放时间等有关规定在科普场所显著位置", some "予以", .publish, "公告", ""⟩
theorem rule_2d5068a3b091_26 (e : Evidence) :
    review check_2d5068a3b091_26 e = .missing ↔ gap check_2d5068a3b091_26 e :=
  gap_iff check_2d5068a3b091_26 e
example : tests check_2d5068a3b091_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第九条（节选）　行政执法机构应当将每年执行行政执法责任制的情况在同年十二月向本级人民政府法制工作机构和本系统上一级行政主管部门报告。
报告报送要求
-/
def check_aef139b56dc8_9 : Rule := ⟨"行政执法机构", none, "将每年执行行政执法责任制的情况在同年十二月向本级人民政府法制工作机构和本系统上一级行政主管部门", none, .report, "报告", ""⟩
theorem rule_aef139b56dc8_9 (e : Evidence) :
    review check_aef139b56dc8_9 e = .missing ↔ gap check_aef139b56dc8_9 e :=
  gap_iff check_aef139b56dc8_9 e
example : tests check_aef139b56dc8_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十四条（节选）　道路旅客运输站的服务收费项目、收费标准及批准文件应当在经营场所公示。
公示公开要求
-/
def check_054a00526d21_34 : Rule := ⟨"道路旅客运输站的服务收费项目、收费标准及批准文件", none, "在经营场所", none, .publish, "公示", ""⟩
theorem rule_054a00526d21_34 (e : Evidence) :
    review check_054a00526d21_34 e = .missing ↔ gap check_054a00526d21_34 e :=
  gap_iff check_054a00526d21_34 e
example : tests check_054a00526d21_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十四条（节选）　值班电话号码应当向社会公开。
公示公开要求
-/
def check_fc6ab9ce9327_24 : Rule := ⟨"值班电话号码", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_fc6ab9ce9327_24 (e : Evidence) :
    review check_fc6ab9ce9327_24 e = .missing ↔ gap check_fc6ab9ce9327_24 e :=
  gap_iff check_fc6ab9ce9327_24 e
example : tests check_fc6ab9ce9327_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十三条（节选）　建设单位应当将建设情况报市地震工作主管部门备案，
登记备案要求
-/
def check_552d0ab6a9d8_13 : Rule := ⟨"建设单位", none, "将建设情况报市地震工作主管部门", none, .register, "备案", ""⟩
theorem rule_552d0ab6a9d8_13 (e : Evidence) :
    review check_552d0ab6a9d8_13 e = .missing ↔ gap check_552d0ab6a9d8_13 e :=
  gap_iff check_552d0ab6a9d8_13 e
example : tests check_552d0ab6a9d8_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第二十四条（节选）　集体合同草案应当载明协商的内容，
登记备案要求
-/
def check_eb6d09f35f2d_24 : Rule := ⟨"集体合同草案", none, "", none, .register, "载明", "协商的内容"⟩
theorem rule_eb6d09f35f2d_24 (e : Evidence) :
    review check_eb6d09f35f2d_24 e = .missing ↔ gap check_eb6d09f35f2d_24 e :=
  gap_iff check_eb6d09f35f2d_24 e
example : tests check_eb6d09f35f2d_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第十条（节选）　区县（自治县）非物质文化遗产代表性项目名录应当报市人民政府文化主管部门备案。
登记备案要求
-/
def check_004e049e1fa0_10 : Rule := ⟨"区县（自治县）非物质文化遗产代表性项目名录", none, "报市人民政府文化主管部门", none, .register, "备案", ""⟩
theorem rule_004e049e1fa0_10 (e : Evidence) :
    review check_004e049e1fa0_10 e = .missing ↔ gap check_004e049e1fa0_10 e :=
  gap_iff check_004e049e1fa0_10 e
example : tests check_004e049e1fa0_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十四条（节选）　经本级人大常委会主任会议同意，评估结果报告交由本级政府及其相关部门研究处理，处理结果应当在规定时间内向本级人大常委会主任会议报告。
报告报送要求
-/
def check_cba3fcc5f6a4_24 : Rule := ⟨"经本级人大常委会主任会议同意，评估结果报告交由本级政府及其相关部门研究处理，处理结果", none, "在规定时间内向本级人大常委会主任会议", none, .report, "报告", ""⟩
theorem rule_cba3fcc5f6a4_24 (e : Evidence) :
    review check_cba3fcc5f6a4_24 e = .missing ↔ gap check_cba3fcc5f6a4_24 e :=
  gap_iff check_cba3fcc5f6a4_24 e
example : tests check_cba3fcc5f6a4_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十六条（节选）　政府审计部门应当将预算执行和其他财政收支审计发现的重要情况和重大问题及时向本级人大财经委、人大常委会预算工委通报。
通知告知要求
-/
def check_cba3fcc5f6a4_26 : Rule := ⟨"政府审计部门", none, "将预算执行和其他财政收支审计发现的重要情况和重大问题及时向本级人大财经委、人大常委会预算工委", none, .notify, "通报", ""⟩
theorem rule_cba3fcc5f6a4_26 (e : Evidence) :
    review check_cba3fcc5f6a4_26 e = .missing ↔ gap check_cba3fcc5f6a4_26 e :=
  gap_iff check_cba3fcc5f6a4_26 e
example : tests check_cba3fcc5f6a4_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
