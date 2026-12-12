import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第八条（节选）　本市仲裁机构应当按照不同专业、地域等类别设立仲裁员名册。
遵照依据核对
-/
def check_30f6a0731878_8 : Rule := ⟨"本市仲裁机构", .source, "按照", "不同专业、地域等类别", "设立仲裁员名册"⟩
theorem rule_30f6a0731878_8 (e : Evidence) :
    review check_30f6a0731878_8 e = .met ↔ fulfilled check_30f6a0731878_8 e :=
  met_iff check_30f6a0731878_8 e
example : tests check_30f6a0731878_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第三十八条（节选）　知识城管委会应当根据知识城产业发展需要，为企业跨国经营提供政策指引和信息咨询、技能培训等配套服务。
遵照依据核对
-/
def check_49c462488d24_38 : Rule := ⟨"知识城管委会", .source, "根据", "知识城产业发展需要", "为企业跨国经营提供政策指引和信息咨询、技能培训等配套服务"⟩
theorem rule_49c462488d24_38 (e : Evidence) :
    review check_49c462488d24_38 e = .met ↔ fulfilled check_49c462488d24_38 e :=
  met_iff check_49c462488d24_38 e
example : tests check_49c462488d24_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十六条（节选）　知识城管委会应当采取资助、奖励等措施，支持知识城的企业、高等院校、科研院所等主体建立先进标准化体系，
明示途径核对
-/
def check_49c462488d24_56 : Rule := ⟨"知识城管委会", .means, "采取", "资助、奖励等措施", "支持知识城的企业、高等院校、科研院所等主体建立先进标准化体系"⟩
theorem rule_49c462488d24_56 (e : Evidence) :
    review check_49c462488d24_56 e = .met ↔ fulfilled check_49c462488d24_56 e :=
  met_iff check_49c462488d24_56 e
example : tests check_49c462488d24_56 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二十三条（节选）　代表所在单位和其他社会组织应当按照法律、法规的规定，为市人民代表大会代表提出议案的调查研究提供保障。
遵照依据核对
-/
def check_9fcdfb0695fa_23 : Rule := ⟨"代表所在单位和其他社会组织", .source, "按照", "法律、法规的规定", "为市人民代表大会代表提出议案的调查研究提供保障"⟩
theorem rule_9fcdfb0695fa_23 (e : Evidence) :
    review check_9fcdfb0695fa_23 e = .met ↔ fulfilled check_9fcdfb0695fa_23 e :=
  met_iff check_9fcdfb0695fa_23 e
example : tests check_9fcdfb0695fa_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第三十八条（节选）　市、区人民政府应当根据平战转换行动方案，组织、协调、指导、监督平战转换工作。
遵照依据核对
-/
def check_12a0c7c9fe66_38 : Rule := ⟨"市、区人民政府", .source, "根据", "平战转换行动方案", "组织、协调、指导、监督平战转换工作"⟩
theorem rule_12a0c7c9fe66_38 (e : Evidence) :
    review check_12a0c7c9fe66_38 e = .met ↔ fulfilled check_12a0c7c9fe66_38 e :=
  met_iff check_12a0c7c9fe66_38 e
example : tests check_12a0c7c9fe66_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十二条（节选）　市、区人民政府应当依照《重大行政决策程序暂行条例》等规定，对重大行政决策的实施情况组织决策后评估。
遵照依据核对
-/
def check_d6ee9170b8fc_32 : Rule := ⟨"市、区人民政府", .source, "依照", "《重大行政决策程序暂行条例》等规定", "对重大行政决策的实施情况组织决策后评估"⟩
theorem rule_d6ee9170b8fc_32 (e : Evidence) :
    review check_d6ee9170b8fc_32 e = .met ↔ fulfilled check_d6ee9170b8fc_32 e :=
  met_iff check_d6ee9170b8fc_32 e
