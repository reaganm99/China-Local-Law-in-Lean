import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十五条（节选）　具体管理办法由省人民政府另行制定。
制定编制主体
-/
def check_498efbd5e64d_25 : Rule := ⟨"具体管理办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_498efbd5e64d_25 (e : Evidence) :
    review check_498efbd5e64d_25 e = .missing ↔ gap check_498efbd5e64d_25 e :=
  gap_iff check_498efbd5e64d_25 e
example : tests check_498efbd5e64d_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二条（节选）　本规定所称万泉河流域（以下简称流域），是指万泉河的干流、支流以及向干流、支流汇水的区域，具体范围由省人民政府水行政主管部门向社会公布。
公告发布主体
-/
def check_d858a1088755_2 : Rule := ⟨"本规定所称万泉河流域（以下简称流域），是指万泉河的干流、支流以及向干流、支流汇水的区域，具体范围", "省人民政府水行政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_d858a1088755_2 (e : Evidence) :
    review check_d858a1088755_2 e = .missing ↔ gap check_d858a1088755_2 e :=
  gap_iff check_d858a1088755_2 e
example : tests check_d858a1088755_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第五条（节选）　具体办法由省人民政府另行规定。
制定编制主体
-/
def check_d858a1088755_5 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_d858a1088755_5 (e : Evidence) :
    review check_d858a1088755_5 e = .missing ↔ gap check_d858a1088755_5 e :=
  gap_iff check_d858a1088755_5 e
example : tests check_d858a1088755_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十二条（节选）　流域内饮用水水源保护区的划定，由流域内市、县、自治县人民政府提出划定方案；
制定编制主体
-/
def check_d858a1088755_22 : Rule := ⟨"流域内饮用水水源保护区的划定，", "流域内市、县、自治县人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_d858a1088755_22 (e : Evidence) :
    review check_d858a1088755_22 e = .missing ↔ gap check_d858a1088755_22 e :=
  gap_iff check_d858a1088755_22 e
example : tests check_d858a1088755_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第三十九条（节选）　本规定具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_d858a1088755_39 : Rule := ⟨"本规定具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_d858a1088755_39 (e : Evidence) :
    review check_d858a1088755_39 e = .missing ↔ gap check_d858a1088755_39 e :=
  gap_iff check_d858a1088755_39 e
example : tests check_d858a1088755_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十七条（节选）　本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，由市、县、自治县综合执法行政机构处理。
办理管理主体
-/
def check_817c99c75cae_27 : Rule := ⟨"本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，", "市、县、自治县综合执法行政机构", .administer, "处理", false, false⟩
theorem rule_817c99c75cae_27 (e : Evidence) :
    review check_817c99c75cae_27 e = .missing ↔ gap check_817c99c75cae_27 e :=
  gap_iff check_817c99c75cae_27 e
example : tests check_817c99c75cae_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十一条（节选）　提请审查、批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。
制定编制主体
-/
def check_03894ebd38e9_21 : Rule := ⟨"提请审查、批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，", "财政经济委员会向常务委员会会议", .prepare, "提出审查结果的报告", false, false⟩
theorem rule_03894ebd38e9_21 (e : Evidence) :
    review check_03894ebd38e9_21 e = .missing ↔ gap check_03894ebd38e9_21 e :=
  gap_iff check_03894ebd38e9_21 e
example : tests check_03894ebd38e9_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第四十三条（节选）　常务委员会通过的地方性法规，由常务委员会发布公告予以公布；
公告发布主体
-/
def check_03894ebd38e9_43 : Rule := ⟨"常务委员会通过的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_03894ebd38e9_43 (e : Evidence) :
    review check_03894ebd38e9_43 e = .missing ↔ gap check_03894ebd38e9_43 e :=
  gap_iff check_03894ebd38e9_43 e
example : tests check_03894ebd38e9_43 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十六条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_0b5ffb63b6d9_16 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_0b5ffb63b6d9_16 (e : Evidence) :
    review check_0b5ffb63b6d9_16 e = .missing ↔ gap check_0b5ffb63b6d9_16 e :=
  gap_iff check_0b5ffb63b6d9_16 e
example : tests check_0b5ffb63b6d9_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第六十二条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_0b5ffb63b6d9_62 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_0b5ffb63b6d9_62 (e : Evidence) :
    review check_0b5ffb63b6d9_62 e = .missing ↔ gap check_0b5ffb63b6d9_62 e :=
  gap_iff check_0b5ffb63b6d9_62 e
example : tests check_0b5ffb63b6d9_62 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第四条（节选）　具体办法由省人民政府另行规定。
制定编制主体
-/
def check_d41770e9370c_4 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_d41770e9370c_4 (e : Evidence) :
    review check_d41770e9370c_4 e = .missing ↔ gap check_d41770e9370c_4 e :=
  gap_iff check_d41770e9370c_4 e
