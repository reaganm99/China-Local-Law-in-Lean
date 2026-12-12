import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十条（节选）　单位和个人不得以设锁、长期停放废弃车辆或者非机动车等方式占用依法施划的公共停车泊位。
直接禁止行为
-/
def check_dca5e18cc380_20 : Rule := ⟨.direct, "单位和个人", "", "以设锁、长期停放废弃车辆或者非机动车等方式占用依法施划的公共停车泊位"⟩
theorem rule_dca5e18cc380_20 (e : Evidence) :
    review check_dca5e18cc380_20 e = .conflict ↔ conflictFacts check_dca5e18cc380_20 e :=
  conflict_iff check_dca5e18cc380_20 e
example : tests check_dca5e18cc380_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十二条（节选）　从事车辆清洗、修理的单位和个人，不得向道路、雨水排放口排泄污水、污染物或者堆放垃圾。
直接禁止行为
-/
def check_e7fe43f9acce_12 : Rule := ⟨.direct, "从事车辆清洗、修理的单位和个人，", "", "向道路、雨水排放口排泄污水、污染物或者堆放垃圾"⟩
theorem rule_e7fe43f9acce_12 (e : Evidence) :
    review check_e7fe43f9acce_12 e = .conflict ↔ conflictFacts check_e7fe43f9acce_12 e :=
  conflict_iff check_e7fe43f9acce_12 e
example : tests check_e7fe43f9acce_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十七条（节选）　在山区河道易发山体崩塌、滑坡、泥石流等地质灾害的河段，禁止从事开山采石、采矿、开荒等危及山体稳定的活动。
直接禁止行为
-/
def check_ffc351d45fd7_17 : Rule := ⟨.direct, "在山区河道易发山体崩塌、滑坡、泥石流等地质灾害的河段，", "", "从事开山采石、采矿、开荒等危及山体稳定的活动"⟩
theorem rule_ffc351d45fd7_17 (e : Evidence) :
    review check_ffc351d45fd7_17 e = .conflict ↔ conflictFacts check_ffc351d45fd7_17 e :=
  conflict_iff check_ffc351d45fd7_17 e
example : tests check_ffc351d45fd7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第二十二条（节选）　禁止在河道禁采区和禁采期从事河道采砂活动。
直接禁止行为
-/
def check_ffc351d45fd7_22 : Rule := ⟨.direct, "", "", "在河道禁采区和禁采期从事河道采砂活动"⟩
theorem rule_ffc351d45fd7_22 (e : Evidence) :
    review check_ffc351d45fd7_22 e = .conflict ↔ conflictFacts check_ffc351d45fd7_22 e :=
  conflict_iff check_ffc351d45fd7_22 e
example : tests check_ffc351d45fd7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十八条（节选）　红色文化遗址中发现的文献资料、实物等，任何单位或者个人不得哄抢、私分、藏匿。
直接禁止行为
-/
def check_131dc940e8c6_28 : Rule := ⟨.direct, "红色文化遗址中发现的文献资料、实物等，任何单位或者个人", "", "哄抢、私分、藏匿"⟩
theorem rule_131dc940e8c6_28 (e : Evidence) :
    review check_131dc940e8c6_28 e = .conflict ↔ conflictFacts check_131dc940e8c6_28 e :=
  conflict_iff check_131dc940e8c6_28 e
example : tests check_131dc940e8c6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
