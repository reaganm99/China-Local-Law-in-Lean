import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第十八条（节选）　公路、铁路、高压电力线路、输油管线、燃气干线管道等不得穿越历史文化街区和历史地段保护范围；已经建设的，应当按照规划逐步迁出。
禁令和义务分句分别核对
-/
def check_9db674fea313_18 : Rule :=
  ⟨⟨"公路、铁路、高压电力线路、输油管线、燃气干线管道等", .ban, "穿越历史文化街区和历史地段保护范围"⟩, ⟨"已经建设的，", .duty, "按照规划逐步迁出"⟩⟩
theorem rule_9db674fea313_18 (a b : Evidence) :
    verified check_9db674fea313_18.first a (review check_9db674fea313_18 a b).1 ∧
    verified check_9db674fea313_18.second b (review check_9db674fea313_18 a b).2 :=
  verified_pair check_9db674fea313_18 a b
example : tests check_9db674fea313_18 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第二十九条（节选）　城市管理行政主管部门应当建立巡查、检查制度，加强对户外广告设施和招牌的安全监督检查，也可以委托专业机构进行安全检测。
义务和选项分句分别核对
-/
def check_2d0f699c5cce_29 : Rule :=
  ⟨⟨"城市管理行政主管部门", .duty, "建立巡查、检查制度，加强对户外广告设施和招牌的安全监督检查"⟩, ⟨"也", .option, "委托专业机构进行安全检测"⟩⟩
theorem rule_2d0f699c5cce_29 (a b : Evidence) :
    verified check_2d0f699c5cce_29.first a (review check_2d0f699c5cce_29 a b).1 ∧
    verified check_2d0f699c5cce_29.second b (review check_2d0f699c5cce_29 a b).2 :=
  verified_pair check_2d0f699c5cce_29 a b
example : tests check_2d0f699c5cce_29 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第二十七条（节选）　国家工作人员应当履职尽责、勤政务实、廉洁奉公，行政执法人员应当严格规范公正文明执法。
义务和义务分句分别核对
-/
def check_f5323bec3bc2_27 : Rule :=
  ⟨⟨"国家工作人员", .duty, "履职尽责、勤政务实、廉洁奉公"⟩, ⟨"行政执法人员", .duty, "严格规范公正文明执法"⟩⟩
theorem rule_f5323bec3bc2_27 (a b : Evidence) :
    verified check_f5323bec3bc2_27.first a (review check_f5323bec3bc2_27 a b).1 ∧
    verified check_f5323bec3bc2_27.second b (review check_f5323bec3bc2_27 a b).2 :=
  verified_pair check_f5323bec3bc2_27 a b
example : tests check_f5323bec3bc2_27 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