example : tests check_d41770e9370c_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第二十条（节选）　非营利性养老机构的收费，由价格主管部门依法确定适用政府定价和政府指导价；
决定审批主体
-/
def check_0d894aa28dd8_20 : Rule := ⟨"非营利性养老机构的收费，", "价格主管部门", .decide, "确定适用政府定价和政府指导价", true, false⟩
theorem rule_0d894aa28dd8_20 (e : Evidence) :
    review check_0d894aa28dd8_20 e = .missing ↔ gap check_0d894aa28dd8_20 e :=
  gap_iff check_0d894aa28dd8_20 e
example : tests check_0d894aa28dd8_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十五条（节选）　立法规划和立法计划在执行过程中需要作部分调整的，由常委会法制工作机构提出调整意见，
制定编制主体
-/
def check_f96c7ddec92d_15 : Rule := ⟨"立法规划和立法计划在执行过程中需要作部分调整的，", "常委会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_f96c7ddec92d_15 (e : Evidence) :
    review check_f96c7ddec92d_15 e = .missing ↔ gap check_f96c7ddec92d_15 e :=
  gap_iff check_f96c7ddec92d_15 e
example : tests check_f96c7ddec92d_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十三条（节选）　主任会议向省人大常委会提出的地方性法规案，由省人大常委会会议审议。
决定审批主体
-/
def check_f96c7ddec92d_33 : Rule := ⟨"主任会议向省人大常委会提出的地方性法规案，", "省人大常委会会议", .decide, "审议", false, false⟩
theorem rule_f96c7ddec92d_33 (e : Evidence) :
    review check_f96c7ddec92d_33 e = .missing ↔ gap check_f96c7ddec92d_33 e :=
  gap_iff check_f96c7ddec92d_33 e
example : tests check_f96c7ddec92d_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十二条（节选）　省人民代表大会制定的地方性法规由省人民代表大会主席团发布公告予以公布。
公告发布主体
-/
def check_f96c7ddec92d_62 : Rule := ⟨"省人民代表大会制定的地方性法规", "省人民代表大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_f96c7ddec92d_62 (e : Evidence) :
    review check_f96c7ddec92d_62 e = .missing ↔ gap check_f96c7ddec92d_62 e :=
  gap_iff check_f96c7ddec92d_62 e
example : tests check_f96c7ddec92d_62 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第五条（节选）　具体办法由省、市、县、自治县人民政府规定。
制定编制主体
-/
def check_cd9f468901c0_5 : Rule := ⟨"具体办法", "省、市、县、自治县人民政府", .prepare, "规定", false, false⟩
theorem rule_cd9f468901c0_5 (e : Evidence) :
    review check_cd9f468901c0_5 e = .missing ↔ gap check_cd9f468901c0_5 e :=
  gap_iff check_cd9f468901c0_5 e
example : tests check_cd9f468901c0_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十三条（节选）　受赠人未征得捐赠人的许可，擅自改变受赠财产的性质、用途的，由县级以上人民政府有关部门责令改正，
责令改正主体
-/
def check_cd9f468901c0_23 : Rule := ⟨"受赠人未征得捐赠人的许可，擅自改变受赠财产的性质、用途的，", "县级以上人民政府有关部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_cd9f468901c0_23 (e : Evidence) :
    review check_cd9f468901c0_23 e = .missing ↔ gap check_cd9f468901c0_23 e :=
  gap_iff check_cd9f468901c0_23 e
example : tests check_cd9f468901c0_23 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第二十九条（节选）　本规定具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_cd9f468901c0_29 : Rule := ⟨"本规定具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_cd9f468901c0_29 (e : Evidence) :
    review check_cd9f468901c0_29 e = .missing ↔ gap check_cd9f468901c0_29 e :=
  gap_iff check_cd9f468901c0_29 e
example : tests check_cd9f468901c0_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二条（节选）　流域的具体范围由省人民政府水行政主管部门向社会公布。
公告发布主体
-/
def check_85a1932dad39_2 : Rule := ⟨"流域的具体范围", "省人民政府水行政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_85a1932dad39_2 (e : Evidence) :
    review check_85a1932dad39_2 e = .missing ↔ gap check_85a1932dad39_2 e :=
  gap_iff check_85a1932dad39_2 e
example : tests check_85a1932dad39_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第五条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_85a1932dad39_5 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_85a1932dad39_5 (e : Evidence) :
    review check_85a1932dad39_5 e = .missing ↔ gap check_85a1932dad39_5 e :=
  gap_iff check_85a1932dad39_5 e
