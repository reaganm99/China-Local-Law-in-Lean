import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第十五条（节选）　市、县（市）区人民政府应当根据保护规划，制定保护规划年度实施计划，
依明示要求办理
-/
def check_645ab9e87136_15 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据保护规划", "制定保护规划年度实施计划"⟩
theorem rule_645ab9e87136_15 (e : Evidence) :
    review check_645ab9e87136_15 e = .missing ↔ gap check_645ab9e87136_15 e :=
  gap_iff check_645ab9e87136_15 e
example : tests check_645ab9e87136_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第三条（节选）　发展学前教育，应当按照公益性和普惠性原则，坚持政府主导、社会参与、公办民办并举，
依明示要求办理
-/
def check_fc7537a5f477_3 : Rule := ⟨"发展学前教育，", .instruction, "按照公益性和普惠性原则", "坚持政府主导、社会参与、公办民办并举"⟩
theorem rule_fc7537a5f477_3 (e : Evidence) :
    review check_fc7537a5f477_3 e = .missing ↔ gap check_fc7537a5f477_3 e :=
  gap_iff check_fc7537a5f477_3 e
example : tests check_fc7537a5f477_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第五条（节选）　发展和改革、财政、公安、国土资源、住房城乡建设、规划、环保、工商、食品药品监督、机构编制、人力资源和社会保障、卫生、民政、消防等部门应当按照各自职责，做好学前教育的相关工作。
依明示要求办理
-/
def check_fc7537a5f477_5 : Rule := ⟨"发展和改革、财政、公安、国土资源、住房城乡建设、规划、环保、工商、食品药品监督、机构编制、人力资源和社会保障、卫生、民政、消防等部门", .instruction, "按照各自职责", "做好学前教育的相关工作"⟩
theorem rule_fc7537a5f477_5 (e : Evidence) :
    review check_fc7537a5f477_5 e = .missing ↔ gap check_fc7537a5f477_5 e :=
  gap_iff check_fc7537a5f477_5 e
example : tests check_fc7537a5f477_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第八条（节选）　开发建设城镇住宅小区时，应当根据规划条件，安排幼儿园建设用地，
根据实际情况办理
-/
def check_fc7537a5f477_8 : Rule := ⟨"开发建设城镇住宅小区时，", .circumstance, "根据规划条件", "安排幼儿园建设用地"⟩
theorem rule_fc7537a5f477_8 (e : Evidence) :
    review check_fc7537a5f477_8 e = .missing ↔ gap check_fc7537a5f477_8 e :=
  gap_iff check_fc7537a5f477_8 e
example : tests check_fc7537a5f477_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5
原文节选
第十六条（节选）　幼儿园应当按照保育教育相结合的原则，遵循幼儿身心发展规律，
依明示要求办理
-/
def check_fc7537a5f477_16 : Rule := ⟨"幼儿园", .instruction, "按照保育教育相结合的原则", "遵循幼儿身心发展规律"⟩
theorem rule_fc7537a5f477_16 (e : Evidence) :
    review check_fc7537a5f477_16 e = .missing ↔ gap check_fc7537a5f477_16 e :=
  gap_iff check_fc7537a5f477_16 e
example : tests check_fc7537a5f477_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十一条（节选）　市、县（市、区）旅游主管部门应当根据本地资源特点，推进生态化、游乐化、艺术化、主题化、情景化旅游产品开发，
根据实际情况办理
-/
def check_a1555adecda5_11 : Rule := ⟨"市、县（市、区）旅游主管部门", .circumstance, "根据本地资源特点", "推进生态化、游乐化、艺术化、主题化、情景化旅游产品开发"⟩
theorem rule_a1555adecda5_11 (e : Evidence) :
    review check_a1555adecda5_11 e = .missing ↔ gap check_a1555adecda5_11 e :=
  gap_iff check_a1555adecda5_11 e
example : tests check_a1555adecda5_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十六条（节选）　市、县（市、区）人民政府应当根据旅游发展需要，统筹推进游客服务中心、停车场、旅游厕所、旅游指示标识等公共设施建设；
根据实际情况办理
-/
def check_a1555adecda5_16 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据旅游发展需要", "统筹推进游客服务中心、停车场、旅游厕所、旅游指示标识等公共设施建设"⟩
theorem rule_a1555adecda5_16 (e : Evidence) :
    review check_a1555adecda5_16 e = .missing ↔ gap check_a1555adecda5_16 e :=
  gap_iff check_a1555adecda5_16 e
example : tests check_a1555adecda5_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第六条（节选）　工商业联合会应当依照法律、法规和章程规定，协助政府开展管理和服务民营经济工作，
依明示要求办理
-/
def check_ff4d8589746a_6 : Rule := ⟨"工商业联合会", .instruction, "依照法律、法规和章程规定", "协助政府开展管理和服务民营经济工作"⟩
theorem rule_ff4d8589746a_6 (e : Evidence) :
    review check_ff4d8589746a_6 e = .missing ↔ gap check_ff4d8589746a_6 e :=
  gap_iff check_ff4d8589746a_6 e
example : tests check_ff4d8589746a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第二十条（节选）　生态环境、水利等部门和汤河水库管理单位，应当按照各自职责建立巡查制度，组织对水源保护区、准保护区及相关设施进行巡查，
依明示要求办理
-/
def check_474d8c5b5e06_20 : Rule := ⟨"生态环境、水利等部门和汤河水库管理单位，", .instruction, "按照各自职责建立巡查制度", "组织对水源保护区、准保护区及相关设施进行巡查"⟩
theorem rule_474d8c5b5e06_20 (e : Evidence) :
    review check_474d8c5b5e06_20 e = .missing ↔ gap check_474d8c5b5e06_20 e :=
  gap_iff check_474d8c5b5e06_20 e
example : tests check_474d8c5b5e06_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
