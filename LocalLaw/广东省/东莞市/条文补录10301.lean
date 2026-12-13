import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第十一条（节选）　符合法定要求的电子签名、电子印章、电子证照、电子档案、电子合同、电子会计凭证等电子材料及其相关数据与纸质材料具有同等法律效力，市场主体在申请办理各类政务服务、公用事业服务时可以选择使用电子材料，有关部门不得要求市场主体再提供纸质材料。
选项和禁令分句分别核对
-/
def check_1b25e04c884f_11 : Rule :=
  ⟨⟨"符合法定要求的电子签名、电子印章、电子证照、电子档案、电子合同、电子会计凭证等电子材料及其相关数据与纸质材料具有同等法律效力，市场主体在申请办理各类政务服务、公用事业服务时", .option, "选择使用电子材料"⟩, ⟨"有关部门", .ban, "要求市场主体再提供纸质材料"⟩⟩
theorem rule_1b25e04c884f_11 (a b : Evidence) :
    verified check_1b25e04c884f_11.first a (review check_1b25e04c884f_11 a b).1 ∧
    verified check_1b25e04c884f_11.second b (review check_1b25e04c884f_11 a b).2 :=
  verified_pair check_1b25e04c884f_11 a b
example : tests check_1b25e04c884f_11 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第三十条（节选）　饮用水源保护区和准保护区内的单位和个人产生的工业废水、城镇污水和固体废弃物，禁止向水体排放、倾倒，应当按照水污染防治相关规定分类收集、集中处理。
禁令和义务分句分别核对
-/
def check_9e981f3d65a4_30 : Rule :=
  ⟨⟨"饮用水源保护区和准保护区内的单位和个人产生的工业废水、城镇污水和固体废弃物，", .ban, "向水体排放、倾倒"⟩, ⟨"", .duty, "按照水污染防治相关规定分类收集、集中处理"⟩⟩
theorem rule_9e981f3d65a4_30 (a b : Evidence) :
    verified check_9e981f3d65a4_30.first a (review check_9e981f3d65a4_30 a b).1 ∧
    verified check_9e981f3d65a4_30.second b (review check_9e981f3d65a4_30 a b).2 :=
  verified_pair check_9e981f3d65a4_30 a b
example : tests check_9e981f3d65a4_30 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
