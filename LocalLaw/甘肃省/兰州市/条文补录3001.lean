import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十四条（节选）　新建、改建、扩建其他工程需要增加用水的，其工程项目总概算应当包括供水工程建设投资，
明确事项核对
-/
def check_e6bc8387b3b0_14 : Rule := ⟨"新建、改建、扩建其他工程需要增加用水的，其工程项目总概算", .specify, none, "包括", "供水工程建设投资", []⟩
theorem rule_e6bc8387b3b0_14 (e : Evidence) :
    review check_e6bc8387b3b0_14 e = .unmet ↔ deficient check_e6bc8387b3b0_14 e :=
  gap_iff check_e6bc8387b3b0_14 e
example : tests check_e6bc8387b3b0_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十八条（节选）　起草法规应当提出法规草案和说明。
文书及材料核对
-/
def check_e40e3e9871ba_18 : Rule := ⟨"起草法规", .submit, none, "提出", "法规草案和说明", []⟩
theorem rule_e40e3e9871ba_18 (e : Evidence) :
    review check_e40e3e9871ba_18 e = .unmet ↔ deficient check_e40e3e9871ba_18 e :=
  gap_iff check_e40e3e9871ba_18 e
example : tests check_e40e3e9871ba_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十八条（节选）　站牌应当标明线路编号、途经站点、首末班运营时间、所在站点名称、开往方向、票价等内容；
明示记载内容核对
-/
def check_22902c37acd9_18 : Rule := ⟨"站牌", .record, none, "标明", "线路编号、途经站点、首末班运营时间、所在站点名称、开往方向、票价等内容", []⟩
theorem rule_22902c37acd9_18 (e : Evidence) :
    review check_22902c37acd9_18 e = .unmet ↔ deficient check_22902c37acd9_18 e :=
  gap_iff check_22902c37acd9_18 e
example : tests check_22902c37acd9_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十条（节选）　建设项目工程概算中必须包括绿化所需费用；
明确事项核对
-/
def check_ea376b4fdee0_10 : Rule := ⟨"建设项目工程概算中", .specify, none, "包括", "绿化所需费用", []⟩
theorem rule_ea376b4fdee0_10 (e : Evidence) :
    review check_ea376b4fdee0_10 e = .unmet ↔ deficient check_ea376b4fdee0_10 e :=
  gap_iff check_ea376b4fdee0_10 e
example : tests check_ea376b4fdee0_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十四条（节选）　水域岸线保护与利用规划应当明确依法划定的外缘边界线、临水边界线和岸线保护区、岸线保留区、岸线控制利用区、岸线开发利用区，
明确事项核对
-/
def check_f772148ff8c2_14 : Rule := ⟨"水域岸线保护与利用规划", .specify, none, "明确", "依法划定的外缘边界线、临水边界线和岸线保护区、岸线保留区、岸线控制利用区、岸线开发利用区", []⟩
theorem rule_f772148ff8c2_14 (e : Evidence) :
    review check_f772148ff8c2_14 e = .unmet ↔ deficient check_f772148ff8c2_14 e :=
  gap_iff check_f772148ff8c2_14 e
example : tests check_f772148ff8c2_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
