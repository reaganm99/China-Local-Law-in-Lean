import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十四条（节选）　停车矛盾突出的住宅区，其周边道路具备夜间时段停车条件的，公安机关交通管理部门可以设置夜间时段路内停车泊位，并明示停车时限。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36941edfa4e5_14 : Rule :=
  ⟨"停车矛盾突出的住宅区，其周边道路具备夜间时段停车条件的", "公安机关交通管理部门", "", "设置夜间时段路内停车泊位，并明示停车时限", .choice⟩
theorem rule_36941edfa4e5_14 (e : Evidence) :
    review check_36941edfa4e5_14 e = outcome check_36941edfa4e5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_36941edfa4e5_14.context = .yes ∧ e.party check_36941edfa4e5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36941edfa4e5_14.action = .yes ∧ qualification check_36941edfa4e5_14 e = .yes :=
  review_iff check_36941edfa4e5_14 e
example : tests check_36941edfa4e5_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十八条（节选）　市、县（区）工业和信息化部门应当会同相关部门向社会公布燃煤质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f8457095d3f_18 : Rule :=
  ⟨"市、县（区）工业和信息化部门", "市、县（区）工业和信息化部门", "", "会同相关部门向社会公布燃煤质量标准", .duty⟩
theorem rule_6f8457095d3f_18 (e : Evidence) :
    review check_6f8457095d3f_18 e = outcome check_6f8457095d3f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f8457095d3f_18.context = .yes ∧ e.party check_6f8457095d3f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f8457095d3f_18.action = .yes ∧ qualification check_6f8457095d3f_18 e = .yes :=
  review_iff check_6f8457095d3f_18 e
example : tests check_6f8457095d3f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十三条（节选）　市、县（区）市场监管主管部门应当以食品、药品安全为重点，完善产品质量信用信息，依法打击制假售假、违法广告、虚假宣传、价格欺诈、价格垄断等行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_409d5a319aa2_13 : Rule :=
  ⟨"市、县（区）市场监管主管部门", "市、县（区）市场监管主管部门", "", "以食品、药品安全为重点，完善产品质量信用信息，依法打击制假售假、违法广告、虚假宣传、价格欺诈、价格垄断等行为", .duty⟩
theorem rule_409d5a319aa2_13 (e : Evidence) :
    review check_409d5a319aa2_13 e = outcome check_409d5a319aa2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_409d5a319aa2_13.context = .yes ∧ e.party check_409d5a319aa2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_409d5a319aa2_13.action = .yes ∧ qualification check_409d5a319aa2_13 e = .yes :=
  review_iff check_409d5a319aa2_13 e
example : tests check_409d5a319aa2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
