import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第八条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与相应的地方性法规草案起草工作。
行动时效性核对
-/
def check_1d643f0b43b8_8 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与相应的地方性法规草案起草工作"⟩
theorem rule_1d643f0b43b8_8 (e : Evidence) :
    review check_1d643f0b43b8_8 e = .met ↔ fulfilled check_1d643f0b43b8_8 e :=
  met_iff check_1d643f0b43b8_8 e
example : tests check_1d643f0b43b8_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十七条（节选）　企业应当积极采取措施，
办理程度核对
-/
def check_94a8a79196ed_17 : Rule := ⟨"企业", .quality, "积极", "采取措施"⟩
theorem rule_94a8a79196ed_17 (e : Evidence) :
    review check_94a8a79196ed_17 e = .met ↔ fulfilled check_94a8a79196ed_17 e :=
  met_iff check_94a8a79196ed_17 e
example : tests check_94a8a79196ed_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十八条（节选）　化工、印染、涂装、包装印刷、家具制造和涉及喷涂作业的机动车维修行业等应当按照规定使用低挥发性有机物含量的原辅材料和产品。
行动与明示依据核对
-/
def check_94a8a79196ed_18 : Rule := ⟨"化工、印染、涂装、包装印刷、家具制造和涉及喷涂作业的机动车维修行业等", .reference, "按照规定", "使用低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_94a8a79196ed_18 (e : Evidence) :
    review check_94a8a79196ed_18 e = .met ↔ fulfilled check_94a8a79196ed_18 e :=
  met_iff check_94a8a79196ed_18 e
example : tests check_94a8a79196ed_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第六条（节选）　市和区、县（市）人民政府应当依法组织实施市容环境卫生责任区制度。
行动合法性核对
-/
def check_a1d6f6b3aecc_6 : Rule := ⟨"市和区、县（市）人民政府", .lawful, "依法", "组织实施市容环境卫生责任区制度"⟩
theorem rule_a1d6f6b3aecc_6 (e : Evidence) :
    review check_a1d6f6b3aecc_6 e = .met ↔ fulfilled check_a1d6f6b3aecc_6 e :=
  met_iff check_a1d6f6b3aecc_6 e
example : tests check_a1d6f6b3aecc_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十五条（节选）　基层群众性自治组织、业主委员会、行业协会应当依法组织制定社区公约、村规民约、业主规约、行业协会章程对文明行为相关内容进行约定。
行动合法性核对
-/
def check_77715e9478cf_25 : Rule := ⟨"基层群众性自治组织、业主委员会、行业协会", .lawful, "依法", "组织制定社区公约、村规民约、业主规约、行业协会章程对文明行为相关内容进行约定"⟩
theorem rule_77715e9478cf_25 (e : Evidence) :
    review check_77715e9478cf_25 e = .met ↔ fulfilled check_77715e9478cf_25 e :=
  met_iff check_77715e9478cf_25 e
example : tests check_77715e9478cf_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第十六条（节选）　市、县（市、区）人民政府应当合理安排各项村庄建设用地，
办理程度核对
-/
def check_bdb1d17e94fa_16 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "安排各项村庄建设用地"⟩
theorem rule_bdb1d17e94fa_16 (e : Evidence) :
    review check_bdb1d17e94fa_16 e = .met ↔ fulfilled check_bdb1d17e94fa_16 e :=
  met_iff check_bdb1d17e94fa_16 e
example : tests check_bdb1d17e94fa_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第八条（节选）　市和县（市、区）人民政府应当严格控制本行政区域内的用水总量和提高用水效率。
办理程度核对
-/
def check_28af1bb4ab61_8 : Rule := ⟨"市和县（市、区）人民政府", .quality, "严格", "控制本行政区域内的用水总量和提高用水效率"⟩
theorem rule_28af1bb4ab61_8 (e : Evidence) :
    review check_28af1bb4ab61_8 e = .met ↔ fulfilled check_28af1bb4ab61_8 e :=
  met_iff check_28af1bb4ab61_8 e
example : tests check_28af1bb4ab61_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第六条（节选）　市、县（市、区）人民政府应当积极参与浙东唐诗之路文化相关的省际、国际文化交流活动和项目合作，
办理程度核对
-/
def check_4f57cfc90048_6 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "参与浙东唐诗之路文化相关的省际、国际文化交流活动和项目合作"⟩
theorem rule_4f57cfc90048_6 (e : Evidence) :
    review check_4f57cfc90048_6 e = .met ↔ fulfilled check_4f57cfc90048_6 e :=
  met_iff check_4f57cfc90048_6 e
example : tests check_4f57cfc90048_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十三条（节选）　发展和改革、经济和信息化、生态环境、市场监督管理等部门应当依法将绍兴黄酒生产企业和经营者的产品质量、环保信用评价、地理标志专用标志和证明商标的使用等纳入信用信息管理系统。
行动合法性核对
-/
def check_6d4f9e0783da_23 : Rule := ⟨"发展和改革、经济和信息化、生态环境、市场监督管理等部门", .lawful, "依法", "将绍兴黄酒生产企业和经营者的产品质量、环保信用评价、地理标志专用标志和证明商标的使用等纳入信用信息管理系统"⟩
theorem rule_6d4f9e0783da_23 (e : Evidence) :
    review check_6d4f9e0783da_23 e = .met ↔ fulfilled check_6d4f9e0783da_23 e :=
  met_iff check_6d4f9e0783da_23 e
example : tests check_6d4f9e0783da_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
