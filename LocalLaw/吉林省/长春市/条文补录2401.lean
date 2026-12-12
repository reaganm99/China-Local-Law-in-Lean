import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第五十八条（节选）　乡（镇）人民政府应当向本级人民代表大会报告乡村振兴促进工作情况并接受其监督。
报告报送要求
-/
def check_d99aee4c0f45_58 : Rule := ⟨"乡（镇）人民政府", none, "向本级人民代表大会", none, .report, "报告", "乡村振兴促进工作情况并接受其监督"⟩
theorem rule_d99aee4c0f45_58 (e : Evidence) :
    review check_d99aee4c0f45_58 e = .missing ↔ gap check_d99aee4c0f45_58 e :=
  gap_iff check_d99aee4c0f45_58 e
example : tests check_d99aee4c0f45_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_9873515ea450_30 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_9873515ea450_30 (e : Evidence) :
    review check_9873515ea450_30 e = .missing ↔ gap check_9873515ea450_30 e :=
  gap_iff check_9873515ea450_30 e
example : tests check_9873515ea450_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十五条（节选）　执法检查组应当在检查结束后两个月内向常务委员会提出执法检查报告，
报告报送要求
-/
def check_9873515ea450_35 : Rule := ⟨"执法检查组", none, "在检查结束后两个月内向常务委员会提出执法检查", none, .report, "报告", ""⟩
theorem rule_9873515ea450_35 (e : Evidence) :
    review check_9873515ea450_35 e = .missing ↔ gap check_9873515ea450_35 e :=
  gap_iff check_9873515ea450_35 e
example : tests check_9873515ea450_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十六条（节选）　有关机关应当将研究处理情况向常务委员会书面报告。
报告报送要求
-/
def check_9873515ea450_36 : Rule := ⟨"有关机关", none, "将研究处理情况向常务委员会", some "书面", .report, "报告", ""⟩
theorem rule_9873515ea450_36 (e : Evidence) :
    review check_9873515ea450_36 e = .missing ↔ gap check_9873515ea450_36 e :=
  gap_iff check_9873515ea450_36 e
example : tests check_9873515ea450_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十七条（节选）　会议讨论的情况和意见应当向主席团报告；
报告报送要求
-/
def check_ba56b5dabdff_17 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_ba56b5dabdff_17 (e : Evidence) :
    review check_ba56b5dabdff_17 e = .missing ↔ gap check_ba56b5dabdff_17 e :=
  gap_iff check_ba56b5dabdff_17 e
example : tests check_ba56b5dabdff_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十九条（节选）　市人民代表大会专门委员会，应当向市人民代表大会会议提出书面工作报告。
报告报送要求
-/
def check_ba56b5dabdff_39 : Rule := ⟨"市人民代表大会专门委员会，", none, "向市人民代表大会会议提出书面工作", none, .report, "报告", ""⟩
theorem rule_ba56b5dabdff_39 (e : Evidence) :
    review check_ba56b5dabdff_39 e = .missing ↔ gap check_ba56b5dabdff_39 e :=
  gap_iff check_ba56b5dabdff_39 e
example : tests check_ba56b5dabdff_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十二条（节选）　市人民代表大会常务委员会应当将审议情况向下次市人民代表大会会议报告。
报告报送要求
-/
def check_ba56b5dabdff_42 : Rule := ⟨"市人民代表大会常务委员会", none, "将审议情况向下次市人民代表大会会议", none, .report, "报告", ""⟩
theorem rule_ba56b5dabdff_42 (e : Evidence) :
    review check_ba56b5dabdff_42 e = .missing ↔ gap check_ba56b5dabdff_42 e :=
  gap_iff check_ba56b5dabdff_42 e
