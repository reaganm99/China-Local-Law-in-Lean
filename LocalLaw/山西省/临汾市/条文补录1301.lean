import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第二十八条（节选）　不得向公共场所、村庄街道乱排、乱倒生活污水；
直接禁止行为
-/
def check_d2161f2e7789_28 : Rule := ⟨.direct, "", "", "向公共场所、村庄街道乱排、乱倒生活污水"⟩
theorem rule_d2161f2e7789_28 (e : Evidence) :
    review check_d2161f2e7789_28 e = .conflict ↔ conflictFacts check_d2161f2e7789_28 e :=
  conflict_iff check_d2161f2e7789_28 e
example : tests check_d2161f2e7789_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第十三条（节选）　禁止擅自征收、占用国家湿地公园的土地。
擅自行为限制
-/
def check_0cf21354c052_13 : Rule := ⟨.unilateral, "", "擅自", "征收、占用国家湿地公园的土地"⟩
theorem rule_0cf21354c052_13 (e : Evidence) :
    review check_0cf21354c052_13 e = .conflict ↔ conflictFacts check_0cf21354c052_13 e :=
  conflict_iff check_0cf21354c052_13 e
example : tests check_0cf21354c052_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十四条（节选）　禁止饲养大型犬只、烈性犬只。
直接禁止行为
-/
def check_35e55a0b33be_14 : Rule := ⟨.direct, "", "", "饲养大型犬只、烈性犬只"⟩
theorem rule_35e55a0b33be_14 (e : Evidence) :
    review check_35e55a0b33be_14 e = .conflict ↔ conflictFacts check_35e55a0b33be_14 e :=
  conflict_iff check_35e55a0b33be_14 e
example : tests check_35e55a0b33be_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十四条（节选）　禁止将已经分类投放的城市生活垃圾混合收集、混合运输、混合处理。
直接禁止行为
-/
def check_fd6de7a768f1_14 : Rule := ⟨.direct, "", "", "将已经分类投放的城市生活垃圾混合收集、混合运输、混合处理"⟩
theorem rule_fd6de7a768f1_14 (e : Evidence) :
    review check_fd6de7a768f1_14 e = .conflict ↔ conflictFacts check_fd6de7a768f1_14 e :=
  conflict_iff check_fd6de7a768f1_14 e
example : tests check_fd6de7a768f1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十八条（节选）　正常状态下排放黑烟等明显可视大气污染物的机动车，不得上道路行驶。
直接禁止行为
-/
def check_d442be7e0010_38 : Rule := ⟨.direct, "正常状态下排放黑烟等明显可视大气污染物的机动车，", "", "上道路行驶"⟩
theorem rule_d442be7e0010_38 (e : Evidence) :
    review check_d442be7e0010_38 e = .conflict ↔ conflictFacts check_d442be7e0010_38 e :=
  conflict_iff check_d442be7e0010_38 e
example : tests check_d442be7e0010_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十条（节选）　从事非道路移动机械租赁的经营者，不得租赁或者外借超过本市执行的污染物排放标准的非道路移动机械。
直接禁止行为
-/
def check_d442be7e0010_40 : Rule := ⟨.direct, "从事非道路移动机械租赁的经营者，", "", "租赁或者外借超过本市执行的污染物排放标准的非道路移动机械"⟩
theorem rule_d442be7e0010_40 (e : Evidence) :
    review check_d442be7e0010_40 e = .conflict ↔ conflictFacts check_d442be7e0010_40 e :=
  conflict_iff check_d442be7e0010_40 e
example : tests check_d442be7e0010_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十九条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_d442be7e0010_49 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_d442be7e0010_49 (e : Evidence) :
    review check_d442be7e0010_49 e = .conflict ↔ conflictFacts check_d442be7e0010_49 e :=
  conflict_iff check_d442be7e0010_49 e
example : tests check_d442be7e0010_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十一条（节选）　禁止在人口集中地区对树木、花草喷洒剧毒、高毒农药。
直接禁止行为
-/
def check_d442be7e0010_51 : Rule := ⟨.direct, "", "", "在人口集中地区对树木、花草喷洒剧毒、高毒农药"⟩
theorem rule_d442be7e0010_51 (e : Evidence) :
    review check_d442be7e0010_51 e = .conflict ↔ conflictFacts check_d442be7e0010_51 e :=
  conflict_iff check_d442be7e0010_51 e
example : tests check_d442be7e0010_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十二条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
直接禁止行为
-/
def check_d442be7e0010_52 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_d442be7e0010_52 (e : Evidence) :
    review check_d442be7e0010_52 e = .conflict ↔ conflictFacts check_d442be7e0010_52 e :=
  conflict_iff check_d442be7e0010_52 e
example : tests check_d442be7e0010_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二十六条（节选）　文物建筑内严禁停放电动自行车。
直接禁止行为
-/
def check_ba257292c685_26 : Rule := ⟨.direct, "文物建筑内", "", "停放电动自行车"⟩
theorem rule_ba257292c685_26 (e : Evidence) :
    review check_ba257292c685_26 e = .conflict ↔ conflictFacts check_ba257292c685_26 e :=
  conflict_iff check_ba257292c685_26 e
example : tests check_ba257292c685_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十条（节选）　开发旅游项目，不得在旅游景区（点）内建设妨碍或者损害景观整体效果的设施。
直接禁止行为
-/
def check_02a3183be6c9_20 : Rule := ⟨.direct, "开发旅游项目，", "", "在旅游景区（点）内建设妨碍或者损害景观整体效果的设施"⟩
theorem rule_02a3183be6c9_20 (e : Evidence) :
    review check_02a3183be6c9_20 e = .conflict ↔ conflictFacts check_02a3183be6c9_20 e :=
  conflict_iff check_02a3183be6c9_20 e
example : tests check_02a3183be6c9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第十一条（节选）　禁止在市、县（市、区）建成区、风景名胜区和其他环境敏感区新建燃煤项目。
直接禁止行为
-/
def check_80641606b31d_11 : Rule := ⟨.direct, "", "", "在市、县（市、区）建成区、风景名胜区和其他环境敏感区新建燃煤项目"⟩
theorem rule_80641606b31d_11 (e : Evidence) :
    review check_80641606b31d_11 e = .conflict ↔ conflictFacts check_80641606b31d_11 e :=
  conflict_iff check_80641606b31d_11 e
example : tests check_80641606b31d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十条（节选）　禁止在集中供热管网覆盖区域新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_80641606b31d_20 : Rule := ⟨.direct, "", "", "在集中供热管网覆盖区域新建、扩建分散燃煤供热锅炉"⟩
theorem rule_80641606b31d_20 (e : Evidence) :
    review check_80641606b31d_20 e = .conflict ↔ conflictFacts check_80641606b31d_20 e :=
  conflict_iff check_80641606b31d_20 e
example : tests check_80641606b31d_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十四条（节选）　禁煤区内禁止燃用煤炭燃料；
直接禁止行为
-/
def check_80641606b31d_24 : Rule := ⟨.direct, "禁煤区内", "", "燃用煤炭燃料"⟩
theorem rule_80641606b31d_24 (e : Evidence) :
    review check_80641606b31d_24 e = .conflict ↔ conflictFacts check_80641606b31d_24 e :=
  conflict_iff check_80641606b31d_24 e
example : tests check_80641606b31d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十五条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_80641606b31d_25 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_80641606b31d_25 (e : Evidence) :
    review check_80641606b31d_25 e = .conflict ↔ conflictFacts check_80641606b31d_25 e :=
  conflict_iff check_80641606b31d_25 e
example : tests check_80641606b31d_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
