import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第十一条（节选）　重点管理区内禁止饲养烈性犬、大型犬。
直接禁止行为
-/
def check_15b3136bd09d_11 : Rule := ⟨.direct, "重点管理区内", "", "饲养烈性犬、大型犬"⟩
theorem rule_15b3136bd09d_11 (e : Evidence) :
    review check_15b3136bd09d_11 e = .conflict ↔ conflictFacts check_15b3136bd09d_11 e :=
  conflict_iff check_15b3136bd09d_11 e
example : tests check_15b3136bd09d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第二十九条（节选）　禁止在城市道路、立交桥、过街桥、人行地下通道以及其他公共场所从事犬类养殖、交易、诊疗等经营活动。
直接禁止行为
-/
def check_15b3136bd09d_29 : Rule := ⟨.direct, "", "", "在城市道路、立交桥、过街桥、人行地下通道以及其他公共场所从事犬类养殖、交易、诊疗等经营活动"⟩
theorem rule_15b3136bd09d_29 (e : Evidence) :
    review check_15b3136bd09d_29 e = .conflict ↔ conflictFacts check_15b3136bd09d_29 e :=
  conflict_iff check_15b3136bd09d_29 e
example : tests check_15b3136bd09d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第三十条（节选）　禁止在住宅楼内从事犬类经营性养殖、销售活动。
直接禁止行为
-/
def check_15b3136bd09d_30 : Rule := ⟨.direct, "", "", "在住宅楼内从事犬类经营性养殖、销售活动"⟩
theorem rule_15b3136bd09d_30 (e : Evidence) :
    review check_15b3136bd09d_30 e = .conflict ↔ conflictFacts check_15b3136bd09d_30 e :=
  conflict_iff check_15b3136bd09d_30 e
example : tests check_15b3136bd09d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二十四条（节选）　禁止任何组织或者个人私自发掘遗址。
直接禁止行为
-/
def check_9abb529e6cd5_24 : Rule := ⟨.direct, "", "", "任何组织或者个人私自发掘遗址"⟩
theorem rule_9abb529e6cd5_24 (e : Evidence) :
    review check_9abb529e6cd5_24 e = .conflict ↔ conflictFacts check_9abb529e6cd5_24 e :=
  conflict_iff check_9abb529e6cd5_24 e
example : tests check_9abb529e6cd5_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第六十九条（节选）　市人民政府规章不得设定行政强制措施和行政许可。
直接禁止行为
-/
def check_b74a5cc24ea3_69 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政强制措施和行政许可"⟩
theorem rule_b74a5cc24ea3_69 (e : Evidence) :
    review check_b74a5cc24ea3_69 e = .conflict ↔ conflictFacts check_b74a5cc24ea3_69 e :=
  conflict_iff check_b74a5cc24ea3_69 e
example : tests check_b74a5cc24ea3_69 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第二十条（节选）　禁止利用车辆在公共停车场、临时停车场、道路停车泊位上从事摆摊设点、兜售等经营活动。
直接禁止行为
-/
def check_17caea9dfeb5_20 : Rule := ⟨.direct, "", "", "利用车辆在公共停车场、临时停车场、道路停车泊位上从事摆摊设点、兜售等经营活动"⟩
theorem rule_17caea9dfeb5_20 (e : Evidence) :
    review check_17caea9dfeb5_20 e = .conflict ↔ conflictFacts check_17caea9dfeb5_20 e :=
  conflict_iff check_17caea9dfeb5_20 e
example : tests check_17caea9dfeb5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十四条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_0af3265117b0_24 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_0af3265117b0_24 (e : Evidence) :
    review check_0af3265117b0_24 e = .conflict ↔ conflictFacts check_0af3265117b0_24 e :=
  conflict_iff check_0af3265117b0_24 e
example : tests check_0af3265117b0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第四十五条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_0af3265117b0_45 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_0af3265117b0_45 (e : Evidence) :
    review check_0af3265117b0_45 e = .conflict ↔ conflictFacts check_0af3265117b0_45 e :=
  conflict_iff check_0af3265117b0_45 e
example : tests check_0af3265117b0_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第十三条（节选）　禁止餐厨废弃物产生、收集单位和其他生产经营者将餐厨废弃物交由不具备相应资质条件的单位进行无害化处理。
直接禁止行为
-/
def check_61bfda2ad365_13 : Rule := ⟨.direct, "", "", "餐厨废弃物产生、收集单位和其他生产经营者将餐厨废弃物交由不具备相应资质条件的单位进行无害化处理"⟩
theorem rule_61bfda2ad365_13 (e : Evidence) :
    review check_61bfda2ad365_13 e = .conflict ↔ conflictFacts check_61bfda2ad365_13 e :=
  conflict_iff check_61bfda2ad365_13 e
example : tests check_61bfda2ad365_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十九条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_5fac70c1f092_19 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_5fac70c1f092_19 (e : Evidence) :
    review check_5fac70c1f092_19 e = .conflict ↔ conflictFacts check_5fac70c1f092_19 e :=
  conflict_iff check_5fac70c1f092_19 e
example : tests check_5fac70c1f092_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第二十条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_5fac70c1f092_20 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_5fac70c1f092_20 (e : Evidence) :
    review check_5fac70c1f092_20 e = .conflict ↔ conflictFacts check_5fac70c1f092_20 e :=
  conflict_iff check_5fac70c1f092_20 e
example : tests check_5fac70c1f092_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第二十二条（节选）　禁止在饮用水水源准保护区内新建、扩建油库、制药、化工等对水体污染严重的建设项目；
直接禁止行为
-/
def check_5fac70c1f092_22 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建油库、制药、化工等对水体污染严重的建设项目"⟩
theorem rule_5fac70c1f092_22 (e : Evidence) :
    review check_5fac70c1f092_22 e = .conflict ↔ conflictFacts check_5fac70c1f092_22 e :=
  conflict_iff check_5fac70c1f092_22 e
example : tests check_5fac70c1f092_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
