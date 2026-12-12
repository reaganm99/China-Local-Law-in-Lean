import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十二条（节选）　保险费用由学校举办者承担，不得向学生收取。
直接禁止行为
-/
def check_5aca8cfa0025_22 : Rule := ⟨.direct, "保险费用由学校举办者承担，", "", "向学生收取"⟩
theorem rule_5aca8cfa0025_22 (e : Evidence) :
    review check_5aca8cfa0025_22 e = .conflict ↔ conflictFacts check_5aca8cfa0025_22 e :=
  conflict_iff check_5aca8cfa0025_22 e
example : tests check_5aca8cfa0025_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十五条（节选）　统筹基金不得占用个人账户基金。
直接禁止行为
-/
def check_4f0a86bc985c_25 : Rule := ⟨.direct, "统筹基金", "", "占用个人账户基金"⟩
theorem rule_4f0a86bc985c_25 (e : Evidence) :
    review check_4f0a86bc985c_25 e = .conflict ↔ conflictFacts check_4f0a86bc985c_25 e :=
  conflict_iff check_4f0a86bc985c_25 e
example : tests check_4f0a86bc985c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第四条（节选）　公路、公路用地及公路设施受法律保护，任何单位和个人不得侵占、破坏。
直接禁止行为
-/
def check_af0f8ff53a8a_4 : Rule := ⟨.direct, "公路、公路用地及公路设施受法律保护，任何单位和个人", "", "侵占、破坏"⟩
theorem rule_af0f8ff53a8a_4 (e : Evidence) :
    review check_af0f8ff53a8a_4 e = .conflict ↔ conflictFacts check_af0f8ff53a8a_4 e :=
  conflict_iff check_af0f8ff53a8a_4 e
example : tests check_af0f8ff53a8a_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十一条（节选）　在公路两侧从事开山、采石、伐木和施工作业，不得危及公路和公路设施的安全。
直接禁止行为
-/
def check_af0f8ff53a8a_11 : Rule := ⟨.direct, "在公路两侧从事开山、采石、伐木和施工作业，", "", "危及公路和公路设施的安全"⟩
theorem rule_af0f8ff53a8a_11 (e : Evidence) :
    review check_af0f8ff53a8a_11 e = .conflict ↔ conflictFacts check_af0f8ff53a8a_11 e :=
  conflict_iff check_af0f8ff53a8a_11 e
example : tests check_af0f8ff53a8a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十六条（节选）　履带式车、铁轮车以及可能损害路面的其他运输机具，不得在铺有路面的公路上行驶；
直接禁止行为
-/
def check_af0f8ff53a8a_16 : Rule := ⟨.direct, "履带式车、铁轮车以及可能损害路面的其他运输机具，", "", "在铺有路面的公路上行驶"⟩
theorem rule_af0f8ff53a8a_16 (e : Evidence) :
    review check_af0f8ff53a8a_16 e = .conflict ↔ conflictFacts check_af0f8ff53a8a_16 e :=
  conflict_iff check_af0f8ff53a8a_16 e
example : tests check_af0f8ff53a8a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十七条（节选）　严禁乱砍乱伐、损毁、随意剔剪公路行道树和损毁公路花草绿地；
直接禁止行为
-/
def check_af0f8ff53a8a_17 : Rule := ⟨.direct, "", "", "乱砍乱伐、损毁、随意剔剪公路行道树和损毁公路花草绿地"⟩
theorem rule_af0f8ff53a8a_17 (e : Evidence) :
    review check_af0f8ff53a8a_17 e = .conflict ↔ conflictFacts check_af0f8ff53a8a_17 e :=
  conflict_iff check_af0f8ff53a8a_17 e
example : tests check_af0f8ff53a8a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十九条（节选）　公路界牌、测桩、标号志、护栏、护桩、护墙、雕塑以及养护、服务、通讯、监控等公路设施，任何单位和个人不得移动、损坏和改作他用。
直接禁止行为
-/
def check_af0f8ff53a8a_19 : Rule := ⟨.direct, "公路界牌、测桩、标号志、护栏、护桩、护墙、雕塑以及养护、服务、通讯、监控等公路设施，任何单位和个人", "", "移动、损坏和改作他用"⟩
theorem rule_af0f8ff53a8a_19 (e : Evidence) :
    review check_af0f8ff53a8a_19 e = .conflict ↔ conflictFacts check_af0f8ff53a8a_19 e :=
  conflict_iff check_af0f8ff53a8a_19 e
example : tests check_af0f8ff53a8a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二十五条（节选）　禁止在公路两侧建筑红线以内设置集市贸易市场。
直接禁止行为
-/
def check_af0f8ff53a8a_25 : Rule := ⟨.direct, "", "", "在公路两侧建筑红线以内设置集市贸易市场"⟩
theorem rule_af0f8ff53a8a_25 (e : Evidence) :
    review check_af0f8ff53a8a_25 e = .conflict ↔ conflictFacts check_af0f8ff53a8a_25 e :=
  conflict_iff check_af0f8ff53a8a_25 e
example : tests check_af0f8ff53a8a_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十一条（节选）　非经法定程序，不得随意变更。
直接禁止行为
-/
def check_d4abce5eb44e_21 : Rule := ⟨.direct, "非经法定程序，", "", "随意变更"⟩
theorem rule_d4abce5eb44e_21 (e : Evidence) :
    review check_d4abce5eb44e_21 e = .conflict ↔ conflictFacts check_d4abce5eb44e_21 e :=
  conflict_iff check_d4abce5eb44e_21 e
example : tests check_d4abce5eb44e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第七条（节选）　会计不得兼任出纳。
直接禁止行为
-/
def check_ca8aee5d1914_7 : Rule := ⟨.direct, "会计", "", "兼任出纳"⟩
theorem rule_ca8aee5d1914_7 (e : Evidence) :
    review check_ca8aee5d1914_7 e = .conflict ↔ conflictFacts check_ca8aee5d1914_7 e :=
  conflict_iff check_ca8aee5d1914_7 e
example : tests check_ca8aee5d1914_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第十四条（节选）　农村财务实行账款分管制度，非出纳人员不得经管现金。
直接禁止行为
-/
def check_ca8aee5d1914_14 : Rule := ⟨.direct, "农村财务实行账款分管制度，非出纳人员", "", "经管现金"⟩
theorem rule_ca8aee5d1914_14 (e : Evidence) :
    review check_ca8aee5d1914_14 e = .conflict ↔ conflictFacts check_ca8aee5d1914_14 e :=
  conflict_iff check_ca8aee5d1914_14 e
