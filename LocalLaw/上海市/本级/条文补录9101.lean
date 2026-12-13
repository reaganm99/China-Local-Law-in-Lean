import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十七条（节选）　市口岸服务、经济信息化等部门应当会同口岸查验机构、本市有关部门、口岸运营单位将通关业务流程和相关信息数据整合进电子口岸信息平台，推进通关信息兼容共享。
义务履行逐份记录核对
-/
def check_762eb46939fe_17 : Rule :=
  ⟨"市口岸服务、经济信息化等部门", .duty, "会同口岸查验机构、本市有关部门、口岸运营单位将通关业务流程和相关信息数据整合进电子口岸信息平台，推进通关信息兼容共享"⟩
theorem rule_762eb46939fe_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_762eb46939fe_17 s allSeen xs = positive check_762eb46939fe_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_762eb46939fe_17 x) ∧
    (review check_762eb46939fe_17 s allSeen xs = negative check_762eb46939fe_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_762eb46939fe_17 xs = .no) :=
  ⟨positive_iff check_762eb46939fe_17 s allSeen xs, negative_iff check_762eb46939fe_17 s allSeen xs⟩
example : tests check_762eb46939fe_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第七十条（节选）　市、相关区人民政府应当对本级相关部门和下级人民政府的乡村振兴年度实施情况进行考核，将考核结果作为相关单位及其负责人综合考核评价的重要内容。
义务履行逐份记录核对
-/
def check_94f4eb59eabd_70 : Rule :=
  ⟨"市、相关区人民政府", .duty, "对本级相关部门和下级人民政府的乡村振兴年度实施情况进行考核，将考核结果作为相关单位及其负责人综合考核评价的重要内容"⟩
theorem rule_94f4eb59eabd_70 (s allSeen : Fact) (xs : List Entry) :
    (review check_94f4eb59eabd_70 s allSeen xs = positive check_94f4eb59eabd_70.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_94f4eb59eabd_70 x) ∧
    (review check_94f4eb59eabd_70 s allSeen xs = negative check_94f4eb59eabd_70.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_94f4eb59eabd_70 xs = .no) :=
  ⟨positive_iff check_94f4eb59eabd_70 s allSeen xs, negative_iff check_94f4eb59eabd_70 s allSeen xs⟩
example : tests check_94f4eb59eabd_70 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第三条（节选）　市、区人民代表大会专门委员会、常务委员会的办事机构和工作机构以及本市有关机关、组织应当为代表酝酿、准备议案提供服务保障。
义务履行逐份记录核对
-/
def check_8b14ba6289a5_3 : Rule :=
  ⟨"市、区人民代表大会专门委员会、常务委员会的办事机构和工作机构以及本市有关机关、组织", .duty, "为代表酝酿、准备议案提供服务保障"⟩
theorem rule_8b14ba6289a5_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b14ba6289a5_3 s allSeen xs = positive check_8b14ba6289a5_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b14ba6289a5_3 x) ∧
    (review check_8b14ba6289a5_3 s allSeen xs = negative check_8b14ba6289a5_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b14ba6289a5_3 xs = .no) :=
  ⟨positive_iff check_8b14ba6289a5_3 s allSeen xs, negative_iff check_8b14ba6289a5_3 s allSeen xs⟩
example : tests check_8b14ba6289a5_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十六条（节选）　政府有关部门应当协助、配合价格主管部门开展价格监督工作。
义务履行逐份记录核对
-/
def check_af5ba4684db7_26 : Rule :=
  ⟨"政府有关部门", .duty, "协助、配合价格主管部门开展价格监督工作"⟩
theorem rule_af5ba4684db7_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_af5ba4684db7_26 s allSeen xs = positive check_af5ba4684db7_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_af5ba4684db7_26 x) ∧
    (review check_af5ba4684db7_26 s allSeen xs = negative check_af5ba4684db7_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_af5ba4684db7_26 xs = .no) :=
  ⟨positive_iff check_af5ba4684db7_26 s allSeen xs, negative_iff check_af5ba4684db7_26 s allSeen xs⟩
example : tests check_af5ba4684db7_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文节选
第五条（节选）　工商、劳动保障和统计等有关行政管理部门应当向市公积金管理中心提供单位及其职工的相关信息。
义务履行逐份记录核对
-/
def check_0ef1299d72aa_5 : Rule :=
  ⟨"工商、劳动保障和统计等有关行政管理部门", .duty, "向市公积金管理中心提供单位及其职工的相关信息"⟩
