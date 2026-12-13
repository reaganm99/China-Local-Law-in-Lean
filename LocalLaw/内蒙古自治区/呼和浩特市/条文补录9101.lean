import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十条（节选）　常务委员会法制工作机构，可以对地方性法规的有关具体问题的询问同有关的专门委员会研究后，予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_6d9f1df4566d_60 : Rule :=
  ⟨"常务委员会法制工作机构", .permission, "对地方性法规的有关具体问题的询问同有关的专门委员会研究后，予以答复，并报常务委员会备案"⟩
theorem rule_6d9f1df4566d_60 (s allSeen : Fact) (xs : List Entry) :
    (review check_6d9f1df4566d_60 s allSeen xs = positive check_6d9f1df4566d_60.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6d9f1df4566d_60 x) ∧
    (review check_6d9f1df4566d_60 s allSeen xs = negative check_6d9f1df4566d_60.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6d9f1df4566d_60 xs = .no) :=
  ⟨positive_iff check_6d9f1df4566d_60 s allSeen xs, negative_iff check_6d9f1df4566d_60 s allSeen xs⟩
example : tests check_6d9f1df4566d_60 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五十六条（节选）　常务委员会应采取多种形式，加强同旗县区人民代表大会常务委员会的工作联系。
义务履行逐份记录核对
-/
def check_1e6d29cf4ee6_56 : Rule :=
  ⟨"常务委员会", .duty, "采取多种形式，加强同旗县区人民代表大会常务委员会的工作联系"⟩
theorem rule_1e6d29cf4ee6_56 (s allSeen : Fact) (xs : List Entry) :
    (review check_1e6d29cf4ee6_56 s allSeen xs = positive check_1e6d29cf4ee6_56.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1e6d29cf4ee6_56 x) ∧
    (review check_1e6d29cf4ee6_56 s allSeen xs = negative check_1e6d29cf4ee6_56.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1e6d29cf4ee6_56 xs = .no) :=
  ⟨positive_iff check_1e6d29cf4ee6_56 s allSeen xs, negative_iff check_1e6d29cf4ee6_56 s allSeen xs⟩
example : tests check_1e6d29cf4ee6_56 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第八条（节选）　各单位、乡、镇、街道办事处应当在每年十一月底前，将履行植树义务的适龄公民人数和拟采取的尽责方式，按属地管理如实报送当地绿化委员会；
义务履行逐份记录核对
-/
def check_8b889ea7ac66_8 : Rule :=
  ⟨"各单位、乡、镇、街道办事处", .duty, "在每年十一月底前，将履行植树义务的适龄公民人数和拟采取的尽责方式，按属地管理如实报送当地绿化委员会"⟩
theorem rule_8b889ea7ac66_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b889ea7ac66_8 s allSeen xs = positive check_8b889ea7ac66_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b889ea7ac66_8 x) ∧
    (review check_8b889ea7ac66_8 s allSeen xs = negative check_8b889ea7ac66_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b889ea7ac66_8 xs = .no) :=
  ⟨positive_iff check_8b889ea7ac66_8 s allSeen xs, negative_iff check_8b889ea7ac66_8 s allSeen xs⟩
example : tests check_8b889ea7ac66_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第二十二条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_8b889ea7ac66_22 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_8b889ea7ac66_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b889ea7ac66_22 s allSeen xs = positive check_8b889ea7ac66_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b889ea7ac66_22 x) ∧
    (review check_8b889ea7ac66_22 s allSeen xs = negative check_8b889ea7ac66_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b889ea7ac66_22 xs = .no) :=
  ⟨positive_iff check_8b889ea7ac66_22 s allSeen xs, negative_iff check_8b889ea7ac66_22 s allSeen xs⟩
example : tests check_8b889ea7ac66_22 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十七条（节选）　市、旗县区人民政府文物主管部门应当盘活博物馆资源，支持和指导博物馆提升，申请国家一级、二级、三级博物馆等级评估；
义务履行逐份记录核对
-/
def check_088866b86a31_17 : Rule :=
  ⟨"市、旗县区人民政府文物主管部门", .duty, "盘活博物馆资源，支持和指导博物馆提升，申请国家一级、二级、三级博物馆等级评估"⟩
theorem rule_088866b86a31_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_088866b86a31_17 s allSeen xs = positive check_088866b86a31_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_088866b86a31_17 x) ∧
    (review check_088866b86a31_17 s allSeen xs = negative check_088866b86a31_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_088866b86a31_17 xs = .no) :=
  ⟨positive_iff check_088866b86a31_17 s allSeen xs, negative_iff check_088866b86a31_17 s allSeen xs⟩
