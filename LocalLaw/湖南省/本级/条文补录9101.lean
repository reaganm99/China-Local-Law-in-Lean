import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十三条（节选）　省人民政府、片区所在市、县（市、区）人民政府应当加大投入，安排资金支持自贸试验区建设发展。
义务履行逐份记录核对
-/
def check_d2f6b02d9abf_53 : Rule :=
  ⟨"省人民政府、片区所在市、县（市、区）人民政府", .duty, "加大投入，安排资金支持自贸试验区建设发展"⟩
theorem rule_d2f6b02d9abf_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_d2f6b02d9abf_53 s allSeen xs = positive check_d2f6b02d9abf_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d2f6b02d9abf_53 x) ∧
    (review check_d2f6b02d9abf_53 s allSeen xs = negative check_d2f6b02d9abf_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d2f6b02d9abf_53 xs = .no) :=
  ⟨positive_iff check_d2f6b02d9abf_53 s allSeen xs, negative_iff check_d2f6b02d9abf_53 s allSeen xs⟩
example : tests check_d2f6b02d9abf_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十一条（节选）　东江水力发电、供水等企业应当支持和配合做好东江湖水环境保护工作。
义务履行逐份记录核对
-/
def check_1194d1dd4b28_21 : Rule :=
  ⟨"东江水力发电、供水等企业", .duty, "支持和配合做好东江湖水环境保护工作"⟩
theorem rule_1194d1dd4b28_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_1194d1dd4b28_21 s allSeen xs = positive check_1194d1dd4b28_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1194d1dd4b28_21 x) ∧
    (review check_1194d1dd4b28_21 s allSeen xs = negative check_1194d1dd4b28_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1194d1dd4b28_21 xs = .no) :=
  ⟨positive_iff check_1194d1dd4b28_21 s allSeen xs, negative_iff check_1194d1dd4b28_21 s allSeen xs⟩
example : tests check_1194d1dd4b28_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二条（节选）　省人民代表大会常务委员会任免国家机关工作人员，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、充分发扬民主、严格依法办事有机统一，坚持党管干部原则和依法任免相统一。
义务履行逐份记录核对
-/
def check_6b30b4b9e108_2 : Rule :=
  ⟨"省人民代表大会常务委员会任免国家机关工作人员", .duty, "坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、充分发扬民主、严格依法办事有机统一，坚持党管干部原则和依法任免相统一"⟩
theorem rule_6b30b4b9e108_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_6b30b4b9e108_2 s allSeen xs = positive check_6b30b4b9e108_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6b30b4b9e108_2 x) ∧
    (review check_6b30b4b9e108_2 s allSeen xs = negative check_6b30b4b9e108_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6b30b4b9e108_2 xs = .no) :=
  ⟨positive_iff check_6b30b4b9e108_2 s allSeen xs, negative_iff check_6b30b4b9e108_2 s allSeen xs⟩
example : tests check_6b30b4b9e108_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第八条（节选）　街道办事处或者有关单位应当将处理情况和结果书面报告人大街道工委，人大街道工委报告县级人大常委会后，向人民代表大会代表通报。
义务履行逐份记录核对
-/
def check_40e638a27259_8 : Rule :=
  ⟨"街道办事处或者有关单位", .duty, "将处理情况和结果书面报告人大街道工委，人大街道工委报告县级人大常委会后，向人民代表大会代表通报"⟩
theorem rule_40e638a27259_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_40e638a27259_8 s allSeen xs = positive check_40e638a27259_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_40e638a27259_8 x) ∧
    (review check_40e638a27259_8 s allSeen xs = negative check_40e638a27259_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_40e638a27259_8 xs = .no) :=
  ⟨positive_iff check_40e638a27259_8 s allSeen xs, negative_iff check_40e638a27259_8 s allSeen xs⟩
example : tests check_40e638a27259_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十五条（节选）　人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，将执行决议的情况向本级人民代表大会常务委员会报告。
义务履行逐份记录核对
-/
def check_937e2cef25da_15 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院", .duty, "在决议规定的期限内，将执行决议的情况向本级人民代表大会常务委员会报告"⟩
theorem rule_937e2cef25da_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_937e2cef25da_15 s allSeen xs = positive check_937e2cef25da_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_937e2cef25da_15 x) ∧
    (review check_937e2cef25da_15 s allSeen xs = negative check_937e2cef25da_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_937e2cef25da_15 xs = .no) :=
  ⟨positive_iff check_937e2cef25da_15 s allSeen xs, negative_iff check_937e2cef25da_15 s allSeen xs⟩
