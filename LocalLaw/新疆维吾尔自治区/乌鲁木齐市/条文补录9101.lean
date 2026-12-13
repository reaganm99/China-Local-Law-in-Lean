import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十一条（节选）　附议代表应当在审阅议案文本并同意后，签名附议。
义务履行逐份记录核对
-/
def check_6c0ccca11d67_11 : Rule :=
  ⟨"附议代表", .duty, "在审阅议案文本并同意后，签名附议"⟩
theorem rule_6c0ccca11d67_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_6c0ccca11d67_11 s allSeen xs = positive check_6c0ccca11d67_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6c0ccca11d67_11 x) ∧
    (review check_6c0ccca11d67_11 s allSeen xs = negative check_6c0ccca11d67_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6c0ccca11d67_11 xs = .no) :=
  ⟨positive_iff check_6c0ccca11d67_11 s allSeen xs, negative_iff check_6c0ccca11d67_11 s allSeen xs⟩
example : tests check_6c0ccca11d67_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第六十四条（节选）　常务委员会和各专门委员会、常务委员会各工作机构，应当对地方性法规的实施情况进行监督检查。
义务履行逐份记录核对
-/
def check_4fb05441b184_64 : Rule :=
  ⟨"常务委员会和各专门委员会、常务委员会各工作机构", .duty, "对地方性法规的实施情况进行监督检查"⟩
theorem rule_4fb05441b184_64 (s allSeen : Fact) (xs : List Entry) :
    (review check_4fb05441b184_64 s allSeen xs = positive check_4fb05441b184_64.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4fb05441b184_64 x) ∧
    (review check_4fb05441b184_64 s allSeen xs = negative check_4fb05441b184_64.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4fb05441b184_64 xs = .no) :=
  ⟨positive_iff check_4fb05441b184_64 s allSeen xs, negative_iff check_4fb05441b184_64 s allSeen xs⟩
example : tests check_4fb05441b184_64 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十九条（节选）　有关部门应当按月将经济运行情况分析和月报表及相关资料及时报送市人民代表大会财政经济委员会。
义务履行逐份记录核对
-/
def check_55f0e797b17b_39 : Rule :=
  ⟨"有关部门", .duty, "按月将经济运行情况分析和月报表及相关资料及时报送市人民代表大会财政经济委员会"⟩
theorem rule_55f0e797b17b_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_55f0e797b17b_39 s allSeen xs = positive check_55f0e797b17b_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_55f0e797b17b_39 x) ∧
    (review check_55f0e797b17b_39 s allSeen xs = negative check_55f0e797b17b_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_55f0e797b17b_39 xs = .no) :=
  ⟨positive_iff check_55f0e797b17b_39 s allSeen xs, negative_iff check_55f0e797b17b_39 s allSeen xs⟩
example : tests check_55f0e797b17b_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第四十一条（节选）　城市供水企业应按规定设置明显的供水设施保护标志。
义务履行逐份记录核对
-/
def check_59caad0b5898_41 : Rule :=
  ⟨"城市供水企业", .duty, "按规定设置明显的供水设施保护标志"⟩
theorem rule_59caad0b5898_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_59caad0b5898_41 s allSeen xs = positive check_59caad0b5898_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_59caad0b5898_41 x) ∧
    (review check_59caad0b5898_41 s allSeen xs = negative check_59caad0b5898_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_59caad0b5898_41 xs = .no) :=
  ⟨positive_iff check_59caad0b5898_41 s allSeen xs, negative_iff check_59caad0b5898_41 s allSeen xs⟩
example : tests check_59caad0b5898_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三条（节选）　市、区（县）人民政府应将市容环境卫生事业纳入国民经济和社会发展计划。
义务履行逐份记录核对
-/
def check_c566d4a0ec6d_3 : Rule :=
  ⟨"市、区（县）人民政府", .duty, "将市容环境卫生事业纳入国民经济和社会发展计划"⟩
theorem rule_c566d4a0ec6d_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_c566d4a0ec6d_3 s allSeen xs = positive check_c566d4a0ec6d_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c566d4a0ec6d_3 x) ∧
    (review check_c566d4a0ec6d_3 s allSeen xs = negative check_c566d4a0ec6d_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c566d4a0ec6d_3 xs = .no) :=
  ⟨positive_iff check_c566d4a0ec6d_3 s allSeen xs, negative_iff check_c566d4a0ec6d_3 s allSeen xs⟩