theorem rule_0ef1299d72aa_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ef1299d72aa_5 s allSeen xs = positive check_0ef1299d72aa_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ef1299d72aa_5 x) ∧
    (review check_0ef1299d72aa_5 s allSeen xs = negative check_0ef1299d72aa_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ef1299d72aa_5 xs = .no) :=
  ⟨positive_iff check_0ef1299d72aa_5 s allSeen xs, negative_iff check_0ef1299d72aa_5 s allSeen xs⟩
example : tests check_0ef1299d72aa_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第五条（节选）　中小企业应当在国家产业政策的指导下，加快技术进步，增强自我创新发展能力。
义务履行逐份记录核对
-/
def check_475433db1909_5 : Rule :=
  ⟨"中小企业", .duty, "在国家产业政策的指导下，加快技术进步，增强自我创新发展能力"⟩
theorem rule_475433db1909_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_475433db1909_5 s allSeen xs = positive check_475433db1909_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_475433db1909_5 x) ∧
    (review check_475433db1909_5 s allSeen xs = negative check_475433db1909_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_475433db1909_5 xs = .no) :=
  ⟨positive_iff check_475433db1909_5 s allSeen xs, negative_iff check_475433db1909_5 s allSeen xs⟩
example : tests check_475433db1909_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第七条（节选）　电信运营企业应当增强通信服务能力，提高通信服务水平。
义务履行逐份记录核对
-/
def check_22cbefb63cac_7 : Rule :=
  ⟨"电信运营企业", .duty, "增强通信服务能力，提高通信服务水平"⟩
theorem rule_22cbefb63cac_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_22cbefb63cac_7 s allSeen xs = positive check_22cbefb63cac_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_22cbefb63cac_7 x) ∧
    (review check_22cbefb63cac_7 s allSeen xs = negative check_22cbefb63cac_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_22cbefb63cac_7 xs = .no) :=
  ⟨positive_iff check_22cbefb63cac_7 s allSeen xs, negative_iff check_22cbefb63cac_7 s allSeen xs⟩
example : tests check_22cbefb63cac_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第九条（节选）　研发机构、高等院校应当依法通过协议定价、在技术交易市场挂牌交易、拍卖等方式，确定科技成果转让、许可或者作价投资的价格。
义务履行逐份记录核对
-/
def check_b064a02fb8d5_9 : Rule :=
  ⟨"研发机构、高等院校", .duty, "依法通过协议定价、在技术交易市场挂牌交易、拍卖等方式，确定科技成果转让、许可或者作价投资的价格"⟩
theorem rule_b064a02fb8d5_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_b064a02fb8d5_9 s allSeen xs = positive check_b064a02fb8d5_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b064a02fb8d5_9 x) ∧
    (review check_b064a02fb8d5_9 s allSeen xs = negative check_b064a02fb8d5_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b064a02fb8d5_9 xs = .no) :=
  ⟨positive_iff check_b064a02fb8d5_9 s allSeen xs, negative_iff check_b064a02fb8d5_9 s allSeen xs⟩
example : tests check_b064a02fb8d5_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第八条（节选）　四区人民政府应当为商务区的建设与发展提供相应的财政资金保障。
义务履行逐份记录核对
-/
def check_303415c401bf_8 : Rule :=
  ⟨"四区人民政府", .duty, "为商务区的建设与发展提供相应的财政资金保障"⟩
theorem rule_303415c401bf_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_303415c401bf_8 s allSeen xs = positive check_303415c401bf_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_303415c401bf_8 x) ∧
    (review check_303415c401bf_8 s allSeen xs = negative check_303415c401bf_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_303415c401bf_8 xs = .no) :=
  ⟨positive_iff check_303415c401bf_8 s allSeen xs, negative_iff check_303415c401bf_8 s allSeen xs⟩
example : tests check_303415c401bf_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四十六条（节选）　精神病人的监护人或者经常居住地乡、镇人民政府、街道办事处应当将其带回。
义务履行逐份记录核对
-/
def check_aed97cad5d74_46 : Rule :=
  ⟨"精神病人的监护人或者经常居住地乡、镇人民政府、街道办事处", .duty, "将其带回"⟩
theorem rule_aed97cad5d74_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_aed97cad5d74_46 s allSeen xs = positive check_aed97cad5d74_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aed97cad5d74_46 x) ∧
    (review check_aed97cad5d74_46 s allSeen xs = negative check_aed97cad5d74_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aed97cad5d74_46 xs = .no) :=
  ⟨positive_iff check_aed97cad5d74_46 s allSeen xs, negative_iff check_aed97cad5d74_46 s allSeen xs⟩
