import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第八条（节选）　列入大会议程的代表议案，议案提出人和有关专门委员会、常委会工作机构应当向大会提供必要的资料并做好议案交付审议前的准备工作。
并列行为核对
-/
def check_d6e0292b4402_8 : Rule := ⟨"列入大会议程的代表议案，议案提出人和有关专门委员会、常委会工作机构", "向大会提供必要的资料", .none, "做好议案交付审议前的准备工作"⟩
theorem rule_d6e0292b4402_8 (e : Evidence) :
    review check_d6e0292b4402_8 e = .met ↔ fulfilled check_d6e0292b4402_8 e :=
  met_iff check_d6e0292b4402_8 e
example : tests check_d6e0292b4402_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十四条（节选）　提请市人民代表大会及其常务委员会审议的地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供条文注释和必要的参阅资料。
并列行为核对
-/
def check_ad2f08168a05_14 : Rule := ⟨"提请市人民代表大会及其常务委员会审议的地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供条文注释和必要的参阅资料"⟩
theorem rule_ad2f08168a05_14 (e : Evidence) :
    review check_ad2f08168a05_14 e = .met ↔ fulfilled check_ad2f08168a05_14 e :=
  met_iff check_ad2f08168a05_14 e
example : tests check_ad2f08168a05_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十一条（节选）　提出地方性法规案应当提供法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_2a43a59234a9_31 : Rule := ⟨"提出地方性法规案", "提供法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_2a43a59234a9_31 (e : Evidence) :
    review check_2a43a59234a9_31 e = .met ↔ fulfilled check_2a43a59234a9_31 e :=
  met_iff check_2a43a59234a9_31 e
example : tests check_2a43a59234a9_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十四条（节选）　民政、人力资源社会保障、卫生健康、医疗保障等部门，应当协同强化从业人员信息化管理，完善从业人员信用管理，并依法为养老服务机构提供查询服务。
并列依据核对
-/
def check_314241a8136c_34 : Rule := ⟨"民政、人力资源社会保障、卫生健康、医疗保障等部门，", "协同强化从业人员信息化管理，完善从业人员信用管理", .legalBasis "依法", "为养老服务机构提供查询服务"⟩
theorem rule_314241a8136c_34 (e : Evidence) :
    review check_314241a8136c_34 e = .met ↔ fulfilled check_314241a8136c_34 e :=
  met_iff check_314241a8136c_34 e
example : tests check_314241a8136c_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十九条（节选）　历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段的保护规划应当单独编制，并划定保护范围。
并列行为核对
-/
def check_1fb030bb8a9d_19 : Rule := ⟨"历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段的保护规划", "单独编制", .none, "划定保护范围"⟩
theorem rule_1fb030bb8a9d_19 (e : Evidence) :
    review check_1fb030bb8a9d_19 e = .met ↔ fulfilled check_1fb030bb8a9d_19 e :=
  met_iff check_1fb030bb8a9d_19 e
example : tests check_1fb030bb8a9d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十五条（节选）　专项发展规划和区域发展规划，应当组织开展阶段评估和总结评估，并将评估报告报送批准机关。
并列行为核对
-/
def check_849a9b82c6da_25 : Rule := ⟨"专项发展规划和区域发展规划，", "组织开展阶段评估和总结评估", .none, "将评估报告报送批准机关"⟩
theorem rule_849a9b82c6da_25 (e : Evidence) :
    review check_849a9b82c6da_25 e = .met ↔ fulfilled check_849a9b82c6da_25 e :=
  met_iff check_849a9b82c6da_25 e
example : tests check_849a9b82c6da_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第二十条（节选）　市、县（市、区）人民政府应当组织有关部门对地下水超采区、漏斗区、集中式饮用水水源地保护区及准保护区、滇池及阳宗海流域、重要泉域等重点区域的地质生态环境、地下水水位等情况进行重点监测、评估，并采取措施防止地下水污染和过度开采。
并列行为核对
-/
def check_f8648c4fb3c6_20 : Rule := ⟨"市、县（市、区）人民政府", "组织有关部门对地下水超采区、漏斗区、集中式饮用水水源地保护区及准保护区、滇池及阳宗海流域、重要泉域等重点区域的地质生态环境、地下水水位等情况进行重点监测、评估", .none, "采取措施防止地下水污染和过度开采"⟩
theorem rule_f8648c4fb3c6_20 (e : Evidence) :
    review check_f8648c4fb3c6_20 e = .met ↔ fulfilled check_f8648c4fb3c6_20 e :=
  met_iff check_f8648c4fb3c6_20 e
