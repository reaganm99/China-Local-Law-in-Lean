import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四十二条（节选）　非法定事由，不得擅自在旅游交通线路设点检查过往车辆。
擅自行为限制
-/
def check_3511dabcf897_42 : Rule := ⟨.unilateral, "非法定事由，", "擅自", "在旅游交通线路设点检查过往车辆"⟩
theorem rule_3511dabcf897_42 (e : Evidence) :
    review check_3511dabcf897_42 e = .conflict ↔ conflictFacts check_3511dabcf897_42 e :=
  conflict_iff check_3511dabcf897_42 e
example : tests check_3511dabcf897_42 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四十六条（节选）　不得擅自占用机场、车站、广场、道路、码头、停车场等公共区域向旅游者提供信息咨询、介绍旅游服务项目和推销商品等。
擅自行为限制
-/
def check_3511dabcf897_46 : Rule := ⟨.unilateral, "", "擅自", "占用机场、车站、广场、道路、码头、停车场等公共区域向旅游者提供信息咨询、介绍旅游服务项目和推销商品等"⟩
theorem rule_3511dabcf897_46 (e : Evidence) :
    review check_3511dabcf897_46 e = .conflict ↔ conflictFacts check_3511dabcf897_46 e :=
  conflict_iff check_3511dabcf897_46 e
example : tests check_3511dabcf897_46 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第十三条（节选）　讲解员仅限于本景区范围内为旅游者提供向导、讲解和咨询服务，不得超范围执业。
直接禁止行为
-/
def check_a99f6600d799_13 : Rule := ⟨.direct, "讲解员仅限于本景区范围内为旅游者提供向导、讲解和咨询服务，", "", "超范围执业"⟩
theorem rule_a99f6600d799_13 (e : Evidence) :
    review check_a99f6600d799_13 e = .conflict ↔ conflictFacts check_a99f6600d799_13 e :=
  conflict_iff check_a99f6600d799_13 e
example : tests check_a99f6600d799_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第九条（节选）　配套建设的停车设施未与主体工程同时验收和交付使用的，主体工程不得单独交付使用。
直接禁止行为
-/
def check_ccf69c6c2aaf_9 : Rule := ⟨.direct, "配套建设的停车设施未与主体工程同时验收和交付使用的，主体工程", "", "单独交付使用"⟩
theorem rule_ccf69c6c2aaf_9 (e : Evidence) :
    review check_ccf69c6c2aaf_9 e = .conflict ↔ conflictFacts check_ccf69c6c2aaf_9 e :=
  conflict_iff check_ccf69c6c2aaf_9 e
example : tests check_ccf69c6c2aaf_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
