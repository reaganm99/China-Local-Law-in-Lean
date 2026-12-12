import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十条（节选）　禁止随意倾倒、抛撒、堆放或者焚烧农村生活垃圾。
直接禁止行为
-/
def check_1e8ce9ade0f5_20 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放或者焚烧农村生活垃圾"⟩
theorem rule_1e8ce9ade0f5_20 (e : Evidence) :
    review check_1e8ce9ade0f5_20 e = .conflict ↔ conflictFacts check_1e8ce9ade0f5_20 e :=
  conflict_iff check_1e8ce9ade0f5_20 e
example : tests check_1e8ce9ade0f5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十一条（节选）　禁止将工业固体废物、建筑垃圾、农业固体废物、危险废物、病死动物等混入农村生活垃圾。
直接禁止行为
-/
def check_1e8ce9ade0f5_21 : Rule := ⟨.direct, "", "", "将工业固体废物、建筑垃圾、农业固体废物、危险废物、病死动物等混入农村生活垃圾"⟩
theorem rule_1e8ce9ade0f5_21 (e : Evidence) :
    review check_1e8ce9ade0f5_21 e = .conflict ↔ conflictFacts check_1e8ce9ade0f5_21 e :=
  conflict_iff check_1e8ce9ade0f5_21 e
example : tests check_1e8ce9ade0f5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十七条（节选）　禁止将已经分类的农村生活垃圾混合收集、混合运输和混合处置。
直接禁止行为
-/
def check_1e8ce9ade0f5_27 : Rule := ⟨.direct, "", "", "将已经分类的农村生活垃圾混合收集、混合运输和混合处置"⟩
theorem rule_1e8ce9ade0f5_27 (e : Evidence) :
    review check_1e8ce9ade0f5_27 e = .conflict ↔ conflictFacts check_1e8ce9ade0f5_27 e :=
  conflict_iff check_1e8ce9ade0f5_27 e
example : tests check_1e8ce9ade0f5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十九条（节选）　禁止拆分买卖古民居及其构件。
直接禁止行为
-/
def check_d2cb3a6c9dc7_29 : Rule := ⟨.direct, "", "", "拆分买卖古民居及其构件"⟩
theorem rule_d2cb3a6c9dc7_29 (e : Evidence) :
    review check_d2cb3a6c9dc7_29 e = .conflict ↔ conflictFacts check_d2cb3a6c9dc7_29 e :=
  conflict_iff check_d2cb3a6c9dc7_29 e
example : tests check_d2cb3a6c9dc7_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十条（节选）　禁止使用古民居的集体建设用地进行房地产开发和住宅建设。
直接禁止行为
-/
def check_d2cb3a6c9dc7_30 : Rule := ⟨.direct, "", "", "使用古民居的集体建设用地进行房地产开发和住宅建设"⟩
theorem rule_d2cb3a6c9dc7_30 (e : Evidence) :
    review check_d2cb3a6c9dc7_30 e = .conflict ↔ conflictFacts check_d2cb3a6c9dc7_30 e :=
  conflict_iff check_d2cb3a6c9dc7_30 e
example : tests check_d2cb3a6c9dc7_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十五条（节选）　在地热资源开采达到控制总量的区域内，禁止新增地热开采井。
直接禁止行为
-/
def check_78057e6cea68_15 : Rule := ⟨.direct, "在地热资源开采达到控制总量的区域内，", "", "新增地热开采井"⟩
theorem rule_78057e6cea68_15 (e : Evidence) :
    review check_78057e6cea68_15 e = .conflict ↔ conflictFacts check_78057e6cea68_15 e :=
  conflict_iff check_78057e6cea68_15 e
example : tests check_78057e6cea68_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十七条（节选）　禁止私接地热管网窃取地热资源。
直接禁止行为
-/
def check_78057e6cea68_27 : Rule := ⟨.direct, "", "", "私接地热管网窃取地热资源"⟩
theorem rule_78057e6cea68_27 (e : Evidence) :
    review check_78057e6cea68_27 e = .conflict ↔ conflictFacts check_78057e6cea68_27 e :=
  conflict_iff check_78057e6cea68_27 e
example : tests check_78057e6cea68_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十二条（节选）　城市主要街道两侧的建筑物和重点地区的临街建筑物的屋顶、阳台外、窗外不得吊挂、晾晒、堆放影响市容的物品或者搭建构筑物。
直接禁止行为
-/
def check_750efd66a66d_12 : Rule := ⟨.direct, "城市主要街道两侧的建筑物和重点地区的临街建筑物的屋顶、阳台外、窗外", "", "吊挂、晾晒、堆放影响市容的物品或者搭建构筑物"⟩
theorem rule_750efd66a66d_12 (e : Evidence) :
    review check_750efd66a66d_12 e = .conflict ↔ conflictFacts check_750efd66a66d_12 e :=
  conflict_iff check_750efd66a66d_12 e
