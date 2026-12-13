import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十条（节选）　人民法院应当依法、及时审理行政诉讼案件，保护投资者和企业的合法权益，监督行政机关依法行使行政职权。
义务履行逐份记录核对
-/
def check_f9422a839238_50 : Rule :=
  ⟨"人民法院", .duty, "依法、及时审理行政诉讼案件，保护投资者和企业的合法权益，监督行政机关依法行使行政职权"⟩
theorem rule_f9422a839238_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9422a839238_50 s allSeen xs = positive check_f9422a839238_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9422a839238_50 x) ∧
    (review check_f9422a839238_50 s allSeen xs = negative check_f9422a839238_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9422a839238_50 xs = .no) :=
  ⟨positive_iff check_f9422a839238_50 s allSeen xs, negative_iff check_f9422a839238_50 s allSeen xs⟩
example : tests check_f9422a839238_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第三十一条（节选）　幼儿园、中小学校应当将低碳知识融入到相关课程中，培育儿童及青少年的低碳生态理念和环境保护观念。
义务履行逐份记录核对
-/
def check_ee196aaff2f9_31 : Rule :=
  ⟨"幼儿园、中小学校", .duty, "将低碳知识融入到相关课程中，培育儿童及青少年的低碳生态理念和环境保护观念"⟩
theorem rule_ee196aaff2f9_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee196aaff2f9_31 s allSeen xs = positive check_ee196aaff2f9_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee196aaff2f9_31 x) ∧
    (review check_ee196aaff2f9_31 s allSeen xs = negative check_ee196aaff2f9_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee196aaff2f9_31 xs = .no) :=
  ⟨positive_iff check_ee196aaff2f9_31 s allSeen xs, negative_iff check_ee196aaff2f9_31 s allSeen xs⟩
example : tests check_ee196aaff2f9_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第二十六条（节选）　进贤县人民政府和沿湖乡、镇人民政府应当因地制宜加快建设生活污水和生活垃圾集中处理设施，帮助沿湖村民妥善处理生活污水和生活垃圾。
义务履行逐份记录核对
-/
def check_ec0337586ab5_26 : Rule :=
  ⟨"进贤县人民政府和沿湖乡、镇人民政府", .duty, "因地制宜加快建设生活污水和生活垃圾集中处理设施，帮助沿湖村民妥善处理生活污水和生活垃圾"⟩
theorem rule_ec0337586ab5_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_ec0337586ab5_26 s allSeen xs = positive check_ec0337586ab5_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ec0337586ab5_26 x) ∧
    (review check_ec0337586ab5_26 s allSeen xs = negative check_ec0337586ab5_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ec0337586ab5_26 xs = .no) :=
  ⟨positive_iff check_ec0337586ab5_26 s allSeen xs, negative_iff check_ec0337586ab5_26 s allSeen xs⟩
example : tests check_ec0337586ab5_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第四十四条（节选）　城市供水和节约用水主管部门应当按照施工进度考核其用水量。
义务履行逐份记录核对
-/
def check_76fc65901529_44 : Rule :=
  ⟨"城市供水和节约用水主管部门", .duty, "按照施工进度考核其用水量"⟩
theorem rule_76fc65901529_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_76fc65901529_44 s allSeen xs = positive check_76fc65901529_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76fc65901529_44 x) ∧
    (review check_76fc65901529_44 s allSeen xs = negative check_76fc65901529_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76fc65901529_44 xs = .no) :=
  ⟨positive_iff check_76fc65901529_44 s allSeen xs, negative_iff check_76fc65901529_44 s allSeen xs⟩
example : tests check_76fc65901529_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第八条（节选）　任何单位和个人有权对侵占、损毁、破坏、偷盗地下管线等行为进行劝阻，并向城市管理主管部门或者其他相关部门投诉、举报。
权利行使逐份记录核对
-/
def check_34d68d0bc6cb_8 : Rule :=
  ⟨"任何单位和个人", .right, "对侵占、损毁、破坏、偷盗地下管线等行为进行劝阻，并向城市管理主管部门或者其他相关部门投诉、举报"⟩
theorem rule_34d68d0bc6cb_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_34d68d0bc6cb_8 s allSeen xs = positive check_34d68d0bc6cb_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34d68d0bc6cb_8 x) ∧
    (review check_34d68d0bc6cb_8 s allSeen xs = negative check_34d68d0bc6cb_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34d68d0bc6cb_8 xs = .no) :=
  ⟨positive_iff check_34d68d0bc6cb_8 s allSeen xs, negative_iff check_34d68d0bc6cb_8 s allSeen xs⟩
example : tests check_34d68d0bc6cb_8 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第三十条（节选）　市人民政府可以根据本条例制定具体办法。
可选行为逐份记录核对
-/
def check_5a1376be7a81_30 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定具体办法"⟩
theorem rule_5a1376be7a81_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_5a1376be7a81_30 s allSeen xs = positive check_5a1376be7a81_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5a1376be7a81_30 x) ∧
    (review check_5a1376be7a81_30 s allSeen xs = negative check_5a1376be7a81_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5a1376be7a81_30 xs = .no) :=
  ⟨positive_iff check_5a1376be7a81_30 s allSeen xs, negative_iff check_5a1376be7a81_30 s allSeen xs⟩
example : tests check_5a1376be7a81_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第六条（节选）　公民、法人和其他组织应当支持、协助国家安全机关做好涉及国家安全事项建设项目的管理工作。
义务履行逐份记录核对
-/
def check_34ea27415a29_6 : Rule :=
  ⟨"公民、法人和其他组织", .duty, "支持、协助国家安全机关做好涉及国家安全事项建设项目的管理工作"⟩
theorem rule_34ea27415a29_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_34ea27415a29_6 s allSeen xs = positive check_34ea27415a29_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34ea27415a29_6 x) ∧
    (review check_34ea27415a29_6 s allSeen xs = negative check_34ea27415a29_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34ea27415a29_6 xs = .no) :=
  ⟨positive_iff check_34ea27415a29_6 s allSeen xs, negative_iff check_34ea27415a29_6 s allSeen xs⟩
example : tests check_34ea27415a29_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十条（节选）　符合执业资格、条件的组织和个人，可以在高新区依法设立金融、保险、法律、审计、会计、技术交易、信息咨询、产权交易、人才交流等服务机构。
可选行为逐份记录核对
-/
def check_047e107cf487_20 : Rule :=
  ⟨"符合执业资格、条件的组织和个人", .permission, "在高新区依法设立金融、保险、法律、审计、会计、技术交易、信息咨询、产权交易、人才交流等服务机构"⟩
theorem rule_047e107cf487_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_047e107cf487_20 s allSeen xs = positive check_047e107cf487_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_047e107cf487_20 x) ∧
    (review check_047e107cf487_20 s allSeen xs = negative check_047e107cf487_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_047e107cf487_20 xs = .no) :=
  ⟨positive_iff check_047e107cf487_20 s allSeen xs, negative_iff check_047e107cf487_20 s allSeen xs⟩
example : tests check_047e107cf487_20 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
