import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十三条（节选）　供水、供电、供气、供热、城市管廊、邮政、通信、有线网络等产权单位和物业服务企业，应当在各自经营范围内按照服务合同约定提供公共服务，承担各自管网线等设施和设备的维修、养护和使用安全责任，配合做好城市管理工作。
义务履行逐份记录核对
-/
def check_acc75c4018f7_13 : Rule :=
  ⟨"供水、供电、供气、供热、城市管廊、邮政、通信、有线网络等产权单位和物业服务企业", .duty, "在各自经营范围内按照服务合同约定提供公共服务，承担各自管网线等设施和设备的维修、养护和使用安全责任，配合做好城市管理工作"⟩
theorem rule_acc75c4018f7_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_acc75c4018f7_13 s allSeen xs = positive check_acc75c4018f7_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_acc75c4018f7_13 x) ∧
    (review check_acc75c4018f7_13 s allSeen xs = negative check_acc75c4018f7_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_acc75c4018f7_13 xs = .no) :=
  ⟨positive_iff check_acc75c4018f7_13 s allSeen xs, negative_iff check_acc75c4018f7_13 s allSeen xs⟩
example : tests check_acc75c4018f7_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第六条（节选）　国家机关、企业事业单位和社会组织应当建立健全爱国卫生组织机构或者安排人员负责爱国卫生工作。
义务履行逐份记录核对
-/
def check_872408d1a3ee_6 : Rule :=
  ⟨"国家机关、企业事业单位和社会组织", .duty, "建立健全爱国卫生组织机构或者安排人员负责爱国卫生工作"⟩
theorem rule_872408d1a3ee_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_872408d1a3ee_6 s allSeen xs = positive check_872408d1a3ee_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_872408d1a3ee_6 x) ∧
    (review check_872408d1a3ee_6 s allSeen xs = negative check_872408d1a3ee_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_872408d1a3ee_6 xs = .no) :=
  ⟨positive_iff check_872408d1a3ee_6 s allSeen xs, negative_iff check_872408d1a3ee_6 s allSeen xs⟩
example : tests check_872408d1a3ee_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十四条（节选）　供水、供电、供气、供热、邮政、通信、有线网络等服务单位，应当在各自经营范围内按照服务合同约定提供公共服务，承担各自管网线等设施和设备的维修、养护和使用安全责任，做好绿色宜居城市服务保障工作。
义务履行逐份记录核对
-/
def check_bb8826a2bb84_24 : Rule :=
  ⟨"供水、供电、供气、供热、邮政、通信、有线网络等服务单位", .duty, "在各自经营范围内按照服务合同约定提供公共服务，承担各自管网线等设施和设备的维修、养护和使用安全责任，做好绿色宜居城市服务保障工作"⟩
theorem rule_bb8826a2bb84_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_bb8826a2bb84_24 s allSeen xs = positive check_bb8826a2bb84_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bb8826a2bb84_24 x) ∧
    (review check_bb8826a2bb84_24 s allSeen xs = negative check_bb8826a2bb84_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bb8826a2bb84_24 xs = .no) :=
  ⟨positive_iff check_bb8826a2bb84_24 s allSeen xs, negative_iff check_bb8826a2bb84_24 s allSeen xs⟩
example : tests check_bb8826a2bb84_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十六条（节选）　市、县（区）、乡（镇）人民政府应当引导和支持村庄发展休闲观光农业、乡村生态旅游、民俗文化旅游、农业传统体验游、红色旅游、田园康养服务等乡村旅游新业态；
义务履行逐份记录核对
-/
def check_8935f8495fab_36 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府", .duty, "引导和支持村庄发展休闲观光农业、乡村生态旅游、民俗文化旅游、农业传统体验游、红色旅游、田园康养服务等乡村旅游新业态"⟩
theorem rule_8935f8495fab_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_8935f8495fab_36 s allSeen xs = positive check_8935f8495fab_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8935f8495fab_36 x) ∧
    (review check_8935f8495fab_36 s allSeen xs = negative check_8935f8495fab_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8935f8495fab_36 xs = .no) :=
  ⟨positive_iff check_8935f8495fab_36 s allSeen xs, negative_iff check_8935f8495fab_36 s allSeen xs⟩
example : tests check_8935f8495fab_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第四十八条（节选）　市、县（区）、乡（镇）人民政府应当引导和支持农业科研院所、高等院校、农牧业科技型企业等开展农业技术培训和指导服务，为农业科技联合攻关与创新提供协助。
义务履行逐份记录核对
-/
def check_8935f8495fab_48 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府", .duty, "引导和支持农业科研院所、高等院校、农牧业科技型企业等开展农业技术培训和指导服务，为农业科技联合攻关与创新提供协助"⟩
theorem rule_8935f8495fab_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_8935f8495fab_48 s allSeen xs = positive check_8935f8495fab_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8935f8495fab_48 x) ∧
    (review check_8935f8495fab_48 s allSeen xs = negative check_8935f8495fab_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8935f8495fab_48 xs = .no) :=
  ⟨positive_iff check_8935f8495fab_48 s allSeen xs, negative_iff check_8935f8495fab_48 s allSeen xs⟩
example : tests check_8935f8495fab_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第五十条（节选）　市、县（区）、乡（镇）人民政府应当在教育财政投资、教师配置等方面向农村倾斜。
义务履行逐份记录核对
-/
def check_8935f8495fab_50 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府", .duty, "在教育财政投资、教师配置等方面向农村倾斜"⟩
theorem rule_8935f8495fab_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_8935f8495fab_50 s allSeen xs = positive check_8935f8495fab_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8935f8495fab_50 x) ∧
    (review check_8935f8495fab_50 s allSeen xs = negative check_8935f8495fab_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8935f8495fab_50 xs = .no) :=
  ⟨positive_iff check_8935f8495fab_50 s allSeen xs, negative_iff check_8935f8495fab_50 s allSeen xs⟩
example : tests check_8935f8495fab_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