example : tests check_d6ee9170b8fc_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十六条（节选）　市、区人民政府各行政管理部门应当根据信息采集规范的规定，采集基础信息资源库的信息，
遵照依据核对
-/
def check_ee33a9bef93f_46 : Rule := ⟨"市、区人民政府各行政管理部门", .source, "根据", "信息采集规范的规定", "采集基础信息资源库的信息"⟩
theorem rule_ee33a9bef93f_46 (e : Evidence) :
    review check_ee33a9bef93f_46 e = .met ↔ fulfilled check_ee33a9bef93f_46 e :=
  met_iff check_ee33a9bef93f_46 e
example : tests check_ee33a9bef93f_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第九条（节选）　文化行政主管部门、公共图书馆等行政管理部门和单位应当通过各种形式组织开展全民阅读推广活动。
明示途径核对
-/
def check_c0555304d246_9 : Rule := ⟨"文化行政主管部门、公共图书馆等行政管理部门和单位", .means, "通过", "各种形式", "组织开展全民阅读推广活动"⟩
theorem rule_c0555304d246_9 (e : Evidence) :
    review check_c0555304d246_9 e = .met ↔ fulfilled check_c0555304d246_9 e :=
  met_iff check_c0555304d246_9 e
example : tests check_c0555304d246_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十九条（节选）　公共图书馆应当通过推荐优秀读物、组织读书会、开展阅读辅导等形式，面向社会公众、重点面向少年儿童和青年倡导、推广阅读。
明示途径核对
-/
def check_c0555304d246_39 : Rule := ⟨"公共图书馆", .means, "通过", "推荐优秀读物、组织读书会、开展阅读辅导等形式", "面向社会公众、重点面向少年儿童和青年倡导、推广阅读"⟩
theorem rule_c0555304d246_39 (e : Evidence) :
    review check_c0555304d246_39 e = .met ↔ fulfilled check_c0555304d246_39 e :=
  met_iff check_c0555304d246_39 e
example : tests check_c0555304d246_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第二十四条（节选）　风景名胜公园、历史名园、纪念性公园以及对景观有较高要求的公园，周边建（构）筑物的高度、色彩以及建筑风格等应当与公园景观相协调。
协调关系核对
-/
def check_7f49e8eb3eca_24 : Rule := ⟨"风景名胜公园、历史名园、纪念性公园以及对景观有较高要求的公园，周边建（构）筑物的高度、色彩以及建筑风格等", .relation, "与", "公园景观", "相协调"⟩
theorem rule_7f49e8eb3eca_24 (e : Evidence) :
    review check_7f49e8eb3eca_24 e = .met ↔ fulfilled check_7f49e8eb3eca_24 e :=
  met_iff check_7f49e8eb3eca_24 e
example : tests check_7f49e8eb3eca_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十二条（节选）　南沙新区应当采取措施建立和完善科技创新服务体系，
明示途径核对
-/
def check_2779f59e98d6_52 : Rule := ⟨"南沙新区", .means, "采取", "措施", "建立和完善科技创新服务体系"⟩
theorem rule_2779f59e98d6_52 (e : Evidence) :
    review check_2779f59e98d6_52 e = .met ↔ fulfilled check_2779f59e98d6_52 e :=
  met_iff check_2779f59e98d6_52 e
example : tests check_2779f59e98d6_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第二十条（节选）　博物馆应当通过多种方式，对本馆和本馆举办的陈列展览、社会教育等重要活动进行宣传，
明示途径核对
-/
def check_a7d4bffbd845_20 : Rule := ⟨"博物馆", .means, "通过", "多种方式", "对本馆和本馆举办的陈列展览、社会教育等重要活动进行宣传"⟩
theorem rule_a7d4bffbd845_20 (e : Evidence) :
    review check_a7d4bffbd845_20 e = .met ↔ fulfilled check_a7d4bffbd845_20 e :=
  met_iff check_a7d4bffbd845_20 e
example : tests check_a7d4bffbd845_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第十条（节选）　保护对象的认定和调整应当按照国家、省、市有关规定执行；
遵照依据核对
-/
def check_f9130055c8cc_10 : Rule := ⟨"保护对象的认定和调整", .source, "按照", "国家、省、市有关规定", "执行"⟩
theorem rule_f9130055c8cc_10 (e : Evidence) :
    review check_f9130055c8cc_10 e = .met ↔ fulfilled check_f9130055c8cc_10 e :=
  met_iff check_f9130055c8cc_10 e
