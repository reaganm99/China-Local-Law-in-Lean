import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十八条（节选）　因历史建筑迁移拆卸的构件、部件，应当用于历史建筑的组装、还原；因历史建筑拆除拆卸的构件、部件，应当清点编号、妥善保存、合理利用。
义务和义务分句分别核对
-/
def check_d27836e9ba4b_48 : Rule :=
  ⟨⟨"因历史建筑迁移拆卸的构件、部件，", .duty, "用于历史建筑的组装、还原"⟩, ⟨"因历史建筑拆除拆卸的构件、部件，", .duty, "清点编号、妥善保存、合理利用"⟩⟩
theorem rule_d27836e9ba4b_48 (a b : Evidence) :
    verified check_d27836e9ba4b_48.first a (review check_d27836e9ba4b_48 a b).1 ∧
    verified check_d27836e9ba4b_48.second b (review check_d27836e9ba4b_48 a b).2 :=
  verified_pair check_d27836e9ba4b_48 a b
example : tests check_d27836e9ba4b_48 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第十三条（节选）　体育经营活动应当健康文明，禁止从事具有淫秽、赌博内容和其他有害消费者身心健康的活动。
义务和禁令分句分别核对
-/
def check_70f79fc066e5_13 : Rule :=
  ⟨⟨"体育经营活动", .duty, "健康文明"⟩, ⟨"", .ban, "从事具有淫秽、赌博内容和其他有害消费者身心健康的活动"⟩⟩
theorem rule_70f79fc066e5_13 (a b : Evidence) :
    verified check_70f79fc066e5_13.first a (review check_70f79fc066e5_13 a b).1 ∧
    verified check_70f79fc066e5_13.second b (review check_70f79fc066e5_13 a b).2 :=
  verified_pair check_70f79fc066e5_13 a b
example : tests check_70f79fc066e5_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第三十一条（节选）　城市供水企业应当按照国家规定的供水水压标准，保持不间断供水，禁止擅自停止供水。
义务和禁令分句分别核对
-/
def check_ae05c865e4a8_31 : Rule :=
  ⟨⟨"城市供水企业", .duty, "按照国家规定的供水水压标准，保持不间断供水"⟩, ⟨"", .ban, "擅自停止供水"⟩⟩
theorem rule_ae05c865e4a8_31 (a b : Evidence) :
    verified check_ae05c865e4a8_31.first a (review check_ae05c865e4a8_31 a b).1 ∧
    verified check_ae05c865e4a8_31.second b (review check_ae05c865e4a8_31 a b).2 :=
  verified_pair check_ae05c865e4a8_31 a b
example : tests check_ae05c865e4a8_31 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十三条（节选）　编制建设工程方案设计文件，应当满足编制初步设计文件和控制概算的需要；编制初步设计文件，应当满足编制施工招标文件、主要设备材料订货和编制施工图设计文件的需要。
义务和义务分句分别核对
-/
def check_09679902a487_23 : Rule :=
  ⟨⟨"编制建设工程方案设计文件，", .duty, "满足编制初步设计文件和控制概算的需要"⟩, ⟨"编制初步设计文件，", .duty, "满足编制施工招标文件、主要设备材料订货和编制施工图设计文件的需要"⟩⟩
theorem rule_09679902a487_23 (a b : Evidence) :
    verified check_09679902a487_23.first a (review check_09679902a487_23 a b).1 ∧
    verified check_09679902a487_23.second b (review check_09679902a487_23 a b).2 :=
  verified_pair check_09679902a487_23 a b
example : tests check_09679902a487_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十九条（节选）　一般保护区内，应当以提高绿化面积，发展生态农业、生态旅游为主，可以发展区域环境资源可承载的产业和进行必要的村镇建设。
义务和选项分句分别核对
-/
def check_d3c2dd0ec7f5_39 : Rule :=
  ⟨⟨"一般保护区内，", .duty, "以提高绿化面积，发展生态农业、生态旅游为主"⟩, ⟨"", .option, "发展区域环境资源可承载的产业和进行必要的村镇建设"⟩⟩
theorem rule_d3c2dd0ec7f5_39 (a b : Evidence) :
    verified check_d3c2dd0ec7f5_39.first a (review check_d3c2dd0ec7f5_39 a b).1 ∧
    verified check_d3c2dd0ec7f5_39.second b (review check_d3c2dd0ec7f5_39 a b).2 :=
  verified_pair check_d3c2dd0ec7f5_39 a b
example : tests check_d3c2dd0ec7f5_39 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三十条（节选）　集中供热期内，正常天气状况下，且室外温度不低于供热系统最低设计温度、建筑围护结构符合当时供热设计规范标准和室内供热系统正常运行条件下，供热企业应当保证用户卧室、起居室的室温不低于18℃；其他部位的室温应当符合国家住宅设计规范的温度要求。
义务和义务分句分别核对
-/
def check_e4c0864c3966_30 : Rule :=
  ⟨⟨"集中供热期内，正常天气状况下，且室外温度不低于供热系统最低设计温度、建筑围护结构符合当时供热设计规范标准和室内供热系统正常运行条件下，供热企业", .duty, "保证用户卧室、起居室的室温不低于18℃"⟩, ⟨"其他部位的室温", .duty, "符合国家住宅设计规范的温度要求"⟩⟩
theorem rule_e4c0864c3966_30 (a b : Evidence) :
    verified check_e4c0864c3966_30.first a (review check_e4c0864c3966_30 a b).1 ∧
    verified check_e4c0864c3966_30.second b (review check_e4c0864c3966_30 a b).2 :=
  verified_pair check_e4c0864c3966_30 a b
example : tests check_e4c0864c3966_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
