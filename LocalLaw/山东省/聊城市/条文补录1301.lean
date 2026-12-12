import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第八条（节选）　预留的供热设施配套建设用地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_4e48627bf47d_8 : Rule := ⟨.unilateral, "预留的供热设施配套建设用地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_4e48627bf47d_8 (e : Evidence) :
    review check_4e48627bf47d_8 e = .conflict ↔ conflictFacts check_4e48627bf47d_8 e :=
  conflict_iff check_4e48627bf47d_8 e
example : tests check_4e48627bf47d_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十三条（节选）　供热企业不得延迟或者提前结束供热。
直接禁止行为
-/
def check_4e48627bf47d_23 : Rule := ⟨.direct, "供热企业", "", "延迟或者提前结束供热"⟩
theorem rule_4e48627bf47d_23 (e : Evidence) :
    review check_4e48627bf47d_23 e = .conflict ↔ conflictFacts check_4e48627bf47d_23 e :=
  conflict_iff check_4e48627bf47d_23 e
example : tests check_4e48627bf47d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第三十五条（节选）　禁止在住宅小区或者占用道路、桥梁、公园、广场等公共场所从事犬只经营活动。
直接禁止行为
-/
def check_9ff6b7dfdd39_35 : Rule := ⟨.direct, "", "", "在住宅小区或者占用道路、桥梁、公园、广场等公共场所从事犬只经营活动"⟩
theorem rule_9ff6b7dfdd39_35 (e : Evidence) :
    review check_9ff6b7dfdd39_35 e = .conflict ↔ conflictFacts check_9ff6b7dfdd39_35 e :=
  conflict_iff check_9ff6b7dfdd39_35 e
example : tests check_9ff6b7dfdd39_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四十五条（节选）　超数量饲养的犬只死亡、失踪或者转让他人、送交犬只收容救助场所后，不得再增加饲养犬只数量。
直接禁止行为
-/
def check_9ff6b7dfdd39_45 : Rule := ⟨.direct, "超数量饲养的犬只死亡、失踪或者转让他人、送交犬只收容救助场所后，", "", "再增加饲养犬只数量"⟩
theorem rule_9ff6b7dfdd39_45 (e : Evidence) :
    review check_9ff6b7dfdd39_45 e = .conflict ↔ conflictFacts check_9ff6b7dfdd39_45 e :=
  conflict_iff check_9ff6b7dfdd39_45 e
example : tests check_9ff6b7dfdd39_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市危险废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca
原文节选
第十九条（节选）　禁止在运输途中倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
直接禁止行为
-/
def check_3bbf19720111_19 : Rule := ⟨.direct, "", "", "在运输途中倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物"⟩
theorem rule_3bbf19720111_19 (e : Evidence) :
    review check_3bbf19720111_19 e = .conflict ↔ conflictFacts check_3bbf19720111_19 e :=
  conflict_iff check_3bbf19720111_19 e
example : tests check_3bbf19720111_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第二十一条（节选）　在集中供热管网覆盖区域内，禁止新建、扩建分散燃煤供热设施锅炉；
直接禁止行为
-/
def check_f51297b3b9c9_21 : Rule := ⟨.direct, "在集中供热管网覆盖区域内，", "", "新建、扩建分散燃煤供热设施锅炉"⟩
theorem rule_f51297b3b9c9_21 (e : Evidence) :
    review check_f51297b3b9c9_21 e = .conflict ↔ conflictFacts check_f51297b3b9c9_21 e :=
  conflict_iff check_f51297b3b9c9_21 e
example : tests check_f51297b3b9c9_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十一条（节选）　禁止生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂。
直接禁止行为
-/
def check_f51297b3b9c9_31 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_f51297b3b9c9_31 (e : Evidence) :
    review check_f51297b3b9c9_31 e = .conflict ↔ conflictFacts check_f51297b3b9c9_31 e :=
  conflict_iff check_f51297b3b9c9_31 e
example : tests check_f51297b3b9c9_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十五条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_f51297b3b9c9_55 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_f51297b3b9c9_55 (e : Evidence) :
    review check_f51297b3b9c9_55 e = .conflict ↔ conflictFacts check_f51297b3b9c9_55 e :=
  conflict_iff check_f51297b3b9c9_55 e
example : tests check_f51297b3b9c9_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十三条（节选）　禁止设置材质低劣、品味低下的道旗广告。
直接禁止行为
-/
def check_6686af0e959d_23 : Rule := ⟨.direct, "", "", "设置材质低劣、品味低下的道旗广告"⟩
theorem rule_6686af0e959d_23 (e : Evidence) :
    review check_6686af0e959d_23 e = .conflict ↔ conflictFacts check_6686af0e959d_23 e :=
  conflict_iff check_6686af0e959d_23 e
example : tests check_6686af0e959d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十四条（节选）　本市行政区域内，禁止燃放孔明灯。
直接禁止行为
-/
def check_306def16cd77_24 : Rule := ⟨.direct, "本市行政区域内，", "", "燃放孔明灯"⟩
theorem rule_306def16cd77_24 (e : Evidence) :
    review check_306def16cd77_24 e = .conflict ↔ conflictFacts check_306def16cd77_24 e :=
  conflict_iff check_306def16cd77_24 e
