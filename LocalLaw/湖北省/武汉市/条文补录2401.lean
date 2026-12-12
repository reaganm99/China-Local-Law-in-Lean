import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二十五条（节选）　对跨年度办理的议案，承办单位应当将办理情况向市人民代表大会常务委员会会议和市人民代表大会会议报告。
报告报送要求
-/
def check_17f5b6d06518_25 : Rule := ⟨"对跨年度办理的议案，承办单位", none, "将办理情况向市人民代表大会常务委员会会议和市人民代表大会会议", none, .report, "报告", ""⟩
theorem rule_17f5b6d06518_25 (e : Evidence) :
    review check_17f5b6d06518_25 e = .missing ↔ gap check_17f5b6d06518_25 e :=
  gap_iff check_17f5b6d06518_25 e
example : tests check_17f5b6d06518_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第五十条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行的日期。
登记备案要求
-/
def check_e5f148387d01_50 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、批准机关和通过、批准、施行的日期"⟩
theorem rule_e5f148387d01_50 (e : Evidence) :
    review check_e5f148387d01_50 e = .missing ↔ gap check_e5f148387d01_50 e :=
  gap_iff check_e5f148387d01_50 e
example : tests check_e5f148387d01_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第十一条（节选）　村（居）民委员会、企业事业单位、区域性和行业性组织设立的人民调解委员会，应当自设立之日起十五日内向所在地的乡镇、街道司法所备案；
登记备案要求
-/
def check_48547aa4c076_11 : Rule := ⟨"村（居）民委员会、企业事业单位、区域性和行业性组织设立的人民调解委员会，", none, "自设立之日起十五日内向所在地的乡镇、街道司法所", none, .register, "备案", ""⟩
theorem rule_48547aa4c076_11 (e : Evidence) :
    review check_48547aa4c076_11 e = .missing ↔ gap check_48547aa4c076_11 e :=
  gap_iff check_48547aa4c076_11 e
example : tests check_48547aa4c076_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第二十二条（节选）　具体减免和优惠应当向社会公布。
公示公开要求
-/
def check_5ddc593e2fa8_22 : Rule := ⟨"具体减免和优惠", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_5ddc593e2fa8_22 (e : Evidence) :
    review check_5ddc593e2fa8_22 e = .missing ↔ gap check_5ddc593e2fa8_22 e :=
  gap_iff check_5ddc593e2fa8_22 e
example : tests check_5ddc593e2fa8_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十四条（节选）　对被收容、留检的有主犬只，犬只收容、留检场所应当通知养犬人在五日内携带有效养犬登记证明和养犬人身份证明领回。
通知告知要求
-/
def check_c6901a439bd2_34 : Rule := ⟨"对被收容、留检的有主犬只，犬只收容、留检场所", none, "", none, .notify, "通知", "养犬人在五日内携带有效养犬登记证明和养犬人身份证明领回"⟩
theorem rule_c6901a439bd2_34 (e : Evidence) :
    review check_c6901a439bd2_34 e = .missing ↔ gap check_c6901a439bd2_34 e :=
  gap_iff check_c6901a439bd2_34 e
example : tests check_c6901a439bd2_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十八条（节选）　市、区城乡规划主管部门应当将经依法批准的城乡规划予以公开，
公示公开要求
-/
def check_052e8e0f0cf3_28 : Rule := ⟨"市、区城乡规划主管部门", none, "将经依法批准的城乡规划", some "予以", .publish, "公开", ""⟩
theorem rule_052e8e0f0cf3_28 (e : Evidence) :
    review check_052e8e0f0cf3_28 e = .missing ↔ gap check_052e8e0f0cf3_28 e :=
  gap_iff check_052e8e0f0cf3_28 e
example : tests check_052e8e0f0cf3_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十六条（节选）　政府采购部门应当公开发布采购信息，
公示公开要求
-/
def check_c73a0e131120_16 : Rule := ⟨"政府采购部门", none, "", none, .publish, "公开", "发布采购信息"⟩
theorem rule_c73a0e131120_16 (e : Evidence) :
    review check_c73a0e131120_16 e = .missing ↔ gap check_c73a0e131120_16 e :=
  gap_iff check_c73a0e131120_16 e
