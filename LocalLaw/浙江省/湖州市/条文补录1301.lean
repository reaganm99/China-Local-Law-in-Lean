import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第十五条（节选）　禁止在住宅小区、办公楼内从事犬只销售、诊疗、训练、美容、寄养等经营活动。
直接禁止行为
-/
def check_cc49ff1c59b4_15 : Rule := ⟨.direct, "", "", "在住宅小区、办公楼内从事犬只销售、诊疗、训练、美容、寄养等经营活动"⟩
theorem rule_cc49ff1c59b4_15 (e : Evidence) :
    review check_cc49ff1c59b4_15 e = .conflict ↔ conflictFacts check_cc49ff1c59b4_15 e :=
  conflict_iff check_cc49ff1c59b4_15 e
example : tests check_cc49ff1c59b4_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第九条（节选）　禁止投资列入产业结构调整指导目录中淘汰类的项目。
直接禁止行为
-/
def check_7dcdbfa21c99_9 : Rule := ⟨.direct, "", "", "投资列入产业结构调整指导目录中淘汰类的项目"⟩
theorem rule_7dcdbfa21c99_9 (e : Evidence) :
    review check_7dcdbfa21c99_9 e = .conflict ↔ conflictFacts check_7dcdbfa21c99_9 e :=
  conflict_iff check_7dcdbfa21c99_9 e
example : tests check_7dcdbfa21c99_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第二十条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_7dcdbfa21c99_20 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_7dcdbfa21c99_20 (e : Evidence) :
    review check_7dcdbfa21c99_20 e = .conflict ↔ conflictFacts check_7dcdbfa21c99_20 e :=
  conflict_iff check_7dcdbfa21c99_20 e
example : tests check_7dcdbfa21c99_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文节选
第十一条（节选）　一般保护区内新建、改建、扩建建筑物或者构筑物，不得破坏太湖溇港遗产的历史风貌和安全环境。
直接禁止行为
-/
def check_4757eb847b6e_11 : Rule := ⟨.direct, "一般保护区内新建、改建、扩建建筑物或者构筑物，", "", "破坏太湖溇港遗产的历史风貌和安全环境"⟩
theorem rule_4757eb847b6e_11 (e : Evidence) :
    review check_4757eb847b6e_11 e = .conflict ↔ conflictFacts check_4757eb847b6e_11 e :=
  conflict_iff check_4757eb847b6e_11 e
example : tests check_4757eb847b6e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十二条（节选）　在建筑物的阳台、窗户、屋顶、平台、走廊等空间，不得进行妨碍他人正常生活的浇灌、清理等活动。
直接禁止行为
-/
def check_e82a6e792077_12 : Rule := ⟨.direct, "在建筑物的阳台、窗户、屋顶、平台、走廊等空间，", "", "进行妨碍他人正常生活的浇灌、清理等活动"⟩
theorem rule_e82a6e792077_12 (e : Evidence) :
    review check_e82a6e792077_12 e = .conflict ↔ conflictFacts check_e82a6e792077_12 e :=
  conflict_iff check_e82a6e792077_12 e
example : tests check_e82a6e792077_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十七条（节选）　不得以摆放物品、清洗车辆等方式妨碍道路公共停车泊位的使用。
直接禁止行为
-/
def check_e82a6e792077_17 : Rule := ⟨.direct, "", "", "以摆放物品、清洗车辆等方式妨碍道路公共停车泊位的使用"⟩
theorem rule_e82a6e792077_17 (e : Evidence) :
    review check_e82a6e792077_17 e = .conflict ↔ conflictFacts check_e82a6e792077_17 e :=
  conflict_iff check_e82a6e792077_17 e
example : tests check_e82a6e792077_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十八条（节选）　住宅小区内不得违反用电安全要求私拉电线和插座。
直接禁止行为
-/
def check_e82a6e792077_18 : Rule := ⟨.direct, "住宅小区内", "", "违反用电安全要求私拉电线和插座"⟩
theorem rule_e82a6e792077_18 (e : Evidence) :
    review check_e82a6e792077_18 e = .conflict ↔ conflictFacts check_e82a6e792077_18 e :=
  conflict_iff check_e82a6e792077_18 e
example : tests check_e82a6e792077_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十条（节选）　禁止毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为。
直接禁止行为
-/
def check_8e345b48dcf6_30 : Rule := ⟨.direct, "", "", "毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为"⟩
theorem rule_8e345b48dcf6_30 (e : Evidence) :
    review check_8e345b48dcf6_30 e = .conflict ↔ conflictFacts check_8e345b48dcf6_30 e :=
  conflict_iff check_8e345b48dcf6_30 e
example : tests check_8e345b48dcf6_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十一条（节选）　农村污水处理设施未覆盖的区域，排放生活污水不得污染环境。
直接禁止行为
-/
def check_bc287a6484ac_21 : Rule := ⟨.direct, "农村污水处理设施未覆盖的区域，排放生活污水", "", "污染环境"⟩
theorem rule_bc287a6484ac_21 (e : Evidence) :
    review check_bc287a6484ac_21 e = .conflict ↔ conflictFacts check_bc287a6484ac_21 e :=
  conflict_iff check_bc287a6484ac_21 e
example : tests check_bc287a6484ac_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第三十八条（节选）　人民调解、行政调解、行政裁决、行政复议、劳动人事争议和农村土地承包涉及的矛盾纠纷调解与仲裁，不得向当事人收取费用或者报酬。
直接禁止行为
-/
def check_eaa655a05615_38 : Rule := ⟨.direct, "人民调解、行政调解、行政裁决、行政复议、劳动人事争议和农村土地承包涉及的矛盾纠纷调解与仲裁，", "", "向当事人收取费用或者报酬"⟩
theorem rule_eaa655a05615_38 (e : Evidence) :
    review check_eaa655a05615_38 e = .conflict ↔ conflictFacts check_eaa655a05615_38 e :=
  conflict_iff check_eaa655a05615_38 e
example : tests check_eaa655a05615_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
