import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第八条（节选）　市、县（市、区）人民政府应当每年举办以田径运动项目为主的综合性学生运动会。
逐年办理
-/
def check_72f7661f52a4_8 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "举办以田径运动项目为主的综合性学生运动会"⟩
theorem rule_72f7661f52a4_8 (e : Evidence) :
    review check_72f7661f52a4_8 e = .complete ↔ fulfilled check_72f7661f52a4_8 e :=
  complete_iff check_72f7661f52a4_8 e
example : tests check_72f7661f52a4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十四条（节选）　市人民代表大会代表应当按时出席会议，
按时办理
-/
def check_2a43a59234a9_24 : Rule := ⟨.time, "市人民代表大会代表", "按时", "出席会议"⟩
theorem rule_2a43a59234a9_24 (e : Evidence) :
    review check_2a43a59234a9_24 e = .complete ↔ fulfilled check_2a43a59234a9_24 e :=
  complete_iff check_2a43a59234a9_24 e
example : tests check_2a43a59234a9_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第五十五条（节选）　候选人的提名人应当如实向会议介绍候选人的提名理由和基本情况，
如实提供
-/
def check_2a43a59234a9_55 : Rule := ⟨.truthful, "候选人的提名人", "如实", "向会议介绍候选人的提名理由和基本情况"⟩
theorem rule_2a43a59234a9_55 (e : Evidence) :
    review check_2a43a59234a9_55 e = .complete ↔ fulfilled check_2a43a59234a9_55 e :=
  complete_iff check_2a43a59234a9_55 e
example : tests check_2a43a59234a9_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十八条（节选）　市人民代表大会通过的决议、决定和发布的公告等，应当及时在常务委员会公报和昆明人大网、《昆明日报》等媒体上刊载。
及时办理
-/
def check_2a43a59234a9_78 : Rule := ⟨.time, "市人民代表大会通过的决议、决定和发布的公告等，", "及时", "在常务委员会公报和昆明人大网、《昆明日报》等媒体上刊载"⟩
theorem rule_2a43a59234a9_78 (e : Evidence) :
    review check_2a43a59234a9_78 e = .complete ↔ fulfilled check_2a43a59234a9_78 e :=
  complete_iff check_2a43a59234a9_78 e
example : tests check_2a43a59234a9_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第十条（节选）　建设单位应当按照国家和省有关规定缴纳人民防空工程易地建设费，
依指定依据办理
-/
def check_f9dae1a85e8b_10 : Rule := ⟨.basis, "建设单位", "按照国家和省有关规定", "缴纳人民防空工程易地建设费"⟩
theorem rule_f9dae1a85e8b_10 (e : Evidence) :
    review check_f9dae1a85e8b_10 e = .complete ↔ fulfilled check_f9dae1a85e8b_10 e :=
  complete_iff check_f9dae1a85e8b_10 e
example : tests check_f9dae1a85e8b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第十七条（节选）　建设单位应当及时将工程竣工验收报告、检测报告、测绘报告等材料报市、县（市、区）人民防空主管部门备案。
及时办理
-/
def check_f9dae1a85e8b_17 : Rule := ⟨.time, "建设单位", "及时", "将工程竣工验收报告、检测报告、测绘报告等材料报市、县（市、区）人民防空主管部门备案"⟩
theorem rule_f9dae1a85e8b_17 (e : Evidence) :
    review check_f9dae1a85e8b_17 e = .complete ↔ fulfilled check_f9dae1a85e8b_17 e :=
  complete_iff check_f9dae1a85e8b_17 e
example : tests check_f9dae1a85e8b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第三十七条（节选）　民政部门应当会同志愿服务工作有关部门建立为老年人开展志愿服务激励制度。
会同办理
-/
def check_314241a8136c_37 : Rule := ⟨.joint, "民政部门", "会同志愿服务工作有关部门", "建立为老年人开展志愿服务激励制度"⟩
theorem rule_314241a8136c_37 (e : Evidence) :
    review check_314241a8136c_37 e = .complete ↔ fulfilled check_314241a8136c_37 e :=
  complete_iff check_314241a8136c_37 e