example : tests check_ca8aee5d1914_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第七条（节选）　禁止伪造、变造、涂改、转让人力资源中介服务许可证。
直接禁止行为
-/
def check_2dff372d98cb_7 : Rule := ⟨.direct, "", "", "伪造、变造、涂改、转让人力资源中介服务许可证"⟩
theorem rule_2dff372d98cb_7 (e : Evidence) :
    review check_2dff372d98cb_7 e = .conflict ↔ conflictFacts check_2dff372d98cb_7 e :=
  conflict_iff check_2dff372d98cb_7 e
example : tests check_2dff372d98cb_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第二十一条（节选）　医疗卫生设施规划用地上不得建设与医疗卫生无关的永久性建筑物、构筑物和其他设施。
直接禁止行为
-/
def check_2313719bf8cc_21 : Rule := ⟨.direct, "医疗卫生设施规划用地上", "", "建设与医疗卫生无关的永久性建筑物、构筑物和其他设施"⟩
theorem rule_2313719bf8cc_21 (e : Evidence) :
    review check_2313719bf8cc_21 e = .conflict ↔ conflictFacts check_2313719bf8cc_21 e :=
  conflict_iff check_2313719bf8cc_21 e
example : tests check_2313719bf8cc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十二条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_61601bbe5521_32 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_61601bbe5521_32 (e : Evidence) :
    review check_61601bbe5521_32 e = .conflict ↔ conflictFacts check_61601bbe5521_32 e :=
  conflict_iff check_61601bbe5521_32 e
example : tests check_61601bbe5521_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十六条（节选）　拆迁和重建工作不得影响或中断学校的正常教学活动。
直接禁止行为
-/
def check_8967444abba4_16 : Rule := ⟨.direct, "拆迁和重建工作", "", "影响或中断学校的正常教学活动"⟩
theorem rule_8967444abba4_16 (e : Evidence) :
    review check_8967444abba4_16 e = .conflict ↔ conflictFacts check_8967444abba4_16 e :=
  conflict_iff check_8967444abba4_16 e
example : tests check_8967444abba4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十三条（节选）　用户内部用水管道不得擅自穿越城市道路；
擅自行为限制
-/
def check_9ce0e58db64b_13 : Rule := ⟨.unilateral, "用户内部用水管道", "擅自", "穿越城市道路"⟩
theorem rule_9ce0e58db64b_13 (e : Evidence) :
    review check_9ce0e58db64b_13 e = .conflict ↔ conflictFacts check_9ce0e58db64b_13 e :=
  conflict_iff check_9ce0e58db64b_13 e
example : tests check_9ce0e58db64b_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十一条（节选）　城市公共供水用户的用水器具、再生水管道、供热管道以及使用、生产、储存有毒、有害物质等可能污染供水水质的管道和设施，不得与城市公共供水管道直接连接。
直接禁止行为
-/
def check_9ce0e58db64b_31 : Rule := ⟨.direct, "城市公共供水用户的用水器具、再生水管道、供热管道以及使用、生产、储存有毒、有害物质等可能污染供水水质的管道和设施，", "", "与城市公共供水管道直接连接"⟩
theorem rule_9ce0e58db64b_31 (e : Evidence) :
    review check_9ce0e58db64b_31 e = .conflict ↔ conflictFacts check_9ce0e58db64b_31 e :=
  conflict_iff check_9ce0e58db64b_31 e
example : tests check_9ce0e58db64b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十六条（节选）　城市公共供水用户不得对外转供水。
直接禁止行为
-/
def check_9ce0e58db64b_36 : Rule := ⟨.direct, "城市公共供水用户", "", "对外转供水"⟩
theorem rule_9ce0e58db64b_36 (e : Evidence) :
    review check_9ce0e58db64b_36 e = .conflict ↔ conflictFacts check_9ce0e58db64b_36 e :=
  conflict_iff check_9ce0e58db64b_36 e
example : tests check_9ce0e58db64b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十二条（节选）　自建设施供水管网不得擅自与城市公共供水管道连通。
擅自行为限制
-/
def check_9ce0e58db64b_42 : Rule := ⟨.unilateral, "自建设施供水管网", "擅自", "与城市公共供水管道连通"⟩
theorem rule_9ce0e58db64b_42 (e : Evidence) :
    review check_9ce0e58db64b_42 e = .conflict ↔ conflictFacts check_9ce0e58db64b_42 e :=
  conflict_iff check_9ce0e58db64b_42 e
example : tests check_9ce0e58db64b_42 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十四条（节选）　二次供水设施不得擅自与城市公共供水管道直接连通。
擅自行为限制
-/
def check_9ce0e58db64b_44 : Rule := ⟨.unilateral, "二次供水设施", "擅自", "与城市公共供水管道直接连通"⟩
theorem rule_9ce0e58db64b_44 (e : Evidence) :
    review check_9ce0e58db64b_44 e = .conflict ↔ conflictFacts check_9ce0e58db64b_44 e :=
  conflict_iff check_9ce0e58db64b_44 e
example : tests check_9ce0e58db64b_44 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十九条（节选）　城市公共汽车客运经营者依法取得的特许经营权不得转让、出租或者以承包、挂靠、联营等方式变相转让、出租。
直接禁止行为
-/
def check_30f08d120002_29 : Rule := ⟨.direct, "城市公共汽车客运经营者依法取得的特许经营权", "", "转让、出租或者以承包、挂靠、联营等方式变相转让、出租"⟩
theorem rule_30f08d120002_29 (e : Evidence) :
    review check_30f08d120002_29 e = .conflict ↔ conflictFacts check_30f08d120002_29 e :=
  conflict_iff check_30f08d120002_29 e
example : tests check_30f08d120002_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十九条（节选）　公有住宅房屋租金标准，租赁双方不得擅自提高或降低。
擅自行为限制
-/
def check_412aa4014a8c_19 : Rule := ⟨.unilateral, "公有住宅房屋租金标准，租赁双方", "擅自", "提高或降低"⟩
theorem rule_412aa4014a8c_19 (e : Evidence) :
    review check_412aa4014a8c_19 e = .conflict ↔ conflictFacts check_412aa4014a8c_19 e :=
  conflict_iff check_412aa4014a8c_19 e
