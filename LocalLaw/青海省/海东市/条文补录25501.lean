import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十九条（节选）　学校、学前教育、医疗、养老等机构，文化、体育、娱乐、宗教活动等场所，大型商业中心、车站、机场、政务大厅等区域的管理或者经营单位，应当按照有关规定
明示依据与义务适用事项
-/
def check_f044ec505346_19 : Rule :=
  ⟨"学校、学前教育、医疗、养老等机构，文化、体育、娱乐、宗教活动等场所，大型商业中心、车站、机场、政务大厅等区域的管理或者经营单位，", "有关规定", "应当按照", .direct⟩
theorem rule_f044ec505346_19 (e : Evidence) :
    documented check_f044ec505346_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_f044ec505346_19.matter = .yes ∧
      e.identified check_f044ec505346_19.basis = .yes ∧ e.fits check_f044ec505346_19.matter check_f044ec505346_19.basis = .yes ∧
      condition check_f044ec505346_19.mode e = true ∧ e.performed check_f044ec505346_19.basis check_f044ec505346_19.action = .yes :=
  documented_iff check_f044ec505346_19 e
example : tests check_f044ec505346_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
