import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规以及常务委员会通过的地方性法规解释，应当按照相关规定备案。
明示办理依据核对
-/
def check_bfd4409ecff7_69 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规以及常务委员会通过的地方性法规解释，应当", false, "按照相关规定", "备案", .rules, false⟩
theorem rule_bfd4409ecff7_69 (e : Evidence) :
    review check_bfd4409ecff7_69 e = .met ↔ observed check_bfd4409ecff7_69 e :=
  met_iff check_bfd4409ecff7_69 e
example : tests check_bfd4409ecff7_69 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十三条（节选）　区、县（市）综合档案馆、专业档案馆和企业事业单位档案馆及其他档案机构，应当按照规定向档案行政管理部门报送档案统计报表。
明示办理依据核对
-/
def check_0dff670eab84_13 : Rule :=
  ⟨"区、县（市）综合档案馆、专业档案馆和企业事业单位档案馆及其他档案机构，应当", false, "按照规定", "向档案行政管理部门报送档案统计报表", .rules, false⟩
theorem rule_0dff670eab84_13 (e : Evidence) :
    review check_0dff670eab84_13 e = .met ↔ observed check_0dff670eab84_13 e :=
  met_iff check_0dff670eab84_13 e
example : tests check_0dff670eab84_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第八条（节选）　河道整治规划需经上级主管部门批准的，还应当按照规定报上级主管部门批准。
明示办理依据核对
-/
def check_1011717703fe_8 : Rule :=
  ⟨"河道整治规划需经上级主管部门批准的，还应当", false, "按照规定", "报上级主管部门批准", .rules, false⟩
theorem rule_1011717703fe_8 (e : Evidence) :
    review check_1011717703fe_8 e = .met ↔ observed check_1011717703fe_8 e :=
  met_iff check_1011717703fe_8 e
example : tests check_1011717703fe_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
