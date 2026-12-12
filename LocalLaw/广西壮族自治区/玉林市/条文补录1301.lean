import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十五条（节选）　九洲江流域干流河岸边外侧水平外延二百米范围内为畜禽养殖禁养区，禁养区内不得从事畜禽养殖活动。
直接禁止行为
-/
def check_5958eb69a7e1_15 : Rule := ⟨.direct, "九洲江流域干流河岸边外侧水平外延二百米范围内为畜禽养殖禁养区，禁养区内", "", "从事畜禽养殖活动"⟩
theorem rule_5958eb69a7e1_15 (e : Evidence) :
    review check_5958eb69a7e1_15 e = .conflict ↔ conflictFacts check_5958eb69a7e1_15 e :=
  conflict_iff check_5958eb69a7e1_15 e
example : tests check_5958eb69a7e1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十一条（节选）　禁止使用剧毒、高残留的农药。
直接禁止行为
-/
def check_5958eb69a7e1_31 : Rule := ⟨.direct, "", "", "使用剧毒、高残留的农药"⟩
theorem rule_5958eb69a7e1_31 (e : Evidence) :
    review check_5958eb69a7e1_31 e = .conflict ↔ conflictFacts check_5958eb69a7e1_31 e :=
  conflict_iff check_5958eb69a7e1_31 e
example : tests check_5958eb69a7e1_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十三条（节选）　九洲江流域重点生态公益林区、风景名胜区、九洲江源头及干流沿岸二百米范围内可视一面坡、水库倒水第一面坡内禁止种植速生桉等短轮伐期的用材林；
直接禁止行为
-/
def check_5958eb69a7e1_33 : Rule := ⟨.direct, "九洲江流域重点生态公益林区、风景名胜区、九洲江源头及干流沿岸二百米范围内可视一面坡、水库倒水第一面坡内", "", "种植速生桉等短轮伐期的用材林"⟩
theorem rule_5958eb69a7e1_33 (e : Evidence) :
    review check_5958eb69a7e1_33 e = .conflict ↔ conflictFacts check_5958eb69a7e1_33 e :=
  conflict_iff check_5958eb69a7e1_33 e
example : tests check_5958eb69a7e1_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十九条（节选）　禁止在九洲江干流、支流、源头、水库保护范围内的水体从事网箱养殖以及可能造成水域污染的其他养殖。
直接禁止行为
-/
def check_5958eb69a7e1_39 : Rule := ⟨.direct, "", "", "在九洲江干流、支流、源头、水库保护范围内的水体从事网箱养殖以及可能造成水域污染的其他养殖"⟩
theorem rule_5958eb69a7e1_39 (e : Evidence) :
    review check_5958eb69a7e1_39 e = .conflict ↔ conflictFacts check_5958eb69a7e1_39 e :=
  conflict_iff check_5958eb69a7e1_39 e
example : tests check_5958eb69a7e1_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第四十条（节选）　禁止在当地人民政府划定的重点保护河段河堤、河滩经营餐饮项目。
直接禁止行为
-/
def check_5958eb69a7e1_40 : Rule := ⟨.direct, "", "", "在当地人民政府划定的重点保护河段河堤、河滩经营餐饮项目"⟩
theorem rule_5958eb69a7e1_40 (e : Evidence) :
    review check_5958eb69a7e1_40 e = .conflict ↔ conflictFacts check_5958eb69a7e1_40 e :=
  conflict_iff check_5958eb69a7e1_40 e
example : tests check_5958eb69a7e1_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第九条（节选）　禁止使用地笼、炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞。
直接禁止行为
-/
def check_2494185dbe1c_9 : Rule := ⟨.direct, "", "", "使用地笼、炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_2494185dbe1c_9 (e : Evidence) :
    review check_2494185dbe1c_9 e = .conflict ↔ conflictFacts check_2494185dbe1c_9 e :=
  conflict_iff check_2494185dbe1c_9 e
