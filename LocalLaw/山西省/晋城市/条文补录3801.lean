import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第四条（节选）　全民健身场地设施建设和管理工作应当坚持政府主导、社会参与、建管并重、安全有序、普惠共享、绿色低碳的原则。
原则适用核对
-/
def check_3d0e9796345c_4 : Rule := ⟨"全民健身场地设施建设和管理工作", none, .principle, "政府主导、社会参与、建管并重、安全有序、普惠共享、绿色低碳的原则",
    "政府主导、社会参与、建管并重、安全有序、普惠共享、绿色低碳的原则", [], none⟩
theorem rule_3d0e9796345c_4 (e : Evidence) :
    review check_3d0e9796345c_4 e = .unmet ↔ gap check_3d0e9796345c_4 e :=
  gap_iff check_3d0e9796345c_4 e
example : tests check_3d0e9796345c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第四条（节选）　公共交通发展应当遵循政府主导、社会参与、统筹规划、分级负责、安全便捷、智能环保的原则。
原则适用核对
-/
def check_efc1c5e5ae5d_4 : Rule := ⟨"公共交通发展", none, .principle, "政府主导、社会参与、统筹规划、分级负责、安全便捷、智能环保的原则",
    "政府主导、社会参与、统筹规划、分级负责、安全便捷、智能环保的原则", [], none⟩
theorem rule_efc1c5e5ae5d_4 (e : Evidence) :
    review check_efc1c5e5ae5d_4 e = .unmet ↔ gap check_efc1c5e5ae5d_4 e :=
  gap_iff check_efc1c5e5ae5d_4 e
example : tests check_efc1c5e5ae5d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第二条（节选）　凡在太行古堡群保护区域内从事生产生活、保护管理、开发建设、展示利用等活动，应当遵守本条例。
遵守执行核对
-/
def check_ac4325271650_2 : Rule := ⟨"凡在太行古堡群保护区域内从事生产生活、保护管理、开发建设、展示利用等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ac4325271650_2 (e : Evidence) :
    review check_ac4325271650_2 e = .unmet ↔ gap check_ac4325271650_2 e :=
  gap_iff check_ac4325271650_2 e
example : tests check_ac4325271650_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第三条（节选）　电梯安全管理工作应当坚持安全第一、预防为主、权责明确、便民高效、综合治理的原则。
原则适用核对
-/
def check_902c95b2f951_3 : Rule := ⟨"电梯安全管理工作", none, .principle, "安全第一、预防为主、权责明确、便民高效、综合治理的原则",
    "安全第一、预防为主、权责明确、便民高效、综合治理的原则", [], none⟩
theorem rule_902c95b2f951_3 (e : Evidence) :
    review check_902c95b2f951_3 e = .unmet ↔ gap check_902c95b2f951_3 e :=
  gap_iff check_902c95b2f951_3 e
example : tests check_902c95b2f951_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
