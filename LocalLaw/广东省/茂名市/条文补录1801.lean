import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，市人民代表大会法制委员会应当根据各代表团和市人民代表大会有关的专门委员会的审议意见，进行统一审议，
根据实际情况办理
-/
def check_ef6133525b40_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，市人民代表大会法制委员会", .circumstance, "根据各代表团和市人民代表大会有关的专门委员会的审议意见", "进行统一审议"⟩
theorem rule_ef6133525b40_32 (e : Evidence) :
    review check_ef6133525b40_32 e = .missing ↔ gap check_ef6133525b40_32 e :=
  gap_iff check_ef6133525b40_32 e
example : tests check_ef6133525b40_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十六条（节选）　市、化州市农业农村主管部门应当按照国家质量管理规范，依法组织制定化州柚种植技术规程，
依明示要求办理
-/
def check_b07f33457eb2_16 : Rule := ⟨"市、化州市农业农村主管部门", .instruction, "按照国家质量管理规范", "依法组织制定化州柚种植技术规程"⟩
theorem rule_b07f33457eb2_16 (e : Evidence) :
    review check_b07f33457eb2_16 e = .missing ↔ gap check_b07f33457eb2_16 e :=
  gap_iff check_b07f33457eb2_16 e
example : tests check_b07f33457eb2_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第十四条（节选）　古荔枝树主管部门应当根据古荔枝树资源普查、调查、鉴定和认定的情况，建立古荔枝树名录，
根据实际情况办理
-/
def check_d84363101a41_14 : Rule := ⟨"古荔枝树主管部门", .circumstance, "根据古荔枝树资源普查、调查、鉴定和认定的情况", "建立古荔枝树名录"⟩
theorem rule_d84363101a41_14 (e : Evidence) :
    review check_d84363101a41_14 e = .missing ↔ gap check_d84363101a41_14 e :=
  gap_iff check_d84363101a41_14 e
example : tests check_d84363101a41_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十五条（节选）　接到跨区（县级市）、跨镇（街道）森林火灾报告后，上一级林长应当按照森林火灾应急预案的规定，组织协调开展森林防火联防，
依明示要求办理
-/
def check_5b644322a57e_15 : Rule := ⟨"接到跨区（县级市）、跨镇（街道）森林火灾报告后，上一级林长", .instruction, "按照森林火灾应急预案的规定", "组织协调开展森林防火联防"⟩
theorem rule_5b644322a57e_15 (e : Evidence) :
    review check_5b644322a57e_15 e = .missing ↔ gap check_5b644322a57e_15 e :=
  gap_iff check_5b644322a57e_15 e
example : tests check_5b644322a57e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十条（节选）　市、区（县级市）人民政府应当根据气象灾害防御的需要，加强气象灾害综合监测设施建设，
根据实际情况办理
-/
def check_ed55f0012df8_10 : Rule := ⟨"市、区（县级市）人民政府", .circumstance, "根据气象灾害防御的需要", "加强气象灾害综合监测设施建设"⟩
theorem rule_ed55f0012df8_10 (e : Evidence) :
    review check_ed55f0012df8_10 e = .missing ↔ gap check_ed55f0012df8_10 e :=
  gap_iff check_ed55f0012df8_10 e
example : tests check_ed55f0012df8_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第六条（节选）　旅游、快递物流、物业管理、环境保护产业、酒店、餐饮等相关行业协会应当按照相关规定，开展本行业生活垃圾分类培训和技术指导等。
依明示要求办理
-/
def check_c7d9b1925f80_6 : Rule := ⟨"旅游、快递物流、物业管理、环境保护产业、酒店、餐饮等相关行业协会", .instruction, "按照相关规定", "开展本行业生活垃圾分类培训和技术指导等"⟩
theorem rule_c7d9b1925f80_6 (e : Evidence) :
    review check_c7d9b1925f80_6 e = .missing ↔ gap check_c7d9b1925f80_6 e :=
  gap_iff check_c7d9b1925f80_6 e
example : tests check_c7d9b1925f80_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十二条（节选）　养殖专业户应当根据养殖规模和污染防治要求，建设相应的雨污分流设施，
依明示要求办理
-/
def check_4f70fd66c3ac_22 : Rule := ⟨"养殖专业户", .instruction, "根据养殖规模和污染防治要求", "建设相应的雨污分流设施"⟩
theorem rule_4f70fd66c3ac_22 (e : Evidence) :
    review check_4f70fd66c3ac_22 e = .missing ↔ gap check_4f70fd66c3ac_22 e :=
  gap_iff check_4f70fd66c3ac_22 e
example : tests check_4f70fd66c3ac_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
