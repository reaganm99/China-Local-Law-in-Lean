import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第五条（节选）　保护资金用于历史建筑的保护和管理，不得挪作他用。
直接禁止行为
-/
def check_52afc730ab25_5 : Rule := ⟨.direct, "保护资金用于历史建筑的保护和管理，", "", "挪作他用"⟩
theorem rule_52afc730ab25_5 (e : Evidence) :
    review check_52afc730ab25_5 e = .conflict ↔ conflictFacts check_52afc730ab25_5 e :=
  conflict_iff check_52afc730ab25_5 e
example : tests check_52afc730ab25_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第十四条（节选）　禁止居民饲养烈性犬、大型犬。
直接禁止行为
-/
def check_3802efd37c2e_14 : Rule := ⟨.direct, "", "", "居民饲养烈性犬、大型犬"⟩
theorem rule_3802efd37c2e_14 (e : Evidence) :
    review check_3802efd37c2e_14 e = .conflict ↔ conflictFacts check_3802efd37c2e_14 e :=
  conflict_iff check_3802efd37c2e_14 e
example : tests check_3802efd37c2e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十八条（节选）　饲养宠物不得影响公共秩序和公共环境卫生。
直接禁止行为
-/
def check_9b3e344dd748_38 : Rule := ⟨.direct, "饲养宠物", "", "影响公共秩序和公共环境卫生"⟩
theorem rule_9b3e344dd748_38 (e : Evidence) :
    review check_9b3e344dd748_38 e = .conflict ↔ conflictFacts check_9b3e344dd748_38 e :=
  conflict_iff check_9b3e344dd748_38 e
example : tests check_9b3e344dd748_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第十六条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_41f11edd2e60_16 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_41f11edd2e60_16 (e : Evidence) :
    review check_41f11edd2e60_16 e = .conflict ↔ conflictFacts check_41f11edd2e60_16 e :=
  conflict_iff check_41f11edd2e60_16 e
example : tests check_41f11edd2e60_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第十七条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃烧煤炭、重油、渣油的供热锅炉；
直接禁止行为
-/
def check_41f11edd2e60_17 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃烧煤炭、重油、渣油的供热锅炉"⟩
theorem rule_41f11edd2e60_17 (e : Evidence) :
    review check_41f11edd2e60_17 e = .conflict ↔ conflictFacts check_41f11edd2e60_17 e :=
  conflict_iff check_41f11edd2e60_17 e
example : tests check_41f11edd2e60_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第二十二条（节选）　禁止在人口集中地区和居民住宅区内新建、改建和扩建产生有毒有害气体、恶臭气体的生产经营场所。
直接禁止行为
-/
def check_41f11edd2e60_22 : Rule := ⟨.direct, "", "", "在人口集中地区和居民住宅区内新建、改建和扩建产生有毒有害气体、恶臭气体的生产经营场所"⟩
theorem rule_41f11edd2e60_22 (e : Evidence) :
    review check_41f11edd2e60_22 e = .conflict ↔ conflictFacts check_41f11edd2e60_22 e :=
  conflict_iff check_41f11edd2e60_22 e
example : tests check_41f11edd2e60_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第三十四条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及国家和自治区划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_41f11edd2e60_34 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及国家和自治区划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_41f11edd2e60_34 (e : Evidence) :
    review check_41f11edd2e60_34 e = .conflict ↔ conflictFacts check_41f11edd2e60_34 e :=
  conflict_iff check_41f11edd2e60_34 e
example : tests check_41f11edd2e60_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第十四条（节选）　防火期内，禁止在森林草原防火区焚烧丧葬祭奠用品、逝者遗物。
直接禁止行为
-/
def check_d0747b4b4e1d_14 : Rule := ⟨.direct, "防火期内，", "", "在森林草原防火区焚烧丧葬祭奠用品、逝者遗物"⟩
theorem rule_d0747b4b4e1d_14 (e : Evidence) :
    review check_d0747b4b4e1d_14 e = .conflict ↔ conflictFacts check_d0747b4b4e1d_14 e :=
  conflict_iff check_d0747b4b4e1d_14 e
example : tests check_d0747b4b4e1d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第十九条（节选）　任何组织或者个人不得设置影响电梯使用、维护保养、检验、检测、应急救援等工作的设施或者障碍；
直接禁止行为
-/
def check_cfd7fc1dd184_19 : Rule := ⟨.direct, "任何组织或者个人", "", "设置影响电梯使用、维护保养、检验、检测、应急救援等工作的设施或者障碍"⟩
theorem rule_cfd7fc1dd184_19 (e : Evidence) :
    review check_cfd7fc1dd184_19 e = .conflict ↔ conflictFacts check_cfd7fc1dd184_19 e :=
  conflict_iff check_cfd7fc1dd184_19 e
example : tests check_cfd7fc1dd184_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
