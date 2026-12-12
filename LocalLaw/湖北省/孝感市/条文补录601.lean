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

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_94b268257578_28 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_94b268257578_28 (e) :
    evaluate check_94b268257578_28 e = .opposed ↔ Violated check_94b268257578_28 e :=
  conflict_iff _ _
example : tests check_94b268257578_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第八条（节选）　采用书面征求意见形式的，应当将征求意见书直接送达业主；
分句条件义务
-/
def check_da7643d3e17b_8 : Branch := ⟨.d, "采用书面征求意见形式的", "", "将征求意见书直接送达业主", ""⟩
theorem rule_da7643d3e17b_8 (e) :
    evaluate check_da7643d3e17b_8 e = .opposed ↔ Violated check_da7643d3e17b_8 e :=
  conflict_iff _ _
example : tests check_da7643d3e17b_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第九条（节选）　业主代表参加业主代表大会会议前，应当事先书面征求其所代表的业主意见，并将经业主本人签字的书面意见在业主代表大会会议上如实反映。
条件下的两项义务
-/
def check_da7643d3e17b_9 : Branch := ⟨.dd, "业主代表参加业主代表大会会议前", "", "事先书面征求其所代表的业主意见", "将经业主本人签字的书面意见在业主代表大会会议上如实反映"⟩
theorem rule_da7643d3e17b_9 (e) :
    evaluate check_da7643d3e17b_9 e = .opposed ↔ Violated check_da7643d3e17b_9 e :=
  conflict_iff _ _
example : tests check_da7643d3e17b_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第二十条（节选）　在业主大会选聘物业服务企业之前，建设单位应当通过招投标方式选聘物业服务企业对物业进行前期管理，并与物业服务企业签订书面的前期物业服务合同。
条件下的两项义务
-/
def check_da7643d3e17b_20 : Branch := ⟨.dd, "在业主大会选聘物业服务企业之前", "建设单位", "通过招投标方式选聘物业服务企业对物业进行前期管理", "与物业服务企业签订书面的前期物业服务合同"⟩
theorem rule_da7643d3e17b_20 (e) :
    evaluate check_da7643d3e17b_20 e = .opposed ↔ Violated check_da7643d3e17b_20 e :=
  conflict_iff _ _
example : tests check_da7643d3e17b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第三十一条（节选）　供水、供电、供气等专业经营单位应当按照最终用户使用的计量器具显示的量值向其收取费用，不得转嫁户外管线或者其他设施的损耗和损失。
义务与禁止
-/
def check_da7643d3e17b_31 : Branch := ⟨.db, "", "供水、供电、供气等专业经营单位", "按照最终用户使用的计量器具显示的量值向其收取费用", "转嫁户外管线或者其他设施的损耗和损失"⟩
theorem rule_da7643d3e17b_31 (e) :
    evaluate check_da7643d3e17b_31 e = .opposed ↔ Violated check_da7643d3e17b_31 e :=
  conflict_iff _ _
example : tests check_da7643d3e17b_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十七条（节选）　利用人防工程设置停车位的，使用人应当落实维护管理责任，不得影响其战时防空效能和应急避险功能。
条件下的义务与禁止
-/
def check_eda5b6702c72_27 : Branch := ⟨.db, "利用人防工程设置停车位的", "使用人", "落实维护管理责任", "影响其战时防空效能和应急避险功能"⟩
theorem rule_eda5b6702c72_27 (e) :
    evaluate check_eda5b6702c72_27 e = .opposed ↔ Violated check_eda5b6702c72_27 e :=
  conflict_iff _ _
example : tests check_eda5b6702c72_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十五条（节选）　农村公路养护工程竣工后，应当按照国家有关规定进行验收；
分句条件义务
-/
def check_755d4a1cd18f_15 : Branch := ⟨.d, "农村公路养护工程竣工后", "", "按照国家有关规定进行验收", ""⟩
theorem rule_755d4a1cd18f_15 (e) :
    evaluate check_755d4a1cd18f_15 e = .opposed ↔ Violated check_755d4a1cd18f_15 e :=
  conflict_iff _ _
example : tests check_755d4a1cd18f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十七条（节选）　因自然灾害或者其他突发事件造成农村公路中断或者严重损坏时，县（市、区）人民政府应当组织交通运输部门、乡镇人民政府等进行抢通或者修复；
分句条件义务
-/
def check_755d4a1cd18f_17 : Branch := ⟨.d, "因自然灾害或者其他突发事件造成农村公路中断或者严重损坏时", "县（市、区）人民政府", "组织交通运输部门、乡镇人民政府等进行抢通或者修复", ""⟩
theorem rule_755d4a1cd18f_17 (e) :
    evaluate check_755d4a1cd18f_17 e = .opposed ↔ Violated check_755d4a1cd18f_17 e :=
  conflict_iff _ _
