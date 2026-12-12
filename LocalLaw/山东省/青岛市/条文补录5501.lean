import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第四条（节选）　代表所在单位应当依法为代表建议、批评和意见工作提供保障。
依法履行事项核对
-/
def check_7c242b95790f_4 : Rule := ⟨"", "代表所在单位", .duty, "为代表建议、批评和意见工作提供保障"⟩
theorem rule_7c242b95790f_4 (e : Evidence) :
    review check_7c242b95790f_4 e = .confirmed ↔ verified check_7c242b95790f_4 e :=
  verified_iff check_7c242b95790f_4 e
example : tests check_7c242b95790f_4 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四十三条（节选）　对审计机关移送的事项，有关部门应当依法处理，并及时将处理结果书面告知审计机关。
依法履行事项核对
-/
def check_f4da8b1917eb_43 : Rule := ⟨"对审计机关移送的事项，", "有关部门", .duty, "处理，并及时将处理结果书面告知审计机关"⟩
theorem rule_f4da8b1917eb_43 (e : Evidence) :
    review check_f4da8b1917eb_43 e = .confirmed ↔ verified check_f4da8b1917eb_43 e :=
  verified_iff check_f4da8b1917eb_43 e
example : tests check_f4da8b1917eb_43 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第十五条（节选）　对在海洋生态系统、资源和权益等方面具有特殊保护价值的无居民海岛及其周围海域，由海洋主管部门依法申报建立海洋自然保护区或者海洋特别保护区。
依法办理主体核对
-/
def check_73d64131dfb5_15 : Rule := ⟨"对在海洋生态系统、资源和权益等方面具有特殊保护价值的无居民海岛及其周围海域，", "海洋主管部门", .assigned, "申报建立海洋自然保护区或者海洋特别保护区"⟩
theorem rule_73d64131dfb5_15 (e : Evidence) :
    review check_73d64131dfb5_15 e = .confirmed ↔ verified check_73d64131dfb5_15 e :=
  verified_iff check_73d64131dfb5_15 e
example : tests check_73d64131dfb5_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十五条（节选）　河道管理范围内的土地，由自然资源和规划主管部门依法确权。
依法办理主体核对
-/
def check_a4849ce809c9_15 : Rule := ⟨"河道管理范围内的土地，", "自然资源和规划主管部门", .assigned, "确权"⟩
theorem rule_a4849ce809c9_15 (e : Evidence) :
    review check_a4849ce809c9_15 e = .confirmed ↔ verified check_a4849ce809c9_15 e :=
  verified_iff check_a4849ce809c9_15 e
example : tests check_a4849ce809c9_15 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
