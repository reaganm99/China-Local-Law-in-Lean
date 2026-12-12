import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第二十九条（节选）　未设停放地点的，非机动车停放不得妨碍车辆行人通行、影响市容环境秩序。
直接禁止行为
-/
def check_ee42c72bc1f9_29 : Rule := ⟨.direct, "未设停放地点的，非机动车停放", "", "妨碍车辆行人通行、影响市容环境秩序"⟩
theorem rule_ee42c72bc1f9_29 (e : Evidence) :
    review check_ee42c72bc1f9_29 e = .conflict ↔ conflictFacts check_ee42c72bc1f9_29 e :=
  conflict_iff check_ee42c72bc1f9_29 e
example : tests check_ee42c72bc1f9_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十六条（节选）　限养区内，禁止从事犬只经营性养殖活动。
直接禁止行为
-/
def check_43cdc5e12ee2_26 : Rule := ⟨.direct, "限养区内，", "", "从事犬只经营性养殖活动"⟩
theorem rule_43cdc5e12ee2_26 (e : Evidence) :
    review check_43cdc5e12ee2_26 e = .conflict ↔ conflictFacts check_43cdc5e12ee2_26 e :=
  conflict_iff check_43cdc5e12ee2_26 e
example : tests check_43cdc5e12ee2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第十九条（节选）　禁止在非贮存地点倾倒、堆放医疗废物或者将医疗废物混入生活垃圾。
直接禁止行为
-/
def check_9a7985cd02ea_19 : Rule := ⟨.direct, "", "", "在非贮存地点倾倒、堆放医疗废物或者将医疗废物混入生活垃圾"⟩
theorem rule_9a7985cd02ea_19 (e : Evidence) :
    review check_9a7985cd02ea_19 e = .conflict ↔ conflictFacts check_9a7985cd02ea_19 e :=
  conflict_iff check_9a7985cd02ea_19 e
example : tests check_9a7985cd02ea_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十六条（节选）　餐饮、娱乐、宾馆、商场等服务性行业不得主动提供一次性用品。
直接禁止行为
-/
def check_d3ef94b8b963_16 : Rule := ⟨.direct, "餐饮、娱乐、宾馆、商场等服务性行业", "", "主动提供一次性用品"⟩
theorem rule_d3ef94b8b963_16 (e : Evidence) :
    review check_d3ef94b8b963_16 e = .conflict ↔ conflictFacts check_d3ef94b8b963_16 e :=
  conflict_iff check_d3ef94b8b963_16 e
example : tests check_d3ef94b8b963_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十一条（节选）　禁止将工业固体废物、建筑垃圾、危险废物、医疗废物以及园林绿化垃圾等混入生活垃圾。
直接禁止行为
-/
def check_d3ef94b8b963_21 : Rule := ⟨.direct, "", "", "将工业固体废物、建筑垃圾、危险废物、医疗废物以及园林绿化垃圾等混入生活垃圾"⟩
theorem rule_d3ef94b8b963_21 (e : Evidence) :
    review check_d3ef94b8b963_21 e = .conflict ↔ conflictFacts check_d3ef94b8b963_21 e :=
  conflict_iff check_d3ef94b8b963_21 e
example : tests check_d3ef94b8b963_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第十五条（节选）　电动自行车、机（电）动摩托车和机（电）动三轮车等车辆不得载客营运。
直接禁止行为
-/
def check_06a49b6dc57f_15 : Rule := ⟨.direct, "电动自行车、机（电）动摩托车和机（电）动三轮车等车辆", "", "载客营运"⟩
theorem rule_06a49b6dc57f_15 (e : Evidence) :
    review check_06a49b6dc57f_15 e = .conflict ↔ conflictFacts check_06a49b6dc57f_15 e :=
  conflict_iff check_06a49b6dc57f_15 e
example : tests check_06a49b6dc57f_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十二条（节选）　禁止在市、县人民政府划定的区域内焚烧冥纸、遗物和其他丧葬祭祀物品。
直接禁止行为
-/
def check_06a49b6dc57f_42 : Rule := ⟨.direct, "", "", "在市、县人民政府划定的区域内焚烧冥纸、遗物和其他丧葬祭祀物品"⟩
theorem rule_06a49b6dc57f_42 (e : Evidence) :
    review check_06a49b6dc57f_42 e = .conflict ↔ conflictFacts check_06a49b6dc57f_42 e :=
  conflict_iff check_06a49b6dc57f_42 e
example : tests check_06a49b6dc57f_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文节选
第十二条（节选）　禁止歧视、恐吓、谩骂、侮辱、殴打、虐待、遗弃老年人。
直接禁止行为
-/
def check_6bc60f43a4a2_12 : Rule := ⟨.direct, "", "", "歧视、恐吓、谩骂、侮辱、殴打、虐待、遗弃老年人"⟩
theorem rule_6bc60f43a4a2_12 (e : Evidence) :
    review check_6bc60f43a4a2_12 e = .conflict ↔ conflictFacts check_6bc60f43a4a2_12 e :=
  conflict_iff check_6bc60f43a4a2_12 e
example : tests check_6bc60f43a4a2_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第六条（节选）　禁止销售不符合强制性国家标准、未获得强制性产品认证的电动自行车。
直接禁止行为
-/
def check_e43c8de0c809_6 : Rule := ⟨.direct, "", "", "销售不符合强制性国家标准、未获得强制性产品认证的电动自行车"⟩
theorem rule_e43c8de0c809_6 (e : Evidence) :
    review check_e43c8de0c809_6 e = .conflict ↔ conflictFacts check_e43c8de0c809_6 e :=
  conflict_iff check_e43c8de0c809_6 e
example : tests check_e43c8de0c809_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第三十一条（节选）　风景名胜区管理机构和有关行政主管部门的工作人员，不得在景区内的企业兼职或者从事营利性活动。
直接禁止行为
-/
def check_71a5902281b4_31 : Rule := ⟨.direct, "风景名胜区管理机构和有关行政主管部门的工作人员，", "", "在景区内的企业兼职或者从事营利性活动"⟩
theorem rule_71a5902281b4_31 (e : Evidence) :
    review check_71a5902281b4_31 e = .conflict ↔ conflictFacts check_71a5902281b4_31 e :=
  conflict_iff check_71a5902281b4_31 e
example : tests check_71a5902281b4_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
