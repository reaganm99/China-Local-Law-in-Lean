import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第九条（节选）　禁止饲养烈性犬、大型犬。
直接禁止行为
-/
def check_72b2bba249e7_9 : Rule := ⟨.direct, "", "", "饲养烈性犬、大型犬"⟩
theorem rule_72b2bba249e7_9 (e : Evidence) :
    review check_72b2bba249e7_9 e = .conflict ↔ conflictFacts check_72b2bba249e7_9 e :=
  conflict_iff check_72b2bba249e7_9 e
example : tests check_72b2bba249e7_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十五条（节选）　禁止将食品与有毒、有害物品一同存放、运输。
直接禁止行为
-/
def check_0cfe4cb3aca7_15 : Rule := ⟨.direct, "", "", "将食品与有毒、有害物品一同存放、运输"⟩
theorem rule_0cfe4cb3aca7_15 (e : Evidence) :
    review check_0cfe4cb3aca7_15 e = .conflict ↔ conflictFacts check_0cfe4cb3aca7_15 e :=
  conflict_iff check_0cfe4cb3aca7_15 e
example : tests check_0cfe4cb3aca7_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六十五条（节选）　市人民政府规章不得设定行政许可和行政强制措施。
直接禁止行为
-/
def check_eda75d09a9c1_65 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政许可和行政强制措施"⟩
theorem rule_eda75d09a9c1_65 (e : Evidence) :
    review check_eda75d09a9c1_65 e = .conflict ↔ conflictFacts check_eda75d09a9c1_65 e :=
  conflict_iff check_eda75d09a9c1_65 e
example : tests check_eda75d09a9c1_65 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十四条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_acb4bdf41d93_14 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_acb4bdf41d93_14 (e : Evidence) :
    review check_acb4bdf41d93_14 e = .conflict ↔ conflictFacts check_acb4bdf41d93_14 e :=
  conflict_iff check_acb4bdf41d93_14 e
example : tests check_acb4bdf41d93_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十六条（节选）　不得擅自拆除、移动、损毁和涂改道路停车指示设施、设备。
擅自行为限制
-/
def check_acb4bdf41d93_26 : Rule := ⟨.unilateral, "", "擅自", "拆除、移动、损毁和涂改道路停车指示设施、设备"⟩
theorem rule_acb4bdf41d93_26 (e : Evidence) :
    review check_acb4bdf41d93_26 e = .conflict ↔ conflictFacts check_acb4bdf41d93_26 e :=
  conflict_iff check_acb4bdf41d93_26 e
example : tests check_acb4bdf41d93_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十七条（节选）　临街的车辆清洗维修行业经营者，不得擅自店外占道经营、作业或者展示商品。
擅自行为限制
-/
def check_acb4bdf41d93_27 : Rule := ⟨.unilateral, "临街的车辆清洗维修行业经营者，", "擅自", "店外占道经营、作业或者展示商品"⟩
theorem rule_acb4bdf41d93_27 (e : Evidence) :
    review check_acb4bdf41d93_27 e = .conflict ↔ conflictFacts check_acb4bdf41d93_27 e :=
  conflict_iff check_acb4bdf41d93_27 e
example : tests check_acb4bdf41d93_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十七条（节选）　禁止在城市的建（构）筑物、公共设施、路面和树木上进行刻画、涂写、喷涂等影响市容市貌的行为。
直接禁止行为
-/
def check_acb4bdf41d93_37 : Rule := ⟨.direct, "", "", "在城市的建（构）筑物、公共设施、路面和树木上进行刻画、涂写、喷涂等影响市容市貌的行为"⟩
theorem rule_acb4bdf41d93_37 (e : Evidence) :
    review check_acb4bdf41d93_37 e = .conflict ↔ conflictFacts check_acb4bdf41d93_37 e :=
  conflict_iff check_acb4bdf41d93_37 e
example : tests check_acb4bdf41d93_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十七条（节选）　围挡外侧不得堆放物料、机具、杂物。
直接禁止行为
-/
def check_acb4bdf41d93_47 : Rule := ⟨.direct, "围挡外侧", "", "堆放物料、机具、杂物"⟩
theorem rule_acb4bdf41d93_47 (e : Evidence) :
    review check_acb4bdf41d93_47 e = .conflict ↔ conflictFacts check_acb4bdf41d93_47 e :=
  conflict_iff check_acb4bdf41d93_47 e