example : tests check_314241a8136c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十条（节选）　人大街道工委应当如实记载代表履职情况。
如实提供
-/
def check_40cac6144dfc_10 : Rule := ⟨.truthful, "人大街道工委", "如实", "记载代表履职情况"⟩
theorem rule_40cac6144dfc_10 (e : Evidence) :
    review check_40cac6144dfc_10 e = .complete ↔ fulfilled check_40cac6144dfc_10 e :=
  complete_iff check_40cac6144dfc_10 e
example : tests check_40cac6144dfc_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十三条（节选）　人大街道工委应当定期向区（市）人大常委会报告工作，
周期办理
-/
def check_40cac6144dfc_13 : Rule := ⟨.period, "人大街道工委", "定期", "向区（市）人大常委会报告工作"⟩
theorem rule_40cac6144dfc_13 (e : Evidence) :
    review check_40cac6144dfc_13 e = .complete ↔ fulfilled check_40cac6144dfc_13 e :=
  complete_iff check_40cac6144dfc_13 e
example : tests check_40cac6144dfc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第十五条（节选）　保护对象公布后，所在地县（市、区）人民政府应当定期进行检查和评估，
周期办理
-/
def check_1fb030bb8a9d_15 : Rule := ⟨.period, "保护对象公布后，所在地县（市、区）人民政府", "定期", "进行检查和评估"⟩
theorem rule_1fb030bb8a9d_15 (e : Evidence) :
    review check_1fb030bb8a9d_15 e = .complete ↔ fulfilled check_1fb030bb8a9d_15 e :=
  complete_iff check_1fb030bb8a9d_15 e
example : tests check_1fb030bb8a9d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十五条（节选）　县（市、区）人民政府应当及时组织抢修保护名录中的濒危建（构）筑物。
及时办理
-/
def check_1fb030bb8a9d_25 : Rule := ⟨.time, "县（市、区）人民政府", "及时", "组织抢修保护名录中的濒危建（构）筑物"⟩
theorem rule_1fb030bb8a9d_25 (e : Evidence) :
    review check_1fb030bb8a9d_25 e = .complete ↔ fulfilled check_1fb030bb8a9d_25 e :=
  complete_iff check_1fb030bb8a9d_25 e
example : tests check_1fb030bb8a9d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第八条（节选）　市、县（市、区）人民政府水行政等主管部门应当向社会公布举报方式，
社会公开
-/
def check_f8648c4fb3c6_8 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府水行政等主管部门", "向社会", "公布举报方式"⟩
theorem rule_f8648c4fb3c6_8 (e : Evidence) :
    review check_f8648c4fb3c6_8 e = .complete ↔ fulfilled check_f8648c4fb3c6_8 e :=
  complete_iff check_f8648c4fb3c6_8 e
example : tests check_f8648c4fb3c6_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十条（节选）　市、县（市、区）人民政府水行政主管部门应当会同自然资源、生态环境等主管部门编制本级地下水保护利用规划。
会同办理
-/
def check_f8648c4fb3c6_10 : Rule := ⟨.joint, "市、县（市、区）人民政府水行政主管部门", "会同自然资源、生态环境等主管部门", "编制本级地下水保护利用规划"⟩
theorem rule_f8648c4fb3c6_10 (e : Evidence) :
    review check_f8648c4fb3c6_10 e = .complete ↔ fulfilled check_f8648c4fb3c6_10 e :=
  complete_iff check_f8648c4fb3c6_10 e
example : tests check_f8648c4fb3c6_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十八条（节选）　施工单位在地下水取水工程施工中，发现地质环境不宜实施地下水取水工程的，应当立即停止施工，
立即办理
-/
def check_f8648c4fb3c6_18 : Rule := ⟨.time, "施工单位在地下水取水工程施工中，发现地质环境不宜实施地下水取水工程的，", "立即", "停止施工"⟩
theorem rule_f8648c4fb3c6_18 (e : Evidence) :
    review check_f8648c4fb3c6_18 e = .complete ↔ fulfilled check_f8648c4fb3c6_18 e :=
  complete_iff check_f8648c4fb3c6_18 e
