import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十七条（节选）　接到报请的人民政府或者上级主管部门应当及时对诉求进行分析研判，
及时办理
-/
def check_1880feb9a82f_27 : Rule := ⟨.time, "接到报请的人民政府或者上级主管部门", "及时", "对诉求进行分析研判"⟩
theorem rule_1880feb9a82f_27 (e : Evidence) :
    review check_1880feb9a82f_27 e = .complete ↔ fulfilled check_1880feb9a82f_27 e :=
  complete_iff check_1880feb9a82f_27 e
example : tests check_1880feb9a82f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十一条（节选）　市、县级人民政府或者行业主管部门应当及时对诉求进行分析研判，
及时办理
-/
def check_1880feb9a82f_31 : Rule := ⟨.time, "市、县级人民政府或者行业主管部门", "及时", "对诉求进行分析研判"⟩
theorem rule_1880feb9a82f_31 (e : Evidence) :
    review check_1880feb9a82f_31 e = .complete ↔ fulfilled check_1880feb9a82f_31 e :=
  complete_iff check_1880feb9a82f_31 e
example : tests check_1880feb9a82f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十三条（节选）　在对诉求数据进行动态监测过程中，发现可能发生突发事件的情况或者风险，应当及时向有关单位发出风险预警，
及时办理
-/
def check_1880feb9a82f_43 : Rule := ⟨.time, "在对诉求数据进行动态监测过程中，发现可能发生突发事件的情况或者风险，", "及时", "向有关单位发出风险预警"⟩
theorem rule_1880feb9a82f_43 (e : Evidence) :
    review check_1880feb9a82f_43 e = .complete ↔ fulfilled check_1880feb9a82f_43 e :=
  complete_iff check_1880feb9a82f_43 e
example : tests check_1880feb9a82f_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十六条（节选）　市、县（市）区人民政府应当定期发布企业科技进步项目指南，
周期办理
-/
def check_e5b6c16f48c5_26 : Rule := ⟨.period, "市、县（市）区人民政府", "定期", "发布企业科技进步项目指南"⟩
theorem rule_e5b6c16f48c5_26 (e : Evidence) :
    review check_e5b6c16f48c5_26 e = .complete ↔ fulfilled check_e5b6c16f48c5_26 e :=
  complete_iff check_e5b6c16f48c5_26 e
example : tests check_e5b6c16f48c5_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第八条（节选）　市、县级人民政府旅游主管部门应当会同相关部门编制全域旅游发展规划，
会同办理
-/
def check_7d91180beef9_8 : Rule := ⟨.joint, "市、县级人民政府旅游主管部门", "会同相关部门", "编制全域旅游发展规划"⟩
theorem rule_7d91180beef9_8 (e : Evidence) :
    review check_7d91180beef9_8 e = .complete ↔ fulfilled check_7d91180beef9_8 e :=
  complete_iff check_7d91180beef9_8 e
example : tests check_7d91180beef9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十条（节选）　县（市）区人民政府应当按照国家规定建设公共健身设施，
依指定依据办理
-/
def check_3a09da08384f_20 : Rule := ⟨.basis, "县（市）区人民政府", "按照国家规定", "建设公共健身设施"⟩
theorem rule_3a09da08384f_20 (e : Evidence) :
    review check_3a09da08384f_20 e = .complete ↔ fulfilled check_3a09da08384f_20 e :=
  complete_iff check_3a09da08384f_20 e
example : tests check_3a09da08384f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十三条（节选）　动物诊疗活动中产生的废弃物应当按照国家有关规定进行妥善处理。
依指定依据办理
-/
def check_95c68c1d4b17_23 : Rule := ⟨.basis, "动物诊疗活动中产生的废弃物", "按照国家有关规定", "进行妥善处理"⟩
theorem rule_95c68c1d4b17_23 (e : Evidence) :
    review check_95c68c1d4b17_23 e = .complete ↔ fulfilled check_95c68c1d4b17_23 e :=
  complete_iff check_95c68c1d4b17_23 e
example : tests check_95c68c1d4b17_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十八条（节选）　养犬人、诊疗机构和其他居民发现狂犬或者发现犬只患有疑似狂犬病等传染性疾病时，应当立即报告当地公安机关、农业农村部门或者动物疫病预防控制机构，
立即办理
-/
def check_95c68c1d4b17_28 : Rule := ⟨.time, "养犬人、诊疗机构和其他居民发现狂犬或者发现犬只患有疑似狂犬病等传染性疾病时，", "立即", "报告当地公安机关、农业农村部门或者动物疫病预防控制机构"⟩
theorem rule_95c68c1d4b17_28 (e : Evidence) :
    review check_95c68c1d4b17_28 e = .complete ↔ fulfilled check_95c68c1d4b17_28 e :=
  complete_iff check_95c68c1d4b17_28 e
