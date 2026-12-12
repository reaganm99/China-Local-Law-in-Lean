import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第六条（节选）　市、县（市、区）人民政府应当每年对中小学校、幼儿园规划建设情况进行监督检查，
逐年办理
-/
def check_1854fdbb75aa_6 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "对中小学校、幼儿园规划建设情况进行监督检查"⟩
theorem rule_1854fdbb75aa_6 (e : Evidence) :
    review check_1854fdbb75aa_6 e = .complete ↔ fulfilled check_1854fdbb75aa_6 e :=
  complete_iff check_1854fdbb75aa_6 e
example : tests check_1854fdbb75aa_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第九条（节选）　对在南海泉域水资源保护工作中作出显著成绩的单位和个人，应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_fb2c2dd231f7_9 : Rule := ⟨.basis, "对在南海泉域水资源保护工作中作出显著成绩的单位和个人，", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_fb2c2dd231f7_9 (e : Evidence) :
    review check_fb2c2dd231f7_9 e = .complete ↔ fulfilled check_fb2c2dd231f7_9 e :=
  complete_iff check_fb2c2dd231f7_9 e
example : tests check_fb2c2dd231f7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十三条（节选）　产权单位或者有管理维护责任的单位应当定期巡查维护，
周期办理
-/
def check_9c84fe52b9f0_13 : Rule := ⟨.period, "产权单位或者有管理维护责任的单位", "定期", "巡查维护"⟩
theorem rule_9c84fe52b9f0_13 (e : Evidence) :
    review check_9c84fe52b9f0_13 e = .complete ↔ fulfilled check_9c84fe52b9f0_13 e :=
  complete_iff check_9c84fe52b9f0_13 e
example : tests check_9c84fe52b9f0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十五条（节选）　出现污损、破损、残缺或者存在安全隐患等情况，设置人应当及时清洗、维修、更换或者拆除。
及时办理
-/
def check_9c84fe52b9f0_25 : Rule := ⟨.time, "出现污损、破损、残缺或者存在安全隐患等情况，设置人", "及时", "清洗、维修、更换或者拆除"⟩
theorem rule_9c84fe52b9f0_25 (e : Evidence) :
    review check_9c84fe52b9f0_25 e = .complete ↔ fulfilled check_9c84fe52b9f0_25 e :=
  complete_iff check_9c84fe52b9f0_25 e
example : tests check_9c84fe52b9f0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第四十一条（节选）　城管执法部门应当及时回复批评和建议，
及时办理
-/
def check_075d1a84ec31_41 : Rule := ⟨.time, "城管执法部门", "及时", "回复批评和建议"⟩
theorem rule_075d1a84ec31_41 (e : Evidence) :
    review check_075d1a84ec31_41 e = .complete ↔ fulfilled check_075d1a84ec31_41 e :=
  complete_iff check_075d1a84ec31_41 e
example : tests check_075d1a84ec31_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第二十六条（节选）　矿产资源勘探、开采企业应当及时整修被损坏的道路和露天采矿场的边坡、断面，
及时办理
-/
def check_69e1f0ff1adc_26 : Rule := ⟨.time, "矿产资源勘探、开采企业", "及时", "整修被损坏的道路和露天采矿场的边坡、断面"⟩
theorem rule_69e1f0ff1adc_26 (e : Evidence) :
    review check_69e1f0ff1adc_26 e = .complete ↔ fulfilled check_69e1f0ff1adc_26 e :=
  complete_iff check_69e1f0ff1adc_26 e
example : tests check_69e1f0ff1adc_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第二十九条（节选）　生态环境主管部门应当会同交通运输、住房和城乡建设、农业农村、水行政等有关部门对在用重型柴油车、非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查，
会同办理
-/
def check_69e1f0ff1adc_29 : Rule := ⟨.joint, "生态环境主管部门", "会同交通运输、住房和城乡建设、农业农村、水行政等有关部门", "对在用重型柴油车、非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查"⟩
theorem rule_69e1f0ff1adc_29 (e : Evidence) :
    review check_69e1f0ff1adc_29 e = .complete ↔ fulfilled check_69e1f0ff1adc_29 e :=
  complete_iff check_69e1f0ff1adc_29 e
example : tests check_69e1f0ff1adc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十八条（节选）　应对响应结束后，市、县（市、区）人民政府应当及时开展应对预案实施情况的评估，
及时办理
-/
def check_69e1f0ff1adc_38 : Rule := ⟨.time, "应对响应结束后，市、县（市、区）人民政府", "及时", "开展应对预案实施情况的评估"⟩
theorem rule_69e1f0ff1adc_38 (e : Evidence) :
    review check_69e1f0ff1adc_38 e = .complete ↔ fulfilled check_69e1f0ff1adc_38 e :=
  complete_iff check_69e1f0ff1adc_38 e