example : tests check_f8648c4fb3c6_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十三条（节选）　市、县（市、区）人民政府水行政主管部门应当定期开展本行政区域内地下水取水工程核查，
周期办理
-/
def check_f8648c4fb3c6_33 : Rule := ⟨.period, "市、县（市、区）人民政府水行政主管部门", "定期", "开展本行政区域内地下水取水工程核查"⟩
theorem rule_f8648c4fb3c6_33 (e : Evidence) :
    review check_f8648c4fb3c6_33 e = .complete ↔ fulfilled check_f8648c4fb3c6_33 e :=
  complete_iff check_f8648c4fb3c6_33 e
example : tests check_f8648c4fb3c6_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十七条（节选）　编制城乡规划应当按照有关法律、法规的规定进行环境影响评价。
依指定依据办理
-/
def check_56aa018d56cd_17 : Rule := ⟨.basis, "编制城乡规划", "按照有关法律、法规的规定", "进行环境影响评价"⟩
theorem rule_56aa018d56cd_17 (e : Evidence) :
    review check_56aa018d56cd_17 e = .complete ↔ fulfilled check_56aa018d56cd_17 e :=
  complete_iff check_56aa018d56cd_17 e
example : tests check_56aa018d56cd_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第五十条（节选）　城管综合执法部门、乡、镇人民政府应当及时调查、处理。
及时办理
-/
def check_56aa018d56cd_50 : Rule := ⟨.time, "城管综合执法部门、乡、镇人民政府", "及时", "调查、处理"⟩
theorem rule_56aa018d56cd_50 (e : Evidence) :
    review check_56aa018d56cd_50 e = .complete ↔ fulfilled check_56aa018d56cd_50 e :=
  complete_iff check_56aa018d56cd_50 e
example : tests check_56aa018d56cd_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第五十一条（节选）　城乡规划主管部门应当及时受理和回复，
及时办理
-/
def check_56aa018d56cd_51 : Rule := ⟨.time, "城乡规划主管部门", "及时", "受理和回复"⟩
theorem rule_56aa018d56cd_51 (e : Evidence) :
    review check_56aa018d56cd_51 e = .complete ↔ fulfilled check_56aa018d56cd_51 e :=
  complete_iff check_56aa018d56cd_51 e
example : tests check_56aa018d56cd_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十六条（节选）　城市公共供水单位应当向社会公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容，
社会公开
-/
def check_bc9b53592022_16 : Rule := ⟨.publicNotice, "城市公共供水单位", "向社会", "公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容"⟩
theorem rule_bc9b53592022_16 (e : Evidence) :
    review check_bc9b53592022_16 e = .complete ↔ fulfilled check_bc9b53592022_16 e :=
  complete_iff check_bc9b53592022_16 e
example : tests check_bc9b53592022_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四十条（节选）　二次供水水质受到污染或者出现异常时，二次供水管理单位应当立即采取措施，
立即办理
-/
def check_bc9b53592022_40 : Rule := ⟨.time, "二次供水水质受到污染或者出现异常时，二次供水管理单位", "立即", "采取措施"⟩
theorem rule_bc9b53592022_40 (e : Evidence) :
    review check_bc9b53592022_40 e = .complete ↔ fulfilled check_bc9b53592022_40 e :=
  complete_iff check_bc9b53592022_40 e
example : tests check_bc9b53592022_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第九条（节选）　新建、改建城市地下管线应当按照有关法律、法规的规定办理建设工程规划许可手续。
依指定依据办理
-/
def check_7ada2b8e38d2_9 : Rule := ⟨.basis, "新建、改建城市地下管线", "按照有关法律、法规的规定", "办理建设工程规划许可手续"⟩
theorem rule_7ada2b8e38d2_9 (e : Evidence) :
    review check_7ada2b8e38d2_9 e = .complete ↔ fulfilled check_7ada2b8e38d2_9 e :=
  complete_iff check_7ada2b8e38d2_9 e
example : tests check_7ada2b8e38d2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第三十三条（节选）　单位或者个人清掏下水道，应当及时清运污物，
及时办理
-/
def check_b2c1eed80d09_33 : Rule := ⟨.time, "单位或者个人清掏下水道，", "及时", "清运污物"⟩
theorem rule_b2c1eed80d09_33 (e : Evidence) :
    review check_b2c1eed80d09_33 e = .complete ↔ fulfilled check_b2c1eed80d09_33 e :=
  complete_iff check_b2c1eed80d09_33 e
