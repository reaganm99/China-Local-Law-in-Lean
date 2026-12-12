import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二十一条（节选）　任何单位和个人未经批准不得占用城市道路和其他公共场所摆摊设点、销售或者加工制作商品。
须事先取得批准
-/
def check_0369012b6af4_21 : Rule := ⟨.prior .approval, "任何单位和个人未经批准", "未经批准", "占用城市道路和其他公共场所摆摊设点、销售或者加工制作商品"⟩
theorem rule_0369012b6af4_21 (e : Evidence) :
    review check_0369012b6af4_21 e = .conflict ↔ conflictFacts check_0369012b6af4_21 e :=
  conflict_iff check_0369012b6af4_21 e
example : tests check_0369012b6af4_21 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二十七条（节选）　禁止在河道、渠道管理范围内排放污水、倾倒垃圾和丢弃杂物。
直接禁止行为
-/
def check_0369012b6af4_27 : Rule := ⟨.direct, "", "", "在河道、渠道管理范围内排放污水、倾倒垃圾和丢弃杂物"⟩
theorem rule_0369012b6af4_27 (e : Evidence) :
    review check_0369012b6af4_27 e = .conflict ↔ conflictFacts check_0369012b6af4_27 e :=
  conflict_iff check_0369012b6af4_27 e
example : tests check_0369012b6af4_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_0369012b6af4_30 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_0369012b6af4_30 (e : Evidence) :
    review check_0369012b6af4_30 e = .conflict ↔ conflictFacts check_0369012b6af4_30 e :=
  conflict_iff check_0369012b6af4_30 e
example : tests check_0369012b6af4_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十八条（节选）　在屈家岭遗址保护范围内禁止审批村民住宅用地。
直接禁止行为
-/
def check_7f8ef39a9961_18 : Rule := ⟨.direct, "在屈家岭遗址保护范围内", "", "审批村民住宅用地"⟩
theorem rule_7f8ef39a9961_18 (e : Evidence) :
    review check_7f8ef39a9961_18 e = .conflict ↔ conflictFacts check_7f8ef39a9961_18 e :=
  conflict_iff check_7f8ef39a9961_18 e
example : tests check_7f8ef39a9961_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第二十条（节选）　禁止在十二时至十四时三十分、十八时至次日八时以及法定节假日进行产生噪声污染的住宅装饰装修活动。
直接禁止行为
-/
def check_b688ea95188a_20 : Rule := ⟨.direct, "", "", "在十二时至十四时三十分、十八时至次日八时以及法定节假日进行产生噪声污染的住宅装饰装修活动"⟩
theorem rule_b688ea95188a_20 (e : Evidence) :
    review check_b688ea95188a_20 e = .conflict ↔ conflictFacts check_b688ea95188a_20 e :=
  conflict_iff check_b688ea95188a_20 e
example : tests check_b688ea95188a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第三十条（节选）　禁止在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品。
直接禁止行为
-/
def check_ba0116bd5c90_30 : Rule := ⟨.direct, "", "", "在沮漳河流域生产、销售、使用含磷洗衣粉、洗涤剂、清洁剂等洗涤用品"⟩
theorem rule_ba0116bd5c90_30 (e : Evidence) :
    review check_ba0116bd5c90_30 e = .conflict ↔ conflictFacts check_ba0116bd5c90_30 e :=
  conflict_iff check_ba0116bd5c90_30 e
example : tests check_ba0116bd5c90_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第四十七条（节选）　禁止在漳河水库内游泳。
直接禁止行为
-/
def check_ba0116bd5c90_47 : Rule := ⟨.direct, "", "", "在漳河水库内游泳"⟩
theorem rule_ba0116bd5c90_47 (e : Evidence) :
    review check_ba0116bd5c90_47 e = .conflict ↔ conflictFacts check_ba0116bd5c90_47 e :=
  conflict_iff check_ba0116bd5c90_47 e
example : tests check_ba0116bd5c90_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第十一条（节选）　在苏家垄遗址保护范围内禁止新增村民住宅用地。
直接禁止行为
-/
def check_4fc121543f21_11 : Rule := ⟨.direct, "在苏家垄遗址保护范围内", "", "新增村民住宅用地"⟩
theorem rule_4fc121543f21_11 (e : Evidence) :
    review check_4fc121543f21_11 e = .conflict ↔ conflictFacts check_4fc121543f21_11 e :=
  conflict_iff check_4fc121543f21_11 e
example : tests check_4fc121543f21_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第十五条（节选）　在长湖保护区内，禁止从事餐饮、住宿、摆摊、设点等经营活动。
直接禁止行为
-/
def check_855748727ad2_15 : Rule := ⟨.direct, "在长湖保护区内，", "", "从事餐饮、住宿、摆摊、设点等经营活动"⟩
theorem rule_855748727ad2_15 (e : Evidence) :
    review check_855748727ad2_15 e = .conflict ↔ conflictFacts check_855748727ad2_15 e :=
  conflict_iff check_855748727ad2_15 e
example : tests check_855748727ad2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第十六条（节选）　在长湖保护区和长湖主要入湖河道管理范围内，禁止填湖建房、填湖建造公园、填湖造地、围湖造田、筑坝拦汊和其他侵占或者分割河湖水域的行为。
直接禁止行为
-/
def check_855748727ad2_16 : Rule := ⟨.direct, "在长湖保护区和长湖主要入湖河道管理范围内，", "", "填湖建房、填湖建造公园、填湖造地、围湖造田、筑坝拦汊和其他侵占或者分割河湖水域的行为"⟩
theorem rule_855748727ad2_16 (e : Evidence) :
    review check_855748727ad2_16 e = .conflict ↔ conflictFacts check_855748727ad2_16 e :=
  conflict_iff check_855748727ad2_16 e
example : tests check_855748727ad2_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第十七条（节选）　在长湖控制区和长湖主要入湖河道管理范围内，禁止从事可能对湖泊产生污染的项目建设和其他危害湖泊生态环境的活动。
直接禁止行为
-/
def check_855748727ad2_17 : Rule := ⟨.direct, "在长湖控制区和长湖主要入湖河道管理范围内，", "", "从事可能对湖泊产生污染的项目建设和其他危害湖泊生态环境的活动"⟩
theorem rule_855748727ad2_17 (e : Evidence) :
    review check_855748727ad2_17 e = .conflict ↔ conflictFacts check_855748727ad2_17 e :=
  conflict_iff check_855748727ad2_17 e
example : tests check_855748727ad2_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第二十二条（节选）　在长湖保护区内，禁止新建排污口；
直接禁止行为
-/
def check_855748727ad2_22 : Rule := ⟨.direct, "在长湖保护区内，", "", "新建排污口"⟩
theorem rule_855748727ad2_22 (e : Evidence) :
    review check_855748727ad2_22 e = .conflict ↔ conflictFacts check_855748727ad2_22 e :=
  conflict_iff check_855748727ad2_22 e
example : tests check_855748727ad2_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
