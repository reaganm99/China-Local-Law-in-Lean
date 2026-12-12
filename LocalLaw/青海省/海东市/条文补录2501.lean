import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十五条（节选）　乡村旅游经营者应当依法规范经营活动，
行动合法性核对
-/
def check_63da0db82e1a_25 : Rule := ⟨"乡村旅游经营者", .lawful, "依法", "规范经营活动"⟩
theorem rule_63da0db82e1a_25 (e : Evidence) :
    review check_63da0db82e1a_25 e = .met ↔ fulfilled check_63da0db82e1a_25 e :=
  met_iff check_63da0db82e1a_25 e
example : tests check_63da0db82e1a_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第九条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_64a97f9c26ef_9 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_64a97f9c26ef_9 (e : Evidence) :
    review check_64a97f9c26ef_9 e = .met ↔ fulfilled check_64a97f9c26ef_9 e :=
  met_iff check_64a97f9c26ef_9 e
example : tests check_64a97f9c26ef_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会应当提前参与地方性法规草案起草工作。
行动时效性核对
-/
def check_64a97f9c26ef_50 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作委员会", .timing, "提前", "参与地方性法规草案起草工作"⟩
theorem rule_64a97f9c26ef_50 (e : Evidence) :
    review check_64a97f9c26ef_50 e = .met ↔ fulfilled check_64a97f9c26ef_50 e :=
  met_iff check_64a97f9c26ef_50 e
example : tests check_64a97f9c26ef_50 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第七条（节选）　村（居）民委员会、社区应当依法发挥基层群众自治组织作用，
行动合法性核对
-/
def check_f0e6ee2ddbb1_7 : Rule := ⟨"村（居）民委员会、社区", .lawful, "依法", "发挥基层群众自治组织作用"⟩
theorem rule_f0e6ee2ddbb1_7 (e : Evidence) :
    review check_f0e6ee2ddbb1_7 e = .met ↔ fulfilled check_f0e6ee2ddbb1_7 e :=
  met_iff check_f0e6ee2ddbb1_7 e
example : tests check_f0e6ee2ddbb1_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十四条（节选）　新建住宅小区、旧城连片改造居住区的社区公共服务设施建设，应当按照国家和本省的标准纳入建设工程规划，
行动与明示依据核对
-/
def check_f0e6ee2ddbb1_14 : Rule := ⟨"新建住宅小区、旧城连片改造居住区的社区公共服务设施建设，", .reference, "按照国家和本省的标准", "纳入建设工程规划"⟩
theorem rule_f0e6ee2ddbb1_14 (e : Evidence) :
    review check_f0e6ee2ddbb1_14 e = .met ↔ fulfilled check_f0e6ee2ddbb1_14 e :=
  met_iff check_f0e6ee2ddbb1_14 e
example : tests check_f0e6ee2ddbb1_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第四十二条（节选）　有关部门收集、使用平安建设相关数据应当依法保护国家秘密、个人隐私和商业秘密。
行动合法性核对
-/
def check_f044ec505346_42 : Rule := ⟨"有关部门收集、使用平安建设相关数据", .lawful, "依法", "保护国家秘密、个人隐私和商业秘密"⟩
theorem rule_f044ec505346_42 (e : Evidence) :
    review check_f044ec505346_42 e = .met ↔ fulfilled check_f044ec505346_42 e :=
  met_iff check_f044ec505346_42 e
example : tests check_f044ec505346_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十三条（节选）　人口集中的村庄应当按标准建设公共卫生厕所。
行动与明示依据核对
-/
def check_8935f8495fab_23 : Rule := ⟨"人口集中的村庄", .reference, "按标准", "建设公共卫生厕所"⟩
theorem rule_8935f8495fab_23 (e : Evidence) :
    review check_8935f8495fab_23 e = .met ↔ fulfilled check_8935f8495fab_23 e :=
  met_iff check_8935f8495fab_23 e
example : tests check_8935f8495fab_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四十条（节选）　村民委员会应当充分发挥农村老党员、老干部及乡贤的作用，
办理程度核对
-/
def check_8935f8495fab_40 : Rule := ⟨"村民委员会", .quality, "充分", "发挥农村老党员、老干部及乡贤的作用"⟩
theorem rule_8935f8495fab_40 (e : Evidence) :
    review check_8935f8495fab_40 e = .met ↔ fulfilled check_8935f8495fab_40 e :=
  met_iff check_8935f8495fab_40 e
example : tests check_8935f8495fab_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