example : tests check_f8648c4fb3c6_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十四条（节选）　因自然灾害、突发事件等特殊原因影响正常供水时，城市供水单位不能提前通知的，应当在抢修的同时及时通知用水单位和个人，并采取必要的供水调度和工程措施，
并列行为核对
-/
def check_bc9b53592022_14 : Rule := ⟨"因自然灾害、突发事件等特殊原因影响正常供水时，城市供水单位不能提前通知的，", "在抢修的同时及时通知用水单位和个人", .none, "采取必要的供水调度和工程措施"⟩
theorem rule_bc9b53592022_14 (e : Evidence) :
    review check_bc9b53592022_14 e = .met ↔ fulfilled check_bc9b53592022_14 e :=
  met_iff check_bc9b53592022_14 e
example : tests check_bc9b53592022_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第三十条（节选）　自建设施供水的非居民用水单位应当安装计量总表并按规定定期校验。
并列行为核对
-/
def check_07a174633bef_30 : Rule := ⟨"自建设施供水的非居民用水单位", "安装计量总表", .none, "按规定定期校验"⟩
theorem rule_07a174633bef_30 (e : Evidence) :
    review check_07a174633bef_30 e = .met ↔ fulfilled check_07a174633bef_30 e :=
  met_iff check_07a174633bef_30 e
example : tests check_07a174633bef_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第二十四条（节选）　从事建筑、餐饮、洗涤、洗浴、洗车、汽车修理等活动的排水户，以及农贸市场、加油站等场所，应当按照技术规范建设相应的沉砂、隔油、化粪等预处理设施，并定期清疏、维护，
并列时效核对
-/
def check_b731d81dfe0d_24 : Rule := ⟨"从事建筑、餐饮、洗涤、洗浴、洗车、汽车修理等活动的排水户，以及农贸市场、加油站等场所，", "按照技术规范建设相应的沉砂、隔油、化粪等预处理设施", .timing "定期", "清疏、维护"⟩
theorem rule_b731d81dfe0d_24 (e : Evidence) :
    review check_b731d81dfe0d_24 e = .met ↔ fulfilled check_b731d81dfe0d_24 e :=
  met_iff check_b731d81dfe0d_24 e
example : tests check_b731d81dfe0d_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第二十条（节选）　负责生产安全事故调查的市、县（市、区）人民政府应当在批复事故调查报告后一年内，组织有关部门对事故调查报告提出的防范和整改措施落实情况进行评估，并向社会公开评估结果。
并列公开核对
-/
def check_805215e0c397_20 : Rule := ⟨"负责生产安全事故调查的市、县（市、区）人民政府", "在批复事故调查报告后一年内，组织有关部门对事故调查报告提出的防范和整改措施落实情况进行评估", .audience "向社会", "公开评估结果"⟩
theorem rule_805215e0c397_20 (e : Evidence) :
    review check_805215e0c397_20 e = .met ↔ fulfilled check_805215e0c397_20 e :=
  met_iff check_805215e0c397_20 e
example : tests check_805215e0c397_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十二条（节选）　用人单位支付工资应当实行实名登记制度，准确统计劳动者工资支付数据，并编制工资支付表。
并列行为核对
-/
def check_3aa9a383fe68_12 : Rule := ⟨"用人单位支付工资", "实行实名登记制度，准确统计劳动者工资支付数据", .none, "编制工资支付表"⟩
theorem rule_3aa9a383fe68_12 (e : Evidence) :
    review check_3aa9a383fe68_12 e = .met ↔ fulfilled check_3aa9a383fe68_12 e :=
  met_iff check_3aa9a383fe68_12 e
example : tests check_3aa9a383fe68_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第十一条（节选）　发布户外广告，应当符合登记的地点、形式、时限、内容，并在户外广告的右下角清晰标明《户外广告登记证》证号。
并列行为核对
-/
def check_9ba129a496f0_11 : Rule := ⟨"发布户外广告，", "符合登记的地点、形式、时限、内容", .none, "在户外广告的右下角清晰标明《户外广告登记证》证号"⟩
theorem rule_9ba129a496f0_11 (e : Evidence) :
    review check_9ba129a496f0_11 e = .met ↔ fulfilled check_9ba129a496f0_11 e :=
  met_iff check_9ba129a496f0_11 e