example : tests check_69e1f0ff1adc_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第十一条（节选）　物业服务人发现服务区域内有影响消防安全的违法行为，应当及时采取合理措施，
及时办理
-/
def check_ed58b16a7439_11 : Rule := ⟨.time, "物业服务人发现服务区域内有影响消防安全的违法行为，", "及时", "采取合理措施"⟩
theorem rule_ed58b16a7439_11 (e : Evidence) :
    review check_ed58b16a7439_11 e = .complete ↔ fulfilled check_ed58b16a7439_11 e :=
  complete_iff check_ed58b16a7439_11 e
example : tests check_ed58b16a7439_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第二十二条（节选）　对于在日常防火巡查或者检查中发现的火灾隐患，应当及时予以消除；
及时办理
-/
def check_ed58b16a7439_22 : Rule := ⟨.time, "对于在日常防火巡查或者检查中发现的火灾隐患，", "及时", "予以消除"⟩
theorem rule_ed58b16a7439_22 (e : Evidence) :
    review check_ed58b16a7439_22 e = .complete ↔ fulfilled check_ed58b16a7439_22 e :=
  complete_iff check_ed58b16a7439_22 e
example : tests check_ed58b16a7439_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十八条（节选）　需要利用红旗渠拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者应当按照法律、法规的规定履行报批程序。
依指定依据办理
-/
def check_b7491f1d1ecf_18 : Rule := ⟨.basis, "需要利用红旗渠拍摄电影、电视、广告和其他音像资料或者举办大型活动的，拍摄单位或者举办者", "按照法律、法规的规定", "履行报批程序"⟩
theorem rule_b7491f1d1ecf_18 (e : Evidence) :
    review check_b7491f1d1ecf_18 e = .complete ↔ fulfilled check_b7491f1d1ecf_18 e :=
  complete_iff check_b7491f1d1ecf_18 e
example : tests check_b7491f1d1ecf_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第二十七条（节选）　市、县（市）、区住房城乡建设部门应当会同应急管理、公安、消防救援、市场监督管理、卫生健康等有关部门制定燃气事故应急预案，
会同办理
-/
def check_d80167cab51c_27 : Rule := ⟨.joint, "市、县（市）、区住房城乡建设部门", "会同应急管理、公安、消防救援、市场监督管理、卫生健康等有关部门", "制定燃气事故应急预案"⟩
theorem rule_d80167cab51c_27 (e : Evidence) :
    review check_d80167cab51c_27 e = .complete ↔ fulfilled check_d80167cab51c_27 e :=
  complete_iff check_d80167cab51c_27 e
example : tests check_d80167cab51c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第七条（节选）　市、县（市）、区人民政府对在社会治理工作中做出突出贡献的单位和个人应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_04113739a785_7 : Rule := ⟨.basis, "市、县（市）、区人民政府对在社会治理工作中做出突出贡献的单位和个人", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_04113739a785_7 (e : Evidence) :
    review check_04113739a785_7 e = .complete ↔ fulfilled check_04113739a785_7 e :=
  complete_iff check_04113739a785_7 e
example : tests check_04113739a785_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十五条（节选）　卫生健康部门应当会同有关部门建立社会心理服务中心和社会心理服务人才库，
会同办理
-/
def check_04113739a785_15 : Rule := ⟨.joint, "卫生健康部门", "会同有关部门", "建立社会心理服务中心和社会心理服务人才库"⟩
theorem rule_04113739a785_15 (e : Evidence) :
    review check_04113739a785_15 e = .complete ↔ fulfilled check_04113739a785_15 e :=
  complete_iff check_04113739a785_15 e
example : tests check_04113739a785_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十六条（节选）　市场监管、交通运输、工程建设、医疗卫生等行业主管部门在履行职责过程中，发现涉黑涉恶案件线索的，应当及时移交公安机关；
及时办理
-/
def check_04113739a785_26 : Rule := ⟨.time, "市场监管、交通运输、工程建设、医疗卫生等行业主管部门在履行职责过程中，发现涉黑涉恶案件线索的，", "及时", "移交公安机关"⟩
theorem rule_04113739a785_26 (e : Evidence) :
    review check_04113739a785_26 e = .complete ↔ fulfilled check_04113739a785_26 e :=
  complete_iff check_04113739a785_26 e
example : tests check_04113739a785_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十九条（节选）　卫生健康部门应当会同公安、民政、医疗保障等部门做好精神障碍患者的救助救治等工作，
会同办理
-/
def check_04113739a785_29 : Rule := ⟨.joint, "卫生健康部门", "会同公安、民政、医疗保障等部门", "做好精神障碍患者的救助救治等工作"⟩
theorem rule_04113739a785_29 (e : Evidence) :
    review check_04113739a785_29 e = .complete ↔ fulfilled check_04113739a785_29 e :=
  complete_iff check_04113739a785_29 e
example : tests check_04113739a785_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
