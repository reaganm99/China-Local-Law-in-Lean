import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第五十七条（节选）　人民法院应当推进网上诉讼服务平台建设，
推进职责核对
-/
def check_1b25e04c884f_57 : Rule := ⟨"人民法院", .promotion, "推进", "网上诉讼服务平台建设"⟩
theorem rule_1b25e04c884f_57 (e : Evidence) :
    review check_1b25e04c884f_57 e = .met ↔ fulfilled check_1b25e04c884f_57 e :=
  met_iff check_1b25e04c884f_57 e
example : tests check_1b25e04c884f_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第六条（节选）　村民委员会、居民委员会应当协助开展依法养犬、文明养犬宣传教育，
协助职责核对
-/
def check_f7977615917f_6 : Rule := ⟨"村民委员会、居民委员会", .assistance, "协助", "开展依法养犬、文明养犬宣传教育"⟩
theorem rule_f7977615917f_6 (e : Evidence) :
    review check_f7977615917f_6 e = .met ↔ fulfilled check_f7977615917f_6 e :=
  met_iff check_f7977615917f_6 e
example : tests check_f7977615917f_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第三十一条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_77da23ff9927_31 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_77da23ff9927_31 (e : Evidence) :
    review check_77da23ff9927_31 e = .met ↔ fulfilled check_77da23ff9927_31 e :=
  met_iff check_77da23ff9927_31 e
example : tests check_77da23ff9927_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五十一条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_77da23ff9927_51 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_77da23ff9927_51 (e : Evidence) :
    review check_77da23ff9927_51 e = .met ↔ fulfilled check_77da23ff9927_51 e :=
  met_iff check_77da23ff9927_51 e
example : tests check_77da23ff9927_51 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第八条（节选）　市、镇人民政府（街道办事处）应当加强城市管理法律、法规的宣传与教育，
加强工作力度核对
-/
def check_ddb2befdfc25_8 : Rule := ⟨"市、镇人民政府（街道办事处）", .strengthen, "加强", "城市管理法律、法规的宣传与教育"⟩
theorem rule_ddb2befdfc25_8 (e : Evidence) :
    review check_ddb2befdfc25_8 e = .met ↔ fulfilled check_ddb2befdfc25_8 e :=
  met_iff check_ddb2befdfc25_8 e
example : tests check_ddb2befdfc25_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第十八条（节选）　城市管理综合执法部门在执法过程中，应当加强教育、告诫、引导，
加强工作力度核对
-/
def check_ddb2befdfc25_18 : Rule := ⟨"城市管理综合执法部门在执法过程中，", .strengthen, "加强", "教育、告诫、引导"⟩
theorem rule_ddb2befdfc25_18 (e : Evidence) :
    review check_ddb2befdfc25_18 e = .met ↔ fulfilled check_ddb2befdfc25_18 e :=
  met_iff check_ddb2befdfc25_18 e
example : tests check_ddb2befdfc25_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第十九条（节选）　工程项目主管部门应当督促其完成登记。
督促职责核对
-/
def check_cc5fd54fd3b5_19 : Rule := ⟨"工程项目主管部门", .procedure, "督促", "其完成登记"⟩
theorem rule_cc5fd54fd3b5_19 (e : Evidence) :
    review check_cc5fd54fd3b5_19 e = .met ↔ fulfilled check_cc5fd54fd3b5_19 e :=
  met_iff check_cc5fd54fd3b5_19 e
example : tests check_cc5fd54fd3b5_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第九条（节选）　市人民政府及其有关部门、镇人民政府（街道办事处）应当加强挥发性有机物污染防治法律、法规的宣传教育，
加强工作力度核对
-/
def check_f323c20a92b8_9 : Rule := ⟨"市人民政府及其有关部门、镇人民政府（街道办事处）", .strengthen, "加强", "挥发性有机物污染防治法律、法规的宣传教育"⟩
theorem rule_f323c20a92b8_9 (e : Evidence) :
    review check_f323c20a92b8_9 e = .met ↔ fulfilled check_f323c20a92b8_9 e :=
  met_iff check_f323c20a92b8_9 e
example : tests check_f323c20a92b8_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十六条（节选）　市人民政府及其有关部门、镇人民政府（街道办事处）应当加强文明行为宣传教育，
加强工作力度核对
-/
def check_c6ed0a405891_26 : Rule := ⟨"市人民政府及其有关部门、镇人民政府（街道办事处）", .strengthen, "加强", "文明行为宣传教育"⟩
theorem rule_c6ed0a405891_26 (e : Evidence) :
    review check_c6ed0a405891_26 e = .met ↔ fulfilled check_c6ed0a405891_26 e :=
  met_iff check_c6ed0a405891_26 e
