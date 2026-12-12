import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十九条（节选）　越城区人民政府应当每年向本级人民代表大会常务委员会报告古城保护利用管理工作，
逐年办理
-/
def check_d94837381a7b_39 : Rule := ⟨.period, "越城区人民政府", "每年", "向本级人民代表大会常务委员会报告古城保护利用管理工作"⟩
theorem rule_d94837381a7b_39 (e : Evidence) :
    review check_d94837381a7b_39 e = .complete ↔ fulfilled check_d94837381a7b_39 e :=
  complete_iff check_d94837381a7b_39 e
example : tests check_d94837381a7b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市“枫桥经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
原文节选
第二十五条（节选）　受理举报的有关部门应当及时依法查处。
及时办理
-/
def check_c7873ffdece3_25 : Rule := ⟨.time, "受理举报的有关部门", "及时", "依法查处"⟩
theorem rule_c7873ffdece3_25 (e : Evidence) :
    review check_c7873ffdece3_25 e = .complete ↔ fulfilled check_c7873ffdece3_25 e :=
  complete_iff check_c7873ffdece3_25 e
example : tests check_c7873ffdece3_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十条（节选）　市、县（市、区）人才工作综合主管部门应当定期对人才政策进行绩效评估，
周期办理
-/
def check_cfb2d66d102a_10 : Rule := ⟨.period, "市、县（市、区）人才工作综合主管部门", "定期", "对人才政策进行绩效评估"⟩
theorem rule_cfb2d66d102a_10 (e : Evidence) :
    review check_cfb2d66d102a_10 e = .complete ↔ fulfilled check_cfb2d66d102a_10 e :=
  complete_iff check_cfb2d66d102a_10 e
example : tests check_cfb2d66d102a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十五条（节选）　常务委员会公告及其颁布的地方性法规，应当及时在绍兴市人民代表大会常务委员会公报和绍兴人大网以及全市范围内发行的报纸上全文刊载。
及时办理
-/
def check_1d643f0b43b8_45 : Rule := ⟨.time, "常务委员会公告及其颁布的地方性法规，", "及时", "在绍兴市人民代表大会常务委员会公报和绍兴人大网以及全市范围内发行的报纸上全文刊载"⟩
theorem rule_1d643f0b43b8_45 (e : Evidence) :
    review check_1d643f0b43b8_45 e = .complete ↔ fulfilled check_1d643f0b43b8_45 e :=
  complete_iff check_1d643f0b43b8_45 e
example : tests check_1d643f0b43b8_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第二十三条（节选）　城市轨道交通沿线县（市、区）人民政府应当定期组织住房和城乡建设、交通运输等部门开展保护区巡查工作。
周期办理
-/
def check_1cd8e404c84f_23 : Rule := ⟨.period, "城市轨道交通沿线县（市、区）人民政府", "定期", "组织住房和城乡建设、交通运输等部门开展保护区巡查工作"⟩
theorem rule_1cd8e404c84f_23 (e : Evidence) :
    review check_1cd8e404c84f_23 e = .complete ↔ fulfilled check_1cd8e404c84f_23 e :=
  complete_iff check_1cd8e404c84f_23 e
example : tests check_1cd8e404c84f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第七条（节选）　市和区、县（市）人民政府应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_94a8a79196ed_7 : Rule := ⟨.time, "市和区、县（市）人民政府", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_94a8a79196ed_7 (e : Evidence) :
    review check_94a8a79196ed_7 e = .complete ↔ fulfilled check_94a8a79196ed_7 e :=
  complete_iff check_94a8a79196ed_7 e
example : tests check_94a8a79196ed_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第三十五条（节选）　民政部门应当会同财政、自然资源和规划、住房和城乡建设等部门对居家养老服务用房的配置和使用情况、政府提供的居家养老服务项目绩效情况等进行监督检查，
会同办理
-/
def check_289913d1a614_35 : Rule := ⟨.joint, "民政部门", "会同财政、自然资源和规划、住房和城乡建设等部门", "对居家养老服务用房的配置和使用情况、政府提供的居家养老服务项目绩效情况等进行监督检查"⟩
theorem rule_289913d1a614_35 (e : Evidence) :
    review check_289913d1a614_35 e = .complete ↔ fulfilled check_289913d1a614_35 e :=
  complete_iff check_289913d1a614_35 e
