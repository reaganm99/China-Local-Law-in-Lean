import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第七条（节选）　对外商投资实施准入前国民待遇加负面清单管理制度，不得设置不合理条件限制外商投资。
直接禁止行为
-/
def check_23826127f011_7 : Rule := ⟨.direct, "对外商投资实施准入前国民待遇加负面清单管理制度，", "", "设置不合理条件限制外商投资"⟩
theorem rule_23826127f011_7 (e : Evidence) :
    review check_23826127f011_7 e = .conflict ↔ conflictFacts check_23826127f011_7 e :=
  conflict_iff check_23826127f011_7 e
example : tests check_23826127f011_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第十一条（节选）　禁止饲养、繁殖、经营烈性犬和列入禁养名录的大型犬。
直接禁止行为
-/
def check_9ef7b94ca5c5_11 : Rule := ⟨.direct, "", "", "饲养、繁殖、经营烈性犬和列入禁养名录的大型犬"⟩
theorem rule_9ef7b94ca5c5_11 (e : Evidence) :
    review check_9ef7b94ca5c5_11 e = .conflict ↔ conflictFacts check_9ef7b94ca5c5_11 e :=
  conflict_iff check_9ef7b94ca5c5_11 e
example : tests check_9ef7b94ca5c5_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第十八条（节选）　禁止伪造、变造、转让许可证。
直接禁止行为
-/
def check_5c5dc70739f4_18 : Rule := ⟨.direct, "", "", "伪造、变造、转让许可证"⟩
theorem rule_5c5dc70739f4_18 (e : Evidence) :
    review check_5c5dc70739f4_18 e = .conflict ↔ conflictFacts check_5c5dc70739f4_18 e :=
  conflict_iff check_5c5dc70739f4_18 e
example : tests check_5c5dc70739f4_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第二十一条（节选）　禁止在运输途中倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
直接禁止行为
-/
def check_5c5dc70739f4_21 : Rule := ⟨.direct, "", "", "在运输途中倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物"⟩
theorem rule_5c5dc70739f4_21 (e : Evidence) :
    review check_5c5dc70739f4_21 e = .conflict ↔ conflictFacts check_5c5dc70739f4_21 e :=
  conflict_iff check_5c5dc70739f4_21 e
example : tests check_5c5dc70739f4_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第二十四条（节选）　签订国有建设用地使用权出让合同时，不得改变该地块的规划条件和城市设计。
直接禁止行为
-/
def check_4a91a1a6dd0d_24 : Rule := ⟨.direct, "签订国有建设用地使用权出让合同时，", "", "改变该地块的规划条件和城市设计"⟩
theorem rule_4a91a1a6dd0d_24 (e : Evidence) :
    review check_4a91a1a6dd0d_24 e = .conflict ↔ conflictFacts check_4a91a1a6dd0d_24 e :=
  conflict_iff check_4a91a1a6dd0d_24 e
example : tests check_4a91a1a6dd0d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十四条（节选）　在乡、村庄规划区内进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，不得占用农用地；
直接禁止行为
-/
def check_4a91a1a6dd0d_34 : Rule := ⟨.direct, "在乡、村庄规划区内进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，", "", "占用农用地"⟩
theorem rule_4a91a1a6dd0d_34 (e : Evidence) :
    review check_4a91a1a6dd0d_34 e = .conflict ↔ conflictFacts check_4a91a1a6dd0d_34 e :=
  conflict_iff check_4a91a1a6dd0d_34 e
example : tests check_4a91a1a6dd0d_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第十六条（节选）　禁止使用国家明令淘汰的工艺、设备和器具。
直接禁止行为
-/
def check_b2664fadfd5f_16 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的工艺、设备和器具"⟩
theorem rule_b2664fadfd5f_16 (e : Evidence) :
    review check_b2664fadfd5f_16 e = .conflict ↔ conflictFacts check_b2664fadfd5f_16 e :=
  conflict_iff check_b2664fadfd5f_16 e
