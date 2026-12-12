import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第二十九条（节选）　市人民代表大会常务委员会每年审查和批准决算的同时，应当听取和审议市人民政府关于上一年度预算执行和其他财政收支情况的审计工作报告。
听取审议职责核对
-/
def check_d204bd00ac2f_29 : Rule := ⟨"市人民代表大会常务委员会每年审查和批准决算的同时，", .combined, "听取和审议", "市人民政府关于上一年度预算执行和其他财政收支情况的审计工作报告"⟩
theorem rule_d204bd00ac2f_29 (e : Evidence) :
    review check_d204bd00ac2f_29 e = .met ↔ fulfilled check_d204bd00ac2f_29 e :=
  met_iff check_d204bd00ac2f_29 e
example : tests check_d204bd00ac2f_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十六条（节选）　代表大会举行投票选举前，主席团应当组织常务委员会主任、副主任、委员，
组织职责核对
-/
def check_c1021ec9d121_46 : Rule := ⟨"代表大会举行投票选举前，主席团", .coordination, "组织", "常务委员会主任、副主任、委员"⟩
theorem rule_c1021ec9d121_46 (e : Evidence) :
    review check_c1021ec9d121_46 e = .met ↔ fulfilled check_c1021ec9d121_46 e :=
  met_iff check_c1021ec9d121_46 e
example : tests check_c1021ec9d121_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十一条（节选）　在调查、视察、执法检查时，应当邀请提议案的代表参加，
邀请职责核对
-/
def check_d7a4c312e6e7_21 : Rule := ⟨"在调查、视察、执法检查时，", .procedure, "邀请", "提议案的代表参加"⟩
theorem rule_d7a4c312e6e7_21 (e : Evidence) :
    review check_d7a4c312e6e7_21 e = .met ↔ fulfilled check_d7a4c312e6e7_21 e :=
  met_iff check_d7a4c312e6e7_21 e
example : tests check_d7a4c312e6e7_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_96651660d287_13 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_96651660d287_13 (e : Evidence) :
    review check_96651660d287_13 e = .met ↔ fulfilled check_96651660d287_13 e :=
  met_iff check_96651660d287_13 e
example : tests check_96651660d287_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_96651660d287_28 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_96651660d287_28 (e : Evidence) :
    review check_96651660d287_28 e = .met ↔ fulfilled check_96651660d287_28 e :=
  met_iff check_96651660d287_28 e
example : tests check_96651660d287_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十一条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_96651660d287_31 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_96651660d287_31 (e : Evidence) :
    review check_96651660d287_31 e = .met ↔ fulfilled check_96651660d287_31 e :=
  met_iff check_96651660d287_31 e
example : tests check_96651660d287_31 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第六条（节选）　市、县（区）人民政府及其城市市容和环境卫生主管部门、学校、新闻媒体等应当加强城市市容和环境卫生法律法规和科学知识的宣传教育，
加强工作力度核对
-/
def check_c4f271ab3711_6 : Rule := ⟨"市、县（区）人民政府及其城市市容和环境卫生主管部门、学校、新闻媒体等", .strengthen, "加强", "城市市容和环境卫生法律法规和科学知识的宣传教育"⟩
theorem rule_c4f271ab3711_6 (e : Evidence) :
    review check_c4f271ab3711_6 e = .met ↔ fulfilled check_c4f271ab3711_6 e :=
  met_iff check_c4f271ab3711_6 e
example : tests check_c4f271ab3711_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第三十二条（节选）　开发和利用城市绿地地下空间，应当征求城市绿化主管部门意见，
征求职责核对
-/
def check_5b060620975d_32 : Rule := ⟨"开发和利用城市绿地地下空间，", .procedure, "征求", "城市绿化主管部门意见"⟩
theorem rule_5b060620975d_32 (e : Evidence) :
    review check_5b060620975d_32 e = .met ↔ fulfilled check_5b060620975d_32 e :=
  met_iff check_5b060620975d_32 e