example : tests check_aed97cad5d74_46 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第四十四条（节选）　文化主管部门应当为其提供专业指导以及交流展示平台。
义务履行逐份记录核对
-/
def check_59b5edb871ff_44 : Rule :=
  ⟨"文化主管部门", .duty, "为其提供专业指导以及交流展示平台"⟩
theorem rule_59b5edb871ff_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_59b5edb871ff_44 s allSeen xs = positive check_59b5edb871ff_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59b5edb871ff_44 x) ∧
    (review check_59b5edb871ff_44 s allSeen xs = negative check_59b5edb871ff_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59b5edb871ff_44 xs = .no) :=
  ⟨positive_iff check_59b5edb871ff_44 s allSeen xs, negative_iff check_59b5edb871ff_44 s allSeen xs⟩
example : tests check_59b5edb871ff_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十五条（节选）　网络交易平台经营者应当自平台内经营者单笔交易完成之日起保存交易记录至少三年。
义务履行逐份记录核对
-/
def check_99fe222c87bb_25 : Rule :=
  ⟨"网络交易平台经营者", .duty, "自平台内经营者单笔交易完成之日起保存交易记录至少三年"⟩
theorem rule_99fe222c87bb_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_99fe222c87bb_25 s allSeen xs = positive check_99fe222c87bb_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99fe222c87bb_25 x) ∧
    (review check_99fe222c87bb_25 s allSeen xs = negative check_99fe222c87bb_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99fe222c87bb_25 xs = .no) :=
  ⟨positive_iff check_99fe222c87bb_25 s allSeen xs, negative_iff check_99fe222c87bb_25 s allSeen xs⟩
example : tests check_99fe222c87bb_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十八条（节选）　道路、广场和其他公共场所进行保洁作业的单位和个人，应当按照保洁作业技术规范中的扬尘污染防治要求作业。
义务履行逐份记录核对
-/
def check_8cf39f0bccc5_58 : Rule :=
  ⟨"道路、广场和其他公共场所进行保洁作业的单位和个人", .duty, "按照保洁作业技术规范中的扬尘污染防治要求作业"⟩
theorem rule_8cf39f0bccc5_58 (s allSeen : Fact) (xs : List Entry) :
    (review check_8cf39f0bccc5_58 s allSeen xs = positive check_8cf39f0bccc5_58.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8cf39f0bccc5_58 x) ∧
    (review check_8cf39f0bccc5_58 s allSeen xs = negative check_8cf39f0bccc5_58.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8cf39f0bccc5_58 xs = .no) :=
  ⟨positive_iff check_8cf39f0bccc5_58 s allSeen xs, negative_iff check_8cf39f0bccc5_58 s allSeen xs⟩
example : tests check_8cf39f0bccc5_58 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十七条（节选）　父母或者其他监护人应当与家庭科学育儿指导机构和指导站（点）密切配合，积极参加其提供的公益性育儿指导和实践活动，共同促进儿童健康成长。
义务履行逐份记录核对
-/
def check_c1af9d7fab8a_47 : Rule :=
  ⟨"父母或者其他监护人", .duty, "与家庭科学育儿指导机构和指导站（点）密切配合，积极参加其提供的公益性育儿指导和实践活动，共同促进儿童健康成长"⟩
theorem rule_c1af9d7fab8a_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_c1af9d7fab8a_47 s allSeen xs = positive check_c1af9d7fab8a_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c1af9d7fab8a_47 x) ∧
    (review check_c1af9d7fab8a_47 s allSeen xs = negative check_c1af9d7fab8a_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c1af9d7fab8a_47 xs = .no) :=
  ⟨positive_iff check_c1af9d7fab8a_47 s allSeen xs, negative_iff check_c1af9d7fab8a_47 s allSeen xs⟩
example : tests check_c1af9d7fab8a_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四条（节选）　本市各级人民代表大会代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_862463fa6200_4 : Rule :=
  ⟨"本市各级人民代表大会代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_862463fa6200_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_862463fa6200_4 s allSeen xs = positive check_862463fa6200_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_862463fa6200_4 x) ∧
    (review check_862463fa6200_4 s allSeen xs = negative check_862463fa6200_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_862463fa6200_4 xs = .no) :=
  ⟨positive_iff check_862463fa6200_4 s allSeen xs, negative_iff check_862463fa6200_4 s allSeen xs⟩
example : tests check_862463fa6200_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第五十四条（节选）　本市各级人民代表大会应当为本级人民代表大会代表制发代表证，方便代表执行代表职务。
义务履行逐份记录核对
-/
def check_862463fa6200_54 : Rule :=
  ⟨"本市各级人民代表大会", .duty, "为本级人民代表大会代表制发代表证，方便代表执行代表职务"⟩
