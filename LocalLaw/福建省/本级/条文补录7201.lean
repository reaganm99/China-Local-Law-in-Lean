import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十九条（节选）　片区管理机构建立多部门合作协调、联动执法的工作机制，
制度建设动作核对
-/
def check_8238a70eabf2_49 : Rule :=
  ⟨"片区管理机构", .stated, "", .establish, none, "多部门合作协调、联动执法的工作机制"⟩
theorem rule_8238a70eabf2_49 (e : Evidence) :
    review check_8238a70eabf2_49 e = .matched ↔ confirmed check_8238a70eabf2_49 e :=
  matched_iff check_8238a70eabf2_49 e
example : tests check_8238a70eabf2_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第三十九条（节选）　实验区视同设区的市实行财政单列管理，
制度运行与推行核对
-/
def check_f566009be44a_39 : Rule :=
  ⟨"实验区视同设区的市", .stated, "", .operate, none, "财政单列管理"⟩
theorem rule_f566009be44a_39 (e : Evidence) :
    review check_f566009be44a_39 e = .matched ↔ confirmed check_f566009be44a_39 e :=
  matched_iff check_f566009be44a_39 e
example : tests check_f566009be44a_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第七条（节选）　县级以上地方人民政府建立健全义务教育工作目标责任制和问责制度，
制度建立和完善分项核对
-/
def check_6d460a97e7f6_7 : Rule :=
  ⟨"县级以上地方人民政府", .stated, "", .establish, (some .strengthen), "义务教育工作目标责任制和问责制度"⟩
theorem rule_6d460a97e7f6_7 (e : Evidence) :
    review check_6d460a97e7f6_7 e = .matched ↔ confirmed check_6d460a97e7f6_7 e :=
  matched_iff check_6d460a97e7f6_7 e
example : tests check_6d460a97e7f6_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十四条（节选）　县级人民政府建立政府主导、部门协作、社会参与的工作机制，
制度建设动作核对
-/
def check_6d460a97e7f6_14 : Rule :=
  ⟨"县级人民政府", .stated, "", .establish, none, "政府主导、部门协作、社会参与的工作机制"⟩
theorem rule_6d460a97e7f6_14 (e : Evidence) :
    review check_6d460a97e7f6_14 e = .matched ↔ confirmed check_6d460a97e7f6_14 e :=
  matched_iff check_6d460a97e7f6_14 e
example : tests check_6d460a97e7f6_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十九条（节选）　义务教育教师实行统一的职务制度。
制度运行与推行核对
-/
def check_6d460a97e7f6_29 : Rule :=
  ⟨"义务教育教师", .stated, "", .operate, none, "统一的职务制度"⟩
theorem rule_6d460a97e7f6_29 (e : Evidence) :
    review check_6d460a97e7f6_29 e = .matched ↔ confirmed check_6d460a97e7f6_29 e :=
  matched_iff check_6d460a97e7f6_29 e
example : tests check_6d460a97e7f6_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第八条（节选）　本省建立和完善跨省人工影响天气联防协作机制，
制度建立和完善分项核对
-/
def check_a6343aa00a7a_8 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .improve), "跨省人工影响天气联防协作机制"⟩
theorem rule_a6343aa00a7a_8 (e : Evidence) :
    review check_a6343aa00a7a_8 e = .matched ↔ confirmed check_a6343aa00a7a_8 e :=
  matched_iff check_a6343aa00a7a_8 e
example : tests check_a6343aa00a7a_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二十一条（节选）　行政机关应当建立和完善有关制度，
制度建立和完善分项核对
-/
def check_88be323fca16_21 : Rule :=
  ⟨"行政机关", .duty, "", .establish, (some .improve), "有关制度"⟩
theorem rule_88be323fca16_21 (e : Evidence) :
    review check_88be323fca16_21 e = .matched ↔ confirmed check_88be323fca16_21 e :=
  matched_iff check_88be323fca16_21 e
