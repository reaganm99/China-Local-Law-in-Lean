import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第三十八条（节选）　实行城市化管理的开发区、镇绿化的规划、建设、保护和管理，参照本条例执行。
参照依据与可比性记录
-/
def check_a7dab256e405_38 : Rule :=
  ⟨"实行城市化管理的开发区、镇绿化的规划、建设、保护和管理，", "本条例", "执行", .reference⟩
theorem rule_a7dab256e405_38 (e : Evidence) :
    documented check_a7dab256e405_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_a7dab256e405_38.matter = .yes ∧
      e.identified check_a7dab256e405_38.basis = .yes ∧ e.fits check_a7dab256e405_38.matter check_a7dab256e405_38.basis = .yes ∧
      condition check_a7dab256e405_38.mode e = true ∧ e.performed check_a7dab256e405_38.basis check_a7dab256e405_38.action = .yes :=
  documented_iff check_a7dab256e405_38 e
example : tests check_a7dab256e405_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十条（节选）　柳林泉域水资源保护区按照水文地质特征和水资源保护的要求，实行分级保护，各级保护区设置明显保护标志。
转引依据与办理记录
-/
def check_df5ebb7a5476_10 : Rule :=
  ⟨"柳林泉域水资源保护区", "水文地质特征和水资源保护的要求", "实行分级保护，各级保护区设置明显保护标志", .direct⟩
theorem rule_df5ebb7a5476_10 (e : Evidence) :
    documented check_df5ebb7a5476_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_df5ebb7a5476_10.matter = .yes ∧
      e.identified check_df5ebb7a5476_10.basis = .yes ∧ e.fits check_df5ebb7a5476_10.matter check_df5ebb7a5476_10.basis = .yes ∧
      condition check_df5ebb7a5476_10.mode e = true ∧ e.performed check_df5ebb7a5476_10.basis check_df5ebb7a5476_10.action = .yes :=
  documented_iff check_df5ebb7a5476_10 e
example : tests check_df5ebb7a5476_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
