import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十五条（节选）　三苏遗址遗迹保护区域内不得规划集贸市场、废品收购等影响遗址遗迹风貌的生产经营场所和产生噪声、粉尘、废水、废渣、有毒有害气体等污染环境物质的生产经营场所。
直接禁止行为
-/
def check_75ab04cb9e41_15 : Rule := ⟨.direct, "三苏遗址遗迹保护区域内", "", "规划集贸市场、废品收购等影响遗址遗迹风貌的生产经营场所和产生噪声、粉尘、废水、废渣、有毒有害气体等污染环境物质的生产经营场所"⟩
theorem rule_75ab04cb9e41_15 (e : Evidence) :
    review check_75ab04cb9e41_15 e = .conflict ↔ conflictFacts check_75ab04cb9e41_15 e :=
  conflict_iff check_75ab04cb9e41_15 e
example : tests check_75ab04cb9e41_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十四条（节选）　依法划定的城市绿线、城市蓝线、城市紫线内，不得擅自增加营利性的商业设施。
擅自行为限制
-/
def check_adfa622165bf_44 : Rule := ⟨.unilateral, "依法划定的城市绿线、城市蓝线、城市紫线内，", "擅自", "增加营利性的商业设施"⟩
theorem rule_adfa622165bf_44 (e : Evidence) :
    review check_adfa622165bf_44 e = .conflict ↔ conflictFacts check_adfa622165bf_44 e :=
  conflict_iff check_adfa622165bf_44 e
example : tests check_adfa622165bf_44 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十三条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府依法划定的其他区域和规定的时段露天焚烧秸秆、落叶、杂草等产生烟尘污染的物质。
直接禁止行为
-/
def check_5ab7482024a3_33 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府依法划定的其他区域和规定的时段露天焚烧秸秆、落叶、杂草等产生烟尘污染的物质"⟩
theorem rule_5ab7482024a3_33 (e : Evidence) :
    review check_5ab7482024a3_33 e = .conflict ↔ conflictFacts check_5ab7482024a3_33 e :=
  conflict_iff check_5ab7482024a3_33 e
example : tests check_5ab7482024a3_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第九条（节选）　物业使用人在物业管理活动中的权利义务及费用承担、支付方式由业主和物业使用人约定，但不得违反法律、法规和管理规约的有关规定。
直接禁止行为
-/
def check_f8d46ccd85fa_9 : Rule := ⟨.direct, "物业使用人在物业管理活动中的权利义务及费用承担、支付方式由业主和物业使用人约定，但", "", "违反法律、法规和管理规约的有关规定"⟩
theorem rule_f8d46ccd85fa_9 (e : Evidence) :
    review check_f8d46ccd85fa_9 e = .conflict ↔ conflictFacts check_f8d46ccd85fa_9 e :=
  conflict_iff check_f8d46ccd85fa_9 e
example : tests check_f8d46ccd85fa_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三十八条（节选）　业主大会、业主委员会不得支解、分割物业服务区域分别招投标。
直接禁止行为
-/
def check_f8d46ccd85fa_38 : Rule := ⟨.direct, "业主大会、业主委员会", "", "支解、分割物业服务区域分别招投标"⟩
theorem rule_f8d46ccd85fa_38 (e : Evidence) :
    review check_f8d46ccd85fa_38 e = .conflict ↔ conflictFacts check_f8d46ccd85fa_38 e :=
  conflict_iff check_f8d46ccd85fa_38 e
example : tests check_f8d46ccd85fa_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十八条（节选）　禁止在集中式饮用水水源保护区内种植杨树、桉树等轮伐期短的速生树种和容易影响水生态环境的经济林木。
直接禁止行为
-/
def check_004236776583_18 : Rule := ⟨.direct, "", "", "在集中式饮用水水源保护区内种植杨树、桉树等轮伐期短的速生树种和容易影响水生态环境的经济林木"⟩
theorem rule_004236776583_18 (e : Evidence) :
    review check_004236776583_18 e = .conflict ↔ conflictFacts check_004236776583_18 e :=
  conflict_iff check_004236776583_18 e
example : tests check_004236776583_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二十八条（节选）　地下水型集中式饮用水水源保护区内不得铺设输送污水、油类、有毒有害物品的管道。
直接禁止行为
-/
def check_004236776583_28 : Rule := ⟨.direct, "地下水型集中式饮用水水源保护区内", "", "铺设输送污水、油类、有毒有害物品的管道"⟩
theorem rule_004236776583_28 (e : Evidence) :
    review check_004236776583_28 e = .conflict ↔ conflictFacts check_004236776583_28 e :=
  conflict_iff check_004236776583_28 e
example : tests check_004236776583_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十九条（节选）　禁止在黑龙滩水库消落区内从事农作物种植或者畜禽、水产养殖。
直接禁止行为
-/
def check_1b8df62c3d2f_19 : Rule := ⟨.direct, "", "", "在黑龙滩水库消落区内从事农作物种植或者畜禽、水产养殖"⟩
theorem rule_1b8df62c3d2f_19 (e : Evidence) :
    review check_1b8df62c3d2f_19 e = .conflict ↔ conflictFacts check_1b8df62c3d2f_19 e :=
  conflict_iff check_1b8df62c3d2f_19 e
example : tests check_1b8df62c3d2f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