example : tests check_2494185dbe1c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第十八条（节选）　禁止在北流河干流、支流、饮用水水库从事网箱养殖以及可能造成水环境严重污染的其他养殖。
直接禁止行为
-/
def check_2494185dbe1c_18 : Rule := ⟨.direct, "", "", "在北流河干流、支流、饮用水水库从事网箱养殖以及可能造成水环境严重污染的其他养殖"⟩
theorem rule_2494185dbe1c_18 (e : Evidence) :
    review check_2494185dbe1c_18 e = .conflict ↔ conflictFacts check_2494185dbe1c_18 e :=
  conflict_iff check_2494185dbe1c_18 e
example : tests check_2494185dbe1c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十二条（节选）　禁止在县级人民政府划定的重点保护河段河堤、河滩经营餐饮项目。
直接禁止行为
-/
def check_1a77aa2fed82_22 : Rule := ⟨.direct, "", "", "在县级人民政府划定的重点保护河段河堤、河滩经营餐饮项目"⟩
theorem rule_1a77aa2fed82_22 (e : Evidence) :
    review check_1a77aa2fed82_22 e = .conflict ↔ conflictFacts check_1a77aa2fed82_22 e :=
  conflict_iff check_1a77aa2fed82_22 e
example : tests check_1a77aa2fed82_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十三条（节选）　禁止向南流江流域干流、支流、湖泊、水库、渠道等水体排放超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标的水污染物。
直接禁止行为
-/
def check_1a77aa2fed82_23 : Rule := ⟨.direct, "", "", "向南流江流域干流、支流、湖泊、水库、渠道等水体排放超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标的水污染物"⟩
theorem rule_1a77aa2fed82_23 (e : Evidence) :
    review check_1a77aa2fed82_23 e = .conflict ↔ conflictFacts check_1a77aa2fed82_23 e :=
  conflict_iff check_1a77aa2fed82_23 e
example : tests check_1a77aa2fed82_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二十五条（节选）　禁止在南流江流域干流、支流、湖泊、水库和渠道等水体从事网箱养殖以及可能造成水环境污染的其他养殖。
直接禁止行为
-/
def check_1a77aa2fed82_25 : Rule := ⟨.direct, "", "", "在南流江流域干流、支流、湖泊、水库和渠道等水体从事网箱养殖以及可能造成水环境污染的其他养殖"⟩
theorem rule_1a77aa2fed82_25 (e : Evidence) :
    review check_1a77aa2fed82_25 e = .conflict ↔ conflictFacts check_1a77aa2fed82_25 e :=
  conflict_iff check_1a77aa2fed82_25 e
example : tests check_1a77aa2fed82_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十六条（节选）　建（构）筑物顶部不得堆放有碍市容和环境卫生的物品。
直接禁止行为
-/
def check_cd9587d1fa35_16 : Rule := ⟨.direct, "建（构）筑物顶部", "", "堆放有碍市容和环境卫生的物品"⟩
theorem rule_cd9587d1fa35_16 (e : Evidence) :
    review check_cd9587d1fa35_16 e = .conflict ↔ conflictFacts check_cd9587d1fa35_16 e :=
  conflict_iff check_cd9587d1fa35_16 e
example : tests check_cd9587d1fa35_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第二十七条（节选）　城市广场、绿地等公共区域未划定停车位置的不得停放车辆。
直接禁止行为
-/
def check_cd9587d1fa35_27 : Rule := ⟨.direct, "城市广场、绿地等公共区域未划定停车位置的", "", "停放车辆"⟩
theorem rule_cd9587d1fa35_27 (e : Evidence) :
    review check_cd9587d1fa35_27 e = .conflict ↔ conflictFacts check_cd9587d1fa35_27 e :=
  conflict_iff check_cd9587d1fa35_27 e
