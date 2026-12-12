import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十三条（节选）　禁止使用不符合质量标准的供水设备、管材、配件和用水器具。
直接禁止行为
-/
def check_e6bc8387b3b0_13 : Rule := ⟨.direct, "", "", "使用不符合质量标准的供水设备、管材、配件和用水器具"⟩
theorem rule_e6bc8387b3b0_13 (e : Evidence) :
    review check_e6bc8387b3b0_13 e = .conflict ↔ conflictFacts check_e6bc8387b3b0_13 e :=
  conflict_iff check_e6bc8387b3b0_13 e
example : tests check_e6bc8387b3b0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第二十三条（节选）　本市供热期为当年11月1日至次年3月31日，供热单位不得擅自推迟供热或者提前停止供热。
擅自行为限制
-/
def check_196f303b1151_23 : Rule := ⟨.unilateral, "本市供热期为当年11月1日至次年3月31日，供热单位", "擅自", "推迟供热或者提前停止供热"⟩
theorem rule_196f303b1151_23 (e : Evidence) :
    review check_196f303b1151_23 e = .conflict ↔ conflictFacts check_196f303b1151_23 e :=
  conflict_iff check_196f303b1151_23 e
example : tests check_196f303b1151_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第十七条（节选）　严格管理区内，个人不得饲养禁养犬。
直接禁止行为
-/
def check_f2baaa8d7e87_17 : Rule := ⟨.direct, "严格管理区内，个人", "", "饲养禁养犬"⟩
theorem rule_f2baaa8d7e87_17 (e : Evidence) :
    review check_f2baaa8d7e87_17 e = .conflict ↔ conflictFacts check_f2baaa8d7e87_17 e :=
  conflict_iff check_f2baaa8d7e87_17 e
example : tests check_f2baaa8d7e87_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第三十八条（节选）　领养人不得销售、屠杀、遗弃领养犬只。
直接禁止行为
-/
def check_f2baaa8d7e87_38 : Rule := ⟨.direct, "领养人", "", "销售、屠杀、遗弃领养犬只"⟩
theorem rule_f2baaa8d7e87_38 (e : Evidence) :
    review check_f2baaa8d7e87_38 e = .conflict ↔ conflictFacts check_f2baaa8d7e87_38 e :=
  conflict_iff check_f2baaa8d7e87_38 e
example : tests check_f2baaa8d7e87_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第四十三条（节选）　禁止在居民小区、商住楼内设立犬只养殖、销售、诊疗、培训、展览、表演等场所。
直接禁止行为
-/
def check_f2baaa8d7e87_43 : Rule := ⟨.direct, "", "", "在居民小区、商住楼内设立犬只养殖、销售、诊疗、培训、展览、表演等场所"⟩
theorem rule_f2baaa8d7e87_43 (e : Evidence) :
    review check_f2baaa8d7e87_43 e = .conflict ↔ conflictFacts check_f2baaa8d7e87_43 e :=
  conflict_iff check_f2baaa8d7e87_43 e
example : tests check_f2baaa8d7e87_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十八条（节选）　在市、县城乡总体规划、镇城乡总体规划确定的建设用地范围以外，不得设立各类开发区和城市新区。
直接禁止行为
-/
def check_63e4f5ba690c_18 : Rule := ⟨.direct, "在市、县城乡总体规划、镇城乡总体规划确定的建设用地范围以外，", "", "设立各类开发区和城市新区"⟩
theorem rule_63e4f5ba690c_18 (e : Evidence) :
    review check_63e4f5ba690c_18 e = .conflict ↔ conflictFacts check_63e4f5ba690c_18 e :=
  conflict_iff check_63e4f5ba690c_18 e
