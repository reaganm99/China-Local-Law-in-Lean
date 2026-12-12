import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第二十九条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_fa2edce6597d_29 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_fa2edce6597d_29 (f : Key → Fact) :
    evaluate check_fa2edce6597d_29 f = .opposed ↔ Opposed check_fa2edce6597d_29 f :=
  opposed_iff _ _
example : probes check_fa2edce6597d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四十八条（节选）　法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_fa2edce6597d_48 : Clause := .duty "法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_fa2edce6597d_48 (f : Key → Fact) :
    evaluate check_fa2edce6597d_48 f = .opposed ↔ Opposed check_fa2edce6597d_48 f :=
  opposed_iff _ _
example : probes check_fa2edce6597d_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四十九条（节选）　法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_fa2edce6597d_49 : Clause := .duty "法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_fa2edce6597d_49 (f : Key → Fact) :
    evaluate check_fa2edce6597d_49 f = .opposed ↔ Opposed check_fa2edce6597d_49 f :=
  opposed_iff _ _
example : probes check_fa2edce6597d_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第五十一条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_fa2edce6597d_51 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_fa2edce6597d_51 (f : Key → Fact) :
    evaluate check_fa2edce6597d_51 f = .opposed ↔ Opposed check_fa2edce6597d_51 f :=
  opposed_iff _ _
example : probes check_fa2edce6597d_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十条（节选）　业主对公示内容有异议的，物业服务人应当予以答复。
条件义务
-/
def check_9f9e3262f5df_30 : Clause := .duty "业主对公示内容有异议的" "物业服务人" "予以答复"
theorem rule_9f9e3262f5df_30 (f : Key → Fact) :
    evaluate check_9f9e3262f5df_30 f = .opposed ↔ Opposed check_9f9e3262f5df_30 f :=
  opposed_iff _ _
example : probes check_9f9e3262f5df_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十九条（节选）　业主、物业使用人在住宅小区内饲养犬只的，应当依法实施犬只狂犬病免疫接种。
条件义务
-/
def check_9f9e3262f5df_39 : Clause := .duty "业主、物业使用人在住宅小区内饲养犬只的" "" "依法实施犬只狂犬病免疫接种"
theorem rule_9f9e3262f5df_39 (f : Key → Fact) :
    evaluate check_9f9e3262f5df_39 f = .opposed ↔ Opposed check_9f9e3262f5df_39 f :=
  opposed_iff _ _
example : probes check_9f9e3262f5df_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第二十八条（节选）　保护责任人不具备保护能力的，县级以上人民政府应当采取措施进行保护。
条件义务
-/
def check_9c8f83b0b965_28 : Clause := .duty "保护责任人不具备保护能力的" "县级以上人民政府" "采取措施进行保护"
theorem rule_9c8f83b0b965_28 (f : Key → Fact) :
    evaluate check_9c8f83b0b965_28 f = .opposed ↔ Opposed check_9c8f83b0b965_28 f :=
  opposed_iff _ _
example : probes check_9c8f83b0b965_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第七条（节选）　单位和个人向古银杏树主管部门报告未登记的古银杏树的，古银杏树主管部门应当及时进行调查并认定。
条件义务
-/
def check_c530c4d65959_7 : Clause := .duty "单位和个人向古银杏树主管部门报告未登记的古银杏树的" "古银杏树主管部门" "及时进行调查并认定"
theorem rule_c530c4d65959_7 (f : Key → Fact) :
    evaluate check_c530c4d65959_7 f = .opposed ↔ Opposed check_c530c4d65959_7 f :=
  opposed_iff _ _
example : probes check_c530c4d65959_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第十条（节选）　古银杏树养护责任人发生变更的，应当由古银杏树主管部门确认后办理养护责任转移手续。
条件义务
-/
def check_c530c4d65959_10 : Clause := .duty "古银杏树养护责任人发生变更的" "" "由古银杏树主管部门确认后办理养护责任转移手续"
theorem rule_c530c4d65959_10 (f : Key → Fact) :
    evaluate check_c530c4d65959_10 f = .opposed ↔ Opposed check_c530c4d65959_10 f :=
  opposed_iff _ _
example : probes check_c530c4d65959_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第十二条（节选）　建设项目影响古银杏树正常生长的，建设单位应当采取避让和保护措施。
条件义务
-/
def check_c530c4d65959_12 : Clause := .duty "建设项目影响古银杏树正常生长的" "建设单位" "采取避让和保护措施"
theorem rule_c530c4d65959_12 (f : Key → Fact) :
    evaluate check_c530c4d65959_12 f = .opposed ↔ Opposed check_c530c4d65959_12 f :=
  opposed_iff _ _
example : probes check_c530c4d65959_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第二十二条（节选）　因污染受到损害的当事人向人民法院提起诉讼的，负有饮用水水源监督管理职责的部门和有关社会团体应当依法为当事人在确定污染源、污染范围及污染造成的损失等事故调查方面提供支持。
条件义务
-/
def check_2700e951775a_22 : Clause := .duty "因污染受到损害的当事人向人民法院提起诉讼的" "负有饮用水水源监督管理职责的部门和有关社会团体" "依法为当事人在确定污染源、污染范围及污染造成的损失等事故调查方面提供支持"
theorem rule_2700e951775a_22 (f : Key → Fact) :
    evaluate check_2700e951775a_22 f = .opposed ↔ Opposed check_2700e951775a_22 f :=
  opposed_iff _ _