example : tests check_cd9587d1fa35_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第三十八条（节选）　禁止在街道上从事家禽家畜屠宰、肉类和水产品加工等影响环境卫生的活动。
直接禁止行为
-/
def check_cd9587d1fa35_38 : Rule := ⟨.direct, "", "", "在街道上从事家禽家畜屠宰、肉类和水产品加工等影响环境卫生的活动"⟩
theorem rule_cd9587d1fa35_38 (e : Evidence) :
    review check_cd9587d1fa35_38 e = .conflict ↔ conflictFacts check_cd9587d1fa35_38 e :=
  conflict_iff check_cd9587d1fa35_38 e
example : tests check_cd9587d1fa35_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第二条（节选）　在本市行政区域内禁止生产、销售和使用含磷洗涤用品。
直接禁止行为
-/
def check_52205bd049f5_2 : Rule := ⟨.direct, "在本市行政区域内", "", "生产、销售和使用含磷洗涤用品"⟩
theorem rule_52205bd049f5_2 (e : Evidence) :
    review check_52205bd049f5_2 e = .conflict ↔ conflictFacts check_52205bd049f5_2 e :=
  conflict_iff check_52205bd049f5_2 e
example : tests check_52205bd049f5_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第七条（节选）　本市行政区域内禁止新建、改建或者扩建生产含磷洗涤用品的建设项目。
直接禁止行为
-/
def check_52205bd049f5_7 : Rule := ⟨.direct, "本市行政区域内", "", "新建、改建或者扩建生产含磷洗涤用品的建设项目"⟩
theorem rule_52205bd049f5_7 (e : Evidence) :
    review check_52205bd049f5_7 e = .conflict ↔ conflictFacts check_52205bd049f5_7 e :=
  conflict_iff check_52205bd049f5_7 e
example : tests check_52205bd049f5_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第十条（节选）　在本市行政区域内禁止发布宣传含磷洗涤用品的广告。
直接禁止行为
-/
def check_52205bd049f5_10 : Rule := ⟨.direct, "在本市行政区域内", "", "发布宣传含磷洗涤用品的广告"⟩
theorem rule_52205bd049f5_10 (e : Evidence) :
    review check_52205bd049f5_10 e = .conflict ↔ conflictFacts check_52205bd049f5_10 e :=
  conflict_iff check_52205bd049f5_10 e
example : tests check_52205bd049f5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十三条（节选）　禁止随意弃置秸秆。
直接禁止行为
-/
def check_3d3bfb6d609e_13 : Rule := ⟨.direct, "", "", "随意弃置秸秆"⟩
theorem rule_3d3bfb6d609e_13 (e : Evidence) :
    review check_3d3bfb6d609e_13 e = .conflict ↔ conflictFacts check_3d3bfb6d609e_13 e :=
  conflict_iff check_3d3bfb6d609e_13 e
example : tests check_3d3bfb6d609e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第十四条（节选）　禁止新种植轮伐期不足十年的用材林；
直接禁止行为
-/
def check_f9cf6eaa915d_14 : Rule := ⟨.direct, "", "", "新种植轮伐期不足十年的用材林"⟩
theorem rule_f9cf6eaa915d_14 (e : Evidence) :
    review check_f9cf6eaa915d_14 e = .conflict ↔ conflictFacts check_f9cf6eaa915d_14 e :=
  conflict_iff check_f9cf6eaa915d_14 e
example : tests check_f9cf6eaa915d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第十六条（节选）　在苏烟水库饮用水水源一级保护区范围内不得从事畜禽养殖活动。
直接禁止行为
-/
def check_f9cf6eaa915d_16 : Rule := ⟨.direct, "在苏烟水库饮用水水源一级保护区范围内", "", "从事畜禽养殖活动"⟩
theorem rule_f9cf6eaa915d_16 (e : Evidence) :
    review check_f9cf6eaa915d_16 e = .conflict ↔ conflictFacts check_f9cf6eaa915d_16 e :=
  conflict_iff check_f9cf6eaa915d_16 e
example : tests check_f9cf6eaa915d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