theorem rule_862463fa6200_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_862463fa6200_54 s allSeen xs = positive check_862463fa6200_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_862463fa6200_54 x) ∧
    (review check_862463fa6200_54 s allSeen xs = negative check_862463fa6200_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_862463fa6200_54 xs = .no) :=
  ⟨positive_iff check_862463fa6200_54 s allSeen xs, negative_iff check_862463fa6200_54 s allSeen xs⟩
example : tests check_862463fa6200_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第三十六条（节选）　农业农村、商务、教育、粮食和物资储备等部门应当采取措施，帮助具备条件的农民专业合作社与连锁超市、食品加工或者餐饮服务企业、高等院校及大型企业的后勤采购单位等搭建农商对接、产销衔接平台，拓展农产品新型流通渠道。
义务履行逐份记录核对
-/
def check_e04cbaf9dbe2_36 : Rule :=
  ⟨"农业农村、商务、教育、粮食和物资储备等部门", .duty, "采取措施，帮助具备条件的农民专业合作社与连锁超市、食品加工或者餐饮服务企业、高等院校及大型企业的后勤采购单位等搭建农商对接、产销衔接平台，拓展农产品新型流通渠道"⟩
theorem rule_e04cbaf9dbe2_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_e04cbaf9dbe2_36 s allSeen xs = positive check_e04cbaf9dbe2_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e04cbaf9dbe2_36 x) ∧
    (review check_e04cbaf9dbe2_36 s allSeen xs = negative check_e04cbaf9dbe2_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e04cbaf9dbe2_36 xs = .no) :=
  ⟨positive_iff check_e04cbaf9dbe2_36 s allSeen xs, negative_iff check_e04cbaf9dbe2_36 s allSeen xs⟩
example : tests check_e04cbaf9dbe2_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第四十二条（节选）　市和区民政、农业等部门，应当在同级人民政府的领导下做好《中华人民共和国村民委员会组织法》和本办法实施的有关工作。
义务履行逐份记录核对
-/
def check_0fb7a48fcc14_42 : Rule :=
  ⟨"市和区民政、农业等部门", .duty, "在同级人民政府的领导下做好《中华人民共和国村民委员会组织法》和本办法实施的有关工作"⟩
theorem rule_0fb7a48fcc14_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_0fb7a48fcc14_42 s allSeen xs = positive check_0fb7a48fcc14_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0fb7a48fcc14_42 x) ∧
    (review check_0fb7a48fcc14_42 s allSeen xs = negative check_0fb7a48fcc14_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0fb7a48fcc14_42 xs = .no) :=
  ⟨positive_iff check_0fb7a48fcc14_42 s allSeen xs, negative_iff check_0fb7a48fcc14_42 s allSeen xs⟩
example : tests check_0fb7a48fcc14_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第三十七条（节选）　文化旅游、广播电视、电影、新闻出版、体育等部门和有关单位应当为残疾人参与文化、体育活动进行专业指导，提供优惠服务。
义务履行逐份记录核对
-/
def check_017a46b6a220_37 : Rule :=
  ⟨"文化旅游、广播电视、电影、新闻出版、体育等部门和有关单位", .duty, "为残疾人参与文化、体育活动进行专业指导，提供优惠服务"⟩
theorem rule_017a46b6a220_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_017a46b6a220_37 s allSeen xs = positive check_017a46b6a220_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_017a46b6a220_37 x) ∧
    (review check_017a46b6a220_37 s allSeen xs = negative check_017a46b6a220_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_017a46b6a220_37 xs = .no) :=
  ⟨positive_iff check_017a46b6a220_37 s allSeen xs, negative_iff check_017a46b6a220_37 s allSeen xs⟩
example : tests check_017a46b6a220_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四十四条（节选）　房屋管理部门应当对符合条件的残疾人家庭，优先安排廉租住房；
义务履行逐份记录核对
-/
def check_017a46b6a220_44 : Rule :=
  ⟨"房屋管理部门", .duty, "对符合条件的残疾人家庭，优先安排廉租住房"⟩
theorem rule_017a46b6a220_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_017a46b6a220_44 s allSeen xs = positive check_017a46b6a220_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_017a46b6a220_44 x) ∧
    (review check_017a46b6a220_44 s allSeen xs = negative check_017a46b6a220_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_017a46b6a220_44 xs = .no) :=
  ⟨positive_iff check_017a46b6a220_44 s allSeen xs, negative_iff check_017a46b6a220_44 s allSeen xs⟩
