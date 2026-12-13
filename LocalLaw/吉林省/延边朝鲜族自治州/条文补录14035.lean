import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第十四条（节选）　承运建筑垃圾的运输车辆应当按照规定的运输路线、时段，将建筑垃圾运往指定的处置场所，并采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、遗撒建筑垃圾。
义务和禁令分句分别核对
-/
def check_ee8032f9c823_14 : Rule :=
  ⟨⟨"承运建筑垃圾的运输车辆", .duty, "按照规定的运输路线、时段，将建筑垃圾运往指定的处置场所，并采取防扬散、防流失、防渗漏或者其他防止污染环境的措施"⟩, ⟨"", .ban, "擅自倾倒、堆放、丢弃、遗撒建筑垃圾"⟩⟩
theorem rule_ee8032f9c823_14 (a b : Evidence) :
    verified check_ee8032f9c823_14.first a (review check_ee8032f9c823_14 a b).1 ∧
    verified check_ee8032f9c823_14.second b (review check_ee8032f9c823_14 a b).2 :=
  verified_pair check_ee8032f9c823_14 a b
example : tests check_ee8032f9c823_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十七条（节选）　宾馆、饭店、餐馆、食堂等排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保油烟达标排放，不得将油烟排入下水管网。
义务和禁令分句分别核对
-/
def check_ee8032f9c823_27 : Rule :=
  ⟨⟨"宾馆、饭店、餐馆、食堂等排放油烟的餐饮服务业经营者", .duty, "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保油烟达标排放"⟩, ⟨"", .ban, "将油烟排入下水管网"⟩⟩
theorem rule_ee8032f9c823_27 (a b : Evidence) :
    verified check_ee8032f9c823_27.first a (review check_ee8032f9c823_27 a b).1 ∧
    verified check_ee8032f9c823_27.second b (review check_ee8032f9c823_27 a b).2 :=
  verified_pair check_ee8032f9c823_27 a b
example : tests check_ee8032f9c823_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
