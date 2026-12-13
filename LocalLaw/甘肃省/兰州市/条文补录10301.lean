import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第三十一条（节选）　禁止携犬进入的区域，应当设置明显的禁入标志。
禁令和义务分句分别核对
-/
def check_f2baaa8d7e87_31 : Rule :=
  ⟨⟨"", .ban, "携犬进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标志"⟩⟩
theorem rule_f2baaa8d7e87_31 (a b : Evidence) :
    verified check_f2baaa8d7e87_31.first a (review check_f2baaa8d7e87_31 a b).1 ∧
    verified check_f2baaa8d7e87_31.second b (review check_f2baaa8d7e87_31 a b).2 :=
  verified_pair check_f2baaa8d7e87_31 a b
example : tests check_f2baaa8d7e87_31 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十四条（节选）　司法及执法机关在处置房屋、土地前应当向城乡规划主管部门了解有关规划情况，城乡规划部门应当予以配合。
义务和义务分句分别核对
-/
def check_63e4f5ba690c_54 : Rule :=
  ⟨⟨"司法及执法机关在处置房屋、土地前", .duty, "向城乡规划主管部门了解有关规划情况"⟩, ⟨"城乡规划部门", .duty, "予以配合"⟩⟩
theorem rule_63e4f5ba690c_54 (a b : Evidence) :
    verified check_63e4f5ba690c_54.first a (review check_63e4f5ba690c_54 a b).1 ∧
    verified check_63e4f5ba690c_54.second b (review check_63e4f5ba690c_54 a b).2 :=
  verified_pair check_63e4f5ba690c_54 a b
example : tests check_63e4f5ba690c_54 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十四条（节选）　在本市生产、销售及使用的车用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂应当不低于本市执行的比国家标准更高、更严的有关标准，市场监管部门应当加强监督管理，定期对车用燃料的质量进行监督抽查，并向社会公布抽查结果。
义务和义务分句分别核对
-/
def check_cb1297de6897_14 : Rule :=
  ⟨⟨"在本市生产、销售及使用的车用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂", .duty, "不低于本市执行的比国家标准更高、更严的有关标准"⟩, ⟨"市场监管部门", .duty, "加强监督管理，定期对车用燃料的质量进行监督抽查，并向社会公布抽查结果"⟩⟩
theorem rule_cb1297de6897_14 (a b : Evidence) :
    verified check_cb1297de6897_14.first a (review check_cb1297de6897_14 a b).1 ∧
    verified check_cb1297de6897_14.second b (review check_cb1297de6897_14 a b).2 :=
  verified_pair check_cb1297de6897_14 a b
example : tests check_cb1297de6897_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第三十一条（节选）　任何单位和个人都有权对机动车和非道路移动机械及其发动机排气污染行为进行投诉和举报，市生态环境主管部门、机构应当依法予以处理和答复。
权利和义务分句分别核对
-/
def check_cb1297de6897_31 : Rule :=
  ⟨⟨"任何单位和个人都", .right, "对机动车和非道路移动机械及其发动机排气污染行为进行投诉和举报"⟩, ⟨"市生态环境主管部门、机构", .duty, "依法予以处理和答复"⟩⟩
theorem rule_cb1297de6897_31 (a b : Evidence) :
    verified check_cb1297de6897_31.first a (review check_cb1297de6897_31 a b).1 ∧
    verified check_cb1297de6897_31.second b (review check_cb1297de6897_31 a b).2 :=
  verified_pair check_cb1297de6897_31 a b
example : tests check_cb1297de6897_31 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第四条（节选）　（三）清真食品企业的生产班组，必须配备保持清真饮食习俗的少数民族人员；从事原料采购、产品保管的工作人员和清真餐饮业的主要操作人员，必须由保持清真饮食习俗的少数民族人员担任。
义务和义务分句分别核对
-/
def check_b7995debe37b_4 : Rule :=
  ⟨⟨"（三）清真食品企业的生产班组，", .duty, "配备保持清真饮食习俗的少数民族人员"⟩, ⟨"从事原料采购、产品保管的工作人员和清真餐饮业的主要操作人员，", .duty, "由保持清真饮食习俗的少数民族人员担任"⟩⟩
theorem rule_b7995debe37b_4 (a b : Evidence) :
    verified check_b7995debe37b_4.first a (review check_b7995debe37b_4 a b).1 ∧
    verified check_b7995debe37b_4.second b (review check_b7995debe37b_4 a b).2 :=
  verified_pair check_b7995debe37b_4 a b
example : tests check_b7995debe37b_4 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