example : tests check_63e4f5ba690c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十一条（节选）　规划确定的中小学和幼儿园等教育建设用地和卫生、养老、公园、公共厕所、文化体育等城乡公共服务设施用地，禁止擅自改变用途。
擅自行为限制
-/
def check_63e4f5ba690c_31 : Rule := ⟨.unilateral, "规划确定的中小学和幼儿园等教育建设用地和卫生、养老、公园、公共厕所、文化体育等城乡公共服务设施用地，", "擅自", "改变用途"⟩
theorem rule_63e4f5ba690c_31 (e : Evidence) :
    review check_63e4f5ba690c_31 e = .conflict ↔ conflictFacts check_63e4f5ba690c_31 e :=
  conflict_iff check_63e4f5ba690c_31 e
example : tests check_63e4f5ba690c_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十七条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_63e4f5ba690c_37 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_63e4f5ba690c_37 (e : Evidence) :
    review check_63e4f5ba690c_37 e = .conflict ↔ conflictFacts check_63e4f5ba690c_37 e :=
  conflict_iff check_63e4f5ba690c_37 e
example : tests check_63e4f5ba690c_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第四十一条（节选）　在乡规划、村庄规划区内乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设，不得擅自占用农用地；
擅自行为限制
-/
def check_63e4f5ba690c_41 : Rule := ⟨.unilateral, "在乡规划、村庄规划区内乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设，", "擅自", "占用农用地"⟩
theorem rule_63e4f5ba690c_41 (e : Evidence) :
    review check_63e4f5ba690c_41 e = .conflict ↔ conflictFacts check_63e4f5ba690c_41 e :=
  conflict_iff check_63e4f5ba690c_41 e
example : tests check_63e4f5ba690c_41 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第二十六条（节选）　经营者不得擅自转让、出租和质押公共汽车客运线路运营权。
擅自行为限制
-/
def check_22902c37acd9_26 : Rule := ⟨.unilateral, "经营者", "擅自", "转让、出租和质押公共汽车客运线路运营权"⟩
theorem rule_22902c37acd9_26 (e : Evidence) :
    review check_22902c37acd9_26 e = .conflict ↔ conflictFacts check_22902c37acd9_26 e :=
  conflict_iff check_22902c37acd9_26 e
example : tests check_22902c37acd9_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十八条（节选）　禁止将城市公共绿地、生产绿地、防护绿地、风景林地出租或者用作抵押；
直接禁止行为
-/
def check_ea376b4fdee0_18 : Rule := ⟨.direct, "", "", "将城市公共绿地、生产绿地、防护绿地、风景林地出租或者用作抵押"⟩
theorem rule_ea376b4fdee0_18 (e : Evidence) :
    review check_ea376b4fdee0_18 e = .conflict ↔ conflictFacts check_ea376b4fdee0_18 e :=
  conflict_iff check_ea376b4fdee0_18 e
example : tests check_ea376b4fdee0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十一条（节选）　禁止在民用建筑公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电。
直接禁止行为
-/
def check_8329ec8dcfcf_41 : Rule := ⟨.direct, "", "", "在民用建筑公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电"⟩
theorem rule_8329ec8dcfcf_41 (e : Evidence) :
    review check_8329ec8dcfcf_41 e = .conflict ↔ conflictFacts check_8329ec8dcfcf_41 e :=
  conflict_iff check_8329ec8dcfcf_41 e
example : tests check_8329ec8dcfcf_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十条（节选）　城市主要道路两侧建（构）筑物的阳台和窗外、屋顶、平台、外走廊，不得堆放、吊挂、安装有碍市容的物品。
直接禁止行为
-/
def check_1fa8fa7fea79_10 : Rule := ⟨.direct, "城市主要道路两侧建（构）筑物的阳台和窗外、屋顶、平台、外走廊，", "", "堆放、吊挂、安装有碍市容的物品"⟩
theorem rule_1fa8fa7fea79_10 (e : Evidence) :
    review check_1fa8fa7fea79_10 e = .conflict ↔ conflictFacts check_1fa8fa7fea79_10 e :=
  conflict_iff check_1fa8fa7fea79_10 e