example : tests check_017a46b6a220_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第九条（节选）　有关机关或者单位应当按主管机关规定的期限将协商结果报告主管机关。
义务履行逐份记录核对
-/
def check_eb353d980f9d_9 : Rule :=
  ⟨"有关机关或者单位", .duty, "按主管机关规定的期限将协商结果报告主管机关"⟩
theorem rule_eb353d980f9d_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb353d980f9d_9 s allSeen xs = positive check_eb353d980f9d_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb353d980f9d_9 x) ∧
    (review check_eb353d980f9d_9 s allSeen xs = negative check_eb353d980f9d_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb353d980f9d_9 xs = .no) :=
  ⟨positive_iff check_eb353d980f9d_9 s allSeen xs, negative_iff check_eb353d980f9d_9 s allSeen xs⟩
example : tests check_eb353d980f9d_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十二条（节选）　各级工会应当按照规定的比例向上一级工会上缴经费。
义务履行逐份记录核对
-/
def check_104aa92e6ec7_42 : Rule :=
  ⟨"各级工会", .duty, "按照规定的比例向上一级工会上缴经费"⟩
theorem rule_104aa92e6ec7_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_104aa92e6ec7_42 s allSeen xs = positive check_104aa92e6ec7_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_104aa92e6ec7_42 x) ∧
    (review check_104aa92e6ec7_42 s allSeen xs = negative check_104aa92e6ec7_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_104aa92e6ec7_42 xs = .no) :=
  ⟨positive_iff check_104aa92e6ec7_42 s allSeen xs, negative_iff check_104aa92e6ec7_42 s allSeen xs⟩
example : tests check_104aa92e6ec7_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十七条（节选）　市建设行政管理部门应当会同其他有关部门明确具体管理要求。
义务履行逐份记录核对
-/
def check_0520e5e1d2ae_17 : Rule :=
  ⟨"市建设行政管理部门", .duty, "会同其他有关部门明确具体管理要求"⟩
theorem rule_0520e5e1d2ae_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_0520e5e1d2ae_17 s allSeen xs = positive check_0520e5e1d2ae_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0520e5e1d2ae_17 x) ∧
    (review check_0520e5e1d2ae_17 s allSeen xs = negative check_0520e5e1d2ae_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0520e5e1d2ae_17 xs = .no) :=
  ⟨positive_iff check_0520e5e1d2ae_17 s allSeen xs, negative_iff check_0520e5e1d2ae_17 s allSeen xs⟩
example : tests check_0520e5e1d2ae_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第四十五条（节选）　市人民政府可以根据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_881baf7c18cf_45 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施细则"⟩
theorem rule_881baf7c18cf_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_881baf7c18cf_45 s allSeen xs = positive check_881baf7c18cf_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_881baf7c18cf_45 x) ∧
    (review check_881baf7c18cf_45 s allSeen xs = negative check_881baf7c18cf_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_881baf7c18cf_45 xs = .no) :=
  ⟨positive_iff check_881baf7c18cf_45 s allSeen xs, negative_iff check_881baf7c18cf_45 s allSeen xs⟩
example : tests check_881baf7c18cf_45 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第十六条（节选）　志愿服务组织可以根据有志愿服务需求的组织、个人的申请，或者根据社会实际需要，确定志愿服务活动项目。
可选行为逐份记录核对
-/
def check_bfa4b7a34e12_16 : Rule :=
  ⟨"志愿服务组织", .permission, "根据有志愿服务需求的组织、个人的申请，或者根据社会实际需要，确定志愿服务活动项目"⟩
theorem rule_bfa4b7a34e12_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_bfa4b7a34e12_16 s allSeen xs = positive check_bfa4b7a34e12_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bfa4b7a34e12_16 x) ∧
    (review check_bfa4b7a34e12_16 s allSeen xs = negative check_bfa4b7a34e12_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bfa4b7a34e12_16 xs = .no) :=
  ⟨positive_iff check_bfa4b7a34e12_16 s allSeen xs, negative_iff check_bfa4b7a34e12_16 s allSeen xs⟩
example : tests check_bfa4b7a34e12_16 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第十八条（节选）　志愿服务组织可以根据志愿服务活动的目的、要求，以及申请参与志愿服务活动的个人的实际情况，选择志愿者。
可选行为逐份记录核对
-/
def check_bfa4b7a34e12_18 : Rule :=
  ⟨"志愿服务组织", .permission, "根据志愿服务活动的目的、要求，以及申请参与志愿服务活动的个人的实际情况，选择志愿者"⟩