example : tests check_b2664fadfd5f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第十九条（节选）　禁止生产、进口、销售、使用挥发性有机物含量不符合质量标准或者要求的产品。
直接禁止行为
-/
def check_68710c08cc61_19 : Rule := ⟨.direct, "", "", "生产、进口、销售、使用挥发性有机物含量不符合质量标准或者要求的产品"⟩
theorem rule_68710c08cc61_19 (e : Evidence) :
    review check_68710c08cc61_19 e = .conflict ↔ conflictFacts check_68710c08cc61_19 e :=
  conflict_iff check_68710c08cc61_19 e
example : tests check_68710c08cc61_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十二条（节选）　禁止在居民住宅区等人口密集区域和医院、学校、幼儿园、养老机构等其他需要特殊保护的区域从事露天喷漆、喷涂、喷砂、制作玻璃钢以及其他散发恶臭气体的生产经营活动。
直接禁止行为
-/
def check_68710c08cc61_22 : Rule := ⟨.direct, "", "", "在居民住宅区等人口密集区域和医院、学校、幼儿园、养老机构等其他需要特殊保护的区域从事露天喷漆、喷涂、喷砂、制作玻璃钢以及其他散发恶臭气体的生产经营活动"⟩
theorem rule_68710c08cc61_22 (e : Evidence) :
    review check_68710c08cc61_22 e = .conflict ↔ conflictFacts check_68710c08cc61_22 e :=
  conflict_iff check_68710c08cc61_22 e
example : tests check_68710c08cc61_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十七条（节选）　禁止生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_68710c08cc61_27 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_68710c08cc61_27 (e : Evidence) :
    review check_68710c08cc61_27 e = .conflict ↔ conflictFacts check_68710c08cc61_27 e :=
  conflict_iff check_68710c08cc61_27 e
example : tests check_68710c08cc61_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第三十条（节选）　禁止使用有明显可见烟以及其他不符合大气污染物排放标准的非道路移动机械及其发动机。
直接禁止行为
-/
def check_68710c08cc61_30 : Rule := ⟨.direct, "", "", "使用有明显可见烟以及其他不符合大气污染物排放标准的非道路移动机械及其发动机"⟩
theorem rule_68710c08cc61_30 (e : Evidence) :
    review check_68710c08cc61_30 e = .conflict ↔ conflictFacts check_68710c08cc61_30 e :=
  conflict_iff check_68710c08cc61_30 e
example : tests check_68710c08cc61_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第四十条（节选）　禁止非法焚烧电器电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_68710c08cc61_40 : Rule := ⟨.direct, "", "", "非法焚烧电器电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_68710c08cc61_40 (e : Evidence) :
    review check_68710c08cc61_40 e = .conflict ↔ conflictFacts check_68710c08cc61_40 e :=
  conflict_iff check_68710c08cc61_40 e
example : tests check_68710c08cc61_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第四十一条（节选）　禁止在城市建成区内人口密集区域未密闭或者未使用烟气处理装置加热沥青。
直接禁止行为
-/
def check_68710c08cc61_41 : Rule := ⟨.direct, "", "", "在城市建成区内人口密集区域未密闭或者未使用烟气处理装置加热沥青"⟩
theorem rule_68710c08cc61_41 (e : Evidence) :
    review check_68710c08cc61_41 e = .conflict ↔ conflictFacts check_68710c08cc61_41 e :=
  conflict_iff check_68710c08cc61_41 e
example : tests check_68710c08cc61_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第十四条（节选）　禁止在沿海、通海河流的岸滩非法设立靠泊点、装卸作业点。
直接禁止行为
-/
def check_2e3bed6c48d0_14 : Rule := ⟨.direct, "", "", "在沿海、通海河流的岸滩非法设立靠泊点、装卸作业点"⟩
theorem rule_2e3bed6c48d0_14 (e : Evidence) :
    review check_2e3bed6c48d0_14 e = .conflict ↔ conflictFacts check_2e3bed6c48d0_14 e :=
  conflict_iff check_2e3bed6c48d0_14 e
example : tests check_2e3bed6c48d0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第十七条（节选）　禁止在航道、锚地、安全作业区、港池内从事养殖、种植、捕捞等有碍航行安全的作业或者活动。
直接禁止行为
-/
def check_2e3bed6c48d0_17 : Rule := ⟨.direct, "", "", "在航道、锚地、安全作业区、港池内从事养殖、种植、捕捞等有碍航行安全的作业或者活动"⟩
theorem rule_2e3bed6c48d0_17 (e : Evidence) :
    review check_2e3bed6c48d0_17 e = .conflict ↔ conflictFacts check_2e3bed6c48d0_17 e :=
  conflict_iff check_2e3bed6c48d0_17 e
