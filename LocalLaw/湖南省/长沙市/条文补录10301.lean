import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第七条（节选）　大溪河的达浒河坝以上、小溪河的株树桥电站大坝以上流域禁止建设污染水体的项目，禁止从事开山、挖石、毁林等危及山体稳定和破坏水土保持、损害水资源的行为。
禁令和禁令分句分别核对
-/
def check_9723e4b8a9b8_7 : Rule :=
  ⟨⟨"大溪河的达浒河坝以上、小溪河的株树桥电站大坝以上流域", .ban, "建设污染水体的项目"⟩, ⟨"", .ban, "从事开山、挖石、毁林等危及山体稳定和破坏水土保持、损害水资源的行为"⟩⟩
theorem rule_9723e4b8a9b8_7 (a b : Evidence) :
    verified check_9723e4b8a9b8_7.first a (review check_9723e4b8a9b8_7 a b).1 ∧
    verified check_9723e4b8a9b8_7.second b (review check_9723e4b8a9b8_7 a b).2 :=
  verified_pair check_9723e4b8a9b8_7 a b
example : tests check_9723e4b8a9b8_7 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十四条（节选）　禁止犬只进入的单位和场所，其管理者应当在入口处设置明显的禁入标识，并履行劝阻职责。
禁令和义务分句分别核对
-/
def check_ec363f4c69fb_24 : Rule :=
  ⟨⟨"", .ban, "犬只进入的单位和场所"⟩, ⟨"其管理者", .duty, "在入口处设置明显的禁入标识，并履行劝阻职责"⟩⟩
theorem rule_ec363f4c69fb_24 (a b : Evidence) :
    verified check_ec363f4c69fb_24.first a (review check_ec363f4c69fb_24 a b).1 ∧
    verified check_ec363f4c69fb_24.second b (review check_ec363f4c69fb_24 a b).2 :=
  verified_pair check_ec363f4c69fb_24 a b
example : tests check_ec363f4c69fb_24 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第七条（节选）　在慈善公募活动中，捐赠人应当诚实守信，履行捐赠承诺；募捐人应当通过网站、电视或者报刊等媒体向社会公开受捐情况和捐赠人履行捐赠承诺的情况。
义务和义务分句分别核对
-/
def check_34afc8529bbb_7 : Rule :=
  ⟨⟨"在慈善公募活动中，捐赠人", .duty, "诚实守信，履行捐赠承诺"⟩, ⟨"募捐人", .duty, "通过网站、电视或者报刊等媒体向社会公开受捐情况和捐赠人履行捐赠承诺的情况"⟩⟩
theorem rule_34afc8529bbb_7 (a b : Evidence) :
    verified check_34afc8529bbb_7.first a (review check_34afc8529bbb_7 a b).1 ∧
    verified check_34afc8529bbb_7.second b (review check_34afc8529bbb_7 a b).2 :=
  verified_pair check_34afc8529bbb_7 a b
example : tests check_34afc8529bbb_7 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
