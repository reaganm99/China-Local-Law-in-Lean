import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第四条（节选）　市、县（市、区）人民政府住房城乡建设主管部门负责传统村落保护和利用工作的指导、协调、监督和管理。
直接负责事项
-/
def check_67f62a34b363_4 : Rule := ⟨.direct, "市、县（市、区）人民政府住房城乡建设主管部门", "传统村落保护和利用工作的指导、协调、监督和管理"⟩
theorem rule_67f62a34b363_4 (x : Record) :
    assess check_67f62a34b363_4 x = .missing ↔
      x.inScope check_67f62a34b363_4.office check_67f62a34b363_4.matter = .yes ∧
      allocation check_67f62a34b363_4 x = .yes ∧ x.performed check_67f62a34b363_4.office check_67f62a34b363_4.matter = .no :=
  missing_iff _ _
example : tests check_67f62a34b363_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第四条（节选）　市场监督管理主管部门负责英德红茶产品质量管理、品牌保护、市场秩序维护等工作。
直接负责事项
-/
def check_91177504fb57_4 : Rule := ⟨.direct, "市场监督管理主管部门", "英德红茶产品质量管理、品牌保护、市场秩序维护等工作"⟩
theorem rule_91177504fb57_4 (x : Record) :
    assess check_91177504fb57_4 x = .missing ↔
      x.inScope check_91177504fb57_4.office check_91177504fb57_4.matter = .yes ∧
      allocation check_91177504fb57_4 x = .yes ∧ x.performed check_91177504fb57_4.office check_91177504fb57_4.matter = .no :=
  missing_iff _ _
example : tests check_91177504fb57_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会或者常务委员会有关工作机构在各自职责范围内具体组织实施。
职责分工事项
-/
def check_90a8829823c6_18 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会或者常务委员会有关工作机构", "具体组织实施"⟩
theorem rule_90a8829823c6_18 (x : Record) :
    assess check_90a8829823c6_18 x = .missing ↔
      x.inScope check_90a8829823c6_18.office check_90a8829823c6_18.matter = .yes ∧
      allocation check_90a8829823c6_18 x = .yes ∧ x.performed check_90a8829823c6_18.office check_90a8829823c6_18.matter = .no :=
  missing_iff _ _
example : tests check_90a8829823c6_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第四条（节选）　市、县（市、区）人民政府建筑垃圾主管部门负责本辖区内城乡建筑垃圾的监督管理和执法工作。
直接负责事项
-/
def check_2fe13f818a82_4 : Rule := ⟨.direct, "市、县（市、区）人民政府建筑垃圾主管部门", "本辖区内城乡建筑垃圾的监督管理和执法工作"⟩
theorem rule_2fe13f818a82_4 (x : Record) :
    assess check_2fe13f818a82_4 x = .missing ↔
      x.inScope check_2fe13f818a82_4.office check_2fe13f818a82_4.matter = .yes ∧
      allocation check_2fe13f818a82_4 x = .yes ∧ x.performed check_2fe13f818a82_4.office check_2fe13f818a82_4.matter = .no :=
  missing_iff _ _
example : tests check_2fe13f818a82_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第四条（节选）　市市容和环境卫生行政主管部门负责指导、协调和监督全市市容和环境卫生管理工作。
直接负责事项
-/
def check_e48ce5b602c7_4 : Rule := ⟨.direct, "市市容和环境卫生行政主管部门", "指导、协调和监督全市市容和环境卫生管理工作"⟩
theorem rule_e48ce5b602c7_4 (x : Record) :
    assess check_e48ce5b602c7_4 x = .missing ↔
      x.inScope check_e48ce5b602c7_4.office check_e48ce5b602c7_4.matter = .yes ∧
      allocation check_e48ce5b602c7_4 x = .yes ∧ x.performed check_e48ce5b602c7_4.office check_e48ce5b602c7_4.matter = .no :=
  missing_iff _ _