example : tests check_088866b86a31_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第九条（节选）　市、旗县区人民政府古树名木主管部门应当在全国古树名木资源普查间隔期内，适时开展古树名木资源补充调查；
义务履行逐份记录核对
-/
def check_0f193815e908_9 : Rule :=
  ⟨"市、旗县区人民政府古树名木主管部门", .duty, "在全国古树名木资源普查间隔期内，适时开展古树名木资源补充调查"⟩
theorem rule_0f193815e908_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_0f193815e908_9 s allSeen xs = positive check_0f193815e908_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0f193815e908_9 x) ∧
    (review check_0f193815e908_9 s allSeen xs = negative check_0f193815e908_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0f193815e908_9 xs = .no) :=
  ⟨positive_iff check_0f193815e908_9 s allSeen xs, negative_iff check_0f193815e908_9 s allSeen xs⟩
example : tests check_0f193815e908_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第四十九条（节选）　市人民政府可以依据本条例制定相关规定。
可选行为逐份记录核对
-/
def check_56ef24c27cfe_49 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定相关规定"⟩
theorem rule_56ef24c27cfe_49 (s allSeen : Fact) (xs : List Entry) :
    (review check_56ef24c27cfe_49 s allSeen xs = positive check_56ef24c27cfe_49.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_56ef24c27cfe_49 x) ∧
    (review check_56ef24c27cfe_49 s allSeen xs = negative check_56ef24c27cfe_49.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_56ef24c27cfe_49 xs = .no) :=
  ⟨positive_iff check_56ef24c27cfe_49 s allSeen xs, negative_iff check_56ef24c27cfe_49 s allSeen xs⟩
example : tests check_56ef24c27cfe_49 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第三十六条（节选）　市人民政府可以根据本条例制定相关规定。
可选行为逐份记录核对
-/
def check_207b63113ee8_36 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定相关规定"⟩
theorem rule_207b63113ee8_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_207b63113ee8_36 s allSeen xs = positive check_207b63113ee8_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_207b63113ee8_36 x) ∧
    (review check_207b63113ee8_36 s allSeen xs = negative check_207b63113ee8_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_207b63113ee8_36 xs = .no) :=
  ⟨positive_iff check_207b63113ee8_36 s allSeen xs, negative_iff check_207b63113ee8_36 s allSeen xs⟩
example : tests check_207b63113ee8_36 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第五条（节选）　各有关部门和单位应当在各自职责范围内配合做好城市道路设施管理工作。
义务履行逐份记录核对
-/
def check_096d2dc21377_5 : Rule :=
  ⟨"各有关部门和单位", .duty, "在各自职责范围内配合做好城市道路设施管理工作"⟩
theorem rule_096d2dc21377_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_096d2dc21377_5 s allSeen xs = positive check_096d2dc21377_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_096d2dc21377_5 x) ∧
    (review check_096d2dc21377_5 s allSeen xs = negative check_096d2dc21377_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_096d2dc21377_5 xs = .no) :=
  ⟨positive_iff check_096d2dc21377_5 s allSeen xs, negative_iff check_096d2dc21377_5 s allSeen xs⟩
example : tests check_096d2dc21377_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十七条（节选）　市人民政府和土默特左旗、新城区、回民区、赛罕区人民政府应当在大青山前坡生态保护区域内建设污水处理设施及配套管网。
义务履行逐份记录核对
-/
def check_ccca55c5d98f_17 : Rule :=
  ⟨"市人民政府和土默特左旗、新城区、回民区、赛罕区人民政府", .duty, "在大青山前坡生态保护区域内建设污水处理设施及配套管网"⟩
theorem rule_ccca55c5d98f_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_ccca55c5d98f_17 s allSeen xs = positive check_ccca55c5d98f_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ccca55c5d98f_17 x) ∧
    (review check_ccca55c5d98f_17 s allSeen xs = negative check_ccca55c5d98f_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ccca55c5d98f_17 xs = .no) :=
  ⟨positive_iff check_ccca55c5d98f_17 s allSeen xs, negative_iff check_ccca55c5d98f_17 s allSeen xs⟩
example : tests check_ccca55c5d98f_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二十七条（节选）　市人民政府住房城乡建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，应当运用大数据、云计算、区块链等现代信息技术，提升保护利用、监督管理和游览服务的数字化、智慧化水平。
义务履行逐份记录核对
-/
def check_e2fa5d33bf04_27 : Rule :=
  ⟨"市人民政府住房城乡建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门", .duty, "运用大数据、云计算、区块链等现代信息技术，提升保护利用、监督管理和游览服务的数字化、智慧化水平"⟩
