import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第二十五条（节选）　当事人请求调解专利纠纷，应当提交请求书以及相关证据和证明材料。
报告报送要求
-/
def check_511dfeb2afa4_25 : Rule := ⟨"当事人请求调解专利纠纷，", none, "", none, .report, "提交", "请求书以及相关证据和证明材料"⟩
theorem rule_511dfeb2afa4_25 (e : Evidence) :
    review check_511dfeb2afa4_25 e = .missing ↔ gap check_511dfeb2afa4_25 e :=
  gap_iff check_511dfeb2afa4_25 e
example : tests check_511dfeb2afa4_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第十四条（节选）　招聘人员简章应当载明用人单位基本情况、招聘人数、职业工种、岗位要求、录用条件、劳动报酬、社会保险、福利待遇、劳动保护等内容。
登记备案要求
-/
def check_114b03176ccc_14 : Rule := ⟨"招聘人员简章", none, "", none, .register, "载明", "用人单位基本情况、招聘人数、职业工种、岗位要求、录用条件、劳动报酬、社会保险、福利待遇、劳动保护等内容"⟩
theorem rule_114b03176ccc_14 (e : Evidence) :
    review check_114b03176ccc_14 e = .missing ↔ gap check_114b03176ccc_14 e :=
  gap_iff check_114b03176ccc_14 e
example : tests check_114b03176ccc_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十一条（节选）　公布地方性法规的公告应当载明该法规的制定机关、批准机关，
登记备案要求
-/
def check_3cb1c0258161_51 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该法规的制定机关、批准机关"⟩
theorem rule_3cb1c0258161_51 (e : Evidence) :
    review check_3cb1c0258161_51 e = .missing ↔ gap check_3cb1c0258161_51 e :=
  gap_iff check_3cb1c0258161_51 e
example : tests check_3cb1c0258161_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十一条（节选）　讨论情况和意见应当向主席团报告；
报告报送要求
-/
def check_d46332588422_21 : Rule := ⟨"讨论情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_d46332588422_21 (e : Evidence) :
    review check_d46332588422_21 e = .missing ↔ gap check_d46332588422_21 e :=
  gap_iff check_d46332588422_21 e
example : tests check_d46332588422_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十八条（节选）　罢免本市出席自治区人民代表大会代表的决议应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_d46332588422_58 : Rule := ⟨"罢免本市出席自治区人民代表大会代表的决议", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_d46332588422_58 (e : Evidence) :
    review check_d46332588422_58 e = .missing ↔ gap check_d46332588422_58 e :=
  gap_iff check_d46332588422_58 e
example : tests check_d46332588422_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十八条（节选）　有关机关和组织应当将办理情况向市人民代表大会常务委员会报告，
报告报送要求
-/
def check_d46332588422_68 : Rule := ⟨"有关机关和组织", none, "将办理情况向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_d46332588422_68 (e : Evidence) :
    review check_d46332588422_68 e = .missing ↔ gap check_d46332588422_68 e :=
  gap_iff check_d46332588422_68 e
example : tests check_d46332588422_68 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十四条（节选）　建设单位应当在开工的十五日前向供水主管部门报告。
报告报送要求
-/
def check_dd076b7da067_24 : Rule := ⟨"建设单位", none, "在开工的十五日前向供水主管部门", none, .report, "报告", ""⟩
theorem rule_dd076b7da067_24 (e : Evidence) :
    review check_dd076b7da067_24 e = .missing ↔ gap check_dd076b7da067_24 e :=
  gap_iff check_dd076b7da067_24 e
example : tests check_dd076b7da067_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第十八条（节选）　供热单位供热开始前充水试压，在试压七十二小时前应当通知热用户。
通知告知要求
-/
def check_62d4cfe243e5_18 : Rule := ⟨"供热单位供热开始前充水试压，在试压七十二小时前", none, "", none, .notify, "通知", "热用户"⟩
theorem rule_62d4cfe243e5_18 (e : Evidence) :
    review check_62d4cfe243e5_18 e = .missing ↔ gap check_62d4cfe243e5_18 e :=
  gap_iff check_62d4cfe243e5_18 e
