import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十八条（节选）　机场、火车站、汽车站、地铁站、客运码头、高速公路服务区、政务大厅、医疗机构、大型商场、旅游景区、公园等公共场所，应当按照有关规定
明示依据与义务适用事项
-/
def check_8449a2a20fc1_28 : Rule :=
  ⟨"机场、火车站、汽车站、地铁站、客运码头、高速公路服务区、政务大厅、医疗机构、大型商场、旅游景区、公园等公共场所，", "有关规定", "应当按照", .direct⟩
theorem rule_8449a2a20fc1_28 (e : Evidence) :
    documented check_8449a2a20fc1_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_8449a2a20fc1_28.matter = .yes ∧
      e.identified check_8449a2a20fc1_28.basis = .yes ∧ e.fits check_8449a2a20fc1_28.matter check_8449a2a20fc1_28.basis = .yes ∧
      condition check_8449a2a20fc1_28.mode e = true ∧ e.performed check_8449a2a20fc1_28.basis check_8449a2a20fc1_28.action = .yes :=
  documented_iff check_8449a2a20fc1_28 e
example : tests check_8449a2a20fc1_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
