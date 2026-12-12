import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十七条（节选）　行政许可事项实行清单管理，在清单之外不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_f5e52353b555_17 : Rule := ⟨.direct, "行政许可事项实行清单管理，在清单之外", "", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_f5e52353b555_17 (e : Evidence) :
    review check_f5e52353b555_17 e = .conflict ↔ conflictFacts check_f5e52353b555_17 e :=
  conflict_iff check_f5e52353b555_17 e
example : tests check_f5e52353b555_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十七条（节选）　不得在河道管理范围、水源地保护区、农村村庄道路两侧搭建畜禽养殖棚圈或者散养畜禽。
直接禁止行为
-/
def check_8447f03c27c9_37 : Rule := ⟨.direct, "", "", "在河道管理范围、水源地保护区、农村村庄道路两侧搭建畜禽养殖棚圈或者散养畜禽"⟩
theorem rule_8447f03c27c9_37 (e : Evidence) :
    review check_8447f03c27c9_37 e = .conflict ↔ conflictFacts check_8447f03c27c9_37 e :=
  conflict_iff check_8447f03c27c9_37 e
example : tests check_8447f03c27c9_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十九条（节选）　任何组织和个人未经登记不得从事骑马、乘驼体验游经营。
须事先办理手续
-/
def check_d778c271d5ab_19 : Rule := ⟨.prior .procedure, "任何组织和个人未经登记", "未经登记", "从事骑马、乘驼体验游经营"⟩
theorem rule_d778c271d5ab_19 (e : Evidence) :
    review check_d778c271d5ab_19 e = .conflict ↔ conflictFacts check_d778c271d5ab_19 e :=
  conflict_iff check_d778c271d5ab_19 e
example : tests check_d778c271d5ab_19 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第二十三条（节选）　禁止在人员密集场所、居住场所、地下车库、疏散救援通道、安全出口、消防通道等公共区域充电；
直接禁止行为
-/
def check_0519e3739ad1_23 : Rule := ⟨.direct, "", "", "在人员密集场所、居住场所、地下车库、疏散救援通道、安全出口、消防通道等公共区域充电"⟩
theorem rule_0519e3739ad1_23 (e : Evidence) :
    review check_0519e3739ad1_23 e = .conflict ↔ conflictFacts check_0519e3739ad1_23 e :=
  conflict_iff check_0519e3739ad1_23 e
example : tests check_0519e3739ad1_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十七条（节选）　在长城上，不得种植作物、栽种树木、放养牲畜。
直接禁止行为
-/
def check_f87695877851_17 : Rule := ⟨.direct, "在长城上，", "", "种植作物、栽种树木、放养牲畜"⟩
theorem rule_f87695877851_17 (e : Evidence) :
    review check_f87695877851_17 e = .conflict ↔ conflictFacts check_f87695877851_17 e :=
  conflict_iff check_f87695877851_17 e
example : tests check_f87695877851_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
