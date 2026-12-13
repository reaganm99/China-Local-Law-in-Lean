import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十九条（节选）　行政机关应当统一使用一体化平台的政务服务事项管理、业务办理、数据共享、身份认证、电子证照、电子印章、物流寄递、公共支付、咨询建议、大厅管理、安全保障和好差评等系统，不再重复建设相关系统。
义务履行逐份记录核对
-/
def check_cd4ddf46377b_29 : Rule :=
  ⟨"行政机关", .duty, "统一使用一体化平台的政务服务事项管理、业务办理、数据共享、身份认证、电子证照、电子印章、物流寄递、公共支付、咨询建议、大厅管理、安全保障和好差评等系统，不再重复建设相关系统"⟩
theorem rule_cd4ddf46377b_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_cd4ddf46377b_29 s allSeen xs = positive check_cd4ddf46377b_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cd4ddf46377b_29 x) ∧
    (review check_cd4ddf46377b_29 s allSeen xs = negative check_cd4ddf46377b_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cd4ddf46377b_29 xs = .no) :=
  ⟨positive_iff check_cd4ddf46377b_29 s allSeen xs, negative_iff check_cd4ddf46377b_29 s allSeen xs⟩
example : tests check_cd4ddf46377b_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十九条（节选）　口岸所在地县级以上人民政府应当落实口岸收费目录清单动态管理及公示制度，提升口岸收费透明度；
义务履行逐份记录核对
-/
def check_a60e4d438bfa_29 : Rule :=
  ⟨"口岸所在地县级以上人民政府", .duty, "落实口岸收费目录清单动态管理及公示制度，提升口岸收费透明度"⟩
theorem rule_a60e4d438bfa_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_a60e4d438bfa_29 s allSeen xs = positive check_a60e4d438bfa_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a60e4d438bfa_29 x) ∧
    (review check_a60e4d438bfa_29 s allSeen xs = negative check_a60e4d438bfa_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a60e4d438bfa_29 xs = .no) :=
  ⟨positive_iff check_a60e4d438bfa_29 s allSeen xs, negative_iff check_a60e4d438bfa_29 s allSeen xs⟩
example : tests check_a60e4d438bfa_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十三条（节选）　县级以上人民政府应当调整运输结构，发展多式联运；
义务履行逐份记录核对
-/
def check_651d17aa03ad_33 : Rule :=
  ⟨"县级以上人民政府", .duty, "调整运输结构，发展多式联运"⟩
theorem rule_651d17aa03ad_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_651d17aa03ad_33 s allSeen xs = positive check_651d17aa03ad_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_651d17aa03ad_33 x) ∧
    (review check_651d17aa03ad_33 s allSeen xs = negative check_651d17aa03ad_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_651d17aa03ad_33 xs = .no) :=
  ⟨positive_iff check_651d17aa03ad_33 s allSeen xs, negative_iff check_651d17aa03ad_33 s allSeen xs⟩
example : tests check_651d17aa03ad_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十三条（节选）　县级以上人民政府农产品质量安全监管部门以及市场监督管理等有关部门应当加强对农业投入品生产、销售的监督管理和指导；
义务履行逐份记录核对
-/
def check_45f2a7fda67e_13 : Rule :=
  ⟨"县级以上人民政府农产品质量安全监管部门以及市场监督管理等有关部门", .duty, "加强对农业投入品生产、销售的监督管理和指导"⟩
theorem rule_45f2a7fda67e_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_45f2a7fda67e_13 s allSeen xs = positive check_45f2a7fda67e_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_45f2a7fda67e_13 x) ∧
    (review check_45f2a7fda67e_13 s allSeen xs = negative check_45f2a7fda67e_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_45f2a7fda67e_13 xs = .no) :=
  ⟨positive_iff check_45f2a7fda67e_13 s allSeen xs, negative_iff check_45f2a7fda67e_13 s allSeen xs⟩
example : tests check_45f2a7fda67e_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第二十九条（节选）　任何单位和个人不得瞒报或者谎报。
禁止行为逐份记录核对
-/
def check_45f2a7fda67e_29 : Rule :=
  ⟨"任何单位和个人", .ban, "瞒报或者谎报"⟩
theorem rule_45f2a7fda67e_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_45f2a7fda67e_29 s allSeen xs = positive check_45f2a7fda67e_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_45f2a7fda67e_29 x) ∧
    (review check_45f2a7fda67e_29 s allSeen xs = negative check_45f2a7fda67e_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_45f2a7fda67e_29 xs = .no) :=
  ⟨positive_iff check_45f2a7fda67e_29 s allSeen xs, negative_iff check_45f2a7fda67e_29 s allSeen xs⟩
