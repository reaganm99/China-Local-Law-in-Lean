import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十一条（节选）　市、县（市、区）人民政府在产业科创规划和产业科创重大政策制定、重大项目确定等决策过程中，应当充分听取科学技术人员意见，
办理程度核对
-/
def check_a3dfeb309317_31 : Rule := ⟨"市、县（市、区）人民政府在产业科创规划和产业科创重大政策制定、重大项目确定等决策过程中，", .quality, "充分", "听取科学技术人员意见"⟩
theorem rule_a3dfeb309317_31 (e : Evidence) :
    review check_a3dfeb309317_31 e = .met ↔ fulfilled check_a3dfeb309317_31 e :=
  met_iff check_a3dfeb309317_31 e
example : tests check_a3dfeb309317_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十九条（节选）　市、县（市、区）人民政府和有关部门应当严格落实国家减税降费政策和省、市减轻市场主体负担的政策措施，
办理程度核对
-/
def check_e58a39aaac9d_19 : Rule := ⟨"市、县（市、区）人民政府和有关部门", .quality, "严格", "落实国家减税降费政策和省、市减轻市场主体负担的政策措施"⟩
theorem rule_e58a39aaac9d_19 (e : Evidence) :
    review check_e58a39aaac9d_19 e = .met ↔ fulfilled check_e58a39aaac9d_19 e :=
  met_iff check_e58a39aaac9d_19 e
example : tests check_e58a39aaac9d_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第三十五条（节选）　海关、商务、交通运输等部门应当根据国家有关规定优化通关流程，
行动与明示依据核对
-/
def check_e58a39aaac9d_35 : Rule := ⟨"海关、商务、交通运输等部门", .reference, "根据国家有关规定", "优化通关流程"⟩
theorem rule_e58a39aaac9d_35 (e : Evidence) :
    review check_e58a39aaac9d_35 e = .met ↔ fulfilled check_e58a39aaac9d_35 e :=
  met_iff check_e58a39aaac9d_35 e
example : tests check_e58a39aaac9d_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第五十一条（节选）　人民检察院应当依法履行刑事检察、民事检察、行政检察、公益诉讼检察等职能，
行动合法性核对
-/
def check_e58a39aaac9d_51 : Rule := ⟨"人民检察院", .lawful, "依法", "履行刑事检察、民事检察、行政检察、公益诉讼检察等职能"⟩
theorem rule_e58a39aaac9d_51 (e : Evidence) :
    review check_e58a39aaac9d_51 e = .met ↔ fulfilled check_e58a39aaac9d_51 e :=
  met_iff check_e58a39aaac9d_51 e
example : tests check_e58a39aaac9d_51 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十五条（节选）　儿童友好空间建设，应当充分考虑儿童生理和心理需求，
办理程度核对
-/
def check_f52c6c48e12c_15 : Rule := ⟨"儿童友好空间建设，", .quality, "充分", "考虑儿童生理和心理需求"⟩
theorem rule_f52c6c48e12c_15 (e : Evidence) :
    review check_f52c6c48e12c_15 e = .met ↔ fulfilled check_f52c6c48e12c_15 e :=
  met_iff check_f52c6c48e12c_15 e
example : tests check_f52c6c48e12c_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第二十三条（节选）　市场监督管理、应急管理等部门应当按照法定职责对农贸市场遵守安全生产等法律、法规情况进行监督检查，
行动与明示依据核对
-/
def check_033bdbfc7ceb_23 : Rule := ⟨"市场监督管理、应急管理等部门", .reference, "按照法定职责", "对农贸市场遵守安全生产等法律、法规情况进行监督检查"⟩
theorem rule_033bdbfc7ceb_23 (e : Evidence) :
    review check_033bdbfc7ceb_23 e = .met ↔ fulfilled check_033bdbfc7ceb_23 e :=
  met_iff check_033bdbfc7ceb_23 e
example : tests check_033bdbfc7ceb_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十七条（节选）　扬州古城内应当充分利用天然水系水源，
办理程度核对
-/
def check_7479e7864e22_27 : Rule := ⟨"扬州古城内", .quality, "充分", "利用天然水系水源"⟩
theorem rule_7479e7864e22_27 (e : Evidence) :
    review check_7479e7864e22_27 e = .met ↔ fulfilled check_7479e7864e22_27 e :=
  met_iff check_7479e7864e22_27 e
example : tests check_7479e7864e22_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十八条（节选）　风景名胜区内各景区应当严格执行相关规划，
办理程度核对
-/
def check_d20a6d265fb1_18 : Rule := ⟨"风景名胜区内各景区", .quality, "严格", "执行相关规划"⟩
theorem rule_d20a6d265fb1_18 (e : Evidence) :
    review check_d20a6d265fb1_18 e = .met ↔ fulfilled check_d20a6d265fb1_18 e :=
  met_iff check_d20a6d265fb1_18 e
example : tests check_d20a6d265fb1_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
