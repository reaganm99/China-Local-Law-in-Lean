import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十八条（节选）　符合执业资格、条件的组织和个人，可以在高新区依法设立金融、保险、法律、审计、会计、技术交易、信息咨询、产权交易、人才中介等服务机构。
可选行为逐份记录核对
-/
def check_97021d2cfcef_18 : Rule :=
  ⟨"符合执业资格、条件的组织和个人", .permission, "在高新区依法设立金融、保险、法律、审计、会计、技术交易、信息咨询、产权交易、人才中介等服务机构"⟩
theorem rule_97021d2cfcef_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_97021d2cfcef_18 s allSeen xs = positive check_97021d2cfcef_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97021d2cfcef_18 x) ∧
    (review check_97021d2cfcef_18 s allSeen xs = negative check_97021d2cfcef_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97021d2cfcef_18 xs = .no) :=
  ⟨positive_iff check_97021d2cfcef_18 s allSeen xs, negative_iff check_97021d2cfcef_18 s allSeen xs⟩
example : tests check_97021d2cfcef_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十一条（节选）　各级人民政府和业务主管部门应保证并逐步增加对所属中等职业学校事业拨款，使在校生人均职业教育费和公用经费逐年有所增长。
义务履行逐份记录核对
-/
def check_a89cd1c9031c_31 : Rule :=
  ⟨"各级人民政府和业务主管部门", .duty, "保证并逐步增加对所属中等职业学校事业拨款，使在校生人均职业教育费和公用经费逐年有所增长"⟩
theorem rule_a89cd1c9031c_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_a89cd1c9031c_31 s allSeen xs = positive check_a89cd1c9031c_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a89cd1c9031c_31 x) ∧
    (review check_a89cd1c9031c_31 s allSeen xs = negative check_a89cd1c9031c_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a89cd1c9031c_31 xs = .no) :=
  ⟨positive_iff check_a89cd1c9031c_31 s allSeen xs, negative_iff check_a89cd1c9031c_31 s allSeen xs⟩
example : tests check_a89cd1c9031c_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十二条（节选）　各级人民政府应安排中等职业教育补助专款。
义务履行逐份记录核对
-/
def check_a89cd1c9031c_32 : Rule :=
  ⟨"各级人民政府", .duty, "安排中等职业教育补助专款"⟩
theorem rule_a89cd1c9031c_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_a89cd1c9031c_32 s allSeen xs = positive check_a89cd1c9031c_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a89cd1c9031c_32 x) ∧
    (review check_a89cd1c9031c_32 s allSeen xs = negative check_a89cd1c9031c_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a89cd1c9031c_32 xs = .no) :=
  ⟨positive_iff check_a89cd1c9031c_32 s allSeen xs, negative_iff check_a89cd1c9031c_32 s allSeen xs⟩
example : tests check_a89cd1c9031c_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十八条（节选）　市和县（市）区企业代表组织、地方工会、产业工会应当重视加强区域、行业企业代表组织和区域、行业工会组织建设，提高其协商能力。
义务履行逐份记录核对
-/
def check_724d51797d69_28 : Rule :=
  ⟨"市和县（市）区企业代表组织、地方工会、产业工会", .duty, "重视加强区域、行业企业代表组织和区域、行业工会组织建设，提高其协商能力"⟩
theorem rule_724d51797d69_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_724d51797d69_28 s allSeen xs = positive check_724d51797d69_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_724d51797d69_28 x) ∧
    (review check_724d51797d69_28 s allSeen xs = negative check_724d51797d69_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_724d51797d69_28 xs = .no) :=
  ⟨positive_iff check_724d51797d69_28 s allSeen xs, negative_iff check_724d51797d69_28 s allSeen xs⟩
example : tests check_724d51797d69_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七条（节选）　物业管理志愿服务组织应当吸收业主委员会成员和其他业主加入。
义务履行逐份记录核对
-/
def check_b4d71d310d83_7 : Rule :=
  ⟨"物业管理志愿服务组织", .duty, "吸收业主委员会成员和其他业主加入"⟩
theorem rule_b4d71d310d83_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b4d71d310d83_7 s allSeen xs = positive check_b4d71d310d83_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b4d71d310d83_7 x) ∧
    (review check_b4d71d310d83_7 s allSeen xs = negative check_b4d71d310d83_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b4d71d310d83_7 xs = .no) :=
  ⟨positive_iff check_b4d71d310d83_7 s allSeen xs, negative_iff check_b4d71d310d83_7 s allSeen xs⟩
example : tests check_b4d71d310d83_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十条（节选）　各有关部门和单位应根据实际需要，建立绿化管理养护组织或配备管理养护人员，落实管理养护责任。
义务履行逐份记录核对
-/
def check_c6b6ef9adba5_20 : Rule :=
  ⟨"各有关部门和单位", .duty, "根据实际需要，建立绿化管理养护组织或配备管理养护人员，落实管理养护责任"⟩
theorem rule_c6b6ef9adba5_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_c6b6ef9adba5_20 s allSeen xs = positive check_c6b6ef9adba5_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c6b6ef9adba5_20 x) ∧
    (review check_c6b6ef9adba5_20 s allSeen xs = negative check_c6b6ef9adba5_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c6b6ef9adba5_20 xs = .no) :=
  ⟨positive_iff check_c6b6ef9adba5_20 s allSeen xs, negative_iff check_c6b6ef9adba5_20 s allSeen xs⟩
