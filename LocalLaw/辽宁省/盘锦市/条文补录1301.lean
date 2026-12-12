import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第二十五条（节选）　不得擅自在树上拉线吊灯、搭棚和吊挂其他物品。
擅自行为限制
-/
def check_7431e7d7edf4_25 : Rule := ⟨.unilateral, "", "擅自", "在树上拉线吊灯、搭棚和吊挂其他物品"⟩
theorem rule_7431e7d7edf4_25 (e : Evidence) :
    review check_7431e7d7edf4_25 e = .conflict ↔ conflictFacts check_7431e7d7edf4_25 e :=
  conflict_iff check_7431e7d7edf4_25 e
example : tests check_7431e7d7edf4_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四十六条（节选）　禁止将农业生产垃圾混入生活垃圾。
直接禁止行为
-/
def check_7431e7d7edf4_46 : Rule := ⟨.direct, "", "", "将农业生产垃圾混入生活垃圾"⟩
theorem rule_7431e7d7edf4_46 (e : Evidence) :
    review check_7431e7d7edf4_46 e = .conflict ↔ conflictFacts check_7431e7d7edf4_46 e :=
  conflict_iff check_7431e7d7edf4_46 e
example : tests check_7431e7d7edf4_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十六条（节选）　在依法划定的禁烧区域内，禁止露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_cd7a6bbd4b11_36 : Rule := ⟨.direct, "在依法划定的禁烧区域内，", "", "露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_cd7a6bbd4b11_36 (e : Evidence) :
    review check_cd7a6bbd4b11_36 e = .conflict ↔ conflictFacts check_cd7a6bbd4b11_36 e :=
  conflict_iff check_cd7a6bbd4b11_36 e
example : tests check_cd7a6bbd4b11_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四十条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_cd7a6bbd4b11_40 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_cd7a6bbd4b11_40 (e : Evidence) :
    review check_cd7a6bbd4b11_40 e = .conflict ↔ conflictFacts check_cd7a6bbd4b11_40 e :=
  conflict_iff check_cd7a6bbd4b11_40 e
example : tests check_cd7a6bbd4b11_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十八条（节选）　施工单位提供银行保函或者采用工程质量保证担保、工程质量保险等其他保证方式的，建设单位不得再预留工程质量保证金。
直接禁止行为
-/
def check_8dc7d9afe504_18 : Rule := ⟨.direct, "施工单位提供银行保函或者采用工程质量保证担保、工程质量保险等其他保证方式的，建设单位", "", "再预留工程质量保证金"⟩
theorem rule_8dc7d9afe504_18 (e : Evidence) :
    review check_8dc7d9afe504_18 e = .conflict ↔ conflictFacts check_8dc7d9afe504_18 e :=
  conflict_iff check_8dc7d9afe504_18 e
example : tests check_8dc7d9afe504_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第十四条（节选）　禁止转让、出租、炒买炒卖墓位或者格位。
直接禁止行为
-/
def check_dad7e0fe9aa0_14 : Rule := ⟨.direct, "", "", "转让、出租、炒买炒卖墓位或者格位"⟩
theorem rule_dad7e0fe9aa0_14 (e : Evidence) :
    review check_dad7e0fe9aa0_14 e = .conflict ↔ conflictFacts check_dad7e0fe9aa0_14 e :=
  conflict_iff check_dad7e0fe9aa0_14 e
example : tests check_dad7e0fe9aa0_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十条（节选）　其他组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_5f91d40d7d95_20 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_5f91d40d7d95_20 (e : Evidence) :
    review check_5f91d40d7d95_20 e = .conflict ↔ conflictFacts check_5f91d40d7d95_20 e :=
  conflict_iff check_5f91d40d7d95_20 e
example : tests check_5f91d40d7d95_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第十七条（节选）　农村生活用水不得实行包费制。
直接禁止行为
-/
def check_53638b5fc022_17 : Rule := ⟨.direct, "农村生活用水", "", "实行包费制"⟩
theorem rule_53638b5fc022_17 (e : Evidence) :
    review check_53638b5fc022_17 e = .conflict ↔ conflictFacts check_53638b5fc022_17 e :=
  conflict_iff check_53638b5fc022_17 e
example : tests check_53638b5fc022_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