theorem rule_bfa4b7a34e12_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_bfa4b7a34e12_18 s allSeen xs = positive check_bfa4b7a34e12_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bfa4b7a34e12_18 x) ∧
    (review check_bfa4b7a34e12_18 s allSeen xs = negative check_bfa4b7a34e12_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bfa4b7a34e12_18 xs = .no) :=
  ⟨positive_iff check_bfa4b7a34e12_18 s allSeen xs, negative_iff check_bfa4b7a34e12_18 s allSeen xs⟩
example : tests check_bfa4b7a34e12_18 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第五十七条（节选）　市财政、税务、民政等部门应当依法及时确认和公布具有公益性捐赠税前扣除资格的慈善组织名单。
义务履行逐份记录核对
-/
def check_c72788648042_57 : Rule :=
  ⟨"市财政、税务、民政等部门", .duty, "依法及时确认和公布具有公益性捐赠税前扣除资格的慈善组织名单"⟩
theorem rule_c72788648042_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_c72788648042_57 s allSeen xs = positive check_c72788648042_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c72788648042_57 x) ∧
    (review check_c72788648042_57 s allSeen xs = negative check_c72788648042_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c72788648042_57 xs = .no) :=
  ⟨positive_iff check_c72788648042_57 s allSeen xs, negative_iff check_c72788648042_57 s allSeen xs⟩
example : tests check_c72788648042_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十一条（节选）　法人和其他组织可以从技术交易的收益中提取一定比例，作为对该技术项目直接完成人的奖励。
可选行为逐份记录核对
-/
def check_2c0142faf49a_21 : Rule :=
  ⟨"法人和其他组织", .permission, "从技术交易的收益中提取一定比例，作为对该技术项目直接完成人的奖励"⟩
theorem rule_2c0142faf49a_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_2c0142faf49a_21 s allSeen xs = positive check_2c0142faf49a_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2c0142faf49a_21 x) ∧
    (review check_2c0142faf49a_21 s allSeen xs = negative check_2c0142faf49a_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2c0142faf49a_21 xs = .no) :=
  ⟨positive_iff check_2c0142faf49a_21 s allSeen xs, negative_iff check_2c0142faf49a_21 s allSeen xs⟩
example : tests check_2c0142faf49a_21 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十三条（节选）　口岸查验机构、市口岸、市交通等部门应当协同配合，优化国际中转集拼运作模式，支持企业开展国际中转业务。
义务履行逐份记录核对
-/
def check_3fad0a1087d9_13 : Rule :=
  ⟨"口岸查验机构、市口岸、市交通等部门", .duty, "协同配合，优化国际中转集拼运作模式，支持企业开展国际中转业务"⟩
theorem rule_3fad0a1087d9_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_3fad0a1087d9_13 s allSeen xs = positive check_3fad0a1087d9_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3fad0a1087d9_13 x) ∧
    (review check_3fad0a1087d9_13 s allSeen xs = negative check_3fad0a1087d9_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3fad0a1087d9_13 xs = .no) :=
  ⟨positive_iff check_3fad0a1087d9_13 s allSeen xs, negative_iff check_3fad0a1087d9_13 s allSeen xs⟩
example : tests check_3fad0a1087d9_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第五十七条（节选）　市生态环境部门应当会同相关部门拓展完善碳排放权交易市场功能，鼓励开展碳回购、碳质押、碳指数等碳金融服务创新。
义务履行逐份记录核对
-/
def check_3fad0a1087d9_57 : Rule :=
  ⟨"市生态环境部门", .duty, "会同相关部门拓展完善碳排放权交易市场功能，鼓励开展碳回购、碳质押、碳指数等碳金融服务创新"⟩
theorem rule_3fad0a1087d9_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_3fad0a1087d9_57 s allSeen xs = positive check_3fad0a1087d9_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3fad0a1087d9_57 x) ∧
    (review check_3fad0a1087d9_57 s allSeen xs = negative check_3fad0a1087d9_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3fad0a1087d9_57 xs = .no) :=
  ⟨positive_iff check_3fad0a1087d9_57 s allSeen xs, negative_iff check_3fad0a1087d9_57 s allSeen xs⟩
