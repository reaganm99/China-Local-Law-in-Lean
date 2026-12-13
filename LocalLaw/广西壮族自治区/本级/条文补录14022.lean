import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十八条（节选）　违反本条例第十条规定，向个体工商户摊派的，或者收费和罚款不出具财政部门统一印（监）制票据的，由其所在单位或者上级行政主管部门责令改正，退还已收款物，并依法追究行政责任。
同版引条前件
-/
def check_7dfbe8463b86_18 : Rule :=
  ⟨⟨"7dfbe8463b86", 10, 0, 0⟩, "向个体工商户摊派的，或者收费和罚款不出具财政部门统一印（监）制票据的，由其所在单位或者上级行政主管部门责令改正，退还已收款物，并依法追究行政责任"⟩
theorem rule_7dfbe8463b86_18 (e : Evidence) :
    review check_7dfbe8463b86_18 e = .triggerMatched ↔
      e.basis = check_7dfbe8463b86_18.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7dfbe8463b86_18.remainder = .yes :=
  trigger_iff check_7dfbe8463b86_18 e
example : tests check_7dfbe8463b86_18 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十三条（节选）　违反本条例第二十二条第一款规定，明知拖拉机已达到强制报废标准，仍在等级公路以外的乡村道路行驶的，县级以上农机监理机构应当予以收缴，强制报废，并吊销驾驶人的拖拉机驾驶操作证件。
同版引款前件
-/
def check_db16ac8789e5_33 : Rule :=
  ⟨⟨"db16ac8789e5", 22, 1, 0⟩, "明知拖拉机已达到强制报废标准，仍在等级公路以外的乡村道路行驶的，县级以上农机监理机构应当予以收缴，强制报废，并吊销驾驶人的拖拉机驾驶操作证件"⟩
theorem rule_db16ac8789e5_33 (e : Evidence) :
    review check_db16ac8789e5_33 e = .triggerMatched ↔
      e.basis = check_db16ac8789e5_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_db16ac8789e5_33.remainder = .yes :=
  trigger_iff check_db16ac8789e5_33 e
example : tests check_db16ac8789e5_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十一条（节选）　违反本条例第四十二条规定，损坏、擅自占用招呼站和便民候车亭等农村公路附属设施的，由县级人民政府交通运输主管部门或者县级人民政府承担交通运输综合行政执法职能的机构责令停止违法行为，可以处五千元以下罚款，造成损坏的，依法承担赔偿责任。
同版引条前件
-/
def check_b794883fe0ab_51 : Rule :=
  ⟨⟨"b794883fe0ab", 42, 0, 0⟩, "损坏、擅自占用招呼站和便民候车亭等农村公路附属设施的，由县级人民政府交通运输主管部门或者县级人民政府承担交通运输综合行政执法职能的机构责令停止违法行为，可以处五千元以下罚款，造成损坏的，依法承担赔偿责任"⟩
theorem rule_b794883fe0ab_51 (e : Evidence) :
    review check_b794883fe0ab_51 e = .triggerMatched ↔
      e.basis = check_b794883fe0ab_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b794883fe0ab_51.remainder = .yes :=
  trigger_iff check_b794883fe0ab_51 e
example : tests check_b794883fe0ab_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第四十一条（节选）　违反本条例第三十四条第三款规定，未经古树名木主管部门确认并注销档案，擅自处理死亡的古树名木的，没收违法所得，并根据古树名木保护级别等每株处五千元以上五万元以下的罚款。
同版引款前件
-/
def check_84cb87b14cc1_41 : Rule :=
  ⟨⟨"84cb87b14cc1", 34, 3, 0⟩, "未经古树名木主管部门确认并注销档案，擅自处理死亡的古树名木的，没收违法所得，并根据古树名木保护级别等每株处五千元以上五万元以下的罚款"⟩
theorem rule_84cb87b14cc1_41 (e : Evidence) :
    review check_84cb87b14cc1_41 e = .triggerMatched ↔
      e.basis = check_84cb87b14cc1_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_84cb87b14cc1_41.remainder = .yes :=
  trigger_iff check_84cb87b14cc1_41 e
example : tests check_84cb87b14cc1_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十五条（节选）　违反本条例第二十五条第二款规定，将厨余垃圾混入其他垃圾收集设施的，由县级以上人民政府环境卫生主管部门责令改正，有违法所得的，除依法应当退赔的外，没收违法所得，对单位处五万元以上二十万元以下罚款，对个人处一百元以上五百元以下罚款。
同版引款前件
-/
def check_1bb91f5e4999_55 : Rule :=
  ⟨⟨"1bb91f5e4999", 25, 2, 0⟩, "将厨余垃圾混入其他垃圾收集设施的，由县级以上人民政府环境卫生主管部门责令改正，有违法所得的，除依法应当退赔的外，没收违法所得，对单位处五万元以上二十万元以下罚款，对个人处一百元以上五百元以下罚款"⟩