example : tests check_95c68c1d4b17_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十四条（节选）　立法计划通过或者调整后应当及时报送省人大常委会。
及时办理
-/
def check_f42f8f9dbd44_14 : Rule := ⟨.time, "立法计划通过或者调整后", "及时", "报送省人大常委会"⟩
theorem rule_f42f8f9dbd44_14 (e : Evidence) :
    review check_f42f8f9dbd44_14 e = .complete ↔ fulfilled check_f42f8f9dbd44_14 e :=
  complete_iff check_f42f8f9dbd44_14 e
example : tests check_f42f8f9dbd44_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十三条（节选）　城乡规划主管部门、县级以上人民政府确定的城乡规划执法部门和其他有关部门、镇乡人民政府，对举报或者控告应当及时受理并组织核查、处理，
及时办理
-/
def check_67ab0d795a1d_13 : Rule := ⟨.time, "城乡规划主管部门、县级以上人民政府确定的城乡规划执法部门和其他有关部门、镇乡人民政府，对举报或者控告", "及时", "受理并组织核查、处理"⟩
theorem rule_67ab0d795a1d_13 (e : Evidence) :
    review check_67ab0d795a1d_13 e = .complete ↔ fulfilled check_67ab0d795a1d_13 e :=
  complete_iff check_67ab0d795a1d_13 e
example : tests check_67ab0d795a1d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第十五条（节选）　对具有重要价值的工业遗产应当及时公布为相应级别的文物保护单位和历史建筑。
及时办理
-/
def check_ea45c1d5c9d0_15 : Rule := ⟨.time, "对具有重要价值的工业遗产", "及时", "公布为相应级别的文物保护单位和历史建筑"⟩
theorem rule_ea45c1d5c9d0_15 (e : Evidence) :
    review check_ea45c1d5c9d0_15 e = .complete ↔ fulfilled check_ea45c1d5c9d0_15 e :=
  complete_iff check_ea45c1d5c9d0_15 e
example : tests check_ea45c1d5c9d0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十条（节选）　志愿服务组织应当向社会公示其服务范围和联系方式。
社会公开
-/
def check_871dc37d252a_20 : Rule := ⟨.publicNotice, "志愿服务组织", "向社会", "公示其服务范围和联系方式"⟩
theorem rule_871dc37d252a_20 (e : Evidence) :
    review check_871dc37d252a_20 e = .complete ↔ fulfilled check_871dc37d252a_20 e :=
  complete_iff check_871dc37d252a_20 e
example : tests check_871dc37d252a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第十条（节选）　市民政部门应当定期对截瘫疗养院的保护利用进行检查、评估，
周期办理
-/
def check_b49eaeb42fd1_10 : Rule := ⟨.period, "市民政部门", "定期", "对截瘫疗养院的保护利用进行检查、评估"⟩
theorem rule_b49eaeb42fd1_10 (e : Evidence) :
    review check_b49eaeb42fd1_10 e = .complete ↔ fulfilled check_b49eaeb42fd1_10 e :=
  complete_iff check_b49eaeb42fd1_10 e
example : tests check_b49eaeb42fd1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十七条（节选）　专门档案馆、县（市、区）综合档案馆和单位档案机构，应当定期向市综合档案馆报送档案资料目录。
周期办理
-/
def check_1ee9238dac74_17 : Rule := ⟨.period, "专门档案馆、县（市、区）综合档案馆和单位档案机构，", "定期", "向市综合档案馆报送档案资料目录"⟩
theorem rule_1ee9238dac74_17 (e : Evidence) :
    review check_1ee9238dac74_17 e = .complete ↔ fulfilled check_1ee9238dac74_17 e :=
  complete_iff check_1ee9238dac74_17 e
example : tests check_1ee9238dac74_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十条（节选）　矿山企业是矿山环境保护与修复治理的责任主体，应当根据国家有关规定编制矿山生态环境保护与恢复治理、矿山地质环境保护与土地复垦、水土保持等方案，
依指定依据办理
-/
def check_f9474c35c808_20 : Rule := ⟨.basis, "矿山企业是矿山环境保护与修复治理的责任主体，", "根据国家有关规定", "编制矿山生态环境保护与恢复治理、矿山地质环境保护与土地复垦、水土保持等方案"⟩
theorem rule_f9474c35c808_20 (e : Evidence) :
    review check_f9474c35c808_20 e = .complete ↔ fulfilled check_f9474c35c808_20 e :=
  complete_iff check_f9474c35c808_20 e
