import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第二十八条（节选）　在用重型汽车、非道路移动机械等未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施。
条件履责分支核对
-/
def check_1b642e31db52_28 : Rule := ⟨"在用重型汽车、非道路移动机械等未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的排放控制系统，或者采取其他有效措施"⟩
theorem rule_1b642e31db52_28 (e : Evidence) :
    favorable (review check_1b642e31db52_28 e) ↔ supported check_1b642e31db52_28 e :=
  review_iff check_1b642e31db52_28 e
example : tests check_1b642e31db52_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十二条（节选）　建设工程总用地面积在五万平方米及以上的，应当先编制雨水控制与利用规划，再进行雨水控制与利用工程设计；
条件履责分支核对
-/
def check_815670e9a2aa_32 : Rule := ⟨"建设工程总用地面积在五万平方米及以上的", .caseFact, "", .duty, "先编制雨水控制与利用规划，再进行雨水控制与利用工程设计"⟩
theorem rule_815670e9a2aa_32 (e : Evidence) :
    favorable (review check_815670e9a2aa_32 e) ↔ supported check_815670e9a2aa_32 e :=
  review_iff check_815670e9a2aa_32 e
example : tests check_815670e9a2aa_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