example : tests check_937e2cef25da_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十七条（节选）　本行政区域内接收外国留学生进修汉语文及相关专业的学校、科研院所及其他机构，应当以普通话和规范汉字为基本的教学用语用字。
义务履行逐份记录核对
-/
def check_113011d98c25_17 : Rule :=
  ⟨"本行政区域内接收外国留学生进修汉语文及相关专业的学校、科研院所及其他机构", .duty, "以普通话和规范汉字为基本的教学用语用字"⟩
theorem rule_113011d98c25_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_113011d98c25_17 s allSeen xs = positive check_113011d98c25_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_113011d98c25_17 x) ∧
    (review check_113011d98c25_17 s allSeen xs = negative check_113011d98c25_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_113011d98c25_17 xs = .no) :=
  ⟨positive_iff check_113011d98c25_17 s allSeen xs, negative_iff check_113011d98c25_17 s allSeen xs⟩
example : tests check_113011d98c25_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十一条（节选）　城市、县人民政府城乡规划主管部门应当对城市总体规划、县城总体规划确定的规划建设用地范围，划定规划控制单元。
义务履行逐份记录核对
-/
def check_b1c5fb2e22f5_11 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门", .duty, "对城市总体规划、县城总体规划确定的规划建设用地范围，划定规划控制单元"⟩
theorem rule_b1c5fb2e22f5_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_b1c5fb2e22f5_11 s allSeen xs = positive check_b1c5fb2e22f5_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b1c5fb2e22f5_11 x) ∧
    (review check_b1c5fb2e22f5_11 s allSeen xs = negative check_b1c5fb2e22f5_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b1c5fb2e22f5_11 xs = .no) :=
  ⟨positive_iff check_b1c5fb2e22f5_11 s allSeen xs, negative_iff check_b1c5fb2e22f5_11 s allSeen xs⟩
example : tests check_b1c5fb2e22f5_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二条（节选）　工会、共产主义青年团、残疾人联合会等群团组织应当在各自工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_e1ec24e0b964_2 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等群团组织", .duty, "在各自工作范围内，做好维护妇女权益的工作"⟩
theorem rule_e1ec24e0b964_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_e1ec24e0b964_2 s allSeen xs = positive check_e1ec24e0b964_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e1ec24e0b964_2 x) ∧
    (review check_e1ec24e0b964_2 s allSeen xs = negative check_e1ec24e0b964_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e1ec24e0b964_2 xs = .no) :=
  ⟨positive_iff check_e1ec24e0b964_2 s allSeen xs, negative_iff check_e1ec24e0b964_2 s allSeen xs⟩
example : tests check_e1ec24e0b964_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十一条（节选）　地方各级劳动争议仲裁委员会应当有同级工会代表参加。
义务履行逐份记录核对
-/
def check_5b42be4ab311_21 : Rule :=
  ⟨"地方各级劳动争议仲裁委员会", .duty, "有同级工会代表参加"⟩
theorem rule_5b42be4ab311_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_5b42be4ab311_21 s allSeen xs = positive check_5b42be4ab311_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5b42be4ab311_21 x) ∧
    (review check_5b42be4ab311_21 s allSeen xs = negative check_5b42be4ab311_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5b42be4ab311_21 xs = .no) :=
  ⟨positive_iff check_5b42be4ab311_21 s allSeen xs, negative_iff check_5b42be4ab311_21 s allSeen xs⟩
example : tests check_5b42be4ab311_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十九条（节选）　工会应当在银行单独开列工会经费账户，依法独立管理工会经费。
义务履行逐份记录核对
-/
def check_5b42be4ab311_29 : Rule :=
  ⟨"工会", .duty, "在银行单独开列工会经费账户，依法独立管理工会经费"⟩
theorem rule_5b42be4ab311_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_5b42be4ab311_29 s allSeen xs = positive check_5b42be4ab311_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5b42be4ab311_29 x) ∧
    (review check_5b42be4ab311_29 s allSeen xs = negative check_5b42be4ab311_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5b42be4ab311_29 xs = .no) :=
  ⟨positive_iff check_5b42be4ab311_29 s allSeen xs, negative_iff check_5b42be4ab311_29 s allSeen xs⟩
