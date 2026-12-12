import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第十四条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_441f4910760c_14 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_441f4910760c_14 (e : Evidence) :
    review check_441f4910760c_14 e = .complete ↔ fulfilled check_441f4910760c_14 e :=
  complete_iff check_441f4910760c_14 e
example : tests check_441f4910760c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十四条（节选）　乡、镇人民代表大会代表受选民的监督，应当定期向选民述职并接受评议。
周期办理
-/
def check_5b8472ceeae1_44 : Rule := ⟨.period, "乡、镇人民代表大会代表受选民的监督，", "定期", "向选民述职并接受评议"⟩
theorem rule_5b8472ceeae1_44 (e : Evidence) :
    review check_5b8472ceeae1_44 e = .complete ↔ fulfilled check_5b8472ceeae1_44 e :=
  complete_iff check_5b8472ceeae1_44 e
example : tests check_5b8472ceeae1_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十八条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_d204bd00ac2f_38 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_d204bd00ac2f_38 (e : Evidence) :
    review check_d204bd00ac2f_38 e = .complete ↔ fulfilled check_d204bd00ac2f_38 e :=
  complete_iff check_d204bd00ac2f_38 e
example : tests check_d204bd00ac2f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十四条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向常务委员会秘书长报告。
及时办理
-/
def check_37b178b023ed_14 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向常务委员会秘书长报告"⟩
theorem rule_37b178b023ed_14 (e : Evidence) :
    review check_37b178b023ed_14 e = .complete ↔ fulfilled check_37b178b023ed_14 e :=
  complete_iff check_37b178b023ed_14 e
example : tests check_37b178b023ed_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十条（节选）　常务委员会办事机构应当及时将报告发给常务委员会组成人员。
及时办理
-/
def check_37b178b023ed_30 : Rule := ⟨.time, "常务委员会办事机构", "及时", "将报告发给常务委员会组成人员"⟩
theorem rule_37b178b023ed_30 (e : Evidence) :
    review check_37b178b023ed_30 e = .complete ↔ fulfilled check_37b178b023ed_30 e :=
  complete_iff check_37b178b023ed_30 e
example : tests check_37b178b023ed_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第二十二条（节选）　博物馆应当定期举办临时展览，
周期办理
-/
def check_40e50f5f2d1b_22 : Rule := ⟨.period, "博物馆", "定期", "举办临时展览"⟩
theorem rule_40e50f5f2d1b_22 (e : Evidence) :
    review check_40e50f5f2d1b_22 e = .complete ↔ fulfilled check_40e50f5f2d1b_22 e :=
  complete_iff check_40e50f5f2d1b_22 e
example : tests check_40e50f5f2d1b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第七条（节选）　市、县（区）商务主管部门应当会同规划和自然资源等部门编制再生资源回收利用行业发展规划，
会同办理
-/
def check_b32ac3500a45_7 : Rule := ⟨.joint, "市、县（区）商务主管部门", "会同规划和自然资源等部门", "编制再生资源回收利用行业发展规划"⟩
theorem rule_b32ac3500a45_7 (e : Evidence) :
    review check_b32ac3500a45_7 e = .complete ↔ fulfilled check_b32ac3500a45_7 e :=
  complete_iff check_b32ac3500a45_7 e
example : tests check_b32ac3500a45_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十三条（节选）　再生资源回收经营者从事报废汽车回收经营的，应当按照相关规定进行拆解，
依指定依据办理
-/
def check_b32ac3500a45_23 : Rule := ⟨.basis, "再生资源回收经营者从事报废汽车回收经营的，", "按照相关规定", "进行拆解"⟩
theorem rule_b32ac3500a45_23 (e : Evidence) :
    review check_b32ac3500a45_23 e = .complete ↔ fulfilled check_b32ac3500a45_23 e :=
  complete_iff check_b32ac3500a45_23 e
example : tests check_b32ac3500a45_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第十二条（节选）　农村公路项目建成验收合格的，应当及时列入养护管理计划，
及时办理
-/
def check_fdc9dd0261d6_12 : Rule := ⟨.time, "农村公路项目建成验收合格的，", "及时", "列入养护管理计划"⟩
theorem rule_fdc9dd0261d6_12 (e : Evidence) :
    review check_fdc9dd0261d6_12 e = .complete ↔ fulfilled check_fdc9dd0261d6_12 e :=
  complete_iff check_fdc9dd0261d6_12 e
