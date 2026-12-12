import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第三条（节选）　公民、法人和其他组织不得擅自设置、移动、涂改或者损毁界标。
擅自行为限制
-/
def check_44e3c0022ed4_3 : Rule := ⟨.unilateral, "公民、法人和其他组织", "擅自", "设置、移动、涂改或者损毁界标"⟩
theorem rule_44e3c0022ed4_3 (e : Evidence) :
    review check_44e3c0022ed4_3 e = .conflict ↔ conflictFacts check_44e3c0022ed4_3 e :=
  conflict_iff check_44e3c0022ed4_3 e
example : tests check_44e3c0022ed4_3 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第十七条（节选）　禁止在南湖核心区域游泳、垂钓。
直接禁止行为
-/
def check_44e3c0022ed4_17 : Rule := ⟨.direct, "", "", "在南湖核心区域游泳、垂钓"⟩
theorem rule_44e3c0022ed4_17 (e : Evidence) :
    review check_44e3c0022ed4_17 e = .conflict ↔ conflictFacts check_44e3c0022ed4_17 e :=
  conflict_iff check_44e3c0022ed4_17 e
example : tests check_44e3c0022ed4_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第五条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟的餐饮服务项目。
直接禁止行为
-/
def check_b6c7f9a13011_5 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟的餐饮服务项目"⟩
theorem rule_b6c7f9a13011_5 (e : Evidence) :
    review check_b6c7f9a13011_5 e = .conflict ↔ conflictFacts check_b6c7f9a13011_5 e :=
  conflict_iff check_b6c7f9a13011_5 e
example : tests check_b6c7f9a13011_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