example : tests check_88be323fca16_21 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十二条（节选）　传统风貌建筑保护实行名录管理。
制度运行与推行核对
-/
def check_541ff0189d65_12 : Rule :=
  ⟨"传统风貌建筑保护", .stated, "", .operate, none, "名录管理"⟩
theorem rule_541ff0189d65_12 (e : Evidence) :
    review check_541ff0189d65_12 e = .matched ↔ confirmed check_541ff0189d65_12 e :=
  matched_iff check_541ff0189d65_12 e
example : tests check_541ff0189d65_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十六条（节选）　本省实行食用农产品承诺达标合格证与一品一码食品安全信息追溯并行制度。
制度运行与推行核对
-/
def check_7638779670e2_26 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "食用农产品承诺达标合格证与一品一码食品安全信息追溯并行制度"⟩
theorem rule_7638779670e2_26 (e : Evidence) :
    review check_7638779670e2_26 e = .matched ↔ confirmed check_7638779670e2_26 e :=
  matched_iff check_7638779670e2_26 e
example : tests check_7638779670e2_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第二十二条（节选）　省、设区的市人民政府生态环境主管部门及其派出机构会同有关部门建立健全企业环境信用评价制度，
制度建立和完善分项核对
-/
def check_451fcd34a361_22 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门及其派出机构会同有关部门", .stated, "", .establish, (some .strengthen), "企业环境信用评价制度"⟩
theorem rule_451fcd34a361_22 (e : Evidence) :
    review check_451fcd34a361_22 e = .matched ↔ confirmed check_451fcd34a361_22 e :=
  matched_iff check_451fcd34a361_22 e
example : tests check_451fcd34a361_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十九条（节选）　省、设区的市人民政府生态环境主管部门会同气象等有关部门建立污染天气监测预警机制，
制度建设动作核对
-/
def check_451fcd34a361_69 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门会同气象等有关部门", .stated, "", .establish, none, "污染天气监测预警机制"⟩
theorem rule_451fcd34a361_69 (e : Evidence) :
    review check_451fcd34a361_69 e = .matched ↔ confirmed check_451fcd34a361_69 e :=
  matched_iff check_451fcd34a361_69 e
example : tests check_451fcd34a361_69 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第六十四条（节选）　生产安全事故的调查处理实行督办制度，
制度运行与推行核对
-/
def check_9fd29a9da5cc_64 : Rule :=
  ⟨"生产安全事故的调查处理", .stated, "", .operate, none, "督办制度"⟩
theorem rule_9fd29a9da5cc_64 (e : Evidence) :
    review check_9fd29a9da5cc_64 e = .matched ↔ confirmed check_9fd29a9da5cc_64 e :=
  matched_iff check_9fd29a9da5cc_64 e
example : tests check_9fd29a9da5cc_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十六条（节选）　县级以上地方人民政府逐步建立城乡规划督察员制度，
制度建设动作核对
-/
def check_8bb9819fece5_56 : Rule :=
  ⟨"县级以上地方人民政府", .stated, "逐步", .establish, none, "城乡规划督察员制度"⟩
theorem rule_8bb9819fece5_56 (e : Evidence) :
    review check_8bb9819fece5_56 e = .matched ↔ confirmed check_8bb9819fece5_56 e :=
  matched_iff check_8bb9819fece5_56 e
example : tests check_8bb9819fece5_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第十一条（节选）　师范院校实行分级管理，
制度运行与推行核对
-/
def check_cff8c7c62e58_11 : Rule :=
  ⟨"师范院校", .stated, "", .operate, none, "分级管理"⟩
theorem rule_cff8c7c62e58_11 (e : Evidence) :
    review check_cff8c7c62e58_11 e = .matched ↔ confirmed check_cff8c7c62e58_11 e :=
  matched_iff check_cff8c7c62e58_11 e
example : tests check_cff8c7c62e58_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四十四条（节选）　平安建设实行领导责任制。
制度运行与推行核对
-/
def check_55dd285e32aa_44 : Rule :=
  ⟨"平安建设", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_55dd285e32aa_44 (e : Evidence) :
    review check_55dd285e32aa_44 e = .matched ↔ confirmed check_55dd285e32aa_44 e :=
  matched_iff check_55dd285e32aa_44 e