example : tests check_e48ce5b602c7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第五条（节选）　市人民政府城市生活垃圾管理主管部门负责本市生活垃圾管理工作的组织推进、指导和监督。
直接负责事项
-/
def check_6192db53dcf2_5 : Rule := ⟨.direct, "市人民政府城市生活垃圾管理主管部门", "本市生活垃圾管理工作的组织推进、指导和监督"⟩
theorem rule_6192db53dcf2_5 (x : Record) :
    assess check_6192db53dcf2_5 x = .missing ↔
      x.inScope check_6192db53dcf2_5.office check_6192db53dcf2_5.matter = .yes ∧
      allocation check_6192db53dcf2_5 x = .yes ∧ x.performed check_6192db53dcf2_5.office check_6192db53dcf2_5.matter = .no :=
  missing_iff _ _
example : tests check_6192db53dcf2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二十一条（节选）　市、县（市、区）人民政府负责生活垃圾处理设施选址工作的统筹、指导和监督。
直接负责事项
-/
def check_6192db53dcf2_21 : Rule := ⟨.direct, "市、县（市、区）人民政府", "生活垃圾处理设施选址工作的统筹、指导和监督"⟩
theorem rule_6192db53dcf2_21 (x : Record) :
    assess check_6192db53dcf2_21 x = .missing ↔
      x.inScope check_6192db53dcf2_21.office check_6192db53dcf2_21.matter = .yes ∧
      allocation check_6192db53dcf2_21 x = .yes ∧ x.performed check_6192db53dcf2_21.office check_6192db53dcf2_21.matter = .no :=
  missing_iff _ _
example : tests check_6192db53dcf2_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第五条（节选）　气象主管机构负责暴雨天气的监测、预报、预警以及暴雨灾害风险评估。
直接负责事项
-/
def check_c983fd148268_5 : Rule := ⟨.direct, "气象主管机构", "暴雨天气的监测、预报、预警以及暴雨灾害风险评估"⟩
theorem rule_c983fd148268_5 (x : Record) :
    assess check_c983fd148268_5 x = .missing ↔
      x.inScope check_c983fd148268_5.office check_c983fd148268_5.matter = .yes ∧
      allocation check_c983fd148268_5 x = .yes ∧ x.performed check_c983fd148268_5.office check_c983fd148268_5.matter = .no :=
  missing_iff _ _
example : tests check_c983fd148268_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第四条（节选）　其他有关部门在各自职责范围内负责有关的耕地利用促进工作。
职责分工事项
-/
def check_c8a1bde6f8be_4 : Rule := ⟨.allocated, "其他有关部门", "负责有关的耕地利用促进工作"⟩
theorem rule_c8a1bde6f8be_4 (x : Record) :
    assess check_c8a1bde6f8be_4 x = .missing ↔
      x.inScope check_c8a1bde6f8be_4.office check_c8a1bde6f8be_4.matter = .yes ∧
      allocation check_c8a1bde6f8be_4 x = .yes ∧ x.performed check_c8a1bde6f8be_4.office check_c8a1bde6f8be_4.matter = .no :=
  missing_iff _ _
example : tests check_c8a1bde6f8be_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第五条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作。
直接负责事项
-/
def check_c8746c05a9b6_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内非物质文化遗产保护的组织、协调、监督和管理工作"⟩
theorem rule_c8746c05a9b6_5 (x : Record) :
    assess check_c8746c05a9b6_5 x = .missing ↔
      x.inScope check_c8746c05a9b6_5.office check_c8746c05a9b6_5.matter = .yes ∧
      allocation check_c8746c05a9b6_5 x = .yes ∧ x.performed check_c8746c05a9b6_5.office check_c8746c05a9b6_5.matter = .no :=
  missing_iff _ _
example : tests check_c8746c05a9b6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第五条（节选）　县级以上人民政府水利主管部门负责分散式饮用水源水质保护的指导与监督工作。
直接负责事项
-/
def check_7cddae4f5473_5 : Rule := ⟨.direct, "县级以上人民政府水利主管部门", "分散式饮用水源水质保护的指导与监督工作"⟩
theorem rule_7cddae4f5473_5 (x : Record) :
    assess check_7cddae4f5473_5 x = .missing ↔
      x.inScope check_7cddae4f5473_5.office check_7cddae4f5473_5.matter = .yes ∧
      allocation check_7cddae4f5473_5 x = .yes ∧ x.performed check_7cddae4f5473_5.office check_7cddae4f5473_5.matter = .no :=
  missing_iff _ _
example : tests check_7cddae4f5473_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