example : tests check_412aa4014a8c_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十五条（节选）　无不动产权属证书的公有房屋，不得扩建、改建和翻建。
直接禁止行为
-/
def check_412aa4014a8c_35 : Rule := ⟨.direct, "无不动产权属证书的公有房屋，", "", "扩建、改建和翻建"⟩
theorem rule_412aa4014a8c_35 (e : Evidence) :
    review check_412aa4014a8c_35 e = .conflict ↔ conflictFacts check_412aa4014a8c_35 e :=
  conflict_iff check_412aa4014a8c_35 e
example : tests check_412aa4014a8c_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第九条（节选）　禁止在公共楼道、楼顶、绿地、地下室等公共区域饲养犬只。
直接禁止行为
-/
def check_09c82f26625d_9 : Rule := ⟨.direct, "", "", "在公共楼道、楼顶、绿地、地下室等公共区域饲养犬只"⟩
theorem rule_09c82f26625d_9 (e : Evidence) :
    review check_09c82f26625d_9 e = .conflict ↔ conflictFacts check_09c82f26625d_9 e :=
  conflict_iff check_09c82f26625d_9 e
example : tests check_09c82f26625d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第十四条（节选）　禁止在城市建成区内开办犬类养殖场、交易场所和举办斗犬活动。
直接禁止行为
-/
def check_09c82f26625d_14 : Rule := ⟨.direct, "", "", "在城市建成区内开办犬类养殖场、交易场所和举办斗犬活动"⟩
theorem rule_09c82f26625d_14 (e : Evidence) :
    review check_09c82f26625d_14 e = .conflict ↔ conflictFacts check_09c82f26625d_14 e :=
  conflict_iff check_09c82f26625d_14 e
example : tests check_09c82f26625d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第十六条（节选）　禁止冒用、涂改、伪造、转让、买卖养犬证和犬只标识。
直接禁止行为
-/
def check_09c82f26625d_16 : Rule := ⟨.direct, "", "", "冒用、涂改、伪造、转让、买卖养犬证和犬只标识"⟩
theorem rule_09c82f26625d_16 (e : Evidence) :
    review check_09c82f26625d_16 e = .conflict ↔ conflictFacts check_09c82f26625d_16 e :=
  conflict_iff check_09c82f26625d_16 e
example : tests check_09c82f26625d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十八条（节选）　禁止在居住区内绿地上建设建筑物、构筑物。
直接禁止行为
-/
def check_69f5f8104f3f_18 : Rule := ⟨.direct, "", "", "在居住区内绿地上建设建筑物、构筑物"⟩
theorem rule_69f5f8104f3f_18 (e : Evidence) :
    review check_69f5f8104f3f_18 e = .conflict ↔ conflictFacts check_69f5f8104f3f_18 e :=
  conflict_iff check_69f5f8104f3f_18 e
example : tests check_69f5f8104f3f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十二条（节选）　对园林景观路实行重点保护，禁止违反规划在道路绿地内开设通道。
直接禁止行为
-/
def check_69f5f8104f3f_32 : Rule := ⟨.direct, "对园林景观路实行重点保护，", "", "违反规划在道路绿地内开设通道"⟩
theorem rule_69f5f8104f3f_32 (e : Evidence) :
    review check_69f5f8104f3f_32 e = .conflict ↔ conflictFacts check_69f5f8104f3f_32 e :=
  conflict_iff check_69f5f8104f3f_32 e
example : tests check_69f5f8104f3f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十二条（节选）　临街建（构）筑物的外立面、房顶、阳台、平台、外走廊，不得堆放、吊挂有碍市容的物品。
直接禁止行为
-/
def check_6c397e3ba8c3_22 : Rule := ⟨.direct, "临街建（构）筑物的外立面、房顶、阳台、平台、外走廊，", "", "堆放、吊挂有碍市容的物品"⟩
theorem rule_6c397e3ba8c3_22 (e : Evidence) :
    review check_6c397e3ba8c3_22 e = .conflict ↔ conflictFacts check_6c397e3ba8c3_22 e :=
  conflict_iff check_6c397e3ba8c3_22 e
example : tests check_6c397e3ba8c3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十四条（节选）　禁止在沿街门面、墙体上直接书写（张贴）店名、单位名称、经营商品种类等文字。
直接禁止行为
-/
def check_6c397e3ba8c3_24 : Rule := ⟨.direct, "", "", "在沿街门面、墙体上直接书写（张贴）店名、单位名称、经营商品种类等文字"⟩
theorem rule_6c397e3ba8c3_24 (e : Evidence) :
    review check_6c397e3ba8c3_24 e = .conflict ↔ conflictFacts check_6c397e3ba8c3_24 e :=
  conflict_iff check_6c397e3ba8c3_24 e
example : tests check_6c397e3ba8c3_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第二十七条（节选）　禁止在城市道路、广场、立交桥、临街建（构）筑物、公用设施以及树木上涂写、刻画、张贴标语、宣传品及小广告等影响市容的行为。
直接禁止行为
-/
def check_6c397e3ba8c3_27 : Rule := ⟨.direct, "", "", "在城市道路、广场、立交桥、临街建（构）筑物、公用设施以及树木上涂写、刻画、张贴标语、宣传品及小广告等影响市容的行为"⟩
theorem rule_6c397e3ba8c3_27 (e : Evidence) :
    review check_6c397e3ba8c3_27 e = .conflict ↔ conflictFacts check_6c397e3ba8c3_27 e :=
  conflict_iff check_6c397e3ba8c3_27 e
example : tests check_6c397e3ba8c3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十五条（节选）　严禁将建筑垃圾、有毒有害垃圾混入生活垃圾。
直接禁止行为
-/
def check_6c397e3ba8c3_35 : Rule := ⟨.direct, "", "", "将建筑垃圾、有毒有害垃圾混入生活垃圾"⟩
theorem rule_6c397e3ba8c3_35 (e : Evidence) :
    review check_6c397e3ba8c3_35 e = .conflict ↔ conflictFacts check_6c397e3ba8c3_35 e :=
  conflict_iff check_6c397e3ba8c3_35 e
example : tests check_6c397e3ba8c3_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四十六条（节选）　禁止擅自关闭、闲置、拆除环境卫生设施、场所。
擅自行为限制
-/
def check_6c397e3ba8c3_46 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置、拆除环境卫生设施、场所"⟩
theorem rule_6c397e3ba8c3_46 (e : Evidence) :
    review check_6c397e3ba8c3_46 e = .conflict ↔ conflictFacts check_6c397e3ba8c3_46 e :=
  conflict_iff check_6c397e3ba8c3_46 e