example : tests check_5b42be4ab311_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第三十条（节选）　地方各级总工会、产业工会及基层工会，可以依法兴办企业、事业。
可选行为逐份记录核对
-/
def check_5b42be4ab311_30 : Rule :=
  ⟨"地方各级总工会、产业工会及基层工会", .permission, "依法兴办企业、事业"⟩
theorem rule_5b42be4ab311_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_5b42be4ab311_30 s allSeen xs = positive check_5b42be4ab311_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5b42be4ab311_30 x) ∧
    (review check_5b42be4ab311_30 s allSeen xs = negative check_5b42be4ab311_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5b42be4ab311_30 xs = .no) :=
  ⟨positive_iff check_5b42be4ab311_30 s allSeen xs, negative_iff check_5b42be4ab311_30 s allSeen xs⟩
example : tests check_5b42be4ab311_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第六条（节选）　村民委员会、村民小组应当组织和动员村民开展小型农田水利设施建设和维护管理。
义务履行逐份记录核对
-/
def check_1dfa1eef3b32_6 : Rule :=
  ⟨"村民委员会、村民小组", .duty, "组织和动员村民开展小型农田水利设施建设和维护管理"⟩
theorem rule_1dfa1eef3b32_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_1dfa1eef3b32_6 s allSeen xs = positive check_1dfa1eef3b32_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1dfa1eef3b32_6 x) ∧
    (review check_1dfa1eef3b32_6 s allSeen xs = negative check_1dfa1eef3b32_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1dfa1eef3b32_6 xs = .no) :=
  ⟨positive_iff check_1dfa1eef3b32_6 s allSeen xs, negative_iff check_1dfa1eef3b32_6 s allSeen xs⟩
example : tests check_1dfa1eef3b32_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第六条（节选）　省、邵阳市、新宁县人民政府应当支持、引导、帮助崀山风景名胜区及其外围保护区的村、组和村民发展生态农业、生态林业和旅游服务业。
义务履行逐份记录核对
-/
def check_a7a7aa1d3ac1_6 : Rule :=
  ⟨"省、邵阳市、新宁县人民政府", .duty, "支持、引导、帮助崀山风景名胜区及其外围保护区的村、组和村民发展生态农业、生态林业和旅游服务业"⟩
theorem rule_a7a7aa1d3ac1_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_a7a7aa1d3ac1_6 s allSeen xs = positive check_a7a7aa1d3ac1_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a7a7aa1d3ac1_6 x) ∧
    (review check_a7a7aa1d3ac1_6 s allSeen xs = negative check_a7a7aa1d3ac1_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a7a7aa1d3ac1_6 xs = .no) :=
  ⟨positive_iff check_a7a7aa1d3ac1_6 s allSeen xs, negative_iff check_a7a7aa1d3ac1_6 s allSeen xs⟩
example : tests check_a7a7aa1d3ac1_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十八条（节选）　景点解说人员应当经过专业培训，具备丹霞地质地貌知识和其他有关知识。
义务履行逐份记录核对
-/
def check_a7a7aa1d3ac1_28 : Rule :=
  ⟨"景点解说人员", .duty, "经过专业培训，具备丹霞地质地貌知识和其他有关知识"⟩
theorem rule_a7a7aa1d3ac1_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_a7a7aa1d3ac1_28 s allSeen xs = positive check_a7a7aa1d3ac1_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a7a7aa1d3ac1_28 x) ∧
    (review check_a7a7aa1d3ac1_28 s allSeen xs = negative check_a7a7aa1d3ac1_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a7a7aa1d3ac1_28 xs = .no) :=
  ⟨positive_iff check_a7a7aa1d3ac1_28 s allSeen xs, negative_iff check_a7a7aa1d3ac1_28 s allSeen xs⟩
example : tests check_a7a7aa1d3ac1_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十九条（节选）　进入崀山风景名胜区的游客和其他人员，应当爱护风景名胜资源和公共设施，维护环境卫生和公共秩序，遵守景区的有关管理规定。
义务履行逐份记录核对
-/
def check_a7a7aa1d3ac1_29 : Rule :=
  ⟨"进入崀山风景名胜区的游客和其他人员", .duty, "爱护风景名胜资源和公共设施，维护环境卫生和公共秩序，遵守景区的有关管理规定"⟩
