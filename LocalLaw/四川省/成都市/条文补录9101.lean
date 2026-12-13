import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第六条（节选）　三岔湖区域的街道办事处、镇人民政府应当在主管部门监督指导下，协助管委会实施辖区内的水环境保护工作。
义务履行逐份记录核对
-/
def check_fd93cda3a578_6 : Rule :=
  ⟨"三岔湖区域的街道办事处、镇人民政府", .duty, "在主管部门监督指导下，协助管委会实施辖区内的水环境保护工作"⟩
theorem rule_fd93cda3a578_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_fd93cda3a578_6 s allSeen xs = positive check_fd93cda3a578_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fd93cda3a578_6 x) ∧
    (review check_fd93cda3a578_6 s allSeen xs = negative check_fd93cda3a578_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fd93cda3a578_6 xs = .no) :=
  ⟨positive_iff check_fd93cda3a578_6 s allSeen xs, negative_iff check_fd93cda3a578_6 s allSeen xs⟩
example : tests check_fd93cda3a578_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第二十一条（节选）　市人民政府及相关部门或者市人民法院、市人民检察院应当按照决议、决定规定的内容和时限，向市人大常委会报告执行情况。
义务履行逐份记录核对
-/
def check_f1fee392650e_21 : Rule :=
  ⟨"市人民政府及相关部门或者市人民法院、市人民检察院", .duty, "按照决议、决定规定的内容和时限，向市人大常委会报告执行情况"⟩
theorem rule_f1fee392650e_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_f1fee392650e_21 s allSeen xs = positive check_f1fee392650e_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f1fee392650e_21 x) ∧
    (review check_f1fee392650e_21 s allSeen xs = negative check_f1fee392650e_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f1fee392650e_21 xs = .no) :=
  ⟨positive_iff check_f1fee392650e_21 s allSeen xs, negative_iff check_f1fee392650e_21 s allSeen xs⟩
example : tests check_f1fee392650e_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第四条（节选）　市和区(市)县人民政府应将公园事业纳入国民经济和社会发展计划。
义务履行逐份记录核对
-/
def check_150ddaea0c1c_4 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, "将公园事业纳入国民经济和社会发展计划"⟩
theorem rule_150ddaea0c1c_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_150ddaea0c1c_4 s allSeen xs = positive check_150ddaea0c1c_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_150ddaea0c1c_4 x) ∧
    (review check_150ddaea0c1c_4 s allSeen xs = negative check_150ddaea0c1c_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_150ddaea0c1c_4 xs = .no) :=
  ⟨positive_iff check_150ddaea0c1c_4 s allSeen xs, negative_iff check_150ddaea0c1c_4 s allSeen xs⟩
example : tests check_150ddaea0c1c_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十条（节选）　规划行政管理部门应会同园林行政管理部门划定公园保护范围，并实施控制管理。
义务履行逐份记录核对
-/
def check_150ddaea0c1c_10 : Rule :=
  ⟨"规划行政管理部门", .duty, "会同园林行政管理部门划定公园保护范围，并实施控制管理"⟩
theorem rule_150ddaea0c1c_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_150ddaea0c1c_10 s allSeen xs = positive check_150ddaea0c1c_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_150ddaea0c1c_10 x) ∧
    (review check_150ddaea0c1c_10 s allSeen xs = negative check_150ddaea0c1c_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_150ddaea0c1c_10 xs = .no) :=
  ⟨positive_iff check_150ddaea0c1c_10 s allSeen xs, negative_iff check_150ddaea0c1c_10 s allSeen xs⟩
example : tests check_150ddaea0c1c_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第三十四条（节选）　公园管理机构应按照公园设计规定的游人容量接待游人。
义务履行逐份记录核对
-/
def check_150ddaea0c1c_34 : Rule :=
  ⟨"公园管理机构", .duty, "按照公园设计规定的游人容量接待游人"⟩
theorem rule_150ddaea0c1c_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_150ddaea0c1c_34 s allSeen xs = positive check_150ddaea0c1c_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_150ddaea0c1c_34 x) ∧
    (review check_150ddaea0c1c_34 s allSeen xs = negative check_150ddaea0c1c_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_150ddaea0c1c_34 xs = .no) :=
  ⟨positive_iff check_150ddaea0c1c_34 s allSeen xs, negative_iff check_150ddaea0c1c_34 s allSeen xs⟩