example : tests check_2e3bed6c48d0_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第二十二条（节选）　禁止招用、派遣无证人员驾驶机动船舶。
直接禁止行为
-/
def check_2e3bed6c48d0_22 : Rule := ⟨.direct, "", "", "招用、派遣无证人员驾驶机动船舶"⟩
theorem rule_2e3bed6c48d0_22 (e : Evidence) :
    review check_2e3bed6c48d0_22 e = .conflict ↔ conflictFacts check_2e3bed6c48d0_22 e :=
  conflict_iff check_2e3bed6c48d0_22 e
example : tests check_2e3bed6c48d0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第四十条（节选）　船舶在载运危险货物时不得载运乘客。
直接禁止行为
-/
def check_2e3bed6c48d0_40 : Rule := ⟨.direct, "船舶在载运危险货物时", "", "载运乘客"⟩
theorem rule_2e3bed6c48d0_40 (e : Evidence) :
    review check_2e3bed6c48d0_40 e = .conflict ↔ conflictFacts check_2e3bed6c48d0_40 e :=
  conflict_iff check_2e3bed6c48d0_40 e
example : tests check_2e3bed6c48d0_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十五条（节选）　禁止在海岸带范围内倾倒、堆放、丢弃、抛撒、遗撒或者焚烧垃圾等废弃物。
直接禁止行为
-/
def check_1613ce2759a8_25 : Rule := ⟨.direct, "", "", "在海岸带范围内倾倒、堆放、丢弃、抛撒、遗撒或者焚烧垃圾等废弃物"⟩
theorem rule_1613ce2759a8_25 (e : Evidence) :
    review check_1613ce2759a8_25 e = .conflict ↔ conflictFacts check_1613ce2759a8_25 e :=
  conflict_iff check_1613ce2759a8_25 e
example : tests check_1613ce2759a8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十七条（节选）　通行和亲近海洋活动不得损害他人的合法养殖、经营活动。
直接禁止行为
-/
def check_1613ce2759a8_27 : Rule := ⟨.direct, "通行和亲近海洋活动", "", "损害他人的合法养殖、经营活动"⟩
theorem rule_1613ce2759a8_27 (e : Evidence) :
    review check_1613ce2759a8_27 e = .conflict ↔ conflictFacts check_1613ce2759a8_27 e :=
  conflict_iff check_1613ce2759a8_27 e
example : tests check_1613ce2759a8_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十七条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_6c99f1471f73_17 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_6c99f1471f73_17 (e : Evidence) :
    review check_6c99f1471f73_17 e = .conflict ↔ conflictFacts check_6c99f1471f73_17 e :=
  conflict_iff check_6c99f1471f73_17 e
example : tests check_6c99f1471f73_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第八条（节选）　在城市公共供水管网覆盖区域不得新建地下水取水工程；
直接禁止行为
-/
def check_106482520aac_8 : Rule := ⟨.direct, "在城市公共供水管网覆盖区域", "", "新建地下水取水工程"⟩
theorem rule_106482520aac_8 (e : Evidence) :
    review check_106482520aac_8 e = .conflict ↔ conflictFacts check_106482520aac_8 e :=
  conflict_iff check_106482520aac_8 e
example : tests check_106482520aac_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十七条（节选）　封育区内，禁止砍柴、放牧、割草、毁苗、采挖树兜或者其他破坏植被的行为。
直接禁止行为
-/
def check_5658314f30bb_27 : Rule := ⟨.direct, "封育区内，", "", "砍柴、放牧、割草、毁苗、采挖树兜或者其他破坏植被的行为"⟩
theorem rule_5658314f30bb_27 (e : Evidence) :
    review check_5658314f30bb_27 e = .conflict ↔ conflictFacts check_5658314f30bb_27 e :=
  conflict_iff check_5658314f30bb_27 e
example : tests check_5658314f30bb_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