example : tests check_c566d4a0ec6d_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十七条（节选）　城市排水设施养护维修单位，应按城市排水设施养护维修技术标准，负责对城市排水设施定期进行养护维修，保障排水设施完好和正常安全运行。
义务履行逐份记录核对
-/
def check_50a753d7c8bd_27 : Rule :=
  ⟨"城市排水设施养护维修单位", .duty, "按城市排水设施养护维修技术标准，负责对城市排水设施定期进行养护维修，保障排水设施完好和正常安全运行"⟩
theorem rule_50a753d7c8bd_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_50a753d7c8bd_27 s allSeen xs = positive check_50a753d7c8bd_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50a753d7c8bd_27 x) ∧
    (review check_50a753d7c8bd_27 s allSeen xs = negative check_50a753d7c8bd_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50a753d7c8bd_27 xs = .no) :=
  ⟨positive_iff check_50a753d7c8bd_27 s allSeen xs, negative_iff check_50a753d7c8bd_27 s allSeen xs⟩
example : tests check_50a753d7c8bd_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十一条（节选）　建设单位应按有关规定将竣工资料向市城建档案管理机构无偿移交。
义务履行逐份记录核对
-/
def check_b5316fb27c78_11 : Rule :=
  ⟨"建设单位", .duty, "按有关规定将竣工资料向市城建档案管理机构无偿移交"⟩
theorem rule_b5316fb27c78_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_b5316fb27c78_11 s allSeen xs = positive check_b5316fb27c78_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b5316fb27c78_11 x) ∧
    (review check_b5316fb27c78_11 s allSeen xs = negative check_b5316fb27c78_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b5316fb27c78_11 xs = .no) :=
  ⟨positive_iff check_b5316fb27c78_11 s allSeen xs, negative_iff check_b5316fb27c78_11 s allSeen xs⟩
example : tests check_b5316fb27c78_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十八条（节选）　供热企业应按规定设置明显的城市热力设施安全保护标志。
义务履行逐份记录核对
-/
def check_b5316fb27c78_18 : Rule :=
  ⟨"供热企业", .duty, "按规定设置明显的城市热力设施安全保护标志"⟩
theorem rule_b5316fb27c78_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_b5316fb27c78_18 s allSeen xs = positive check_b5316fb27c78_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b5316fb27c78_18 x) ∧
    (review check_b5316fb27c78_18 s allSeen xs = negative check_b5316fb27c78_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b5316fb27c78_18 xs = .no) :=
  ⟨positive_iff check_b5316fb27c78_18 s allSeen xs, negative_iff check_b5316fb27c78_18 s allSeen xs⟩
example : tests check_b5316fb27c78_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第二十八条（节选）　供热企业应按规定设置测温点，定期进行测温，测温记录经用热户签字后建档。
义务履行逐份记录核对
-/
def check_b5316fb27c78_28 : Rule :=
  ⟨"供热企业", .duty, "按规定设置测温点，定期进行测温，测温记录经用热户签字后建档"⟩
theorem rule_b5316fb27c78_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_b5316fb27c78_28 s allSeen xs = positive check_b5316fb27c78_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b5316fb27c78_28 x) ∧
    (review check_b5316fb27c78_28 s allSeen xs = negative check_b5316fb27c78_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b5316fb27c78_28 xs = .no) :=
  ⟨positive_iff check_b5316fb27c78_28 s allSeen xs, negative_iff check_b5316fb27c78_28 s allSeen xs⟩
example : tests check_b5316fb27c78_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第四条（节选）　建设、市政市容、规划、环境保护等行政管理部门应按照各自职责，协同做好城市节约用水管理工作。
义务履行逐份记录核对
-/
def check_e2be91c522d3_4 : Rule :=
  ⟨"建设、市政市容、规划、环境保护等行政管理部门", .duty, "按照各自职责，协同做好城市节约用水管理工作"⟩