example : tests check_fdc9dd0261d6_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十条（节选）　农村公路养护所需砂、石、土料场，生活用地、取水和供电等，应当按照有关规定报请县（区）人民政府及有关单位统筹解决。
依指定依据办理
-/
def check_fdc9dd0261d6_30 : Rule := ⟨.basis, "农村公路养护所需砂、石、土料场，生活用地、取水和供电等，", "按照有关规定", "报请县（区）人民政府及有关单位统筹解决"⟩
theorem rule_fdc9dd0261d6_30 (e : Evidence) :
    review check_fdc9dd0261d6_30 e = .complete ↔ fulfilled check_fdc9dd0261d6_30 e :=
  complete_iff check_fdc9dd0261d6_30 e
example : tests check_fdc9dd0261d6_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第八条（节选）　城市供水工程的设计、施工、监理项目应当按照国家有关规定进行招标、投标。
依指定依据办理
-/
def check_5134dad0058b_8 : Rule := ⟨.basis, "城市供水工程的设计、施工、监理项目", "按照国家有关规定", "进行招标、投标"⟩
theorem rule_5134dad0058b_8 (e : Evidence) :
    review check_5134dad0058b_8 e = .complete ↔ fulfilled check_5134dad0058b_8 e :=
  complete_iff check_5134dad0058b_8 e
example : tests check_5134dad0058b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十三条（节选）　遇有突发事件发生，应当立即启动应急预案，
立即办理
-/
def check_5134dad0058b_33 : Rule := ⟨.time, "遇有突发事件发生，", "立即", "启动应急预案"⟩
theorem rule_5134dad0058b_33 (e : Evidence) :
    review check_5134dad0058b_33 e = .complete ↔ fulfilled check_5134dad0058b_33 e :=
  complete_iff check_5134dad0058b_33 e
example : tests check_5134dad0058b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十二条（节选）　用户建设或者改造二次管网、入户管线及室内供热设施，应当书面征求供热单位意见后实施。
书面方式
-/
def check_972a537b5bc5_12 : Rule := ⟨.written, "用户建设或者改造二次管网、入户管线及室内供热设施，", "书面", "征求供热单位意见后实施"⟩
theorem rule_972a537b5bc5_12 (e : Evidence) :
    review check_972a537b5bc5_12 e = .complete ↔ fulfilled check_972a537b5bc5_12 e :=
  complete_iff check_972a537b5bc5_12 e
example : tests check_972a537b5bc5_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第二十条（节选）　热源单位、供热单位的撤销、分立、合并、变更，应当及时向市供热主管部门备案。
及时办理
-/
def check_972a537b5bc5_20 : Rule := ⟨.time, "热源单位、供热单位的撤销、分立、合并、变更，", "及时", "向市供热主管部门备案"⟩
theorem rule_972a537b5bc5_20 (e : Evidence) :
    review check_972a537b5bc5_20 e = .complete ↔ fulfilled check_972a537b5bc5_20 e :=
  complete_iff check_972a537b5bc5_20 e
example : tests check_972a537b5bc5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第二十七条（节选）　市供热主管部门应当会同有关部门制定城市供热应急预案；
会同办理
-/
def check_972a537b5bc5_27 : Rule := ⟨.joint, "市供热主管部门", "会同有关部门", "制定城市供热应急预案"⟩
theorem rule_972a537b5bc5_27 (e : Evidence) :
    review check_972a537b5bc5_27 e = .complete ↔ fulfilled check_972a537b5bc5_27 e :=
  complete_iff check_972a537b5bc5_27 e
example : tests check_972a537b5bc5_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第七条（节选）　市城市管理部门应当向社会公布投诉举报方式。
社会公开
-/
def check_5432534a8641_7 : Rule := ⟨.publicNotice, "市城市管理部门", "向社会", "公布投诉举报方式"⟩
theorem rule_5432534a8641_7 (e : Evidence) :
    review check_5432534a8641_7 e = .complete ↔ fulfilled check_5432534a8641_7 e :=
  complete_iff check_5432534a8641_7 e
