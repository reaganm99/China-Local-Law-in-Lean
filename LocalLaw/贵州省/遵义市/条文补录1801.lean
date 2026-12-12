import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第十九条（节选）　市、县级人民政府应当根据保护规划，制定保护规划年度实施计划，
依明示要求办理
-/
def check_44cd8f29d895_19 : Rule := ⟨"市、县级人民政府", .instruction, "根据保护规划", "制定保护规划年度实施计划"⟩
theorem rule_44cd8f29d895_19 (e : Evidence) :
    review check_44cd8f29d895_19 e = .missing ↔ gap check_44cd8f29d895_19 e :=
  gap_iff check_44cd8f29d895_19 e
example : tests check_44cd8f29d895_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第三十条（节选）　市、县级人民政府应当按照保护规划的要求，优先安排并组织相关部门建设和改善历史城区和历史文化街区、名镇、名村保护范围内的道路、供（排）水、电力、消防等基础设施。
依明示要求办理
-/
def check_44cd8f29d895_30 : Rule := ⟨"市、县级人民政府", .instruction, "按照保护规划的要求", "优先安排并组织相关部门建设和改善历史城区和历史文化街区、名镇、名村保护范围内的道路、供（排）水、电力、消防等基础设施"⟩
theorem rule_44cd8f29d895_30 (e : Evidence) :
    review check_44cd8f29d895_30 e = .missing ↔ gap check_44cd8f29d895_30 e :=
  gap_iff check_44cd8f29d895_30 e
example : tests check_44cd8f29d895_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第三条（节选）　红花岗区、汇川区人民政府以及所在地乡镇人民政府、街道办事处，应当按照属地管理原则，开展凤凰山公园保护工作。
依明示要求办理
-/
def check_7f17e2c29315_3 : Rule := ⟨"红花岗区、汇川区人民政府以及所在地乡镇人民政府、街道办事处，", .instruction, "按照属地管理原则", "开展凤凰山公园保护工作"⟩
theorem rule_7f17e2c29315_3 (e : Evidence) :
    review check_7f17e2c29315_3 e = .missing ↔ gap check_7f17e2c29315_3 e :=
  gap_iff check_7f17e2c29315_3 e
example : tests check_7f17e2c29315_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第十五条（节选）　市、县级人民政府应当按照国家和省的有关规定，制定本行政区域内基本养老服务清单，
依明示要求办理
-/
def check_512b1c21eed5_15 : Rule := ⟨"市、县级人民政府", .instruction, "按照国家和省的有关规定", "制定本行政区域内基本养老服务清单"⟩
theorem rule_512b1c21eed5_15 (e : Evidence) :
    review check_512b1c21eed5_15 e = .missing ↔ gap check_512b1c21eed5_15 e :=
  gap_iff check_512b1c21eed5_15 e
example : tests check_512b1c21eed5_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十九条（节选）　农业农村、林业主管部门应当按照职责，加强农村土地、林地经营权流转管理和服务，
依明示要求办理
-/
def check_6e353f3c5383_19 : Rule := ⟨"农业农村、林业主管部门", .instruction, "按照职责", "加强农村土地、林地经营权流转管理和服务"⟩
theorem rule_6e353f3c5383_19 (e : Evidence) :
    review check_6e353f3c5383_19 e = .missing ↔ gap check_6e353f3c5383_19 e :=
  gap_iff check_6e353f3c5383_19 e
example : tests check_6e353f3c5383_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第二十九条（节选）　市、县级人民政府应当根据本地现代山地特色高效农业发展需要，健全农业社会化服务体系，
根据实际情况办理
-/
def check_6e353f3c5383_29 : Rule := ⟨"市、县级人民政府", .circumstance, "根据本地现代山地特色高效农业发展需要", "健全农业社会化服务体系"⟩
theorem rule_6e353f3c5383_29 (e : Evidence) :
    review check_6e353f3c5383_29 e = .missing ↔ gap check_6e353f3c5383_29 e :=
  gap_iff check_6e353f3c5383_29 e
example : tests check_6e353f3c5383_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十五条（节选）　生态环境、农业农村、自然资源、林业等部门应当根据国家土壤污染风险管控标准，加强对红高粱生产环境保护区土壤的重点监测。
依明示要求办理
-/
def check_784c67c78cf2_15 : Rule := ⟨"生态环境、农业农村、自然资源、林业等部门", .instruction, "根据国家土壤污染风险管控标准", "加强对红高粱生产环境保护区土壤的重点监测"⟩
theorem rule_784c67c78cf2_15 (e : Evidence) :
    review check_784c67c78cf2_15 e = .missing ↔ gap check_784c67c78cf2_15 e :=
  gap_iff check_784c67c78cf2_15 e
example : tests check_784c67c78cf2_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
