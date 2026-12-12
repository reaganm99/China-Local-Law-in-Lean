import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十七条（节选）　码头、装卸站、水上服务区等不得拒绝或者拖延接收船舶污染物。
直接禁止行为
-/
def check_a0207cd7bf41_27 : Rule := ⟨.direct, "码头、装卸站、水上服务区等", "", "拒绝或者拖延接收船舶污染物"⟩
theorem rule_a0207cd7bf41_27 (e : Evidence) :
    review check_a0207cd7bf41_27 e = .conflict ↔ conflictFacts check_a0207cd7bf41_27 e :=
  conflict_iff check_a0207cd7bf41_27 e
example : tests check_a0207cd7bf41_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第三十二条（节选）　载运易散发有毒有害气体货物的船舶，不得使用开舱通风的方式替代船舶洗舱。
直接禁止行为
-/
def check_a0207cd7bf41_32 : Rule := ⟨.direct, "载运易散发有毒有害气体货物的船舶，", "", "使用开舱通风的方式替代船舶洗舱"⟩
theorem rule_a0207cd7bf41_32 (e : Evidence) :
    review check_a0207cd7bf41_32 e = .conflict ↔ conflictFacts check_a0207cd7bf41_32 e :=
  conflict_iff check_a0207cd7bf41_32 e
example : tests check_a0207cd7bf41_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十七条（节选）　执收单位不得以任何形式将涉及分成的非税收入直接缴付或者拨付。
直接禁止行为
-/
def check_375558b297a5_27 : Rule := ⟨.direct, "执收单位", "", "以任何形式将涉及分成的非税收入直接缴付或者拨付"⟩
theorem rule_375558b297a5_27 (e : Evidence) :
    review check_375558b297a5_27 e = .conflict ↔ conflictFacts check_375558b297a5_27 e :=
  conflict_iff check_375558b297a5_27 e
example : tests check_375558b297a5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十九条（节选）　承印企业不得向省人民政府财政部门以外的单位或者个人提供非税收入票据。
直接禁止行为
-/
def check_375558b297a5_29 : Rule := ⟨.direct, "承印企业", "", "向省人民政府财政部门以外的单位或者个人提供非税收入票据"⟩
theorem rule_375558b297a5_29 (e : Evidence) :
    review check_375558b297a5_29 e = .conflict ↔ conflictFacts check_375558b297a5_29 e :=
  conflict_iff check_375558b297a5_29 e
example : tests check_375558b297a5_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十五条（节选）　不得将食品与有毒、有害物品一同贮存、运输；
直接禁止行为
-/
def check_fc44524b33ec_25 : Rule := ⟨.direct, "", "", "将食品与有毒、有害物品一同贮存、运输"⟩
theorem rule_fc44524b33ec_25 (e : Evidence) :
    review check_fc44524b33ec_25 e = .conflict ↔ conflictFacts check_fc44524b33ec_25 e :=
  conflict_iff check_fc44524b33ec_25 e
example : tests check_fc44524b33ec_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十八条（节选）　禁止利用餐厨废弃物或者餐厨废弃物的提炼物生产加工食品。
直接禁止行为
-/
def check_fc44524b33ec_28 : Rule := ⟨.direct, "", "", "利用餐厨废弃物或者餐厨废弃物的提炼物生产加工食品"⟩
theorem rule_fc44524b33ec_28 (e : Evidence) :
    review check_fc44524b33ec_28 e = .conflict ↔ conflictFacts check_fc44524b33ec_28 e :=
  conflict_iff check_fc44524b33ec_28 e
example : tests check_fc44524b33ec_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十六条（节选）　登记和备案不得收取费用。
直接禁止行为
-/
def check_fc44524b33ec_36 : Rule := ⟨.direct, "登记和备案", "", "收取费用"⟩
theorem rule_fc44524b33ec_36 (e : Evidence) :
    review check_fc44524b33ec_36 e = .conflict ↔ conflictFacts check_fc44524b33ec_36 e :=
  conflict_iff check_fc44524b33ec_36 e
example : tests check_fc44524b33ec_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第二十条（节选）　在分散式饮用水水源保护范围内，不得清洗盛农药容器、有农药残留的容器以及衣物；
直接禁止行为
-/
def check_18b619e11c8a_20 : Rule := ⟨.direct, "在分散式饮用水水源保护范围内，", "", "清洗盛农药容器、有农药残留的容器以及衣物"⟩
theorem rule_18b619e11c8a_20 (e : Evidence) :
    review check_18b619e11c8a_20 e = .conflict ↔ conflictFacts check_18b619e11c8a_20 e :=
  conflict_iff check_18b619e11c8a_20 e
example : tests check_18b619e11c8a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二十六条（节选）　水环境一级保护区内的建设项目不得缩小水域或者滩涂面积。
直接禁止行为
-/
def check_f2a9deaf6849_26 : Rule := ⟨.direct, "水环境一级保护区内的建设项目", "", "缩小水域或者滩涂面积"⟩
theorem rule_f2a9deaf6849_26 (e : Evidence) :
    review check_f2a9deaf6849_26 e = .conflict ↔ conflictFacts check_f2a9deaf6849_26 e :=
  conflict_iff check_f2a9deaf6849_26 e
example : tests check_f2a9deaf6849_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十一条（节选）　风景名胜区内禁止设置农贸市场。
直接禁止行为
-/
def check_f60178427837_21 : Rule := ⟨.direct, "风景名胜区内", "", "设置农贸市场"⟩
theorem rule_f60178427837_21 (e : Evidence) :
    review check_f60178427837_21 e = .conflict ↔ conflictFacts check_f60178427837_21 e :=
  conflict_iff check_f60178427837_21 e
example : tests check_f60178427837_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第二十二条（节选）　风景名胜区内禁止设置、张贴、发布户外商业广告。
直接禁止行为
-/
def check_f60178427837_22 : Rule := ⟨.direct, "风景名胜区内", "", "设置、张贴、发布户外商业广告"⟩
theorem rule_f60178427837_22 (e : Evidence) :
    review check_f60178427837_22 e = .conflict ↔ conflictFacts check_f60178427837_22 e :=
  conflict_iff check_f60178427837_22 e
example : tests check_f60178427837_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