example : tests check_6c397e3ba8c3_46 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三条（节选）　禁止损害国家利益、社会公共利益和他人的合法权益。
直接禁止行为
-/
def check_1f60d6f30c91_3 : Rule := ⟨.direct, "", "", "损害国家利益、社会公共利益和他人的合法权益"⟩
theorem rule_1f60d6f30c91_3 (e : Evidence) :
    review check_1f60d6f30c91_3 e = .conflict ↔ conflictFacts check_1f60d6f30c91_3 e :=
  conflict_iff check_1f60d6f30c91_3 e
example : tests check_1f60d6f30c91_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二十九条（节选）　禁止中介机构代售保障性住房。
直接禁止行为
-/
def check_5ff23682b654_29 : Rule := ⟨.direct, "", "", "中介机构代售保障性住房"⟩
theorem rule_5ff23682b654_29 (e : Evidence) :
    review check_5ff23682b654_29 e = .conflict ↔ conflictFacts check_5ff23682b654_29 e :=
  conflict_iff check_5ff23682b654_29 e
example : tests check_5ff23682b654_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十一条（节选）　不得擅自拆除、改装电动自行车、残疾人机动轮椅车限速装置或者实施其他影响限速行为。
擅自行为限制
-/
def check_aa2dbb1b1725_21 : Rule := ⟨.unilateral, "", "擅自", "拆除、改装电动自行车、残疾人机动轮椅车限速装置或者实施其他影响限速行为"⟩
theorem rule_aa2dbb1b1725_21 (e : Evidence) :
    review check_aa2dbb1b1725_21 e = .conflict ↔ conflictFacts check_aa2dbb1b1725_21 e :=
  conflict_iff check_aa2dbb1b1725_21 e
example : tests check_aa2dbb1b1725_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十七条（节选）　禁止伪造、变造、买卖、转借、转让或者使用伪造、变造、转借、转让、作废的由公安机关交通管理部门核发的通行证件。
直接禁止行为
-/
def check_aa2dbb1b1725_27 : Rule := ⟨.direct, "", "", "伪造、变造、买卖、转借、转让或者使用伪造、变造、转借、转让、作废的由公安机关交通管理部门核发的通行证件"⟩
theorem rule_aa2dbb1b1725_27 (e : Evidence) :
    review check_aa2dbb1b1725_27 e = .conflict ↔ conflictFacts check_aa2dbb1b1725_27 e :=
  conflict_iff check_aa2dbb1b1725_27 e
example : tests check_aa2dbb1b1725_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十八条（节选）　在城市禁鸣区内禁止机动车鸣喇叭。
直接禁止行为
-/
def check_aa2dbb1b1725_28 : Rule := ⟨.direct, "在城市禁鸣区内", "", "机动车鸣喇叭"⟩
theorem rule_aa2dbb1b1725_28 (e : Evidence) :
    review check_aa2dbb1b1725_28 e = .conflict ↔ conflictFacts check_aa2dbb1b1725_28 e :=
  conflict_iff check_aa2dbb1b1725_28 e
example : tests check_aa2dbb1b1725_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十九条（节选）　驾驶机动车不得在道路上竞逐或者故意围堵正常行驶的车辆。
直接禁止行为
-/
def check_aa2dbb1b1725_29 : Rule := ⟨.direct, "驾驶机动车", "", "在道路上竞逐或者故意围堵正常行驶的车辆"⟩
theorem rule_aa2dbb1b1725_29 (e : Evidence) :
    review check_aa2dbb1b1725_29 e = .conflict ↔ conflictFacts check_aa2dbb1b1725_29 e :=
  conflict_iff check_aa2dbb1b1725_29 e
example : tests check_aa2dbb1b1725_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十七条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_9879d3c21ec6_27 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_9879d3c21ec6_27 (e : Evidence) :
    review check_9879d3c21ec6_27 e = .conflict ↔ conflictFacts check_9879d3c21ec6_27 e :=
  conflict_iff check_9879d3c21ec6_27 e
example : tests check_9879d3c21ec6_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十五条（节选）　禁止生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂。
直接禁止行为
-/
def check_9879d3c21ec6_35 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_9879d3c21ec6_35 (e : Evidence) :
    review check_9879d3c21ec6_35 e = .conflict ↔ conflictFacts check_9879d3c21ec6_35 e :=
  conflict_iff check_9879d3c21ec6_35 e
example : tests check_9879d3c21ec6_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十九条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_9879d3c21ec6_49 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_9879d3c21ec6_49 (e : Evidence) :
    review check_9879d3c21ec6_49 e = .conflict ↔ conflictFacts check_9879d3c21ec6_49 e :=
  conflict_iff check_9879d3c21ec6_49 e
example : tests check_9879d3c21ec6_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五十一条（节选）　居民住宅楼内、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，禁止新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_9879d3c21ec6_51 : Rule := ⟨.direct, "居民住宅楼内、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，", "", "新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_9879d3c21ec6_51 (e : Evidence) :
    review check_9879d3c21ec6_51 e = .conflict ↔ conflictFacts check_9879d3c21ec6_51 e :=
  conflict_iff check_9879d3c21ec6_51 e
example : tests check_9879d3c21ec6_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二条（节选）　任何单位、组织和个人不得阻挠和限制。
直接禁止行为
-/
def check_f4fa7755f77a_2 : Rule := ⟨.direct, "任何单位、组织和个人", "", "阻挠和限制"⟩
theorem rule_f4fa7755f77a_2 (e : Evidence) :
    review check_f4fa7755f77a_2 e = .conflict ↔ conflictFacts check_f4fa7755f77a_2 e :=
  conflict_iff check_f4fa7755f77a_2 e
example : tests check_f4fa7755f77a_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三条（节选）　任何单位、组织和个人都不得侵犯工会的合法权益。
直接禁止行为
-/
def check_f4fa7755f77a_3 : Rule := ⟨.direct, "任何单位、组织和个人都", "", "侵犯工会的合法权益"⟩
theorem rule_f4fa7755f77a_3 (e : Evidence) :
    review check_f4fa7755f77a_3 e = .conflict ↔ conflictFacts check_f4fa7755f77a_3 e :=
  conflict_iff check_f4fa7755f77a_3 e