example : tests check_1fa8fa7fea79_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十八条（节选）　被淘汰的设备、材料和产品，不得转让给他人使用。
直接禁止行为
-/
def check_50618bb65177_18 : Rule := ⟨.direct, "被淘汰的设备、材料和产品，", "", "转让给他人使用"⟩
theorem rule_50618bb65177_18 (e : Evidence) :
    review check_50618bb65177_18 e = .conflict ↔ conflictFacts check_50618bb65177_18 e :=
  conflict_iff check_50618bb65177_18 e
example : tests check_50618bb65177_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十八条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_50618bb65177_28 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_50618bb65177_28 (e : Evidence) :
    review check_50618bb65177_28 e = .conflict ↔ conflictFacts check_50618bb65177_28 e :=
  conflict_iff check_50618bb65177_28 e
example : tests check_50618bb65177_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十九条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_50618bb65177_29 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_50618bb65177_29 (e : Evidence) :
    review check_50618bb65177_29 e = .conflict ↔ conflictFacts check_50618bb65177_29 e :=
  conflict_iff check_50618bb65177_29 e
example : tests check_50618bb65177_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十二条（节选）　禁止在人口集中地区对树木、花草喷洒剧毒、高毒农药。
直接禁止行为
-/
def check_50618bb65177_42 : Rule := ⟨.direct, "", "", "在人口集中地区对树木、花草喷洒剧毒、高毒农药"⟩
theorem rule_50618bb65177_42 (e : Evidence) :
    review check_50618bb65177_42 e = .conflict ↔ conflictFacts check_50618bb65177_42 e :=
  conflict_iff check_50618bb65177_42 e
example : tests check_50618bb65177_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十六条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_50618bb65177_46 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_50618bb65177_46 (e : Evidence) :
    review check_50618bb65177_46 e = .conflict ↔ conflictFacts check_50618bb65177_46 e :=
  conflict_iff check_50618bb65177_46 e
example : tests check_50618bb65177_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十九条（节选）　禁止在黄河风情线沿线、城市绿地、广场、河道等公共场所焚烧祭祀品。
直接禁止行为
-/
def check_50618bb65177_49 : Rule := ⟨.direct, "", "", "在黄河风情线沿线、城市绿地、广场、河道等公共场所焚烧祭祀品"⟩
theorem rule_50618bb65177_49 (e : Evidence) :
    review check_50618bb65177_49 e = .conflict ↔ conflictFacts check_50618bb65177_49 e :=
  conflict_iff check_50618bb65177_49 e
example : tests check_50618bb65177_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十条（节选）　城市道路不得在每年十一月十五日至次年三月十五日期间开挖；
直接禁止行为
-/
def check_2d08586e9de8_30 : Rule := ⟨.direct, "城市道路", "", "在每年十一月十五日至次年三月十五日期间开挖"⟩
theorem rule_2d08586e9de8_30 (e : Evidence) :
    review check_2d08586e9de8_30 e = .conflict ↔ conflictFacts check_2d08586e9de8_30 e :=
  conflict_iff check_2d08586e9de8_30 e
example : tests check_2d08586e9de8_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十四条（节选）　新建和改建项目不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_2d08586e9de8_44 : Rule := ⟨.direct, "新建和改建项目", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_2d08586e9de8_44 (e : Evidence) :
    review check_2d08586e9de8_44 e = .conflict ↔ conflictFacts check_2d08586e9de8_44 e :=
  conflict_iff check_2d08586e9de8_44 e
example : tests check_2d08586e9de8_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十五条（节选）　禁止在无公害蔬菜基地附近新建污染物排放超过国家规定标准的工程项目。
直接禁止行为
-/
def check_903d833d992e_15 : Rule := ⟨.direct, "", "", "在无公害蔬菜基地附近新建污染物排放超过国家规定标准的工程项目"⟩
theorem rule_903d833d992e_15 (e : Evidence) :
    review check_903d833d992e_15 e = .conflict ↔ conflictFacts check_903d833d992e_15 e :=
  conflict_iff check_903d833d992e_15 e