example : tests check_ba56b5dabdff_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十四条（节选）　市人民代表大会每年举行会议时，市人民政府应当向会议提出关于本年度全市国民经济和社会发展计划草案及上年度计划执行情况的报告、关于本年度预算草案及上年度预算执行情况的报告，
报告报送要求
-/
def check_ba56b5dabdff_44 : Rule := ⟨"市人民代表大会每年举行会议时，市人民政府", none, "向会议提出关于本年度全市国民经济和社会发展计划草案及上年度计划执行情况的报告、关于本年度预算草案及上年度预算执行情况的", none, .report, "报告", ""⟩
theorem rule_ba56b5dabdff_44 (e : Evidence) :
    review check_ba56b5dabdff_44 e = .missing ↔ gap check_ba56b5dabdff_44 e :=
  gap_iff check_ba56b5dabdff_44 e
example : tests check_ba56b5dabdff_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十五条（节选）　罢免本市选出的省人民代表大会代表，应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_ba56b5dabdff_55 : Rule := ⟨"罢免本市选出的省人民代表大会代表，", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_ba56b5dabdff_55 (e : Evidence) :
    review check_ba56b5dabdff_55 e = .missing ↔ gap check_ba56b5dabdff_55 e :=
  gap_iff check_ba56b5dabdff_55 e
example : tests check_ba56b5dabdff_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十三条（节选）　政府采购和招标投标等公共资源交易活动，应当公开透明、公平公正，
公示公开要求
-/
def check_45549668c7df_13 : Rule := ⟨"政府采购和招标投标等公共资源交易活动，", none, "", none, .publish, "公开", "透明、公平公正"⟩
theorem rule_45549668c7df_13 (e : Evidence) :
    review check_45549668c7df_13 e = .missing ↔ gap check_45549668c7df_13 e :=
  gap_iff check_45549668c7df_13 e
example : tests check_45549668c7df_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第十二条（节选）　养犬人应当在犬只犬龄满九十日起三十日内申请养犬登记，
登记备案要求
-/
def check_f608e370159b_12 : Rule := ⟨"养犬人", none, "在犬只犬龄满九十日起三十日内申请养犬", none, .register, "登记", ""⟩
theorem rule_f608e370159b_12 (e : Evidence) :
    review check_f608e370159b_12 e = .missing ↔ gap check_f608e370159b_12 e :=
  gap_iff check_f608e370159b_12 e
example : tests check_f608e370159b_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第二十六条（节选）　设立经营性居家社区养老服务机构，应当在市场监督管理部门办理登记。
登记备案要求
-/
def check_1f7058b70cb9_26 : Rule := ⟨"设立经营性居家社区养老服务机构，", none, "在市场监督管理部门办理", none, .register, "登记", ""⟩
theorem rule_1f7058b70cb9_26 (e : Evidence) :
    review check_1f7058b70cb9_26 e = .missing ↔ gap check_1f7058b70cb9_26 e :=
  gap_iff check_1f7058b70cb9_26 e
example : tests check_1f7058b70cb9_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第十二条（节选）　动物诊疗机构聘用取得执业兽医师资格证书的执业兽医师，应当向当地畜牧兽医主管部门申请备案；
登记备案要求
-/
def check_05eda03d566b_12 : Rule := ⟨"动物诊疗机构聘用取得执业兽医师资格证书的执业兽医师，", none, "向当地畜牧兽医主管部门申请", none, .register, "备案", ""⟩
theorem rule_05eda03d566b_12 (e : Evidence) :
    review check_05eda03d566b_12 e = .missing ↔ gap check_05eda03d566b_12 e :=
  gap_iff check_05eda03d566b_12 e
example : tests check_05eda03d566b_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十三条（节选）　民政部门和专业主管部门，应当将批准的标准地名及时向社会公布，
公示公开要求
-/
def check_9a81fb0719e0_13 : Rule := ⟨"民政部门和专业主管部门，", none, "将批准的标准地名及时", some "向社会", .publish, "公布", ""⟩
theorem rule_9a81fb0719e0_13 (e : Evidence) :
    review check_9a81fb0719e0_13 e = .missing ↔ gap check_9a81fb0719e0_13 e :=
  gap_iff check_9a81fb0719e0_13 e
