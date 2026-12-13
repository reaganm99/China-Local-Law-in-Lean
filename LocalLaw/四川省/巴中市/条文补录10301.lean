import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第八条（节选）　企业可以自主选择办理渠道，涉企服务部门和单位不得限定办理渠道。
选项和禁令分句分别核对
-/
def check_d43d648e1cc1_8 : Rule :=
  ⟨⟨"企业", .option, "自主选择办理渠道"⟩, ⟨"涉企服务部门和单位", .ban, "限定办理渠道"⟩⟩
theorem rule_d43d648e1cc1_8 (a b : Evidence) :
    verified check_d43d648e1cc1_8.first a (review check_d43d648e1cc1_8 a b).1 ∧
    verified check_d43d648e1cc1_8.second b (review check_d43d648e1cc1_8 a b).2 :=
  verified_pair check_d43d648e1cc1_8 a b
example : tests check_d43d648e1cc1_8 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十八条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、大中型建筑等，应当按照不低于国家规定比例和标准配建、增建停车场；已建成的公共建筑、商业街区、居住区、大中型建筑等停车泊位不足的，应当及时改建或者扩建。
义务和义务分句分别核对
-/
def check_489506208185_18 : Rule :=
  ⟨⟨"新建、改建、扩建的公共建筑、商业街区、居住区、大中型建筑等，", .duty, "按照不低于国家规定比例和标准配建、增建停车场"⟩, ⟨"已建成的公共建筑、商业街区、居住区、大中型建筑等停车泊位不足的，", .duty, "及时改建或者扩建"⟩⟩
theorem rule_489506208185_18 (a b : Evidence) :
    verified check_489506208185_18.first a (review check_489506208185_18 a b).1 ∧
    verified check_489506208185_18.second b (review check_489506208185_18 a b).2 :=
  verified_pair check_489506208185_18 a b
example : tests check_489506208185_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十条（节选）　城镇规划区内的房屋建筑工程施工，除符合本条例第十九条规定外，还应当在工程主体作业层使用符合标准的密目防尘网进行封闭并保持整洁、牢固、无破损，高空施工层建筑垃圾采用管道或者装袋等密封方式清运，禁止高空抛掷、扬撒。
义务和禁令分句分别核对
-/
def check_8e7a61b3b04c_20 : Rule :=
  ⟨⟨"城镇规划区内的房屋建筑工程施工，除符合本条例第十九条规定外，还", .duty, "在工程主体作业层使用符合标准的密目防尘网进行封闭并保持整洁、牢固、无破损，高空施工层建筑垃圾采用管道或者装袋等密封方式清运"⟩, ⟨"", .ban, "高空抛掷、扬撒"⟩⟩
theorem rule_8e7a61b3b04c_20 (a b : Evidence) :
    verified check_8e7a61b3b04c_20.first a (review check_8e7a61b3b04c_20 a b).1 ∧
    verified check_8e7a61b3b04c_20.second b (review check_8e7a61b3b04c_20 a b).2 :=
  verified_pair check_8e7a61b3b04c_20 a b
example : tests check_8e7a61b3b04c_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十二条（节选）　建（构）筑物拆除工程完成后，应当对裸露场地进行覆盖；裸置时间超过三个月的，应当采取绿化、铺装等防尘措施。
义务和义务分句分别核对
-/
def check_8e7a61b3b04c_22 : Rule :=
  ⟨⟨"建（构）筑物拆除工程完成后，", .duty, "对裸露场地进行覆盖"⟩, ⟨"裸置时间超过三个月的，", .duty, "采取绿化、铺装等防尘措施"⟩⟩
theorem rule_8e7a61b3b04c_22 (a b : Evidence) :
    verified check_8e7a61b3b04c_22.first a (review check_8e7a61b3b04c_22 a b).1 ∧
    verified check_8e7a61b3b04c_22.second b (review check_8e7a61b3b04c_22 a b).2 :=
  verified_pair check_8e7a61b3b04c_22 a b
example : tests check_8e7a61b3b04c_22 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第三十一条（节选）　预拌混凝土（砂浆）生产应当在上料、配料、输送廊道、搅拌等过程中实行封闭运行，并采取洒水、喷淋等防尘措施；物料堆放和运输除遵守本条例第二十九条、第三十条的规定外，还应当在运输预拌混凝土（砂浆）的罐车上安装防止水泥浆、砂浆撒漏的接料装置。
义务和义务分句分别核对
-/
def check_8e7a61b3b04c_31 : Rule :=
  ⟨⟨"预拌混凝土（砂浆）生产", .duty, "在上料、配料、输送廊道、搅拌等过程中实行封闭运行，并采取洒水、喷淋等防尘措施"⟩, ⟨"物料堆放和运输除遵守本条例第二十九条、第三十条的规定外，还", .duty, "在运输预拌混凝土（砂浆）的罐车上安装防止水泥浆、砂浆撒漏的接料装置"⟩⟩
theorem rule_8e7a61b3b04c_31 (a b : Evidence) :
    verified check_8e7a61b3b04c_31.first a (review check_8e7a61b3b04c_31 a b).1 ∧
    verified check_8e7a61b3b04c_31.second b (review check_8e7a61b3b04c_31 a b).2 :=
  verified_pair check_8e7a61b3b04c_31 a b
example : tests check_8e7a61b3b04c_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
