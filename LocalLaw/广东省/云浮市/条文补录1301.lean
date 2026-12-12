import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_2a8025cadf57_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_2a8025cadf57_4 (e : Evidence) :
    review check_2a8025cadf57_4 e = .conflict ↔ conflictFacts check_2a8025cadf57_4 e :=
  conflict_iff check_2a8025cadf57_4 e
example : tests check_2a8025cadf57_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第十六条（节选）　幼儿园、中小学校周边不得设立流动商贩临时疏导点。
直接禁止行为
-/
def check_00aef399f7f7_16 : Rule := ⟨.direct, "幼儿园、中小学校周边", "", "设立流动商贩临时疏导点"⟩
theorem rule_00aef399f7f7_16 (e : Evidence) :
    review check_00aef399f7f7_16 e = .conflict ↔ conflictFacts check_00aef399f7f7_16 e :=
  conflict_iff check_00aef399f7f7_16 e
example : tests check_00aef399f7f7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十三条（节选）　经规划确定的排水与污水处理、污泥处理处置、再生水利用等设施的建设用地，不得擅自改变用途。
擅自行为限制
-/
def check_a17d194bf51c_13 : Rule := ⟨.unilateral, "经规划确定的排水与污水处理、污泥处理处置、再生水利用等设施的建设用地，", "擅自", "改变用途"⟩
theorem rule_a17d194bf51c_13 (e : Evidence) :
    review check_a17d194bf51c_13 e = .conflict ↔ conflictFacts check_a17d194bf51c_13 e :=
  conflict_iff check_a17d194bf51c_13 e
example : tests check_a17d194bf51c_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第二十七条（节选）　在实行雨水、污水分流的区域，排水单位和个人不得将污水排入雨水管网。
直接禁止行为
-/
def check_a17d194bf51c_27 : Rule := ⟨.direct, "在实行雨水、污水分流的区域，排水单位和个人", "", "将污水排入雨水管网"⟩
theorem rule_a17d194bf51c_27 (e : Evidence) :
    review check_a17d194bf51c_27 e = .conflict ↔ conflictFacts check_a17d194bf51c_27 e :=
  conflict_iff check_a17d194bf51c_27 e
example : tests check_a17d194bf51c_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十五条（节选）　不得违规建造坟墓。
直接禁止行为
-/
def check_d797307f3cdf_15 : Rule := ⟨.direct, "", "", "违规建造坟墓"⟩
theorem rule_d797307f3cdf_15 (e : Evidence) :
    review check_d797307f3cdf_15 e = .conflict ↔ conflictFacts check_d797307f3cdf_15 e :=
  conflict_iff check_d797307f3cdf_15 e
example : tests check_d797307f3cdf_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十九条（节选）　暴雨天气警报和预警信号由县级以上气象主管机构所属的气象台站按照职责统一向社会发布，其他任何组织和个人不得向社会发布。
直接禁止行为
-/
def check_a3bfdf7b4694_19 : Rule := ⟨.direct, "暴雨天气警报和预警信号由县级以上气象主管机构所属的气象台站按照职责统一向社会发布，其他任何组织和个人", "", "向社会发布"⟩
theorem rule_a3bfdf7b4694_19 (e : Evidence) :
    review check_a3bfdf7b4694_19 e = .conflict ↔ conflictFacts check_a3bfdf7b4694_19 e :=
  conflict_iff check_a3bfdf7b4694_19 e
example : tests check_a3bfdf7b4694_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二十一条（节选）　禁止占用永久基本农田。
直接禁止行为
-/
def check_598401ebae92_21 : Rule := ⟨.direct, "", "", "占用永久基本农田"⟩
theorem rule_598401ebae92_21 (e : Evidence) :
    review check_598401ebae92_21 e = .conflict ↔ conflictFacts check_598401ebae92_21 e :=
  conflict_iff check_598401ebae92_21 e
example : tests check_598401ebae92_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二十三条（节选）　禁止在地质灾害危险区内进行削坡、工程建设以及从事其他可能引发地质灾害的活动。
直接禁止行为
-/
def check_598401ebae92_23 : Rule := ⟨.direct, "", "", "在地质灾害危险区内进行削坡、工程建设以及从事其他可能引发地质灾害的活动"⟩
theorem rule_598401ebae92_23 (e : Evidence) :
    review check_598401ebae92_23 e = .conflict ↔ conflictFacts check_598401ebae92_23 e :=
  conflict_iff check_598401ebae92_23 e
example : tests check_598401ebae92_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十一条（节选）　禁止将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾投放。
直接禁止行为
-/
def check_00da94801d25_11 : Rule := ⟨.direct, "", "", "将危险废物、医疗废物、工业固体废物、建筑垃圾、农业固体废物等混入生活垃圾投放"⟩
theorem rule_00da94801d25_11 (e : Evidence) :
    review check_00da94801d25_11 e = .conflict ↔ conflictFacts check_00da94801d25_11 e :=
  conflict_iff check_00da94801d25_11 e
example : tests check_00da94801d25_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十三条（节选）　畜禽禁养区内禁止建设畜禽养殖场。
直接禁止行为
-/
def check_212ff0d5ddb7_13 : Rule := ⟨.direct, "畜禽禁养区内", "", "建设畜禽养殖场"⟩
theorem rule_212ff0d5ddb7_13 (e : Evidence) :
    review check_212ff0d5ddb7_13 e = .conflict ↔ conflictFacts check_212ff0d5ddb7_13 e :=
  conflict_iff check_212ff0d5ddb7_13 e
example : tests check_212ff0d5ddb7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第二十三条（节选）　不得擅自倾倒、堆放、丢弃、遗撒石材废物。
擅自行为限制
-/
def check_4f588c050059_23 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放、丢弃、遗撒石材废物"⟩
theorem rule_4f588c050059_23 (e : Evidence) :
    review check_4f588c050059_23 e = .conflict ↔ conflictFacts check_4f588c050059_23 e :=
  conflict_iff check_4f588c050059_23 e
example : tests check_4f588c050059_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第二十三条（节选）　禁止采购或者使用不符合食品安全标准的郁南无核黄皮鲜果等作为郁南无核黄皮加工产品的原料。
直接禁止行为
-/
def check_1f38f23d24cc_23 : Rule := ⟨.direct, "", "", "采购或者使用不符合食品安全标准的郁南无核黄皮鲜果等作为郁南无核黄皮加工产品的原料"⟩
theorem rule_1f38f23d24cc_23 (e : Evidence) :
    review check_1f38f23d24cc_23 e = .conflict ↔ conflictFacts check_1f38f23d24cc_23 e :=
  conflict_iff check_1f38f23d24cc_23 e
example : tests check_1f38f23d24cc_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
