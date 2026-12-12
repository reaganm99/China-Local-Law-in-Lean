import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十条（节选）　禁止在居民区和学校、医院、疗养院、养老院等单位周边新建、改建、扩建有色金属冶炼、石油加工、焦化、化工、电镀、制革等可能造成土壤污染的建设项目。
直接禁止行为
-/
def check_4d5eaad957ba_10 : Rule := ⟨.direct, "", "", "在居民区和学校、医院、疗养院、养老院等单位周边新建、改建、扩建有色金属冶炼、石油加工、焦化、化工、电镀、制革等可能造成土壤污染的建设项目"⟩
theorem rule_4d5eaad957ba_10 (e : Evidence) :
    review check_4d5eaad957ba_10 e = .conflict ↔ conflictFacts check_4d5eaad957ba_10 e :=
  conflict_iff check_4d5eaad957ba_10 e
example : tests check_4d5eaad957ba_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十条（节选）　禁止将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦。
直接禁止行为
-/
def check_4d5eaad957ba_20 : Rule := ⟨.direct, "", "", "将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于土地复垦"⟩
theorem rule_4d5eaad957ba_20 (e : Evidence) :
    review check_4d5eaad957ba_20 e = .conflict ↔ conflictFacts check_4d5eaad957ba_20 e :=
  conflict_iff check_4d5eaad957ba_20 e
example : tests check_4d5eaad957ba_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十六条（节选）　任何单位不得将热费与热用户的其他费用捆绑收取。
直接禁止行为
-/
def check_8bd86154a2e1_26 : Rule := ⟨.direct, "任何单位", "", "将热费与热用户的其他费用捆绑收取"⟩
theorem rule_8bd86154a2e1_26 (e : Evidence) :
    review check_8bd86154a2e1_26 e = .conflict ↔ conflictFacts check_8bd86154a2e1_26 e :=
  conflict_iff check_8bd86154a2e1_26 e
example : tests check_8bd86154a2e1_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十三条（节选）　物业服务人不得篡改、泄露、出售业主和物业使用人的个人信息。
直接禁止行为
-/
def check_cde8c0d8a177_23 : Rule := ⟨.direct, "物业服务人", "", "篡改、泄露、出售业主和物业使用人的个人信息"⟩
theorem rule_cde8c0d8a177_23 (e : Evidence) :
    review check_cde8c0d8a177_23 e = .conflict ↔ conflictFacts check_cde8c0d8a177_23 e :=
  conflict_iff check_cde8c0d8a177_23 e
example : tests check_cde8c0d8a177_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十四条（节选）　原物业服务人不得擅自在约定期限或者合理期限内退出物业管理区域。
擅自行为限制
-/
def check_cde8c0d8a177_24 : Rule := ⟨.unilateral, "原物业服务人", "擅自", "在约定期限或者合理期限内退出物业管理区域"⟩
theorem rule_cde8c0d8a177_24 (e : Evidence) :
    review check_cde8c0d8a177_24 e = .conflict ↔ conflictFacts check_cde8c0d8a177_24 e :=
  conflict_iff check_cde8c0d8a177_24 e
example : tests check_cde8c0d8a177_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第十七条（节选）　禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_6aecc2db863b_17 : Rule := ⟨.direct, "", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_6aecc2db863b_17 (e : Evidence) :
    review check_6aecc2db863b_17 e = .conflict ↔ conflictFacts check_6aecc2db863b_17 e :=
  conflict_iff check_6aecc2db863b_17 e
example : tests check_6aecc2db863b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十六条（节选）　在旅游景区（点）内，禁止从事非法宗教活动。
直接禁止行为
-/
def check_6c421be4ed2c_26 : Rule := ⟨.direct, "在旅游景区（点）内，", "", "从事非法宗教活动"⟩
theorem rule_6c421be4ed2c_26 (e : Evidence) :
    review check_6c421be4ed2c_26 e = .conflict ↔ conflictFacts check_6c421be4ed2c_26 e :=
  conflict_iff check_6c421be4ed2c_26 e
example : tests check_6c421be4ed2c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十五条（节选）　其他任何单位、个人不得侵占或者设置停车障碍。
直接禁止行为
-/
def check_7715a93d7ca0_15 : Rule := ⟨.direct, "其他任何单位、个人", "", "侵占或者设置停车障碍"⟩
theorem rule_7715a93d7ca0_15 (e : Evidence) :
    review check_7715a93d7ca0_15 e = .conflict ↔ conflictFacts check_7715a93d7ca0_15 e :=
  conflict_iff check_7715a93d7ca0_15 e
example : tests check_7715a93d7ca0_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十二条（节选）　不得擅自拆除具有传统风貌特色的建筑。
擅自行为限制
-/
def check_463ffca66613_12 : Rule := ⟨.unilateral, "", "擅自", "拆除具有传统风貌特色的建筑"⟩
theorem rule_463ffca66613_12 (e : Evidence) :
    review check_463ffca66613_12 e = .conflict ↔ conflictFacts check_463ffca66613_12 e :=
  conflict_iff check_463ffca66613_12 e
example : tests check_463ffca66613_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第九条（节选）　严禁不符合水源涵养功能定位的各类开发建设活动。
直接禁止行为
-/
def check_29d50d881d55_9 : Rule := ⟨.direct, "", "", "不符合水源涵养功能定位的各类开发建设活动"⟩
theorem rule_29d50d881d55_9 (e : Evidence) :
    review check_29d50d881d55_9 e = .conflict ↔ conflictFacts check_29d50d881d55_9 e :=
  conflict_iff check_29d50d881d55_9 e
example : tests check_29d50d881d55_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十八条（节选）　禁止未成年人吸烟。
直接禁止行为
-/
def check_aab4eb1745e5_18 : Rule := ⟨.direct, "", "", "未成年人吸烟"⟩
theorem rule_aab4eb1745e5_18 (e : Evidence) :
    review check_aab4eb1745e5_18 e = .conflict ↔ conflictFacts check_aab4eb1745e5_18 e :=
  conflict_iff check_aab4eb1745e5_18 e
example : tests check_aab4eb1745e5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第十五条（节选）　禁止生产、进口、销售列入国家淘汰名录的用水产品和设备。
直接禁止行为
-/
def check_3a026e843f07_15 : Rule := ⟨.direct, "", "", "生产、进口、销售列入国家淘汰名录的用水产品和设备"⟩
theorem rule_3a026e843f07_15 (e : Evidence) :
    review check_3a026e843f07_15 e = .conflict ↔ conflictFacts check_3a026e843f07_15 e :=
  conflict_iff check_3a026e843f07_15 e
example : tests check_3a026e843f07_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十二条（节选）　在草原防火管制区内，禁止一切野外用火。
直接禁止行为
-/
def check_ca3c3155b874_12 : Rule := ⟨.direct, "在草原防火管制区内，", "", "一切野外用火"⟩
theorem rule_ca3c3155b874_12 (e : Evidence) :
    review check_ca3c3155b874_12 e = .conflict ↔ conflictFacts check_ca3c3155b874_12 e :=
  conflict_iff check_ca3c3155b874_12 e
example : tests check_ca3c3155b874_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