example : tests check_b2c1eed80d09_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第四十条（节选）　新建的公共厕所应当按照国家规定的标准进行设计和建设，
依指定依据办理
-/
def check_b2c1eed80d09_40 : Rule := ⟨.basis, "新建的公共厕所", "按照国家规定的标准", "进行设计和建设"⟩
theorem rule_b2c1eed80d09_40 (e : Evidence) :
    review check_b2c1eed80d09_40 e = .complete ↔ fulfilled check_b2c1eed80d09_40 e :=
  complete_iff check_b2c1eed80d09_40 e
example : tests check_b2c1eed80d09_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二十八条（节选）　城市管理综合行政执法部门和有关行政管理部门在执法过程中，发现违法行为不属于本部门管辖范围的，应当及时告知或者移送有管辖权的部门处理。
及时办理
-/
def check_e0b7f11ad147_28 : Rule := ⟨.time, "城市管理综合行政执法部门和有关行政管理部门在执法过程中，发现违法行为不属于本部门管辖范围的，", "及时", "告知或者移送有管辖权的部门处理"⟩
theorem rule_e0b7f11ad147_28 (e : Evidence) :
    review check_e0b7f11ad147_28 e = .complete ↔ fulfilled check_e0b7f11ad147_28 e :=
  complete_iff check_e0b7f11ad147_28 e
example : tests check_e0b7f11ad147_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二十八条（节选）　供用水管道、设施、设备、器具漏水的，供水企业、非居民用水单位或者物业管理单位在发现后应当立即组织抢修，
立即办理
-/
def check_07a174633bef_28 : Rule := ⟨.time, "供用水管道、设施、设备、器具漏水的，供水企业、非居民用水单位或者物业管理单位在发现后", "立即", "组织抢修"⟩
theorem rule_07a174633bef_28 (e : Evidence) :
    review check_07a174633bef_28 e = .complete ↔ fulfilled check_07a174633bef_28 e :=
  complete_iff check_07a174633bef_28 e
example : tests check_07a174633bef_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十一条（节选）　经采取措施后仍暂时无法恢复运营的，城市轨道交通建设经营单位应当及时组织乘客疏散和换乘，
及时办理
-/
def check_9fe057337e06_51 : Rule := ⟨.time, "经采取措施后仍暂时无法恢复运营的，城市轨道交通建设经营单位", "及时", "组织乘客疏散和换乘"⟩
theorem rule_9fe057337e06_51 (e : Evidence) :
    review check_9fe057337e06_51 e = .complete ↔ fulfilled check_9fe057337e06_51 e :=
  complete_iff check_9fe057337e06_51 e
example : tests check_9fe057337e06_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三十五条（节选）　发生污泥流失、泄漏、扩散时，污泥产生、运输、处理处置单位等应当立即采取紧急处理措施，
立即办理
-/
def check_b731d81dfe0d_35 : Rule := ⟨.time, "发生污泥流失、泄漏、扩散时，污泥产生、运输、处理处置单位等", "立即", "采取紧急处理措施"⟩
theorem rule_b731d81dfe0d_35 (e : Evidence) :
    review check_b731d81dfe0d_35 e = .complete ↔ fulfilled check_b731d81dfe0d_35 e :=
  complete_iff check_b731d81dfe0d_35 e
example : tests check_b731d81dfe0d_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第十六条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照有关规定设置、使用大气污染物排放口。
依指定依据办理
-/
def check_2de1d706e95b_16 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照有关规定", "设置、使用大气污染物排放口"⟩
theorem rule_2de1d706e95b_16 (e : Evidence) :
    review check_2de1d706e95b_16 e = .complete ↔ fulfilled check_2de1d706e95b_16 e :=
  complete_iff check_2de1d706e95b_16 e
example : tests check_2de1d706e95b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_2de1d706e95b_20 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_2de1d706e95b_20 (e : Evidence) :
    review check_2de1d706e95b_20 e = .complete ↔ fulfilled check_2de1d706e95b_20 e :=
  complete_iff check_2de1d706e95b_20 e
