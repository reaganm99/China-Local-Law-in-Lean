import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第三十二条（节选）　本条例中，下列用语的含义是：（一）海洋牧场，是指在特定海域通过采取投放人工鱼礁等措施，构建的供水生生物繁殖、生长的良好场所。（二）人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，有目的地在自然海域中设置的人工构筑物。
按共同前提逐项核对前两项归属
-/
def check_ffb29b320ede_32 : Rule :=
  ⟨"本条例中，下列用语的含义是", .member, "海洋牧场，是指在特定海域通过采取投放人工鱼礁等措施，构建的供水生生物繁殖、生长的良好场所", "人工鱼礁，是指为修复和优化海洋生态环境，保护和增殖渔业资源，有目的地在自然海域中设置的人工构筑物"⟩
theorem rule_ffb29b320ede_32 (e : Evidence) (i : Position) :
    review check_ffb29b320ede_32 e i = .listed ↔
    e.applies check_ffb29b320ede_32 i (words check_ffb29b320ede_32 i) = .yes ∧
    e.fact check_ffb29b320ede_32 i (words check_ffb29b320ede_32 i) = .yes :=
  positive_iff check_ffb29b320ede_32 e i
example : tests check_ffb29b320ede_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第四十七条（节选）　违反本条例规定，电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款:（一）未建立电梯安全管理制度的；（二）未保持电梯通道畅通，影响电梯安全、应急救援、检验检测、维护保养的；
按共同前提逐项核对前两项归属
-/
def check_fc4a37c559f5_47 : Rule :=
  ⟨"违反本条例规定，电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款", .member, "未建立电梯安全管理制度的", "未保持电梯通道畅通，影响电梯安全、应急救援、检验检测、维护保养的"⟩
theorem rule_fc4a37c559f5_47 (e : Evidence) (i : Position) :
    review check_fc4a37c559f5_47 e i = .listed ↔
    e.applies check_fc4a37c559f5_47 i (words check_fc4a37c559f5_47 i) = .yes ∧
    e.fact check_fc4a37c559f5_47 i (words check_fc4a37c559f5_47 i) = .yes :=
  positive_iff check_fc4a37c559f5_47 e i
example : tests check_fc4a37c559f5_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