example : tests check_85a1932dad39_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十七条（节选）　流域内饮用水水源保护区及准保护区的划定，由有关市、县、自治县人民政府提出划定方案，
制定编制主体
-/
def check_85a1932dad39_17 : Rule := ⟨"流域内饮用水水源保护区及准保护区的划定，", "有关市、县、自治县人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_85a1932dad39_17 (e : Evidence) :
    review check_85a1932dad39_17 e = .missing ↔ gap check_85a1932dad39_17 e :=
  gap_iff check_85a1932dad39_17 e
example : tests check_85a1932dad39_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第四十条（节选）　本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，由市、县、自治县综合执法行政机构处理。
办理管理主体
-/
def check_85a1932dad39_40 : Rule := ⟨"本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，", "市、县、自治县综合执法行政机构", .administer, "处理", false, false⟩
theorem rule_85a1932dad39_40 (e : Evidence) :
    review check_85a1932dad39_40 e = .missing ↔ gap check_85a1932dad39_40 e :=
  gap_iff check_85a1932dad39_40 e
example : tests check_85a1932dad39_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第四十一条（节选）　本规定具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_85a1932dad39_41 : Rule := ⟨"本规定具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_85a1932dad39_41 (e : Evidence) :
    review check_85a1932dad39_41 e = .missing ↔ gap check_85a1932dad39_41 e :=
  gap_iff check_85a1932dad39_41 e
example : tests check_85a1932dad39_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十四条（节选）　具体数额由选举委员会确定。
决定审批主体
-/
def check_0c99e12c1a6d_34 : Rule := ⟨"具体数额", "选举委员会", .decide, "确定", false, false⟩
theorem rule_0c99e12c1a6d_34 (e : Evidence) :
    review check_0c99e12c1a6d_34 e = .missing ↔ gap check_0c99e12c1a6d_34 e :=
  gap_iff check_0c99e12c1a6d_34 e
example : tests check_0c99e12c1a6d_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第三十九条（节选）　本规定具体应用的问题由省人民政府负责解释。
办理管理主体
-/
def check_615757c8efba_39 : Rule := ⟨"本规定具体应用的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_615757c8efba_39 (e : Evidence) :
    review check_615757c8efba_39 e = .missing ↔ gap check_615757c8efba_39 e :=
  gap_iff check_615757c8efba_39 e
example : tests check_615757c8efba_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第十六条（节选）　本规定由海南省人大常委会负责解释。
办理管理主体
-/
def check_c556b32112ac_16 : Rule := ⟨"本规定", "海南省人大常委会", .administer, "负责解释", false, false⟩
theorem rule_c556b32112ac_16 (e : Evidence) :
    review check_c556b32112ac_16 e = .missing ↔ gap check_c556b32112ac_16 e :=
  gap_iff check_c556b32112ac_16 e
example : tests check_c556b32112ac_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十条（节选）　具体办法由市、县（区）、自治县人民政府制定。
制定编制主体
-/
def check_062b51c15ee9_50 : Rule := ⟨"具体办法", "市、县（区）、自治县人民政府", .prepare, "制定", false, false⟩
theorem rule_062b51c15ee9_50 (e : Evidence) :
    review check_062b51c15ee9_50 e = .missing ↔ gap check_062b51c15ee9_50 e :=
  gap_iff check_062b51c15ee9_50 e
example : tests check_062b51c15ee9_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十三条（节选）　尚未开工的建设工程用地，由建设单位负责；
办理管理主体
-/
def check_062b51c15ee9_53 : Rule := ⟨"尚未开工的建设工程用地，", "建设单位", .administer, "负责", false, false⟩
theorem rule_062b51c15ee9_53 (e : Evidence) :
    review check_062b51c15ee9_53 e = .missing ↔ gap check_062b51c15ee9_53 e :=
  gap_iff check_062b51c15ee9_53 e
example : tests check_062b51c15ee9_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第九条（节选）　缴费基数的具体标准由省人民政府决定。
决定审批主体
-/
def check_42f4603e0bfc_9 : Rule := ⟨"缴费基数的具体标准", "省人民政府", .decide, "决定", false, false⟩
theorem rule_42f4603e0bfc_9 (e : Evidence) :
    review check_42f4603e0bfc_9 e = .missing ↔ gap check_42f4603e0bfc_9 e :=
  gap_iff check_42f4603e0bfc_9 e
example : tests check_42f4603e0bfc_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十九条（节选）　具体办法由省人民政府另行规定。
制定编制主体
-/
def check_42f4603e0bfc_29 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_42f4603e0bfc_29 (e : Evidence) :
    review check_42f4603e0bfc_29 e = .missing ↔ gap check_42f4603e0bfc_29 e :=
  gap_iff check_42f4603e0bfc_29 e
