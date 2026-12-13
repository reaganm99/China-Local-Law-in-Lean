import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十七条（节选）　市人民政府系统的承办单位，应当同时抄送市人民政府办公厅。
义务履行逐份记录核对
-/
def check_a35e949f4005_27 : Rule :=
  ⟨"市人民政府系统的承办单位", .duty, "同时抄送市人民政府办公厅"⟩
theorem rule_a35e949f4005_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_a35e949f4005_27 s allSeen xs = positive check_a35e949f4005_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a35e949f4005_27 x) ∧
    (review check_a35e949f4005_27 s allSeen xs = negative check_a35e949f4005_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a35e949f4005_27 xs = .no) :=
  ⟨positive_iff check_a35e949f4005_27 s allSeen xs, negative_iff check_a35e949f4005_27 s allSeen xs⟩
example : tests check_a35e949f4005_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第十一条（节选）　乡(镇)、村集体经济组织应当从其举办的企业的以工补农、建农的资金中各提取5%以上的资金用于乡(镇)、村农业技术推广和农业技术推广机构的建设。
义务履行逐份记录核对
-/
def check_10ebe3a58610_11 : Rule :=
  ⟨"乡(镇)、村集体经济组织", .duty, "从其举办的企业的以工补农、建农的资金中各提取5%以上的资金用于乡(镇)、村农业技术推广和农业技术推广机构的建设"⟩
theorem rule_10ebe3a58610_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_10ebe3a58610_11 s allSeen xs = positive check_10ebe3a58610_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_10ebe3a58610_11 x) ∧
    (review check_10ebe3a58610_11 s allSeen xs = negative check_10ebe3a58610_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_10ebe3a58610_11 xs = .no) :=
  ⟨positive_iff check_10ebe3a58610_11 s allSeen xs, negative_iff check_10ebe3a58610_11 s allSeen xs⟩
example : tests check_10ebe3a58610_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第八条（节选）　市、县（市、区）人民政府以及有关部门应当在报刊、广播、电视、网络等媒体宣传保护古树名木。
义务履行逐份记录核对
-/
def check_b3096f3b2d62_8 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .duty, "在报刊、广播、电视、网络等媒体宣传保护古树名木"⟩
theorem rule_b3096f3b2d62_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_b3096f3b2d62_8 s allSeen xs = positive check_b3096f3b2d62_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b3096f3b2d62_8 x) ∧
    (review check_b3096f3b2d62_8 s allSeen xs = negative check_b3096f3b2d62_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b3096f3b2d62_8 xs = .no) :=
  ⟨positive_iff check_b3096f3b2d62_8 s allSeen xs, negative_iff check_b3096f3b2d62_8 s allSeen xs⟩
example : tests check_b3096f3b2d62_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十六条（节选）　开采、取用温泉的单位或个人，应向市温泉主管部门申请办理《温泉取用证》。
义务履行逐份记录核对
-/
def check_dd06532b5e90_16 : Rule :=
  ⟨"开采、取用温泉的单位或个人", .duty, "向市温泉主管部门申请办理《温泉取用证》"⟩
theorem rule_dd06532b5e90_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_dd06532b5e90_16 s allSeen xs = positive check_dd06532b5e90_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dd06532b5e90_16 x) ∧
    (review check_dd06532b5e90_16 s allSeen xs = negative check_dd06532b5e90_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dd06532b5e90_16 xs = .no) :=
  ⟨positive_iff check_dd06532b5e90_16 s allSeen xs, negative_iff check_dd06532b5e90_16 s allSeen xs⟩
example : tests check_dd06532b5e90_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第五条（节选）　各级政府应将城市排水设施建设纳入城市总体规划及国民经济和社会发展计划，采取以政府投资为主，社会集资、单位自筹为辅的方式筹集建设资金。
义务履行逐份记录核对
-/
def check_148c18c0bd02_5 : Rule :=
  ⟨"各级政府", .duty, "将城市排水设施建设纳入城市总体规划及国民经济和社会发展计划，采取以政府投资为主，社会集资、单位自筹为辅的方式筹集建设资金"⟩
theorem rule_148c18c0bd02_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_148c18c0bd02_5 s allSeen xs = positive check_148c18c0bd02_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148c18c0bd02_5 x) ∧
    (review check_148c18c0bd02_5 s allSeen xs = negative check_148c18c0bd02_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148c18c0bd02_5 xs = .no) :=
  ⟨positive_iff check_148c18c0bd02_5 s allSeen xs, negative_iff check_148c18c0bd02_5 s allSeen xs⟩
