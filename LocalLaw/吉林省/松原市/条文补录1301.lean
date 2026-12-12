import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十三条（节选）　任何单位和个人不得在公路及公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水；
直接禁止行为
-/
def check_9ba7285563b9_33 : Rule := ⟨.direct, "任何单位和个人", "", "在公路及公路用地范围内摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水"⟩
theorem rule_9ba7285563b9_33 (e : Evidence) :
    review check_9ba7285563b9_33 e = .conflict ↔ conflictFacts check_9ba7285563b9_33 e :=
  conflict_iff check_9ba7285563b9_33 e
example : tests check_9ba7285563b9_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十六条（节选）　禁止在秸秆禁烧区露天焚烧秸秆。
直接禁止行为
-/
def check_9ba7285563b9_36 : Rule := ⟨.direct, "", "", "在秸秆禁烧区露天焚烧秸秆"⟩
theorem rule_9ba7285563b9_36 (e : Evidence) :
    review check_9ba7285563b9_36 e = .conflict ↔ conflictFacts check_9ba7285563b9_36 e :=
  conflict_iff check_9ba7285563b9_36 e
example : tests check_9ba7285563b9_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第四十二条（节选）　在畜禽限养区内不得新建扩建规模化畜禽养殖场。
直接禁止行为
-/
def check_9ba7285563b9_42 : Rule := ⟨.direct, "在畜禽限养区内", "", "新建扩建规模化畜禽养殖场"⟩
theorem rule_9ba7285563b9_42 (e : Evidence) :
    review check_9ba7285563b9_42 e = .conflict ↔ conflictFacts check_9ba7285563b9_42 e :=
  conflict_iff check_9ba7285563b9_42 e
example : tests check_9ba7285563b9_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第十六条（节选）　禁止伪造、变造、转让或者买卖犬只免疫证、养犬证、智能犬牌。
直接禁止行为
-/
def check_3a41ff4b21d5_16 : Rule := ⟨.direct, "", "", "伪造、变造、转让或者买卖犬只免疫证、养犬证、智能犬牌"⟩
theorem rule_3a41ff4b21d5_16 (e : Evidence) :
    review check_3a41ff4b21d5_16 e = .conflict ↔ conflictFacts check_3a41ff4b21d5_16 e :=
  conflict_iff check_3a41ff4b21d5_16 e
example : tests check_3a41ff4b21d5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十八条（节选）　热经营企业或者受委托代收热费的单位，不得将热费与其他收费项目捆绑收费。
直接禁止行为
-/
def check_940757cafb8c_28 : Rule := ⟨.direct, "热经营企业或者受委托代收热费的单位，", "", "将热费与其他收费项目捆绑收费"⟩
theorem rule_940757cafb8c_28 (e : Evidence) :
    review check_940757cafb8c_28 e = .conflict ↔ conflictFacts check_940757cafb8c_28 e :=
  conflict_iff check_940757cafb8c_28 e
example : tests check_940757cafb8c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第二十六条（节选）　禁止将公园和广场中的亭、台、楼、阁等园林建筑改建为商业设施或者以租赁、承包、转让、出借、抵押、买断、合资、合作等形式转交营利性组织或者个人经营。
直接禁止行为
-/
def check_eabaa9c45c24_26 : Rule := ⟨.direct, "", "", "将公园和广场中的亭、台、楼、阁等园林建筑改建为商业设施或者以租赁、承包、转让、出借、抵押、买断、合资、合作等形式转交营利性组织或者个人经营"⟩
theorem rule_eabaa9c45c24_26 (e : Evidence) :
    review check_eabaa9c45c24_26 e = .conflict ↔ conflictFacts check_eabaa9c45c24_26 e :=
  conflict_iff check_eabaa9c45c24_26 e
example : tests check_eabaa9c45c24_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十四条（节选）　禁止在道路两侧及其他公共场所的护栏、电线杆、树木、绿篱、空调风箱等公共设施上晾晒衣物或者悬挂物品。
直接禁止行为
-/
def check_aa906319a45d_14 : Rule := ⟨.direct, "", "", "在道路两侧及其他公共场所的护栏、电线杆、树木、绿篱、空调风箱等公共设施上晾晒衣物或者悬挂物品"⟩
theorem rule_aa906319a45d_14 (e : Evidence) :
    review check_aa906319a45d_14 e = .conflict ↔ conflictFacts check_aa906319a45d_14 e :=
  conflict_iff check_aa906319a45d_14 e
example : tests check_aa906319a45d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十五条（节选）　禁燃区内禁止销售、燃用国家确定的高污染燃料。
直接禁止行为
-/
def check_ccb20c851112_15 : Rule := ⟨.direct, "禁燃区内", "", "销售、燃用国家确定的高污染燃料"⟩
theorem rule_ccb20c851112_15 (e : Evidence) :
    review check_ccb20c851112_15 e = .conflict ↔ conflictFacts check_ccb20c851112_15 e :=
  conflict_iff check_ccb20c851112_15 e