example : tests check_2de1d706e95b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十五条（节选）　道路挖掘施工完成后应当及时恢复路面；
及时办理
-/
def check_2de1d706e95b_35 : Rule := ⟨.time, "道路挖掘施工完成后", "及时", "恢复路面"⟩
theorem rule_2de1d706e95b_35 (e : Evidence) :
    review check_2de1d706e95b_35 e = .complete ↔ fulfilled check_2de1d706e95b_35 e :=
  complete_iff check_2de1d706e95b_35 e
example : tests check_2de1d706e95b_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十九条（节选）　绿化和养护施工结束后应当及时清理现场。
及时办理
-/
def check_2de1d706e95b_39 : Rule := ⟨.time, "绿化和养护施工结束后", "及时", "清理现场"⟩
theorem rule_2de1d706e95b_39 (e : Evidence) :
    review check_2de1d706e95b_39 e = .complete ↔ fulfilled check_2de1d706e95b_39 e :=
  complete_iff check_2de1d706e95b_39 e
example : tests check_2de1d706e95b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第十六条（节选）　取得客运出租汽车经营许可的网约车经营者，应当按照有关规定向相应的客运出租汽车管理机构申请核发道路运输证。
依指定依据办理
-/
def check_b8e5cba23f30_16 : Rule := ⟨.basis, "取得客运出租汽车经营许可的网约车经营者，", "按照有关规定", "向相应的客运出租汽车管理机构申请核发道路运输证"⟩
theorem rule_b8e5cba23f30_16 (e : Evidence) :
    review check_b8e5cba23f30_16 e = .complete ↔ fulfilled check_b8e5cba23f30_16 e :=
  complete_iff check_b8e5cba23f30_16 e
example : tests check_b8e5cba23f30_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第八条（节选）　用人单位应当按时足额发放劳动者工资，
按时办理
-/
def check_3aa9a383fe68_8 : Rule := ⟨.time, "用人单位", "按时", "足额发放劳动者工资"⟩
theorem rule_3aa9a383fe68_8 (e : Evidence) :
    review check_3aa9a383fe68_8 e = .complete ↔ fulfilled check_3aa9a383fe68_8 e :=
  complete_iff check_3aa9a383fe68_8 e
example : tests check_3aa9a383fe68_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十七条（节选）　劳动者患病或者非因工负伤停止工作的，在规定的医疗期内，用人单位应当按照有关规定支付劳动者病假工资。
依指定依据办理
-/
def check_3aa9a383fe68_27 : Rule := ⟨.basis, "劳动者患病或者非因工负伤停止工作的，在规定的医疗期内，用人单位", "按照有关规定", "支付劳动者病假工资"⟩
theorem rule_3aa9a383fe68_27 (e : Evidence) :
    review check_3aa9a383fe68_27 e = .complete ↔ fulfilled check_3aa9a383fe68_27 e :=
  complete_iff check_3aa9a383fe68_27 e
example : tests check_3aa9a383fe68_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十三条（节选）　志愿者组织应当及时对是否提供服务给予答复。
及时办理
-/
def check_1c29325dfb70_23 : Rule := ⟨.time, "志愿者组织", "及时", "对是否提供服务给予答复"⟩
theorem rule_1c29325dfb70_23 (e : Evidence) :
    review check_1c29325dfb70_23 e = .complete ↔ fulfilled check_1c29325dfb70_23 e :=
  complete_iff check_1c29325dfb70_23 e
example : tests check_1c29325dfb70_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第二十六条（节选）　发生突发事件或者旅游安全事故时，旅游经营者和旅游从业人员应当立即采取必要的救助和处置措施，
立即办理
-/
def check_16951e37d460_26 : Rule := ⟨.time, "发生突发事件或者旅游安全事故时，旅游经营者和旅游从业人员", "立即", "采取必要的救助和处置措施"⟩
theorem rule_16951e37d460_26 (e : Evidence) :
    review check_16951e37d460_26 e = .complete ↔ fulfilled check_16951e37d460_26 e :=
  complete_iff check_16951e37d460_26 e