example : tests check_f9130055c8cc_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十一条（节选）　房地产建设、销售单位发布的房地产广告中的地名应当与标准地名批准文件上的地名保持一致，
一致关系核对
-/
def check_0bddd17f4d7f_11 : Rule := ⟨"房地产建设、销售单位发布的房地产广告中的地名", .relation, "与", "标准地名批准文件上的地名", "保持一致"⟩
theorem rule_0bddd17f4d7f_11 (e : Evidence) :
    review check_0bddd17f4d7f_11 e = .met ↔ fulfilled check_0bddd17f4d7f_11 e :=
  met_iff check_0bddd17f4d7f_11 e
example : tests check_0bddd17f4d7f_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十三条（节选）　市规划和自然资源部门应当依照国土空间总体规划组织编制本市城中村改造专项规划和控制性详细规划。
遵照依据核对
-/
def check_b0f3d1000090_13 : Rule := ⟨"市规划和自然资源部门", .source, "依照", "国土空间总体规划", "组织编制本市城中村改造专项规划和控制性详细规划"⟩
theorem rule_b0f3d1000090_13 (e : Evidence) :
    review check_b0f3d1000090_13 e = .met ↔ fulfilled check_b0f3d1000090_13 e :=
  met_iff check_b0f3d1000090_13 e
example : tests check_b0f3d1000090_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第三十条（节选）　市、区人民政府应当采取措施引导流动商贩入场（室）从事合法经营。
明示途径核对
-/
def check_cc21165aaf13_30 : Rule := ⟨"市、区人民政府", .means, "采取", "措施", "引导流动商贩入场（室）从事合法经营"⟩
theorem rule_cc21165aaf13_30 (e : Evidence) :
    review check_cc21165aaf13_30 e = .met ↔ fulfilled check_cc21165aaf13_30 e :=
  met_iff check_cc21165aaf13_30 e
example : tests check_cc21165aaf13_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第十八条（节选）　市、区人民政府应当根据实际需要，将宗教活动场所建设纳入国土空间规划。
遵照依据核对
-/
def check_e73e734fcea9_18 : Rule := ⟨"市、区人民政府", .source, "根据", "实际需要", "将宗教活动场所建设纳入国土空间规划"⟩
theorem rule_e73e734fcea9_18 (e : Evidence) :
    review check_e73e734fcea9_18 e = .met ↔ fulfilled check_e73e734fcea9_18 e :=
  met_iff check_e73e734fcea9_18 e
example : tests check_e73e734fcea9_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二十七条（节选）　户外广告以及非广告的霓虹灯、标语、招牌、电子显示牌、灯箱等户外设施，应当按规定设置，
遵照依据核对
-/
def check_96bfb17d468d_27 : Rule := ⟨"户外广告以及非广告的霓虹灯、标语、招牌、电子显示牌、灯箱等户外设施，", .source, "按", "规定", "设置"⟩
theorem rule_96bfb17d468d_27 (e : Evidence) :
    review check_96bfb17d468d_27 e = .met ↔ fulfilled check_96bfb17d468d_27 e :=
  met_iff check_96bfb17d468d_27 e
example : tests check_96bfb17d468d_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十三条（节选）　改造、改建后的幼儿园，应当按照法定程序完成消防设计审查、质量监督和竣工验收手续，
遵照依据核对
-/
def check_9d783a2744d0_13 : Rule := ⟨"改造、改建后的幼儿园，", .source, "按照", "法定程序完成消防设计", "审查、质量监督和竣工验收手续"⟩
theorem rule_9d783a2744d0_13 (e : Evidence) :
    review check_9d783a2744d0_13 e = .met ↔ fulfilled check_9d783a2744d0_13 e :=
  met_iff check_9d783a2744d0_13 e