example : tests check_3fad0a1087d9_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十一条（节选）　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员负责统一管理本单位的档案，指导本单位各种门类和载体形式档案的收集、整理、归档工作，并对所属单位的档案工作进行监督和指导。
义务履行逐份记录核对
-/
def check_d5645e67f5b6_11 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, "确定档案机构或者档案工作人员负责统一管理本单位的档案，指导本单位各种门类和载体形式档案的收集、整理、归档工作，并对所属单位的档案工作进行监督和指导"⟩
theorem rule_d5645e67f5b6_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_d5645e67f5b6_11 s allSeen xs = positive check_d5645e67f5b6_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d5645e67f5b6_11 x) ∧
    (review check_d5645e67f5b6_11 s allSeen xs = negative check_d5645e67f5b6_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d5645e67f5b6_11 xs = .no) :=
  ⟨positive_iff check_d5645e67f5b6_11 s allSeen xs, negative_iff check_d5645e67f5b6_11 s allSeen xs⟩
example : tests check_d5645e67f5b6_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第六条（节选）　文化、新闻出版和广播电影电视等部门，应当运用报刊、广播、电视、互联网等多种形式，配合民政部门共同做好殡葬改革、移风易俗、生命文化等宣传教育工作，引导市民树立厚养礼葬、文明节俭、生态环保的殡葬理念。
义务履行逐份记录核对
-/
def check_39929d89fc2b_6 : Rule :=
  ⟨"文化、新闻出版和广播电影电视等部门", .duty, "运用报刊、广播、电视、互联网等多种形式，配合民政部门共同做好殡葬改革、移风易俗、生命文化等宣传教育工作，引导市民树立厚养礼葬、文明节俭、生态环保的殡葬理念"⟩
theorem rule_39929d89fc2b_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_39929d89fc2b_6 s allSeen xs = positive check_39929d89fc2b_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_39929d89fc2b_6 x) ∧
    (review check_39929d89fc2b_6 s allSeen xs = negative check_39929d89fc2b_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_39929d89fc2b_6 xs = .no) :=
  ⟨positive_iff check_39929d89fc2b_6 s allSeen xs, negative_iff check_39929d89fc2b_6 s allSeen xs⟩
example : tests check_39929d89fc2b_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第八条（节选）　市、区人民政府应根据本规定第四条、第五条、第六条的规定，核发养殖使用证，确认使用权。
义务履行逐份记录核对
-/
def check_9902f1bb7bab_8 : Rule :=
  ⟨"市、区人民政府", .duty, "根据本规定第四条、第五条、第六条的规定，核发养殖使用证，确认使用权"⟩
theorem rule_9902f1bb7bab_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_9902f1bb7bab_8 s allSeen xs = positive check_9902f1bb7bab_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9902f1bb7bab_8 x) ∧
    (review check_9902f1bb7bab_8 s allSeen xs = negative check_9902f1bb7bab_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9902f1bb7bab_8 xs = .no) :=
  ⟨positive_iff check_9902f1bb7bab_8 s allSeen xs, negative_iff check_9902f1bb7bab_8 s allSeen xs⟩
example : tests check_9902f1bb7bab_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十九条（节选）　市人民政府可以根据本条例制定有关事项的实施办法。
可选行为逐份记录核对
-/
def check_75d74e810280_29 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定有关事项的实施办法"⟩
theorem rule_75d74e810280_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_75d74e810280_29 s allSeen xs = positive check_75d74e810280_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75d74e810280_29 x) ∧
    (review check_75d74e810280_29 s allSeen xs = negative check_75d74e810280_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75d74e810280_29 xs = .no) :=
  ⟨positive_iff check_75d74e810280_29 s allSeen xs, negative_iff check_75d74e810280_29 s allSeen xs⟩
example : tests check_75d74e810280_29 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六条（节选）　公民应当增强环境保护意识，践行绿色生活方式，主动保护环境。
义务履行逐份记录核对
-/
def check_5065a928fc91_6 : Rule :=
  ⟨"公民", .duty, "增强环境保护意识，践行绿色生活方式，主动保护环境"⟩
theorem rule_5065a928fc91_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_5065a928fc91_6 s allSeen xs = positive check_5065a928fc91_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5065a928fc91_6 x) ∧
    (review check_5065a928fc91_6 s allSeen xs = negative check_5065a928fc91_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5065a928fc91_6 xs = .no) :=
  ⟨positive_iff check_5065a928fc91_6 s allSeen xs, negative_iff check_5065a928fc91_6 s allSeen xs⟩
example : tests check_5065a928fc91_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第七条（节选）　工会、共青团、妇联等群众团体应当发挥各自优势，组织开展相关红色资源传承弘扬和保护利用工作。
义务履行逐份记录核对
-/
def check_37432314a98e_7 : Rule :=
  ⟨"工会、共青团、妇联等群众团体", .duty, "发挥各自优势，组织开展相关红色资源传承弘扬和保护利用工作"⟩
