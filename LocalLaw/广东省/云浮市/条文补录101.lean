import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文
第三十四条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2a8025cadf57_34 := moreThanHalf
theorem rule_2a8025cadf57_34 (total yes : Nat) :
    check_2a8025cadf57_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a8025cadf57_34 6 3, check_2a8025cadf57_34 6 4, check_2a8025cadf57_34 5 3, check_2a8025cadf57_34 5 6, check_2a8025cadf57_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文
第四十三条　常务委员会会议审议部分修改的地方性法规案、废止的地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议报告或者常务委员会有关工作机构的审查报告，由会议进行审议。法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见、常务委员会有关工作机构的审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_2a8025cadf57_43 := moreThanHalf
theorem rule_2a8025cadf57_43 (total yes : Nat) :
    check_2a8025cadf57_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a8025cadf57_43 6 3, check_2a8025cadf57_43 6 4, check_2a8025cadf57_43 5 3, check_2a8025cadf57_43 5 6, check_2a8025cadf57_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文
第四十九条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_2a8025cadf57_49 := moreThanHalf
theorem rule_2a8025cadf57_49 (total yes : Nat) :
    check_2a8025cadf57_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2a8025cadf57_49 6 3, check_2a8025cadf57_49 6 4, check_2a8025cadf57_49 5 3, check_2a8025cadf57_49 5 6, check_2a8025cadf57_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文