example : tests check_750efd66a66d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第三十二条（节选）　禁止在建筑物公共门厅、楼梯间、疏散走道、安全出口停放电动车或者为电动车充电。
直接禁止行为
-/
def check_750efd66a66d_32 : Rule := ⟨.direct, "", "", "在建筑物公共门厅、楼梯间、疏散走道、安全出口停放电动车或者为电动车充电"⟩
theorem rule_750efd66a66d_32 (e : Evidence) :
    review check_750efd66a66d_32 e = .conflict ↔ conflictFacts check_750efd66a66d_32 e :=
  conflict_iff check_750efd66a66d_32 e
example : tests check_750efd66a66d_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十条（节选）　禁止在淦河流域生产、销售和使用含磷洗涤用品。
直接禁止行为
-/
def check_a89886fb643f_10 : Rule := ⟨.direct, "", "", "在淦河流域生产、销售和使用含磷洗涤用品"⟩
theorem rule_a89886fb643f_10 (e : Evidence) :
    review check_a89886fb643f_10 e = .conflict ↔ conflictFacts check_a89886fb643f_10 e :=
  conflict_iff check_a89886fb643f_10 e
example : tests check_a89886fb643f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十一条（节选）　禁止在淦河流域销售和使用剧毒、高毒、高残留农药及其混剂。
直接禁止行为
-/
def check_a89886fb643f_11 : Rule := ⟨.direct, "", "", "在淦河流域销售和使用剧毒、高毒、高残留农药及其混剂"⟩
theorem rule_a89886fb643f_11 (e : Evidence) :
    review check_a89886fb643f_11 e = .conflict ↔ conflictFacts check_a89886fb643f_11 e :=
  conflict_iff check_a89886fb643f_11 e
example : tests check_a89886fb643f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十三条（节选）　禁止在淦河流域排放不符合国家和省规定标准的水产养殖尾水。
直接禁止行为
-/
def check_a89886fb643f_13 : Rule := ⟨.direct, "", "", "在淦河流域排放不符合国家和省规定标准的水产养殖尾水"⟩
theorem rule_a89886fb643f_13 (e : Evidence) :
    review check_a89886fb643f_13 e = .conflict ↔ conflictFacts check_a89886fb643f_13 e :=
  conflict_iff check_a89886fb643f_13 e
example : tests check_a89886fb643f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十条（节选）　禁止非法侵占淦河流域河库水域和违法利用、占用淦河流域河库岸线。
直接禁止行为
-/
def check_a89886fb643f_20 : Rule := ⟨.direct, "", "", "非法侵占淦河流域河库水域和违法利用、占用淦河流域河库岸线"⟩
theorem rule_a89886fb643f_20 (e : Evidence) :
    review check_a89886fb643f_20 e = .conflict ↔ conflictFacts check_a89886fb643f_20 e :=
  conflict_iff check_a89886fb643f_20 e
example : tests check_a89886fb643f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十条（节选）　禁止在河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
直接禁止行为
-/
def check_4f9ed77475b2_20 : Rule := ⟨.direct, "", "", "在河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_4f9ed77475b2_20 (e : Evidence) :
    review check_4f9ed77475b2_20 e = .conflict ↔ conflictFacts check_4f9ed77475b2_20 e :=
  conflict_iff check_4f9ed77475b2_20 e
example : tests check_4f9ed77475b2_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十八条（节选）　禁止在河流、湖泊、水库、塘堰养殖珍珠；
直接禁止行为
-/
def check_4f9ed77475b2_28 : Rule := ⟨.direct, "", "", "在河流、湖泊、水库、塘堰养殖珍珠"⟩
theorem rule_4f9ed77475b2_28 (e : Evidence) :
    review check_4f9ed77475b2_28 e = .conflict ↔ conflictFacts check_4f9ed77475b2_28 e :=
  conflict_iff check_4f9ed77475b2_28 e
example : tests check_4f9ed77475b2_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十三条（节选）　未依法进行环境影响评价的，建设项目不得开工建设。
直接禁止行为
-/
def check_4f9ed77475b2_33 : Rule := ⟨.direct, "未依法进行环境影响评价的，建设项目", "", "开工建设"⟩
theorem rule_4f9ed77475b2_33 (e : Evidence) :
    review check_4f9ed77475b2_33 e = .conflict ↔ conflictFacts check_4f9ed77475b2_33 e :=
  conflict_iff check_4f9ed77475b2_33 e
example : tests check_4f9ed77475b2_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