example : tests check_c6ed0a405891_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二十七条（节选）　气象灾害应急处置工作结束后，市人民政府应当组织应急管理、民政、财政、气象、水务、交通运输、农业农村、自然资源、住房城乡建设等部门对气象灾害造成的损失进行调查和评估，
组织职责核对
-/
def check_5b537ffb3585_27 : Rule := ⟨"气象灾害应急处置工作结束后，市人民政府", .coordination, "组织", "应急管理、民政、财政、气象、水务、交通运输、农业农村、自然资源、住房城乡建设等部门对气象灾害造成的损失进行调查和评估"⟩
theorem rule_5b537ffb3585_27 (e : Evidence) :
    review check_5b537ffb3585_27 e = .met ↔ fulfilled check_5b537ffb3585_27 e :=
  met_iff check_5b537ffb3585_27 e
example : tests check_5b537ffb3585_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十条（节选）　生产建设活动中有土石方挖填的，生产建设单位应当加强施工管理，
加强工作力度核对
-/
def check_de37a1221e66_20 : Rule := ⟨"生产建设活动中有土石方挖填的，生产建设单位", .strengthen, "加强", "施工管理"⟩
theorem rule_de37a1221e66_20 (e : Evidence) :
    review check_de37a1221e66_20 e = .met ↔ fulfilled check_de37a1221e66_20 e :=
  met_iff check_de37a1221e66_20 e
example : tests check_de37a1221e66_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第二十八条（节选）　逾期未作出的，镇人民政府（街道办事处）应当协调村（居）民委员会组织召开业主大会临时会议，
协调职责核对
-/
def check_0c0536d35958_28 : Rule := ⟨"逾期未作出的，镇人民政府（街道办事处）", .coordination, "协调", "村（居）民委员会组织召开业主大会临时会议"⟩
theorem rule_0c0536d35958_28 (e : Evidence) :
    review check_0c0536d35958_28 e = .met ↔ fulfilled check_0c0536d35958_28 e :=
  met_iff check_0c0536d35958_28 e
example : tests check_0c0536d35958_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十一条（节选）　有关行业协会应当协助市人民政府、镇人民政府（街道办事处、园区管理委员会）推进产业引导退出工作。
协助职责核对
-/
def check_01c1ef5b7e52_11 : Rule := ⟨"有关行业协会", .assistance, "协助", "市人民政府、镇人民政府（街道办事处、园区管理委员会）推进产业引导退出工作"⟩
theorem rule_01c1ef5b7e52_11 (e : Evidence) :
    review check_01c1ef5b7e52_11 e = .met ↔ fulfilled check_01c1ef5b7e52_11 e :=
  met_iff check_01c1ef5b7e52_11 e
example : tests check_01c1ef5b7e52_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十八条（节选）　市人民政府相关主管部门、镇人民政府（街道办事处、园区管理委员会）应当加强自行车基础设施建设，
加强工作力度核对
-/
def check_01c1ef5b7e52_18 : Rule := ⟨"市人民政府相关主管部门、镇人民政府（街道办事处、园区管理委员会）", .strengthen, "加强", "自行车基础设施建设"⟩
theorem rule_01c1ef5b7e52_18 (e : Evidence) :
    review check_01c1ef5b7e52_18 e = .met ↔ fulfilled check_01c1ef5b7e52_18 e :=
  met_iff check_01c1ef5b7e52_18 e
example : tests check_01c1ef5b7e52_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第二十二条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当推进污水处理厂、截污管网的建设，
推进职责核对
-/
def check_01c1ef5b7e52_22 : Rule := ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .promotion, "推进", "污水处理厂、截污管网的建设"⟩
theorem rule_01c1ef5b7e52_22 (e : Evidence) :
    review check_01c1ef5b7e52_22 e = .met ↔ fulfilled check_01c1ef5b7e52_22 e :=
  met_iff check_01c1ef5b7e52_22 e
example : tests check_01c1ef5b7e52_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十二条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当加强城乡建筑垃圾治理机制的建设，
加强工作力度核对
-/
def check_01c1ef5b7e52_32 : Rule := ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .strengthen, "加强", "城乡建筑垃圾治理机制的建设"⟩
theorem rule_01c1ef5b7e52_32 (e : Evidence) :
    review check_01c1ef5b7e52_32 e = .met ↔ fulfilled check_01c1ef5b7e52_32 e :=
  met_iff check_01c1ef5b7e52_32 e
example : tests check_01c1ef5b7e52_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十六条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当加强湿地生态系统的保护与修复，
加强工作力度核对
-/
def check_01c1ef5b7e52_36 : Rule := ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .strengthen, "加强", "湿地生态系统的保护与修复"⟩
theorem rule_01c1ef5b7e52_36 (e : Evidence) :
    review check_01c1ef5b7e52_36 e = .met ↔ fulfilled check_01c1ef5b7e52_36 e :=
  met_iff check_01c1ef5b7e52_36 e