theorem rule_e2fa5d33bf04_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2fa5d33bf04_27 s allSeen xs = positive check_e2fa5d33bf04_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2fa5d33bf04_27 x) ∧
    (review check_e2fa5d33bf04_27 s allSeen xs = negative check_e2fa5d33bf04_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2fa5d33bf04_27 xs = .no) :=
  ⟨positive_iff check_e2fa5d33bf04_27 s allSeen xs, negative_iff check_e2fa5d33bf04_27 s allSeen xs⟩
example : tests check_e2fa5d33bf04_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二条（节选）　本市行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会，应当遵守本办法。
义务履行逐份记录核对
-/
def check_267bdf562330_2 : Rule :=
  ⟨"本市行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会", .duty, "遵守本办法"⟩
theorem rule_267bdf562330_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_267bdf562330_2 s allSeen xs = positive check_267bdf562330_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_267bdf562330_2 x) ∧
    (review check_267bdf562330_2 s allSeen xs = negative check_267bdf562330_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_267bdf562330_2 xs = .no) :=
  ⟨positive_iff check_267bdf562330_2 s allSeen xs, negative_iff check_267bdf562330_2 s allSeen xs⟩
example : tests check_267bdf562330_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十四条（节选）　市、旗县区劳动争议仲裁委员会，应当有同级工会代表参加。
义务履行逐份记录核对
-/
def check_267bdf562330_24 : Rule :=
  ⟨"市、旗县区劳动争议仲裁委员会", .duty, "有同级工会代表参加"⟩
theorem rule_267bdf562330_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_267bdf562330_24 s allSeen xs = positive check_267bdf562330_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_267bdf562330_24 x) ∧
    (review check_267bdf562330_24 s allSeen xs = negative check_267bdf562330_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_267bdf562330_24 xs = .no) :=
  ⟨positive_iff check_267bdf562330_24 s allSeen xs, negative_iff check_267bdf562330_24 s allSeen xs⟩
example : tests check_267bdf562330_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十六条（节选）　市、旗县区人民政府应当创造公平就业环境，消除就业歧视，保障劳动者合法权益。
义务履行逐份记录核对
-/
def check_b867e2a67988_46 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "创造公平就业环境，消除就业歧视，保障劳动者合法权益"⟩
theorem rule_b867e2a67988_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_b867e2a67988_46 s allSeen xs = positive check_b867e2a67988_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b867e2a67988_46 x) ∧
    (review check_b867e2a67988_46 s allSeen xs = negative check_b867e2a67988_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b867e2a67988_46 xs = .no) :=
  ⟨positive_iff check_b867e2a67988_46 s allSeen xs, negative_iff check_b867e2a67988_46 s allSeen xs⟩
example : tests check_b867e2a67988_46 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十六条（节选）　招标人应当在招标文件中规范约定招标投标交易担保形式、金额或者比例、保证金收退时间等，鼓励使用电子保函。
义务履行逐份记录核对
-/
def check_ec59706402f5_16 : Rule :=
  ⟨"招标人", .duty, "在招标文件中规范约定招标投标交易担保形式、金额或者比例、保证金收退时间等，鼓励使用电子保函"⟩
theorem rule_ec59706402f5_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_ec59706402f5_16 s allSeen xs = positive check_ec59706402f5_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ec59706402f5_16 x) ∧
    (review check_ec59706402f5_16 s allSeen xs = negative check_ec59706402f5_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ec59706402f5_16 xs = .no) :=
  ⟨positive_iff check_ec59706402f5_16 s allSeen xs, negative_iff check_ec59706402f5_16 s allSeen xs⟩
example : tests check_ec59706402f5_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十六条（节选）　市、旗县区人民政府及有关部门应当科学规划，合理布局，建设和完善无障碍设施、过街天桥、非机动车停放区等便民利民的市政公用设施。
义务履行逐份记录核对
-/
def check_693b3424b1c4_26 : Rule :=
  ⟨"市、旗县区人民政府及有关部门", .duty, "科学规划，合理布局，建设和完善无障碍设施、过街天桥、非机动车停放区等便民利民的市政公用设施"⟩
theorem rule_693b3424b1c4_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_693b3424b1c4_26 s allSeen xs = positive check_693b3424b1c4_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_693b3424b1c4_26 x) ∧
    (review check_693b3424b1c4_26 s allSeen xs = negative check_693b3424b1c4_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_693b3424b1c4_26 xs = .no) :=
  ⟨positive_iff check_693b3424b1c4_26 s allSeen xs, negative_iff check_693b3424b1c4_26 s allSeen xs⟩
