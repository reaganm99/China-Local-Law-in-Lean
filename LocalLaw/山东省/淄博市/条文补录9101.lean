import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十六条（节选）　市、区县人民政府相关职能部门应当开发信息资源，建立相应信息资源数据库。
义务履行逐份记录核对
-/
def check_a29dac7b1305_16 : Rule :=
  ⟨"市、区县人民政府相关职能部门", .duty, "开发信息资源，建立相应信息资源数据库"⟩
theorem rule_a29dac7b1305_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_a29dac7b1305_16 s allSeen xs = positive check_a29dac7b1305_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a29dac7b1305_16 x) ∧
    (review check_a29dac7b1305_16 s allSeen xs = negative check_a29dac7b1305_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a29dac7b1305_16 xs = .no) :=
  ⟨positive_iff check_a29dac7b1305_16 s allSeen xs, negative_iff check_a29dac7b1305_16 s allSeen xs⟩
example : tests check_a29dac7b1305_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十一条（节选）　水利、自然资源和规划、住房城乡建设、城市管理等部门应当坚持河湖水道、岸线绿地、滨水空间一体化建设，协调推进河道、湖泊、湿地互联互通，构建全域生态水系。
义务履行逐份记录核对
-/
def check_4e77e667146b_21 : Rule :=
  ⟨"水利、自然资源和规划、住房城乡建设、城市管理等部门", .duty, "坚持河湖水道、岸线绿地、滨水空间一体化建设，协调推进河道、湖泊、湿地互联互通，构建全域生态水系"⟩
theorem rule_4e77e667146b_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_4e77e667146b_21 s allSeen xs = positive check_4e77e667146b_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4e77e667146b_21 x) ∧
    (review check_4e77e667146b_21 s allSeen xs = negative check_4e77e667146b_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4e77e667146b_21 xs = .no) :=
  ⟨positive_iff check_4e77e667146b_21 s allSeen xs, negative_iff check_4e77e667146b_21 s allSeen xs⟩
example : tests check_4e77e667146b_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第十六条（节选）　城市园林绿化管理机构应当按期保质保量完成所缺绿地面积建设。
义务履行逐份记录核对
-/
def check_367c357a3d58_16 : Rule :=
  ⟨"城市园林绿化管理机构", .duty, "按期保质保量完成所缺绿地面积建设"⟩
theorem rule_367c357a3d58_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_367c357a3d58_16 s allSeen xs = positive check_367c357a3d58_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_367c357a3d58_16 x) ∧
    (review check_367c357a3d58_16 s allSeen xs = negative check_367c357a3d58_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_367c357a3d58_16 xs = .no) :=
  ⟨positive_iff check_367c357a3d58_16 s allSeen xs, negative_iff check_367c357a3d58_16 s allSeen xs⟩
example : tests check_367c357a3d58_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等单位应当发挥各自优势，协同做好居家养老服务工作。
义务履行逐份记录核对
-/
def check_027ede070cb1_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等单位", .duty, "发挥各自优势，协同做好居家养老服务工作"⟩
theorem rule_027ede070cb1_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_027ede070cb1_6 s allSeen xs = positive check_027ede070cb1_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_027ede070cb1_6 x) ∧
    (review check_027ede070cb1_6 s allSeen xs = negative check_027ede070cb1_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_027ede070cb1_6 xs = .no) :=
  ⟨positive_iff check_027ede070cb1_6 s allSeen xs, negative_iff check_027ede070cb1_6 s allSeen xs⟩
example : tests check_027ede070cb1_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十八条（节选）　任何单位和个人，应当按照所在街道办事处或者镇人民政府划定的范围和规定的时间，及时清扫积雪、积水。
义务履行逐份记录核对
-/
def check_a8d377d02356_18 : Rule :=
  ⟨"任何单位和个人", .duty, "按照所在街道办事处或者镇人民政府划定的范围和规定的时间，及时清扫积雪、积水"⟩
theorem rule_a8d377d02356_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_a8d377d02356_18 s allSeen xs = positive check_a8d377d02356_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a8d377d02356_18 x) ∧
    (review check_a8d377d02356_18 s allSeen xs = negative check_a8d377d02356_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a8d377d02356_18 xs = .no) :=
  ⟨positive_iff check_a8d377d02356_18 s allSeen xs, negative_iff check_a8d377d02356_18 s allSeen xs⟩
example : tests check_a8d377d02356_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第七条（节选）　房地产开发企业应当根据其资质等级承担相应的开发项目。
义务履行逐份记录核对
-/
def check_a18af50f8859_7 : Rule :=
  ⟨"房地产开发企业", .duty, "根据其资质等级承担相应的开发项目"⟩