example : tests check_5432534a8641_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十二条（节选）　从事犬只饲养、经营、收容、救助等活动的单位和个人，发现犬只患有或者疑似患有狂犬病等疫病的，应当立即向所在地农业农村部门报告，
立即办理
-/
def check_5432534a8641_22 : Rule := ⟨.time, "从事犬只饲养、经营、收容、救助等活动的单位和个人，发现犬只患有或者疑似患有狂犬病等疫病的，", "立即", "向所在地农业农村部门报告"⟩
theorem rule_5432534a8641_22 (e : Evidence) :
    review check_5432534a8641_22 e = .complete ↔ fulfilled check_5432534a8641_22 e :=
  complete_iff check_5432534a8641_22 e
example : tests check_5432534a8641_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第三十条（节选）　犬只伤害他人的，犬只携带人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_5432534a8641_30 : Rule := ⟨.time, "犬只伤害他人的，犬只携带人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_5432534a8641_30 (e : Evidence) :
    review check_5432534a8641_30 e = .complete ↔ fulfilled check_5432534a8641_30 e :=
  complete_iff check_5432534a8641_30 e
example : tests check_5432534a8641_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第二十八条（节选）　医疗废物以及有毒、有害垃圾，应当按照国家有关规定进行单独收集、运输、处置或者无害化处理。
依指定依据办理
-/
def check_c4f271ab3711_28 : Rule := ⟨.basis, "医疗废物以及有毒、有害垃圾，", "按照国家有关规定", "进行单独收集、运输、处置或者无害化处理"⟩
theorem rule_c4f271ab3711_28 (e : Evidence) :
    review check_c4f271ab3711_28 e = .complete ↔ fulfilled check_c4f271ab3711_28 e :=
  complete_iff check_c4f271ab3711_28 e
example : tests check_c4f271ab3711_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十三条（节选）　排水户因发生事故或者其他突发事件，排放的污水可能危及排水与污水处理设施安全运行的，应当立即停止排放，
立即办理
-/
def check_81893798a640_13 : Rule := ⟨.time, "排水户因发生事故或者其他突发事件，排放的污水可能危及排水与污水处理设施安全运行的，", "立即", "停止排放"⟩
theorem rule_81893798a640_13 (e : Evidence) :
    review check_81893798a640_13 e = .complete ↔ fulfilled check_81893798a640_13 e :=
  complete_iff check_81893798a640_13 e
example : tests check_81893798a640_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第二十三条（节选）　住宅区配套建设的生活垃圾中转站应当按照相关规定采取抑尘、防臭措施。
依指定依据办理
-/
def check_6937638dab03_23 : Rule := ⟨.basis, "住宅区配套建设的生活垃圾中转站", "按照相关规定", "采取抑尘、防臭措施"⟩
theorem rule_6937638dab03_23 (e : Evidence) :
    review check_6937638dab03_23 e = .complete ↔ fulfilled check_6937638dab03_23 e :=
  complete_iff check_6937638dab03_23 e
example : tests check_6937638dab03_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十条（节选）　因意外事故损坏城市道路的，责任人在采取应急保护措施的同时，应当及时向市政设施主管部门报告。
及时办理
-/
def check_945a181b61ed_30 : Rule := ⟨.time, "因意外事故损坏城市道路的，责任人在采取应急保护措施的同时，", "及时", "向市政设施主管部门报告"⟩
theorem rule_945a181b61ed_30 (e : Evidence) :
    review check_945a181b61ed_30 e = .complete ↔ fulfilled check_945a181b61ed_30 e :=
  complete_iff check_945a181b61ed_30 e
example : tests check_945a181b61ed_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第二十六条（节选）　住房城乡建设主管部门应当会同有关部门依照国家要求和本市建筑节能专项规划，
会同办理
-/
def check_f8c9cf8043e2_26 : Rule := ⟨.joint, "住房城乡建设主管部门", "会同有关部门", "依照国家要求和本市建筑节能专项规划"⟩
theorem rule_f8c9cf8043e2_26 (e : Evidence) :
    review check_f8c9cf8043e2_26 e = .complete ↔ fulfilled check_f8c9cf8043e2_26 e :=
  complete_iff check_f8c9cf8043e2_26 e
example : tests check_f8c9cf8043e2_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第十九条（节选）　新设、改设、扩大入河排污口，应当按照法律、法规的规定办理相关手续。
依指定依据办理
-/
def check_d55b51104188_19 : Rule := ⟨.basis, "新设、改设、扩大入河排污口，", "按照法律、法规的规定", "办理相关手续"⟩
theorem rule_d55b51104188_19 (e : Evidence) :
    review check_d55b51104188_19 e = .complete ↔ fulfilled check_d55b51104188_19 e :=
  complete_iff check_d55b51104188_19 e