example : tests check_ccb20c851112_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十六条（节选）　在燃气管网和集中供热管网覆盖的地区，禁止新建、改建和扩建燃烧煤炭、重油、渣油等燃料的供热设施。
直接禁止行为
-/
def check_ccb20c851112_16 : Rule := ⟨.direct, "在燃气管网和集中供热管网覆盖的地区，", "", "新建、改建和扩建燃烧煤炭、重油、渣油等燃料的供热设施"⟩
theorem rule_ccb20c851112_16 (e : Evidence) :
    review check_ccb20c851112_16 e = .conflict ↔ conflictFacts check_ccb20c851112_16 e :=
  conflict_iff check_ccb20c851112_16 e
example : tests check_ccb20c851112_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第十八条（节选）　禁止生产、进口、销售和使用挥发性有机物含量不符合质量标准或者要求的产品。
直接禁止行为
-/
def check_ccb20c851112_18 : Rule := ⟨.direct, "", "", "生产、进口、销售和使用挥发性有机物含量不符合质量标准或者要求的产品"⟩
theorem rule_ccb20c851112_18 (e : Evidence) :
    review check_ccb20c851112_18 e = .conflict ↔ conflictFacts check_ccb20c851112_18 e :=
  conflict_iff check_ccb20c851112_18 e
example : tests check_ccb20c851112_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第二十二条（节选）　禁止生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料；
直接禁止行为
-/
def check_ccb20c851112_22 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料"⟩
theorem rule_ccb20c851112_22 (e : Evidence) :
    review check_ccb20c851112_22 e = .conflict ↔ conflictFacts check_ccb20c851112_22 e :=
  conflict_iff check_ccb20c851112_22 e
example : tests check_ccb20c851112_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第二十三条（节选）　禁止生产、进口或者销售大气污染物排放超过标准的机动车船、非道路移动机械。
直接禁止行为
-/
def check_ccb20c851112_23 : Rule := ⟨.direct, "", "", "生产、进口或者销售大气污染物排放超过标准的机动车船、非道路移动机械"⟩
theorem rule_ccb20c851112_23 (e : Evidence) :
    review check_ccb20c851112_23 e = .conflict ↔ conflictFacts check_ccb20c851112_23 e :=
  conflict_iff check_ccb20c851112_23 e
example : tests check_ccb20c851112_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十六条（节选）　禁止在城市建成区内饲养家畜家禽。
直接禁止行为
-/
def check_a3af22f897c6_26 : Rule := ⟨.direct, "", "", "在城市建成区内饲养家畜家禽"⟩
theorem rule_a3af22f897c6_26 (e : Evidence) :
    review check_a3af22f897c6_26 e = .conflict ↔ conflictFacts check_a3af22f897c6_26 e :=
  conflict_iff check_a3af22f897c6_26 e
example : tests check_a3af22f897c6_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十四条（节选）　禁止擅自关闭、闲置或者拆除生活垃圾分类运输和分类处理设施、场所。
擅自行为限制
-/
def check_ce6447a3e0bb_14 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除生活垃圾分类运输和分类处理设施、场所"⟩
theorem rule_ce6447a3e0bb_14 (e : Evidence) :
    review check_ce6447a3e0bb_14 e = .conflict ↔ conflictFacts check_ce6447a3e0bb_14 e :=
  conflict_iff check_ce6447a3e0bb_14 e
example : tests check_ce6447a3e0bb_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二十一条（节选）　禁止将已分类投放的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_ce6447a3e0bb_21 : Rule := ⟨.direct, "", "", "将已分类投放的生活垃圾混合收集、运输"⟩
theorem rule_ce6447a3e0bb_21 (e : Evidence) :
    review check_ce6447a3e0bb_21 e = .conflict ↔ conflictFacts check_ce6447a3e0bb_21 e :=
  conflict_iff check_ce6447a3e0bb_21 e
example : tests check_ce6447a3e0bb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第八条（节选）　严禁将内容运营业务外包给社会组织、社会企业等无新闻信息采编发布服务资质的单位。
直接禁止行为
-/
def check_9cefe34b2d1a_8 : Rule := ⟨.direct, "", "", "将内容运营业务外包给社会组织、社会企业等无新闻信息采编发布服务资质的单位"⟩
theorem rule_9cefe34b2d1a_8 (e : Evidence) :
    review check_9cefe34b2d1a_8 e = .conflict ↔ conflictFacts check_9cefe34b2d1a_8 e :=
  conflict_iff check_9cefe34b2d1a_8 e
example : tests check_9cefe34b2d1a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《松原市网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
原文节选
第十条（节选）　本行政区域内机关、单位、人民团体工作人员不得在互联网及其他公共信息网络或者未采取保密措施的有线和无线通信中传递涉密信息及内部敏感信息。
直接禁止行为
-/
def check_9cefe34b2d1a_10 : Rule := ⟨.direct, "本行政区域内机关、单位、人民团体工作人员", "", "在互联网及其他公共信息网络或者未采取保密措施的有线和无线通信中传递涉密信息及内部敏感信息"⟩
theorem rule_9cefe34b2d1a_10 (e : Evidence) :
    review check_9cefe34b2d1a_10 e = .conflict ↔ conflictFacts check_9cefe34b2d1a_10 e :=
  conflict_iff check_9cefe34b2d1a_10 e
example : tests check_9cefe34b2d1a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
