import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第五条（节选）　市、县（市）区人民政府负责本行政区域内的不可移动文物保护工作。
直接负责事项
-/
def check_43395950b01d_5 : Rule := ⟨.direct, "市、县（市）区人民政府", "本行政区域内的不可移动文物保护工作"⟩
theorem rule_43395950b01d_5 (x : Record) :
    assess check_43395950b01d_5 x = .missing ↔
      x.inScope check_43395950b01d_5.office check_43395950b01d_5.matter = .yes ∧
      allocation check_43395950b01d_5 x = .yes ∧ x.performed check_43395950b01d_5.office check_43395950b01d_5.matter = .no :=
  missing_iff _ _
example : tests check_43395950b01d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第三条（节选）　营商环境建设机构负责组织实施、协调、指导营商环境建设各项工作。
直接负责事项
-/
def check_f0533ce8fba7_3 : Rule := ⟨.direct, "营商环境建设机构", "组织实施、协调、指导营商环境建设各项工作"⟩
theorem rule_f0533ce8fba7_3 (x : Record) :
    assess check_f0533ce8fba7_3 x = .missing ↔
      x.inScope check_f0533ce8fba7_3.office check_f0533ce8fba7_3.matter = .yes ∧
      allocation check_f0533ce8fba7_3 x = .yes ∧ x.performed check_f0533ce8fba7_3.office check_f0533ce8fba7_3.matter = .no :=
  missing_iff _ _
example : tests check_f0533ce8fba7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第四条（节选）　发展改革、工信、财政、生态环境、交通运输、农业农村、应急、林草等有关部门按照各自职责，履行历史文化名城保护和监督管理的有关责任。
职责分工事项
-/
def check_645ab9e87136_4 : Rule := ⟨.allocated, "发展改革、工信、财政、生态环境、交通运输、农业农村、应急、林草等有关部门", "履行历史文化名城保护和监督管理的有关责任"⟩
theorem rule_645ab9e87136_4 (x : Record) :
    assess check_645ab9e87136_4 x = .missing ↔
      x.inScope check_645ab9e87136_4.office check_645ab9e87136_4.matter = .yes ∧
      allocation check_645ab9e87136_4 x = .yes ∧ x.performed check_645ab9e87136_4.office check_645ab9e87136_4.matter = .no :=
  missing_iff _ _
example : tests check_645ab9e87136_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第十二条（节选）　市人民政府负责组织编制本市历史文化名城、历史文化街区保护规划。
直接负责事项
-/
def check_645ab9e87136_12 : Rule := ⟨.direct, "市人民政府", "组织编制本市历史文化名城、历史文化街区保护规划"⟩
theorem rule_645ab9e87136_12 (x : Record) :
    assess check_645ab9e87136_12 x = .missing ↔
      x.inScope check_645ab9e87136_12.office check_645ab9e87136_12.matter = .yes ∧
      allocation check_645ab9e87136_12 x = .yes ∧ x.performed check_645ab9e87136_12.office check_645ab9e87136_12.matter = .no :=
  missing_iff _ _
example : tests check_645ab9e87136_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第四条（节选）　县（市）人民政府城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_bfe44ea86808_4 : Rule := ⟨.direct, "县（市）人民政府城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_bfe44ea86808_4 (x : Record) :
    assess check_bfe44ea86808_4 x = .missing ↔
      x.inScope check_bfe44ea86808_4.office check_bfe44ea86808_4.matter = .yes ∧
      allocation check_bfe44ea86808_4 x = .yes ∧ x.performed check_bfe44ea86808_4.office check_bfe44ea86808_4.matter = .no :=
  missing_iff _ _
