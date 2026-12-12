import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_90a8829823c6_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_90a8829823c6_4 (e : Evidence) :
    review check_90a8829823c6_4 e = .conflict ↔ conflictFacts check_90a8829823c6_4 e :=
  conflict_iff check_90a8829823c6_4 e
example : tests check_90a8829823c6_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第十七条（节选）　禁止违法占用广场、人行道、绿化带等公共区域停放机动车辆。
直接禁止行为
-/
def check_e48ce5b602c7_17 : Rule := ⟨.direct, "", "", "违法占用广场、人行道、绿化带等公共区域停放机动车辆"⟩
theorem rule_e48ce5b602c7_17 (e : Evidence) :
    review check_e48ce5b602c7_17 e = .conflict ↔ conflictFacts check_e48ce5b602c7_17 e :=
  conflict_iff check_e48ce5b602c7_17 e
example : tests check_e48ce5b602c7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十八条（节选）　严格控制占用耕地、林地，禁止占用永久基本农田。
直接禁止行为
-/
def check_410b59294965_28 : Rule := ⟨.direct, "严格控制占用耕地、林地，", "", "占用永久基本农田"⟩
theorem rule_410b59294965_28 (e : Evidence) :
    review check_410b59294965_28 e = .conflict ↔ conflictFacts check_410b59294965_28 e :=
  conflict_iff check_410b59294965_28 e
example : tests check_410b59294965_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十二条（节选）　禁止乱采、滥挖或者盗猎、盗卖与非物质文化遗产代表性项目密切相关的珍稀矿产、动物、植物等天然原材料。
直接禁止行为
-/
def check_c8746c05a9b6_22 : Rule := ⟨.direct, "", "", "乱采、滥挖或者盗猎、盗卖与非物质文化遗产代表性项目密切相关的珍稀矿产、动物、植物等天然原材料"⟩
theorem rule_c8746c05a9b6_22 (e : Evidence) :
    review check_c8746c05a9b6_22 e = .conflict ↔ conflictFacts check_c8746c05a9b6_22 e :=
  conflict_iff check_c8746c05a9b6_22 e
example : tests check_c8746c05a9b6_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第十九条（节选）　在饮用水源保护区内禁止设置排污口；
直接禁止行为
-/
def check_7cddae4f5473_19 : Rule := ⟨.direct, "在饮用水源保护区内", "", "设置排污口"⟩
theorem rule_7cddae4f5473_19 (e : Evidence) :
    review check_7cddae4f5473_19 e = .conflict ↔ conflictFacts check_7cddae4f5473_19 e :=
  conflict_iff check_7cddae4f5473_19 e
example : tests check_7cddae4f5473_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
