import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第十二条（节选）　在公共交通枢纽和城郊结合部等可以实现自备车与公共交通换乘的地段，应当规划建设公共停车场，方便市民停车和换乘。
选项和义务分句分别核对
-/
def check_26dac7a75827_12 : Rule :=
  ⟨⟨"在公共交通枢纽和城郊结合部等", .option, "实现自备车与公共交通换乘的地段"⟩, ⟨"", .duty, "规划建设公共停车场，方便市民停车和换乘"⟩⟩
theorem rule_26dac7a75827_12 (a b : Evidence) :
    verified check_26dac7a75827_12.first a (review check_26dac7a75827_12 a b).1 ∧
    verified check_26dac7a75827_12.second b (review check_26dac7a75827_12 a b).2 :=
  verified_pair check_26dac7a75827_12 a b
example : tests check_26dac7a75827_12 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第二十三条（节选）　再生水利用设施应当设有明显标识，禁止将再生水管道与生活饮用水管道连接。
义务和禁令分句分别核对
-/
def check_6ce645655e0c_23 : Rule :=
  ⟨⟨"再生水利用设施", .duty, "设有明显标识"⟩, ⟨"", .ban, "将再生水管道与生活饮用水管道连接"⟩⟩
theorem rule_6ce645655e0c_23 (a b : Evidence) :
    verified check_6ce645655e0c_23.first a (review check_6ce645655e0c_23 a b).1 ∧
    verified check_6ce645655e0c_23.second b (review check_6ce645655e0c_23 a b).2 :=
  verified_pair check_6ce645655e0c_23 a b
example : tests check_6ce645655e0c_23 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二十四条（节选）　在规划通航河道上修建相关工程的，其梁底标高或者净空高度还应当符合航运技术要求；（二）修建穿河管道、地下空间工程等建（构）筑物，其设计顶标高应当与河床底标高保持技术规范规定的安全距离。
义务和义务分句分别核对
-/
def check_4b613b7f200e_24 : Rule :=
  ⟨⟨"在规划通航河道上修建相关工程的，其梁底标高或者净空高度还", .duty, "符合航运技术要求"⟩, ⟨"（二）修建穿河管道、地下空间工程等建（构）筑物，其设计顶标高", .duty, "与河床底标高保持技术规范规定的安全距离"⟩⟩
theorem rule_4b613b7f200e_24 (a b : Evidence) :
    verified check_4b613b7f200e_24.first a (review check_4b613b7f200e_24 a b).1 ∧
    verified check_4b613b7f200e_24.second b (review check_4b613b7f200e_24 a b).2 :=
  verified_pair check_4b613b7f200e_24 a b
example : tests check_4b613b7f200e_24 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十五条（节选）　汽车加气站的设置除应当符合国家和省有关规定外，还应当符合相关设计与施工规范。
义务和义务分句分别核对
-/
def check_96e9ff15fea7_15 : Rule :=
  ⟨⟨"汽车加气站的设置除", .duty, "符合国家和省有关规定外"⟩, ⟨"还", .duty, "符合相关设计与施工规范"⟩⟩
theorem rule_96e9ff15fea7_15 (a b : Evidence) :
    verified check_96e9ff15fea7_15.first a (review check_96e9ff15fea7_15 a b).1 ∧
    verified check_96e9ff15fea7_15.second b (review check_96e9ff15fea7_15 a b).2 :=
  verified_pair check_96e9ff15fea7_15 a b
example : tests check_96e9ff15fea7_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