example : tests check_9a81fb0719e0_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第十三条（节选）　单位附属绿地五百平方米以上的，绿化规划应当报所在区园林绿化主管部门备案。
登记备案要求
-/
def check_6bf7c35e6774_13 : Rule := ⟨"单位附属绿地五百平方米以上的，绿化规划", none, "报所在区园林绿化主管部门", none, .register, "备案", ""⟩
theorem rule_6bf7c35e6774_13 (e : Evidence) :
    review check_6bf7c35e6774_13 e = .missing ↔ gap check_6bf7c35e6774_13 e :=
  gap_iff check_6bf7c35e6774_13 e
example : tests check_6bf7c35e6774_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十二条（节选）　应急管理部门应当将监督检查情况向社会公示。
公示公开要求
-/
def check_df78ac8642fc_52 : Rule := ⟨"应急管理部门", none, "将监督检查情况", some "向社会", .publish, "公示", ""⟩
theorem rule_df78ac8642fc_52 (e : Evidence) :
    review check_df78ac8642fc_52 e = .missing ↔ gap check_df78ac8642fc_52 e :=
  gap_iff check_df78ac8642fc_52 e
example : tests check_df78ac8642fc_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七条（节选）　房屋应当按照基本单元进行登记。
登记备案要求
-/
def check_d00e61dcbfa1_7 : Rule := ⟨"房屋", none, "按照基本单元", some "进行", .register, "登记", ""⟩
theorem rule_d00e61dcbfa1_7 (e : Evidence) :
    review check_d00e61dcbfa1_7 e = .missing ↔ gap check_d00e61dcbfa1_7 e :=
  gap_iff check_d00e61dcbfa1_7 e
example : tests check_d00e61dcbfa1_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第十七条（节选）　建设工程竣工后，建设单位组织验收时，应当通知所在地的城市管理主管部门参加。
通知告知要求
-/
def check_37a5d2476fb6_17 : Rule := ⟨"建设工程竣工后，建设单位组织验收时，", none, "", none, .notify, "通知", "所在地的城市管理主管部门参加"⟩
theorem rule_37a5d2476fb6_17 (e : Evidence) :
    review check_37a5d2476fb6_17 e = .missing ↔ gap check_37a5d2476fb6_17 e :=
  gap_iff check_37a5d2476fb6_17 e
example : tests check_37a5d2476fb6_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十三条（节选）　包装物应当注明肉品名称、厂名、厂址、生产日期、保质期限、贮存条件等。
登记备案要求
-/
def check_d77b6c85b624_23 : Rule := ⟨"包装物", none, "", none, .register, "注明", "肉品名称、厂名、厂址、生产日期、保质期限、贮存条件等"⟩
theorem rule_d77b6c85b624_23 (e : Evidence) :
    review check_d77b6c85b624_23 e = .missing ↔ gap check_d77b6c85b624_23 e :=
  gap_iff check_d77b6c85b624_23 e
example : tests check_d77b6c85b624_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十八条（节选）　街道办事处应当将处理情况及时反馈。
通知告知要求
-/
def check_f05c7bb461dc_38 : Rule := ⟨"街道办事处", none, "将处理情况", some "及时", .notify, "反馈", ""⟩
theorem rule_f05c7bb461dc_38 (e : Evidence) :
    review check_f05c7bb461dc_38 e = .missing ↔ gap check_f05c7bb461dc_38 e :=
  gap_iff check_f05c7bb461dc_38 e
example : tests check_f05c7bb461dc_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第十条（节选）　高新区管委会应当公开办事项目、程序、时限，
公示公开要求
-/
def check_4604e8b75234_10 : Rule := ⟨"高新区管委会", none, "", none, .publish, "公开", "办事项目、程序、时限"⟩
theorem rule_4604e8b75234_10 (e : Evidence) :
    review check_4604e8b75234_10 e = .missing ↔ gap check_4604e8b75234_10 e :=
  gap_iff check_4604e8b75234_10 e
example : tests check_4604e8b75234_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
