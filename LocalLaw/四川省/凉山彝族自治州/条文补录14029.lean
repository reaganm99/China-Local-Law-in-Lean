import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十三条（节选）　从事车辆维修、清洗、装饰和再生资源回收的，应当符合国土空间规划以及环境保护、城市市容要求，保持经营场所及周边环境整洁卫生，不得占用公共道路和公共场所。
义务和禁令分句分别核对
-/
def check_5fbb5c80a713_33 : Rule :=
  ⟨⟨"从事车辆维修、清洗、装饰和再生资源回收的，", .duty, "符合国土空间规划以及环境保护、城市市容要求，保持经营场所及周边环境整洁卫生"⟩, ⟨"", .ban, "占用公共道路和公共场所"⟩⟩
theorem rule_5fbb5c80a713_33 (a b : Evidence) :
    verified check_5fbb5c80a713_33.first a (review check_5fbb5c80a713_33 a b).1 ∧
    verified check_5fbb5c80a713_33.second b (review check_5fbb5c80a713_33 a b).2 :=
  verified_pair check_5fbb5c80a713_33 a b
example : tests check_5fbb5c80a713_33 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十四条（节选）　从事城市生活垃圾经营性清扫、收集、运输服务的单位，应当依法取得相应的许可证；未经许可，不得从事城市生活垃圾经营性清扫、收集、运输服务活动。
义务和禁令分句分别核对
-/
def check_5fbb5c80a713_44 : Rule :=
  ⟨⟨"从事城市生活垃圾经营性清扫、收集、运输服务的单位，", .duty, "依法取得相应的许可证"⟩, ⟨"未经许可，", .ban, "从事城市生活垃圾经营性清扫、收集、运输服务活动"⟩⟩
theorem rule_5fbb5c80a713_44 (a b : Evidence) :
    verified check_5fbb5c80a713_44.first a (review check_5fbb5c80a713_44 a b).1 ∧
    verified check_5fbb5c80a713_44.second b (review check_5fbb5c80a713_44 a b).2 :=
  verified_pair check_5fbb5c80a713_44 a b
example : tests check_5fbb5c80a713_44 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
