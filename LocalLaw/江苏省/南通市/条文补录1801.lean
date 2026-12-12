import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据本地区经济社会发展需求，编制人才发展专项规划，
根据实际情况办理
-/
def check_dc288d5eb02b_8 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本地区经济社会发展需求", "编制人才发展专项规划"⟩
theorem rule_dc288d5eb02b_8 (e : Evidence) :
    review check_dc288d5eb02b_8 e = .missing ↔ gap check_dc288d5eb02b_8 e :=
  gap_iff check_dc288d5eb02b_8 e
example : tests check_dc288d5eb02b_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三十九条（节选）　市和县（市、区）应当依照鼓励创新、权责一致的原则，制定并推行支持创新创业容错免责制度。
依明示要求办理
-/
def check_dc288d5eb02b_39 : Rule := ⟨"市和县（市、区）", .instruction, "依照鼓励创新、权责一致的原则", "制定并推行支持创新创业容错免责制度"⟩
theorem rule_dc288d5eb02b_39 (e : Evidence) :
    review check_dc288d5eb02b_39 e = .missing ↔ gap check_dc288d5eb02b_39 e :=
  gap_iff check_dc288d5eb02b_39 e
example : tests check_dc288d5eb02b_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三十二条（节选）　业主大会决定自行管理的，业主委员会应当按照国家和省相关规定，建立规范的财务管理制度，
依明示要求办理
-/
def check_2af68e9d832a_32 : Rule := ⟨"业主大会决定自行管理的，业主委员会", .instruction, "按照国家和省相关规定", "建立规范的财务管理制度"⟩
theorem rule_2af68e9d832a_32 (e : Evidence) :
    review check_2af68e9d832a_32 e = .missing ↔ gap check_2af68e9d832a_32 e :=
  gap_iff check_2af68e9d832a_32 e
example : tests check_2af68e9d832a_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十条（节选）　旅游、自然资源和规划、交通运输、水利、农业农村、海事等部门应当按照职责，支持开通海上旅游航线、临海观光专线和景区直通车。
依明示要求办理
-/
def check_b5ae21e98051_20 : Rule := ⟨"旅游、自然资源和规划、交通运输、水利、农业农村、海事等部门", .instruction, "按照职责", "支持开通海上旅游航线、临海观光专线和景区直通车"⟩
theorem rule_b5ae21e98051_20 (e : Evidence) :
    review check_b5ae21e98051_20 e = .missing ↔ gap check_b5ae21e98051_20 e :=
  gap_iff check_b5ae21e98051_20 e
example : tests check_b5ae21e98051_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十九条（节选）　市、县级人民政府应当根据国土空间规划，统筹做好旅游重点项目用地保障。
依明示要求办理
-/
def check_b5ae21e98051_39 : Rule := ⟨"市、县级人民政府", .instruction, "根据国土空间规划", "统筹做好旅游重点项目用地保障"⟩
theorem rule_b5ae21e98051_39 (e : Evidence) :
    review check_b5ae21e98051_39 e = .missing ↔ gap check_b5ae21e98051_39 e :=
  gap_iff check_b5ae21e98051_39 e
example : tests check_b5ae21e98051_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第十五条（节选）　住房和城乡建设部门应当根据国家和省有关规定，加强对房屋安全鉴定活动和鉴定单位的监督管理，
依明示要求办理
-/
def check_e2a012d66b7d_15 : Rule := ⟨"住房和城乡建设部门", .instruction, "根据国家和省有关规定", "加强对房屋安全鉴定活动和鉴定单位的监督管理"⟩
theorem rule_e2a012d66b7d_15 (e : Evidence) :
    review check_e2a012d66b7d_15 e = .missing ↔ gap check_e2a012d66b7d_15 e :=
  gap_iff check_e2a012d66b7d_15 e
example : tests check_e2a012d66b7d_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第三十九条（节选）　实行政府定价、政府指导价的停车收费标准，应当根据国家、省有关规定，统筹考虑停车场建设运营成本、供求状况、社会承受能力以及促进公共交通优先发展和停车资源集约利用等因素，
依明示要求办理
-/
def check_ce0b4a0c23b1_39 : Rule := ⟨"实行政府定价、政府指导价的停车收费标准，", .instruction, "根据国家、省有关规定", "统筹考虑停车场建设运营成本、供求状况、社会承受能力以及促进公共交通优先发展和停车资源集约利用等因素"⟩
theorem rule_ce0b4a0c23b1_39 (e : Evidence) :
    review check_ce0b4a0c23b1_39 e = .missing ↔ gap check_ce0b4a0c23b1_39 e :=
  gap_iff check_ce0b4a0c23b1_39 e
example : tests check_ce0b4a0c23b1_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