theorem rule_37432314a98e_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_37432314a98e_7 s allSeen xs = positive check_37432314a98e_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_37432314a98e_7 x) ∧
    (review check_37432314a98e_7 s allSeen xs = negative check_37432314a98e_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_37432314a98e_7 xs = .no) :=
  ⟨positive_iff check_37432314a98e_7 s allSeen xs, negative_iff check_37432314a98e_7 s allSeen xs⟩
example : tests check_37432314a98e_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第八条（节选）　市、区人民政府及其有关部门、乡镇人民政府、街道办事处应当加强节水宣传教育和科学普及，促进形成自觉节水的社会共识和良好风尚。
义务履行逐份记录核对
-/
def check_00e95d6e8d64_8 : Rule :=
  ⟨"市、区人民政府及其有关部门、乡镇人民政府、街道办事处", .duty, "加强节水宣传教育和科学普及，促进形成自觉节水的社会共识和良好风尚"⟩
theorem rule_00e95d6e8d64_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_00e95d6e8d64_8 s allSeen xs = positive check_00e95d6e8d64_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_00e95d6e8d64_8 x) ∧
    (review check_00e95d6e8d64_8 s allSeen xs = negative check_00e95d6e8d64_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_00e95d6e8d64_8 xs = .no) :=
  ⟨positive_iff check_00e95d6e8d64_8 s allSeen xs, negative_iff check_00e95d6e8d64_8 s allSeen xs⟩
example : tests check_00e95d6e8d64_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第十二条（节选）　企业应当就职工工资水平、工资调整机制与本企业职工一方进行集体协商。
义务履行逐份记录核对
-/
def check_1a6e6038a7bd_12 : Rule :=
  ⟨"企业", .duty, "就职工工资水平、工资调整机制与本企业职工一方进行集体协商"⟩
theorem rule_1a6e6038a7bd_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_1a6e6038a7bd_12 s allSeen xs = positive check_1a6e6038a7bd_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1a6e6038a7bd_12 x) ∧
    (review check_1a6e6038a7bd_12 s allSeen xs = negative check_1a6e6038a7bd_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1a6e6038a7bd_12 xs = .no) :=
  ⟨positive_iff check_1a6e6038a7bd_12 s allSeen xs, negative_iff check_1a6e6038a7bd_12 s allSeen xs⟩
example : tests check_1a6e6038a7bd_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六十四条（节选）　区人大常委会和乡、镇人民代表大会可以根据本条例的规定，结合本行政区域实际情况，制定预算审查监督具体办法。
可选行为逐份记录核对
-/
def check_9b22b1f1488f_64 : Rule :=
  ⟨"区人大常委会和乡、镇人民代表大会", .permission, "根据本条例的规定，结合本行政区域实际情况，制定预算审查监督具体办法"⟩
theorem rule_9b22b1f1488f_64 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b22b1f1488f_64 s allSeen xs = positive check_9b22b1f1488f_64.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b22b1f1488f_64 x) ∧
    (review check_9b22b1f1488f_64 s allSeen xs = negative check_9b22b1f1488f_64.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b22b1f1488f_64 xs = .no) :=
  ⟨positive_iff check_9b22b1f1488f_64 s allSeen xs, negative_iff check_9b22b1f1488f_64 s allSeen xs⟩
example : tests check_9b22b1f1488f_64 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第十一条（节选）　市教育、发展改革、人力资源社会保障、编制、财政等部门应当按照市人民政府举办的高等学校（以下简称地方公办高校）在分类发展体系中的定位，确定其办学规模、人员配置标准、财政经费投入等事项，并根据办学水平分类绩效评价结果进行动态调整。
义务履行逐份记录核对
-/
def check_5afeaa5b644d_11 : Rule :=
  ⟨"市教育、发展改革、人力资源社会保障、编制、财政等部门", .duty, "按照市人民政府举办的高等学校（以下简称地方公办高校）在分类发展体系中的定位，确定其办学规模、人员配置标准、财政经费投入等事项，并根据办学水平分类绩效评价结果进行动态调整"⟩
theorem rule_5afeaa5b644d_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_5afeaa5b644d_11 s allSeen xs = positive check_5afeaa5b644d_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5afeaa5b644d_11 x) ∧
    (review check_5afeaa5b644d_11 s allSeen xs = negative check_5afeaa5b644d_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5afeaa5b644d_11 xs = .no) :=
  ⟨positive_iff check_5afeaa5b644d_11 s allSeen xs, negative_iff check_5afeaa5b644d_11 s allSeen xs⟩
example : tests check_5afeaa5b644d_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
