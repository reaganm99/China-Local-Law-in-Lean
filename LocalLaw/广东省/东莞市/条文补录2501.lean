import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第七条（节选）　市人民政府及有关部门、镇人民政府（街道办事处）应当全面落实国家市场准入负面清单制度。
办理程度核对
-/
def check_1b25e04c884f_7 : Rule := ⟨"市人民政府及有关部门、镇人民政府（街道办事处）", .quality, "全面", "落实国家市场准入负面清单制度"⟩
theorem rule_1b25e04c884f_7 (e : Evidence) :
    review check_1b25e04c884f_7 e = .met ↔ fulfilled check_1b25e04c884f_7 e :=
  met_iff check_1b25e04c884f_7 e
example : tests check_1b25e04c884f_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第四十七条（节选）　海关、商务、交通运输等部门应当根据国家有关规定优化通关流程，
行动与明示依据核对
-/
def check_1b25e04c884f_47 : Rule := ⟨"海关、商务、交通运输等部门", .reference, "根据国家有关规定", "优化通关流程"⟩
theorem rule_1b25e04c884f_47 (e : Evidence) :
    review check_1b25e04c884f_47 e = .met ↔ fulfilled check_1b25e04c884f_47 e :=
  met_iff check_1b25e04c884f_47 e
example : tests check_1b25e04c884f_47 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十二条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_77da23ff9927_22 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_77da23ff9927_22 (e : Evidence) :
    review check_77da23ff9927_22 e = .met ↔ fulfilled check_77da23ff9927_22 e :=
  met_iff check_77da23ff9927_22 e
example : tests check_77da23ff9927_22 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第四十条（节选）　城市管理综合执法部门及其执法人员违法行使职权，损害自然人、法人和非法人组织合法权益的，应当依法承担赔偿责任。
行动合法性核对
-/
def check_ddb2befdfc25_40 : Rule := ⟨"城市管理综合执法部门及其执法人员违法行使职权，损害自然人、法人和非法人组织合法权益的，", .lawful, "依法", "承担赔偿责任"⟩
theorem rule_ddb2befdfc25_40 (e : Evidence) :
    review check_ddb2befdfc25_40 e = .met ↔ fulfilled check_ddb2befdfc25_40 e :=
  met_iff check_ddb2befdfc25_40 e
example : tests check_ddb2befdfc25_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第九条（节选）　工程项目施工单位应当依法编制建筑垃圾处理方案，
行动合法性核对
-/
def check_cc5fd54fd3b5_9 : Rule := ⟨"工程项目施工单位", .lawful, "依法", "编制建筑垃圾处理方案"⟩
theorem rule_cc5fd54fd3b5_9 (e : Evidence) :
    review check_cc5fd54fd3b5_9 e = .met ↔ fulfilled check_cc5fd54fd3b5_9 e :=
  met_iff check_cc5fd54fd3b5_9 e
example : tests check_cc5fd54fd3b5_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十二条（节选）　工业涂装企业等应当按照规定使用低挥发性有机物含量的原辅材料和产品。
行动与明示依据核对
-/
def check_f323c20a92b8_12 : Rule := ⟨"工业涂装企业等", .reference, "按照规定", "使用低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_f323c20a92b8_12 (e : Evidence) :
    review check_f323c20a92b8_12 e = .met ↔ fulfilled check_f323c20a92b8_12 e :=
  met_iff check_f323c20a92b8_12 e
example : tests check_f323c20a92b8_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二十六条（节选）　台风、暴雨预警信号生效期间，景区、自然保护区、公园、游乐场等经营管理单位，应当适时采取停止营业、关闭相关区域、组织人员避险等措施。
行动时效性核对
-/
def check_5b537ffb3585_26 : Rule := ⟨"台风、暴雨预警信号生效期间，景区、自然保护区、公园、游乐场等经营管理单位，", .timing, "适时", "采取停止营业、关闭相关区域、组织人员避险等措施"⟩
theorem rule_5b537ffb3585_26 (e : Evidence) :
    review check_5b537ffb3585_26 e = .met ↔ fulfilled check_5b537ffb3585_26 e :=
  met_iff check_5b537ffb3585_26 e
example : tests check_5b537ffb3585_26 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第四十九条（节选）　既有住宅小区需要增设电动汽车充换电设施的，应当优先建设公用充换电设施，
行动优先性核对
-/
def check_0c0536d35958_49 : Rule := ⟨"既有住宅小区需要增设电动汽车充换电设施的，", .priority, "优先", "建设公用充换电设施"⟩
theorem rule_0c0536d35958_49 (e : Evidence) :
    review check_0c0536d35958_49 e = .met ↔ fulfilled check_0c0536d35958_49 e :=
  met_iff check_0c0536d35958_49 e
example : tests check_0c0536d35958_49 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十条（节选）　市人民政府应当适时组织有关部门联合开展饮用水源水质保护的检查抽查工作。
行动时效性核对
-/
def check_9e981f3d65a4_10 : Rule := ⟨"市人民政府", .timing, "适时", "组织有关部门联合开展饮用水源水质保护的检查抽查工作"⟩
theorem rule_9e981f3d65a4_10 (e : Evidence) :
    review check_9e981f3d65a4_10 e = .met ↔ fulfilled check_9e981f3d65a4_10 e :=
  met_iff check_9e981f3d65a4_10 e
example : tests check_9e981f3d65a4_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
