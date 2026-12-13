import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第四十三条（节选）　鼓励任何个人制止可能危及运营车辆运行安全和城市公共汽车客运设施、设备正常使用的行为，运营企业应当视情节给予其一定时限内优惠、免费乘车或者现金奖励等形式的奖励；被认定为见义勇为的，由市、县级人民政府依法给予奖励，其所在单位也可以予以适当奖励。
义务和选项分句分别核对
-/
def check_ff77a28c0f33_43 : Rule :=
  ⟨⟨"鼓励任何个人制止可能危及运营车辆运行安全和城市公共汽车客运设施、设备正常使用的行为，运营企业", .duty, "视情节给予其一定时限内优惠、免费乘车或者现金奖励等形式的奖励"⟩, ⟨"被认定为见义勇为的，由市、县级人民政府依法给予奖励，其所在单位也", .option, "予以适当奖励"⟩⟩
theorem rule_ff77a28c0f33_43 (a b : Evidence) :
    verified check_ff77a28c0f33_43.first a (review check_ff77a28c0f33_43 a b).1 ∧
    verified check_ff77a28c0f33_43.second b (review check_ff77a28c0f33_43 a b).2 :=
  verified_pair check_ff77a28c0f33_43 a b
example : tests check_ff77a28c0f33_43 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十一条（节选）　再生水设施应当有明显标志，任何单位和个人不得将再生水与自来水管道连接。
义务和禁令分句分别核对
-/
def check_b6fa0ff1c522_21 : Rule :=
  ⟨⟨"再生水设施", .duty, "有明显标志"⟩, ⟨"任何单位和个人", .ban, "将再生水与自来水管道连接"⟩⟩
theorem rule_b6fa0ff1c522_21 (a b : Evidence) :
    verified check_b6fa0ff1c522_21.first a (review check_b6fa0ff1c522_21 a b).1 ∧
    verified check_b6fa0ff1c522_21.second b (review check_b6fa0ff1c522_21 a b).2 :=
  verified_pair check_b6fa0ff1c522_21 a b
example : tests check_b6fa0ff1c522_21 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