example : tests check_148c18c0bd02_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十三条（节选）　城市排水设施行政主管部门应向社会公布服务范围、内容和标准，受理群众投诉。
义务履行逐份记录核对
-/
def check_148c18c0bd02_23 : Rule :=
  ⟨"城市排水设施行政主管部门", .duty, "向社会公布服务范围、内容和标准，受理群众投诉"⟩
theorem rule_148c18c0bd02_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_148c18c0bd02_23 s allSeen xs = positive check_148c18c0bd02_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_148c18c0bd02_23 x) ∧
    (review check_148c18c0bd02_23 s allSeen xs = negative check_148c18c0bd02_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_148c18c0bd02_23 xs = .no) :=
  ⟨positive_iff check_148c18c0bd02_23 s allSeen xs, negative_iff check_148c18c0bd02_23 s allSeen xs⟩
example : tests check_148c18c0bd02_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十七条（节选）　燃气器具安装企业应保证安装质量并承担安装的保修责任。
义务履行逐份记录核对
-/
def check_101afdfa5aa6_17 : Rule :=
  ⟨"燃气器具安装企业", .duty, "保证安装质量并承担安装的保修责任"⟩
theorem rule_101afdfa5aa6_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_101afdfa5aa6_17 s allSeen xs = positive check_101afdfa5aa6_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_101afdfa5aa6_17 x) ∧
    (review check_101afdfa5aa6_17 s allSeen xs = negative check_101afdfa5aa6_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_101afdfa5aa6_17 xs = .no) :=
  ⟨positive_iff check_101afdfa5aa6_17 s allSeen xs, negative_iff check_101afdfa5aa6_17 s allSeen xs⟩
example : tests check_101afdfa5aa6_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十二条（节选）　燃气经营企业应制订并告知用户安全用气规定；
义务履行逐份记录核对
-/
def check_101afdfa5aa6_32 : Rule :=
  ⟨"燃气经营企业", .duty, "制订并告知用户安全用气规定"⟩
theorem rule_101afdfa5aa6_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_101afdfa5aa6_32 s allSeen xs = positive check_101afdfa5aa6_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_101afdfa5aa6_32 x) ∧
    (review check_101afdfa5aa6_32 s allSeen xs = negative check_101afdfa5aa6_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_101afdfa5aa6_32 xs = .no) :=
  ⟨positive_iff check_101afdfa5aa6_32 s allSeen xs, negative_iff check_101afdfa5aa6_32 s allSeen xs⟩
example : tests check_101afdfa5aa6_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十三条（节选）　燃气经营企业必须设置、公布用户安全维修专用电话。
义务履行逐份记录核对
-/
def check_101afdfa5aa6_33 : Rule :=
  ⟨"燃气经营企业", .duty, "设置、公布用户安全维修专用电话"⟩
theorem rule_101afdfa5aa6_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_101afdfa5aa6_33 s allSeen xs = positive check_101afdfa5aa6_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_101afdfa5aa6_33 x) ∧
    (review check_101afdfa5aa6_33 s allSeen xs = negative check_101afdfa5aa6_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_101afdfa5aa6_33 xs = .no) :=
  ⟨positive_iff check_101afdfa5aa6_33 s allSeen xs, negative_iff check_101afdfa5aa6_33 s allSeen xs⟩
example : tests check_101afdfa5aa6_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第九条（节选）　私营企业工会应当教育职工遵守国家法律、法规和企业的规章制度，履行劳动合同，完成生产和工作任务。
义务履行逐份记录核对
-/
def check_5fb2c26f7de6_9 : Rule :=
  ⟨"私营企业工会", .duty, "教育职工遵守国家法律、法规和企业的规章制度，履行劳动合同，完成生产和工作任务"⟩
theorem rule_5fb2c26f7de6_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_5fb2c26f7de6_9 s allSeen xs = positive check_5fb2c26f7de6_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5fb2c26f7de6_9 x) ∧
    (review check_5fb2c26f7de6_9 s allSeen xs = negative check_5fb2c26f7de6_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5fb2c26f7de6_9 xs = .no) :=
  ⟨positive_iff check_5fb2c26f7de6_9 s allSeen xs, negative_iff check_5fb2c26f7de6_9 s allSeen xs⟩
example : tests check_5fb2c26f7de6_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第七条（节选）　卡介苗接种单位应当将卡介苗接种情况及时填入计划免疫接种证和预防接种卡片。
义务履行逐份记录核对
-/
def check_e0c2c02e092c_7 : Rule :=
  ⟨"卡介苗接种单位", .duty, "将卡介苗接种情况及时填入计划免疫接种证和预防接种卡片"⟩
