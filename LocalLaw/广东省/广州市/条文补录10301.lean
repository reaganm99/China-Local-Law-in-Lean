import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十二条（节选）　各代表团审议代表议案时，根据代表团的要求，提案代表应当到代表团听取意见；根据代表团或者提案代表的要求，有关机关、组织应当派有关负责人介绍情况。
义务和义务分句分别核对
-/
def check_9fcdfb0695fa_12 : Rule :=
  ⟨⟨"各代表团审议代表议案时，根据代表团的要求，提案代表", .duty, "到代表团听取意见"⟩, ⟨"根据代表团或者提案代表的要求，有关机关、组织", .duty, "派有关负责人介绍情况"⟩⟩
theorem rule_9fcdfb0695fa_12 (a b : Evidence) :
    verified check_9fcdfb0695fa_12.first a (review check_9fcdfb0695fa_12 a b).1 ∧
    verified check_9fcdfb0695fa_12.second b (review check_9fcdfb0695fa_12 a b).2 :=
  verified_pair check_9fcdfb0695fa_12 a b
example : tests check_9fcdfb0695fa_12 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第六十八条（节选）　市、区人民政府及其有关部门应当针对新技术、新产业、新业态、新模式的性质、特点，分类制定监管规则，建立政府、企业、协会以及资源提供者和消费者多方协同治理机制；制定的临时性、过渡性监管规则和措施，在确保质量和安全的基础上，可以适当降低抽查比例。
义务和选项分句分别核对
-/
def check_0b518ae15e59_68 : Rule :=
  ⟨⟨"市、区人民政府及其有关部门", .duty, "针对新技术、新产业、新业态、新模式的性质、特点，分类制定监管规则，建立政府、企业、协会以及资源提供者和消费者多方协同治理机制"⟩, ⟨"制定的临时性、过渡性监管规则和措施，在确保质量和安全的基础上，", .option, "适当降低抽查比例"⟩⟩
theorem rule_0b518ae15e59_68 (a b : Evidence) :
    verified check_0b518ae15e59_68.first a (review check_0b518ae15e59_68 a b).1 ∧
    verified check_0b518ae15e59_68.second b (review check_0b518ae15e59_68 a b).2 :=
  verified_pair check_0b518ae15e59_68 a b
example : tests check_0b518ae15e59_68 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十一条（节选）　在公共供水设施可以提供服务的农村地区，市、区人民政府应当组织供水单位建设供水设施。
选项和义务分句分别核对
-/
def check_4e2181b9fd90_51 : Rule :=
  ⟨⟨"在公共供水设施", .option, "提供服务的农村地区"⟩, ⟨"市、区人民政府", .duty, "组织供水单位建设供水设施"⟩⟩
theorem rule_4e2181b9fd90_51 (a b : Evidence) :
    verified check_4e2181b9fd90_51.first a (review check_4e2181b9fd90_51 a b).1 ∧
    verified check_4e2181b9fd90_51.second b (review check_4e2181b9fd90_51 a b).2 :=
  verified_pair check_4e2181b9fd90_51 a b
example : tests check_4e2181b9fd90_51 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第八条（节选）　行政街辖区内的农村地区，经区人民政府决定，可以划定为一般管理区；镇辖区内的住宅小区和镇人民政府所在地的城市建成区，经区人民政府决定，可以划定为严格管理区。
选项和选项分句分别核对
-/
def check_c559b71113f0_8 : Rule :=
  ⟨⟨"行政街辖区内的农村地区，经区人民政府决定，", .option, "划定为一般管理区"⟩, ⟨"镇辖区内的住宅小区和镇人民政府所在地的城市建成区，经区人民政府决定，", .option, "划定为严格管理区"⟩⟩
theorem rule_c559b71113f0_8 (a b : Evidence) :
    verified check_c559b71113f0_8.first a (review check_c559b71113f0_8 a b).1 ∧
    verified check_c559b71113f0_8.second b (review check_c559b71113f0_8 a b).2 :=
  verified_pair check_c559b71113f0_8 a b
example : tests check_c559b71113f0_8 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第七十六条（节选）　根据设立主体可以区分为公办（含公建民营）养老服务组织和民办养老服务组织；根据组织属性或者宗旨可以区分为公益性养老服务组织和经营性养老服务组织。
选项和选项分句分别核对
-/
def check_9082bdd79955_76 : Rule :=
  ⟨⟨"根据设立主体", .option, "区分为公办（含公建民营）养老服务组织和民办养老服务组织"⟩, ⟨"根据组织属性或者宗旨", .option, "区分为公益性养老服务组织和经营性养老服务组织"⟩⟩
theorem rule_9082bdd79955_76 (a b : Evidence) :
    verified check_9082bdd79955_76.first a (review check_9082bdd79955_76 a b).1 ∧
    verified check_9082bdd79955_76.second b (review check_9082bdd79955_76 a b).2 :=
  verified_pair check_9082bdd79955_76 a b
example : tests check_9082bdd79955_76 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四十条（节选）　南沙新区围填海项目应当经过科学论证，依法开展环境影响评价工作，保障河口地区泄洪纳潮安全，不得破坏海岸带、海域和海洋生态系统功能，统筹海岛保护、开发与建设。
义务和禁令分句分别核对
-/
def check_2779f59e98d6_40 : Rule :=
  ⟨⟨"南沙新区围填海项目", .duty, "经过科学论证，依法开展环境影响评价工作，保障河口地区泄洪纳潮安全"⟩, ⟨"", .ban, "破坏海岸带、海域和海洋生态系统功能，统筹海岛保护、开发与建设"⟩⟩
theorem rule_2779f59e98d6_40 (a b : Evidence) :
    verified check_2779f59e98d6_40.first a (review check_2779f59e98d6_40 a b).1 ∧
    verified check_2779f59e98d6_40.second b (review check_2779f59e98d6_40 a b).2 :=
  verified_pair check_2779f59e98d6_40 a b
example : tests check_2779f59e98d6_40 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第二十一条（节选）　任何单位和个人有权对餐饮浪费行为进行劝告，并可以向12345政府服务热线或者有关部门投诉举报。
权利和选项分句分别核对
-/
def check_dda2d2695802_21 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对餐饮浪费行为进行劝告"⟩, ⟨"并", .option, "向12345政府服务热线或者有关部门投诉举报"⟩⟩
theorem rule_dda2d2695802_21 (a b : Evidence) :
    verified check_dda2d2695802_21.first a (review check_dda2d2695802_21 a b).1 ∧
    verified check_dda2d2695802_21.second b (review check_dda2d2695802_21 a b).2 :=
  verified_pair check_dda2d2695802_21 a b
example : tests check_dda2d2695802_21 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
