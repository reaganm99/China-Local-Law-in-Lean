import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第九条（节选）　预留的供热设施配套建设用地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_baf467034e26_9 : Rule := ⟨.unilateral, "预留的供热设施配套建设用地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_baf467034e26_9 (e : Evidence) :
    review check_baf467034e26_9 e = .conflict ↔ conflictFacts check_baf467034e26_9 e :=
  conflict_iff check_baf467034e26_9 e
example : tests check_baf467034e26_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第三十九条（节选）　超数量饲养的犬只死亡、失踪或者转让他人、送交犬只收容救助场所后，不得再增加饲养犬只数量。
直接禁止行为
-/
def check_c99f1a381330_39 : Rule := ⟨.direct, "超数量饲养的犬只死亡、失踪或者转让他人、送交犬只收容救助场所后，", "", "再增加饲养犬只数量"⟩
theorem rule_c99f1a381330_39 (e : Evidence) :
    review check_c99f1a381330_39 e = .conflict ↔ conflictFacts check_c99f1a381330_39 e :=
  conflict_iff check_c99f1a381330_39 e
example : tests check_c99f1a381330_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_0e8a7e200f7a_30 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_0e8a7e200f7a_30 (e : Evidence) :
    review check_0e8a7e200f7a_30 e = .conflict ↔ conflictFacts check_0e8a7e200f7a_30 e :=
  conflict_iff check_0e8a7e200f7a_30 e
example : tests check_0e8a7e200f7a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十三条（节选）　严禁封堵、改变专用烟道。
直接禁止行为
-/
def check_0e8a7e200f7a_33 : Rule := ⟨.direct, "", "", "封堵、改变专用烟道"⟩
theorem rule_0e8a7e200f7a_33 (e : Evidence) :
    review check_0e8a7e200f7a_33 e = .conflict ↔ conflictFacts check_0e8a7e200f7a_33 e :=
  conflict_iff check_0e8a7e200f7a_33 e
example : tests check_0e8a7e200f7a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十六条（节选）　禁止损毁依法设立的大汶口文化遗址保护标志、界桩等保护设施。
直接禁止行为
-/
def check_99aad82d84eb_16 : Rule := ⟨.direct, "", "", "损毁依法设立的大汶口文化遗址保护标志、界桩等保护设施"⟩
theorem rule_99aad82d84eb_16 (e : Evidence) :
    review check_99aad82d84eb_16 e = .conflict ↔ conflictFacts check_99aad82d84eb_16 e :=
  conflict_iff check_99aad82d84eb_16 e
example : tests check_99aad82d84eb_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第九条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_bac16612ad55_9 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_bac16612ad55_9 (e : Evidence) :
    review check_bac16612ad55_9 e = .conflict ↔ conflictFacts check_bac16612ad55_9 e :=
  conflict_iff check_bac16612ad55_9 e
example : tests check_bac16612ad55_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十二条（节选）　不得以公益广告名义发布商业性广告。
直接禁止行为
-/
def check_95b86cd61084_22 : Rule := ⟨.direct, "", "", "以公益广告名义发布商业性广告"⟩
theorem rule_95b86cd61084_22 (e : Evidence) :
    review check_95b86cd61084_22 e = .conflict ↔ conflictFacts check_95b86cd61084_22 e :=
  conflict_iff check_95b86cd61084_22 e
example : tests check_95b86cd61084_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第十三条（节选）　其他任何单位或者个人不得向社会发布暴雨预警信号。
直接禁止行为
-/
def check_64e73dee8304_13 : Rule := ⟨.direct, "其他任何单位或者个人", "", "向社会发布暴雨预警信号"⟩
theorem rule_64e73dee8304_13 (e : Evidence) :
    review check_64e73dee8304_13 e = .conflict ↔ conflictFacts check_64e73dee8304_13 e :=
  conflict_iff check_64e73dee8304_13 e
example : tests check_64e73dee8304_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十四条（节选）　禁止非法开采、经营泰山、徂徕山水资源。
直接禁止行为
-/
def check_f8bb4b746ed3_14 : Rule := ⟨.direct, "", "", "非法开采、经营泰山、徂徕山水资源"⟩
theorem rule_f8bb4b746ed3_14 (e : Evidence) :
    review check_f8bb4b746ed3_14 e = .conflict ↔ conflictFacts check_f8bb4b746ed3_14 e :=
  conflict_iff check_f8bb4b746ed3_14 e