example : tests check_903d833d992e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十七条（节选）　禁止在无公害蔬菜生产基地内销售、使用剧毒、高毒、高残留的农业投入品。
直接禁止行为
-/
def check_903d833d992e_17 : Rule := ⟨.direct, "", "", "在无公害蔬菜生产基地内销售、使用剧毒、高毒、高残留的农业投入品"⟩
theorem rule_903d833d992e_17 (e : Evidence) :
    review check_903d833d992e_17 e = .conflict ↔ conflictFacts check_903d833d992e_17 e :=
  conflict_iff check_903d833d992e_17 e
example : tests check_903d833d992e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十六条（节选）　对经营者拒绝接受检测或经检测达不到无公害标准的蔬菜不得上市销售。
直接禁止行为
-/
def check_903d833d992e_26 : Rule := ⟨.direct, "对经营者拒绝接受检测或经检测达不到无公害标准的蔬菜", "", "上市销售"⟩
theorem rule_903d833d992e_26 (e : Evidence) :
    review check_903d833d992e_26 e = .conflict ↔ conflictFacts check_903d833d992e_26 e :=
  conflict_iff check_903d833d992e_26 e
example : tests check_903d833d992e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第二十四条（节选）　从事非道路移动机械租赁经营者，不得出租或者出借超标排放的机械。
直接禁止行为
-/
def check_cb1297de6897_24 : Rule := ⟨.direct, "从事非道路移动机械租赁经营者，", "", "出租或者出借超标排放的机械"⟩
theorem rule_cb1297de6897_24 (e : Evidence) :
    review check_cb1297de6897_24 e = .conflict ↔ conflictFacts check_cb1297de6897_24 e :=
  conflict_iff check_cb1297de6897_24 e
example : tests check_cb1297de6897_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十九条（节选）　禁止恢复、建立宗族墓地或者返迁、重建已迁移、平毁的墓地。
直接禁止行为
-/
def check_1bbf353f357e_19 : Rule := ⟨.direct, "", "", "恢复、建立宗族墓地或者返迁、重建已迁移、平毁的墓地"⟩
theorem rule_1bbf353f357e_19 (e : Evidence) :
    review check_1bbf353f357e_19 e = .conflict ↔ conflictFacts check_1bbf353f357e_19 e :=
  conflict_iff check_1bbf353f357e_19 e
example : tests check_1bbf353f357e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十四条（节选）　其他组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_dd3e8bf2a08b_24 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_dd3e8bf2a08b_24 (e : Evidence) :
    review check_dd3e8bf2a08b_24 e = .conflict ↔ conflictFacts check_dd3e8bf2a08b_24 e :=
  conflict_iff check_dd3e8bf2a08b_24 e
example : tests check_dd3e8bf2a08b_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十四条（节选）　河道清淤不得损害河道水生态环境。
直接禁止行为
-/
def check_f772148ff8c2_24 : Rule := ⟨.direct, "河道清淤", "", "损害河道水生态环境"⟩
theorem rule_f772148ff8c2_24 (e : Evidence) :
    review check_f772148ff8c2_24 e = .conflict ↔ conflictFacts check_f772148ff8c2_24 e :=
  conflict_iff check_f772148ff8c2_24 e
example : tests check_f772148ff8c2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十四条（节选）　未达成协议，不得单方面发放河道采砂许可证。
直接禁止行为
-/
def check_f772148ff8c2_34 : Rule := ⟨.direct, "未达成协议，", "", "单方面发放河道采砂许可证"⟩
theorem rule_f772148ff8c2_34 (e : Evidence) :
    review check_f772148ff8c2_34 e = .conflict ↔ conflictFacts check_f772148ff8c2_34 e :=
  conflict_iff check_f772148ff8c2_34 e
example : tests check_f772148ff8c2_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第八条（节选）　禁止将食用清真食品的少数民族禁忌之物带入清真食品的生产、经营场所。
直接禁止行为
-/
def check_b7995debe37b_8 : Rule := ⟨.direct, "", "", "将食用清真食品的少数民族禁忌之物带入清真食品的生产、经营场所"⟩
theorem rule_b7995debe37b_8 (e : Evidence) :
    review check_b7995debe37b_8 e = .conflict ↔ conflictFacts check_b7995debe37b_8 e :=
  conflict_iff check_b7995debe37b_8 e