example : tests check_f9474c35c808_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第二十六条（节选）　在协商开始的五个工作日之前，企业方应当如实向职工方协商代表提供企业经营状况和相关财务报表等资料。
如实提供
-/
def check_eebbfd0624f9_26 : Rule := ⟨.truthful, "在协商开始的五个工作日之前，企业方", "如实", "向职工方协商代表提供企业经营状况和相关财务报表等资料"⟩
theorem rule_eebbfd0624f9_26 (e : Evidence) :
    review check_eebbfd0624f9_26 e = .complete ↔ fulfilled check_eebbfd0624f9_26 e :=
  complete_iff check_eebbfd0624f9_26 e
example : tests check_eebbfd0624f9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第六条（节选）　市、县级人民政府水行政主管部门应当会同社会信用信息工作主管部门建立健全节约用水信用管理制度，
会同办理
-/
def check_70c5c3eef338_6 : Rule := ⟨.joint, "市、县级人民政府水行政主管部门", "会同社会信用信息工作主管部门", "建立健全节约用水信用管理制度"⟩
theorem rule_70c5c3eef338_6 (e : Evidence) :
    review check_70c5c3eef338_6 e = .complete ↔ fulfilled check_70c5c3eef338_6 e :=
  complete_iff check_70c5c3eef338_6 e
example : tests check_70c5c3eef338_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第二十条（节选）　同城快递超过承诺时限三日、省内异地和省际快件超过承诺时限七日视为彻底延误快件，快递企业应当根据有关规定予以赔偿。
依指定依据办理
-/
def check_6489091798a8_20 : Rule := ⟨.basis, "同城快递超过承诺时限三日、省内异地和省际快件超过承诺时限七日视为彻底延误快件，快递企业", "根据有关规定", "予以赔偿"⟩
theorem rule_6489091798a8_20 (e : Evidence) :
    review check_6489091798a8_20 e = .complete ↔ fulfilled check_6489091798a8_20 e :=
  complete_iff check_6489091798a8_20 e
example : tests check_6489091798a8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四十条（节选）　自然灾害得到控制或者消除后，应当及时停止执行应急处置措施，
及时办理
-/
def check_bd806be771ec_40 : Rule := ⟨.time, "自然灾害得到控制或者消除后，", "及时", "停止执行应急处置措施"⟩
theorem rule_bd806be771ec_40 (e : Evidence) :
    review check_bd806be771ec_40 e = .complete ↔ fulfilled check_bd806be771ec_40 e :=
  complete_iff check_bd806be771ec_40 e
example : tests check_bd806be771ec_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十八条（节选）　已建成的建设工程，未采取抗震设防措施的或者抗震设防措施未达到抗震设防要求的，应当按照国家、省、市有关规定进行抗震性能鉴定，
依指定依据办理
-/
def check_514c960d3cd1_28 : Rule := ⟨.basis, "已建成的建设工程，未采取抗震设防措施的或者抗震设防措施未达到抗震设防要求的，", "按照国家、省、市有关规定", "进行抗震性能鉴定"⟩
theorem rule_514c960d3cd1_28 (e : Evidence) :
    review check_514c960d3cd1_28 e = .complete ↔ fulfilled check_514c960d3cd1_28 e :=
  complete_iff check_514c960d3cd1_28 e
example : tests check_514c960d3cd1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第四十五条（节选）　机关、事业单位应当定期组织地震应急疏散、逃生自救、互救演练。
周期办理
-/
def check_514c960d3cd1_45 : Rule := ⟨.period, "机关、事业单位", "定期", "组织地震应急疏散、逃生自救、互救演练"⟩
theorem rule_514c960d3cd1_45 (e : Evidence) :
    review check_514c960d3cd1_45 e = .complete ↔ fulfilled check_514c960d3cd1_45 e :=
  complete_iff check_514c960d3cd1_45 e
example : tests check_514c960d3cd1_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第八条（节选）　接到预警信息的各级人民政府及街道办事处、村（居）民委员会以及网格员等各级监测报告主体，应当及时进行核实反馈有关情况，
及时办理
-/
def check_81ba530044de_8 : Rule := ⟨.time, "接到预警信息的各级人民政府及街道办事处、村（居）民委员会以及网格员等各级监测报告主体，", "及时", "进行核实反馈有关情况"⟩
theorem rule_81ba530044de_8 (e : Evidence) :
    review check_81ba530044de_8 e = .complete ↔ fulfilled check_81ba530044de_8 e :=
  complete_iff check_81ba530044de_8 e
example : tests check_81ba530044de_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十三条（节选）　公安机关对实施不良行为的未成年人，应当及时制止、对其进行法治教育，
及时办理
-/
def check_81ba530044de_23 : Rule := ⟨.time, "公安机关对实施不良行为的未成年人，", "及时", "制止、对其进行法治教育"⟩
theorem rule_81ba530044de_23 (e : Evidence) :
    review check_81ba530044de_23 e = .complete ↔ fulfilled check_81ba530044de_23 e :=
  complete_iff check_81ba530044de_23 e
example : tests check_81ba530044de_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
