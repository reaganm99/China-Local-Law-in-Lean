import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十条（节选）　在保修期内，不得暂停供热。
直接禁止行为
-/
def check_61d3247671f5_20 : Rule := ⟨.direct, "在保修期内，", "", "暂停供热"⟩
theorem rule_61d3247671f5_20 (e : Evidence) :
    review check_61d3247671f5_20 e = .conflict ↔ conflictFacts check_61d3247671f5_20 e :=
  conflict_iff check_61d3247671f5_20 e
example : tests check_61d3247671f5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第十三条（节选）　禁止在建（构）筑物外墙、桥梁、路面、线杆等市政公共设施以及树木、楼道等处涂写、刻画广告。
直接禁止行为
-/
def check_7f7d1a29a307_13 : Rule := ⟨.direct, "", "", "在建（构）筑物外墙、桥梁、路面、线杆等市政公共设施以及树木、楼道等处涂写、刻画广告"⟩
theorem rule_7f7d1a29a307_13 (e : Evidence) :
    review check_7f7d1a29a307_13 e = .conflict ↔ conflictFacts check_7f7d1a29a307_13 e :=
  conflict_iff check_7f7d1a29a307_13 e
example : tests check_7f7d1a29a307_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十五条（节选）　其他任何组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_5f9258328499_25 : Rule := ⟨.direct, "其他任何组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_5f9258328499_25 (e : Evidence) :
    review check_5f9258328499_25 e = .conflict ↔ conflictFacts check_5f9258328499_25 e :=
  conflict_iff check_5f9258328499_25 e
example : tests check_5f9258328499_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第九条（节选）　生活垃圾处理费专项用于生活垃圾减量、分类、收运和处理，严禁挪作他用。
直接禁止行为
-/
def check_56f412c2b1ac_9 : Rule := ⟨.direct, "生活垃圾处理费专项用于生活垃圾减量、分类、收运和处理，", "", "挪作他用"⟩
theorem rule_56f412c2b1ac_9 (e : Evidence) :
    review check_56f412c2b1ac_9 e = .conflict ↔ conflictFacts check_56f412c2b1ac_9 e :=
  conflict_iff check_56f412c2b1ac_9 e
example : tests check_56f412c2b1ac_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