example : tests check_45f2a7fda67e_29 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第九条（节选）　教育行政部门、学校和其他教育机构，应当鼓励和支持教师进行实验推广符合素质教育要求的教学改革活动。
义务履行逐份记录核对
-/
def check_9ed8dc006024_9 : Rule :=
  ⟨"教育行政部门、学校和其他教育机构", .duty, "鼓励和支持教师进行实验推广符合素质教育要求的教学改革活动"⟩
theorem rule_9ed8dc006024_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ed8dc006024_9 s allSeen xs = positive check_9ed8dc006024_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ed8dc006024_9 x) ∧
    (review check_9ed8dc006024_9 s allSeen xs = negative check_9ed8dc006024_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ed8dc006024_9 xs = .no) :=
  ⟨positive_iff check_9ed8dc006024_9 s allSeen xs, negative_iff check_9ed8dc006024_9 s allSeen xs⟩
example : tests check_9ed8dc006024_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十五条（节选）　县级以上人民政府应当建设和改善儿童福利、未成年人救助保护、儿童康复、特殊教育等机构和设施；
义务履行逐份记录核对
-/
def check_5206f77c34a1_45 : Rule :=
  ⟨"县级以上人民政府", .duty, "建设和改善儿童福利、未成年人救助保护、儿童康复、特殊教育等机构和设施"⟩
theorem rule_5206f77c34a1_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_5206f77c34a1_45 s allSeen xs = positive check_5206f77c34a1_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5206f77c34a1_45 x) ∧
    (review check_5206f77c34a1_45 s allSeen xs = negative check_5206f77c34a1_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5206f77c34a1_45 xs = .no) :=
  ⟨positive_iff check_5206f77c34a1_45 s allSeen xs, negative_iff check_5206f77c34a1_45 s allSeen xs⟩
example : tests check_5206f77c34a1_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十一条（节选）　村民委员会应当及时组织召开村民会议或者村民代表会议讨论决定；
义务履行逐份记录核对
-/
def check_dbf913d3f972_41 : Rule :=
  ⟨"村民委员会", .duty, "及时组织召开村民会议或者村民代表会议讨论决定"⟩
theorem rule_dbf913d3f972_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_dbf913d3f972_41 s allSeen xs = positive check_dbf913d3f972_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dbf913d3f972_41 x) ∧
    (review check_dbf913d3f972_41 s allSeen xs = negative check_dbf913d3f972_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dbf913d3f972_41 xs = .no) :=
  ⟨positive_iff check_dbf913d3f972_41 s allSeen xs, negative_iff check_dbf913d3f972_41 s allSeen xs⟩
example : tests check_dbf913d3f972_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第十条（节选）　各级人民政府应当将民族团结教育纳入国民教育、干部教育、社会教育全过程，纳入公民道德教育和法治教育全过程，纳入各族青少年学习教育全过程；
义务履行逐份记录核对
-/
def check_8a20a2d4bd7c_10 : Rule :=
  ⟨"各级人民政府", .duty, "将民族团结教育纳入国民教育、干部教育、社会教育全过程，纳入公民道德教育和法治教育全过程，纳入各族青少年学习教育全过程"⟩
theorem rule_8a20a2d4bd7c_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_8a20a2d4bd7c_10 s allSeen xs = positive check_8a20a2d4bd7c_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8a20a2d4bd7c_10 x) ∧
    (review check_8a20a2d4bd7c_10 s allSeen xs = negative check_8a20a2d4bd7c_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8a20a2d4bd7c_10 xs = .no) :=
  ⟨positive_iff check_8a20a2d4bd7c_10 s allSeen xs, negative_iff check_8a20a2d4bd7c_10 s allSeen xs⟩
example : tests check_8a20a2d4bd7c_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第二十二条（节选）　流动人口服务和管理部门应当建立和完善流入地管理为主、流出地积极配合的管理工作机制，逐步实现流动人口基本公共服务均等化；
义务履行逐份记录核对
-/
def check_8a20a2d4bd7c_22 : Rule :=
  ⟨"流动人口服务和管理部门", .duty, "建立和完善流入地管理为主、流出地积极配合的管理工作机制，逐步实现流动人口基本公共服务均等化"⟩
theorem rule_8a20a2d4bd7c_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_8a20a2d4bd7c_22 s allSeen xs = positive check_8a20a2d4bd7c_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8a20a2d4bd7c_22 x) ∧
    (review check_8a20a2d4bd7c_22 s allSeen xs = negative check_8a20a2d4bd7c_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8a20a2d4bd7c_22 xs = .no) :=
  ⟨positive_iff check_8a20a2d4bd7c_22 s allSeen xs, negative_iff check_8a20a2d4bd7c_22 s allSeen xs⟩