theorem rule_e2be91c522d3_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2be91c522d3_4 s allSeen xs = positive check_e2be91c522d3_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2be91c522d3_4 x) ∧
    (review check_e2be91c522d3_4 s allSeen xs = negative check_e2be91c522d3_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2be91c522d3_4 xs = .no) :=
  ⟨positive_iff check_e2be91c522d3_4 s allSeen xs, negative_iff check_e2be91c522d3_4 s allSeen xs⟩
example : tests check_e2be91c522d3_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第七条（节选）　各级人民政府、各行业主管部门及各用水单位，应深入开展节约用水宣传教育，增强公民的节约用水意识。
义务履行逐份记录核对
-/
def check_e2be91c522d3_7 : Rule :=
  ⟨"各级人民政府、各行业主管部门及各用水单位", .duty, "深入开展节约用水宣传教育，增强公民的节约用水意识"⟩
theorem rule_e2be91c522d3_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2be91c522d3_7 s allSeen xs = positive check_e2be91c522d3_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2be91c522d3_7 x) ∧
    (review check_e2be91c522d3_7 s allSeen xs = negative check_e2be91c522d3_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2be91c522d3_7 xs = .no) :=
  ⟨positive_iff check_e2be91c522d3_7 s allSeen xs, negative_iff check_e2be91c522d3_7 s allSeen xs⟩
example : tests check_e2be91c522d3_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十四条（节选）　用水单位应建立健全节水管理规章制度，指定专人负责节约用水工作，定期向市节水办报送用水、节水统计报表。
义务履行逐份记录核对
-/
def check_e2be91c522d3_14 : Rule :=
  ⟨"用水单位", .duty, "建立健全节水管理规章制度，指定专人负责节约用水工作，定期向市节水办报送用水、节水统计报表"⟩
theorem rule_e2be91c522d3_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2be91c522d3_14 s allSeen xs = positive check_e2be91c522d3_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2be91c522d3_14 x) ∧
    (review check_e2be91c522d3_14 s allSeen xs = negative check_e2be91c522d3_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2be91c522d3_14 xs = .no) :=
  ⟨positive_iff check_e2be91c522d3_14 s allSeen xs, negative_iff check_e2be91c522d3_14 s allSeen xs⟩
example : tests check_e2be91c522d3_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二十一条（节选）　工业用水单位应将节水技术纳入技术改造计划，提高水的重复利用率。
义务履行逐份记录核对
-/
def check_e2be91c522d3_21 : Rule :=
  ⟨"工业用水单位", .duty, "将节水技术纳入技术改造计划，提高水的重复利用率"⟩
theorem rule_e2be91c522d3_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_e2be91c522d3_21 s allSeen xs = positive check_e2be91c522d3_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e2be91c522d3_21 x) ∧
    (review check_e2be91c522d3_21 s allSeen xs = negative check_e2be91c522d3_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e2be91c522d3_21 xs = .no) :=
  ⟨positive_iff check_e2be91c522d3_21 s allSeen xs, negative_iff check_e2be91c522d3_21 s allSeen xs⟩
example : tests check_e2be91c522d3_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十五条（节选）　建设单位应当依照相关规定和技术标准为住户预留、配置太阳能热水系统。
义务履行逐份记录核对
-/
def check_fcff33f0bec0_15 : Rule :=
  ⟨"建设单位", .duty, "依照相关规定和技术标准为住户预留、配置太阳能热水系统"⟩
theorem rule_fcff33f0bec0_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcff33f0bec0_15 s allSeen xs = positive check_fcff33f0bec0_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcff33f0bec0_15 x) ∧
    (review check_fcff33f0bec0_15 s allSeen xs = negative check_fcff33f0bec0_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcff33f0bec0_15 xs = .no) :=
  ⟨positive_iff check_fcff33f0bec0_15 s allSeen xs, negative_iff check_fcff33f0bec0_15 s allSeen xs⟩
example : tests check_fcff33f0bec0_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十五条（节选）　人民法院、人民检察院应依法实行审判公开、检务公开；
义务履行逐份记录核对
-/
def check_55bb1cc815a9_45 : Rule :=
  ⟨"人民法院、人民检察院", .duty, "依法实行审判公开、检务公开"⟩