example : tests check_c6b6ef9adba5_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第十四条（节选）　镇（乡）人民政府、街道办事处或者村集体经济组织可以依托行政村、较大自然村，通过购置、置换、租赁或者依法组织建设等方式配置农村居家养老服务用房。
可选行为逐份记录核对
-/
def check_ee6df81f37b6_14 : Rule :=
  ⟨"镇（乡）人民政府、街道办事处或者村集体经济组织", .permission, "依托行政村、较大自然村，通过购置、置换、租赁或者依法组织建设等方式配置农村居家养老服务用房"⟩
theorem rule_ee6df81f37b6_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee6df81f37b6_14 s allSeen xs = positive check_ee6df81f37b6_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee6df81f37b6_14 x) ∧
    (review check_ee6df81f37b6_14 s allSeen xs = negative check_ee6df81f37b6_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee6df81f37b6_14 xs = .no) :=
  ⟨positive_iff check_ee6df81f37b6_14 s allSeen xs, negative_iff check_ee6df81f37b6_14 s allSeen xs⟩
example : tests check_ee6df81f37b6_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第七条（节选）　镇（乡）人民政府、街道办事处应当组织、协调本辖区的志愿服务工作，推动村（居）民委员会建立健全社区志愿服务工作机制，支持志愿服务活动的开展。
义务履行逐份记录核对
-/
def check_47fe2886eb36_7 : Rule :=
  ⟨"镇（乡）人民政府、街道办事处", .duty, "组织、协调本辖区的志愿服务工作，推动村（居）民委员会建立健全社区志愿服务工作机制，支持志愿服务活动的开展"⟩
theorem rule_47fe2886eb36_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_47fe2886eb36_7 s allSeen xs = positive check_47fe2886eb36_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_47fe2886eb36_7 x) ∧
    (review check_47fe2886eb36_7 s allSeen xs = negative check_47fe2886eb36_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_47fe2886eb36_7 xs = .no) :=
  ⟨positive_iff check_47fe2886eb36_7 s allSeen xs, negative_iff check_47fe2886eb36_7 s allSeen xs⟩
example : tests check_47fe2886eb36_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三十九条（节选）　江北区人民政府可以根据本条例规定，结合实际情况，制定慈城古县城保护实施细则。
可选行为逐份记录核对
-/
def check_8d7238f19493_39 : Rule :=
  ⟨"江北区人民政府", .permission, "根据本条例规定，结合实际情况，制定慈城古县城保护实施细则"⟩
theorem rule_8d7238f19493_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d7238f19493_39 s allSeen xs = positive check_8d7238f19493_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d7238f19493_39 x) ∧
    (review check_8d7238f19493_39 s allSeen xs = negative check_8d7238f19493_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d7238f19493_39 xs = .no) :=
  ⟨positive_iff check_8d7238f19493_39 s allSeen xs, negative_iff check_8d7238f19493_39 s allSeen xs⟩
example : tests check_8d7238f19493_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十三条（节选）　社会公共场馆、场所的管理部门和经营服务单位应当开展和支持法制宣传教育社会公益活动，为法制宣传教育社会公益活动提供便利。
义务履行逐份记录核对
-/
def check_ad434c1bc0a2_23 : Rule :=
  ⟨"社会公共场馆、场所的管理部门和经营服务单位", .duty, "开展和支持法制宣传教育社会公益活动，为法制宣传教育社会公益活动提供便利"⟩
theorem rule_ad434c1bc0a2_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_ad434c1bc0a2_23 s allSeen xs = positive check_ad434c1bc0a2_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ad434c1bc0a2_23 x) ∧
    (review check_ad434c1bc0a2_23 s allSeen xs = negative check_ad434c1bc0a2_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ad434c1bc0a2_23 xs = .no) :=
  ⟨positive_iff check_ad434c1bc0a2_23 s allSeen xs, negative_iff check_ad434c1bc0a2_23 s allSeen xs⟩
example : tests check_ad434c1bc0a2_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四十四条（节选）　市容环境卫生、农业农村主管部门和乡（镇）人民政府、街道办事处，应当对生活垃圾分类投放、收集、运输、处置以及宣传教育等实施情况进行监督检查和指导。
义务履行逐份记录核对
-/
def check_1532cc55f251_44 : Rule :=
  ⟨"市容环境卫生、农业农村主管部门和乡（镇）人民政府、街道办事处", .duty, "对生活垃圾分类投放、收集、运输、处置以及宣传教育等实施情况进行监督检查和指导"⟩
theorem rule_1532cc55f251_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_1532cc55f251_44 s allSeen xs = positive check_1532cc55f251_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1532cc55f251_44 x) ∧
    (review check_1532cc55f251_44 s allSeen xs = negative check_1532cc55f251_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1532cc55f251_44 xs = .no) :=
  ⟨positive_iff check_1532cc55f251_44 s allSeen xs, negative_iff check_1532cc55f251_44 s allSeen xs⟩
example : tests check_1532cc55f251_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十条（节选）　有关部门、群众团体和其他组织应当针对残疾人、心理受挫折人员、有关职业人群等其他重点人群的特点，参与和开展精神健康促进活动。
义务履行逐份记录核对
-/
def check_37398e1d1bef_20 : Rule :=
  ⟨"有关部门、群众团体和其他组织", .duty, "针对残疾人、心理受挫折人员、有关职业人群等其他重点人群的特点，参与和开展精神健康促进活动"⟩
theorem rule_37398e1d1bef_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_37398e1d1bef_20 s allSeen xs = positive check_37398e1d1bef_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_37398e1d1bef_20 x) ∧
    (review check_37398e1d1bef_20 s allSeen xs = negative check_37398e1d1bef_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_37398e1d1bef_20 xs = .no) :=
  ⟨positive_iff check_37398e1d1bef_20 s allSeen xs, negative_iff check_37398e1d1bef_20 s allSeen xs⟩
example : tests check_37398e1d1bef_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