example : tests check_16951e37d460_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第二十九条（节选）　因突发性事件、公共卫生事件，造成或者可能造成水源保护区水污染的责任单位和个人，应当立即采取应急措施，
立即办理
-/
def check_846d07661d62_29 : Rule := ⟨.time, "因突发性事件、公共卫生事件，造成或者可能造成水源保护区水污染的责任单位和个人，", "立即", "采取应急措施"⟩
theorem rule_846d07661d62_29 (e : Evidence) :
    review check_846d07661d62_29 e = .complete ↔ fulfilled check_846d07661d62_29 e :=
  complete_iff check_846d07661d62_29 e
example : tests check_846d07661d62_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第七条（节选）　市、县（市、区）人民政府及相关部门应当定期清理和废除妨碍统一市场和公平竞争的政策。
周期办理
-/
def check_f4e1f81339bd_7 : Rule := ⟨.period, "市、县（市、区）人民政府及相关部门", "定期", "清理和废除妨碍统一市场和公平竞争的政策"⟩
theorem rule_f4e1f81339bd_7 (e : Evidence) :
    review check_f4e1f81339bd_7 e = .complete ↔ fulfilled check_f4e1f81339bd_7 e :=
  complete_iff check_f4e1f81339bd_7 e
example : tests check_f4e1f81339bd_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第九条（节选）　市、县（市、区）人民政府应当定期组织开展民营经济发展环境评价和相关政策落实情况的检查评估，
周期办理
-/
def check_f4e1f81339bd_9 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "组织开展民营经济发展环境评价和相关政策落实情况的检查评估"⟩
theorem rule_f4e1f81339bd_9 (e : Evidence) :
    review check_f4e1f81339bd_9 e = .complete ↔ fulfilled check_f4e1f81339bd_9 e :=
  complete_iff check_f4e1f81339bd_9 e
example : tests check_f4e1f81339bd_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十四条（节选）　市、县（市、区）人民政府应当及时研究、协调处理民营经济组织融资问题，
及时办理
-/
def check_f4e1f81339bd_14 : Rule := ⟨.time, "市、县（市、区）人民政府", "及时", "研究、协调处理民营经济组织融资问题"⟩
theorem rule_f4e1f81339bd_14 (e : Evidence) :
    review check_f4e1f81339bd_14 e = .complete ↔ fulfilled check_f4e1f81339bd_14 e :=
  complete_iff check_f4e1f81339bd_14 e
example : tests check_f4e1f81339bd_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十八条（节选）　城市轨道交通、隧道的经营、管理单位应当定期检查通风、排烟等消防设施，
周期办理
-/
def check_30b2145e9465_18 : Rule := ⟨.period, "城市轨道交通、隧道的经营、管理单位", "定期", "检查通风、排烟等消防设施"⟩
theorem rule_30b2145e9465_18 (e : Evidence) :
    review check_30b2145e9465_18 e = .complete ↔ fulfilled check_30b2145e9465_18 e :=
  complete_iff check_30b2145e9465_18 e
example : tests check_30b2145e9465_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第四十二条（节选）　国家综合性消防救援队、专职消防队接到火灾或者其他灾害事故报警后，应当立即赶赴现场，
立即办理
-/
def check_30b2145e9465_42 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队接到火灾或者其他灾害事故报警后，", "立即", "赶赴现场"⟩
theorem rule_30b2145e9465_42 (e : Evidence) :
    review check_30b2145e9465_42 e = .complete ↔ fulfilled check_30b2145e9465_42 e :=
  complete_iff check_30b2145e9465_42 e
example : tests check_30b2145e9465_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第五十条（节选）　机关、团体、企业、事业等单位应当按照法律、法规的规定加强职工消防安全教育。
依指定依据办理
-/
def check_30b2145e9465_50 : Rule := ⟨.basis, "机关、团体、企业、事业等单位", "按照法律、法规的规定", "加强职工消防安全教育"⟩
theorem rule_30b2145e9465_50 (e : Evidence) :
    review check_30b2145e9465_50 e = .complete ↔ fulfilled check_30b2145e9465_50 e :=
  complete_iff check_30b2145e9465_50 e
example : tests check_30b2145e9465_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第十二条（节选）　发展改革行政部门应当会同燃气管理、安全监管、公安消防等相关部门制定燃气应急储备方案，
会同办理
-/
def check_e1db376a4822_12 : Rule := ⟨.joint, "发展改革行政部门", "会同燃气管理、安全监管、公安消防等相关部门", "制定燃气应急储备方案"⟩
theorem rule_e1db376a4822_12 (e : Evidence) :
    review check_e1db376a4822_12 e = .complete ↔ fulfilled check_e1db376a4822_12 e :=
  complete_iff check_e1db376a4822_12 e