example : tests check_42f4603e0bfc_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_42f4603e0bfc_54 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_42f4603e0bfc_54 (e : Evidence) :
    review check_42f4603e0bfc_54 e = .missing ↔ gap check_42f4603e0bfc_54 e :=
  gap_iff check_42f4603e0bfc_54 e
example : tests check_42f4603e0bfc_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十四条（节选）　生育医疗费用包括生育的医疗费用、计划生育的医疗费用以及法律、法规规定的其他项目费用，具体范围由省人民政府制定。
制定编制主体
-/
def check_fb8c9920aa3f_14 : Rule := ⟨"生育医疗费用包括生育的医疗费用、计划生育的医疗费用以及法律、法规规定的其他项目费用，具体范围", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_fb8c9920aa3f_14 (e : Evidence) :
    review check_fb8c9920aa3f_14 e = .missing ↔ gap check_fb8c9920aa3f_14 e :=
  gap_iff check_fb8c9920aa3f_14 e
example : tests check_fb8c9920aa3f_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十八条（节选）　本办法具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_ad1ec645f7f7_58 : Rule := ⟨"本办法具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_ad1ec645f7f7_58 (e : Evidence) :
    review check_ad1ec645f7f7_58 e = .missing ↔ gap check_ad1ec645f7f7_58 e :=
  gap_iff check_ad1ec645f7f7_58 e
example : tests check_ad1ec645f7f7_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三十八条（节选）　本办法的具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_78e0ec4873ab_38 : Rule := ⟨"本办法的具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_78e0ec4873ab_38 (e : Evidence) :
    review check_78e0ec4873ab_38 e = .missing ↔ gap check_78e0ec4873ab_38 e :=
  gap_iff check_78e0ec4873ab_38 e
example : tests check_78e0ec4873ab_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第二十七条（节选）　训练所需的装备、器材、经费由组建单位负责；
办理管理主体
-/
def check_a51a2802384c_27 : Rule := ⟨"训练所需的装备、器材、经费", "组建单位", .administer, "负责", false, false⟩
theorem rule_a51a2802384c_27 (e : Evidence) :
    review check_a51a2802384c_27 e = .missing ↔ gap check_a51a2802384c_27 e :=
  gap_iff check_a51a2802384c_27 e
example : tests check_a51a2802384c_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二十六条（节选）　本办法具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_93a2bf78f879_26 : Rule := ⟨"本办法具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_93a2bf78f879_26 (e : Evidence) :
    review check_93a2bf78f879_26 e = .missing ↔ gap check_93a2bf78f879_26 e :=
  gap_iff check_93a2bf78f879_26 e
example : tests check_93a2bf78f879_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第十一条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_557cbf929148_11 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_557cbf929148_11 (e : Evidence) :
    review check_557cbf929148_11 e = .missing ↔ gap check_557cbf929148_11 e :=
  gap_iff check_557cbf929148_11 e
example : tests check_557cbf929148_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十九条（节选）　本办法具体应用的问题由省人民政府负责解释。
办理管理主体
-/
def check_f3c812443516_29 : Rule := ⟨"本办法具体应用的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_f3c812443516_29 (e : Evidence) :
    review check_f3c812443516_29 e = .missing ↔ gap check_f3c812443516_29 e :=
  gap_iff check_f3c812443516_29 e
example : tests check_f3c812443516_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二十七条（节选）　本规定具体应用的问题由省人民政府负责解释。
办理管理主体
-/
def check_682abff5c0bc_27 : Rule := ⟨"本规定具体应用的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_682abff5c0bc_27 (e : Evidence) :
    review check_682abff5c0bc_27 e = .missing ↔ gap check_682abff5c0bc_27 e :=
  gap_iff check_682abff5c0bc_27 e
example : tests check_682abff5c0bc_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第三十九条（节选）　本办法具体应用中的问题，由省人民政府负责解释。
办理管理主体
-/
def check_1a0fea2e80a9_39 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_1a0fea2e80a9_39 (e : Evidence) :
    review check_1a0fea2e80a9_39 e = .missing ↔ gap check_1a0fea2e80a9_39 e :=
  gap_iff check_1a0fea2e80a9_39 e
example : tests check_1a0fea2e80a9_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十九条（节选）　海域使用权审批出让的具体办法，由省人民政府制定。
制定编制主体
-/
def check_8cd26a304bbc_19 : Rule := ⟨"海域使用权审批出让的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8cd26a304bbc_19 (e : Evidence) :
    review check_8cd26a304bbc_19 e = .missing ↔ gap check_8cd26a304bbc_19 e :=
  gap_iff check_8cd26a304bbc_19 e