example : tests check_f8bb4b746ed3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十八条（节选）　禁止任何单位和个人闲置、荒芜汶阳田。
直接禁止行为
-/
def check_cc68abffa4dd_18 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜汶阳田"⟩
theorem rule_cc68abffa4dd_18 (e : Evidence) :
    review check_cc68abffa4dd_18 e = .conflict ↔ conflictFacts check_cc68abffa4dd_18 e :=
  conflict_iff check_cc68abffa4dd_18 e
example : tests check_cc68abffa4dd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十六条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_0b36fc171dda_26 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_0b36fc171dda_26 (e : Evidence) :
    review check_0b36fc171dda_26 e = .conflict ↔ conflictFacts check_0b36fc171dda_26 e :=
  conflict_iff check_0b36fc171dda_26 e
example : tests check_0b36fc171dda_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第三十五条（节选）　不得倒卖、变卖、转让厨余垃圾；
直接禁止行为
-/
def check_0b36fc171dda_35 : Rule := ⟨.direct, "", "", "倒卖、变卖、转让厨余垃圾"⟩
theorem rule_0b36fc171dda_35 (e : Evidence) :
    review check_0b36fc171dda_35 e = .conflict ↔ conflictFacts check_0b36fc171dda_35 e :=
  conflict_iff check_0b36fc171dda_35 e
example : tests check_0b36fc171dda_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十二条（节选）　禁止游客进入非开放区和封闭轮休区。
直接禁止行为
-/
def check_5d28ef99fd9b_12 : Rule := ⟨.direct, "", "", "游客进入非开放区和封闭轮休区"⟩
theorem rule_5d28ef99fd9b_12 (e : Evidence) :
    review check_5d28ef99fd9b_12 e = .conflict ↔ conflictFacts check_5d28ef99fd9b_12 e :=
  conflict_iff check_5d28ef99fd9b_12 e
example : tests check_5d28ef99fd9b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十三条（节选）　修复治理不得对区域周边的生态环境造成新的破坏。
直接禁止行为
-/
def check_5d28ef99fd9b_13 : Rule := ⟨.direct, "修复治理", "", "对区域周边的生态环境造成新的破坏"⟩
theorem rule_5d28ef99fd9b_13 (e : Evidence) :
    review check_5d28ef99fd9b_13 e = .conflict ↔ conflictFacts check_5d28ef99fd9b_13 e :=
  conflict_iff check_5d28ef99fd9b_13 e
example : tests check_5d28ef99fd9b_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十三条（节选）　禁止在黄前水库水源地保护区内设置排污口。
直接禁止行为
-/
def check_5d28ef99fd9b_23 : Rule := ⟨.direct, "", "", "在黄前水库水源地保护区内设置排污口"⟩
theorem rule_5d28ef99fd9b_23 (e : Evidence) :
    review check_5d28ef99fd9b_23 e = .conflict ↔ conflictFacts check_5d28ef99fd9b_23 e :=
  conflict_iff check_5d28ef99fd9b_23 e
example : tests check_5d28ef99fd9b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十七条（节选）　鼓励自带垃圾下山，禁止乱扔垃圾。
直接禁止行为
-/
def check_5d28ef99fd9b_27 : Rule := ⟨.direct, "鼓励自带垃圾下山，", "", "乱扔垃圾"⟩
theorem rule_5d28ef99fd9b_27 (e : Evidence) :
    review check_5d28ef99fd9b_27 e = .conflict ↔ conflictFacts check_5d28ef99fd9b_27 e :=
  conflict_iff check_5d28ef99fd9b_27 e
example : tests check_5d28ef99fd9b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第三十三条（节选）　禁止在泰山景区内修坟立碑。
直接禁止行为
-/
def check_5d28ef99fd9b_33 : Rule := ⟨.direct, "", "", "在泰山景区内修坟立碑"⟩
theorem rule_5d28ef99fd9b_33 (e : Evidence) :
    review check_5d28ef99fd9b_33 e = .conflict ↔ conflictFacts check_5d28ef99fd9b_33 e :=
  conflict_iff check_5d28ef99fd9b_33 e
example : tests check_5d28ef99fd9b_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
