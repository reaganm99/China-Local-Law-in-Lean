import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十八条（节选）　禁止擅自设置招牌。
擅自行为限制
-/
def check_1d3a7abe210d_28 : Rule := ⟨.unilateral, "", "擅自", "设置招牌"⟩
theorem rule_1d3a7abe210d_28 (e : Evidence) :
    review check_1d3a7abe210d_28 e = .conflict ↔ conflictFacts check_1d3a7abe210d_28 e :=
  conflict_iff check_1d3a7abe210d_28 e
example : tests check_1d3a7abe210d_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十六条（节选）　禁止在广播电台、电视台、互联网、报刊播放、刊登烟草广告。
直接禁止行为
-/
def check_ccabcc784b16_16 : Rule := ⟨.direct, "", "", "在广播电台、电视台、互联网、报刊播放、刊登烟草广告"⟩
theorem rule_ccabcc784b16_16 (e : Evidence) :
    review check_ccabcc784b16_16 e = .conflict ↔ conflictFacts check_ccabcc784b16_16 e :=
  conflict_iff check_ccabcc784b16_16 e
example : tests check_ccabcc784b16_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十三条（节选）　严禁申请人利用隐瞒事实、欺骗等不正当手段非法取得烟草专卖零售许可证。
直接禁止行为
-/
def check_ccabcc784b16_23 : Rule := ⟨.direct, "", "", "申请人利用隐瞒事实、欺骗等不正当手段非法取得烟草专卖零售许可证"⟩
theorem rule_ccabcc784b16_23 (e : Evidence) :
    review check_ccabcc784b16_23 e = .conflict ↔ conflictFacts check_ccabcc784b16_23 e :=
  conflict_iff check_ccabcc784b16_23 e
example : tests check_ccabcc784b16_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十八条（节选）　禁止在地表水饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；
直接禁止行为
-/
def check_316db6803b46_18 : Rule := ⟨.direct, "", "", "在地表水饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_316db6803b46_18 (e : Evidence) :
    review check_316db6803b46_18 e = .conflict ↔ conflictFacts check_316db6803b46_18 e :=
  conflict_iff check_316db6803b46_18 e
example : tests check_316db6803b46_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第二十一条（节选）　禁止在地下水饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；
直接禁止行为
-/
def check_316db6803b46_21 : Rule := ⟨.direct, "", "", "在地下水饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_316db6803b46_21 (e : Evidence) :
    review check_316db6803b46_21 e = .conflict ↔ conflictFacts check_316db6803b46_21 e :=
  conflict_iff check_316db6803b46_21 e
example : tests check_316db6803b46_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