example : tests check_9ba129a496f0_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十条（节选）　市、县（市、区）人民政府应当依照国家、省、市有关规定，对见义勇为人员予以表彰、奖励并给予相关保障待遇；
并列行为核对
-/
def check_7299504fe63b_10 : Rule := ⟨"市、县（市、区）人民政府", "依照国家、省、市有关规定，对见义勇为人员予以表彰、奖励", .none, "给予相关保障待遇"⟩
theorem rule_7299504fe63b_10 (e : Evidence) :
    review check_7299504fe63b_10 e = .met ↔ fulfilled check_7299504fe63b_10 e :=
  met_iff check_7299504fe63b_10 e
example : tests check_7299504fe63b_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第九条（节选）　县(市)区文物行政主管部门应当会同城乡规划行政主管部门，共同编制辖区内文物保护单位的保护规划，并报市规划、文物行政主管部门备案。
并列行为核对
-/
def check_1205c19a06f3_9 : Rule := ⟨"县(市)区文物行政主管部门", "会同城乡规划行政主管部门，共同编制辖区内文物保护单位的保护规划", .none, "报市规划、文物行政主管部门备案"⟩
theorem rule_1205c19a06f3_9 (e : Evidence) :
    review check_1205c19a06f3_9 e = .met ↔ fulfilled check_1205c19a06f3_9 e :=
  met_iff check_1205c19a06f3_9 e
example : tests check_1205c19a06f3_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第十八条（节选）　直接从水源保护区取水的单位和个人，应当依法向水行政主管部门申请领取取水许可证，并按规定缴纳水资源费。
并列行为核对
-/
def check_846d07661d62_18 : Rule := ⟨"直接从水源保护区取水的单位和个人，", "依法向水行政主管部门申请领取取水许可证", .none, "按规定缴纳水资源费"⟩
theorem rule_846d07661d62_18 (e : Evidence) :
    review check_846d07661d62_18 e = .met ↔ fulfilled check_846d07661d62_18 e :=
  met_iff check_846d07661d62_18 e
example : tests check_846d07661d62_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十条（节选）　市、县（市、区）国家机关应当设置部门档案机构，配备专（兼）职档案工作人员，集中管理本单位各种门类、载体的档案，并对所属单位的档案工作进行监督、检查和指导。
并列行为核对
-/
def check_89fe06818301_10 : Rule := ⟨"市、县（市、区）国家机关", "设置部门档案机构，配备专（兼）职档案工作人员，集中管理本单位各种门类、载体的档案", .none, "对所属单位的档案工作进行监督、检查和指导"⟩
theorem rule_89fe06818301_10 (e : Evidence) :
    review check_89fe06818301_10 e = .met ↔ fulfilled check_89fe06818301_10 e :=
  met_iff check_89fe06818301_10 e
example : tests check_89fe06818301_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十四条（节选）　从事档案工作的人员应当具备相应专业知识，并保持相对稳定。
并列行为核对
-/
def check_89fe06818301_14 : Rule := ⟨"从事档案工作的人员", "具备相应专业知识", .none, "保持相对稳定"⟩
theorem rule_89fe06818301_14 (e : Evidence) :
    review check_89fe06818301_14 e = .met ↔ fulfilled check_89fe06818301_14 e :=
  met_iff check_89fe06818301_14 e
example : tests check_89fe06818301_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十条（节选）　因物业管理区域调整、房屋灭失等客观原因致使业主大会、业主委员会无法存续的，乡（镇）人民政府、街道办事处应当办理业主大会、业主委员会注销手续，并公告其印章作废。
并列行为核对
-/
def check_d9b6de488bcc_20 : Rule := ⟨"因物业管理区域调整、房屋灭失等客观原因致使业主大会、业主委员会无法存续的，乡（镇）人民政府、街道办事处", "办理业主大会、业主委员会注销手续", .none, "公告其印章作废"⟩
theorem rule_d9b6de488bcc_20 (e : Evidence) :
    review check_d9b6de488bcc_20 e = .met ↔ fulfilled check_d9b6de488bcc_20 e :=
  met_iff check_d9b6de488bcc_20 e
example : tests check_d9b6de488bcc_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第十六条（节选）　献血者应当出示真实有效的身份证明，并如实提供与自身健康相关的信息。
并列方式核对
-/
def check_3ec540925055_16 : Rule := ⟨"献血者", "出示真实有效的身份证明", .form "如实", "提供与自身健康相关的信息"⟩
theorem rule_3ec540925055_16 (e : Evidence) :
    review check_3ec540925055_16 e = .met ↔ fulfilled check_3ec540925055_16 e :=
  met_iff check_3ec540925055_16 e