example : tests check_55dd285e32aa_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三十五条（节选）　建设工程实行质量保修制度。
制度运行与推行核对
-/
def check_e9cdd2da3691_35 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_e9cdd2da3691_35 (e : Evidence) :
    review check_e9cdd2da3691_35 e = .matched ↔ confirmed check_e9cdd2da3691_35 e :=
  matched_iff check_e9cdd2da3691_35 e
example : tests check_e9cdd2da3691_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十二条（节选）　扫除文盲工作实行行政领导责任制。
制度运行与推行核对
-/
def check_7db38cd1d778_12 : Rule :=
  ⟨"扫除文盲工作", .stated, "", .operate, none, "行政领导责任制"⟩
theorem rule_7db38cd1d778_12 (e : Evidence) :
    review check_7db38cd1d778_12 e = .matched ↔ confirmed check_7db38cd1d778_12 e :=
  matched_iff check_7db38cd1d778_12 e
example : tests check_7db38cd1d778_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第四十三条（节选）　省人民政府统计、发展改革、工业和信息化等部门建立健全民营经济统计监测制度，
制度建立和完善分项核对
-/
def check_7598e0f34fdd_43 : Rule :=
  ⟨"省人民政府统计、发展改革、工业和信息化等部门", .stated, "", .establish, (some .strengthen), "民营经济统计监测制度"⟩
theorem rule_7598e0f34fdd_43 (e : Evidence) :
    review check_7598e0f34fdd_43 e = .matched ↔ confirmed check_7598e0f34fdd_43 e :=
  matched_iff check_7598e0f34fdd_43 e
example : tests check_7598e0f34fdd_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十八条（节选）　测绘成果依法实行汇交制度。
制度运行与推行核对
-/
def check_5ca802163610_28 : Rule :=
  ⟨"测绘成果", .stated, "依法", .operate, none, "汇交制度"⟩
theorem rule_5ca802163610_28 (e : Evidence) :
    review check_5ca802163610_28 e = .matched ↔ confirmed check_5ca802163610_28 e :=
  matched_iff check_5ca802163610_28 e
example : tests check_5ca802163610_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十五条（节选）　海岸工程建设项目实行环境影响评价制度，
制度运行与推行核对
-/
def check_f2574a4b8563_35 : Rule :=
  ⟨"海岸工程建设项目", .stated, "", .operate, none, "环境影响评价制度"⟩
theorem rule_f2574a4b8563_35 (e : Evidence) :
    review check_f2574a4b8563_35 e = .matched ↔ confirmed check_f2574a4b8563_35 e :=
  matched_iff check_f2574a4b8563_35 e
example : tests check_f2574a4b8563_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第八条（节选）　本省建立尊崇消防救援职业荣誉体系，
制度建设动作核对
-/
def check_ef8e53219b83_8 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "尊崇消防救援职业荣誉体系"⟩
theorem rule_ef8e53219b83_8 (e : Evidence) :
    review check_ef8e53219b83_8 e = .matched ↔ confirmed check_ef8e53219b83_8 e :=
  matched_iff check_ef8e53219b83_8 e
example : tests check_ef8e53219b83_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十五条（节选）　县级以上地方人民政府林业主管部门建立湿地保护专家咨询机制，
制度建设动作核对
-/
def check_34bc449f8e32_15 : Rule :=
  ⟨"县级以上地方人民政府林业主管部门", .stated, "", .establish, none, "湿地保护专家咨询机制"⟩
theorem rule_34bc449f8e32_15 (e : Evidence) :
    review check_34bc449f8e32_15 e = .matched ↔ confirmed check_34bc449f8e32_15 e :=
  matched_iff check_34bc449f8e32_15 e
example : tests check_34bc449f8e32_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第九条（节选）　爱国卫生工作实行专业监督和群众监督相结合的社会监督制度。
制度运行与推行核对
-/
def check_25d68d00f837_9 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "专业监督和群众监督相结合的社会监督制度"⟩
theorem rule_25d68d00f837_9 (e : Evidence) :
    review check_25d68d00f837_9 e = .matched ↔ confirmed check_25d68d00f837_9 e :=
  matched_iff check_25d68d00f837_9 e