theorem rule_1bb91f5e4999_55 (e : Evidence) :
    review check_1bb91f5e4999_55 e = .triggerMatched ↔
      e.basis = check_1bb91f5e4999_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1bb91f5e4999_55.remainder = .yes :=
  trigger_iff check_1bb91f5e4999_55 e
example : tests check_1bb91f5e4999_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十七条（节选）　违反本条例第三十条第三款规定，未按照规定集中收集、定点堆放的，或者未按照有关规定及时清运或者利用、处置的，由县级人民政府环境卫生主管部门责令改正，处二百元以上二千元以下罚款。
同版引款前件
-/
def check_1bb91f5e4999_57 : Rule :=
  ⟨⟨"1bb91f5e4999", 30, 3, 0⟩, "未按照规定集中收集、定点堆放的，或者未按照有关规定及时清运或者利用、处置的，由县级人民政府环境卫生主管部门责令改正，处二百元以上二千元以下罚款"⟩
theorem rule_1bb91f5e4999_57 (e : Evidence) :
    review check_1bb91f5e4999_57 e = .triggerMatched ↔
      e.basis = check_1bb91f5e4999_57.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1bb91f5e4999_57.remainder = .yes :=
  trigger_iff check_1bb91f5e4999_57 e
example : tests check_1bb91f5e4999_57 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二十四条（节选）　违反本办法第二十一条第二款规定的，依法承担民事责任。
同版引款前件
-/
def check_6397d64f1279_24 : Rule :=
  ⟨⟨"6397d64f1279", 21, 2, 0⟩, "依法承担民事责任"⟩
theorem rule_6397d64f1279_24 (e : Evidence) :
    review check_6397d64f1279_24 e = .triggerMatched ↔
      e.basis = check_6397d64f1279_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6397d64f1279_24.remainder = .yes :=
  trigger_iff check_6397d64f1279_24 e
example : tests check_6397d64f1279_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十三条（节选）　违反本办法第四十六条规定，未经规划核实，建设单位即组织竣工验收的，由城乡规划行政主管部门或者自治区人民政府确定的镇人民政府责令改正，已经办理竣工验收备案、不动产权属登记的，由备案、登记机关撤销备案、登记。
同版引条前件
-/
def check_eb01f3285929_63 : Rule :=
  ⟨⟨"eb01f3285929", 46, 0, 0⟩, "未经规划核实，建设单位即组织竣工验收的，由城乡规划行政主管部门或者自治区人民政府确定的镇人民政府责令改正，已经办理竣工验收备案、不动产权属登记的，由备案、登记机关撤销备案、登记"⟩
theorem rule_eb01f3285929_63 (e : Evidence) :
    review check_eb01f3285929_63 e = .triggerMatched ↔
      e.basis = check_eb01f3285929_63.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_eb01f3285929_63.remainder = .yes :=
  trigger_iff check_eb01f3285929_63 e
example : tests check_eb01f3285929_63 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第四十一条（节选）　违反本条例第三十六条第二款规定，未经批准拍摄文物保护单位或者使用其进行演出的，由文物保护单位所在地人民政府文物行政部门处二万元以上二十万元以下罚款，造成文物以及文物场景损坏的，依法责令限期修复或者依法予以赔偿。
同版引款前件
-/
def check_9a7551d8aa07_41 : Rule :=
  ⟨⟨"9a7551d8aa07", 36, 2, 0⟩, "未经批准拍摄文物保护单位或者使用其进行演出的，由文物保护单位所在地人民政府文物行政部门处二万元以上二十万元以下罚款，造成文物以及文物场景损坏的，依法责令限期修复或者依法予以赔偿"⟩
theorem rule_9a7551d8aa07_41 (e : Evidence) :
    review check_9a7551d8aa07_41 e = .triggerMatched ↔
      e.basis = check_9a7551d8aa07_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9a7551d8aa07_41.remainder = .yes :=
  trigger_iff check_9a7551d8aa07_41 e
example : tests check_9a7551d8aa07_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十四条（节选）　违反本条例第十一条规定，使用国家明令淘汰的工艺和设备生产墙体材料的，由县级以上住房城乡建设行政主管部门责令改正，情节严重的，由县级以上住房城乡建设行政主管部门提出意见报同级人民政府按照国务院规定的权限责令停业、关闭。
同版引条前件
-/
def check_e11178799758_24 : Rule :=
  ⟨⟨"e11178799758", 11, 0, 0⟩, "使用国家明令淘汰的工艺和设备生产墙体材料的，由县级以上住房城乡建设行政主管部门责令改正，情节严重的，由县级以上住房城乡建设行政主管部门提出意见报同级人民政府按照国务院规定的权限责令停业、关闭"⟩