example : tests check_c73a0e131120_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十二条（节选）　工会经审会对本级工会及所属单位和下一级工会的审计中发现的重大违法违规、重大资产损失等问题，应当向本级工会委员会和上一级工会经审会报告。
报告报送要求
-/
def check_c6bac84f89d1_32 : Rule := ⟨"工会经审会对本级工会及所属单位和下一级工会的审计中发现的重大违法违规、重大资产损失等问题，", none, "向本级工会委员会和上一级工会经审会", none, .report, "报告", ""⟩
theorem rule_c6bac84f89d1_32 (e : Evidence) :
    review check_c6bac84f89d1_32 e = .missing ↔ gap check_c6bac84f89d1_32 e :=
  gap_iff check_c6bac84f89d1_32 e
example : tests check_c6bac84f89d1_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第八条（节选）　市、区人民政府及其有关部门应当依法公开府澴河流域保护相关信息，
公示公开要求
-/
def check_adeab8e113c9_8 : Rule := ⟨"市、区人民政府及其有关部门", some "依法", "", none, .publish, "公开", "府澴河流域保护相关信息"⟩
theorem rule_adeab8e113c9_8 (e : Evidence) :
    review check_adeab8e113c9_8 e = .missing ↔ gap check_adeab8e113c9_8 e :=
  gap_iff check_adeab8e113c9_8 e
example : tests check_adeab8e113c9_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第二十二条（节选）　建设单位工程竣工验收报告应当注明建筑节能的实施内容和验收情况。
登记备案要求
-/
def check_72b048b017f6_22 : Rule := ⟨"建设单位工程竣工验收报告", none, "", none, .register, "注明", "建筑节能的实施内容和验收情况"⟩
theorem rule_72b048b017f6_22 (e : Evidence) :
    review check_72b048b017f6_22 e = .missing ↔ gap check_72b048b017f6_22 e :=
  gap_iff check_72b048b017f6_22 e
example : tests check_72b048b017f6_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第三十五条（节选）　幼儿园终止托育服务的，还应当向教育行政部门报告。
报告报送要求
-/
def check_a361da0f0272_35 : Rule := ⟨"幼儿园终止托育服务的，还", none, "向教育行政部门", none, .report, "报告", ""⟩
theorem rule_a361da0f0272_35 (e : Evidence) :
    review check_a361da0f0272_35 e = .missing ↔ gap check_a361da0f0272_35 e :=
  gap_iff check_a361da0f0272_35 e
example : tests check_a361da0f0272_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第五条（节选）　市、区人民政府每年应当向同级人民代表大会常务委员会报告政府投资项目审计工作，
报告报送要求
-/
def check_d6ecd238b10b_5 : Rule := ⟨"市、区人民政府每年", none, "向同级人民代表大会常务委员会", none, .report, "报告", "政府投资项目审计工作"⟩
theorem rule_d6ecd238b10b_5 (e : Evidence) :
    review check_d6ecd238b10b_5 e = .missing ↔ gap check_d6ecd238b10b_5 e :=
  gap_iff check_d6ecd238b10b_5 e
example : tests check_d6ecd238b10b_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十五条（节选）　经济困难承诺书应当载明申请人的家庭人口状况、就业状况、家庭财产、家庭人均收入等信息。
登记备案要求
-/
def check_f08b8d734dc0_15 : Rule := ⟨"经济困难承诺书", none, "", none, .register, "载明", "申请人的家庭人口状况、就业状况、家庭财产、家庭人均收入等信息"⟩
theorem rule_f08b8d734dc0_15 (e : Evidence) :
    review check_f08b8d734dc0_15 e = .missing ↔ gap check_f08b8d734dc0_15 e :=
  gap_iff check_f08b8d734dc0_15 e
example : tests check_f08b8d734dc0_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二十四条（节选）　预算工作委员会应当向财政经济委员会会议通报调研分析情况。
通知告知要求
-/
def check_335eeeeaddca_24 : Rule := ⟨"预算工作委员会", none, "向财政经济委员会会议", none, .notify, "通报", "调研分析情况"⟩
theorem rule_335eeeeaddca_24 (e : Evidence) :
    review check_335eeeeaddca_24 e = .missing ↔ gap check_335eeeeaddca_24 e :=
  gap_iff check_335eeeeaddca_24 e
example : tests check_335eeeeaddca_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