example : tests check_8cd26a304bbc_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三条（节选）　本办法由各级人民政府负责在本行政区域内组织实施。
办理管理主体
-/
def check_f748abf5ed92_3 : Rule := ⟨"本办法", "各级人民政府", .administer, "负责在本行政区域内组织实施", false, false⟩
theorem rule_f748abf5ed92_3 (e : Evidence) :
    review check_f748abf5ed92_3 e = .missing ↔ gap check_f748abf5ed92_3 e :=
  gap_iff check_f748abf5ed92_3 e
example : tests check_f748abf5ed92_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十九条（节选）　本办法具体应用中的问题，由省人民政府负责解释。
办理管理主体
-/
def check_f748abf5ed92_39 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_f748abf5ed92_39 (e : Evidence) :
    review check_f748abf5ed92_39 e = .missing ↔ gap check_f748abf5ed92_39 e :=
  gap_iff check_f748abf5ed92_39 e
example : tests check_f748abf5ed92_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第六条（节选）　在增殖和保护渔业资源、发展渔业生产、进行渔业科学研究、推广先进技术、执行渔业法律法规方面成绩显著的组织和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_0e1f08581592_6 : Rule := ⟨"在增殖和保护渔业资源、发展渔业生产、进行渔业科学研究、推广先进技术、执行渔业法律法规方面成绩显著的组织和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_0e1f08581592_6 (e : Evidence) :
    review check_0e1f08581592_6 e = .missing ↔ gap check_0e1f08581592_6 e :=
  gap_iff check_0e1f08581592_6 e
example : tests check_0e1f08581592_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十二条（节选）　本省各种捕捞作业的主要网具最小网目尺寸标准，由省人民政府渔业行政主管部门规定。
制定编制主体
-/
def check_0e1f08581592_32 : Rule := ⟨"本省各种捕捞作业的主要网具最小网目尺寸标准，", "省人民政府渔业行政主管部门", .prepare, "规定", false, false⟩
theorem rule_0e1f08581592_32 (e : Evidence) :
    review check_0e1f08581592_32 e = .missing ↔ gap check_0e1f08581592_32 e :=
  gap_iff check_0e1f08581592_32 e
example : tests check_0e1f08581592_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第四十条（节选）　本办法具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_0e1f08581592_40 : Rule := ⟨"本办法具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_0e1f08581592_40 (e : Evidence) :
    review check_0e1f08581592_40 e = .missing ↔ gap check_0e1f08581592_40 e :=
  gap_iff check_0e1f08581592_40 e
example : tests check_0e1f08581592_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十条（节选）　划出的比例由各市、县、自治县人民政府确定。
决定审批主体
-/
def check_467d15cffff0_30 : Rule := ⟨"划出的比例", "各市、县、自治县人民政府", .decide, "确定", false, false⟩
theorem rule_467d15cffff0_30 (e : Evidence) :
    review check_467d15cffff0_30 e = .missing ↔ gap check_467d15cffff0_30 e :=
  gap_iff check_467d15cffff0_30 e
example : tests check_467d15cffff0_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第三十八条（节选）　本办法的具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_467d15cffff0_38 : Rule := ⟨"本办法的具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_467d15cffff0_38 (e : Evidence) :
    review check_467d15cffff0_38 e = .missing ↔ gap check_467d15cffff0_38 e :=
  gap_iff check_467d15cffff0_38 e
example : tests check_467d15cffff0_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第八十三条（节选）　本办法的具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_e83476478a4d_83 : Rule := ⟨"本办法的具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_e83476478a4d_83 (e : Evidence) :
    review check_e83476478a4d_83 e = .missing ↔ gap check_e83476478a4d_83 e :=
  gap_iff check_e83476478a4d_83 e
example : tests check_e83476478a4d_83 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第四条（节选）　宣誓仪式由本级人民代表大会会议主席团组织。
组织实施主体
-/
def check_facf029d0343_4 : Rule := ⟨"宣誓仪式", "本级人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_facf029d0343_4 (e : Evidence) :
    review check_facf029d0343_4 e = .missing ↔ gap check_facf029d0343_4 e :=
  gap_iff check_facf029d0343_4 e
example : tests check_facf029d0343_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第六条（节选）　宣誓仪式由本级人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_facf029d0343_6 : Rule := ⟨"宣誓仪式", "本级人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_facf029d0343_6 (e : Evidence) :
    review check_facf029d0343_6 e = .missing ↔ gap check_facf029d0343_6 e :=
  gap_iff check_facf029d0343_6 e
example : tests check_facf029d0343_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第十条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_facf029d0343_10 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_facf029d0343_10 (e : Evidence) :
    review check_facf029d0343_10 e = .missing ↔ gap check_facf029d0343_10 e :=
  gap_iff check_facf029d0343_10 e
