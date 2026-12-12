import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第二十五条（节选）　利用农田防护林地资源和森林景观资源发展林下经济、景观旅游应当严格遵守国家有关规定。
办理程度核对
-/
def check_2f7c55b5111f_25 : Rule := ⟨"利用农田防护林地资源和森林景观资源发展林下经济、景观旅游", .quality, "严格", "遵守国家有关规定"⟩
theorem rule_2f7c55b5111f_25 (e : Evidence) :
    review check_2f7c55b5111f_25 e = .met ↔ fulfilled check_2f7c55b5111f_25 e :=
  met_iff check_2f7c55b5111f_25 e
example : tests check_2f7c55b5111f_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十六条（节选）　城市园林绿化、环境卫生、消防、建筑施工等用水，应当优先利用符合标准要求的再生水、集蓄雨水等非常规水源。
行动优先性核对
-/
def check_1df3539796b1_16 : Rule := ⟨"城市园林绿化、环境卫生、消防、建筑施工等用水，", .priority, "优先", "利用符合标准要求的再生水、集蓄雨水等非常规水源"⟩
theorem rule_1df3539796b1_16 (e : Evidence) :
    review check_1df3539796b1_16 e = .met ↔ fulfilled check_1df3539796b1_16 e :=
  met_iff check_1df3539796b1_16 e
example : tests check_1df3539796b1_16 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第十九条（节选）　市、县（区）人民政府水行政主管部门应当充分考虑地下水资源保护和承载能力，
办理程度核对
-/
def check_1df3539796b1_19 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .quality, "充分", "考虑地下水资源保护和承载能力"⟩
theorem rule_1df3539796b1_19 (e : Evidence) :
    review check_1df3539796b1_19 e = .met ↔ fulfilled check_1df3539796b1_19 e :=
  met_iff check_1df3539796b1_19 e
example : tests check_1df3539796b1_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第十六条（节选）　植物造景应当优先选用耐寒旱、耐瘠薄、抗风沙的本地适生植物，
行动优先性核对
-/
def check_5a6c76bd6ca1_16 : Rule := ⟨"植物造景", .priority, "优先", "选用耐寒旱、耐瘠薄、抗风沙的本地适生植物"⟩
theorem rule_5a6c76bd6ca1_16 (e : Evidence) :
    review check_5a6c76bd6ca1_16 e = .met ↔ fulfilled check_5a6c76bd6ca1_16 e :=
  met_iff check_5a6c76bd6ca1_16 e
example : tests check_5a6c76bd6ca1_16 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四十一条（节选）　快递、外卖服务企业应当依法规范电动车辆的管理和使用，
行动合法性核对
-/
def check_36941edfa4e5_41 : Rule := ⟨"快递、外卖服务企业", .lawful, "依法", "规范电动车辆的管理和使用"⟩
theorem rule_36941edfa4e5_41 (e : Evidence) :
    review check_36941edfa4e5_41 e = .met ↔ fulfilled check_36941edfa4e5_41 e :=
  met_iff check_36941edfa4e5_41 e
example : tests check_36941edfa4e5_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十条（节选）　市、县（区）人民政府应当依法控制新建、改建、扩建耗煤项目审批、核准、备案。
行动合法性核对
-/
def check_6f8457095d3f_20 : Rule := ⟨"市、县（区）人民政府", .lawful, "依法", "控制新建、改建、扩建耗煤项目审批、核准、备案"⟩
theorem rule_6f8457095d3f_20 (e : Evidence) :
    review check_6f8457095d3f_20 e = .met ↔ fulfilled check_6f8457095d3f_20 e :=
  met_iff check_6f8457095d3f_20 e
example : tests check_6f8457095d3f_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第二十三条（节选）　市、县（区）应急管理主管部门应当严格执行安全生产失信行为联合惩戒制度，
办理程度核对
-/
def check_409d5a319aa2_23 : Rule := ⟨"市、县（区）应急管理主管部门", .quality, "严格", "执行安全生产失信行为联合惩戒制度"⟩
theorem rule_409d5a319aa2_23 (e : Evidence) :
    review check_409d5a319aa2_23 e = .met ↔ fulfilled check_409d5a319aa2_23 e :=
  met_iff check_409d5a319aa2_23 e
example : tests check_409d5a319aa2_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第十八条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当提前参与列入市人民代表大会及其常务委员会立法计划的立法项目调研、起草、论证等相关工作，
行动时效性核对
-/
def check_0c81645cd16c_18 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与列入市人民代表大会及其常务委员会立法计划的立法项目调研、起草、论证等相关工作"⟩
theorem rule_0c81645cd16c_18 (e : Evidence) :
    review check_0c81645cd16c_18 e = .met ↔ fulfilled check_0c81645cd16c_18 e :=
  met_iff check_0c81645cd16c_18 e
example : tests check_0c81645cd16c_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第五十四条（节选）　市人民代表大会有关专门委员会和常务委员会法制工作委员会应当依据法律授权和职责对报送备案的规章进行主动审查。
行动与明示依据核对
-/
def check_0c81645cd16c_54 : Rule := ⟨"市人民代表大会有关专门委员会和常务委员会法制工作委员会", .reference, "依据法律授权和职责", "对报送备案的规章进行主动审查"⟩
theorem rule_0c81645cd16c_54 (e : Evidence) :
    review check_0c81645cd16c_54 e = .met ↔ fulfilled check_0c81645cd16c_54 e :=
  met_iff check_0c81645cd16c_54 e
example : tests check_0c81645cd16c_54 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
