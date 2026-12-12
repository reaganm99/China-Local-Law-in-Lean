import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_661ebb005e7d_24 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_661ebb005e7d_24 (e) :
    evaluate check_661ebb005e7d_24 e = .opposed ↔ Violated check_661ebb005e7d_24 e :=
  conflict_iff _ _
example : tests check_661ebb005e7d_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第九条（节选）　业主应当依法行使权利、履行义务，不得以放弃权利为由不履行义务。
义务与禁止
-/
def check_e2d60c21cc54_9 : Branch := ⟨.db, "", "业主", "依法行使权利、履行义务", "以放弃权利为由不履行义务"⟩
theorem rule_e2d60c21cc54_9 (e) :
    evaluate check_e2d60c21cc54_9 e = .opposed ↔ Violated check_e2d60c21cc54_9 e :=
  conflict_iff _ _
example : tests check_e2d60c21cc54_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第十五条（节选）　业主委员会不履行组织召开业主大会会议义务的，街道办事处、乡镇人民政府应当责令业主委员会三十日内组织召开；
分句条件义务
-/
def check_e2d60c21cc54_15 : Branch := ⟨.d, "业主委员会不履行组织召开业主大会会议义务的", "街道办事处、乡镇人民政府", "责令业主委员会三十日内组织召开", ""⟩
theorem rule_e2d60c21cc54_15 (e) :
    evaluate check_e2d60c21cc54_15 e = .opposed ↔ Violated check_e2d60c21cc54_15 e :=
  conflict_iff _ _
example : tests check_e2d60c21cc54_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三十一条（节选）　建设单位将未达到法定交付条件的物业交付给业主的，应当承担相应的责任，并承担达到交付条件前的前期物业费。
条件下的两项义务
-/
def check_e2d60c21cc54_31 : Branch := ⟨.dd, "建设单位将未达到法定交付条件的物业交付给业主的", "", "承担相应的责任", "承担达到交付条件前的前期物业费"⟩
theorem rule_e2d60c21cc54_31 (e) :
    evaluate check_e2d60c21cc54_31 e = .opposed ↔ Violated check_e2d60c21cc54_31 e :=
  conflict_iff _ _
example : tests check_e2d60c21cc54_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十条（节选）　造成业主损失的，应当赔偿损失。
分句条件义务
-/
def check_e2d60c21cc54_40 : Branch := ⟨.d, "造成业主损失的", "", "赔偿损失", ""⟩
theorem rule_e2d60c21cc54_40 (e) :
    evaluate check_e2d60c21cc54_40 e = .opposed ↔ Violated check_e2d60c21cc54_40 e :=
  conflict_iff _ _
example : tests check_e2d60c21cc54_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十五条（节选）　业主将住宅改变为经营性用房的，应当遵守法律、法规以及管理规约，并经有利害关系的业主一致同意。
条件下的两项义务
-/
def check_e2d60c21cc54_45 : Branch := ⟨.dd, "业主将住宅改变为经营性用房的", "", "遵守法律、法规以及管理规约", "经有利害关系的业主一致同意"⟩
theorem rule_e2d60c21cc54_45 (e) :
    evaluate check_e2d60c21cc54_45 e = .opposed ↔ Violated check_e2d60c21cc54_45 e :=
  conflict_iff _ _
example : tests check_e2d60c21cc54_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十条（节选）　利用建筑物外立面设置夜景灯光的，应当符合本市城区夜景灯光设置规划和本市城市容貌标准，并与建筑物外立面整体景观相协调。
条件下的两项义务
-/
def check_7972b8d2b3c5_10 : Branch := ⟨.dd, "利用建筑物外立面设置夜景灯光的", "", "符合本市城区夜景灯光设置规划和本市城市容貌标准", "与建筑物外立面整体景观相协调"⟩
theorem rule_7972b8d2b3c5_10 (e) :
    evaluate check_7972b8d2b3c5_10 e = .opposed ↔ Violated check_7972b8d2b3c5_10 e :=
  conflict_iff _ _
example : tests check_7972b8d2b3c5_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第十一条（节选）　经批准占用城区重点绿地或者改变其规划用途的，建设单位应当依照市人民政府城市园林绿化主管部门指定，重建同等以上面积的绿地；
分句条件义务
-/
def check_b0a44e93ee50_11 : Branch := ⟨.d, "经批准占用城区重点绿地或者改变其规划用途的", "建设单位", "依照市人民政府城市园林绿化主管部门指定，重建同等以上面积的绿地", ""⟩
theorem rule_b0a44e93ee50_11 (e) :
    evaluate check_b0a44e93ee50_11 e = .opposed ↔ Violated check_b0a44e93ee50_11 e :=
  conflict_iff _ _
example : tests check_b0a44e93ee50_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第十七条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_b0a44e93ee50_17 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_b0a44e93ee50_17 (e) :
    evaluate check_b0a44e93ee50_17 e = .opposed ↔ Violated check_b0a44e93ee50_17 e :=
  conflict_iff _ _
example : tests check_b0a44e93ee50_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第十八条（节选）　造成绿地损失的，应当承担赔偿责任。
分句条件义务
-/
def check_b0a44e93ee50_18 : Branch := ⟨.d, "造成绿地损失的", "", "承担赔偿责任", ""⟩
theorem rule_b0a44e93ee50_18 (e) :
    evaluate check_b0a44e93ee50_18 e = .opposed ↔ Violated check_b0a44e93ee50_18 e :=
  conflict_iff _ _
