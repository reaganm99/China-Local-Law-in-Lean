import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十条（节选）　开发利用地热水资源应当依法办理取水、采矿等相关行政许可，并依法缴纳相关税费。
并列依据核对
-/
def check_0b88e91d8f22_10 : Rule := ⟨"开发利用地热水资源", "依法办理取水、采矿等相关行政许可", .legalBasis "依法", "缴纳相关税费"⟩
theorem rule_0b88e91d8f22_10 (e : Evidence) :
    review check_0b88e91d8f22_10 e = .met ↔ fulfilled check_0b88e91d8f22_10 e :=
  met_iff check_0b88e91d8f22_10 e
example : tests check_0b88e91d8f22_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第二十一条（节选）　在气象灾害应急处置工作结束后，应当组织有关部门及时对气象灾害的影响程度、受灾范围、造成的损失和可能存在的安全隐患进行调查评估，制定恢复重建计划，并向上一级人民政府报告。
并列行为核对
-/
def check_ecbdbed0905e_21 : Rule := ⟨"在气象灾害应急处置工作结束后，", "组织有关部门及时对气象灾害的影响程度、受灾范围、造成的损失和可能存在的安全隐患进行调查评估，制定恢复重建计划", .none, "向上一级人民政府报告"⟩
theorem rule_ecbdbed0905e_21 (e : Evidence) :
    review check_ecbdbed0905e_21 e = .met ↔ fulfilled check_ecbdbed0905e_21 e :=
  met_iff check_ecbdbed0905e_21 e
example : tests check_ecbdbed0905e_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第三十条（节选）　入河排污口应当按相关要求设置标志牌并建立档案。
并列行为核对
-/
def check_9fe317f3f6e9_30 : Rule := ⟨"入河排污口", "按相关要求设置标志牌", .none, "建立档案"⟩
theorem rule_9fe317f3f6e9_30 (e : Evidence) :
    review check_9fe317f3f6e9_30 e = .met ↔ fulfilled check_9fe317f3f6e9_30 e :=
  met_iff check_9fe317f3f6e9_30 e
example : tests check_9fe317f3f6e9_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第三十八条（节选）　控制性水利工程应当加强管护，制定并严格执行最小生态下泄流量和调水方案，
并列行为核对
-/
def check_9fe317f3f6e9_38 : Rule := ⟨"控制性水利工程", "加强管护，制定", .none, "严格执行最小生态下泄流量和调水方案"⟩
theorem rule_9fe317f3f6e9_38 (e : Evidence) :
    review check_9fe317f3f6e9_38 e = .met ↔ fulfilled check_9fe317f3f6e9_38 e :=
  met_iff check_9fe317f3f6e9_38 e
example : tests check_9fe317f3f6e9_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二十五条（节选）　对辽河老街历史文化街区保护范围内临街建筑外立面进行装饰，应当遵循修旧如旧的原则，保持传统格局和历史风貌，并依法办理审批。
并列依据核对
-/
def check_02d0249ae2b0_25 : Rule := ⟨"对辽河老街历史文化街区保护范围内临街建筑外立面进行装饰，", "遵循修旧如旧的原则，保持传统格局和历史风貌", .legalBasis "依法", "办理审批"⟩
theorem rule_02d0249ae2b0_25 (e : Evidence) :
    review check_02d0249ae2b0_25 e = .met ↔ fulfilled check_02d0249ae2b0_25 e :=
  met_iff check_02d0249ae2b0_25 e
example : tests check_02d0249ae2b0_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第七条（节选）　市、县（市）区文化和旅游主管部门应当组织制定本级非物质文化遗产代表性项目保护规划，并对保护规划的实施情况进行监督检查，
并列行为核对
-/
def check_343f08b9059a_7 : Rule := ⟨"市、县（市）区文化和旅游主管部门", "组织制定本级非物质文化遗产代表性项目保护规划", .none, "对保护规划的实施情况进行监督检查"⟩
theorem rule_343f08b9059a_7 (e : Evidence) :
    review check_343f08b9059a_7 e = .met ↔ fulfilled check_343f08b9059a_7 e :=
  met_iff check_343f08b9059a_7 e
example : tests check_343f08b9059a_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
