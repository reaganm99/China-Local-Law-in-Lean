import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六十六条（节选）　市人民政府规章不得设定行政强制措施和行政许可。
直接禁止行为
-/
def check_ddab9aed31ca_66 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政强制措施和行政许可"⟩
theorem rule_ddab9aed31ca_66 (e : Evidence) :
    review check_ddab9aed31ca_66 e = .conflict ↔ conflictFacts check_ddab9aed31ca_66 e :=
  conflict_iff check_ddab9aed31ca_66 e
example : tests check_ddab9aed31ca_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第二十四条（节选）　禁止将垃圾扫入下水道、河沟或者堆积在道路、绿化带、花坛。
直接禁止行为
-/
def check_58291c31fa99_24 : Rule := ⟨.direct, "", "", "将垃圾扫入下水道、河沟或者堆积在道路、绿化带、花坛"⟩
theorem rule_58291c31fa99_24 (e : Evidence) :
    review check_58291c31fa99_24 e = .conflict ↔ conflictFacts check_58291c31fa99_24 e :=
  conflict_iff check_58291c31fa99_24 e
example : tests check_58291c31fa99_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十三条（节选）　禁止向无定河流域水体排放油类、酸液、碱液或者剧毒废液。
直接禁止行为
-/
def check_4454751c6179_23 : Rule := ⟨.direct, "", "", "向无定河流域水体排放油类、酸液、碱液或者剧毒废液"⟩
theorem rule_4454751c6179_23 (e : Evidence) :
    review check_4454751c6179_23 e = .conflict ↔ conflictFacts check_4454751c6179_23 e :=
  conflict_iff check_4454751c6179_23 e
example : tests check_4454751c6179_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十七条（节选）　禁止向无定河流域水体排放、倾倒工业废渣、城镇垃圾和其他废弃物。
直接禁止行为
-/
def check_4454751c6179_27 : Rule := ⟨.direct, "", "", "向无定河流域水体排放、倾倒工业废渣、城镇垃圾和其他废弃物"⟩
theorem rule_4454751c6179_27 (e : Evidence) :
    review check_4454751c6179_27 e = .conflict ↔ conflictFacts check_4454751c6179_27 e :=
  conflict_iff check_4454751c6179_27 e
example : tests check_4454751c6179_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十八条（节选）　禁止在无定河流域河流、湖泊、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废弃物和其他污染物。
直接禁止行为
-/
def check_4454751c6179_28 : Rule := ⟨.direct, "", "", "在无定河流域河流、湖泊、渠道、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废弃物和其他污染物"⟩
theorem rule_4454751c6179_28 (e : Evidence) :
    review check_4454751c6179_28 e = .conflict ↔ conflictFacts check_4454751c6179_28 e :=
  conflict_iff check_4454751c6179_28 e
example : tests check_4454751c6179_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十九条（节选）　无定河流域内禁止通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行水污染防治设施等逃避监管的方式排放水污染物。
直接禁止行为
-/
def check_4454751c6179_29 : Rule := ⟨.direct, "无定河流域内", "", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行水污染防治设施等逃避监管的方式排放水污染物"⟩
theorem rule_4454751c6179_29 (e : Evidence) :
    review check_4454751c6179_29 e = .conflict ↔ conflictFacts check_4454751c6179_29 e :=
  conflict_iff check_4454751c6179_29 e
example : tests check_4454751c6179_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十五条（节选）　禁止无定河流域新建的氯碱工业企业使用含汞催化剂。
直接禁止行为
-/
def check_4454751c6179_35 : Rule := ⟨.direct, "", "", "无定河流域新建的氯碱工业企业使用含汞催化剂"⟩
theorem rule_4454751c6179_35 (e : Evidence) :
    review check_4454751c6179_35 e = .conflict ↔ conflictFacts check_4454751c6179_35 e :=
  conflict_iff check_4454751c6179_35 e
example : tests check_4454751c6179_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第四十九条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_4454751c6179_49 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_4454751c6179_49 (e : Evidence) :
    review check_4454751c6179_49 e = .conflict ↔ conflictFacts check_4454751c6179_49 e :=
  conflict_iff check_4454751c6179_49 e