example : tests check_5b060620975d_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第八条（节选）　市、县（区）人民政府有关部门，学校、新闻媒体、行业协会、公益组织等，应当加强对大气环境保护的宣传和教育，
加强工作力度核对
-/
def check_6937638dab03_8 : Rule := ⟨"市、县（区）人民政府有关部门，学校、新闻媒体、行业协会、公益组织等，", .strengthen, "加强", "对大气环境保护的宣传和教育"⟩
theorem rule_6937638dab03_8 (e : Evidence) :
    review check_6937638dab03_8 e = .met ↔ fulfilled check_6937638dab03_8 e :=
  met_iff check_6937638dab03_8 e
example : tests check_6937638dab03_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十一条（节选）　市、流域内县人民政府应当统筹兼顾上下游、左右岸和有关地区之间的需求，
统筹职责核对
-/
def check_347b81e41c5a_11 : Rule := ⟨"市、流域内县人民政府", .coordination, "统筹", "兼顾上下游、左右岸和有关地区之间的需求"⟩
theorem rule_347b81e41c5a_11 (e : Evidence) :
    review check_347b81e41c5a_11 e = .met ↔ fulfilled check_347b81e41c5a_11 e :=
  met_iff check_347b81e41c5a_11 e
example : tests check_347b81e41c5a_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十二条（节选）　市、县（区）人民政府应当引导金融机构对既有民用建筑节能改造、可再生能源在民用建筑中的应用、更低能耗建筑工程以及绿色建筑等项目提供支持。
引导职责核对
-/
def check_f8c9cf8043e2_32 : Rule := ⟨"市、县（区）人民政府", .promotion, "引导", "金融机构对既有民用建筑节能改造、可再生能源在民用建筑中的应用、更低能耗建筑工程以及绿色建筑等项目提供支持"⟩
theorem rule_f8c9cf8043e2_32 (e : Evidence) :
    review check_f8c9cf8043e2_32 e = .met ↔ fulfilled check_f8c9cf8043e2_32 e :=
  met_iff check_f8c9cf8043e2_32 e
example : tests check_f8c9cf8043e2_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十六条（节选）　市、县（区）人民政府及其文化和旅游、文物、宗教、规划和自然资源等部门，应当加强对旅游资源和环境保护的宣传工作，
加强工作力度核对
-/
def check_6749ea80942f_36 : Rule := ⟨"市、县（区）人民政府及其文化和旅游、文物、宗教、规划和自然资源等部门，", .strengthen, "加强", "对旅游资源和环境保护的宣传工作"⟩
theorem rule_6749ea80942f_36 (e : Evidence) :
    review check_6749ea80942f_36 e = .met ↔ fulfilled check_6749ea80942f_36 e :=
  met_iff check_6749ea80942f_36 e
example : tests check_6749ea80942f_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第二十条（节选）　市、县（区）人民政府应当推进智能美食、智能通讯、智能影院、智能租车、智能超市、智能零售等生活领域的智慧应用，
推进职责核对
-/
def check_e5835f755be7_20 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "智能美食、智能通讯、智能影院、智能租车、智能超市、智能零售等生活领域的智慧应用"⟩
theorem rule_e5835f755be7_20 (e : Evidence) :
    review check_e5835f755be7_20 e = .met ↔ fulfilled check_e5835f755be7_20 e :=
  met_iff check_e5835f755be7_20 e
example : tests check_e5835f755be7_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十三条（节选）　市、县（区）人民政府应当支持大数据核心技术研究、大数据创新应用、大数据创新服务，
支持职责核对
-/
def check_e5835f755be7_33 : Rule := ⟨"市、县（区）人民政府", .assistance, "支持", "大数据核心技术研究、大数据创新应用、大数据创新服务"⟩
theorem rule_e5835f755be7_33 (e : Evidence) :
    review check_e5835f755be7_33 e = .met ↔ fulfilled check_e5835f755be7_33 e :=
  met_iff check_e5835f755be7_33 e
example : tests check_e5835f755be7_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三十七条（节选）　市、县（区）人民政府应当鼓励单位和个人进行智能制造技术研究，
鼓励职责核对
-/
def check_e5835f755be7_37 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "单位和个人进行智能制造技术研究"⟩
theorem rule_e5835f755be7_37 (e : Evidence) :
    review check_e5835f755be7_37 e = .met ↔ fulfilled check_e5835f755be7_37 e :=
  met_iff check_e5835f755be7_37 e