theorem rule_a18af50f8859_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_a18af50f8859_7 s allSeen xs = positive check_a18af50f8859_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a18af50f8859_7 x) ∧
    (review check_a18af50f8859_7 s allSeen xs = negative check_a18af50f8859_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a18af50f8859_7 xs = .no) :=
  ⟨positive_iff check_a18af50f8859_7 s allSeen xs, negative_iff check_a18af50f8859_7 s allSeen xs⟩
example : tests check_a18af50f8859_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十六条（节选）　招标人应当在分析招标失败的原因并采取相应措施后，依法重新招标。
义务履行逐份记录核对
-/
def check_c4f65ec0abb4_26 : Rule :=
  ⟨"招标人", .duty, "在分析招标失败的原因并采取相应措施后，依法重新招标"⟩
theorem rule_c4f65ec0abb4_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_c4f65ec0abb4_26 s allSeen xs = positive check_c4f65ec0abb4_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c4f65ec0abb4_26 x) ∧
    (review check_c4f65ec0abb4_26 s allSeen xs = negative check_c4f65ec0abb4_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c4f65ec0abb4_26 xs = .no) :=
  ⟨positive_iff check_c4f65ec0abb4_26 s allSeen xs, negative_iff check_c4f65ec0abb4_26 s allSeen xs⟩
example : tests check_c4f65ec0abb4_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十三条（节选）　建设单位应当按照国家规定的范围和标准与具有相应资质的考古研究机构签订文物调查、勘探或者发掘协议。
义务履行逐份记录核对
-/
def check_da961abc1585_23 : Rule :=
  ⟨"建设单位", .duty, "按照国家规定的范围和标准与具有相应资质的考古研究机构签订文物调查、勘探或者发掘协议"⟩
theorem rule_da961abc1585_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_da961abc1585_23 s allSeen xs = positive check_da961abc1585_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_da961abc1585_23 x) ∧
    (review check_da961abc1585_23 s allSeen xs = negative check_da961abc1585_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_da961abc1585_23 xs = .no) :=
  ⟨positive_iff check_da961abc1585_23 s allSeen xs, negative_iff check_da961abc1585_23 s allSeen xs⟩
example : tests check_da961abc1585_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十六条（节选）　市、区县人民政府应当充分挖掘、合理利用本行政区域内文物资源，积极发展文化事业、文化产业、文化旅游业，促进经济社会协调发展。
义务履行逐份记录核对
-/
def check_da961abc1585_26 : Rule :=
  ⟨"市、区县人民政府", .duty, "充分挖掘、合理利用本行政区域内文物资源，积极发展文化事业、文化产业、文化旅游业，促进经济社会协调发展"⟩
theorem rule_da961abc1585_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_da961abc1585_26 s allSeen xs = positive check_da961abc1585_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_da961abc1585_26 x) ∧
    (review check_da961abc1585_26 s allSeen xs = negative check_da961abc1585_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_da961abc1585_26 xs = .no) :=
  ⟨positive_iff check_da961abc1585_26 s allSeen xs, negative_iff check_da961abc1585_26 s allSeen xs⟩
example : tests check_da961abc1585_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四条（节选）　市、区县人民政府应当推行节约用水措施，推广应用节约用水新技术、新工艺、新设备，推进节水型社会建设。
义务履行逐份记录核对
-/
def check_dc53312064fc_4 : Rule :=
  ⟨"市、区县人民政府", .duty, "推行节约用水措施，推广应用节约用水新技术、新工艺、新设备，推进节水型社会建设"⟩
theorem rule_dc53312064fc_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_dc53312064fc_4 s allSeen xs = positive check_dc53312064fc_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dc53312064fc_4 x) ∧
    (review check_dc53312064fc_4 s allSeen xs = negative check_dc53312064fc_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dc53312064fc_4 xs = .no) :=
  ⟨positive_iff check_dc53312064fc_4 s allSeen xs, negative_iff check_dc53312064fc_4 s allSeen xs⟩
example : tests check_dc53312064fc_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十八条（节选）　市、区县人民政府应当依托陶瓷琉璃产业集聚区，发挥产业资源优势，打造陶瓷琉璃交易平台、文化创意产业园区；
义务履行逐份记录核对
-/
def check_d51f1da6bd51_18 : Rule :=
  ⟨"市、区县人民政府", .duty, "依托陶瓷琉璃产业集聚区，发挥产业资源优势，打造陶瓷琉璃交易平台、文化创意产业园区"⟩
theorem rule_d51f1da6bd51_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_d51f1da6bd51_18 s allSeen xs = positive check_d51f1da6bd51_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d51f1da6bd51_18 x) ∧
    (review check_d51f1da6bd51_18 s allSeen xs = negative check_d51f1da6bd51_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d51f1da6bd51_18 xs = .no) :=
  ⟨positive_iff check_d51f1da6bd51_18 s allSeen xs, negative_iff check_d51f1da6bd51_18 s allSeen xs⟩
example : tests check_d51f1da6bd51_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