example : tests check_bfe44ea86808_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第三条（节选）　市、县（市）、区人民政府城市市容和环境卫生行政主管部门负责本行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_3e34c64940f9_3 : Rule := ⟨.direct, "市、县（市）、区人民政府城市市容和环境卫生行政主管部门", "本行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_3e34c64940f9_3 (x : Record) :
    assess check_3e34c64940f9_3 x = .missing ↔
      x.inScope check_3e34c64940f9_3.office check_3e34c64940f9_3.matter = .yes ∧
      allocation check_3e34c64940f9_3 x = .yes ∧ x.performed check_3e34c64940f9_3.office check_3e34c64940f9_3.matter = .no :=
  missing_iff _ _
example : tests check_3e34c64940f9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第四条（节选）　街道办事处和乡(镇)人民政府应当按照各自的职责,协助做好学前教育工作。
职责分工事项
-/
def check_fc7537a5f477_4 : Rule := ⟨.allocated, "街道办事处和乡(镇)人民政府", ",协助做好学前教育工作"⟩
theorem rule_fc7537a5f477_4 (x : Record) :
    assess check_fc7537a5f477_4 x = .missing ↔
      x.inScope check_fc7537a5f477_4.office check_fc7537a5f477_4.matter = .yes ∧
      allocation check_fc7537a5f477_4 x = .yes ∧ x.performed check_fc7537a5f477_4.office check_fc7537a5f477_4.matter = .no :=
  missing_iff _ _
example : tests check_fc7537a5f477_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第五条（节选）　市、县（市、区）旅游主管部门负责本行政区域旅游业的指导协调、公共服务、旅游推广和监督管理等工作。
直接负责事项
-/
def check_a1555adecda5_5 : Rule := ⟨.direct, "市、县（市、区）旅游主管部门", "本行政区域旅游业的指导协调、公共服务、旅游推广和监督管理等工作"⟩
theorem rule_a1555adecda5_5 (x : Record) :
    assess check_a1555adecda5_5 x = .missing ↔
      x.inScope check_a1555adecda5_5.office check_a1555adecda5_5.matter = .yes ∧
      allocation check_a1555adecda5_5 x = .yes ∧ x.performed check_a1555adecda5_5.office check_a1555adecda5_5.matter = .no :=
  missing_iff _ _
example : tests check_a1555adecda5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第五条（节选）　市、县（市、区）人民政府民营经济主管部门负责综合协调和服务指导本行政区域内民营经济发展促进工作。
直接负责事项
-/
def check_ff4d8589746a_5 : Rule := ⟨.direct, "市、县（市、区）人民政府民营经济主管部门", "综合协调和服务指导本行政区域内民营经济发展促进工作"⟩
theorem rule_ff4d8589746a_5 (x : Record) :
    assess check_ff4d8589746a_5 x = .missing ↔
      x.inScope check_ff4d8589746a_5.office check_ff4d8589746a_5.matter = .yes ∧
      allocation check_ff4d8589746a_5 x = .yes ∧ x.performed check_ff4d8589746a_5.office check_ff4d8589746a_5.matter = .no :=
  missing_iff _ _
example : tests check_ff4d8589746a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第五条（节选）　发展改革、公安、民政、财政、自然资源、住房城乡建设、交通运输、水利、农业农村、文化旅游、卫生健康、应急、林草、审批等部门按照各自职责，做好水源保护的相关工作。
职责分工事项
-/
def check_474d8c5b5e06_5 : Rule := ⟨.allocated, "发展改革、公安、民政、财政、自然资源、住房城乡建设、交通运输、水利、农业农村、文化旅游、卫生健康、应急、林草、审批等部门", "做好水源保护的相关工作"⟩
theorem rule_474d8c5b5e06_5 (x : Record) :
    assess check_474d8c5b5e06_5 x = .missing ↔
      x.inScope check_474d8c5b5e06_5.office check_474d8c5b5e06_5.matter = .yes ∧
      allocation check_474d8c5b5e06_5 x = .yes ∧ x.performed check_474d8c5b5e06_5.office check_474d8c5b5e06_5.matter = .no :=
  missing_iff _ _
example : tests check_474d8c5b5e06_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