example : tests check_e1db376a4822_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第二十一条（节选）　用户应当按时缴纳燃气费用，
按时办理
-/
def check_e1db376a4822_21 : Rule := ⟨.time, "用户", "按时", "缴纳燃气费用"⟩
theorem rule_e1db376a4822_21 (e : Evidence) :
    review check_e1db376a4822_21 e = .complete ↔ fulfilled check_e1db376a4822_21 e :=
  complete_iff check_e1db376a4822_21 e
example : tests check_e1db376a4822_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第二十二条（节选）　燃气管道设施应当定期巡查、维护、更新。
周期办理
-/
def check_e1db376a4822_22 : Rule := ⟨.period, "燃气管道设施", "定期", "巡查、维护、更新"⟩
theorem rule_e1db376a4822_22 (e : Evidence) :
    review check_e1db376a4822_22 e = .complete ↔ fulfilled check_e1db376a4822_22 e :=
  complete_iff check_e1db376a4822_22 e
example : tests check_e1db376a4822_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第二十五条（节选）　市燃气管理部门应当定期向社会公布符合国家标准、适合当地气源的燃气器具产品目录。
周期办理
-/
def check_e1db376a4822_25 : Rule := ⟨.period, "市燃气管理部门", "定期", "向社会公布符合国家标准、适合当地气源的燃气器具产品目录"⟩
theorem rule_e1db376a4822_25 (e : Evidence) :
    review check_e1db376a4822_25 e = .complete ↔ fulfilled check_e1db376a4822_25 e :=
  complete_iff check_e1db376a4822_25 e
example : tests check_e1db376a4822_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十二条（节选）　市爱卫会应当及时向社会公布卫生创建与健康建设结果，
及时办理
-/
def check_52a38d29d67c_32 : Rule := ⟨.time, "市爱卫会", "及时", "向社会公布卫生创建与健康建设结果"⟩
theorem rule_52a38d29d67c_32 (e : Evidence) :
    review check_52a38d29d67c_32 e = .complete ↔ fulfilled check_52a38d29d67c_32 e :=
  complete_iff check_52a38d29d67c_32 e
example : tests check_52a38d29d67c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十七条（节选）　专业运营单位应当及时采取措施，
及时办理
-/
def check_d9b6de488bcc_27 : Rule := ⟨.time, "专业运营单位", "及时", "采取措施"⟩
theorem rule_d9b6de488bcc_27 (e : Evidence) :
    review check_d9b6de488bcc_27 e = .complete ↔ fulfilled check_d9b6de488bcc_27 e :=
  complete_iff check_d9b6de488bcc_27 e
example : tests check_d9b6de488bcc_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五十一条（节选）　建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主应当及时采取修缮以及其他消除危险的安全治理措施。
及时办理
-/
def check_d9b6de488bcc_51 : Rule := ⟨.time, "建筑物专有部分存在安全隐患，危及公共利益或者他人合法权益的，相关业主", "及时", "采取修缮以及其他消除危险的安全治理措施"⟩
theorem rule_d9b6de488bcc_51 (e : Evidence) :
    review check_d9b6de488bcc_51 e = .complete ↔ fulfilled check_d9b6de488bcc_51 e :=
  complete_iff check_d9b6de488bcc_51 e
example : tests check_d9b6de488bcc_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三十一条（节选）　知识产权行政管理部门查处知识产权违法行为，对涉嫌犯罪的，应当及时移送司法机关，
及时办理
-/
def check_6932ab7639aa_31 : Rule := ⟨.time, "知识产权行政管理部门查处知识产权违法行为，对涉嫌犯罪的，", "及时", "移送司法机关"⟩
theorem rule_6932ab7639aa_31 (e : Evidence) :
    review check_6932ab7639aa_31 e = .complete ↔ fulfilled check_6932ab7639aa_31 e :=
  complete_iff check_6932ab7639aa_31 e