theorem rule_e11178799758_24 (e : Evidence) :
    review check_e11178799758_24 e = .triggerMatched ↔
      e.basis = check_e11178799758_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e11178799758_24.remainder = .yes :=
  trigger_iff check_e11178799758_24 e
example : tests check_e11178799758_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十五条（节选）　违反本条例第十二条规定，建设单位或者个人未使用新型墙体材料而使用实心粘土砖的，由县级以上住房城乡建设行政主管部门责令改正，无法改正的，按实心粘土砖使用量，处以每立方米十元罚款。
同版引条前件
-/
def check_e11178799758_25 : Rule :=
  ⟨⟨"e11178799758", 12, 0, 0⟩, "建设单位或者个人未使用新型墙体材料而使用实心粘土砖的，由县级以上住房城乡建设行政主管部门责令改正，无法改正的，按实心粘土砖使用量，处以每立方米十元罚款"⟩
theorem rule_e11178799758_25 (e : Evidence) :
    review check_e11178799758_25 e = .triggerMatched ↔
      e.basis = check_e11178799758_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e11178799758_25.remainder = .yes :=
  trigger_iff check_e11178799758_25 e
example : tests check_e11178799758_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十六条（节选）　违反本条例第十八条第三款规定，伪造、涂改、转让、出租、出借新型墙体材料认定证书的，由自治区住房城乡建设行政主管部门收缴认定证书，三年内不受理该企业产品认定，并处以五千元以上三万元以下罚款。
同版引款前件
-/
def check_e11178799758_26 : Rule :=
  ⟨⟨"e11178799758", 18, 3, 0⟩, "伪造、涂改、转让、出租、出借新型墙体材料认定证书的，由自治区住房城乡建设行政主管部门收缴认定证书，三年内不受理该企业产品认定，并处以五千元以上三万元以下罚款"⟩
theorem rule_e11178799758_26 (e : Evidence) :
    review check_e11178799758_26 e = .triggerMatched ↔
      e.basis = check_e11178799758_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e11178799758_26.remainder = .yes :=
  trigger_iff check_e11178799758_26 e
example : tests check_e11178799758_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十七条（节选）　违反本条例第二十条第一款规定，设计单位未采用新型墙体材料、施工单位未按照设计要求使用新型墙体材料、监理单位未把使用新型墙体材料的情况纳入监理范围的，由县级以上住房城乡建设行政主管部门责令改正，无法改正的，分别处以一万元以上五万元以下的罚款。
同版引款前件
-/
def check_e11178799758_27 : Rule :=
  ⟨⟨"e11178799758", 20, 1, 0⟩, "设计单位未采用新型墙体材料、施工单位未按照设计要求使用新型墙体材料、监理单位未把使用新型墙体材料的情况纳入监理范围的，由县级以上住房城乡建设行政主管部门责令改正，无法改正的，分别处以一万元以上五万元以下的罚款"⟩
theorem rule_e11178799758_27 (e : Evidence) :
    review check_e11178799758_27 e = .triggerMatched ↔
      e.basis = check_e11178799758_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e11178799758_27.remainder = .yes :=
  trigger_iff check_e11178799758_27 e
example : tests check_e11178799758_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第四十条（节选）　违反本条例第二十八条规定，未经批准占有和使用海域的，或者已经取得海域使用权的项目用海，擅自改变经批准的用海类型和方式，超过批准的海域使用界址线进行用海的，由县级以上海洋行政主管部门责令退还非法占用的海域，恢复海域原状，没收违法所得，并处非法占用海域面积或者超过部分海域面积应缴纳海域使用金五倍以上十五倍以下罚款。
同版引条前件
-/
def check_ed6d36e39005_40 : Rule :=
  ⟨⟨"ed6d36e39005", 28, 0, 0⟩, "未经批准占有和使用海域的，或者已经取得海域使用权的项目用海，擅自改变经批准的用海类型和方式，超过批准的海域使用界址线进行用海的，由县级以上海洋行政主管部门责令退还非法占用的海域，恢复海域原状，没收违法所得，并处非法占用海域面积或者超过部分海域面积应缴纳海域使用金五倍以上十五倍以下罚款"⟩
theorem rule_ed6d36e39005_40 (e : Evidence) :
    review check_ed6d36e39005_40 e = .triggerMatched ↔
      e.basis = check_ed6d36e39005_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ed6d36e39005_40.remainder = .yes :=
  trigger_iff check_ed6d36e39005_40 e