example : tests check_acb4bdf41d93_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十五条（节选）　禁止在城市主次干道两侧设置废旧物品回收场（点）。
直接禁止行为
-/
def check_acb4bdf41d93_55 : Rule := ⟨.direct, "", "", "在城市主次干道两侧设置废旧物品回收场（点）"⟩
theorem rule_acb4bdf41d93_55 (e : Evidence) :
    review check_acb4bdf41d93_55 e = .conflict ↔ conflictFacts check_acb4bdf41d93_55 e :=
  conflict_iff check_acb4bdf41d93_55 e
example : tests check_acb4bdf41d93_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十七条（节选）　禁止在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜。
直接禁止行为
-/
def check_acb4bdf41d93_57 : Rule := ⟨.direct, "", "", "在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家禽家畜"⟩
theorem rule_acb4bdf41d93_57 (e : Evidence) :
    review check_acb4bdf41d93_57 e = .conflict ↔ conflictFacts check_acb4bdf41d93_57 e :=
  conflict_iff check_acb4bdf41d93_57 e
example : tests check_acb4bdf41d93_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十四条（节选）　禁止擅自变更、调整或者撤销监测站点。
擅自行为限制
-/
def check_9baf11b4df71_14 : Rule := ⟨.unilateral, "", "擅自", "变更、调整或者撤销监测站点"⟩
theorem rule_9baf11b4df71_14 (e : Evidence) :
    review check_9baf11b4df71_14 e = .conflict ↔ conflictFacts check_9baf11b4df71_14 e :=
  conflict_iff check_9baf11b4df71_14 e
example : tests check_9baf11b4df71_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十五条（节选）　未依法进行生态环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_9baf11b4df71_15 : Rule := ⟨.direct, "未依法进行生态环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_9baf11b4df71_15 (e : Evidence) :
    review check_9baf11b4df71_15 e = .conflict ↔ conflictFacts check_9baf11b4df71_15 e :=
  conflict_iff check_9baf11b4df71_15 e
example : tests check_9baf11b4df71_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十四条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_9baf11b4df71_24 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_9baf11b4df71_24 (e : Evidence) :
    review check_9baf11b4df71_24 e = .conflict ↔ conflictFacts check_9baf11b4df71_24 e :=
  conflict_iff check_9baf11b4df71_24 e
example : tests check_9baf11b4df71_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十四条（节选）　禁止在城区山体、河道开垦种植粮食、蔬菜和其他农作物。
直接禁止行为
-/
def check_9baf11b4df71_44 : Rule := ⟨.direct, "", "", "在城区山体、河道开垦种植粮食、蔬菜和其他农作物"⟩
theorem rule_9baf11b4df71_44 (e : Evidence) :
    review check_9baf11b4df71_44 e = .conflict ↔ conflictFacts check_9baf11b4df71_44 e :=
  conflict_iff check_9baf11b4df71_44 e
example : tests check_9baf11b4df71_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十五条（节选）　禁止在人口集中地区对树木、花草喷洒剧毒、高毒农药。
直接禁止行为
-/
def check_9baf11b4df71_45 : Rule := ⟨.direct, "", "", "在人口集中地区对树木、花草喷洒剧毒、高毒农药"⟩
theorem rule_9baf11b4df71_45 (e : Evidence) :
    review check_9baf11b4df71_45 e = .conflict ↔ conflictFacts check_9baf11b4df71_45 e :=
  conflict_iff check_9baf11b4df71_45 e
example : tests check_9baf11b4df71_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十五条（节选）　宝塔山景观亮化工程不得影响宝塔安全、破坏宝塔山的历史风貌。
直接禁止行为
-/
def check_f598022aefb8_15 : Rule := ⟨.direct, "宝塔山景观亮化工程", "", "影响宝塔安全、破坏宝塔山的历史风貌"⟩
theorem rule_f598022aefb8_15 (e : Evidence) :
    review check_f598022aefb8_15 e = .conflict ↔ conflictFacts check_f598022aefb8_15 e :=
  conflict_iff check_f598022aefb8_15 e
