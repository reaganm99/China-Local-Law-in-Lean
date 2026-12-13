import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第三十三条（节选）　农村地区可以根据实际情况，对厨余垃圾采取堆肥等方式，就地就近进行无害化处理或者资源化利用，应当符合环境污染防治相关规定
明确适用的标准或规范
-/
def check_9309fe406a6e_33 : Rule :=
  ⟨"农村地区可以根据实际情况，对厨余垃圾采取堆肥等方式，就地就近进行无害化处理或者资源化利用，", "环境污染防治相关规定", "应当符合", .direct⟩
theorem rule_9309fe406a6e_33 (e : Evidence) :
    documented check_9309fe406a6e_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_9309fe406a6e_33.matter = .yes ∧
      e.identified check_9309fe406a6e_33.basis = .yes ∧ e.fits check_9309fe406a6e_33.matter check_9309fe406a6e_33.basis = .yes ∧
      condition check_9309fe406a6e_33.mode e = true ∧ e.performed check_9309fe406a6e_33.basis check_9309fe406a6e_33.action = .yes :=
  documented_iff check_9309fe406a6e_33 e
example : tests check_9309fe406a6e_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
