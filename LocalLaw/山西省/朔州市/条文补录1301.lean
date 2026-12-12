import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第十九条（节选）　不得伪造、变造、涂改、冒用、转让、买卖养犬管理相关证件。
直接禁止行为
-/
def check_764cad82d8c7_19 : Rule := ⟨.direct, "", "", "伪造、变造、涂改、冒用、转让、买卖养犬管理相关证件"⟩
theorem rule_764cad82d8c7_19 (e : Evidence) :
    review check_764cad82d8c7_19 e = .conflict ↔ conflictFacts check_764cad82d8c7_19 e :=
  conflict_iff check_764cad82d8c7_19 e
example : tests check_764cad82d8c7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十五条（节选）　禁止在楼道、通道、公寓、集体宿舍、小区院内等公共空间饲养犬只。
直接禁止行为
-/
def check_764cad82d8c7_25 : Rule := ⟨.direct, "", "", "在楼道、通道、公寓、集体宿舍、小区院内等公共空间饲养犬只"⟩
theorem rule_764cad82d8c7_25 (e : Evidence) :
    review check_764cad82d8c7_25 e = .conflict ↔ conflictFacts check_764cad82d8c7_25 e :=
  conflict_iff check_764cad82d8c7_25 e
example : tests check_764cad82d8c7_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十五条（节选）　未通过竣工验收的农村自建房不得用于经营活动。
直接禁止行为
-/
def check_32cec86be6e9_25 : Rule := ⟨.direct, "未通过竣工验收的农村自建房", "", "用于经营活动"⟩
theorem rule_32cec86be6e9_25 (e : Evidence) :
    review check_32cec86be6e9_25 e = .conflict ↔ conflictFacts check_32cec86be6e9_25 e :=
  conflict_iff check_32cec86be6e9_25 e
example : tests check_32cec86be6e9_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第十一条（节选）　禁止随意倾倒、抛撒、堆放或者焚烧生活垃圾。
直接禁止行为
-/
def check_266a91480f88_11 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放或者焚烧生活垃圾"⟩
theorem rule_266a91480f88_11 (e : Evidence) :
    review check_266a91480f88_11 e = .conflict ↔ conflictFacts check_266a91480f88_11 e :=
  conflict_iff check_266a91480f88_11 e
example : tests check_266a91480f88_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第十五条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_65fbfef5b1cd_15 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_65fbfef5b1cd_15 (e : Evidence) :
    review check_65fbfef5b1cd_15 e = .conflict ↔ conflictFacts check_65fbfef5b1cd_15 e :=
  conflict_iff check_65fbfef5b1cd_15 e
example : tests check_65fbfef5b1cd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十一条（节选）　机动车所有者或者使用者不得擅自改装、拆除、停用排气污染防治装置。
擅自行为限制
-/
def check_65fbfef5b1cd_21 : Rule := ⟨.unilateral, "机动车所有者或者使用者", "擅自", "改装、拆除、停用排气污染防治装置"⟩
theorem rule_65fbfef5b1cd_21 (e : Evidence) :
    review check_65fbfef5b1cd_21 e = .conflict ↔ conflictFacts check_65fbfef5b1cd_21 e :=
  conflict_iff check_65fbfef5b1cd_21 e
example : tests check_65fbfef5b1cd_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三十条（节选）　禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_65fbfef5b1cd_30 : Rule := ⟨.direct, "", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_65fbfef5b1cd_30 (e : Evidence) :
    review check_65fbfef5b1cd_30 e = .conflict ↔ conflictFacts check_65fbfef5b1cd_30 e :=
  conflict_iff check_65fbfef5b1cd_30 e
example : tests check_65fbfef5b1cd_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三十一条（节选）　禁止露天焚烧秸秆、落叶、荒草等产生烟尘的物质。
直接禁止行为
-/
def check_65fbfef5b1cd_31 : Rule := ⟨.direct, "", "", "露天焚烧秸秆、落叶、荒草等产生烟尘的物质"⟩
theorem rule_65fbfef5b1cd_31 (e : Evidence) :
    review check_65fbfef5b1cd_31 e = .conflict ↔ conflictFacts check_65fbfef5b1cd_31 e :=
  conflict_iff check_65fbfef5b1cd_31 e
example : tests check_65fbfef5b1cd_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十四条（节选）　湿地公园内禁止开（围）湿地、砍伐、采药、开矿、挖沙、采石、修坟、放牧等改变地貌和破坏环境、景观的活动。
直接禁止行为
-/
def check_e0fcf0415bfe_24 : Rule := ⟨.direct, "湿地公园内", "", "开（围）湿地、砍伐、采药、开矿、挖沙、采石、修坟、放牧等改变地貌和破坏环境、景观的活动"⟩
theorem rule_e0fcf0415bfe_24 (e : Evidence) :
    review check_e0fcf0415bfe_24 e = .conflict ↔ conflictFacts check_e0fcf0415bfe_24 e :=
  conflict_iff check_e0fcf0415bfe_24 e
example : tests check_e0fcf0415bfe_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十六条（节选）　禁止违法捕捉湿地公园内野生动物和捕捞鱼类资源。
直接禁止行为
-/
def check_e0fcf0415bfe_26 : Rule := ⟨.direct, "", "", "违法捕捉湿地公园内野生动物和捕捞鱼类资源"⟩
theorem rule_e0fcf0415bfe_26 (e : Evidence) :
    review check_e0fcf0415bfe_26 e = .conflict ↔ conflictFacts check_e0fcf0415bfe_26 e :=
  conflict_iff check_e0fcf0415bfe_26 e
example : tests check_e0fcf0415bfe_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第十二条（节选）　电动自行车废旧蓄电池按照固体废物防治依法管理，不得随意丢弃。
直接禁止行为
-/
def check_1ccf96265737_12 : Rule := ⟨.direct, "电动自行车废旧蓄电池按照固体废物防治依法管理，", "", "随意丢弃"⟩
theorem rule_1ccf96265737_12 (e : Evidence) :
    review check_1ccf96265737_12 e = .conflict ↔ conflictFacts check_1ccf96265737_12 e :=
  conflict_iff check_1ccf96265737_12 e
example : tests check_1ccf96265737_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第二十四条（节选）　不得超计划或者超定额取水。
直接禁止行为
-/
def check_06ea2ab4fc2d_24 : Rule := ⟨.direct, "", "", "超计划或者超定额取水"⟩
theorem rule_06ea2ab4fc2d_24 (e : Evidence) :
    review check_06ea2ab4fc2d_24 e = .conflict ↔ conflictFacts check_06ea2ab4fc2d_24 e :=
  conflict_iff check_06ea2ab4fc2d_24 e
example : tests check_06ea2ab4fc2d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