example : tests check_f4fa7755f77a_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第四十一条（节选）　工会所有的财产、经费和国家拨给工会使用的不动产，任何单位、组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_f4fa7755f77a_41 : Rule := ⟨.direct, "工会所有的财产、经费和国家拨给工会使用的不动产，任何单位、组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_f4fa7755f77a_41 (e : Evidence) :
    review check_f4fa7755f77a_41 e = .conflict ↔ conflictFacts check_f4fa7755f77a_41 e :=
  conflict_iff check_f4fa7755f77a_41 e
example : tests check_f4fa7755f77a_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十三条（节选）　禁止伪造、涂改、转借出租汽车经营资格证、车辆运营证和驾驶员客运资格证。
直接禁止行为
-/
def check_ab3eb89e0c19_13 : Rule := ⟨.direct, "", "", "伪造、涂改、转借出租汽车经营资格证、车辆运营证和驾驶员客运资格证"⟩
theorem rule_ab3eb89e0c19_13 (e : Evidence) :
    review check_ab3eb89e0c19_13 e = .conflict ↔ conflictFacts check_ab3eb89e0c19_13 e :=
  conflict_iff check_ab3eb89e0c19_13 e
example : tests check_ab3eb89e0c19_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十九条（节选）　客运出租汽车经营者及驾驶员，不得将营运车辆转借营运。
直接禁止行为
-/
def check_ab3eb89e0c19_19 : Rule := ⟨.direct, "客运出租汽车经营者及驾驶员，", "", "将营运车辆转借营运"⟩
theorem rule_ab3eb89e0c19_19 (e : Evidence) :
    review check_ab3eb89e0c19_19 e = .conflict ↔ conflictFacts check_ab3eb89e0c19_19 e :=
  conflict_iff check_ab3eb89e0c19_19 e
example : tests check_ab3eb89e0c19_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十条（节选）　不得以多收费为目的绕道行驶；
直接禁止行为
-/
def check_ab3eb89e0c19_20 : Rule := ⟨.direct, "", "", "以多收费为目的绕道行驶"⟩
theorem rule_ab3eb89e0c19_20 (e : Evidence) :
    review check_ab3eb89e0c19_20 e = .conflict ↔ conflictFacts check_ab3eb89e0c19_20 e :=
  conflict_iff check_ab3eb89e0c19_20 e
example : tests check_ab3eb89e0c19_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十三条（节选）　客运出租汽车不得在快车道和禁停路段调头、上下乘客。
直接禁止行为
-/
def check_ab3eb89e0c19_23 : Rule := ⟨.direct, "客运出租汽车", "", "在快车道和禁停路段调头、上下乘客"⟩
theorem rule_ab3eb89e0c19_23 (e : Evidence) :
    review check_ab3eb89e0c19_23 e = .conflict ↔ conflictFacts check_ab3eb89e0c19_23 e :=
  conflict_iff check_ab3eb89e0c19_23 e
example : tests check_ab3eb89e0c19_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十六条（节选）　严禁擅自拆卸、调整或故意损坏计价器。
擅自行为限制
-/
def check_ab3eb89e0c19_26 : Rule := ⟨.unilateral, "", "擅自", "拆卸、调整或故意损坏计价器"⟩
theorem rule_ab3eb89e0c19_26 (e : Evidence) :
    review check_ab3eb89e0c19_26 e = .conflict ↔ conflictFacts check_ab3eb89e0c19_26 e :=
  conflict_iff check_ab3eb89e0c19_26 e
example : tests check_ab3eb89e0c19_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第二十七条（节选）　禁止伪造、转借、倒卖客运票据。
直接禁止行为
-/
def check_ab3eb89e0c19_27 : Rule := ⟨.direct, "", "", "伪造、转借、倒卖客运票据"⟩
theorem rule_ab3eb89e0c19_27 (e : Evidence) :
    review check_ab3eb89e0c19_27 e = .conflict ↔ conflictFacts check_ab3eb89e0c19_27 e :=
  conflict_iff check_ab3eb89e0c19_27 e
example : tests check_ab3eb89e0c19_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第十一条（节选）　在滨河公园内禁止新建非公园设施。
直接禁止行为
-/
def check_2e5743afd033_11 : Rule := ⟨.direct, "在滨河公园内", "", "新建非公园设施"⟩
theorem rule_2e5743afd033_11 (e : Evidence) :
    review check_2e5743afd033_11 e = .conflict ↔ conflictFacts check_2e5743afd033_11 e :=
  conflict_iff check_2e5743afd033_11 e
example : tests check_2e5743afd033_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第十八条（节选）　禁止向滨河公园内排放污水、倾倒垃圾和其他废弃物。
直接禁止行为
-/
def check_2e5743afd033_18 : Rule := ⟨.direct, "", "", "向滨河公园内排放污水、倾倒垃圾和其他废弃物"⟩
theorem rule_2e5743afd033_18 (e : Evidence) :
    review check_2e5743afd033_18 e = .conflict ↔ conflictFacts check_2e5743afd033_18 e :=
  conflict_iff check_2e5743afd033_18 e
example : tests check_2e5743afd033_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十一条（节选）　禁止破坏、占用人行道。
直接禁止行为
-/
def check_2e5743afd033_21 : Rule := ⟨.direct, "", "", "破坏、占用人行道"⟩
theorem rule_2e5743afd033_21 (e : Evidence) :
    review check_2e5743afd033_21 e = .conflict ↔ conflictFacts check_2e5743afd033_21 e :=
  conflict_iff check_2e5743afd033_21 e
example : tests check_2e5743afd033_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十四条（节选）　在滨河公园内禁止开办各类交易市场。
直接禁止行为
-/
def check_2e5743afd033_24 : Rule := ⟨.direct, "在滨河公园内", "", "开办各类交易市场"⟩
theorem rule_2e5743afd033_24 (e : Evidence) :
    review check_2e5743afd033_24 e = .conflict ↔ conflictFacts check_2e5743afd033_24 e :=
  conflict_iff check_2e5743afd033_24 e
example : tests check_2e5743afd033_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十九条（节选）　禁止占用公园绿地。
直接禁止行为
-/
def check_2e5743afd033_29 : Rule := ⟨.direct, "", "", "占用公园绿地"⟩
theorem rule_2e5743afd033_29 (e : Evidence) :
    review check_2e5743afd033_29 e = .conflict ↔ conflictFacts check_2e5743afd033_29 e :=
  conflict_iff check_2e5743afd033_29 e