example : tests check_25d68d00f837_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第二十条（节选）　本省建立健全知识产权行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系，
制度建立和完善分项核对
-/
def check_1a181ee11d8c_20 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "知识产权行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_1a181ee11d8c_20 (e : Evidence) :
    review check_1a181ee11d8c_20 e = .matched ↔ confirmed check_1a181ee11d8c_20 e :=
  matched_iff check_1a181ee11d8c_20 e
example : tests check_1a181ee11d8c_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十九条（节选）　省知识产权管理部门会同有关部门建立知识产权信用分级分类监督管理机制，
制度建设动作核对
-/
def check_1a181ee11d8c_49 : Rule :=
  ⟨"省知识产权管理部门会同有关部门", .stated, "", .establish, none, "知识产权信用分级分类监督管理机制"⟩
theorem rule_1a181ee11d8c_49 (e : Evidence) :
    review check_1a181ee11d8c_49 e = .matched ↔ confirmed check_1a181ee11d8c_49 e :=
  matched_iff check_1a181ee11d8c_49 e
example : tests check_1a181ee11d8c_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第九条（节选）　会同同级有关部门建立能源计量数据的采集、应用管理制度，
制度建设动作核对
-/
def check_d3d7983851b4_9 : Rule :=
  ⟨"会同同级有关部门", .stated, "", .establish, none, "能源计量数据的采集、应用管理制度"⟩
theorem rule_d3d7983851b4_9 (e : Evidence) :
    review check_d3d7983851b4_9 e = .matched ↔ confirmed check_d3d7983851b4_9 e :=
  matched_iff check_d3d7983851b4_9 e
example : tests check_d3d7983851b4_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第十二条（节选）　会同有关部门建立公共机构节能目标责任制，
制度建设动作核对
-/
def check_d3d7983851b4_12 : Rule :=
  ⟨"会同有关部门", .stated, "", .establish, none, "公共机构节能目标责任制"⟩
theorem rule_d3d7983851b4_12 (e : Evidence) :
    review check_d3d7983851b4_12 e = .matched ↔ confirmed check_d3d7983851b4_12 e :=
  matched_iff check_d3d7983851b4_12 e
example : tests check_d3d7983851b4_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四条（节选）　省人民政府建立闽江、九龙江流域协调机制，
制度建设动作核对
-/
def check_c69bb6a47609_4 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "闽江、九龙江流域协调机制"⟩
theorem rule_c69bb6a47609_4 (e : Evidence) :
    review check_c69bb6a47609_4 e = .matched ↔ confirmed check_c69bb6a47609_4 e :=
  matched_iff check_c69bb6a47609_4 e
example : tests check_c69bb6a47609_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十一条（节选）　省人民政府健全完善闽江、九龙江流域生态保护补偿制度，
制度建立和完善分项核对
-/
def check_c69bb6a47609_41 : Rule :=
  ⟨"省人民政府", .stated, "", .strengthen, (some .improve), "闽江、九龙江流域生态保护补偿制度"⟩
theorem rule_c69bb6a47609_41 (e : Evidence) :
    review check_c69bb6a47609_41 e = .matched ↔ confirmed check_c69bb6a47609_41 e :=
  matched_iff check_c69bb6a47609_41 e
example : tests check_c69bb6a47609_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .matched, .notMatched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十条（节选）　本省建立食品安全风险监测和评估制度，
制度建设动作核对
-/
def check_13c31f72871c_10 : Rule :=
  ⟨"本省", .stated, "", .establish, none, "食品安全风险监测和评估制度"⟩
theorem rule_13c31f72871c_10 (e : Evidence) :
    review check_13c31f72871c_10 e = .matched ↔ confirmed check_13c31f72871c_10 e :=
  matched_iff check_13c31f72871c_10 e
example : tests check_13c31f72871c_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
