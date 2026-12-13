import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第三十条（节选）　区城市市容环境卫生行政主管部门或者其委托的城市街道办事处工作人员违反本条例规定为不符合条件的犬只办理注册登记的，市城市市容环境卫生行政主管部门应当责令其改正，并可撤销登记，收回养犬证和犬只标识。
条件与规范方向核对
-/
def check_09c82f26625d_30 : Rule :=
  ⟨"区城市市容环境卫生行政主管部门或者其委托的城市街道办事处工作人员违反本条例规定为不符合条件的犬只办理注册登记", .condition, "市城市市容环境卫生行政主管部门", .duty, "责令其改正，并可撤销登记，收回养犬证和犬只标识"⟩
theorem rule_09c82f26625d_30 (e : Evidence) :
    (review check_09c82f26625d_30 e = .missing ∨ review check_09c82f26625d_30 e = .prohibited) ↔
    conflict check_09c82f26625d_30 e := conflict_iff check_09c82f26625d_30 e
example : tests check_09c82f26625d_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十四条（节选）　房地产拍卖前，拍卖人应当到房地产市场行政主管部门核实房地产权属情况。
事项发生阶段核对
-/
def check_1f60d6f30c91_34 : Rule :=
  ⟨"房地产拍卖", .before, "拍卖人", .duty, "到房地产市场行政主管部门核实房地产权属情况"⟩
theorem rule_1f60d6f30c91_34 (e : Evidence) :
    (review check_1f60d6f30c91_34 e = .missing ∨ review check_1f60d6f30c91_34 e = .prohibited) ↔
    conflict check_1f60d6f30c91_34 e := conflict_iff check_1f60d6f30c91_34 e
example : tests check_1f60d6f30c91_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十条（节选）　死者遗嘱或者遗属要求火葬的，他人不得干预。
条件与规范方向核对
-/
def check_4793a41b5594_20 : Rule :=
  ⟨"死者遗嘱或者遗属要求火葬", .condition, "他人", .ban, "干预"⟩
theorem rule_4793a41b5594_20 (e : Evidence) :
    (review check_4793a41b5594_20 e = .missing ∨ review check_4793a41b5594_20 e = .prohibited) ↔
    conflict check_4793a41b5594_20 e := conflict_iff check_4793a41b5594_20 e
example : tests check_4793a41b5594_20 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十条（节选）　采矿权人终止矿山企业、关闭矿山的，应当到原发证机关申请办理《采矿许可证》注销登记手续，经审查批准，方可终止矿山企业、关闭矿山。
条件与规范方向核对
-/
def check_6360480652f7_30 : Rule :=
  ⟨"采矿权人终止矿山企业、关闭矿山", .condition, "", .duty, "到原发证机关申请办理《采矿许可证》注销登记手续，经审查批准，方可终止矿山企业、关闭矿山"⟩
theorem rule_6360480652f7_30 (e : Evidence) :
    (review check_6360480652f7_30 e = .missing ∨ review check_6360480652f7_30 e = .prohibited) ↔
    conflict check_6360480652f7_30 e := conflict_iff check_6360480652f7_30 e
example : tests check_6360480652f7_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十三条（节选）　计划用水单位通过调整产品和产业结构、改革工艺、建设中水设施和雨水利用设施等节水措施减少实际用水量的，其节余的年度用水指标可以依法有偿转让。
条件与规范方向核对
-/
def check_93431f97273a_13 : Rule :=
  ⟨"计划用水单位通过调整产品和产业结构、改革工艺、建设中水设施和雨水利用设施等节水措施减少实际用水量", .condition, "其节余的年度用水指标", .option, "依法有偿转让"⟩
theorem rule_93431f97273a_13 (e : Evidence) :
    (review check_93431f97273a_13 e = .missing ∨ review check_93431f97273a_13 e = .prohibited) ↔
    conflict check_93431f97273a_13 e := conflict_iff check_93431f97273a_13 e
example : tests check_93431f97273a_13 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