example : tests check_2e5743afd033_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三十五条（节选）　禁止擅自在滨河公园内设置广告。
擅自行为限制
-/
def check_2e5743afd033_35 : Rule := ⟨.unilateral, "", "擅自", "在滨河公园内设置广告"⟩
theorem rule_2e5743afd033_35 (e : Evidence) :
    review check_2e5743afd033_35 e = .conflict ↔ conflictFacts check_2e5743afd033_35 e :=
  conflict_iff check_2e5743afd033_35 e
example : tests check_2e5743afd033_35 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十二条（节选）　在城市道路范围内禁止建设停车场；
直接禁止行为
-/
def check_dacd27a390c5_12 : Rule := ⟨.direct, "在城市道路范围内", "", "建设停车场"⟩
theorem rule_dacd27a390c5_12 (e : Evidence) :
    review check_dacd27a390c5_12 e = .conflict ↔ conflictFacts check_dacd27a390c5_12 e :=
  conflict_iff check_dacd27a390c5_12 e
example : tests check_dacd27a390c5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十条（节选）　河道及其保护区内的防洪设施、公用设施及其他构筑物，不得擅自拆卸、移动和损坏。
擅自行为限制
-/
def check_dacd27a390c5_40 : Rule := ⟨.unilateral, "河道及其保护区内的防洪设施、公用设施及其他构筑物，", "擅自", "拆卸、移动和损坏"⟩
theorem rule_dacd27a390c5_40 (e : Evidence) :
    review check_dacd27a390c5_40 e = .conflict ↔ conflictFacts check_dacd27a390c5_40 e :=
  conflict_iff check_dacd27a390c5_40 e
example : tests check_dacd27a390c5_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四十一条（节选）　在河道堤岸上存放的抢险防汛物资，禁止擅自动用、转让和损坏。
擅自行为限制
-/
def check_dacd27a390c5_41 : Rule := ⟨.unilateral, "在河道堤岸上存放的抢险防汛物资，", "擅自", "动用、转让和损坏"⟩
theorem rule_dacd27a390c5_41 (e : Evidence) :
    review check_dacd27a390c5_41 e = .conflict ↔ conflictFacts check_dacd27a390c5_41 e :=
  conflict_iff check_dacd27a390c5_41 e
example : tests check_dacd27a390c5_41 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三条（节选）　禁止以任何形式扰乱建筑市场秩序。
直接禁止行为
-/
def check_3cff60a6dfe5_3 : Rule := ⟨.direct, "", "", "以任何形式扰乱建筑市场秩序"⟩
theorem rule_3cff60a6dfe5_3 (e : Evidence) :
    review check_3cff60a6dfe5_3 e = .conflict ↔ conflictFacts check_3cff60a6dfe5_3 e :=
  conflict_iff check_3cff60a6dfe5_3 e
example : tests check_3cff60a6dfe5_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第十四条（节选）　在户外广告禁设区和严控区内，不得利用临街玻璃设置户外广告和招牌。
直接禁止行为
-/
def check_f317c6cba3f7_14 : Rule := ⟨.direct, "在户外广告禁设区和严控区内，", "", "利用临街玻璃设置户外广告和招牌"⟩
theorem rule_f317c6cba3f7_14 (e : Evidence) :
    review check_f317c6cba3f7_14 e = .conflict ↔ conflictFacts check_f317c6cba3f7_14 e :=
  conflict_iff check_f317c6cba3f7_14 e
example : tests check_f317c6cba3f7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十九条（节选）　教育督导机构和督学在教育督导中不得妨碍正常的教育、教学活动。
直接禁止行为
-/
def check_e4da6c259e93_19 : Rule := ⟨.direct, "教育督导机构和督学在教育督导中", "", "妨碍正常的教育、教学活动"⟩
theorem rule_e4da6c259e93_19 (e : Evidence) :
    review check_e4da6c259e93_19 e = .conflict ↔ conflictFacts check_e4da6c259e93_19 e :=
  conflict_iff check_e4da6c259e93_19 e
example : tests check_e4da6c259e93_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十六条（节选）　在未设停放地点的区域停放，不得妨碍其他车辆、行人通行。
直接禁止行为
-/
def check_e743afd45c70_16 : Rule := ⟨.direct, "在未设停放地点的区域停放，", "", "妨碍其他车辆、行人通行"⟩
theorem rule_e743afd45c70_16 (e : Evidence) :
    review check_e743afd45c70_16 e = .conflict ↔ conflictFacts check_e743afd45c70_16 e :=
  conflict_iff check_e743afd45c70_16 e
example : tests check_e743afd45c70_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十三条（节选）　严禁伪造、涂改、转借、买卖机动车维修经营许可证。
直接禁止行为
-/
def check_cb80a7714523_13 : Rule := ⟨.direct, "", "", "伪造、涂改、转借、买卖机动车维修经营许可证"⟩
theorem rule_cb80a7714523_13 (e : Evidence) :
    review check_cb80a7714523_13 e = .conflict ↔ conflictFacts check_cb80a7714523_13 e :=
  conflict_iff check_cb80a7714523_13 e
example : tests check_cb80a7714523_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十八条（节选）　其他任何组织和个人不得向社会发布预警信号。
直接禁止行为
-/
def check_9eb365395497_18 : Rule := ⟨.direct, "其他任何组织和个人", "", "向社会发布预警信号"⟩
theorem rule_9eb365395497_18 (e : Evidence) :
    review check_9eb365395497_18 e = .conflict ↔ conflictFacts check_9eb365395497_18 e :=
  conflict_iff check_9eb365395497_18 e
example : tests check_9eb365395497_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第九条（节选）　禁止恢复、建立宗族墓地；
直接禁止行为
-/
def check_4793a41b5594_9 : Rule := ⟨.direct, "", "", "恢复、建立宗族墓地"⟩
theorem rule_4793a41b5594_9 (e : Evidence) :
    review check_4793a41b5594_9 e = .conflict ↔ conflictFacts check_4793a41b5594_9 e :=
  conflict_iff check_4793a41b5594_9 e