theorem rule_e0c2c02e092c_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_e0c2c02e092c_7 s allSeen xs = positive check_e0c2c02e092c_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e0c2c02e092c_7 x) ∧
    (review check_e0c2c02e092c_7 s allSeen xs = negative check_e0c2c02e092c_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e0c2c02e092c_7 xs = .no) :=
  ⟨positive_iff check_e0c2c02e092c_7 s allSeen xs, negative_iff check_e0c2c02e092c_7 s allSeen xs⟩
example : tests check_e0c2c02e092c_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第八条（节选）　县级以上人民政府统计机构，应当分层次对已办理统计开户登记单位的统计人员进行业务培训，使之具备相应的任职资格，并发给资格证书。
义务履行逐份记录核对
-/
def check_92a800910462_8 : Rule :=
  ⟨"县级以上人民政府统计机构", .duty, "分层次对已办理统计开户登记单位的统计人员进行业务培训，使之具备相应的任职资格，并发给资格证书"⟩
theorem rule_92a800910462_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_92a800910462_8 s allSeen xs = positive check_92a800910462_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_92a800910462_8 x) ∧
    (review check_92a800910462_8 s allSeen xs = negative check_92a800910462_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_92a800910462_8 xs = .no) :=
  ⟨positive_iff check_92a800910462_8 s allSeen xs, negative_iff check_92a800910462_8 s allSeen xs⟩
example : tests check_92a800910462_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第十二条（节选）　建设单位应与主管部门签订合同，并严格履行。
义务履行逐份记录核对
-/
def check_32a5609c54be_12 : Rule :=
  ⟨"建设单位", .duty, "与主管部门签订合同，并严格履行"⟩
theorem rule_32a5609c54be_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_32a5609c54be_12 s allSeen xs = positive check_32a5609c54be_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32a5609c54be_12 x) ∧
    (review check_32a5609c54be_12 s allSeen xs = negative check_32a5609c54be_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32a5609c54be_12 xs = .no) :=
  ⟨positive_iff check_32a5609c54be_12 s allSeen xs, negative_iff check_32a5609c54be_12 s allSeen xs⟩
example : tests check_32a5609c54be_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十七条（节选）　市、县（市、区）人民政府以及有关部门应当结合节庆文化活动、当地民俗活动等，在历史文化街区、名镇名村、古厝、公园、商贸中心、集市等展示、展演闽剧艺术。
义务履行逐份记录核对
-/
def check_1087593c9d7e_17 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .duty, "结合节庆文化活动、当地民俗活动等，在历史文化街区、名镇名村、古厝、公园、商贸中心、集市等展示、展演闽剧艺术"⟩
theorem rule_1087593c9d7e_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_1087593c9d7e_17 s allSeen xs = positive check_1087593c9d7e_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1087593c9d7e_17 x) ∧
    (review check_1087593c9d7e_17 s allSeen xs = negative check_1087593c9d7e_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1087593c9d7e_17 xs = .no) :=
  ⟨positive_iff check_1087593c9d7e_17 s allSeen xs, negative_iff check_1087593c9d7e_17 s allSeen xs⟩
example : tests check_1087593c9d7e_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十六条（节选）　开发区内的企事业单位应按国家有关规定，在开发区所在地金融机构开立人民币帐户和外汇帐户。
义务履行逐份记录核对
-/
def check_30687452a989_16 : Rule :=
  ⟨"开发区内的企事业单位", .duty, "按国家有关规定，在开发区所在地金融机构开立人民币帐户和外汇帐户"⟩
theorem rule_30687452a989_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_30687452a989_16 s allSeen xs = positive check_30687452a989_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_30687452a989_16 x) ∧
    (review check_30687452a989_16 s allSeen xs = negative check_30687452a989_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_30687452a989_16 xs = .no) :=
  ⟨positive_iff check_30687452a989_16 s allSeen xs, negative_iff check_30687452a989_16 s allSeen xs⟩
example : tests check_30687452a989_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第二十一条（节选）　企业应按国家规定支付或提取中方职工的社会保险、福利费用和住房补助基金。
义务履行逐份记录核对
-/
def check_30687452a989_21 : Rule :=
  ⟨"企业", .duty, "按国家规定支付或提取中方职工的社会保险、福利费用和住房补助基金"⟩
theorem rule_30687452a989_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_30687452a989_21 s allSeen xs = positive check_30687452a989_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_30687452a989_21 x) ∧
    (review check_30687452a989_21 s allSeen xs = negative check_30687452a989_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_30687452a989_21 xs = .no) :=
  ⟨positive_iff check_30687452a989_21 s allSeen xs, negative_iff check_30687452a989_21 s allSeen xs⟩
example : tests check_30687452a989_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