example : probes check_2700e951775a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885
原文节选
第十五条（节选）　对打击报复制止人、举报人的，公安机关应当依法追究法律责任。
条件义务
-/
def check_3f37228aeffc_15 : Clause := .duty "对打击报复制止人、举报人的" "公安机关" "依法追究法律责任"
theorem rule_3f37228aeffc_15 (f : Key → Fact) :
    evaluate check_3f37228aeffc_15 f = .opposed ↔ Opposed check_3f37228aeffc_15 f :=
  opposed_iff _ _
example : probes check_3f37228aeffc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十条（节选）　对不符合国土空间用途管制要求的，自然资源和城乡建设主管部门不得办理规划许可。
条件禁止
-/
def check_df40b98d88bb_10 : Clause := .ban "对不符合国土空间用途管制要求的" "自然资源和城乡建设主管部门" "办理规划许可"
theorem rule_df40b98d88bb_10 (f : Key → Fact) :
    evaluate check_df40b98d88bb_10 f = .opposed ↔ Opposed check_df40b98d88bb_10 f :=
  opposed_iff _ _
example : probes check_df40b98d88bb_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十二条（节选）　已经建成的，市、县（市、区）人民政府应当限期予以关闭、搬迁、转产或者改造。
条件义务
-/
def check_df40b98d88bb_12 : Clause := .duty "已经建成的" "市、县（市、区）人民政府" "限期予以关闭、搬迁、转产或者改造"
theorem rule_df40b98d88bb_12 (f : Key → Fact) :
    evaluate check_df40b98d88bb_12 f = .opposed ↔ Opposed check_df40b98d88bb_12 f :=
  opposed_iff _ _
example : probes check_df40b98d88bb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十八条（节选）　其他区域内从事畜禽规模养殖的，应当严格控制畜禽养殖污染物排放。
条件义务
-/
def check_df40b98d88bb_28 : Clause := .duty "其他区域内从事畜禽规模养殖的" "" "严格控制畜禽养殖污染物排放"
theorem rule_df40b98d88bb_28 (f : Key → Fact) :
    evaluate check_df40b98d88bb_28 f = .opposed ↔ Opposed check_df40b98d88bb_28 f :=
  opposed_iff _ _
example : probes check_df40b98d88bb_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十三条（节选）　市、县（市、区）人民政府生态环境、水行政等主管部门应当按照各自职责对府澴河流域水质、水文等进行监测，并建立信息共享机制。
并列义务
-/
def check_df40b98d88bb_33 : Clause := .both "市、县（市、区）人民政府生态环境、水行政等主管部门" "按照各自职责对府澴河流域水质、水文等进行监测" "建立信息共享机制"
theorem rule_df40b98d88bb_33 (f : Key → Fact) :
    evaluate check_df40b98d88bb_33 f = .opposed ↔ Opposed check_df40b98d88bb_33 f :=
  opposed_iff _ _
example : probes check_df40b98d88bb_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第二十条（节选）　利用曾随文化遗址拍摄制作电影、电视等影像资料以及举办大型活动的，应当征得文化和旅游部门的同意。
条件义务
-/
def check_8fa10b9555eb_20 : Clause := .duty "利用曾随文化遗址拍摄制作电影、电视等影像资料以及举办大型活动的" "" "征得文化和旅游部门的同意"
theorem rule_8fa10b9555eb_20 (f : Key → Fact) :
    evaluate check_8fa10b9555eb_20 f = .opposed ↔ Opposed check_8fa10b9555eb_20 f :=
  opposed_iff _ _
example : probes check_8fa10b9555eb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十五条（节选）　确需在私人庭院等位置充电的，应当确保安全。
条件义务
-/
def check_fb02ac69ccf7_25 : Clause := .duty "确需在私人庭院等位置充电的" "" "确保安全"
theorem rule_fb02ac69ccf7_25 (f : Key → Fact) :
    evaluate check_fb02ac69ccf7_25 f = .opposed ↔ Opposed check_fb02ac69ccf7_25 f :=
  opposed_iff _ _
example : probes check_fb02ac69ccf7_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十七条（节选）　已经建成的城市道路没有建设非机动车道的，应当采取措施逐步建设。
条件义务
-/
def check_fb02ac69ccf7_27 : Clause := .duty "已经建成的城市道路没有建设非机动车道的" "" "采取措施逐步建设"
theorem rule_fb02ac69ccf7_27 (f : Key → Fact) :
    evaluate check_fb02ac69ccf7_27 f = .opposed ↔ Opposed check_fb02ac69ccf7_27 f :=
  opposed_iff _ _
example : probes check_fb02ac69ccf7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十五条（节选）　市、县（市、区）人民政府应当将绿色矿山建设要求纳入采矿权出让公告，并在采矿权出让合同中明确绿色矿山建设相关条款和未履行建设绿色矿山义务的违约责任。
并列义务
-/
def check_36ecfb962fd3_15 : Clause := .both "市、县（市、区）人民政府" "将绿色矿山建设要求纳入采矿权出让公告" "在采矿权出让合同中明确绿色矿山建设相关条款和未履行建设绿色矿山义务的违约责任"
theorem rule_36ecfb962fd3_15 (f : Key → Fact) :
    evaluate check_36ecfb962fd3_15 f = .opposed ↔ Opposed check_36ecfb962fd3_15 f :=
  opposed_iff _ _
example : probes check_36ecfb962fd3_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
