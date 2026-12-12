import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第十五条（节选）　禁止在万峰湖保护范围内建设不符合国家产业结构政策、不符合环境保护要求的项目。
直接禁止行为
-/
def check_ab2bef1e2114_15 : Rule := ⟨.direct, "", "", "在万峰湖保护范围内建设不符合国家产业结构政策、不符合环境保护要求的项目"⟩
theorem rule_ab2bef1e2114_15 (e : Evidence) :
    review check_ab2bef1e2114_15 e = .conflict ↔ conflictFacts check_ab2bef1e2114_15 e :=
  conflict_iff check_ab2bef1e2114_15 e
example : tests check_ab2bef1e2114_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第十四条（节选）　土地权利人不得擅自改变农贸市场土地使用权用途。
擅自行为限制
-/
def check_a218b639cc4c_14 : Rule := ⟨.unilateral, "土地权利人", "擅自", "改变农贸市场土地使用权用途"⟩
theorem rule_a218b639cc4c_14 (e : Evidence) :
    review check_a218b639cc4c_14 e = .conflict ↔ conflictFacts check_a218b639cc4c_14 e :=
  conflict_iff check_a218b639cc4c_14 e
example : tests check_a218b639cc4c_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第十六条（节选）　市、县（市、区）中心城区的农贸市场半径五百米范围内，有关行政主管部门不得批准设置销售农产品、农副产品的临时摊点。
直接禁止行为
-/
def check_a218b639cc4c_16 : Rule := ⟨.direct, "市、县（市、区）中心城区的农贸市场半径五百米范围内，有关行政主管部门", "", "批准设置销售农产品、农副产品的临时摊点"⟩
theorem rule_a218b639cc4c_16 (e : Evidence) :
    review check_a218b639cc4c_16 e = .conflict ↔ conflictFacts check_a218b639cc4c_16 e :=
  conflict_iff check_a218b639cc4c_16 e
example : tests check_a218b639cc4c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第二十一条（节选）　农贸市场开办者、经营管理者不得为无证无照经营以及制售假冒伪劣商品等违法行为提供场地、保管、仓储、运输等便利条件。
直接禁止行为
-/
def check_a218b639cc4c_21 : Rule := ⟨.direct, "农贸市场开办者、经营管理者", "", "为无证无照经营以及制售假冒伪劣商品等违法行为提供场地、保管、仓储、运输等便利条件"⟩
theorem rule_a218b639cc4c_21 (e : Evidence) :
    review check_a218b639cc4c_21 e = .conflict ↔ conflictFacts check_a218b639cc4c_21 e :=
  conflict_iff check_a218b639cc4c_21 e
example : tests check_a218b639cc4c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十七条（节选）　禁止在城市建筑物、构筑物、设施、街道地面、杆线、灯箱、路牌以及树木上涂写、喷绘、刻画。
直接禁止行为
-/
def check_5e148edcf900_17 : Rule := ⟨.direct, "", "", "在城市建筑物、构筑物、设施、街道地面、杆线、灯箱、路牌以及树木上涂写、喷绘、刻画"⟩
theorem rule_5e148edcf900_17 (e : Evidence) :
    review check_5e148edcf900_17 e = .conflict ↔ conflictFacts check_5e148edcf900_17 e :=
  conflict_iff check_5e148edcf900_17 e
example : tests check_5e148edcf900_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十一条（节选）　不得超范围、超剂量使用农业投入品危及芒果质量安全。
直接禁止行为
-/
def check_ce0ed6dd129c_11 : Rule := ⟨.direct, "", "", "超范围、超剂量使用农业投入品危及芒果质量安全"⟩
theorem rule_ce0ed6dd129c_11 (e : Evidence) :
    review check_ce0ed6dd129c_11 e = .conflict ↔ conflictFacts check_ce0ed6dd129c_11 e :=
  conflict_iff check_ce0ed6dd129c_11 e
example : tests check_ce0ed6dd129c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