example : tests check_facf029d0343_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十三条（节选）　体格复查由县级以上征兵办公室统一组织进行。
组织实施主体
-/
def check_01ae8465a5f7_23 : Rule := ⟨"体格复查", "县级以上征兵办公室", .organize, "统一组织进行", false, false⟩
theorem rule_01ae8465a5f7_23 (e : Evidence) :
    review check_01ae8465a5f7_23 e = .missing ↔ gap check_01ae8465a5f7_23 e :=
  gap_iff check_01ae8465a5f7_23 e
example : tests check_01ae8465a5f7_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十三条（节选）　对被批准服现役的应征公民，由县级以上征兵办公室办理入伍手续，
办理管理主体
-/
def check_01ae8465a5f7_33 : Rule := ⟨"对被批准服现役的应征公民，", "县级以上征兵办公室", .administer, "办理入伍手续", false, false⟩
theorem rule_01ae8465a5f7_33 (e : Evidence) :
    review check_01ae8465a5f7_33 e = .missing ↔ gap check_01ae8465a5f7_33 e :=
  gap_iff check_01ae8465a5f7_33 e
example : tests check_01ae8465a5f7_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十八条（节选）　新兵到达部队后经体格和政治复查不合格，被部队在规定期限内退回的，由省征兵办公室负责接收。
办理管理主体
-/
def check_01ae8465a5f7_38 : Rule := ⟨"新兵到达部队后经体格和政治复查不合格，被部队在规定期限内退回的，", "省征兵办公室", .administer, "负责接收", false, false⟩
theorem rule_01ae8465a5f7_38 (e : Evidence) :
    review check_01ae8465a5f7_38 e = .missing ↔ gap check_01ae8465a5f7_38 e :=
  gap_iff check_01ae8465a5f7_38 e
example : tests check_01ae8465a5f7_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第三条（节选）　纳入政府非税收入管理的具体项目目录，由省财政部门向社会公布。
公告发布主体
-/
def check_0c926f0b3f59_3 : Rule := ⟨"纳入政府非税收入管理的具体项目目录，", "省财政部门", .publish, "向社会公布", false, false⟩
theorem rule_0c926f0b3f59_3 (e : Evidence) :
    review check_0c926f0b3f59_3 e = .missing ↔ gap check_0c926f0b3f59_3 e :=
  gap_iff check_0c926f0b3f59_3 e
example : tests check_0c926f0b3f59_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省散居少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e2873750
原文节选
第二十三条（节选）　本规定具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_3922394558f4_23 : Rule := ⟨"本规定具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_3922394558f4_23 (e : Evidence) :
    review check_3922394558f4_23 e = .missing ↔ gap check_3922394558f4_23 e :=
  gap_iff check_3922394558f4_23 e
example : tests check_3922394558f4_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第四十九条（节选）　本规定的具体应用问题，由省人民政府负责解释。
办理管理主体
-/
def check_1b2cdf90fd3b_49 : Rule := ⟨"本规定的具体应用问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_1b2cdf90fd3b_49 (e : Evidence) :
    review check_1b2cdf90fd3b_49 e = .missing ↔ gap check_1b2cdf90fd3b_49 e :=
  gap_iff check_1b2cdf90fd3b_49 e
example : tests check_1b2cdf90fd3b_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第十条（节选）　各级选举工作指导机构的具体职责分工，由市、县、自治县、市辖区人民政府确定。
决定审批主体
-/
def check_95be9d924bec_10 : Rule := ⟨"各级选举工作指导机构的具体职责分工，", "市、县、自治县、市辖区人民政府", .decide, "确定", false, false⟩
theorem rule_95be9d924bec_10 (e : Evidence) :
    review check_95be9d924bec_10 e = .missing ↔ gap check_95be9d924bec_10 e :=
  gap_iff check_95be9d924bec_10 e
example : tests check_95be9d924bec_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三十条（节选）　选票无法辨认部分的效力由村民选举委员会认定。
决定审批主体
-/
def check_95be9d924bec_30 : Rule := ⟨"选票无法辨认部分的效力", "村民选举委员会", .decide, "认定", false, false⟩
theorem rule_95be9d924bec_30 (e : Evidence) :
    review check_95be9d924bec_30 e = .missing ↔ gap check_95be9d924bec_30 e :=
  gap_iff check_95be9d924bec_30 e
example : tests check_95be9d924bec_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第四十五条（节选）　本规定具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_112288aac7f6_45 : Rule := ⟨"本规定具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_112288aac7f6_45 (e : Evidence) :
    review check_112288aac7f6_45 e = .missing ↔ gap check_112288aac7f6_45 e :=
  gap_iff check_112288aac7f6_45 e