example : tests check_4793a41b5594_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十六条（节选）　禁止生产、经营冥币、纸扎实物等丧葬迷信用品和木（石）棺等土葬用品。
直接禁止行为
-/
def check_4793a41b5594_26 : Rule := ⟨.direct, "", "", "生产、经营冥币、纸扎实物等丧葬迷信用品和木（石）棺等土葬用品"⟩
theorem rule_4793a41b5594_26 (e : Evidence) :
    review check_4793a41b5594_26 e = .conflict ↔ conflictFacts check_4793a41b5594_26 e :=
  conflict_iff check_4793a41b5594_26 e
example : tests check_4793a41b5594_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十七条（节选）　禁止在城市街道、居民住宅区等公共场所停放遗体、搭设灵棚、摆设花圈、播放或者吹奏哀乐、抛撒或者焚烧冥币纸钱等。
直接禁止行为
-/
def check_4793a41b5594_27 : Rule := ⟨.direct, "", "", "在城市街道、居民住宅区等公共场所停放遗体、搭设灵棚、摆设花圈、播放或者吹奏哀乐、抛撒或者焚烧冥币纸钱等"⟩
theorem rule_4793a41b5594_27 (e : Evidence) :
    review check_4793a41b5594_27 e = .conflict ↔ conflictFacts check_4793a41b5594_27 e :=
  conflict_iff check_4793a41b5594_27 e
example : tests check_4793a41b5594_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十八条（节选）　禁止在丧葬活动中从事定阴阳、看风水、扎纸活等封建迷信活动。
直接禁止行为
-/
def check_4793a41b5594_28 : Rule := ⟨.direct, "", "", "在丧葬活动中从事定阴阳、看风水、扎纸活等封建迷信活动"⟩
theorem rule_4793a41b5594_28 (e : Evidence) :
    review check_4793a41b5594_28 e = .conflict ↔ conflictFacts check_4793a41b5594_28 e :=
  conflict_iff check_4793a41b5594_28 e
example : tests check_4793a41b5594_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十六条（节选）　生产、储存、经营场所不得违规使用易燃、可燃夹芯材料彩钢板作为建筑材料。
直接禁止行为
-/
def check_7c90de807578_16 : Rule := ⟨.direct, "生产、储存、经营场所", "", "违规使用易燃、可燃夹芯材料彩钢板作为建筑材料"⟩
theorem rule_7c90de807578_16 (e : Evidence) :
    review check_7c90de807578_16 e = .conflict ↔ conflictFacts check_7c90de807578_16 e :=
  conflict_iff check_7c90de807578_16 e
example : tests check_7c90de807578_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十条（节选）　禁止在住宅建筑的公共走道、安全出口、楼梯间、门厅停放电动车辆或者为其充电。
直接禁止行为
-/
def check_7c90de807578_20 : Rule := ⟨.direct, "", "", "在住宅建筑的公共走道、安全出口、楼梯间、门厅停放电动车辆或者为其充电"⟩
theorem rule_7c90de807578_20 (e : Evidence) :
    review check_7c90de807578_20 e = .conflict ↔ conflictFacts check_7c90de807578_20 e :=
  conflict_iff check_7c90de807578_20 e
example : tests check_7c90de807578_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第六条（节选）　涉案物品价格鉴证机构不得从事社会中介价格鉴证业务。
直接禁止行为
-/
def check_0db41c3d6b38_6 : Rule := ⟨.direct, "涉案物品价格鉴证机构", "", "从事社会中介价格鉴证业务"⟩
theorem rule_0db41c3d6b38_6 (e : Evidence) :
    review check_0db41c3d6b38_6 e = .conflict ↔ conflictFacts check_0db41c3d6b38_6 e :=
  conflict_iff check_0db41c3d6b38_6 e
example : tests check_0db41c3d6b38_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第十三条（节选）　在管道天然气、管道人工煤气建成区内，不得新建、扩建管道液化气。
直接禁止行为
-/
def check_c436ee3d9097_13 : Rule := ⟨.direct, "在管道天然气、管道人工煤气建成区内，", "", "新建、扩建管道液化气"⟩
theorem rule_c436ee3d9097_13 (e : Evidence) :
    review check_c436ee3d9097_13 e = .conflict ↔ conflictFacts check_c436ee3d9097_13 e :=
  conflict_iff check_c436ee3d9097_13 e
example : tests check_c436ee3d9097_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十六条（节选）　禁止盗用、转供管道燃气。
直接禁止行为
-/
def check_c436ee3d9097_26 : Rule := ⟨.direct, "", "", "盗用、转供管道燃气"⟩
theorem rule_c436ee3d9097_26 (e : Evidence) :
    review check_c436ee3d9097_26 e = .conflict ↔ conflictFacts check_c436ee3d9097_26 e :=
  conflict_iff check_c436ee3d9097_26 e
example : tests check_c436ee3d9097_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十七条（节选）　禁止擅自开启计量检定机构加封的燃气计量装置封印。
擅自行为限制
-/
def check_c436ee3d9097_27 : Rule := ⟨.unilateral, "", "擅自", "开启计量检定机构加封的燃气计量装置封印"⟩
theorem rule_c436ee3d9097_27 (e : Evidence) :
    review check_c436ee3d9097_27 e = .conflict ↔ conflictFacts check_c436ee3d9097_27 e :=
  conflict_iff check_c436ee3d9097_27 e
example : tests check_c436ee3d9097_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十一条（节选）　建设单位制定的临时管理规约，不得侵害物业买受人的合法权益。
直接禁止行为
-/
def check_b41c2e8766ba_31 : Rule := ⟨.direct, "建设单位制定的临时管理规约，", "", "侵害物业买受人的合法权益"⟩
theorem rule_b41c2e8766ba_31 (e : Evidence) :
    review check_b41c2e8766ba_31 e = .conflict ↔ conflictFacts check_b41c2e8766ba_31 e :=
  conflict_iff check_b41c2e8766ba_31 e
example : tests check_b41c2e8766ba_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十六条（节选）　禁止破坏、移动、拆除保护标志和警示牌。
直接禁止行为
-/
def check_ffd240a1b87f_26 : Rule := ⟨.direct, "", "", "破坏、移动、拆除保护标志和警示牌"⟩
theorem rule_ffd240a1b87f_26 (e : Evidence) :
    review check_ffd240a1b87f_26 e = .conflict ↔ conflictFacts check_ffd240a1b87f_26 e :=
  conflict_iff check_ffd240a1b87f_26 e