example : tests check_150ddaea0c1c_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十六条（节选）　区（市）县城乡规划主管部门或者镇（乡）人民政府应当结合乡村规划工作实际，按各自许可范围对办理了乡村建设规划许可证的竣工项目是否符合乡村建设规划许可予以核实。
义务履行逐份记录核对
-/
def check_e8fa2328d344_56 : Rule :=
  ⟨"区（市）县城乡规划主管部门或者镇（乡）人民政府", .duty, "结合乡村规划工作实际，按各自许可范围对办理了乡村建设规划许可证的竣工项目是否符合乡村建设规划许可予以核实"⟩
theorem rule_e8fa2328d344_56 (s allSeen : Fact) (xs : List Entry) :
    (review check_e8fa2328d344_56 s allSeen xs = positive check_e8fa2328d344_56.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e8fa2328d344_56 x) ∧
    (review check_e8fa2328d344_56 s allSeen xs = negative check_e8fa2328d344_56.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e8fa2328d344_56 xs = .no) :=
  ⟨positive_iff check_e8fa2328d344_56 s allSeen xs, negative_iff check_e8fa2328d344_56 s allSeen xs⟩
example : tests check_e8fa2328d344_56 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第八十一条（节选）　市人民政府可以根据本条例，制定相关的配套实施规定。
可选行为逐份记录核对
-/
def check_e8fa2328d344_81 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例，制定相关的配套实施规定"⟩
theorem rule_e8fa2328d344_81 (s allSeen : Fact) (xs : List Entry) :
    (review check_e8fa2328d344_81 s allSeen xs = positive check_e8fa2328d344_81.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e8fa2328d344_81 x) ∧
    (review check_e8fa2328d344_81 s allSeen xs = negative check_e8fa2328d344_81.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e8fa2328d344_81 xs = .no) :=
  ⟨positive_iff check_e8fa2328d344_81 s allSeen xs, negative_iff check_e8fa2328d344_81 s allSeen xs⟩
example : tests check_e8fa2328d344_81 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位应当重视培养女性专业人才，保障妇女从事科学、技术、文学、艺术和其他专业活动的权利，发展符合妇女特点的文化教育事业、科研事业和体育事业。
义务履行逐份记录核对
-/
def check_02a158a1f9fd_13 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", .duty, "重视培养女性专业人才，保障妇女从事科学、技术、文学、艺术和其他专业活动的权利，发展符合妇女特点的文化教育事业、科研事业和体育事业"⟩
theorem rule_02a158a1f9fd_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_02a158a1f9fd_13 s allSeen xs = positive check_02a158a1f9fd_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_02a158a1f9fd_13 x) ∧
    (review check_02a158a1f9fd_13 s allSeen xs = negative check_02a158a1f9fd_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_02a158a1f9fd_13 xs = .no) :=
  ⟨positive_iff check_02a158a1f9fd_13 s allSeen xs, negative_iff check_02a158a1f9fd_13 s allSeen xs⟩
example : tests check_02a158a1f9fd_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第十五条（节选）　交通运输主管部门可以根据社会公众出行需要、公共交通发展程度、城市道路拥堵状况等情况，在本级人民政府确定的规模内对本辖区车辆经营权数量进行动态调整。
可选行为逐份记录核对
-/
def check_113683b3c590_15 : Rule :=
  ⟨"交通运输主管部门", .permission, "根据社会公众出行需要、公共交通发展程度、城市道路拥堵状况等情况，在本级人民政府确定的规模内对本辖区车辆经营权数量进行动态调整"⟩
theorem rule_113683b3c590_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_113683b3c590_15 s allSeen xs = positive check_113683b3c590_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_113683b3c590_15 x) ∧
    (review check_113683b3c590_15 s allSeen xs = negative check_113683b3c590_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_113683b3c590_15 xs = .no) :=
  ⟨positive_iff check_113683b3c590_15 s allSeen xs, negative_iff check_113683b3c590_15 s allSeen xs⟩
example : tests check_113683b3c590_15 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五条（节选）　市和区(市)县人民政府应当通过发展经济和调整产业结构、规范人力资源市场、完善就业服务体系、加强职业教育和培训，促进大中专毕业生等特殊群体和就业困难群体实现就业。
义务履行逐份记录核对
-/
def check_b038cac912cf_5 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, "通过发展经济和调整产业结构、规范人力资源市场、完善就业服务体系、加强职业教育和培训，促进大中专毕业生等特殊群体和就业困难群体实现就业"⟩
theorem rule_b038cac912cf_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_b038cac912cf_5 s allSeen xs = positive check_b038cac912cf_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b038cac912cf_5 x) ∧
    (review check_b038cac912cf_5 s allSeen xs = negative check_b038cac912cf_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b038cac912cf_5 xs = .no) :=
  ⟨positive_iff check_b038cac912cf_5 s allSeen xs, negative_iff check_b038cac912cf_5 s allSeen xs⟩
