import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第七条（节选）　推进证照分离改革，禁止违法设置市场主体登记注册前置许可条件。
直接禁止行为
-/
def check_10063d1d9c6d_7 : Rule := ⟨.direct, "推进证照分离改革，", "", "违法设置市场主体登记注册前置许可条件"⟩
theorem rule_10063d1d9c6d_7 (e : Evidence) :
    review check_10063d1d9c6d_7 e = .conflict ↔ conflictFacts check_10063d1d9c6d_7 e :=
  conflict_iff check_10063d1d9c6d_7 e
example : tests check_10063d1d9c6d_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十八条（节选）　实行行政许可清单制度，清单之外不得违法实施行政许可。
直接禁止行为
-/
def check_10063d1d9c6d_18 : Rule := ⟨.direct, "实行行政许可清单制度，清单之外", "", "违法实施行政许可"⟩
theorem rule_10063d1d9c6d_18 (e : Evidence) :
    review check_10063d1d9c6d_18 e = .conflict ↔ conflictFacts check_10063d1d9c6d_18 e :=
  conflict_iff check_10063d1d9c6d_18 e
example : tests check_10063d1d9c6d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十三条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立各类开发区和城市新区。
直接禁止行为
-/
def check_8f1c9dab5d9a_23 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立各类开发区和城市新区"⟩
theorem rule_8f1c9dab5d9a_23 (e : Evidence) :
    review check_8f1c9dab5d9a_23 e = .conflict ↔ conflictFacts check_8f1c9dab5d9a_23 e :=
  conflict_iff check_8f1c9dab5d9a_23 e
example : tests check_8f1c9dab5d9a_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第三十一条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_8f1c9dab5d9a_31 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_8f1c9dab5d9a_31 (e : Evidence) :
    review check_8f1c9dab5d9a_31 e = .conflict ↔ conflictFacts check_8f1c9dab5d9a_31 e :=
  conflict_iff check_8f1c9dab5d9a_31 e
example : tests check_8f1c9dab5d9a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第十八条（节选）　在雨水、污水分流区域，不得将雨水管网、污水管网相互混接。
直接禁止行为
-/
def check_2a9b5e9f7e0f_18 : Rule := ⟨.direct, "在雨水、污水分流区域，", "", "将雨水管网、污水管网相互混接"⟩
theorem rule_2a9b5e9f7e0f_18 (e : Evidence) :
    review check_2a9b5e9f7e0f_18 e = .conflict ↔ conflictFacts check_2a9b5e9f7e0f_18 e :=
  conflict_iff check_2a9b5e9f7e0f_18 e
example : tests check_2a9b5e9f7e0f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第二十二条（节选）　已报废的电梯不得转让、销售或者继续使用。
直接禁止行为
-/
def check_daae9d32e122_22 : Rule := ⟨.direct, "已报废的电梯", "", "转让、销售或者继续使用"⟩
theorem rule_daae9d32e122_22 (e : Evidence) :
    review check_daae9d32e122_22 e = .conflict ↔ conflictFacts check_daae9d32e122_22 e :=
  conflict_iff check_daae9d32e122_22 e
example : tests check_daae9d32e122_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第十八条（节选）　禁止在居民住宅楼的楼梯间、楼道、安全出口等区域停放非机动车。
直接禁止行为
-/
def check_b6fb4ffae0f5_18 : Rule := ⟨.direct, "", "", "在居民住宅楼的楼梯间、楼道、安全出口等区域停放非机动车"⟩
theorem rule_b6fb4ffae0f5_18 (e : Evidence) :
    review check_b6fb4ffae0f5_18 e = .conflict ↔ conflictFacts check_b6fb4ffae0f5_18 e :=
  conflict_iff check_b6fb4ffae0f5_18 e
example : tests check_b6fb4ffae0f5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
