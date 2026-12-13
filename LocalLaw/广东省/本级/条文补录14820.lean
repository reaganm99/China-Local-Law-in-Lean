import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第十五条（节选）　国家重要湿地名录管理按照国家规定执行。
转引依据与办理记录
-/
def check_282842e0aa2d_15 : Rule :=
  ⟨"国家重要湿地名录管理", "国家规定", "执行", .direct⟩
theorem rule_282842e0aa2d_15 (e : Evidence) :
    documented check_282842e0aa2d_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_282842e0aa2d_15.matter = .yes ∧
      e.identified check_282842e0aa2d_15.basis = .yes ∧ e.fits check_282842e0aa2d_15.matter check_282842e0aa2d_15.basis = .yes ∧
      condition check_282842e0aa2d_15.mode e = true ∧ e.performed check_282842e0aa2d_15.basis check_282842e0aa2d_15.action = .yes :=
  documented_iff check_282842e0aa2d_15 e
example : tests check_282842e0aa2d_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十二条（节选）　减征、免征、缓征、停征或者取消行政事业性收费的，应当按照设立行政事业性收费项目的管理权限、程序予以批准。
转引依据与办理记录
-/
def check_89d8cbfbea7f_12 : Rule :=
  ⟨"减征、免征、缓征、停征或者取消行政事业性收费的，应当", "设立行政事业性收费项目的管理权限、程序", "予以批准", .direct⟩
theorem rule_89d8cbfbea7f_12 (e : Evidence) :
    documented check_89d8cbfbea7f_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_89d8cbfbea7f_12.matter = .yes ∧
      e.identified check_89d8cbfbea7f_12.basis = .yes ∧ e.fits check_89d8cbfbea7f_12.matter check_89d8cbfbea7f_12.basis = .yes ∧
      condition check_89d8cbfbea7f_12.mode e = true ∧ e.performed check_89d8cbfbea7f_12.basis check_89d8cbfbea7f_12.action = .yes :=
  documented_iff check_89d8cbfbea7f_12 e
example : tests check_89d8cbfbea7f_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