example : tests check_b038cac912cf_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第七条（节选）　市和区(市)县人民政府应当根据就业状况和就业工作目标，在年度财政预算中足额安排就业专项资金，用于促进就业和创业。
义务履行逐份记录核对
-/
def check_b038cac912cf_7 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, "根据就业状况和就业工作目标，在年度财政预算中足额安排就业专项资金，用于促进就业和创业"⟩
theorem rule_b038cac912cf_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b038cac912cf_7 s allSeen xs = positive check_b038cac912cf_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b038cac912cf_7 x) ∧
    (review check_b038cac912cf_7 s allSeen xs = negative check_b038cac912cf_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b038cac912cf_7 xs = .no) :=
  ⟨positive_iff check_b038cac912cf_7 s allSeen xs, negative_iff check_b038cac912cf_7 s allSeen xs⟩
example : tests check_b038cac912cf_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十五条（节选）　街道办事处、镇人民政府应当给予指导。
义务履行逐份记录核对
-/
def check_fdf4e9e1e583_45 : Rule :=
  ⟨"街道办事处、镇人民政府", .duty, "给予指导"⟩
theorem rule_fdf4e9e1e583_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_fdf4e9e1e583_45 s allSeen xs = positive check_fdf4e9e1e583_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fdf4e9e1e583_45 x) ∧
    (review check_fdf4e9e1e583_45 s allSeen xs = negative check_fdf4e9e1e583_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fdf4e9e1e583_45 xs = .no) :=
  ⟨positive_iff check_fdf4e9e1e583_45 s allSeen xs, negative_iff check_fdf4e9e1e583_45 s allSeen xs⟩
example : tests check_fdf4e9e1e583_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第五十九条（节选）　市人民政府可以根据本条例制定房屋使用安全监督管理的具体办法。
可选行为逐份记录核对
-/
def check_fdf4e9e1e583_59 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定房屋使用安全监督管理的具体办法"⟩
theorem rule_fdf4e9e1e583_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_fdf4e9e1e583_59 s allSeen xs = positive check_fdf4e9e1e583_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fdf4e9e1e583_59 x) ∧
    (review check_fdf4e9e1e583_59 s allSeen xs = negative check_fdf4e9e1e583_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fdf4e9e1e583_59 xs = .no) :=
  ⟨positive_iff check_fdf4e9e1e583_59 s allSeen xs, negative_iff check_fdf4e9e1e583_59 s allSeen xs⟩
example : tests check_fdf4e9e1e583_59 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第七条（节选）　国家机关、人民团体、企业事业单位和社会组织应当按照本条例规定，结合自身实际，积极支持、参与文明行为促进活动。
义务履行逐份记录核对
-/
def check_fb6b8ec3676f_7 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和社会组织", .duty, "按照本条例规定，结合自身实际，积极支持、参与文明行为促进活动"⟩
theorem rule_fb6b8ec3676f_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_fb6b8ec3676f_7 s allSeen xs = positive check_fb6b8ec3676f_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fb6b8ec3676f_7 x) ∧
    (review check_fb6b8ec3676f_7 s allSeen xs = negative check_fb6b8ec3676f_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fb6b8ec3676f_7 xs = .no) :=
  ⟨positive_iff check_fb6b8ec3676f_7 s allSeen xs, negative_iff check_fb6b8ec3676f_7 s allSeen xs⟩
example : tests check_fb6b8ec3676f_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第五十二条（节选）　市人民政府可以根据本条例，制定相关的配套实施办法。
可选行为逐份记录核对
-/
def check_ab30fc61aa5b_52 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例，制定相关的配套实施办法"⟩
theorem rule_ab30fc61aa5b_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_ab30fc61aa5b_52 s allSeen xs = positive check_ab30fc61aa5b_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ab30fc61aa5b_52 x) ∧
    (review check_ab30fc61aa5b_52 s allSeen xs = negative check_ab30fc61aa5b_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ab30fc61aa5b_52 xs = .no) :=
  ⟨positive_iff check_ab30fc61aa5b_52 s allSeen xs, negative_iff check_ab30fc61aa5b_52 s allSeen xs⟩
