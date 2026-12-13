import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十五条（节选）　代表应围绕本市政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，在深入调查研究的基础上，提出建议、批评和意见。
义务履行逐份记录核对
-/
def check_fc288d91b5cd_35 : Rule :=
  ⟨"代表", .duty, "围绕本市政治、经济、文化、社会生活中的重大问题和人民群众普遍关心的问题，在深入调查研究的基础上，提出建议、批评和意见"⟩
theorem rule_fc288d91b5cd_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc288d91b5cd_35 s allSeen xs = positive check_fc288d91b5cd_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc288d91b5cd_35 x) ∧
    (review check_fc288d91b5cd_35 s allSeen xs = negative check_fc288d91b5cd_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc288d91b5cd_35 xs = .no) :=
  ⟨positive_iff check_fc288d91b5cd_35 s allSeen xs, negative_iff check_fc288d91b5cd_35 s allSeen xs⟩
example : tests check_fc288d91b5cd_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十九条（节选）　市人民代表大会常务委员会工作机构和各县（区）人民代表大会常务委员会，应加强组织协调工作，为代表提出建议、批评和意见提供服务。
义务履行逐份记录核对
-/
def check_fc288d91b5cd_39 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构和各县（区）人民代表大会常务委员会", .duty, "加强组织协调工作，为代表提出建议、批评和意见提供服务"⟩
theorem rule_fc288d91b5cd_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc288d91b5cd_39 s allSeen xs = positive check_fc288d91b5cd_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc288d91b5cd_39 x) ∧
    (review check_fc288d91b5cd_39 s allSeen xs = negative check_fc288d91b5cd_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc288d91b5cd_39 xs = .no) :=
  ⟨positive_iff check_fc288d91b5cd_39 s allSeen xs, negative_iff check_fc288d91b5cd_39 s allSeen xs⟩
example : tests check_fc288d91b5cd_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十五条（节选）　市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应通过信息、简报等多种形式，主动向代表通报工作情况，为代表知情、知政提供保障。
义务履行逐份记录核对
-/
def check_fc288d91b5cd_55 : Rule :=
  ⟨"市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", .duty, "通过信息、简报等多种形式，主动向代表通报工作情况，为代表知情、知政提供保障"⟩
theorem rule_fc288d91b5cd_55 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc288d91b5cd_55 s allSeen xs = positive check_fc288d91b5cd_55.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc288d91b5cd_55 x) ∧
    (review check_fc288d91b5cd_55 s allSeen xs = negative check_fc288d91b5cd_55.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc288d91b5cd_55 xs = .no) :=
  ⟨positive_iff check_fc288d91b5cd_55 s allSeen xs, negative_iff check_fc288d91b5cd_55 s allSeen xs⟩
example : tests check_fc288d91b5cd_55 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十五条（节选）　常务委员会应当在每年六至八月份审查和批准市人民政府提请的上一年度的本级决算草案；
义务履行逐份记录核对
-/
def check_53f650789672_25 : Rule :=
  ⟨"常务委员会", .duty, "在每年六至八月份审查和批准市人民政府提请的上一年度的本级决算草案"⟩
theorem rule_53f650789672_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_53f650789672_25 s allSeen xs = positive check_53f650789672_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_53f650789672_25 x) ∧
    (review check_53f650789672_25 s allSeen xs = negative check_53f650789672_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_53f650789672_25 xs = .no) :=
  ⟨positive_iff check_53f650789672_25 s allSeen xs, negative_iff check_53f650789672_25 s allSeen xs⟩
example : tests check_53f650789672_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第四十四条（节选）　市人民政府及其有关部门、县（区）人民政府可以根据本条例制定相应的实施细则。
可选行为逐份记录核对
-/
def check_d62ee5de5ed7_44 : Rule :=
  ⟨"市人民政府及其有关部门、县（区）人民政府", .permission, "根据本条例制定相应的实施细则"⟩
theorem rule_d62ee5de5ed7_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_d62ee5de5ed7_44 s allSeen xs = positive check_d62ee5de5ed7_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d62ee5de5ed7_44 x) ∧
    (review check_d62ee5de5ed7_44 s allSeen xs = negative check_d62ee5de5ed7_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d62ee5de5ed7_44 xs = .no) :=
  ⟨positive_iff check_d62ee5de5ed7_44 s allSeen xs, negative_iff check_d62ee5de5ed7_44 s allSeen xs⟩