theorem rule_a7a7aa1d3ac1_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_a7a7aa1d3ac1_29 s allSeen xs = positive check_a7a7aa1d3ac1_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a7a7aa1d3ac1_29 x) ∧
    (review check_a7a7aa1d3ac1_29 s allSeen xs = negative check_a7a7aa1d3ac1_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a7a7aa1d3ac1_29 xs = .no) :=
  ⟨positive_iff check_a7a7aa1d3ac1_29 s allSeen xs, negative_iff check_a7a7aa1d3ac1_29 s allSeen xs⟩
example : tests check_a7a7aa1d3ac1_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第九条（节选）　民族自治地方的各类企业应当从其销售收入中提取适当比例的资金用于技术开发。
义务履行逐份记录核对
-/
def check_704c6151e89b_9 : Rule :=
  ⟨"民族自治地方的各类企业", .duty, "从其销售收入中提取适当比例的资金用于技术开发"⟩
theorem rule_704c6151e89b_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_704c6151e89b_9 s allSeen xs = positive check_704c6151e89b_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_704c6151e89b_9 x) ∧
    (review check_704c6151e89b_9 s allSeen xs = negative check_704c6151e89b_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_704c6151e89b_9 xs = .no) :=
  ⟨positive_iff check_704c6151e89b_9 s allSeen xs, negative_iff check_704c6151e89b_9 s allSeen xs⟩
example : tests check_704c6151e89b_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第十六条（节选）　机场运营机构应当与航空运输企业以及其他驻场单位签订书面协议，明确各方在生产运营和服务过程中的权利和义务。
义务履行逐份记录核对
-/
def check_98fe292538e0_16 : Rule :=
  ⟨"机场运营机构", .duty, "与航空运输企业以及其他驻场单位签订书面协议，明确各方在生产运营和服务过程中的权利和义务"⟩
theorem rule_98fe292538e0_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_98fe292538e0_16 s allSeen xs = positive check_98fe292538e0_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98fe292538e0_16 x) ∧
    (review check_98fe292538e0_16 s allSeen xs = negative check_98fe292538e0_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98fe292538e0_16 xs = .no) :=
  ⟨positive_iff check_98fe292538e0_16 s allSeen xs, negative_iff check_98fe292538e0_16 s allSeen xs⟩
example : tests check_98fe292538e0_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处以及机关、团体、企业事业单位和其他组织应当设立爱国卫生组织或者指定人员负责本地区、本单位的爱国卫生日常工作。
义务履行逐份记录核对
-/
def check_e37cac71110d_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处以及机关、团体、企业事业单位和其他组织", .duty, "设立爱国卫生组织或者指定人员负责本地区、本单位的爱国卫生日常工作"⟩
theorem rule_e37cac71110d_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_e37cac71110d_6 s allSeen xs = positive check_e37cac71110d_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e37cac71110d_6 x) ∧
    (review check_e37cac71110d_6 s allSeen xs = negative check_e37cac71110d_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e37cac71110d_6 xs = .no) :=
  ⟨positive_iff check_e37cac71110d_6 s allSeen xs, negative_iff check_e37cac71110d_6 s allSeen xs⟩
example : tests check_e37cac71110d_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十一条（节选）　工会、共青团、妇联等群众团体，应当根据各自职责和工作对象的特点，通过多种形式，加强对职工、青少年、妇女的政治思想教育、法制教育和道德教育。
义务履行逐份记录核对
-/
def check_786122e6c2d3_21 : Rule :=
  ⟨"工会、共青团、妇联等群众团体", .duty, "根据各自职责和工作对象的特点，通过多种形式，加强对职工、青少年、妇女的政治思想教育、法制教育和道德教育"⟩
theorem rule_786122e6c2d3_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_786122e6c2d3_21 s allSeen xs = positive check_786122e6c2d3_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_786122e6c2d3_21 x) ∧
    (review check_786122e6c2d3_21 s allSeen xs = negative check_786122e6c2d3_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_786122e6c2d3_21 xs = .no) :=
  ⟨positive_iff check_786122e6c2d3_21 s allSeen xs, negative_iff check_786122e6c2d3_21 s allSeen xs⟩