example : tests check_6932ab7639aa_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十七条（节选）　晋宁区人民政府对石寨山大遗址保护范围和建设控制地带内危害文物安全、与石寨山大遗址历史风貌不相协调的建（构）筑物，应当及时调查处理；
及时办理
-/
def check_f78206499c73_17 : Rule := ⟨.time, "晋宁区人民政府对石寨山大遗址保护范围和建设控制地带内危害文物安全、与石寨山大遗址历史风貌不相协调的建（构）筑物，", "及时", "调查处理"⟩
theorem rule_f78206499c73_17 (e : Evidence) :
    review check_f78206499c73_17 e = .complete ↔ fulfilled check_f78206499c73_17 e :=
  complete_iff check_f78206499c73_17 e
example : tests check_f78206499c73_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第六条（节选）　石林风景名胜区的规划应当按照国务院《风景名胜区条例》及相关法律、法规的规定编制审批。
依指定依据办理
-/
def check_55771e4f3040_6 : Rule := ⟨.basis, "石林风景名胜区的规划", "按照国务院《风景名胜区条例》及相关法律、法规的规定", "编制审批"⟩
theorem rule_55771e4f3040_6 (e : Evidence) :
    review check_55771e4f3040_6 e = .complete ↔ fulfilled check_55771e4f3040_6 e :=
  complete_iff check_55771e4f3040_6 e
example : tests check_55771e4f3040_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第二十条（节选）　施工结束后应当及时清理场地，
及时办理
-/
def check_55771e4f3040_20 : Rule := ⟨.time, "施工结束后", "及时", "清理场地"⟩
theorem rule_55771e4f3040_20 (e : Evidence) :
    review check_55771e4f3040_20 e = .complete ↔ fulfilled check_55771e4f3040_20 e :=
  complete_iff check_55771e4f3040_20 e
example : tests check_55771e4f3040_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第二十八条（节选）　医药机构申请成为定点单位的，医疗保障经办机构应当按照有关规定对其进行评估，
依指定依据办理
-/
def check_b32455d340b4_28 : Rule := ⟨.basis, "医药机构申请成为定点单位的，医疗保障经办机构", "按照有关规定", "对其进行评估"⟩
theorem rule_b32455d340b4_28 (e : Evidence) :
    review check_b32455d340b4_28 e = .complete ↔ fulfilled check_b32455d340b4_28 e :=
  complete_iff check_b32455d340b4_28 e
example : tests check_b32455d340b4_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第五十二条（节选）　接到投诉、举报的部门应当及时核实情况并依法处理。
及时办理
-/
def check_5e3c948f57b0_52 : Rule := ⟨.time, "接到投诉、举报的部门", "及时", "核实情况并依法处理"⟩
theorem rule_5e3c948f57b0_52 (e : Evidence) :
    review check_5e3c948f57b0_52 e = .complete ↔ fulfilled check_5e3c948f57b0_52 e :=
  complete_iff check_5e3c948f57b0_52 e
example : tests check_5e3c948f57b0_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十七条（节选）　对国家规定有淘汰期限的用能产品、设备、生产工艺，市、县（市、区）节能行政主管部门应当会同相关部门制定淘汰计划，
会同办理
-/
def check_961704906fb9_17 : Rule := ⟨.joint, "对国家规定有淘汰期限的用能产品、设备、生产工艺，市、县（市、区）节能行政主管部门", "会同相关部门", "制定淘汰计划"⟩
theorem rule_961704906fb9_17 (e : Evidence) :
    review check_961704906fb9_17 e = .complete ↔ fulfilled check_961704906fb9_17 e :=
  complete_iff check_961704906fb9_17 e
example : tests check_961704906fb9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十三条（节选）　车辆发生故障或者在道路上散落物品，妨碍其他车辆正常通行的，当事人应当及时排除妨碍。
及时办理
-/
def check_fbea430a187b_53 : Rule := ⟨.time, "车辆发生故障或者在道路上散落物品，妨碍其他车辆正常通行的，当事人", "及时", "排除妨碍"⟩
theorem rule_fbea430a187b_53 (e : Evidence) :
    review check_fbea430a187b_53 e = .complete ↔ fulfilled check_fbea430a187b_53 e :=
  complete_iff check_fbea430a187b_53 e
example : tests check_fbea430a187b_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
