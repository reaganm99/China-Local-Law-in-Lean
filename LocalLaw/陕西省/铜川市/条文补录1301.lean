import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第六十六条（节选）　没有法律、行政法规、地方性法规的依据，市人民政府规章不得设定减损公民、法人和其他组织权利或者增加其义务的规范。
直接禁止行为
-/
def check_75f8636c416e_66 : Rule := ⟨.direct, "没有法律、行政法规、地方性法规的依据，市人民政府规章", "", "设定减损公民、法人和其他组织权利或者增加其义务的规范"⟩
theorem rule_75f8636c416e_66 (e : Evidence) :
    review check_75f8636c416e_66 e = .conflict ↔ conflictFacts check_75f8636c416e_66 e :=
  conflict_iff check_75f8636c416e_66 e
example : tests check_75f8636c416e_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第六十七条（节选）　市人民政府规章不得设定行政强制措施和行政许可。
直接禁止行为
-/
def check_75f8636c416e_67 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政强制措施和行政许可"⟩
theorem rule_75f8636c416e_67 (e : Evidence) :
    review check_75f8636c416e_67 e = .conflict ↔ conflictFacts check_75f8636c416e_67 e :=
  conflict_iff check_75f8636c416e_67 e
example : tests check_75f8636c416e_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第十八条（节选）　禁止在易发生山体滑坡、崩岸、泥石流等地质灾害的河段和水库周边地带从事开山采石、采矿、开荒等危及山体稳定的活动。
直接禁止行为
-/
def check_a8855950f0cf_18 : Rule := ⟨.direct, "", "", "在易发生山体滑坡、崩岸、泥石流等地质灾害的河段和水库周边地带从事开山采石、采矿、开荒等危及山体稳定的活动"⟩
theorem rule_a8855950f0cf_18 (e : Evidence) :
    review check_a8855950f0cf_18 e = .conflict ↔ conflictFacts check_a8855950f0cf_18 e :=
  conflict_iff check_a8855950f0cf_18 e
example : tests check_a8855950f0cf_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第二十一条（节选）　禁止在禁采区和禁采期从事河道采砂活动。
直接禁止行为
-/
def check_a8855950f0cf_21 : Rule := ⟨.direct, "", "", "在禁采区和禁采期从事河道采砂活动"⟩
theorem rule_a8855950f0cf_21 (e : Evidence) :
    review check_a8855950f0cf_21 e = .conflict ↔ conflictFacts check_a8855950f0cf_21 e :=
  conflict_iff check_a8855950f0cf_21 e
example : tests check_a8855950f0cf_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第三十条（节选）　禁止侵占、损毁、盗伐河道护堤护岸林。
直接禁止行为
-/
def check_a8855950f0cf_30 : Rule := ⟨.direct, "", "", "侵占、损毁、盗伐河道护堤护岸林"⟩
theorem rule_a8855950f0cf_30 (e : Evidence) :
    review check_a8855950f0cf_30 e = .conflict ↔ conflictFacts check_a8855950f0cf_30 e :=
  conflict_iff check_a8855950f0cf_30 e
example : tests check_a8855950f0cf_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十五条（节选）　相关规划中确定的生活垃圾收集、转运、处理场所用地，任何单位和个人不得擅自占用或者改变其用途。
擅自行为限制
-/
def check_b3e9e3a88205_15 : Rule := ⟨.unilateral, "相关规划中确定的生活垃圾收集、转运、处理场所用地，任何单位和个人", "擅自", "占用或者改变其用途"⟩
theorem rule_b3e9e3a88205_15 (e : Evidence) :
    review check_b3e9e3a88205_15 e = .conflict ↔ conflictFacts check_b3e9e3a88205_15 e :=
  conflict_iff check_b3e9e3a88205_15 e
example : tests check_b3e9e3a88205_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十五条（节选）　禁止向生活垃圾中投放工业固体废物、农业固体废物、危险废物等。
直接禁止行为
-/
def check_b3e9e3a88205_35 : Rule := ⟨.direct, "", "", "向生活垃圾中投放工业固体废物、农业固体废物、危险废物等"⟩
theorem rule_b3e9e3a88205_35 (e : Evidence) :
    review check_b3e9e3a88205_35 e = .conflict ↔ conflictFacts check_b3e9e3a88205_35 e :=
  conflict_iff check_b3e9e3a88205_35 e
example : tests check_b3e9e3a88205_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十六条（节选）　禁止将已经分类的生活垃圾混合收集、混合运输、混合处理。
直接禁止行为
-/
def check_b3e9e3a88205_36 : Rule := ⟨.direct, "", "", "将已经分类的生活垃圾混合收集、混合运输、混合处理"⟩
theorem rule_b3e9e3a88205_36 (e : Evidence) :
    review check_b3e9e3a88205_36 e = .conflict ↔ conflictFacts check_b3e9e3a88205_36 e :=
  conflict_iff check_b3e9e3a88205_36 e
example : tests check_b3e9e3a88205_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十二条（节选）　在魏长城建设控制地带内进行工程建设，不得破坏魏长城历史风貌；
直接禁止行为
-/
def check_81a53972a5c9_12 : Rule := ⟨.direct, "在魏长城建设控制地带内进行工程建设，", "", "破坏魏长城历史风貌"⟩
theorem rule_81a53972a5c9_12 (e : Evidence) :
    review check_81a53972a5c9_12 e = .conflict ↔ conflictFacts check_81a53972a5c9_12 e :=
  conflict_iff check_81a53972a5c9_12 e
example : tests check_81a53972a5c9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