example : tests check_306def16cd77_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十条（节选）　未依法进行生态环境影响评价的建设项目，不得开工建设。
直接禁止行为
-/
def check_c05b328b2e02_10 : Rule := ⟨.direct, "未依法进行生态环境影响评价的建设项目，", "", "开工建设"⟩
theorem rule_c05b328b2e02_10 (e : Evidence) :
    review check_c05b328b2e02_10 e = .conflict ↔ conflictFacts check_c05b328b2e02_10 e :=
  conflict_iff check_c05b328b2e02_10 e
example : tests check_c05b328b2e02_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十五条（节选）　禁止建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电和其他严重污染水环境的生产项目。
直接禁止行为
-/
def check_c05b328b2e02_15 : Rule := ⟨.direct, "", "", "建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电和其他严重污染水环境的生产项目"⟩
theorem rule_c05b328b2e02_15 (e : Evidence) :
    review check_c05b328b2e02_15 e = .conflict ↔ conflictFacts check_c05b328b2e02_15 e :=
  conflict_iff check_c05b328b2e02_15 e
example : tests check_c05b328b2e02_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十四条（节选）　禁止在建筑物的公共门厅、疏散通道、楼梯间、安全出口停放电动车或者为电动车充电。
直接禁止行为
-/
def check_3c46f8904565_24 : Rule := ⟨.direct, "", "", "在建筑物的公共门厅、疏散通道、楼梯间、安全出口停放电动车或者为电动车充电"⟩
theorem rule_3c46f8904565_24 (e : Evidence) :
    review check_3c46f8904565_24 e = .conflict ↔ conflictFacts check_3c46f8904565_24 e :=
  conflict_iff check_3c46f8904565_24 e
example : tests check_3c46f8904565_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十二条（节选）　业主委员会或者物业服务人不得转移、隐匿、篡改、毁弃会计凭证、会计账簿、财务会计报告以及其他与财务收支有关的资料。
直接禁止行为
-/
def check_1d5ed61d42c6_52 : Rule := ⟨.direct, "业主委员会或者物业服务人", "", "转移、隐匿、篡改、毁弃会计凭证、会计账簿、财务会计报告以及其他与财务收支有关的资料"⟩
theorem rule_1d5ed61d42c6_52 (e : Evidence) :
    review check_1d5ed61d42c6_52 e = .conflict ↔ conflictFacts check_1d5ed61d42c6_52 e :=
  conflict_iff check_1d5ed61d42c6_52 e
example : tests check_1d5ed61d42c6_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十二条（节选）　禁止改装、加装不符合国家标准的车辆远光灯以及其他外部照明装置。
直接禁止行为
-/
def check_c558358b5288_12 : Rule := ⟨.direct, "", "", "改装、加装不符合国家标准的车辆远光灯以及其他外部照明装置"⟩
theorem rule_c558358b5288_12 (e : Evidence) :
    review check_c558358b5288_12 e = .conflict ↔ conflictFacts check_c558358b5288_12 e :=
  conflict_iff check_c558358b5288_12 e
example : tests check_c558358b5288_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第三十八条（节选）　遇有恶劣天气或者重大节日、重要活动时，禁止危险货物运输车辆通过高速公路。
直接禁止行为
-/
def check_c558358b5288_38 : Rule := ⟨.direct, "遇有恶劣天气或者重大节日、重要活动时，", "", "危险货物运输车辆通过高速公路"⟩
theorem rule_c558358b5288_38 (e : Evidence) :
    review check_c558358b5288_38 e = .conflict ↔ conflictFacts check_c558358b5288_38 e :=
  conflict_iff check_c558358b5288_38 e
example : tests check_c558358b5288_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十条（节选）　黄河河道外生态补水为特定用水，不得改变用途。
直接禁止行为
-/
def check_6f6df8c23dc0_10 : Rule := ⟨.direct, "黄河河道外生态补水为特定用水，", "", "改变用途"⟩
theorem rule_6f6df8c23dc0_10 (e : Evidence) :
    review check_6f6df8c23dc0_10 e = .conflict ↔ conflictFacts check_6f6df8c23dc0_10 e :=
  conflict_iff check_6f6df8c23dc0_10 e
example : tests check_6f6df8c23dc0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十四条（节选）　在城市公共供水管网覆盖区域不得新建地下水取水工程；
直接禁止行为
-/
def check_6f6df8c23dc0_14 : Rule := ⟨.direct, "在城市公共供水管网覆盖区域", "", "新建地下水取水工程"⟩
theorem rule_6f6df8c23dc0_14 (e : Evidence) :
    review check_6f6df8c23dc0_14 e = .conflict ↔ conflictFacts check_6f6df8c23dc0_14 e :=
  conflict_iff check_6f6df8c23dc0_14 e
example : tests check_6f6df8c23dc0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