theorem rule_55bb1cc815a9_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_55bb1cc815a9_45 s allSeen xs = positive check_55bb1cc815a9_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_55bb1cc815a9_45 x) ∧
    (review check_55bb1cc815a9_45 s allSeen xs = negative check_55bb1cc815a9_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_55bb1cc815a9_45 xs = .no) :=
  ⟨positive_iff check_55bb1cc815a9_45 s allSeen xs, negative_iff check_55bb1cc815a9_45 s allSeen xs⟩
example : tests check_55bb1cc815a9_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十七条（节选）　人民法院应当依法、及时审理民事、经济、行政诉讼等案件，保护投资者和企业的合法权益，监督和维护行政机关依法行使行政职权。
义务履行逐份记录核对
-/
def check_55bb1cc815a9_47 : Rule :=
  ⟨"人民法院", .duty, "依法、及时审理民事、经济、行政诉讼等案件，保护投资者和企业的合法权益，监督和维护行政机关依法行使行政职权"⟩
theorem rule_55bb1cc815a9_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_55bb1cc815a9_47 s allSeen xs = positive check_55bb1cc815a9_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_55bb1cc815a9_47 x) ∧
    (review check_55bb1cc815a9_47 s allSeen xs = negative check_55bb1cc815a9_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_55bb1cc815a9_47 xs = .no) :=
  ⟨positive_iff check_55bb1cc815a9_47 s allSeen xs, negative_iff check_55bb1cc815a9_47 s allSeen xs⟩
example : tests check_55bb1cc815a9_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第五十四条（节选）　市中级人民法院、市人民检察院应当依法对下级人民法院、人民检察院及本机关工作人员实施本条例情况进行监督。
义务履行逐份记录核对
-/
def check_55bb1cc815a9_54 : Rule :=
  ⟨"市中级人民法院、市人民检察院", .duty, "依法对下级人民法院、人民检察院及本机关工作人员实施本条例情况进行监督"⟩
theorem rule_55bb1cc815a9_54 (s allSeen : Fact) (xs : List Entry) :
    (review check_55bb1cc815a9_54 s allSeen xs = positive check_55bb1cc815a9_54.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_55bb1cc815a9_54 x) ∧
    (review check_55bb1cc815a9_54 s allSeen xs = negative check_55bb1cc815a9_54.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_55bb1cc815a9_54 xs = .no) :=
  ⟨positive_iff check_55bb1cc815a9_54 s allSeen xs, negative_iff check_55bb1cc815a9_54 s allSeen xs⟩
example : tests check_55bb1cc815a9_54 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第五条（节选）　市水行政主管部门应会同有关部门编制水资源规划，依法报市人民政府批准。
义务履行逐份记录核对
-/
def check_d381e2ed950a_5 : Rule :=
  ⟨"市水行政主管部门", .duty, "会同有关部门编制水资源规划，依法报市人民政府批准"⟩
theorem rule_d381e2ed950a_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_d381e2ed950a_5 s allSeen xs = positive check_d381e2ed950a_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d381e2ed950a_5 x) ∧
    (review check_d381e2ed950a_5 s allSeen xs = negative check_d381e2ed950a_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d381e2ed950a_5 xs = .no) :=
  ⟨positive_iff check_d381e2ed950a_5 s allSeen xs, negative_iff check_d381e2ed950a_5 s allSeen xs⟩
example : tests check_d381e2ed950a_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第八条（节选）　有关行政部门应当根据工作需要在开发区设立派出机构、分支机构；
义务履行逐份记录核对
-/
def check_e5b16929f94c_8 : Rule :=
  ⟨"有关行政部门", .duty, "根据工作需要在开发区设立派出机构、分支机构"⟩
theorem rule_e5b16929f94c_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_e5b16929f94c_8 s allSeen xs = positive check_e5b16929f94c_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e5b16929f94c_8 x) ∧
    (review check_e5b16929f94c_8 s allSeen xs = negative check_e5b16929f94c_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e5b16929f94c_8 xs = .no) :=
  ⟨positive_iff check_e5b16929f94c_8 s allSeen xs, negative_iff check_e5b16929f94c_8 s allSeen xs⟩
example : tests check_e5b16929f94c_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
