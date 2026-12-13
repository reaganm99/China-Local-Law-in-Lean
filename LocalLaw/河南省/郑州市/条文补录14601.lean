import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第十八条（节选）　市、贾鲁河流域县级司法机关应当与毗邻的同级司法机关协同，建立健全贾鲁河保护工作司法协作机制，共同预防和惩治破坏流域防洪安全、生态安全、工程安全和供水安全等各类违法犯罪活动。
适用语境与履行义务
-/
def check_630ed554cab9_18 : Rule :=
  ⟨"市、贾鲁河流域县级司法机关", "市、贾鲁河流域县级司法机关", "", "与毗邻的同级司法机关协同，建立健全贾鲁河保护工作司法协作机制，共同预防和惩治破坏流域防洪安全、生态安全、工程安全和供水安全等各类违法犯罪活动", .duty⟩
theorem rule_630ed554cab9_18 (e : Evidence) :
    review check_630ed554cab9_18 e = outcome check_630ed554cab9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_630ed554cab9_18.context = .yes ∧ e.party check_630ed554cab9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_630ed554cab9_18.action = .yes ∧ qualification check_630ed554cab9_18 e = .yes :=
  review_iff check_630ed554cab9_18 e
example : tests check_630ed554cab9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十二条（节选）　国家机关、人民团体、国有企事业单位应当加入预防职务犯罪信息网络，共同搞好预防职务犯罪信息网络建设。
适用语境与履行义务
-/
def check_16219c7d61df_22 : Rule :=
  ⟨"国家机关、人民团体、国有企事业单位", "国家机关、人民团体、国有企事业单位", "", "加入预防职务犯罪信息网络，共同搞好预防职务犯罪信息网络建设", .duty⟩
theorem rule_16219c7d61df_22 (e : Evidence) :
    review check_16219c7d61df_22 e = outcome check_16219c7d61df_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_16219c7d61df_22.context = .yes ∧ e.party check_16219c7d61df_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16219c7d61df_22.action = .yes ∧ qualification check_16219c7d61df_22 e = .yes :=
  review_iff check_16219c7d61df_22 e
example : tests check_16219c7d61df_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