example : tests check_d62ee5de5ed7_44 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第二十三条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_2d1ca9f2a705_23 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_2d1ca9f2a705_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_2d1ca9f2a705_23 s allSeen xs = positive check_2d1ca9f2a705_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2d1ca9f2a705_23 x) ∧
    (review check_2d1ca9f2a705_23 s allSeen xs = negative check_2d1ca9f2a705_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2d1ca9f2a705_23 xs = .no) :=
  ⟨positive_iff check_2d1ca9f2a705_23 s allSeen xs, negative_iff check_2d1ca9f2a705_23 s allSeen xs⟩
example : tests check_2d1ca9f2a705_23 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十条（节选）　有关机关或者单位应当按照主管机关规定的期限将协商结果报告主管机关。
义务履行逐份记录核对
-/
def check_4ea976024e74_10 : Rule :=
  ⟨"有关机关或者单位", .duty, "按照主管机关规定的期限将协商结果报告主管机关"⟩
theorem rule_4ea976024e74_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_4ea976024e74_10 s allSeen xs = positive check_4ea976024e74_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4ea976024e74_10 x) ∧
    (review check_4ea976024e74_10 s allSeen xs = negative check_4ea976024e74_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4ea976024e74_10 xs = .no) :=
  ⟨positive_iff check_4ea976024e74_10 s allSeen xs, negative_iff check_4ea976024e74_10 s allSeen xs⟩
example : tests check_4ea976024e74_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第九条（节选）　公民应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德；
义务履行逐份记录核对
-/
def check_4f8c9b50beff_9 : Rule :=
  ⟨"公民", .duty, "积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德"⟩
theorem rule_4f8c9b50beff_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_4f8c9b50beff_9 s allSeen xs = positive check_4f8c9b50beff_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4f8c9b50beff_9 x) ∧
    (review check_4f8c9b50beff_9 s allSeen xs = negative check_4f8c9b50beff_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4f8c9b50beff_9 xs = .no) :=
  ⟨positive_iff check_4f8c9b50beff_9 s allSeen xs, negative_iff check_4f8c9b50beff_9 s allSeen xs⟩
example : tests check_4f8c9b50beff_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十五条（节选）　各级人民政府水行政主管部门应组织有关专家定期对重要水利工程及设施进行检查。
义务履行逐份记录核对
-/
def check_f6f1d07f3e52_15 : Rule :=
  ⟨"各级人民政府水行政主管部门", .duty, "组织有关专家定期对重要水利工程及设施进行检查"⟩
theorem rule_f6f1d07f3e52_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_f6f1d07f3e52_15 s allSeen xs = positive check_f6f1d07f3e52_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f6f1d07f3e52_15 x) ∧
    (review check_f6f1d07f3e52_15 s allSeen xs = negative check_f6f1d07f3e52_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f6f1d07f3e52_15 xs = .no) :=
  ⟨positive_iff check_f6f1d07f3e52_15 s allSeen xs, negative_iff check_f6f1d07f3e52_15 s allSeen xs⟩
example : tests check_f6f1d07f3e52_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第三十二条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_d3f1b09438f5_32 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_d3f1b09438f5_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3f1b09438f5_32 s allSeen xs = positive check_d3f1b09438f5_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3f1b09438f5_32 x) ∧
    (review check_d3f1b09438f5_32 s allSeen xs = negative check_d3f1b09438f5_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3f1b09438f5_32 xs = .no) :=
  ⟨positive_iff check_d3f1b09438f5_32 s allSeen xs, negative_iff check_d3f1b09438f5_32 s allSeen xs⟩
example : tests check_d3f1b09438f5_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十四条（节选）　业主大会应当通过公开、公平、公正的市场竞争机制，依法选聘物业服务人。
义务履行逐份记录核对
-/
def check_6ce3c5d2fad8_44 : Rule :=
  ⟨"业主大会", .duty, "通过公开、公平、公正的市场竞争机制，依法选聘物业服务人"⟩
theorem rule_6ce3c5d2fad8_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_6ce3c5d2fad8_44 s allSeen xs = positive check_6ce3c5d2fad8_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6ce3c5d2fad8_44 x) ∧
    (review check_6ce3c5d2fad8_44 s allSeen xs = negative check_6ce3c5d2fad8_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6ce3c5d2fad8_44 xs = .no) :=
  ⟨positive_iff check_6ce3c5d2fad8_44 s allSeen xs, negative_iff check_6ce3c5d2fad8_44 s allSeen xs⟩
example : tests check_6ce3c5d2fad8_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