example : tests check_755d4a1cd18f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十四条（节选）　造成损坏的，应当按照不低于该段农村公路原有的技术标准及时予以修复、改建或者给予相应的经济补偿。
分句条件义务
-/
def check_755d4a1cd18f_24 : Branch := ⟨.d, "造成损坏的", "", "按照不低于该段农村公路原有的技术标准及时予以修复、改建或者给予相应的经济补偿", ""⟩
theorem rule_755d4a1cd18f_24 (e) :
    evaluate check_755d4a1cd18f_24 e = .opposed ↔ Violated check_755d4a1cd18f_24 e :=
  conflict_iff _ _
example : tests check_755d4a1cd18f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十五条（节选）　建设单位或者个人依法取得建设工程规划许可证后、开工建设前，应当在施工现场醒目位置设置公示牌，公示经审定的修建性详细规划或者建设工程设计方案的总平面图。
分句条件义务
-/
def check_1e8de67a4b4a_35 : Branch := ⟨.d, "建设单位或者个人依法取得建设工程规划许可证后、开工建设前", "", "在施工现场醒目位置设置公示牌，公示经审定的修建性详细规划或者建设工程设计方案的总平面图", ""⟩
theorem rule_1e8de67a4b4a_35 (e) :
    evaluate check_1e8de67a4b4a_35 e = .opposed ↔ Violated check_1e8de67a4b4a_35 e :=
  conflict_iff _ _
example : tests check_1e8de67a4b4a_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十条（节选）　建设工程设计单位不得违反相关技术规范和城乡规划主管部门提出的规划条件进行建设工程设计，不得向未取得建筑红线图的建设项目出具正式的施工图纸。
两项禁止
-/
def check_1e8de67a4b4a_40 : Branch := ⟨.bb, "", "建设工程设计单位", "违反相关技术规范和城乡规划主管部门提出的规划条件进行建设工程设计", "向未取得建筑红线图的建设项目出具正式的施工图纸"⟩
theorem rule_1e8de67a4b4a_40 (e) :
    evaluate check_1e8de67a4b4a_40 e = .opposed ↔ Violated check_1e8de67a4b4a_40 e :=
  conflict_iff _ _
example : tests check_1e8de67a4b4a_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第四十四条（节选）　属于危房确需改造的，不得增加建筑面积，不得改变原有建筑的基底、形体、高度等。
条件下的两项禁止
-/
def check_1e8de67a4b4a_44 : Branch := ⟨.bb, "属于危房确需改造的", "", "增加建筑面积", "改变原有建筑的基底、形体、高度等"⟩
theorem rule_1e8de67a4b4a_44 (e) :
    evaluate check_1e8de67a4b4a_44 e = .opposed ↔ Violated check_1e8de67a4b4a_44 e :=
  conflict_iff _ _
example : tests check_1e8de67a4b4a_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第五十九条（节选）　未依法签订施工合同或者当事人提供的施工合同价明显低于市场价格的，应当委托有资质的造价咨询机构评估确定。
分句条件义务
-/
def check_1e8de67a4b4a_59 : Branch := ⟨.d, "未依法签订施工合同或者当事人提供的施工合同价明显低于市场价格的", "", "委托有资质的造价咨询机构评估确定", ""⟩
theorem rule_1e8de67a4b4a_59 (e) :
    evaluate check_1e8de67a4b4a_59 e = .opposed ↔ Violated check_1e8de67a4b4a_59 e :=
  conflict_iff _ _
example : tests check_1e8de67a4b4a_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十五条（节选）　临街门店经营者应当在店内从事经营活动，不得在店外堆物、经营和作业。
义务与禁止
-/
def check_43dd72750018_25 : Branch := ⟨.db, "", "临街门店经营者", "在店内从事经营活动", "在店外堆物、经营和作业"⟩
theorem rule_43dd72750018_25 (e) :
    evaluate check_43dd72750018_25 e = .opposed ↔ Violated check_43dd72750018_25 e :=
  conflict_iff _ _
example : tests check_43dd72750018_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第四十条（节选）　任何单位和个人不得擅自砍伐、移植城市树木，不得擅自占用城市绿地或者改变绿地性质。
两项禁止
-/
def check_43dd72750018_40 : Branch := ⟨.bb, "", "任何单位和个人", "擅自砍伐、移植城市树木", "擅自占用城市绿地或者改变绿地性质"⟩
theorem rule_43dd72750018_40 (e) :
    evaluate check_43dd72750018_40 e = .opposed ↔ Violated check_43dd72750018_40 e :=
  conflict_iff _ _
