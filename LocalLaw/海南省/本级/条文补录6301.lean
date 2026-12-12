import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十九条（节选）　县级以上人民政府农业农村、市场监督管理部门应当依照各自职责在农产品集中上市期和农产品主要生产或者销售区域，
明示办理依据核对
-/
def check_bd1d39290ad4_19 : Rule :=
  ⟨"县级以上人民政府农业农村、市场监督管理部门应当", false, "依照各自职责", "在农产品集中上市期和农产品主要生产或者销售区域", .division, false⟩
theorem rule_bd1d39290ad4_19 (e : Evidence) :
    review check_bd1d39290ad4_19 e = .met ↔ observed check_bd1d39290ad4_19 e :=
  met_iff check_bd1d39290ad4_19 e
example : tests check_bd1d39290ad4_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三十二条（节选）　华侨可以依照有关规定申报本省各类科技计划项目，
可选办理依据核对
-/
def check_ce186ae79d0c_32 : Rule :=
  ⟨"华侨可以", true, "依照有关规定", "申报本省各类科技计划项目", .rules, false⟩
theorem rule_ce186ae79d0c_32 (e : Evidence) :
    review check_ce186ae79d0c_32 e = .met ↔ observed check_ce186ae79d0c_32 e :=
  met_iff check_ce186ae79d0c_32 e
example : tests check_ce186ae79d0c_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十一条（节选）　中国籍国际航行船舶及进出本省港口的外国籍船舶应当按照有关规定在船舶日志或者其他相关文书中记录船舶能耗数据。
明示办理依据核对
-/
def check_3ea86ae5dc84_11 : Rule :=
  ⟨"中国籍国际航行船舶及进出本省港口的外国籍船舶应当", false, "按照有关规定", "在船舶日志或者其他相关文书中记录船舶能耗数据", .rules, false⟩
theorem rule_3ea86ae5dc84_11 (e : Evidence) :
    review check_3ea86ae5dc84_11 e = .met ↔ observed check_3ea86ae5dc84_11 e :=
  met_iff check_3ea86ae5dc84_11 e
example : tests check_3ea86ae5dc84_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