example : tests check_786122e6c2d3_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第三条（节选）　企业、事业单位应当建立、健全职工代表大会制度或者职工大会制度以及其他形式的民主管理制度。
义务履行逐份记录核对
-/
def check_ea90f1dccf19_3 : Rule :=
  ⟨"企业、事业单位", .duty, "建立、健全职工代表大会制度或者职工大会制度以及其他形式的民主管理制度"⟩
theorem rule_ea90f1dccf19_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_ea90f1dccf19_3 s allSeen xs = positive check_ea90f1dccf19_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ea90f1dccf19_3 x) ∧
    (review check_ea90f1dccf19_3 s allSeen xs = negative check_ea90f1dccf19_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ea90f1dccf19_3 xs = .no) :=
  ⟨positive_iff check_ea90f1dccf19_3 s allSeen xs, negative_iff check_ea90f1dccf19_3 s allSeen xs⟩
example : tests check_ea90f1dccf19_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第十二条（节选）　血防区县级以上人民政府农业（畜牧兽医、渔业、农机）主管部门应当在血防区引导和扶持农业种植、养殖结构的调整；
义务履行逐份记录核对
-/
def check_1d70a33be870_12 : Rule :=
  ⟨"血防区县级以上人民政府农业（畜牧兽医、渔业、农机）主管部门", .duty, "在血防区引导和扶持农业种植、养殖结构的调整"⟩
theorem rule_1d70a33be870_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_1d70a33be870_12 s allSeen xs = positive check_1d70a33be870_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1d70a33be870_12 x) ∧
    (review check_1d70a33be870_12 s allSeen xs = negative check_1d70a33be870_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1d70a33be870_12 xs = .no) :=
  ⟨positive_iff check_1d70a33be870_12 s allSeen xs, negative_iff check_1d70a33be870_12 s allSeen xs⟩
example : tests check_1d70a33be870_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第七条（节选）　县级以上人民政府的林业行政主管部门，应当掌握列入保护对象名录的野生动植物资源消长情况，为保护和利用野生动植物资源提供科学依据。
义务履行逐份记录核对
-/
def check_34c58cabc6c3_7 : Rule :=
  ⟨"县级以上人民政府的林业行政主管部门", .duty, "掌握列入保护对象名录的野生动植物资源消长情况，为保护和利用野生动植物资源提供科学依据"⟩
theorem rule_34c58cabc6c3_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_34c58cabc6c3_7 s allSeen xs = positive check_34c58cabc6c3_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34c58cabc6c3_7 x) ∧
    (review check_34c58cabc6c3_7 s allSeen xs = negative check_34c58cabc6c3_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34c58cabc6c3_7 xs = .no) :=
  ⟨positive_iff check_34c58cabc6c3_7 s allSeen xs, negative_iff check_34c58cabc6c3_7 s allSeen xs⟩
example : tests check_34c58cabc6c3_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十三条（节选）　风景名胜区所在地人民政府应当对风景名胜区核心景区内居民的生产、生活依法予以妥善安置。
义务履行逐份记录核对
-/
def check_5c502569772d_33 : Rule :=
  ⟨"风景名胜区所在地人民政府", .duty, "对风景名胜区核心景区内居民的生产、生活依法予以妥善安置"⟩
theorem rule_5c502569772d_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_5c502569772d_33 s allSeen xs = positive check_5c502569772d_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5c502569772d_33 x) ∧
    (review check_5c502569772d_33 s allSeen xs = negative check_5c502569772d_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5c502569772d_33 xs = .no) :=
  ⟨positive_iff check_5c502569772d_33 s allSeen xs, negative_iff check_5c502569772d_33 s allSeen xs⟩
example : tests check_5c502569772d_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十四条（节选）　高新区所在地设区的市、自治州人民政府应当按照促进高新区发展的原则确立高新区的财政体制。
义务履行逐份记录核对
-/
def check_416b856e0530_34 : Rule :=
  ⟨"高新区所在地设区的市、自治州人民政府", .duty, "按照促进高新区发展的原则确立高新区的财政体制"⟩
theorem rule_416b856e0530_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_416b856e0530_34 s allSeen xs = positive check_416b856e0530_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_416b856e0530_34 x) ∧
    (review check_416b856e0530_34 s allSeen xs = negative check_416b856e0530_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_416b856e0530_34 xs = .no) :=
  ⟨positive_iff check_416b856e0530_34 s allSeen xs, negative_iff check_416b856e0530_34 s allSeen xs⟩
example : tests check_416b856e0530_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