example : tests check_9d783a2744d0_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十二条（节选）　幼儿园应当按照幼儿园设置标准，足额配备工作人员。
遵照依据核对
-/
def check_9d783a2744d0_32 : Rule := ⟨"幼儿园", .source, "按照", "幼儿园设置标准", "足额配备工作人员"⟩
theorem rule_9d783a2744d0_32 (e : Evidence) :
    review check_9d783a2744d0_32 e = .met ↔ fulfilled check_9d783a2744d0_32 e :=
  met_iff check_9d783a2744d0_32 e
example : tests check_9d783a2744d0_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第六条（节选）　工会、共青团、妇联、残联、工商联和红十字会等群团组织应当结合各自职责，动员社会力量开展慈善活动。
结合情形核对
-/
def check_c057acaf272e_6 : Rule := ⟨"工会、共青团、妇联、残联、工商联和红十字会等群团组织", .circumstance, "结合", "各自职责", "动员社会力量开展慈善活动"⟩
theorem rule_c057acaf272e_6 (e : Evidence) :
    review check_c057acaf272e_6 e = .met ↔ fulfilled check_c057acaf272e_6 e :=
  met_iff check_c057acaf272e_6 e
example : tests check_c057acaf272e_6 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十九条（节选）　遗赠财产执行监督人应当依照约定，对遗赠财产的使用情况进行监督。
遵照依据核对
-/
def check_c057acaf272e_19 : Rule := ⟨"遗赠财产执行监督人", .source, "依照", "约定", "对遗赠财产的使用情况进行监督"⟩
theorem rule_c057acaf272e_19 (e : Evidence) :
    review check_c057acaf272e_19 e = .met ↔ fulfilled check_c057acaf272e_19 e :=
  met_iff check_c057acaf272e_19 e
example : tests check_c057acaf272e_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第七条（节选）　房屋使用人应当按照法律、法规、规章等规定以及合同约定，承担相应的房屋使用安全责任，
遵照依据核对
-/
def check_f9097eda5949_7 : Rule := ⟨"房屋使用人", .source, "按照", "法律、法规、规章等规定以及合同约定", "承担相应的房屋使用安全责任"⟩
theorem rule_f9097eda5949_7 (e : Evidence) :
    review check_f9097eda5949_7 e = .met ↔ fulfilled check_f9097eda5949_7 e :=
  met_iff check_f9097eda5949_7 e
example : tests check_f9097eda5949_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第九条（节选）　市、区人民政府应当通过融资综合信用服务平台，加强信用信息归集和查询共享，
明示途径核对
-/
def check_74a02a9f1691_9 : Rule := ⟨"市、区人民政府", .means, "通过", "融资综合信用服务平台", "加强信用信息归集和查询共享"⟩
theorem rule_74a02a9f1691_9 (e : Evidence) :
    review check_74a02a9f1691_9 e = .met ↔ fulfilled check_74a02a9f1691_9 e :=
  met_iff check_74a02a9f1691_9 e
example : tests check_74a02a9f1691_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十条（节选）　地方金融管理部门应当采取措施引导银行业金融机构和地方金融组织在风险可控的前提下，
明示途径核对
-/
def check_74a02a9f1691_10 : Rule := ⟨"地方金融管理部门", .means, "采取", "措施", "引导银行业金融机构和地方金融组织在风险可控的前提下"⟩
theorem rule_74a02a9f1691_10 (e : Evidence) :
    review check_74a02a9f1691_10 e = .met ↔ fulfilled check_74a02a9f1691_10 e :=
  met_iff check_74a02a9f1691_10 e
example : tests check_74a02a9f1691_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第十七条（节选）　数据交易场所应当按照国家、省有关规定，为数据交易提供相应基础设施和服务，
遵照依据核对
-/
def check_97846c2bffa8_17 : Rule := ⟨"数据交易场所", .source, "按照", "国家、省有关规定", "为数据交易提供相应基础设施和服务"⟩
theorem rule_97846c2bffa8_17 (e : Evidence) :
    review check_97846c2bffa8_17 e = .met ↔ fulfilled check_97846c2bffa8_17 e :=
  met_iff check_97846c2bffa8_17 e
