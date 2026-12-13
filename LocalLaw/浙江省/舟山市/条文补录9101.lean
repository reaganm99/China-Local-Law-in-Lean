import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十九条（节选）　市、县(区)人民政府和乡(镇)人民政府、街道办事处应当按照要求合理设置区域性居家养老服务中心和社区(村)居家养老服务照料中心。
义务履行逐份记录核对
-/
def check_85b183fcd6e9_19 : Rule :=
  ⟨"市、县(区)人民政府和乡(镇)人民政府、街道办事处", .duty, "按照要求合理设置区域性居家养老服务中心和社区(村)居家养老服务照料中心"⟩
theorem rule_85b183fcd6e9_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_85b183fcd6e9_19 s allSeen xs = positive check_85b183fcd6e9_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_85b183fcd6e9_19 x) ∧
    (review check_85b183fcd6e9_19 s allSeen xs = negative check_85b183fcd6e9_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_85b183fcd6e9_19 xs = .no) :=
  ⟨positive_iff check_85b183fcd6e9_19 s allSeen xs, negative_iff check_85b183fcd6e9_19 s allSeen xs⟩
example : tests check_85b183fcd6e9_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四十三条（节选）　市、县(区)人民政府应当健全养老服务业发展工作联席会议和部门信息共享等协作机制,加强统筹协调,解决居家养老服务工作中的重大问题。
义务履行逐份记录核对
-/
def check_85b183fcd6e9_43 : Rule :=
  ⟨"市、县(区)人民政府", .duty, "健全养老服务业发展工作联席会议和部门信息共享等协作机制,加强统筹协调,解决居家养老服务工作中的重大问题"⟩
theorem rule_85b183fcd6e9_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_85b183fcd6e9_43 s allSeen xs = positive check_85b183fcd6e9_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_85b183fcd6e9_43 x) ∧
    (review check_85b183fcd6e9_43 s allSeen xs = negative check_85b183fcd6e9_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_85b183fcd6e9_43 xs = .no) :=
  ⟨positive_iff check_85b183fcd6e9_43 s allSeen xs, negative_iff check_85b183fcd6e9_43 s allSeen xs⟩
example : tests check_85b183fcd6e9_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四十四条（节选）　居家养老服务机构应当与接受有偿服务的老年人或者其赡养人、扶养人订立服务协议,制定服务方案,建立服务档案。
义务履行逐份记录核对
-/
def check_85b183fcd6e9_44 : Rule :=
  ⟨"居家养老服务机构", .duty, "与接受有偿服务的老年人或者其赡养人、扶养人订立服务协议,制定服务方案,建立服务档案"⟩
theorem rule_85b183fcd6e9_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_85b183fcd6e9_44 s allSeen xs = positive check_85b183fcd6e9_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_85b183fcd6e9_44 x) ∧
    (review check_85b183fcd6e9_44 s allSeen xs = negative check_85b183fcd6e9_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_85b183fcd6e9_44 xs = .no) :=
  ⟨positive_iff check_85b183fcd6e9_44 s allSeen xs, negative_iff check_85b183fcd6e9_44 s allSeen xs⟩
example : tests check_85b183fcd6e9_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第五条（节选）　产生、排放、接收、运输、贮存、处置船舶污染物的单位和个人应当采取措施，防止或者减少船舶污染物对环境的污染和生态的破坏。
义务履行逐份记录核对
-/
def check_490b523c692c_5 : Rule :=
  ⟨"产生、排放、接收、运输、贮存、处置船舶污染物的单位和个人", .duty, "采取措施，防止或者减少船舶污染物对环境的污染和生态的破坏"⟩
theorem rule_490b523c692c_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_490b523c692c_5 s allSeen xs = positive check_490b523c692c_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_490b523c692c_5 x) ∧
    (review check_490b523c692c_5 s allSeen xs = negative check_490b523c692c_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_490b523c692c_5 xs = .no) :=
  ⟨positive_iff check_490b523c692c_5 s allSeen xs, negative_iff check_490b523c692c_5 s allSeen xs⟩
example : tests check_490b523c692c_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第九条（节选）　行政机关、企业事业单位、社会组织应当加强对船舶污染物防治的宣传教育和科学普及，增强从业人员、公众对生态环境保护的责任意识和参与意识。
义务履行逐份记录核对
-/
def check_490b523c692c_9 : Rule :=
  ⟨"行政机关、企业事业单位、社会组织", .duty, "加强对船舶污染物防治的宣传教育和科学普及，增强从业人员、公众对生态环境保护的责任意识和参与意识"⟩
theorem rule_490b523c692c_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_490b523c692c_9 s allSeen xs = positive check_490b523c692c_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_490b523c692c_9 x) ∧
    (review check_490b523c692c_9 s allSeen xs = negative check_490b523c692c_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_490b523c692c_9 xs = .no) :=
  ⟨positive_iff check_490b523c692c_9 s allSeen xs, negative_iff check_490b523c692c_9 s allSeen xs⟩
example : tests check_490b523c692c_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第十二条（节选）　受托单位不得转委托或者变相转委托电梯安装、改造、修理业务。
禁止行为逐份记录核对
-/
def check_c08b5b96b71b_12 : Rule :=
  ⟨"受托单位", .ban, "转委托或者变相转委托电梯安装、改造、修理业务"⟩
theorem rule_c08b5b96b71b_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_c08b5b96b71b_12 s allSeen xs = positive check_c08b5b96b71b_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c08b5b96b71b_12 x) ∧
    (review check_c08b5b96b71b_12 s allSeen xs = negative check_c08b5b96b71b_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c08b5b96b71b_12 xs = .no) :=
  ⟨positive_iff check_c08b5b96b71b_12 s allSeen xs, negative_iff check_c08b5b96b71b_12 s allSeen xs⟩
example : tests check_c08b5b96b71b_12 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十八条（节选）　县(区)网格化工作机构应当统一网格化服务管理人员的标志标识,并为其配备必要的装备设备。
义务履行逐份记录核对
-/
def check_17ccaf099dbb_38 : Rule :=
  ⟨"县(区)网格化工作机构", .duty, "统一网格化服务管理人员的标志标识,并为其配备必要的装备设备"⟩
theorem rule_17ccaf099dbb_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_17ccaf099dbb_38 s allSeen xs = positive check_17ccaf099dbb_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_17ccaf099dbb_38 x) ∧
    (review check_17ccaf099dbb_38 s allSeen xs = negative check_17ccaf099dbb_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_17ccaf099dbb_38 xs = .no) :=
  ⟨positive_iff check_17ccaf099dbb_38 s allSeen xs, negative_iff check_17ccaf099dbb_38 s allSeen xs⟩
example : tests check_17ccaf099dbb_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第四十一条（节选）　市、县(区)网格化工作机构应当按照权责对应、公平公开的原则,对网格化服务管理工作进行考核评价。
义务履行逐份记录核对
-/
def check_17ccaf099dbb_41 : Rule :=
  ⟨"市、县(区)网格化工作机构", .duty, "按照权责对应、公平公开的原则,对网格化服务管理工作进行考核评价"⟩
theorem rule_17ccaf099dbb_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_17ccaf099dbb_41 s allSeen xs = positive check_17ccaf099dbb_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_17ccaf099dbb_41 x) ∧
    (review check_17ccaf099dbb_41 s allSeen xs = negative check_17ccaf099dbb_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_17ccaf099dbb_41 xs = .no) :=
  ⟨positive_iff check_17ccaf099dbb_41 s allSeen xs, negative_iff check_17ccaf099dbb_41 s allSeen xs⟩
example : tests check_17ccaf099dbb_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