example : tests check_f598022aefb8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第二十条（节选）　禁止歪曲、丑化、亵渎、否定宝塔及所承载的革命历史文化。
直接禁止行为
-/
def check_f598022aefb8_20 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定宝塔及所承载的革命历史文化"⟩
theorem rule_f598022aefb8_20 (e : Evidence) :
    review check_f598022aefb8_20 e = .conflict ↔ conflictFacts check_f598022aefb8_20 e :=
  conflict_iff check_f598022aefb8_20 e
example : tests check_f598022aefb8_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第六条（节选）　革命旧址保护专项资金实行专款专用，任何组织和个人不得截留、挤占和挪用。
直接禁止行为
-/
def check_424ec1f04578_6 : Rule := ⟨.direct, "革命旧址保护专项资金实行专款专用，任何组织和个人", "", "截留、挤占和挪用"⟩
theorem rule_424ec1f04578_6 (e : Evidence) :
    review check_424ec1f04578_6 e = .conflict ↔ conflictFacts check_424ec1f04578_6 e :=
  conflict_iff check_424ec1f04578_6 e
example : tests check_424ec1f04578_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十九条（节选）　禁止以歪曲、丑化、亵渎、否定或者其他不适当方式讲解、宣传革命旧址承载的历史和延安精神。
直接禁止行为
-/
def check_424ec1f04578_39 : Rule := ⟨.direct, "", "", "以歪曲、丑化、亵渎、否定或者其他不适当方式讲解、宣传革命旧址承载的历史和延安精神"⟩
theorem rule_424ec1f04578_39 (e : Evidence) :
    review check_424ec1f04578_39 e = .conflict ↔ conflictFacts check_424ec1f04578_39 e :=
  conflict_iff check_424ec1f04578_39 e
example : tests check_424ec1f04578_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十五条（节选）　禁止在延河流域岸线保护利用规划区内建设旱厕、堆放和填埋垃圾。
直接禁止行为
-/
def check_58458c5574c3_15 : Rule := ⟨.direct, "", "", "在延河流域岸线保护利用规划区内建设旱厕、堆放和填埋垃圾"⟩
theorem rule_58458c5574c3_15 (e : Evidence) :
    review check_58458c5574c3_15 e = .conflict ↔ conflictFacts check_58458c5574c3_15 e :=
  conflict_iff check_58458c5574c3_15 e
example : tests check_58458c5574c3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十五条（节选）　禁止使用对苹果及其制品质量安全造成危害的非法方法和手段贮藏、加工苹果。
直接禁止行为
-/
def check_3cef652fa6bf_25 : Rule := ⟨.direct, "", "", "使用对苹果及其制品质量安全造成危害的非法方法和手段贮藏、加工苹果"⟩
theorem rule_3cef652fa6bf_25 (e : Evidence) :
    review check_3cef652fa6bf_25 e = .conflict ↔ conflictFacts check_3cef652fa6bf_25 e :=
  conflict_iff check_3cef652fa6bf_25 e
example : tests check_3cef652fa6bf_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第十二条（节选）　禁止歪曲、丑化、亵渎、否定延安时期形成的陕北民歌及相关音乐作品承载的革命历史和延安精神。
直接禁止行为
-/
def check_b33a8b7e0bf3_12 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定延安时期形成的陕北民歌及相关音乐作品承载的革命历史和延安精神"⟩
theorem rule_b33a8b7e0bf3_12 (e : Evidence) :
    review check_b33a8b7e0bf3_12 e = .conflict ↔ conflictFacts check_b33a8b7e0bf3_12 e :=
  conflict_iff check_b33a8b7e0bf3_12 e
example : tests check_b33a8b7e0bf3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十二条（节选）　在魏长城建设控制地带内进行建设工程，不得破坏魏长城的历史风貌；
直接禁止行为
-/
def check_e7cd2e14b1ae_12 : Rule := ⟨.direct, "在魏长城建设控制地带内进行建设工程，", "", "破坏魏长城的历史风貌"⟩
theorem rule_e7cd2e14b1ae_12 (e : Evidence) :
    review check_e7cd2e14b1ae_12 e = .conflict ↔ conflictFacts check_e7cd2e14b1ae_12 e :=
  conflict_iff check_e7cd2e14b1ae_12 e
example : tests check_e7cd2e14b1ae_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