第七条　编制工业园区总体发展规划，应当进行安全风险评估和专家论证，并征求有关部门、利害关系人和公众的意见。工业园区管理机构应当将工业园区总体发展规划草案予以公示，公示的时间不得少于三十日。
对评估、论证意见及部门、利害关系人和公众等的意见，应当在报送审批的材料中附具意见采纳情况及理由。
经批准的工业园区总体发展规划应当向社会公布，接受公众监督。
工业园区总体发展规划经批准后，任何单位和个人不得擅自变更和调整。确需变更或者调整的，按照原编制和审批程序办理。
数量下限 · 「不得少于三十日」
-/
def check_116f64bd05ae_7 := floorMet 30
theorem rule_116f64bd05ae_7 (actual : Nat) : check_116f64bd05ae_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_116f64bd05ae_7 29, check_116f64bd05ae_7 30, check_116f64bd05ae_7 31) = (false, true, true) := by decide

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文
第三十八条　违反本条例规定，有下列行为之一的，由气象主管机构按照权限责令改正，给予警告，可以并处五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）非法向社会发布暴雨预警信号；
（二）传播虚假的或者通过非法渠道获取的暴雨灾害预警信息和灾害灾情；
（三）广播、电视、报刊、网络等媒体和通信运营单位未按照要求向公众传播暴雨预警信号。
罚款上限 · 「五万元以下罚款」
-/
def check_a3bfdf7b4694_38 := ceilingMet 5000000
theorem rule_a3bfdf7b4694_38 (actual : Nat) : check_a3bfdf7b4694_38 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a3bfdf7b4694_38 4999999, check_a3bfdf7b4694_38 5000000, check_a3bfdf7b4694_38 5000001) = (true, true, false) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第十六条　村庄规划草案编制完成后，应当在村内公共场所公告不少于三十日，并采取座谈会、听证会、论证会等多种形式征求和听取专家、村民的意见。
对专家和村民意见，应当予以充分考虑，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不少于三十日」
-/
def check_598401ebae92_16 := floorMet 30
theorem rule_598401ebae92_16 (actual : Nat) : check_598401ebae92_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_598401ebae92_16 29, check_598401ebae92_16 30, check_598401ebae92_16 31) = (false, true, true) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第二十七条　建设单位或者个人向镇人民政府提出办理乡村建设规划许可证的书面申请，县（市、区）人民政府自然资源主管部门或者经依法接受委托的镇人民政府应当在规定的期限内作出是否许可的决定；不予许可的，应当书面告知理由。
乡村建设规划许可证核发前应当进行审批前公示，公示期不少于十日；乡村建设规划许可证核发后应当依法进行审批后公告。
数量下限 · 「不少于十日」
-/
def check_598401ebae92_27 := floorMet 10
theorem rule_598401ebae92_27 (actual : Nat) : check_598401ebae92_27 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_598401ebae92_27 9, check_598401ebae92_27 10, check_598401ebae92_27 11) = (false, true, true) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第三十六条　农村村民申请宅基地应当以户为单位，按照以下程序办理：
（一）农户向所在村民小组提出宅基地和建房书面申请。村民小组收到申请后，提交村民小组会议讨论，并将申请理由、拟用地位置和面积、拟建房层高和面积、是否符合“一户一宅”等情况在本小组范围内公示，公示时间不得少于五日；
（二）公示无异议或者异议不成立的，村民小组将农村村民申请、村民小组会议记录等材料交村集体经济组织或者村民委员会审查；
（三）村集体经济组织或者村民委员会审查通过后，将申请使用宅基地的用地申请书、建设用地审批表、户口证明材料（不含分户证明）、村民小组的书面意见，以及村集体经济组织或者村民委员会的书面审查意见等有关材料报送镇人民政府；
（四）镇人民政府在二十个工作日内进行审批，对符合规划要求的，核发农村宅基地批准书。
没有分设村民小组或宅基地和建房申请等事项已统一由村级组织办理的，农户直接向村级组织提出申请，经村民代表会议讨论通过并在本集体经济组织范围内公示后，由村级组织签署意见，报送镇人民政府。
涉及占用农用地的，应当依法办理转用审批手续。
数量下限 · 「不得少于五日」
-/
def check_598401ebae92_36 := floorMet 5
theorem rule_598401ebae92_36 (actual : Nat) : check_598401ebae92_36 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_598401ebae92_36 4, check_598401ebae92_36 5, check_598401ebae92_36 6) = (false, true, true) := by decide

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文
第二十六条　市、县（市、区）人民政府环境卫生主管部门应当会同发展改革、自然资源、生态环境、农业农村等部门，依据省生活垃圾处理专项规划，组织编制本级生活垃圾处理专项规划，报同级人民政府批准后公布实施。
编制生活垃圾处理专项规划应当采取论证会、听证会等方式征求专家和公众的意见，并向社会公示专项规划草案，公示时间不得少于三十日。
生活垃圾处理专项规划应当符合国土空间总体规划，与生态环境保护规划等相衔接，综合考虑居住人口数量、产生垃圾总量等因素，确定生活垃圾处理设施的布局、处理规模和处理方式。
专项规划确需修改的，按照原审批程序办理。
数量下限 · 「不得少于三十日」
-/
def check_00da94801d25_26 := floorMet 30
theorem rule_00da94801d25_26 (actual : Nat) : check_00da94801d25_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_00da94801d25_26 29, check_00da94801d25_26 30, check_00da94801d25_26 31) = (false, true, true) := by decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文
第三十条　畜禽养殖户未依照本条例规定建立畜禽养殖污染物处理台账或者未保存原始记录的，由市、县（市、区）人民政府生态环境主管部门责令限期改正；逾期不改正的，处2万元以下的罚款。
罚款上限 · 「2万元以下的罚款」
-/
def check_212ff0d5ddb7_30 := ceilingMet 2000000
theorem rule_212ff0d5ddb7_30 (actual : Nat) : check_212ff0d5ddb7_30 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_212ff0d5ddb7_30 1999999, check_212ff0d5ddb7_30 2000000, check_212ff0d5ddb7_30 2000001) = (true, true, false) := by decide

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文
第八条　编制郁南无核黄皮产业发展规划应当尊重自然规律和市场规律，采取听证会、论证会、座谈会、网络征集等形式征求生产经营者、消费者、行业协会和专家等意见，并将规划草案予以公示，征询公众意见，公示时间不得少于三十日。
郁南无核黄皮产业发展规划批准后应当通过政府网站、新闻媒体和镇、村（社区）专门场所等向社会公告，并在政府网站长期公布。
郁南无核黄皮产业发展规划公布后应当严格执行，不得擅自变更；确需变更的，应当按照原编制程序进行并报送审批。
数量下限 · 「不得少于三十日」
-/
def check_1f38f23d24cc_8 := floorMet 30
theorem rule_1f38f23d24cc_8 (actual : Nat) : check_1f38f23d24cc_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1f38f23d24cc_8 29, check_1f38f23d24cc_8 30, check_1f38f23d24cc_8 31) = (false, true, true) := by decide

end LocalLaw.Supplement