example : tests check_d55b51104188_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第八条（节选）　文瀛湖水位不足或者超出范围时，文瀛湖景区管理机构应当及时报告市水行政主管部门，
及时办理
-/
def check_49f911ba85e6_8 : Rule := ⟨.time, "文瀛湖水位不足或者超出范围时，文瀛湖景区管理机构", "及时", "报告市水行政主管部门"⟩
theorem rule_49f911ba85e6_8 (e : Evidence) :
    review check_49f911ba85e6_8 e = .complete ↔ fulfilled check_49f911ba85e6_8 e :=
  complete_iff check_49f911ba85e6_8 e
example : tests check_49f911ba85e6_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第九条（节选）　文瀛湖景区管理机构应当定期监测文瀛湖水质，
周期办理
-/
def check_49f911ba85e6_9 : Rule := ⟨.period, "文瀛湖景区管理机构", "定期", "监测文瀛湖水质"⟩
theorem rule_49f911ba85e6_9 (e : Evidence) :
    review check_49f911ba85e6_9 e = .complete ↔ fulfilled check_49f911ba85e6_9 e :=
  complete_iff check_49f911ba85e6_9 e
example : tests check_49f911ba85e6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十六条（节选）　突发事件发生后，当地人民政府及其有关部门和机构应当立即采取措施开展救援，
立即办理
-/
def check_6749ea80942f_46 : Rule := ⟨.time, "突发事件发生后，当地人民政府及其有关部门和机构", "立即", "采取措施开展救援"⟩
theorem rule_6749ea80942f_46 (e : Evidence) :
    review check_6749ea80942f_46 e = .complete ↔ fulfilled check_6749ea80942f_46 e :=
  complete_iff check_6749ea80942f_46 e
example : tests check_6749ea80942f_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十七条（节选）　当危险发生时，应当及时组织抢救，
及时办理
-/
def check_6749ea80942f_47 : Rule := ⟨.time, "当危险发生时，", "及时", "组织抢救"⟩
theorem rule_6749ea80942f_47 (e : Evidence) :
    review check_6749ea80942f_47 e = .complete ↔ fulfilled check_6749ea80942f_47 e :=
  complete_iff check_6749ea80942f_47 e
example : tests check_6749ea80942f_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第九条（节选）　智慧城市建设的推进情况，应当定期向本级人民代表大会常务委员会报告，
周期办理
-/
def check_e5835f755be7_9 : Rule := ⟨.period, "智慧城市建设的推进情况，", "定期", "向本级人民代表大会常务委员会报告"⟩
theorem rule_e5835f755be7_9 (e : Evidence) :
    review check_e5835f755be7_9 e = .complete ↔ fulfilled check_e5835f755be7_9 e :=
  complete_iff check_e5835f755be7_9 e
example : tests check_e5835f755be7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十九条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当按照国家和省有关规定建立健全档案数字资源检测、备份、迁移、恢复等工作机制，
依指定依据办理
-/
def check_ce4ce292a7cb_29 : Rule := ⟨.basis, "档案馆和机关、团体、企业事业单位以及其他组织", "按照国家和省有关规定", "建立健全档案数字资源检测、备份、迁移、恢复等工作机制"⟩
theorem rule_ce4ce292a7cb_29 (e : Evidence) :
    review check_ce4ce292a7cb_29 e = .complete ↔ fulfilled check_ce4ce292a7cb_29 e :=
  complete_iff check_ce4ce292a7cb_29 e
example : tests check_ce4ce292a7cb_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第二十条（节选）　气象设施因不可抗力或者其他原因遭到破坏时，气象主管机构应当立即向上级气象主管机构和本级人民政府报告，
立即办理
-/
def check_1559e72d6e75_20 : Rule := ⟨.time, "气象设施因不可抗力或者其他原因遭到破坏时，气象主管机构", "立即", "向上级气象主管机构和本级人民政府报告"⟩
theorem rule_1559e72d6e75_20 (e : Evidence) :
    review check_1559e72d6e75_20 e = .complete ↔ fulfilled check_1559e72d6e75_20 e :=
  complete_iff check_1559e72d6e75_20 e
