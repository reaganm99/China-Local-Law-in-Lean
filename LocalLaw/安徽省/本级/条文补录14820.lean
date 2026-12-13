import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第二十六条（节选）　对致孤儿童，纳入孤儿保障体系，按照有关规定发放孤儿基本生活费。
转引依据与办理记录
-/
def check_ef64308d471f_26 : Rule :=
  ⟨"对致孤儿童，纳入孤儿保障体系，", "有关规定", "发放孤儿基本生活费", .direct⟩
theorem rule_ef64308d471f_26 (e : Evidence) :
    documented check_ef64308d471f_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_ef64308d471f_26.matter = .yes ∧
      e.identified check_ef64308d471f_26.basis = .yes ∧ e.fits check_ef64308d471f_26.matter check_ef64308d471f_26.basis = .yes ∧
      condition check_ef64308d471f_26.mode e = true ∧ e.performed check_ef64308d471f_26.basis check_ef64308d471f_26.action = .yes :=
  documented_iff check_ef64308d471f_26 e
example : tests check_ef64308d471f_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十七条（节选）　旅游经营者组织漂流、探险、高空、高速等高风险旅游项目，应当按照国家有关规定取得经营许可并投保责任险。
转引依据与办理记录
-/
def check_950f5ebbbdd9_47 : Rule :=
  ⟨"旅游经营者组织漂流、探险、高空、高速等高风险旅游项目，应当", "国家有关规定", "取得经营许可并投保责任险", .direct⟩
theorem rule_950f5ebbbdd9_47 (e : Evidence) :
    documented check_950f5ebbbdd9_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_950f5ebbbdd9_47.matter = .yes ∧
      e.identified check_950f5ebbbdd9_47.basis = .yes ∧ e.fits check_950f5ebbbdd9_47.matter check_950f5ebbbdd9_47.basis = .yes ∧
      condition check_950f5ebbbdd9_47.mode e = true ∧ e.performed check_950f5ebbbdd9_47.basis check_950f5ebbbdd9_47.action = .yes :=
  documented_iff check_950f5ebbbdd9_47 e
example : tests check_950f5ebbbdd9_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