example : tests check_112288aac7f6_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第二十六条（节选）　本规定具体应用问题由省人民政府负责解释。
办理管理主体
-/
def check_6d3e15d1f6f2_26 : Rule := ⟨"本规定具体应用问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_6d3e15d1f6f2_26 (e : Evidence) :
    review check_6d3e15d1f6f2_26 e = .missing ↔ gap check_6d3e15d1f6f2_26 e :=
  gap_iff check_6d3e15d1f6f2_26 e
example : tests check_6d3e15d1f6f2_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第六条（节选）　其业务范围由同级档案主管部门规定。
制定编制主体
-/
def check_68bc4ca3ed03_6 : Rule := ⟨"其业务范围", "同级档案主管部门", .prepare, "规定", false, false⟩
theorem rule_68bc4ca3ed03_6 (e : Evidence) :
    review check_68bc4ca3ed03_6 e = .missing ↔ gap check_68bc4ca3ed03_6 e :=
  gap_iff check_68bc4ca3ed03_6 e
example : tests check_68bc4ca3ed03_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第二十二条（节选）　本办法具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_68bc4ca3ed03_22 : Rule := ⟨"本办法具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_68bc4ca3ed03_22 (e : Evidence) :
    review check_68bc4ca3ed03_22 e = .missing ↔ gap check_68bc4ca3ed03_22 e :=
  gap_iff check_68bc4ca3ed03_22 e
example : tests check_68bc4ca3ed03_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十七条（节选）　本省重点水污染物控制名录由省人民政府确定并公布。
决定审批主体
-/
def check_92329498e39f_47 : Rule := ⟨"本省重点水污染物控制名录", "省人民政府", .decide, "确定并公布", false, false⟩
theorem rule_92329498e39f_47 (e : Evidence) :
    review check_92329498e39f_47 e = .missing ↔ gap check_92329498e39f_47 e :=
  gap_iff check_92329498e39f_47 e
example : tests check_92329498e39f_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十八条（节选）　本规定具体应用的问题由省人民政府负责解释。
办理管理主体
-/
def check_64607af8c7d6_38 : Rule := ⟨"本规定具体应用的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_64607af8c7d6_38 (e : Evidence) :
    review check_64607af8c7d6_38 e = .missing ↔ gap check_64607af8c7d6_38 e :=
  gap_iff check_64607af8c7d6_38 e
example : tests check_64607af8c7d6_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第三十条（节选）　本规定具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_8e65e8c1b75f_30 : Rule := ⟨"本规定具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_8e65e8c1b75f_30 (e : Evidence) :
    review check_8e65e8c1b75f_30 e = .missing ↔ gap check_8e65e8c1b75f_30 e :=
  gap_iff check_8e65e8c1b75f_30 e
example : tests check_8e65e8c1b75f_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第九条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_0b01b1ab2899_9 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_0b01b1ab2899_9 (e : Evidence) :
    review check_0b01b1ab2899_9 e = .missing ↔ gap check_0b01b1ab2899_9 e :=
  gap_iff check_0b01b1ab2899_9 e
example : tests check_0b01b1ab2899_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文节选
第十条（节选）　申请人就同一事项向两个以上法律援助机构提出申请的，由最先收到申请的法律援助机构受理。
办理管理主体
-/
def check_0b01b1ab2899_10 : Rule := ⟨"申请人就同一事项向两个以上法律援助机构提出申请的，", "最先收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_0b01b1ab2899_10 (e : Evidence) :
    review check_0b01b1ab2899_10 e = .missing ↔ gap check_0b01b1ab2899_10 e :=
  gap_iff check_0b01b1ab2899_10 e
example : tests check_0b01b1ab2899_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第四十一条（节选）　本规定具体应用的问题由省人民政府负责解释。
办理管理主体
-/
def check_cf28889c0d39_41 : Rule := ⟨"本规定具体应用的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_cf28889c0d39_41 (e : Evidence) :
    review check_cf28889c0d39_41 e = .missing ↔ gap check_cf28889c0d39_41 e :=
  gap_iff check_cf28889c0d39_41 e
example : tests check_cf28889c0d39_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第八条（节选）　一般湿地的名录、范围及调整由市、县、自治县人民政府发布，
公告发布主体
-/
def check_5ff4e28f3b90_8 : Rule := ⟨"一般湿地的名录、范围及调整", "市、县、自治县人民政府", .publish, "发布", false, false⟩
theorem rule_5ff4e28f3b90_8 (e : Evidence) :
    review check_5ff4e28f3b90_8 e = .missing ↔ gap check_5ff4e28f3b90_8 e :=
  gap_iff check_5ff4e28f3b90_8 e