example : tests check_e5835f755be7_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第八条（节选）　开发、利用、节约、保护水资源，应当统筹兼顾地表水、地下水和非常规水源，
统筹职责核对
-/
def check_479b0ee48358_8 : Rule := ⟨"开发、利用、节约、保护水资源，", .coordination, "统筹", "兼顾地表水、地下水和非常规水源"⟩
theorem rule_479b0ee48358_8 (e : Evidence) :
    review check_479b0ee48358_8 e = .met ↔ fulfilled check_479b0ee48358_8 e :=
  met_iff check_479b0ee48358_8 e
example : tests check_479b0ee48358_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第十条（节选）　市、县（区）人民政府水行政主管部门应当会同同级有关部门依据上一级水中长期供求规划和本地区的实际情况，
会同职责核对
-/
def check_479b0ee48358_10 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .coordination, "会同", "同级有关部门依据上一级水中长期供求规划和本地区的实际情况"⟩
theorem rule_479b0ee48358_10 (e : Evidence) :
    review check_479b0ee48358_10 e = .met ↔ fulfilled check_479b0ee48358_10 e :=
  met_iff check_479b0ee48358_10 e
example : tests check_479b0ee48358_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第九条（节选）　泉域水资源的开发利用，应当统筹地表水和地下水，
统筹职责核对
-/
def check_0d75c8bb2881_9 : Rule := ⟨"泉域水资源的开发利用，", .coordination, "统筹", "地表水和地下水"⟩
theorem rule_0d75c8bb2881_9 (e : Evidence) :
    review check_0d75c8bb2881_9 e = .met ↔ fulfilled check_0d75c8bb2881_9 e :=
  met_iff check_0d75c8bb2881_9 e
example : tests check_0d75c8bb2881_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三条（节选）　市、县（区）人民政府应当加强对本行政区域内煤炭资源的保护。
加强工作力度核对
-/
def check_a58592d3c24a_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "对本行政区域内煤炭资源的保护"⟩
theorem rule_a58592d3c24a_3 (e : Evidence) :
    review check_a58592d3c24a_3 e = .met ↔ fulfilled check_a58592d3c24a_3 e :=
  met_iff check_a58592d3c24a_3 e
example : tests check_a58592d3c24a_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十三条（节选）　市、县（区）人民政府市容环境卫生主管部门应当组织对生活垃圾进行分类收集、分类运输、分类处理。
组织职责核对
-/
def check_08e395906c66_23 : Rule := ⟨"市、县（区）人民政府市容环境卫生主管部门", .coordination, "组织", "对生活垃圾进行分类收集、分类运输、分类处理"⟩
theorem rule_08e395906c66_23 (e : Evidence) :
    review check_08e395906c66_23 e = .met ↔ fulfilled check_08e395906c66_23 e :=
  met_iff check_08e395906c66_23 e
example : tests check_08e395906c66_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第五条（节选）　电动车生产者应当加强标准管理和质量管理，
加强工作力度核对
-/
def check_e5991f501558_5 : Rule := ⟨"电动车生产者", .strengthen, "加强", "标准管理和质量管理"⟩
theorem rule_e5991f501558_5 (e : Evidence) :
    review check_e5991f501558_5 e = .met ↔ fulfilled check_e5991f501558_5 e :=
  met_iff check_e5991f501558_5 e
example : tests check_e5991f501558_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二十二条（节选）　市、浑源县人民政府有关部门，应当加强对恒山风景名胜区生态保护的日常监管，
加强工作力度核对
-/
def check_3c85cd6c83a1_22 : Rule := ⟨"市、浑源县人民政府有关部门，", .strengthen, "加强", "对恒山风景名胜区生态保护的日常监管"⟩
theorem rule_3c85cd6c83a1_22 (e : Evidence) :
    review check_3c85cd6c83a1_22 e = .met ↔ fulfilled check_3c85cd6c83a1_22 e :=
  met_iff check_3c85cd6c83a1_22 e
example : tests check_3c85cd6c83a1_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