example : tests check_4454751c6179_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五十条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_4454751c6179_50 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_4454751c6179_50 (e : Evidence) :
    review check_4454751c6179_50 e = .conflict ↔ conflictFacts check_4454751c6179_50 e :=
  conflict_iff check_4454751c6179_50 e
example : tests check_4454751c6179_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第十二条（节选）　投入使用的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_1e93dbdc540a_12 : Rule := ⟨.unilateral, "投入使用的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_1e93dbdc540a_12 (e : Evidence) :
    review check_1e93dbdc540a_12 e = .conflict ↔ conflictFacts check_1e93dbdc540a_12 e :=
  conflict_iff check_1e93dbdc540a_12 e
example : tests check_1e93dbdc540a_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第三十一条（节选）　禁止在人行道上没有设置停车泊位的区域停车。
直接禁止行为
-/
def check_1e93dbdc540a_31 : Rule := ⟨.direct, "", "", "在人行道上没有设置停车泊位的区域停车"⟩
theorem rule_1e93dbdc540a_31 (e : Evidence) :
    review check_1e93dbdc540a_31 e = .conflict ↔ conflictFacts check_1e93dbdc540a_31 e :=
  conflict_iff check_1e93dbdc540a_31 e
example : tests check_1e93dbdc540a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十九条（节选）　禁止将已经分类的生活垃圾混合收集、运输和处理。
直接禁止行为
-/
def check_470d261d03ac_19 : Rule := ⟨.direct, "", "", "将已经分类的生活垃圾混合收集、运输和处理"⟩
theorem rule_470d261d03ac_19 (e : Evidence) :
    review check_470d261d03ac_19 e = .conflict ↔ conflictFacts check_470d261d03ac_19 e :=
  conflict_iff check_470d261d03ac_19 e
example : tests check_470d261d03ac_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十七条（节选）　统万城遗址保护范围内禁止新批宅基地。
直接禁止行为
-/
def check_e57a31b82af3_17 : Rule := ⟨.direct, "统万城遗址保护范围内", "", "新批宅基地"⟩
theorem rule_e57a31b82af3_17 (e : Evidence) :
    review check_e57a31b82af3_17 e = .conflict ↔ conflictFacts check_e57a31b82af3_17 e :=
  conflict_iff check_e57a31b82af3_17 e
example : tests check_e57a31b82af3_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十二条（节选）　用水依法实行计量收费制度，禁止实行包费制。
直接禁止行为
-/
def check_749cf656eb43_22 : Rule := ⟨.direct, "用水依法实行计量收费制度，", "", "实行包费制"⟩
theorem rule_749cf656eb43_22 (e : Evidence) :
    review check_749cf656eb43_22 e = .conflict ↔ conflictFacts check_749cf656eb43_22 e :=
  conflict_iff check_749cf656eb43_22 e
example : tests check_749cf656eb43_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第二十三条（节选）　在城市公共供水管网覆盖范围内，不得批准新建自备水源井。
直接禁止行为
-/
def check_749cf656eb43_23 : Rule := ⟨.direct, "在城市公共供水管网覆盖范围内，", "", "批准新建自备水源井"⟩
theorem rule_749cf656eb43_23 (e : Evidence) :
    review check_749cf656eb43_23 e = .conflict ↔ conflictFacts check_749cf656eb43_23 e :=
  conflict_iff check_749cf656eb43_23 e
example : tests check_749cf656eb43_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第十一条（节选）　禁止歪曲、丑化、亵渎、否定延安时期形成的陕北民歌及相关音乐作品承载的革命历史和延安精神。
直接禁止行为
-/
def check_ec45eede29ec_11 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定延安时期形成的陕北民歌及相关音乐作品承载的革命历史和延安精神"⟩
theorem rule_ec45eede29ec_11 (e : Evidence) :
    review check_ec45eede29ec_11 e = .conflict ↔ conflictFacts check_ec45eede29ec_11 e :=
  conflict_iff check_ec45eede29ec_11 e
example : tests check_ec45eede29ec_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
