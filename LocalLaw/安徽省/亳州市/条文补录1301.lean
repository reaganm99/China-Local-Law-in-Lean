import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第十六条（节选）　不得建设损害传统风貌的建筑物、构筑物和其他设施；
直接禁止行为
-/
def check_58af7047817d_16 : Rule := ⟨.direct, "", "", "建设损害传统风貌的建筑物、构筑物和其他设施"⟩
theorem rule_58af7047817d_16 (e : Evidence) :
    review check_58af7047817d_16 e = .conflict ↔ conflictFacts check_58af7047817d_16 e :=
  conflict_iff check_58af7047817d_16 e
example : tests check_58af7047817d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第十九条（节选）　物业服务企业不得以物业服务中的债权债务纠纷未解决、阶段工作未完成、业主欠交物业费等理由拒绝退出或者交接。
直接禁止行为
-/
def check_fc821af5943a_19 : Rule := ⟨.direct, "物业服务企业", "", "以物业服务中的债权债务纠纷未解决、阶段工作未完成、业主欠交物业费等理由拒绝退出或者交接"⟩
theorem rule_fc821af5943a_19 (e : Evidence) :
    review check_fc821af5943a_19 e = .conflict ↔ conflictFacts check_fc821af5943a_19 e :=
  conflict_iff check_fc821af5943a_19 e
example : tests check_fc821af5943a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第十五条（节选）　城市道路范围内，不得擅自新建架空管线设施。
擅自行为限制
-/
def check_ba2e2f132241_15 : Rule := ⟨.unilateral, "城市道路范围内，", "擅自", "新建架空管线设施"⟩
theorem rule_ba2e2f132241_15 (e : Evidence) :
    review check_ba2e2f132241_15 e = .conflict ↔ conflictFacts check_ba2e2f132241_15 e :=
  conflict_iff check_ba2e2f132241_15 e
example : tests check_ba2e2f132241_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第二十条（节选）　在城市道路和公共场地内，任何单位和个人不得擅自划定停车位、停车点；
擅自行为限制
-/
def check_ba2e2f132241_20 : Rule := ⟨.unilateral, "在城市道路和公共场地内，任何单位和个人", "擅自", "划定停车位、停车点"⟩
theorem rule_ba2e2f132241_20 (e : Evidence) :
    review check_ba2e2f132241_20 e = .conflict ↔ conflictFacts check_ba2e2f132241_20 e :=
  conflict_iff check_ba2e2f132241_20 e
example : tests check_ba2e2f132241_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第三十三条（节选）　禁止将餐厨废弃物排入城市雨污管网或者直接排入水体。
直接禁止行为
-/
def check_ba2e2f132241_33 : Rule := ⟨.direct, "", "", "将餐厨废弃物排入城市雨污管网或者直接排入水体"⟩
theorem rule_ba2e2f132241_33 (e : Evidence) :
    review check_ba2e2f132241_33 e = .conflict ↔ conflictFacts check_ba2e2f132241_33 e :=
  conflict_iff check_ba2e2f132241_33 e
example : tests check_ba2e2f132241_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第二十三条（节选）　禁止擅自在城市道路绿化带上开设出入口。
擅自行为限制
-/
def check_cf94f0279985_23 : Rule := ⟨.unilateral, "", "擅自", "在城市道路绿化带上开设出入口"⟩
theorem rule_cf94f0279985_23 (e : Evidence) :
    review check_cf94f0279985_23 e = .conflict ↔ conflictFacts check_cf94f0279985_23 e :=
  conflict_iff check_cf94f0279985_23 e
example : tests check_cf94f0279985_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《亳州市餐饮业油烟污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81f461867d4
原文节选
第八条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮项目。
直接禁止行为
-/
def check_4f72969ad21d_8 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮项目"⟩
theorem rule_4f72969ad21d_8 (e : Evidence) :
    review check_4f72969ad21d_8 e = .conflict ↔ conflictFacts check_4f72969ad21d_8 e :=
  conflict_iff check_4f72969ad21d_8 e
example : tests check_4f72969ad21d_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
