import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第三十二条（节选）　香港、澳门特别行政区居民，台湾地区居民，华侨和外国人的殡葬事宜，按国家和省有关规定处理。
明确转引的办理依据及事项
-/
def check_75aea8d96bfc_32 : Rule :=
  ⟨"香港、澳门特别行政区居民，台湾地区居民，华侨和外国人的殡葬事宜，", "国家和省有关规定", "处理", .direct⟩
theorem rule_75aea8d96bfc_32 (e : Evidence) :
    documented check_75aea8d96bfc_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_75aea8d96bfc_32.matter = .yes ∧
      e.identified check_75aea8d96bfc_32.basis = .yes ∧ e.fits check_75aea8d96bfc_32.matter check_75aea8d96bfc_32.basis = .yes ∧
      condition check_75aea8d96bfc_32.mode e = true ∧ e.performed check_75aea8d96bfc_32.basis check_75aea8d96bfc_32.action = .yes :=
  documented_iff check_75aea8d96bfc_32 e
example : tests check_75aea8d96bfc_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