example : tests check_3ec540925055_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十八条（节选）　石寨山大遗址发掘出土的文物，应当登记建档、妥善保管并向社会公众展示。
并列行为核对
-/
def check_f78206499c73_18 : Rule := ⟨"石寨山大遗址发掘出土的文物，", "登记建档、妥善保管", .none, "向社会公众展示"⟩
theorem rule_f78206499c73_18 (e : Evidence) :
    review check_f78206499c73_18 e = .met ↔ fulfilled check_f78206499c73_18 e :=
  met_iff check_f78206499c73_18 e
example : tests check_f78206499c73_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十八条（节选）　在石林风景名胜区内进行影视剧拍摄、科学考察，应当经石林风景名胜区管理机构批准，并遵守有关规定。
并列行为核对
-/
def check_55771e4f3040_18 : Rule := ⟨"在石林风景名胜区内进行影视剧拍摄、科学考察，", "经石林风景名胜区管理机构批准", .none, "遵守有关规定"⟩
theorem rule_55771e4f3040_18 (e : Evidence) :
    review check_55771e4f3040_18 e = .met ↔ fulfilled check_55771e4f3040_18 e :=
  met_iff check_55771e4f3040_18 e
example : tests check_55771e4f3040_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第二十九条（节选）　进入石林风景名胜区游览区的交通工具，应当按照规定的路线、时速行驶，并在指定的地点停放。
并列行为核对
-/
def check_55771e4f3040_29 : Rule := ⟨"进入石林风景名胜区游览区的交通工具，", "按照规定的路线、时速行驶", .none, "在指定的地点停放"⟩
theorem rule_55771e4f3040_29 (e : Evidence) :
    review check_55771e4f3040_29 e = .met ↔ fulfilled check_55771e4f3040_29 e :=
  met_iff check_55771e4f3040_29 e
example : tests check_55771e4f3040_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十六条（节选）　全社会科学技术研究开发经费应当占全市生产总值适当的比例，并逐步提高。
并列行为核对
-/
def check_9a320f1e1525_36 : Rule := ⟨"全社会科学技术研究开发经费", "占全市生产总值适当的比例", .none, "逐步提高"⟩
theorem rule_9a320f1e1525_36 (e : Evidence) :
    review check_9a320f1e1525_36 e = .met ↔ fulfilled check_9a320f1e1525_36 e :=
  met_iff check_9a320f1e1525_36 e
example : tests check_9a320f1e1525_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十七条（节选）　公共设施和大型建筑物应当使用高效节能产品和能耗监测系统，并对既有的空调、照明、电梯、锅炉等耗能设施进行节能改造。
并列行为核对
-/
def check_961704906fb9_27 : Rule := ⟨"公共设施和大型建筑物", "使用高效节能产品和能耗监测系统", .none, "对既有的空调、照明、电梯、锅炉等耗能设施进行节能改造"⟩
theorem rule_961704906fb9_27 (e : Evidence) :
    review check_961704906fb9_27 e = .met ↔ fulfilled check_961704906fb9_27 e :=
  met_iff check_961704906fb9_27 e
example : tests check_961704906fb9_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十二条（节选）　市、县（市、区）文化行政主管部门应当从具备开展保护工作条件的企事业单位、社会组织中，按照公开、公平、公正的原则和程序，认定非物质文化遗产代表性项目保护责任单位，并指导保护责任单位制定项目保护规划。
并列行为核对
-/
def check_7574ffbe1e09_12 : Rule := ⟨"市、县（市、区）文化行政主管部门", "从具备开展保护工作条件的企事业单位、社会组织中，按照公开、公平、公正的原则和程序，认定非物质文化遗产代表性项目保护责任单位", .none, "指导保护责任单位制定项目保护规划"⟩
theorem rule_7574ffbe1e09_12 (e : Evidence) :
    review check_7574ffbe1e09_12 e = .met ↔ fulfilled check_7574ffbe1e09_12 e :=
  met_iff check_7574ffbe1e09_12 e
example : tests check_7574ffbe1e09_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十四条（节选）　市、县（市、区）人民政府应当对年度考核合格的非物质文化遗产项目代表性传承人发放传承补助，并通过提供必要的传承场所等措施，
并列行为核对
-/
def check_7574ffbe1e09_14 : Rule := ⟨"市、县（市、区）人民政府", "对年度考核合格的非物质文化遗产项目代表性传承人发放传承补助", .none, "通过提供必要的传承场所等措施"⟩
theorem rule_7574ffbe1e09_14 (e : Evidence) :
    review check_7574ffbe1e09_14 e = .met ↔ fulfilled check_7574ffbe1e09_14 e :=
  met_iff check_7574ffbe1e09_14 e
example : tests check_7574ffbe1e09_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