example : tests check_693b3424b1c4_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第五十四条（节选）　市人民政府可以根据本条例制定相关规定。
可选行为逐份记录核对
-/
def check_8804e5c6d0ff_54 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定相关规定"⟩
theorem rule_8804e5c6d0ff_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_8804e5c6d0ff_54 s allSeen xs = positive check_8804e5c6d0ff_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8804e5c6d0ff_54 x) ∧
    (review check_8804e5c6d0ff_54 s allSeen xs = negative check_8804e5c6d0ff_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8804e5c6d0ff_54 xs = .no) :=
  ⟨positive_iff check_8804e5c6d0ff_54 s allSeen xs, negative_iff check_8804e5c6d0ff_54 s allSeen xs⟩
example : tests check_8804e5c6d0ff_54 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十一条（节选）　国家机关、企业事业单位和其他组织应当保障本单位科学技术人员接受继续教育的权利。
义务履行逐份记录核对
-/
def check_adc4bb2b4d44_21 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", .duty, "保障本单位科学技术人员接受继续教育的权利"⟩
theorem rule_adc4bb2b4d44_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_adc4bb2b4d44_21 s allSeen xs = positive check_adc4bb2b4d44_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_adc4bb2b4d44_21 x) ∧
    (review check_adc4bb2b4d44_21 s allSeen xs = negative check_adc4bb2b4d44_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_adc4bb2b4d44_21 xs = .no) :=
  ⟨positive_iff check_adc4bb2b4d44_21 s allSeen xs, negative_iff check_adc4bb2b4d44_21 s allSeen xs⟩
example : tests check_adc4bb2b4d44_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十八条（节选）　市人民政府和新城区、赛罕区人民政府园林绿化主管部门应当注重文化轴带内生态环境与人文景观的融合与保护，提升景观品质、塑造文化氛围，打造文化展示和传承平台。
义务履行逐份记录核对
-/
def check_81a747b44da5_18 : Rule :=
  ⟨"市人民政府和新城区、赛罕区人民政府园林绿化主管部门", .duty, "注重文化轴带内生态环境与人文景观的融合与保护，提升景观品质、塑造文化氛围，打造文化展示和传承平台"⟩
theorem rule_81a747b44da5_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_81a747b44da5_18 s allSeen xs = positive check_81a747b44da5_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81a747b44da5_18 x) ∧
    (review check_81a747b44da5_18 s allSeen xs = negative check_81a747b44da5_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81a747b44da5_18 xs = .no) :=
  ⟨positive_iff check_81a747b44da5_18 s allSeen xs, negative_iff check_81a747b44da5_18 s allSeen xs⟩
example : tests check_81a747b44da5_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十八条（节选）　街道办事处应当了解和反映辖区基本民生保障需求，组织落实相关保障政策，配合区人民政府有关工作部门、人民团体等做好社会救助和帮扶工作。
义务履行逐份记录核对
-/
def check_f0d140b1bfe4_18 : Rule :=
  ⟨"街道办事处", .duty, "了解和反映辖区基本民生保障需求，组织落实相关保障政策，配合区人民政府有关工作部门、人民团体等做好社会救助和帮扶工作"⟩
theorem rule_f0d140b1bfe4_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0d140b1bfe4_18 s allSeen xs = positive check_f0d140b1bfe4_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0d140b1bfe4_18 x) ∧
    (review check_f0d140b1bfe4_18 s allSeen xs = negative check_f0d140b1bfe4_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0d140b1bfe4_18 xs = .no) :=
  ⟨positive_iff check_f0d140b1bfe4_18 s allSeen xs, negative_iff check_f0d140b1bfe4_18 s allSeen xs⟩
example : tests check_f0d140b1bfe4_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十一条（节选）　街道办事处应当根据辖区居民需求，协助有关工作部门或者引导市场主体建设集市、商铺、家政服务网点和平台，开展便民利民服务活动。
义务履行逐份记录核对
-/
def check_f0d140b1bfe4_21 : Rule :=
  ⟨"街道办事处", .duty, "根据辖区居民需求，协助有关工作部门或者引导市场主体建设集市、商铺、家政服务网点和平台，开展便民利民服务活动"⟩
theorem rule_f0d140b1bfe4_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_f0d140b1bfe4_21 s allSeen xs = positive check_f0d140b1bfe4_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f0d140b1bfe4_21 x) ∧
    (review check_f0d140b1bfe4_21 s allSeen xs = negative check_f0d140b1bfe4_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f0d140b1bfe4_21 xs = .no) :=
  ⟨positive_iff check_f0d140b1bfe4_21 s allSeen xs, negative_iff check_f0d140b1bfe4_21 s allSeen xs⟩
example : tests check_f0d140b1bfe4_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