example : tests check_62d4cfe243e5_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十三条（节选）　法律、法规对建设项目在环境保护、地质灾害、消防、抗震、防雷、防洪等有明确要求的，建设单位在申请办理建设用地规划许可证时，应当向城乡规划主管部门提交政府有关主管部门的书面审查意见；
报告报送要求
-/
def check_4bcc27febdad_43 : Rule := ⟨"法律、法规对建设项目在环境保护、地质灾害、消防、抗震、防雷、防洪等有明确要求的，建设单位在申请办理建设用地规划许可证时，", none, "向城乡规划主管部门", none, .report, "提交", "政府有关主管部门的书面审查意见"⟩
theorem rule_4bcc27febdad_43 (e : Evidence) :
    review check_4bcc27febdad_43 e = .missing ↔ gap check_4bcc27febdad_43 e :=
  gap_iff check_4bcc27febdad_43 e
example : tests check_4bcc27febdad_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十一条（节选）　市、旗县区人民政府城乡规划主管部门和城市管理部门应当将监督检查情况和处理结果依法公开，
公示公开要求
-/
def check_4bcc27febdad_71 : Rule := ⟨"市、旗县区人民政府城乡规划主管部门和城市管理部门", none, "将监督检查情况和处理结果", some "依法", .publish, "公开", ""⟩
theorem rule_4bcc27febdad_71 (e : Evidence) :
    review check_4bcc27febdad_71 e = .missing ↔ gap check_4bcc27febdad_71 e :=
  gap_iff check_4bcc27febdad_71 e
example : tests check_4bcc27febdad_71 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第二十三条（节选）　房地产开发企业进行商品房预售，应当向市房产行政主管部门申请办理预售登记，
登记备案要求
-/
def check_8b7e46a3ca14_23 : Rule := ⟨"房地产开发企业进行商品房预售，", none, "向市房产行政主管部门申请办理预售", none, .register, "登记", ""⟩
theorem rule_8b7e46a3ca14_23 (e : Evidence) :
    review check_8b7e46a3ca14_23 e = .missing ↔ gap check_8b7e46a3ca14_23 e :=
  gap_iff check_8b7e46a3ca14_23 e
example : tests check_8b7e46a3ca14_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第二十条（节选）　依法调整的城市绿线应当向社会公布。
公示公开要求
-/
def check_fb6ea4ccd338_20 : Rule := ⟨"依法调整的城市绿线", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_fb6ea4ccd338_20 (e : Evidence) :
    review check_fb6ea4ccd338_20 e = .missing ↔ gap check_fb6ea4ccd338_20 e :=
  gap_iff check_fb6ea4ccd338_20 e
example : tests check_fb6ea4ccd338_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第十条（节选）　永久基本农田信息应当记载到土地承包经营权证书上。
登记备案要求
-/
def check_e86f86c458f6_10 : Rule := ⟨"永久基本农田信息", none, "", none, .register, "记载", "到土地承包经营权证书上"⟩
theorem rule_e86f86c458f6_10 (e : Evidence) :
    review check_e86f86c458f6_10 e = .missing ↔ gap check_e86f86c458f6_10 e :=
  gap_iff check_e86f86c458f6_10 e
example : tests check_e86f86c458f6_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十二条（节选）　经批准的规划，应当向社会公布。
公示公开要求
-/
def check_3a11f916d54c_12 : Rule := ⟨"经批准的规划，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_3a11f916d54c_12 (e : Evidence) :
    review check_3a11f916d54c_12 e = .missing ↔ gap check_3a11f916d54c_12 e :=
  gap_iff check_3a11f916d54c_12 e
example : tests check_3a11f916d54c_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