example : tests check_ab30fc61aa5b_52 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第六条（节选）　工会、共青团、妇联、文联、科协、工商联、残联、红十字会等团体组织应当在各自职责范围内协同做好社区发展治理工作。
义务履行逐份记录核对
-/
def check_67152250d4cb_6 : Rule :=
  ⟨"工会、共青团、妇联、文联、科协、工商联、残联、红十字会等团体组织", .duty, "在各自职责范围内协同做好社区发展治理工作"⟩
theorem rule_67152250d4cb_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_67152250d4cb_6 s allSeen xs = positive check_67152250d4cb_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_67152250d4cb_6 x) ∧
    (review check_67152250d4cb_6 s allSeen xs = negative check_67152250d4cb_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_67152250d4cb_6 xs = .no) :=
  ⟨positive_iff check_67152250d4cb_6 s allSeen xs, negative_iff check_67152250d4cb_6 s allSeen xs⟩
example : tests check_67152250d4cb_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第九条（节选）　市和区(市)县人民政府应当建立由政府行政主管部门、职业教育研究机构、行业协会、企业、职业院校组成的职业教育指导委员会。
义务履行逐份记录核对
-/
def check_76cf1a8fa0d1_9 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, "建立由政府行政主管部门、职业教育研究机构、行业协会、企业、职业院校组成的职业教育指导委员会"⟩
theorem rule_76cf1a8fa0d1_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_76cf1a8fa0d1_9 s allSeen xs = positive check_76cf1a8fa0d1_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76cf1a8fa0d1_9 x) ∧
    (review check_76cf1a8fa0d1_9 s allSeen xs = negative check_76cf1a8fa0d1_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76cf1a8fa0d1_9 xs = .no) :=
  ⟨positive_iff check_76cf1a8fa0d1_9 s allSeen xs, negative_iff check_76cf1a8fa0d1_9 s allSeen xs⟩
example : tests check_76cf1a8fa0d1_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十二条（节选）　市和区(市)县人民政府应当减收或者免收职业院校基础设施建设、城市建设配套费。
义务履行逐份记录核对
-/
def check_76cf1a8fa0d1_12 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, "减收或者免收职业院校基础设施建设、城市建设配套费"⟩
theorem rule_76cf1a8fa0d1_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_76cf1a8fa0d1_12 s allSeen xs = positive check_76cf1a8fa0d1_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76cf1a8fa0d1_12 x) ∧
    (review check_76cf1a8fa0d1_12 s allSeen xs = negative check_76cf1a8fa0d1_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76cf1a8fa0d1_12 xs = .no) :=
  ⟨positive_iff check_76cf1a8fa0d1_12 s allSeen xs, negative_iff check_76cf1a8fa0d1_12 s allSeen xs⟩
example : tests check_76cf1a8fa0d1_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十三条（节选）　市和区(市)县人民政府应当支持、指导职业院校建立校内外实习、实训基地。
义务履行逐份记录核对
-/
def check_76cf1a8fa0d1_13 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, "支持、指导职业院校建立校内外实习、实训基地"⟩
theorem rule_76cf1a8fa0d1_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_76cf1a8fa0d1_13 s allSeen xs = positive check_76cf1a8fa0d1_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76cf1a8fa0d1_13 x) ∧
    (review check_76cf1a8fa0d1_13 s allSeen xs = negative check_76cf1a8fa0d1_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76cf1a8fa0d1_13 xs = .no) :=
  ⟨positive_iff check_76cf1a8fa0d1_13 s allSeen xs, negative_iff check_76cf1a8fa0d1_13 s allSeen xs⟩
example : tests check_76cf1a8fa0d1_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第十八条（节选）　市和区(市)县发改、经信、财政、商务、旅游、国资、农委、审计等行政部门及群团组织应当在各自职责范围内做好职业教育相关工作，推动职业教育事业发展。
义务履行逐份记录核对
-/
def check_76cf1a8fa0d1_18 : Rule :=
  ⟨"市和区(市)县发改、经信、财政、商务、旅游、国资、农委、审计等行政部门及群团组织", .duty, "在各自职责范围内做好职业教育相关工作，推动职业教育事业发展"⟩
theorem rule_76cf1a8fa0d1_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_76cf1a8fa0d1_18 s allSeen xs = positive check_76cf1a8fa0d1_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76cf1a8fa0d1_18 x) ∧
    (review check_76cf1a8fa0d1_18 s allSeen xs = negative check_76cf1a8fa0d1_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76cf1a8fa0d1_18 xs = .no) :=
  ⟨positive_iff check_76cf1a8fa0d1_18 s allSeen xs, negative_iff check_76cf1a8fa0d1_18 s allSeen xs⟩