example : tests check_ed6d36e39005_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十四条（节选）　违反本条例第十九条规定，违法销售或者转让烟草专卖品的，没收违法所得，并处以违法销售或者转让的卷烟纸、滤嘴棒、烟用丝束、烟草专用机械总值20％以上50％以下的罚款。
同版引条前件
-/
def check_4d61dcf6cbba_44 : Rule :=
  ⟨⟨"4d61dcf6cbba", 19, 0, 0⟩, "违法销售或者转让烟草专卖品的，没收违法所得，并处以违法销售或者转让的卷烟纸、滤嘴棒、烟用丝束、烟草专用机械总值20％以上50％以下的罚款"⟩
theorem rule_4d61dcf6cbba_44 (e : Evidence) :
    review check_4d61dcf6cbba_44 e = .triggerMatched ↔
      e.basis = check_4d61dcf6cbba_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4d61dcf6cbba_44.remainder = .yes :=
  trigger_iff check_4d61dcf6cbba_44 e
example : tests check_4d61dcf6cbba_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十六条（节选）　违反本条例第二十一条规定，以营利为目的储存烟草制品，不能提供当地进货的有效证明的，没收违法储存的烟草制品或者处以违法储存烟草制品货值50％以上一倍以下的罚款。
同版引条前件
-/
def check_4d61dcf6cbba_46 : Rule :=
  ⟨⟨"4d61dcf6cbba", 21, 0, 0⟩, "以营利为目的储存烟草制品，不能提供当地进货的有效证明的，没收违法储存的烟草制品或者处以违法储存烟草制品货值50％以上一倍以下的罚款"⟩
theorem rule_4d61dcf6cbba_46 (e : Evidence) :
    review check_4d61dcf6cbba_46 e = .triggerMatched ↔
      e.basis = check_4d61dcf6cbba_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4d61dcf6cbba_46.remainder = .yes :=
  trigger_iff check_4d61dcf6cbba_46 e
example : tests check_4d61dcf6cbba_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十五条（节选）　违反本条例第十二条规定，向私营企业摊派的，或者向私营企业收费和罚款不出具财政部门统一印（监）制的票据的，由其所在单位或者上级行政机关责令改正，退还已收款物，并依法追究行政责任。
同版引条前件
-/
def check_7a9b32ae00ee_25 : Rule :=
  ⟨⟨"7a9b32ae00ee", 12, 0, 0⟩, "向私营企业摊派的，或者向私营企业收费和罚款不出具财政部门统一印（监）制的票据的，由其所在单位或者上级行政机关责令改正，退还已收款物，并依法追究行政责任"⟩
theorem rule_7a9b32ae00ee_25 (e : Evidence) :
    review check_7a9b32ae00ee_25 e = .triggerMatched ↔
      e.basis = check_7a9b32ae00ee_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7a9b32ae00ee_25.remainder = .yes :=
  trigger_iff check_7a9b32ae00ee_25 e
example : tests check_7a9b32ae00ee_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十七条（节选）　违反本条例第十条规定的，著作权行政管理部门视情节轻重，按《中华人民共和国著作权法实施条例》的规定给予行政处罚。
同版引条前件
-/
def check_efda952372af_27 : Rule :=
  ⟨⟨"efda952372af", 10, 0, 0⟩, "著作权行政管理部门视情节轻重，按《中华人民共和国著作权法实施条例》的规定给予行政处罚"⟩
theorem rule_efda952372af_27 (e : Evidence) :
    review check_efda952372af_27 e = .triggerMatched ↔
      e.basis = check_efda952372af_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_efda952372af_27.remainder = .yes :=
  trigger_iff check_efda952372af_27 e
example : tests check_efda952372af_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十四条（节选）　违反本条例第二十条第一款规定，蚕种和商品小蚕生产经营者未建立或者未按照要求保存蚕种和商品小蚕生产、经营档案的，由县级以上人民政府农业农村主管部门责令限期改正，逾期不改正的，处二千元以上五千元以下罚款。
同版引款前件
-/
def check_8917d8171631_34 : Rule :=
  ⟨⟨"8917d8171631", 20, 1, 0⟩, "蚕种和商品小蚕生产经营者未建立或者未按照要求保存蚕种和商品小蚕生产、经营档案的，由县级以上人民政府农业农村主管部门责令限期改正，逾期不改正的，处二千元以上五千元以下罚款"⟩
theorem rule_8917d8171631_34 (e : Evidence) :
    review check_8917d8171631_34 e = .triggerMatched ↔
      e.basis = check_8917d8171631_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8917d8171631_34.remainder = .yes :=
  trigger_iff check_8917d8171631_34 e
example : tests check_8917d8171631_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