example : tests check_97846c2bffa8_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十一条（节选）　编制森林公园总体规划，应当与土地利用总体规划和城市总体规划相衔接，
衔接关系核对
-/
def check_0b64f3448075_11 : Rule := ⟨"编制森林公园总体规划，", .relation, "与", "土地利用总体规划和城市总体规划", "相衔接"⟩
theorem rule_0b64f3448075_11 (e : Evidence) :
    review check_0b64f3448075_11 e = .met ↔ fulfilled check_0b64f3448075_11 e :=
  met_iff check_0b64f3448075_11 e
example : tests check_0b64f3448075_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第十五条（节选）　政府有关行政管理部门和残疾人联合会应当采取措施帮助残疾人接受康复医疗和康复训练，
明示途径核对
-/
def check_44d37c6babfb_15 : Rule := ⟨"政府有关行政管理部门和残疾人联合会", .means, "采取", "措施", "帮助残疾人接受康复医疗和康复训练"⟩
theorem rule_44d37c6babfb_15 (e : Evidence) :
    review check_44d37c6babfb_15 e = .met ↔ fulfilled check_44d37c6babfb_15 e :=
  met_iff check_44d37c6babfb_15 e
example : tests check_44d37c6babfb_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第九条（节选）　区水务行政主管部门以及有关行政管理部门应当依据市水资源专业规划和本区的管理需要，编制本行政区域水资源专业规划，
遵照依据核对
-/
def check_ec3525720597_9 : Rule := ⟨"区水务行政主管部门以及有关行政管理部门", .source, "依据", "市水资源专业规划和本区的管理需要", "编制本行政区域水资源专业规划"⟩
theorem rule_ec3525720597_9 (e : Evidence) :
    review check_ec3525720597_9 e = .met ↔ fulfilled check_ec3525720597_9 e :=
  met_iff check_ec3525720597_9 e
example : tests check_ec3525720597_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十三条（节选）　流溪河流域突发水污染事件时，市有关行政管理部门和流溪河流域内区人民政府应当按照本市突发环境事件应急预案的要求，立即启动水污染事故应急预案，
遵照依据核对
-/
def check_d74ff28c1361_33 : Rule := ⟨"流溪河流域突发水污染事件时，市有关行政管理部门和流溪河流域内区人民政府", .source, "按照", "本市突发环境事件应急预案的要求", "立即启动水污染事故应急预案"⟩
theorem rule_d74ff28c1361_33 (e : Evidence) :
    review check_d74ff28c1361_33 e = .met ↔ fulfilled check_d74ff28c1361_33 e :=
  met_iff check_d74ff28c1361_33 e
example : tests check_d74ff28c1361_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十三条（节选）　市城市管理行政主管部门应当根据城市交通状况，科学合理地确定生活垃圾的运输时间和路线，
遵照依据核对
-/
def check_b0306e9adc9d_23 : Rule := ⟨"市城市管理行政主管部门", .source, "根据", "城市交通状况", "科学合理地确定生活垃圾的运输时间和路线"⟩
theorem rule_b0306e9adc9d_23 (e : Evidence) :
    review check_b0306e9adc9d_23 e = .met ↔ fulfilled check_b0306e9adc9d_23 e :=
  met_iff check_b0306e9adc9d_23 e
example : tests check_b0306e9adc9d_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十二条（节选）　区城市管理行政主管部门应当采取资金扶持、技术指导等方式，统筹推进本区餐饮垃圾产生者以及有条件的居住区安装符合标准的餐饮垃圾、厨余垃圾处置装置，
明示途径核对
-/
def check_b0306e9adc9d_42 : Rule := ⟨"区城市管理行政主管部门", .means, "采取", "资金扶持、技术指导等方式", "统筹推进本区餐饮垃圾产生者以及有条件的居住区安装符合标准的餐饮垃圾、厨余垃圾处置装置"⟩
theorem rule_b0306e9adc9d_42 (e : Evidence) :
    review check_b0306e9adc9d_42 e = .met ↔ fulfilled check_b0306e9adc9d_42 e :=
  met_iff check_b0306e9adc9d_42 e