example : tests check_01c1ef5b7e52_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第四十九条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当加大科技投入力度，
加强工作力度核对
-/
def check_01c1ef5b7e52_49 : Rule := ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", .strengthen, "加大", "科技投入力度"⟩
theorem rule_01c1ef5b7e52_49 (e : Evidence) :
    review check_01c1ef5b7e52_49 e = .met ↔ fulfilled check_01c1ef5b7e52_49 e :=
  met_iff check_01c1ef5b7e52_49 e
example : tests check_01c1ef5b7e52_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第七条（节选）　镇人民政府（街道办事处）应当统筹辖区内的电动自行车管理工作，
统筹职责核对
-/
def check_005da758baf8_7 : Rule := ⟨"镇人民政府（街道办事处）", .coordination, "统筹", "辖区内的电动自行车管理工作"⟩
theorem rule_005da758baf8_7 (e : Evidence) :
    review check_005da758baf8_7 e = .met ↔ fulfilled check_005da758baf8_7 e :=
  met_iff check_005da758baf8_7 e
example : tests check_005da758baf8_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十一条（节选）　市人民政府有关部门、长安镇和黄江镇人民政府应当会同深圳市人民政府有关部门、相关区人民政府实施跨界河段的保洁工作，
会同职责核对
-/
def check_5f2ea196e95c_11 : Rule := ⟨"市人民政府有关部门、长安镇和黄江镇人民政府", .coordination, "会同", "深圳市人民政府有关部门、相关区人民政府实施跨界河段的保洁工作"⟩
theorem rule_5f2ea196e95c_11 (e : Evidence) :
    review check_5f2ea196e95c_11 e = .met ↔ fulfilled check_5f2ea196e95c_11 e :=
  met_iff check_5f2ea196e95c_11 e
example : tests check_5f2ea196e95c_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十五条（节选）　市人民政府有关部门、长安镇和黄江镇人民政府应当会同深圳市人民政府有关部门、相关区人民政府共同加强对茅洲河流域内工业文明、水治理文化的保护，
会同职责核对
-/
def check_5f2ea196e95c_15 : Rule := ⟨"市人民政府有关部门、长安镇和黄江镇人民政府", .coordination, "会同", "深圳市人民政府有关部门、相关区人民政府共同加强对茅洲河流域内工业文明、水治理文化的保护"⟩
theorem rule_5f2ea196e95c_15 (e : Evidence) :
    review check_5f2ea196e95c_15 e = .met ↔ fulfilled check_5f2ea196e95c_15 e :=
  met_iff check_5f2ea196e95c_15 e
example : tests check_5f2ea196e95c_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十六条（节选）　市人民政府有关部门、长安镇和黄江镇人民政府应当会同深圳市人民政府有关部门、相关区人民政府共同推进茅洲河流域碧道、滨水风貌区建设，
会同职责核对
-/
def check_5f2ea196e95c_16 : Rule := ⟨"市人民政府有关部门、长安镇和黄江镇人民政府", .coordination, "会同", "深圳市人民政府有关部门、相关区人民政府共同推进茅洲河流域碧道、滨水风貌区建设"⟩
theorem rule_5f2ea196e95c_16 (e : Evidence) :
    review check_5f2ea196e95c_16 e = .met ↔ fulfilled check_5f2ea196e95c_16 e :=
  met_iff check_5f2ea196e95c_16 e
example : tests check_5f2ea196e95c_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十七条（节选）　列入江库联网工程的湖泊、水库的管理单位应当协同有关部门做好湖区、库区备用水源水质的保护工作。
协同职责核对
-/
def check_9e981f3d65a4_17 : Rule := ⟨"列入江库联网工程的湖泊、水库的管理单位", .coordination, "协同", "有关部门做好湖区、库区备用水源水质的保护工作"⟩
theorem rule_9e981f3d65a4_17 (e : Evidence) :
    review check_9e981f3d65a4_17 e = .met ↔ fulfilled check_9e981f3d65a4_17 e :=
  met_iff check_9e981f3d65a4_17 e
example : tests check_9e981f3d65a4_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十八条（节选）　市人民政府及其林业部门、饮用水源所在地镇人民政府（街道办事处）应当加强辖区内饮用水源保护区及相关流域、区域的生态建设工作，
加强工作力度核对
-/
def check_9e981f3d65a4_28 : Rule := ⟨"市人民政府及其林业部门、饮用水源所在地镇人民政府（街道办事处）", .strengthen, "加强", "辖区内饮用水源保护区及相关流域、区域的生态建设工作"⟩
theorem rule_9e981f3d65a4_28 (e : Evidence) :
    review check_9e981f3d65a4_28 e = .met ↔ fulfilled check_9e981f3d65a4_28 e :=
  met_iff check_9e981f3d65a4_28 e
example : tests check_9e981f3d65a4_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