example : tests check_289913d1a614_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第五条（节选）　接受投诉、举报的市容环境卫生行政主管部门、综合行政执法部门等应当及时调查处理，
及时办理
-/
def check_a1d6f6b3aecc_5 : Rule := ⟨.time, "接受投诉、举报的市容环境卫生行政主管部门、综合行政执法部门等", "及时", "调查处理"⟩
theorem rule_a1d6f6b3aecc_5 (e : Evidence) :
    review check_a1d6f6b3aecc_5 e = .complete ↔ fulfilled check_a1d6f6b3aecc_5 e :=
  complete_iff check_a1d6f6b3aecc_5 e
example : tests check_a1d6f6b3aecc_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十六条（节选）　管线运营单位应当定期对管线进行整理，
周期办理
-/
def check_bdb1d17e94fa_26 : Rule := ⟨.period, "管线运营单位", "定期", "对管线进行整理"⟩
theorem rule_bdb1d17e94fa_26 (e : Evidence) :
    review check_bdb1d17e94fa_26 e = .complete ↔ fulfilled check_bdb1d17e94fa_26 e :=
  complete_iff check_bdb1d17e94fa_26 e
example : tests check_bdb1d17e94fa_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十四条（节选）　生态环境、卫生健康等行政主管部门应当定期对饮用水水源水质进行监测。
周期办理
-/
def check_28af1bb4ab61_14 : Rule := ⟨.period, "生态环境、卫生健康等行政主管部门", "定期", "对饮用水水源水质进行监测"⟩
theorem rule_28af1bb4ab61_14 (e : Evidence) :
    review check_28af1bb4ab61_14 e = .complete ↔ fulfilled check_28af1bb4ab61_14 e :=
  complete_iff check_28af1bb4ab61_14 e
example : tests check_28af1bb4ab61_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十八条（节选）　发现涉及其他部门执法管辖范围的违法行为时，应当及时通报有关部门，
及时办理
-/
def check_28af1bb4ab61_28 : Rule := ⟨.time, "发现涉及其他部门执法管辖范围的违法行为时，", "及时", "通报有关部门"⟩
theorem rule_28af1bb4ab61_28 (e : Evidence) :
    review check_28af1bb4ab61_28 e = .complete ↔ fulfilled check_28af1bb4ab61_28 e :=
  complete_iff check_28af1bb4ab61_28 e
example : tests check_28af1bb4ab61_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第十八条（节选）　对通过调查或者其他途径发现的濒临消失的非物质文化资源，县级人民政府文化旅游主管部门应当立即予以记录并收集有关实物，
立即办理
-/
def check_4f57cfc90048_18 : Rule := ⟨.time, "对通过调查或者其他途径发现的濒临消失的非物质文化资源，县级人民政府文化旅游主管部门", "立即", "予以记录并收集有关实物"⟩
theorem rule_4f57cfc90048_18 (e : Evidence) :
    review check_4f57cfc90048_18 e = .complete ↔ fulfilled check_4f57cfc90048_18 e :=
  complete_iff check_4f57cfc90048_18 e
example : tests check_4f57cfc90048_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十八条（节选）　建设单位或前期物业服务人应当及时将相关专业经营设施设备的技术资料移交给相关专业单位。
及时办理
-/
def check_c234ef54cf3c_48 : Rule := ⟨.time, "建设单位或前期物业服务人", "及时", "将相关专业经营设施设备的技术资料移交给相关专业单位"⟩
theorem rule_c234ef54cf3c_48 (e : Evidence) :
    review check_c234ef54cf3c_48 e = .complete ↔ fulfilled check_c234ef54cf3c_48 e :=
  complete_iff check_c234ef54cf3c_48 e
example : tests check_c234ef54cf3c_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十八条（节选）　知识产权主管部门应当会同有关部门建立健全专利导航制度，
会同办理
-/
def check_aeebc9a1b2d1_18 : Rule := ⟨.joint, "知识产权主管部门", "会同有关部门", "建立健全专利导航制度"⟩
theorem rule_aeebc9a1b2d1_18 (e : Evidence) :
    review check_aeebc9a1b2d1_18 e = .complete ↔ fulfilled check_aeebc9a1b2d1_18 e :=
  complete_iff check_aeebc9a1b2d1_18 e
example : tests check_aeebc9a1b2d1_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第五条（节选）　市、县（市、区）商务主管部门应当会同相关部门组织开展绍兴老字号相关知识宣传，
会同办理
-/
def check_bb72ebc40a63_5 : Rule := ⟨.joint, "市、县（市、区）商务主管部门", "会同相关部门", "组织开展绍兴老字号相关知识宣传"⟩
theorem rule_bb72ebc40a63_5 (e : Evidence) :
    review check_bb72ebc40a63_5 e = .complete ↔ fulfilled check_bb72ebc40a63_5 e :=
  complete_iff check_bb72ebc40a63_5 e
example : tests check_bb72ebc40a63_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