example : tests check_b7995debe37b_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十九条（节选）　进行航道建设和养护作业，任何单位和个人不得阻挠、干涉和索取费用。
直接禁止行为
-/
def check_4f5ac9f18c67_19 : Rule := ⟨.direct, "进行航道建设和养护作业，任何单位和个人", "", "阻挠、干涉和索取费用"⟩
theorem rule_4f5ac9f18c67_19 (e : Evidence) :
    review check_4f5ac9f18c67_19 e = .conflict ↔ conflictFacts check_4f5ac9f18c67_19 e :=
  conflict_iff check_4f5ac9f18c67_19 e
example : tests check_4f5ac9f18c67_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十条（节选）　禁止代替他人记分、接受他人代替记分或者组织、介绍他人实施代替记分。
直接禁止行为
-/
def check_8e6dd975685d_10 : Rule := ⟨.direct, "", "", "代替他人记分、接受他人代替记分或者组织、介绍他人实施代替记分"⟩
theorem rule_8e6dd975685d_10 (e : Evidence) :
    review check_8e6dd975685d_10 e = .conflict ↔ conflictFacts check_8e6dd975685d_10 e :=
  conflict_iff check_8e6dd975685d_10 e
example : tests check_8e6dd975685d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十一条（节选）　不符合环境保护标准的企业和项目不得进入园区。
直接禁止行为
-/
def check_b0d80e4bd7f5_21 : Rule := ⟨.direct, "不符合环境保护标准的企业和项目", "", "进入园区"⟩
theorem rule_b0d80e4bd7f5_21 (e : Evidence) :
    review check_b0d80e4bd7f5_21 e = .conflict ↔ conflictFacts check_b0d80e4bd7f5_21 e :=
  conflict_iff check_b0d80e4bd7f5_21 e
example : tests check_b0d80e4bd7f5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十一条（节选）　任何单位和个人，不得擅自移动或者破坏保护区界标。
擅自行为限制
-/
def check_0f0b676b9184_11 : Rule := ⟨.unilateral, "任何单位和个人，", "擅自", "移动或者破坏保护区界标"⟩
theorem rule_0f0b676b9184_11 (e : Evidence) :
    review check_0f0b676b9184_11 e = .conflict ↔ conflictFacts check_0f0b676b9184_11 e :=
  conflict_iff check_0f0b676b9184_11 e
example : tests check_0f0b676b9184_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十三条（节选）　禁止任何单位和个人进入保护区的核心区。
直接禁止行为
-/
def check_0f0b676b9184_13 : Rule := ⟨.direct, "", "", "任何单位和个人进入保护区的核心区"⟩
theorem rule_0f0b676b9184_13 (e : Evidence) :
    review check_0f0b676b9184_13 e = .conflict ↔ conflictFacts check_0f0b676b9184_13 e :=
  conflict_iff check_0f0b676b9184_13 e
example : tests check_0f0b676b9184_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十四条（节选）　禁止在保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_0f0b676b9184_14 : Rule := ⟨.direct, "", "", "在保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_0f0b676b9184_14 (e : Evidence) :
    review check_0f0b676b9184_14 e = .conflict ↔ conflictFacts check_0f0b676b9184_14 e :=
  conflict_iff check_0f0b676b9184_14 e
example : tests check_0f0b676b9184_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十五条（节选）　严禁开设与保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_0f0b676b9184_15 : Rule := ⟨.direct, "", "", "开设与保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_0f0b676b9184_15 (e : Evidence) :
    review check_0f0b676b9184_15 e = .conflict ↔ conflictFacts check_0f0b676b9184_15 e :=
  conflict_iff check_0f0b676b9184_15 e
example : tests check_0f0b676b9184_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
