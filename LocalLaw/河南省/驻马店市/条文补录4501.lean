import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第六条（节选）　市、县城市管理综合执法部门应当会同自然资源和规划主管部门、住房城乡建设部门，根据国土空间总体规划，编制本地区的市容环境卫生专项规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_6e0584873b33_6 : Rule := ⟨"市、县城市管理综合执法部门应当会同自然资源和规划主管部门、住房城乡建设部门，根据国土空间总体规划，编制本地区的市容环境卫生专项规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_6e0584873b33_6 (e : Evidence) : review check_6e0584873b33_6 e = .met ↔ inOrder check_6e0584873b33_6 e :=
  ordered_iff check_6e0584873b33_6 e
example : tests check_6e0584873b33_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第八条（节选）　因城市规划调整、自然环境改变或者取水发生变化，需要调整饮用水水源保护区范围的，由市人民政府或者饮用水水源所在地县级人民政府提出方案，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_21aab0de83b8_8 : Rule := ⟨"因城市规划调整、自然环境改变或者取水发生变化，需要调整饮用水水源保护区范围的，由市人民政府或者饮用水水源所在地县级人民政府提出方案，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_21aab0de83b8_8 (e : Evidence) : review check_21aab0de83b8_8 e = .met ↔ inOrder check_21aab0de83b8_8 e :=
  ordered_iff check_21aab0de83b8_8 e
example : tests check_21aab0de83b8_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