example : tests check_8a20a2d4bd7c_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十二条（节选）　任何组织和个人不得散布不利于民族团结的言论；
禁止行为逐份记录核对
-/
def check_8a20a2d4bd7c_42 : Rule :=
  ⟨"任何组织和个人", .ban, "散布不利于民族团结的言论"⟩
theorem rule_8a20a2d4bd7c_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_8a20a2d4bd7c_42 s allSeen xs = positive check_8a20a2d4bd7c_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8a20a2d4bd7c_42 x) ∧
    (review check_8a20a2d4bd7c_42 s allSeen xs = negative check_8a20a2d4bd7c_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8a20a2d4bd7c_42 xs = .no) :=
  ⟨positive_iff check_8a20a2d4bd7c_42 s allSeen xs, negative_iff check_8a20a2d4bd7c_42 s allSeen xs⟩
example : tests check_8a20a2d4bd7c_42 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十九条（节选）　县级以上人民政府防汛抗洪指挥机构应当加强对所辖水工程的管理维护；
义务履行逐份记录核对
-/
def check_4345d7e6c99b_29 : Rule :=
  ⟨"县级以上人民政府防汛抗洪指挥机构", .duty, "加强对所辖水工程的管理维护"⟩
theorem rule_4345d7e6c99b_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_4345d7e6c99b_29 s allSeen xs = positive check_4345d7e6c99b_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4345d7e6c99b_29 x) ∧
    (review check_4345d7e6c99b_29 s allSeen xs = negative check_4345d7e6c99b_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4345d7e6c99b_29 xs = .no) :=
  ⟨positive_iff check_4345d7e6c99b_29 s allSeen xs, negative_iff check_4345d7e6c99b_29 s allSeen xs⟩
example : tests check_4345d7e6c99b_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十三条（节选）　县级以上人民政府教育、人力资源和社会保障行政部门应当组织、指导教育机构和职业培训机构开展社会科学普及活动；
义务履行逐份记录核对
-/
def check_2908167ed3f8_13 : Rule :=
  ⟨"县级以上人民政府教育、人力资源和社会保障行政部门", .duty, "组织、指导教育机构和职业培训机构开展社会科学普及活动"⟩
theorem rule_2908167ed3f8_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_2908167ed3f8_13 s allSeen xs = positive check_2908167ed3f8_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2908167ed3f8_13 x) ∧
    (review check_2908167ed3f8_13 s allSeen xs = negative check_2908167ed3f8_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2908167ed3f8_13 xs = .no) :=
  ⟨positive_iff check_2908167ed3f8_13 s allSeen xs, negative_iff check_2908167ed3f8_13 s allSeen xs⟩
example : tests check_2908167ed3f8_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十九条（节选）　口岸所在地人民政府应当在口岸联检厅设立国际道路运输办公场所；
义务履行逐份记录核对
-/
def check_cf90d061170f_29 : Rule :=
  ⟨"口岸所在地人民政府", .duty, "在口岸联检厅设立国际道路运输办公场所"⟩
theorem rule_cf90d061170f_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_cf90d061170f_29 s allSeen xs = positive check_cf90d061170f_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cf90d061170f_29 x) ∧
    (review check_cf90d061170f_29 s allSeen xs = negative check_cf90d061170f_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cf90d061170f_29 xs = .no) :=
  ⟨positive_iff check_cf90d061170f_29 s allSeen xs, negative_iff check_cf90d061170f_29 s allSeen xs⟩
example : tests check_cf90d061170f_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十五条（节选）　县级以上人民政府市场监督管理部门应当按照食品安全年度监督管理计划，制定实施方案，建立一户一档的食品安全监管档案；
义务履行逐份记录核对
-/
def check_60dd0b435128_35 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", .duty, "按照食品安全年度监督管理计划，制定实施方案，建立一户一档的食品安全监管档案"⟩
theorem rule_60dd0b435128_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_60dd0b435128_35 s allSeen xs = positive check_60dd0b435128_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60dd0b435128_35 x) ∧
    (review check_60dd0b435128_35 s allSeen xs = negative check_60dd0b435128_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60dd0b435128_35 xs = .no) :=
  ⟨positive_iff check_60dd0b435128_35 s allSeen xs, negative_iff check_60dd0b435128_35 s allSeen xs⟩
example : tests check_60dd0b435128_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