example : tests check_b0306e9adc9d_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第十一条（节选）　白云山风景名胜区内新建的工程项目，其布局、体量、造型和色彩等，必须与周围景观和环境相协调。
协调关系核对
-/
def check_3eb914793bf4_11 : Rule := ⟨"白云山风景名胜区内新建的工程项目，其布局、体量、造型和色彩等，", .relation, "与", "周围景观和环境", "相协调"⟩
theorem rule_3eb914793bf4_11 (e : Evidence) :
    review check_3eb914793bf4_11 e = .met ↔ fulfilled check_3eb914793bf4_11 e :=
  met_iff check_3eb914793bf4_11 e
example : tests check_3eb914793bf4_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十七条（节选）　市、区民政部门应当通过公益创投、慈善募捐和慈善信托等方式，引导社会资金投入社会工作服务。
明示途径核对
-/
def check_6b7cfa451e48_37 : Rule := ⟨"市、区民政部门", .means, "通过", "公益创投、慈善募捐和慈善信托等方式", "引导社会资金投入社会工作服务"⟩
theorem rule_6b7cfa451e48_37 (e : Evidence) :
    review check_6b7cfa451e48_37 e = .met ↔ fulfilled check_6b7cfa451e48_37 e :=
  met_iff check_6b7cfa451e48_37 e
example : tests check_6b7cfa451e48_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第九条（节选）　企业事业单位、人民团体和其他社会组织应当按照本市和本单位科普工作计划的安排，开展科普活动。
遵照依据核对
-/
def check_4b067e99f7ea_9 : Rule := ⟨"企业事业单位、人民团体和其他社会组织", .source, "按照", "本市和本单位科普工作计划的安排", "开展科普活动"⟩
theorem rule_4b067e99f7ea_9 (e : Evidence) :
    review check_4b067e99f7ea_9 e = .met ↔ fulfilled check_4b067e99f7ea_9 e :=
  met_iff check_4b067e99f7ea_9 e
example : tests check_4b067e99f7ea_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七条（节选）　市、区科学技术协会应当根据章程的要求，积极参与市、区科技创新政策的制定和规划的编制，
遵照依据核对
-/
def check_ff3556877d73_7 : Rule := ⟨"市、区科学技术协会", .source, "根据", "章程的要求", "积极参与市、区科技创新政策的制定和规划的编制"⟩
theorem rule_ff3556877d73_7 (e : Evidence) :
    review check_ff3556877d73_7 e = .met ↔ fulfilled check_ff3556877d73_7 e :=
  met_iff check_ff3556877d73_7 e
example : tests check_ff3556877d73_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第五条（节选）　政府工作部门、镇人民政府、街道办事处应当通过网络、座谈会、问卷调查、调研走访等形式，听取归纳群众意见，
明示途径核对
-/
def check_7daeeaac5c0a_5 : Rule := ⟨"政府工作部门、镇人民政府、街道办事处", .means, "通过", "网络、座谈会、问卷调查、调研走访等形式", "听取归纳群众意见"⟩
theorem rule_7daeeaac5c0a_5 (e : Evidence) :
    review check_7daeeaac5c0a_5 e = .met ↔ fulfilled check_7daeeaac5c0a_5 e :=
  met_iff check_7daeeaac5c0a_5 e
example : tests check_7daeeaac5c0a_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第二十四条（节选）　市、区人民政府应当采取措施，控制本行政区域内主要水污染物排放总量，
明示途径核对
-/
def check_3f6dbab5c7fe_24 : Rule := ⟨"市、区人民政府", .means, "采取", "措施", "控制本行政区域内主要水污染物排放总量"⟩
theorem rule_3f6dbab5c7fe_24 (e : Evidence) :
    review check_3f6dbab5c7fe_24 e = .met ↔ fulfilled check_3f6dbab5c7fe_24 e :=
  met_iff check_3f6dbab5c7fe_24 e
example : tests check_3f6dbab5c7fe_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