example : tests check_1559e72d6e75_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十四条（节选）　生产建设单位应当按照有关规定开展水土保持设施验收。
依指定依据办理
-/
def check_361576ddd06d_14 : Rule := ⟨.basis, "生产建设单位", "按照有关规定", "开展水土保持设施验收"⟩
theorem rule_361576ddd06d_14 (e : Evidence) :
    review check_361576ddd06d_14 e = .complete ↔ fulfilled check_361576ddd06d_14 e :=
  complete_iff check_361576ddd06d_14 e
example : tests check_361576ddd06d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十条（节选）　涉及渔业水域的，审批部门在审批环境影响评价文件时，应当书面征求渔业主管部门的意见。
书面方式
-/
def check_e3b261dde8e6_10 : Rule := ⟨.written, "涉及渔业水域的，审批部门在审批环境影响评价文件时，", "书面", "征求渔业主管部门的意见"⟩
theorem rule_e3b261dde8e6_10 (e : Evidence) :
    review check_e3b261dde8e6_10 e = .complete ↔ fulfilled check_e3b261dde8e6_10 e :=
  complete_iff check_e3b261dde8e6_10 e
example : tests check_e3b261dde8e6_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十七条（节选）　企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，应当立即启动本单位的应急预案，
立即办理
-/
def check_e3b261dde8e6_17 : Rule := ⟨.time, "企业事业单位发生事故或者其他突发性事件，造成或者可能造成水污染事故的，", "立即", "启动本单位的应急预案"⟩
theorem rule_e3b261dde8e6_17 (e : Evidence) :
    review check_e3b261dde8e6_17 e = .complete ↔ fulfilled check_e3b261dde8e6_17 e :=
  complete_iff check_e3b261dde8e6_17 e
example : tests check_e3b261dde8e6_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十三条（节选）　新设、改设、扩大入河排污口，应当按照法律、法规的规定办理相关手续。
依指定依据办理
-/
def check_3d83fec97de0_13 : Rule := ⟨.basis, "新设、改设、扩大入河排污口，", "按照法律、法规的规定", "办理相关手续"⟩
theorem rule_3d83fec97de0_13 (e : Evidence) :
    review check_3d83fec97de0_13 e = .complete ↔ fulfilled check_3d83fec97de0_13 e :=
  complete_iff check_3d83fec97de0_13 e
example : tests check_3d83fec97de0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第十二条（节选）　有替代水源能满足生活、生产和生态环境用水的区域，所在县（区）人民政府应当及时采取关井压采措施；
及时办理
-/
def check_0d75c8bb2881_12 : Rule := ⟨.time, "有替代水源能满足生活、生产和生态环境用水的区域，所在县（区）人民政府", "及时", "采取关井压采措施"⟩
theorem rule_0d75c8bb2881_12 (e : Evidence) :
    review check_0d75c8bb2881_12 e = .complete ↔ fulfilled check_0d75c8bb2881_12 e :=
  complete_iff check_0d75c8bb2881_12 e
example : tests check_0d75c8bb2881_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第七条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当会同规划和自然资源、生态环境、水行政等部门编制海绵城市专项规划，
会同办理
-/
def check_f1fbfd5b9a98_7 : Rule := ⟨.joint, "市、县（区）人民政府住房和城乡建设主管部门", "会同规划和自然资源、生态环境、水行政等部门", "编制海绵城市专项规划"⟩
theorem rule_f1fbfd5b9a98_7 (e : Evidence) :
    review check_f1fbfd5b9a98_7 e = .complete ↔ fulfilled check_f1fbfd5b9a98_7 e :=
  complete_iff check_f1fbfd5b9a98_7 e
example : tests check_f1fbfd5b9a98_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十三条（节选）　消防救援机构接到报警后，应当立即调派救援力量赶赴现场，
立即办理
-/
def check_117594f21418_23 : Rule := ⟨.time, "消防救援机构接到报警后，", "立即", "调派救援力量赶赴现场"⟩
theorem rule_117594f21418_23 (e : Evidence) :
    review check_117594f21418_23 e = .complete ↔ fulfilled check_117594f21418_23 e :=
  complete_iff check_117594f21418_23 e