example : tests check_b0a44e93ee50_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第十四条（节选）　不能密闭的，应当设置高于堆放物高度百分之十以上的严密围挡，并洒水、覆盖防尘网；
条件下的两项义务
-/
def check_31de57e66cc9_14 : Branch := ⟨.dd, "不能密闭的", "", "设置高于堆放物高度百分之十以上的严密围挡", "洒水、覆盖防尘网"⟩
theorem rule_31de57e66cc9_14 (e) :
    evaluate check_31de57e66cc9_14 e = .opposed ↔ Violated check_31de57e66cc9_14 e :=
  conflict_iff _ _
example : tests check_31de57e66cc9_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第十六条（节选）　路面破损的，应当及时修复。
分句条件义务
-/
def check_31de57e66cc9_16 : Branch := ⟨.d, "路面破损的", "", "及时修复", ""⟩
theorem rule_31de57e66cc9_16 (e) :
    evaluate check_31de57e66cc9_16 e = .opposed ↔ Violated check_31de57e66cc9_16 e :=
  conflict_iff _ _
example : tests check_31de57e66cc9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第十七条（节选）　超过三个月的，应当进行绿化、铺装或者硬化。
分句条件义务
-/
def check_31de57e66cc9_17 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者硬化", ""⟩
theorem rule_31de57e66cc9_17 (e) :
    evaluate check_31de57e66cc9_17 e = .opposed ↔ Violated check_31de57e66cc9_17 e :=
  conflict_iff _ _
example : tests check_31de57e66cc9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第四十条（节选）　劝阻、制止无效的，应当及时向有关主管部门报告。
分句条件义务
-/
def check_ac409b269bea_40 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向有关主管部门报告", ""⟩
theorem rule_ac409b269bea_40 (e) :
    evaluate check_ac409b269bea_40 e = .opposed ↔ Violated check_ac409b269bea_40 e :=
  conflict_iff _ _
example : tests check_ac409b269bea_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第三十二条（节选）　市政管网未覆盖的，应当采取水污染防治措施，不得将未经处理或者处理后不达标的污水直接排入水体。
条件下的义务与禁止
-/
def check_5322ac292f95_32 : Branch := ⟨.db, "市政管网未覆盖的", "", "采取水污染防治措施", "将未经处理或者处理后不达标的污水直接排入水体"⟩
theorem rule_5322ac292f95_32 (e) :
    evaluate check_5322ac292f95_32 e = .opposed ↔ Violated check_5322ac292f95_32 e :=
  conflict_iff _ _
example : tests check_5322ac292f95_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第四十五条（节选）　发生洪水、暴雨等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。
分句条件义务
-/
def check_5322ac292f95_45 : Branch := ⟨.d, "发生洪水、暴雨等自然灾害和水污染事件等突发情况时", "", "协同采取应急预防和处置措施", ""⟩
theorem rule_5322ac292f95_45 (e) :
    evaluate check_5322ac292f95_45 e = .opposed ↔ Violated check_5322ac292f95_45 e :=
  conflict_iff _ _
example : tests check_5322ac292f95_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十五条（节选）　设计单位应当按照海绵城市建设相关标准和技术规范开展海绵城市设计，不得降低管控指标要求和设施建设标准。
义务与禁止
-/
def check_1c53010df2f2_15 : Branch := ⟨.db, "", "设计单位", "按照海绵城市建设相关标准和技术规范开展海绵城市设计", "降低管控指标要求和设施建设标准"⟩
theorem rule_1c53010df2f2_15 (e) :
    evaluate check_1c53010df2f2_15 e = .opposed ↔ Violated check_1c53010df2f2_15 e :=
  conflict_iff _ _
example : tests check_1c53010df2f2_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十七条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用；
分句条件禁止
-/
def check_1c53010df2f2_17 : Branch := ⟨.b, "海绵城市设施未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_1c53010df2f2_17 (e) :
    evaluate check_1c53010df2f2_17 e = .opposed ↔ Violated check_1c53010df2f2_17 e :=
  conflict_iff _ _
example : tests check_1c53010df2f2_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第七条（节选）　电动自行车维修服务商、所有人或者管理人应当按照有关危险废物规定处置废旧电池，不得随意丢弃。
义务与禁止
-/
def check_86e94c4effaf_7 : Branch := ⟨.db, "", "电动自行车维修服务商、所有人或者管理人", "按照有关危险废物规定处置废旧电池", "随意丢弃"⟩
theorem rule_86e94c4effaf_7 (e) :
    evaluate check_86e94c4effaf_7 e = .opposed ↔ Violated check_86e94c4effaf_7 e :=
  conflict_iff _ _
example : tests check_86e94c4effaf_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十六条（节选）　在文化生态保护区内新建、改造或者修缮建筑物、构筑物的，应当尊重该区域的历史文化，并与传统风貌相一致。
条件下的两项义务
-/
def check_66c0ca4d7260_16 : Branch := ⟨.dd, "在文化生态保护区内新建、改造或者修缮建筑物、构筑物的", "", "尊重该区域的历史文化", "与传统风貌相一致"⟩
theorem rule_66c0ca4d7260_16 (e) :
    evaluate check_66c0ca4d7260_16 e = .opposed ↔ Violated check_66c0ca4d7260_16 e :=
  conflict_iff _ _
example : tests check_66c0ca4d7260_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