example : tests check_ffd240a1b87f_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十一条（节选）　禁止侵犯探矿权人的合法探矿权和财产权。
直接禁止行为
-/
def check_6360480652f7_11 : Rule := ⟨.direct, "", "", "侵犯探矿权人的合法探矿权和财产权"⟩
theorem rule_6360480652f7_11 (e : Evidence) :
    review check_6360480652f7_11 e = .conflict ↔ conflictFacts check_6360480652f7_11 e :=
  conflict_iff check_6360480652f7_11 e
example : tests check_6360480652f7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十二条（节选）　禁止无证采矿。
直接禁止行为
-/
def check_6360480652f7_12 : Rule := ⟨.direct, "", "", "无证采矿"⟩
theorem rule_6360480652f7_12 (e : Evidence) :
    review check_6360480652f7_12 e = .conflict ↔ conflictFacts check_6360480652f7_12 e :=
  conflict_iff check_6360480652f7_12 e
example : tests check_6360480652f7_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二十七条（节选）　禁止采用污染严重、耗能高、浪费资源、安全隐患多的方法生产、加工矿产品。
直接禁止行为
-/
def check_6360480652f7_27 : Rule := ⟨.direct, "", "", "采用污染严重、耗能高、浪费资源、安全隐患多的方法生产、加工矿产品"⟩
theorem rule_6360480652f7_27 (e : Evidence) :
    review check_6360480652f7_27 e = .conflict ↔ conflictFacts check_6360480652f7_27 e :=
  conflict_iff check_6360480652f7_27 e
example : tests check_6360480652f7_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十一条（节选）　禁止以科学为名从事封建迷信、反科学、伪科学活动。
直接禁止行为
-/
def check_0ed205d25778_11 : Rule := ⟨.direct, "", "", "以科学为名从事封建迷信、反科学、伪科学活动"⟩
theorem rule_0ed205d25778_11 (e : Evidence) :
    review check_0ed205d25778_11 e = .conflict ↔ conflictFacts check_0ed205d25778_11 e :=
  conflict_iff check_0ed205d25778_11 e
example : tests check_0ed205d25778_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十七条（节选）　各级人民政府投资兴建的科普场所、设施，禁止出租、出借或者以其他形式改变场所设施的使用性质。
直接禁止行为
-/
def check_0ed205d25778_27 : Rule := ⟨.direct, "各级人民政府投资兴建的科普场所、设施，", "", "出租、出借或者以其他形式改变场所设施的使用性质"⟩
theorem rule_0ed205d25778_27 (e : Evidence) :
    review check_0ed205d25778_27 e = .conflict ↔ conflictFacts check_0ed205d25778_27 e :=
  conflict_iff check_0ed205d25778_27 e
example : tests check_0ed205d25778_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十八条（节选）　禁止实行生活用水包费制。
直接禁止行为
-/
def check_93431f97273a_28 : Rule := ⟨.direct, "", "", "实行生活用水包费制"⟩
theorem rule_93431f97273a_28 (e : Evidence) :
    review check_93431f97273a_28 e = .conflict ↔ conflictFacts check_93431f97273a_28 e :=
  conflict_iff check_93431f97273a_28 e
example : tests check_93431f97273a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十九条（节选）　禁止用自来水进行水产养殖和农业灌溉。
直接禁止行为
-/
def check_93431f97273a_29 : Rule := ⟨.direct, "", "", "用自来水进行水产养殖和农业灌溉"⟩
theorem rule_93431f97273a_29 (e : Evidence) :
    review check_93431f97273a_29 e = .conflict ↔ conflictFacts check_93431f97273a_29 e :=
  conflict_iff check_93431f97273a_29 e
example : tests check_93431f97273a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第三条（节选）　未经许可不得从事客运经营。
须事先办理手续
-/
def check_655318b15074_3 : Rule := ⟨.prior .procedure, "未经许可", "未经许可", "从事客运经营"⟩
theorem rule_655318b15074_3 (e : Evidence) :
    review check_655318b15074_3 e = .conflict ↔ conflictFacts check_655318b15074_3 e :=
  conflict_iff check_655318b15074_3 e
example : tests check_655318b15074_3 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第四条（节选）　禁止利用电动自行车、机（电）动摩托车、三轮车、老年代步车等车辆从事客运经营。
直接禁止行为
-/
def check_655318b15074_4 : Rule := ⟨.direct, "", "", "利用电动自行车、机（电）动摩托车、三轮车、老年代步车等车辆从事客运经营"⟩
theorem rule_655318b15074_4 (e : Evidence) :
    review check_655318b15074_4 e = .conflict ↔ conflictFacts check_655318b15074_4 e :=
  conflict_iff check_655318b15074_4 e
example : tests check_655318b15074_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十条（节选）　禁止损毁贾鲁河干流堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施。
直接禁止行为
-/
def check_630ed554cab9_30 : Rule := ⟨.direct, "", "", "损毁贾鲁河干流堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施"⟩
theorem rule_630ed554cab9_30 (e : Evidence) :
    review check_630ed554cab9_30 e = .conflict ↔ conflictFacts check_630ed554cab9_30 e :=
  conflict_iff check_630ed554cab9_30 e
example : tests check_630ed554cab9_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第二十九条（节选）　任何人不得胁迫、欺骗他人参加或者阻拦他人中途退出违背本人意愿的集会、游行、示威。
直接禁止行为
-/
def check_7acf1d803c0b_29 : Rule := ⟨.direct, "任何人", "", "胁迫、欺骗他人参加或者阻拦他人中途退出违背本人意愿的集会、游行、示威"⟩
theorem rule_7acf1d803c0b_29 (e : Evidence) :
    review check_7acf1d803c0b_29 e = .conflict ↔ conflictFacts check_7acf1d803c0b_29 e :=
  conflict_iff check_7acf1d803c0b_29 e
example : tests check_7acf1d803c0b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十五条（节选）　外国人未经主管机关批准，不得参加本市公民举行的集会、游行、示威。
须事先取得批准
-/
def check_7acf1d803c0b_35 : Rule := ⟨.prior .approval, "外国人未经主管机关批准，", "未经主管机关批准", "参加本市公民举行的集会、游行、示威"⟩
theorem rule_7acf1d803c0b_35 (e : Evidence) :
    review check_7acf1d803c0b_35 e = .conflict ↔ conflictFacts check_7acf1d803c0b_35 e :=
  conflict_iff check_7acf1d803c0b_35 e
example : tests check_7acf1d803c0b_35 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