example : tests check_43dd72750018_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十六条（节选）　其他区域内从事畜禽规模养殖的，应当严格控制畜禽养殖污染物排放。
分句条件义务
-/
def check_8876d6ab3c17_26 : Branch := ⟨.d, "其他区域内从事畜禽规模养殖的", "", "严格控制畜禽养殖污染物排放", ""⟩
theorem rule_8876d6ab3c17_26 (e) :
    evaluate check_8876d6ab3c17_26 e = .opposed ↔ Violated check_8876d6ab3c17_26 e :=
  conflict_iff _ _
example : tests check_8876d6ab3c17_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第五十条（节选）　任何单位和个人违反国家规定造成府澴河流域生态环境损害的，应当按照有关规定对受损的生态环境进行修复或者开展替代性修复，承担生态环境损害赔偿责任。
分句条件义务
-/
def check_8876d6ab3c17_50 : Branch := ⟨.d, "任何单位和个人违反国家规定造成府澴河流域生态环境损害的", "", "按照有关规定对受损的生态环境进行修复或者开展替代性修复，承担生态环境损害赔偿责任", ""⟩
theorem rule_8876d6ab3c17_50 (e) :
    evaluate check_8876d6ab3c17_50 e = .opposed ↔ Violated check_8876d6ab3c17_50 e :=
  conflict_iff _ _
example : tests check_8876d6ab3c17_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十九条（节选）　加装电梯未明确使用管理单位的，不得投入使用。
分句条件禁止
-/
def check_20238084f8b0_19 : Branch := ⟨.b, "加装电梯未明确使用管理单位的", "", "投入使用", ""⟩
theorem rule_20238084f8b0_19 (e) :
    evaluate check_20238084f8b0_19 e = .opposed ↔ Violated check_20238084f8b0_19 e :=
  conflict_iff _ _
example : tests check_20238084f8b0_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第九条（节选）　自然资源和规划部门组织编制或者修改国土空间总体规划时，应当明确海绵城市建设目标和要求，并将海绵城市专项规划内容纳入国土空间规划实施监督信息系统。
条件下的两项义务
-/
def check_f565945dc484_9 : Branch := ⟨.dd, "自然资源和规划部门组织编制或者修改国土空间总体规划时", "", "明确海绵城市建设目标和要求", "将海绵城市专项规划内容纳入国土空间规划实施监督信息系统"⟩
theorem rule_f565945dc484_9 (e) :
    evaluate check_f565945dc484_9 e = .opposed ↔ Violated check_f565945dc484_9 e :=
  conflict_iff _ _
example : tests check_f565945dc484_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第十三条（节选）　对申请材料齐全、符合法定形式的，应当当场登记并发放号牌、行驶证；
分句条件义务
-/
def check_7637e0731276_13 : Branch := ⟨.d, "对申请材料齐全、符合法定形式的", "", "当场登记并发放号牌、行驶证", ""⟩
theorem rule_7637e0731276_13 (e) :
    evaluate check_7637e0731276_13 e = .opposed ↔ Violated check_7637e0731276_13 e :=
  conflict_iff _ _
example : tests check_7637e0731276_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第十七条（节选）　任何单位和个人不得伪造、变造或者使用伪造、变造的电动自行车号牌，不得使用其他电动自行车的号牌。
两项禁止
-/
def check_7637e0731276_17 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、变造或者使用伪造、变造的电动自行车号牌", "使用其他电动自行车的号牌"⟩
theorem rule_7637e0731276_17 (e) :
    evaluate check_7637e0731276_17 e = .opposed ↔ Violated check_7637e0731276_17 e :=
  conflict_iff _ _
example : tests check_7637e0731276_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文节选
第二十一条（节选）　已建居民住宅区、单位未设置公共停车区域的，应当根据实际情况划定相对集中的电动自行车停放场地。
分句条件义务
-/
def check_7637e0731276_21 : Branch := ⟨.d, "已建居民住宅区、单位未设置公共停车区域的", "", "根据实际情况划定相对集中的电动自行车停放场地", ""⟩
theorem rule_7637e0731276_21 (e) :
    evaluate check_7637e0731276_21 e = .opposed ↔ Violated check_7637e0731276_21 e :=
  conflict_iff _ _
example : tests check_7637e0731276_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第二十七条（节选）　发现异常情况时，应当及时采取措施并立即向有关主管部门报告。
分句条件义务
-/
def check_0e4efea901d2_27 : Branch := ⟨.d, "发现异常情况时", "", "及时采取措施并立即向有关主管部门报告", ""⟩
theorem rule_0e4efea901d2_27 (e) :
    evaluate check_0e4efea901d2_27 e = .opposed ↔ Violated check_0e4efea901d2_27 e :=
  conflict_iff _ _
example : tests check_0e4efea901d2_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
