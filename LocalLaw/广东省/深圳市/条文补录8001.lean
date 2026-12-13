import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第六十条（节选）　发生学生人身伤害事故，学校已按照有关法律、法规和规章的规定履行对学生的安全教育、管理和保护职责的，不承担赔偿责任，但法律另有规定的除外。
另有规定例外核对
-/
def check_63f3a9233628_60 : Rule :=
  ⟨"发生学生人身伤害事故，学校已按照有关法律、法规和规章的规定履行对学生的安全教育、管理和保护职责的，不承担赔偿责任，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_63f3a9233628_60 (e : Evidence) :
    review check_63f3a9233628_60 e = branch check_63f3a9233628_60 ↔ matched check_63f3a9233628_60 e :=
  branch_iff check_63f3a9233628_60 e
example : tests check_63f3a9233628_60 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第八条（节选）　价格鉴证工作，由市、区政府批准设立的价格鉴证机构负责，其他机构和个人不得从事价格鉴证工作，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ea2de79a9e9e_8 : Rule :=
  ⟨"价格鉴证工作，由市、区政府批准设立的价格鉴证机构负责，其他机构和个人不得从事价格鉴证工作，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ea2de79a9e9e_8 (e : Evidence) :
    review check_ea2de79a9e9e_8 e = branch check_ea2de79a9e9e_8 ↔ matched check_ea2de79a9e9e_8 e :=
  branch_iff check_ea2de79a9e9e_8 e
example : tests check_ea2de79a9e9e_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十五条（节选）　价格鉴证基准日，一般应当为案件发生日，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ea2de79a9e9e_15 : Rule :=
  ⟨"价格鉴证基准日，一般应当为案件发生日，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ea2de79a9e9e_15 (e : Evidence) :
    review check_ea2de79a9e9e_15 e = branch check_ea2de79a9e9e_15 ↔ matched check_ea2de79a9e9e_15 e :=
  branch_iff check_ea2de79a9e9e_15 e
example : tests check_ea2de79a9e9e_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
