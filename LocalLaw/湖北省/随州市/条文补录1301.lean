import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十二条（节选）　物业服务人不得擅自提高物业收费标准。
擅自行为限制
-/
def check_9f9e3262f5df_32 : Rule := ⟨.unilateral, "物业服务人", "擅自", "提高物业收费标准"⟩
theorem rule_9f9e3262f5df_32 (e : Evidence) :
    review check_9f9e3262f5df_32 e = .conflict ↔ conflictFacts check_9f9e3262f5df_32 e :=
  conflict_iff check_9f9e3262f5df_32 e
example : tests check_9f9e3262f5df_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第十五条（节选）　禁止擅自改变、破坏用于饮用水水源保护的地理界标、警示标志、隔离设施和视频监控。
擅自行为限制
-/
def check_2700e951775a_15 : Rule := ⟨.unilateral, "", "擅自", "改变、破坏用于饮用水水源保护的地理界标、警示标志、隔离设施和视频监控"⟩
theorem rule_2700e951775a_15 (e : Evidence) :
    review check_2700e951775a_15 e = .conflict ↔ conflictFacts check_2700e951775a_15 e :=
  conflict_iff check_2700e951775a_15 e
example : tests check_2700e951775a_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十三条（节选）　禁止在行洪河道内种植阻碍行洪的林木和高秆作物；
直接禁止行为
-/
def check_df40b98d88bb_13 : Rule := ⟨.direct, "", "", "在行洪河道内种植阻碍行洪的林木和高秆作物"⟩
theorem rule_df40b98d88bb_13 (e : Evidence) :
    review check_df40b98d88bb_13 e = .conflict ↔ conflictFacts check_df40b98d88bb_13 e :=
  conflict_iff check_df40b98d88bb_13 e
example : tests check_df40b98d88bb_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十七条（节选）　禁止在禁渔区、禁渔期进行捕捞；
直接禁止行为
-/
def check_df40b98d88bb_37 : Rule := ⟨.direct, "", "", "在禁渔区、禁渔期进行捕捞"⟩
theorem rule_df40b98d88bb_37 (e : Evidence) :
    review check_df40b98d88bb_37 e = .conflict ↔ conflictFacts check_df40b98d88bb_37 e :=
  conflict_iff check_df40b98d88bb_37 e
example : tests check_df40b98d88bb_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