example : tests check_117594f21418_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十三条（节选）　经批准的基建矿井、改扩建矿井工程竣工后，采矿权人应当及时提出验收申请；
及时办理
-/
def check_a58592d3c24a_33 : Rule := ⟨.time, "经批准的基建矿井、改扩建矿井工程竣工后，采矿权人", "及时", "提出验收申请"⟩
theorem rule_a58592d3c24a_33 (e : Evidence) :
    review check_a58592d3c24a_33 e = .complete ↔ fulfilled check_a58592d3c24a_33 e :=
  complete_iff check_a58592d3c24a_33 e
example : tests check_a58592d3c24a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第二十三条（节选）　业主大会和业主委员会工作经费的使用情况应当定期在物业管理区域内的显著位置公布，
周期办理
-/
def check_e3545483c009_23 : Rule := ⟨.period, "业主大会和业主委员会工作经费的使用情况", "定期", "在物业管理区域内的显著位置公布"⟩
theorem rule_e3545483c009_23 (e : Evidence) :
    review check_e3545483c009_23 e = .complete ↔ fulfilled check_e3545483c009_23 e :=
  complete_iff check_e3545483c009_23 e
example : tests check_e3545483c009_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第九条（节选）　学校应当定期组织开展生活垃圾分类教育和实践活动。
周期办理
-/
def check_08e395906c66_9 : Rule := ⟨.period, "学校", "定期", "组织开展生活垃圾分类教育和实践活动"⟩
theorem rule_08e395906c66_9 (e : Evidence) :
    review check_08e395906c66_9 e = .complete ↔ fulfilled check_08e395906c66_9 e :=
  complete_iff check_08e395906c66_9 e
example : tests check_08e395906c66_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第十二条（节选）　市、县（区）人民政府市容环境卫生主管部门接到举报、投诉后，应当及时调查和依法处理，
及时办理
-/
def check_08e395906c66_12 : Rule := ⟨.time, "市、县（区）人民政府市容环境卫生主管部门接到举报、投诉后，", "及时", "调查和依法处理"⟩
theorem rule_08e395906c66_12 (e : Evidence) :
    review check_08e395906c66_12 e = .complete ↔ fulfilled check_08e395906c66_12 e :=
  complete_iff check_08e395906c66_12 e
example : tests check_08e395906c66_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第三十条（节选）　市、县（区）人民政府市容环境卫生主管部门、农村垃圾管理部门应当会同有关部门制定生活垃圾分类管理应急预案，
会同办理
-/
def check_08e395906c66_30 : Rule := ⟨.joint, "市、县（区）人民政府市容环境卫生主管部门、农村垃圾管理部门", "会同有关部门", "制定生活垃圾分类管理应急预案"⟩
theorem rule_08e395906c66_30 (e : Evidence) :
    review check_08e395906c66_30 e = .complete ↔ fulfilled check_08e395906c66_30 e :=
  complete_iff check_08e395906c66_30 e
example : tests check_08e395906c66_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十条（节选）　特种设备安全监督管理部门应当会同有关部门制定电梯事故应急预案；
会同办理
-/
def check_939d1fcd30ea_30 : Rule := ⟨.joint, "特种设备安全监督管理部门", "会同有关部门", "制定电梯事故应急预案"⟩
theorem rule_939d1fcd30ea_30 (e : Evidence) :
    review check_939d1fcd30ea_30 e = .complete ↔ fulfilled check_939d1fcd30ea_30 e :=
  complete_iff check_939d1fcd30ea_30 e
example : tests check_939d1fcd30ea_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十五条（节选）　特种设备安全监督管理部门办理电梯制造、安装、改造、修理许可和登记事项时，应当按照国家安全技术规范的规定对有关事项进行审查，
依指定依据办理
-/
def check_939d1fcd30ea_35 : Rule := ⟨.basis, "特种设备安全监督管理部门办理电梯制造、安装、改造、修理许可和登记事项时，", "按照国家安全技术规范的规定", "对有关事项进行审查"⟩
theorem rule_939d1fcd30ea_35 (e : Evidence) :
    review check_939d1fcd30ea_35 e = .complete ↔ fulfilled check_939d1fcd30ea_35 e :=
  complete_iff check_939d1fcd30ea_35 e
example : tests check_939d1fcd30ea_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第十四条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_1fa4be074cf1_14 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_1fa4be074cf1_14 (e : Evidence) :
    review check_1fa4be074cf1_14 e = .complete ↔ fulfilled check_1fa4be074cf1_14 e :=
  complete_iff check_1fa4be074cf1_14 e
example : tests check_1fa4be074cf1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