example : tests check_5ff4e28f3b90_8 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八十三条（节选）　本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，由市、县、自治县综合执法行政机构处理。
办理管理主体
-/
def check_06c0be1e6aae_83 : Rule := ⟨"本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，", "市、县、自治县综合执法行政机构", .administer, "处理", false, false⟩
theorem rule_06c0be1e6aae_83 (e : Evidence) :
    review check_06c0be1e6aae_83 e = .missing ↔ gap check_06c0be1e6aae_83 e :=
  gap_iff check_06c0be1e6aae_83 e
example : tests check_06c0be1e6aae_83 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第二条（节选）　综合行政执法改革具体范围由省人民政府决定，
决定审批主体
-/
def check_bd65ed9b2f8e_2 : Rule := ⟨"综合行政执法改革具体范围", "省人民政府", .decide, "决定", false, false⟩
theorem rule_bd65ed9b2f8e_2 (e : Evidence) :
    review check_bd65ed9b2f8e_2 e = .missing ↔ gap check_bd65ed9b2f8e_2 e :=
  gap_iff check_bd65ed9b2f8e_2 e
example : tests check_bd65ed9b2f8e_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第四条（节选）　网格化服务管理工作经费由各级人民政府统筹保障，
组织实施主体
-/
def check_60bfad2c2212_4 : Rule := ⟨"网格化服务管理工作经费", "各级人民政府", .organize, "统筹保障", false, false⟩
theorem rule_60bfad2c2212_4 (e : Evidence) :
    review check_60bfad2c2212_4 e = .missing ↔ gap check_60bfad2c2212_4 e :=
  gap_iff check_60bfad2c2212_4 e
example : tests check_60bfad2c2212_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十一条（节选）　省级和市县级自然保护区的范围和界线由省人民政府确定，
决定审批主体
-/
def check_91fccf5c65b4_21 : Rule := ⟨"省级和市县级自然保护区的范围和界线", "省人民政府", .decide, "确定", false, false⟩
theorem rule_91fccf5c65b4_21 (e : Evidence) :
    review check_91fccf5c65b4_21 e = .missing ↔ gap check_91fccf5c65b4_21 e :=
  gap_iff check_91fccf5c65b4_21 e
example : tests check_91fccf5c65b4_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十八条（节选）　计量监督工作由县级以上人民政府计量行政部门组织实施，
组织实施主体
-/
def check_80853f44d315_28 : Rule := ⟨"计量监督工作", "县级以上人民政府计量行政部门", .organize, "组织实施", false, false⟩
theorem rule_80853f44d315_28 (e : Evidence) :
    review check_80853f44d315_28 e = .missing ↔ gap check_80853f44d315_28 e :=
  gap_iff check_80853f44d315_28 e
example : tests check_80853f44d315_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第八条（节选）　铁路线路安全保护区与公路建筑控制区重叠的，由县级以上人民政府组织有关部门依照法律、行政法规的规定协商划定并公告。
组织实施主体
-/
def check_bdadb3aadfc6_8 : Rule := ⟨"铁路线路安全保护区与公路建筑控制区重叠的，", "县级以上人民政府", .organize, "组织有关部门依照法律、行政法规的规定协商划定并公告", false, false⟩
theorem rule_bdadb3aadfc6_8 (e : Evidence) :
    review check_bdadb3aadfc6_8 e = .missing ↔ gap check_bdadb3aadfc6_8 e :=
  gap_iff check_bdadb3aadfc6_8 e
example : tests check_bdadb3aadfc6_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第三十条（节选）　本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，由市、县、自治县综合执法行政机构处理。
办理管理主体
-/
def check_bdadb3aadfc6_30 : Rule := ⟨"本规定规定的违法行为，根据国家和本省规定已实施综合行政执法管理的，", "市、县、自治县综合执法行政机构", .administer, "处理", false, false⟩
theorem rule_bdadb3aadfc6_30 (e : Evidence) :
    review check_bdadb3aadfc6_30 e = .missing ↔ gap check_bdadb3aadfc6_30 e :=
  gap_iff check_bdadb3aadfc6_30 e
example : tests check_bdadb3aadfc6_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十八条（节选）　职工方的协商代表由区域内的工会联合会或行业工会组织选派。
组织实施主体
-/
def check_c4ae13643224_38 : Rule := ⟨"职工方的协商代表", "区域内的工会联合会或行业工会", .organize, "组织选派", false, false⟩
theorem rule_c4ae13643224_38 (e : Evidence) :
    review check_c4ae13643224_38 e = .missing ↔ gap check_c4ae13643224_38 e :=
  gap_iff check_c4ae13643224_38 e
example : tests check_c4ae13643224_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