example : tests check_76cf1a8fa0d1_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十八条（节选）　企业、事业单位应当配备与生产、科研、经营管理相适应的计量检测设施，方能从事生产、科研、经营活动。
义务履行逐份记录核对
-/
def check_0cf9e7f12707_18 : Rule :=
  ⟨"企业、事业单位", .duty, "配备与生产、科研、经营管理相适应的计量检测设施，方能从事生产、科研、经营活动"⟩
theorem rule_0cf9e7f12707_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_0cf9e7f12707_18 s allSeen xs = positive check_0cf9e7f12707_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0cf9e7f12707_18 x) ∧
    (review check_0cf9e7f12707_18 s allSeen xs = negative check_0cf9e7f12707_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0cf9e7f12707_18 xs = .no) :=
  ⟨positive_iff check_0cf9e7f12707_18 s allSeen xs, negative_iff check_0cf9e7f12707_18 s allSeen xs⟩
example : tests check_0cf9e7f12707_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十八条（节选）　市人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_f71d83d87f9e_38 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_f71d83d87f9e_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_f71d83d87f9e_38 s allSeen xs = positive check_f71d83d87f9e_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f71d83d87f9e_38 x) ∧
    (review check_f71d83d87f9e_38 s allSeen xs = negative check_f71d83d87f9e_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f71d83d87f9e_38 xs = .no) :=
  ⟨positive_iff check_f71d83d87f9e_38 s allSeen xs, negative_iff check_f71d83d87f9e_38 s allSeen xs⟩
example : tests check_f71d83d87f9e_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三十四条（节选）　灌区内公共污水管网未覆盖的工矿企业、工业园区、居住小区、旅游宾馆、餐饮企业应当自行建设配套的污水处理设施，或者自建污水管网接驳公共污水管网，确保其排放的污水符合污染物排放标准和所在水功能区划和水环境功能区划的水质要求。
义务履行逐份记录核对
-/
def check_54ccddac04ca_34 : Rule :=
  ⟨"灌区内公共污水管网未覆盖的工矿企业、工业园区、居住小区、旅游宾馆、餐饮企业", .duty, "自行建设配套的污水处理设施，或者自建污水管网接驳公共污水管网，确保其排放的污水符合污染物排放标准和所在水功能区划和水环境功能区划的水质要求"⟩
theorem rule_54ccddac04ca_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_54ccddac04ca_34 s allSeen xs = positive check_54ccddac04ca_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_54ccddac04ca_34 x) ∧
    (review check_54ccddac04ca_34 s allSeen xs = negative check_54ccddac04ca_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_54ccddac04ca_34 xs = .no) :=
  ⟨positive_iff check_54ccddac04ca_34 s allSeen xs, negative_iff check_54ccddac04ca_34 s allSeen xs⟩
example : tests check_54ccddac04ca_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第九条（节选）　食用农产品生产者应当按照国家、行业和地方标准及农产品生产技术规范组织生产食用农产品。
义务履行逐份记录核对
-/
def check_1c42001855f0_9 : Rule :=
  ⟨"食用农产品生产者", .duty, "按照国家、行业和地方标准及农产品生产技术规范组织生产食用农产品"⟩
theorem rule_1c42001855f0_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c42001855f0_9 s allSeen xs = positive check_1c42001855f0_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c42001855f0_9 x) ∧
    (review check_1c42001855f0_9 s allSeen xs = negative check_1c42001855f0_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c42001855f0_9 xs = .no) :=
  ⟨positive_iff check_1c42001855f0_9 s allSeen xs, negative_iff check_1c42001855f0_9 s allSeen xs⟩
example : tests check_1c42001855f0_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十五条（节选）　饮用水水源一级保护区所在地区（市）县人民政府应当在饮用水水源一级保护区设置隔离设施，实行封闭式管理。
义务履行逐份记录核对
-/
def check_316db6803b46_15 : Rule :=
  ⟨"饮用水水源一级保护区所在地区（市）县人民政府", .duty, "在饮用水水源一级保护区设置隔离设施，实行封闭式管理"⟩
theorem rule_316db6803b46_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_316db6803b46_15 s allSeen xs = positive check_316db6803b46_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_316db6803b46_15 x) ∧
    (review check_316db6803b46_15 s allSeen xs = negative check_316db6803b46_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_316db6803b46_15 xs = .no) :=
  ⟨positive_iff check_316db6803b46_15 s allSeen xs, negative_iff check_316db6803b46_15 s allSeen xs⟩
example : tests check_316db6803b46_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
