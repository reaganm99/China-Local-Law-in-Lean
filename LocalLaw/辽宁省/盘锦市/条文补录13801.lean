import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二十六条（节选）　殡仪馆火化遗体前，应当查验逝者的死亡证明、身份证或者户口本、丧事承办人的有效身份证件，与丧事承办人共同对遗体进行查验确认。
适用语境与履行义务
-/
def check_dad7e0fe9aa0_26 : Rule :=
  ⟨"殡仪馆火化遗体前", "殡仪馆火化遗体前", "", "查验逝者的死亡证明、身份证或者户口本、丧事承办人的有效身份证件，与丧事承办人共同对遗体进行查验确认", .duty⟩
theorem rule_dad7e0fe9aa0_26 (e : Evidence) :
    review check_dad7e0fe9aa0_26 e = outcome check_dad7e0fe9aa0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_dad7e0fe9aa0_26.context = .yes ∧ e.party check_dad7e0fe9aa0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dad7e0fe9aa0_26.action = .yes ∧ qualification check_dad7e0fe9aa0_26 e = .yes :=
  review_iff check_dad7e0fe9aa0_26 e
example : tests check_dad7e0fe9aa0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第二十条（节选）　对封闭管理区内现有的油田生产生活设施、通讯线路、渔业养殖池塘和海域滩涂范围内居住人员及生产生活设施等，市、县（区）人民政府应当制定退出机制。
适用语境与履行义务
-/
def check_5cacc39e9402_20 : Rule :=
  ⟨"对封闭管理区内现有的油田生产生活设施、通讯线路、渔业养殖池塘和海域滩涂范围内居住人员及生产生活设施等", "市、县（区）人民政府", "", "制定退出机制", .duty⟩
theorem rule_5cacc39e9402_20 (e : Evidence) :
    review check_5cacc39e9402_20 e = outcome check_5cacc39e9402_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cacc39e9402_20.context = .yes ∧ e.party check_5cacc39e9402_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cacc39e9402_20.action = .yes ∧ qualification check_5cacc39e9402_20 e = .yes :=
  review_iff check_5cacc39e9402_20 e
example : tests check_5cacc39e9402_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第六条（节选）　环境卫生规划应当纳入国土空间规划，明确生活垃圾分类处置体系，确定设施总体布局，统筹生活垃圾处置。
适用语境与履行义务
-/
def check_89320eefb500_6 : Rule :=
  ⟨"环境卫生规划", "环境卫生规划", "", "纳入国土空间规划，明确生活垃圾分类处置体系，确定设施总体布局，统筹生活垃圾处置", .duty⟩
theorem rule_89320eefb500_6 (e : Evidence) :
    review check_89320eefb500_6 e = outcome check_89320eefb500_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_89320eefb500_6.context = .yes ∧ e.party check_89320eefb500_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89320eefb500_6.action = .yes ∧ qualification check_89320eefb500_6 e = .yes :=
  review_iff check_89320eefb500_6 e
example : tests check_89320eefb500_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
