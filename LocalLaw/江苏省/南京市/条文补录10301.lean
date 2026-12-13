import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第八条（节选）　中小学、幼儿园应当在地质安全、交通便利、公共设施完善的地段选址，不得毗邻影响学生学习和身心健康，或者危及学生安全的场所。
义务和禁令分句分别核对
-/
def check_2b08650ee011_8 : Rule :=
  ⟨⟨"中小学、幼儿园", .duty, "在地质安全、交通便利、公共设施完善的地段选址"⟩, ⟨"", .ban, "毗邻影响学生学习和身心健康，或者危及学生安全的场所"⟩⟩
theorem rule_2b08650ee011_8 (a b : Evidence) :
    verified check_2b08650ee011_8.first a (review check_2b08650ee011_8 a b).1 ∧
    verified check_2b08650ee011_8.second b (review check_2b08650ee011_8 a b).2 :=
  verified_pair check_2b08650ee011_8 a b
example : tests check_2b08650ee011_8 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十二条（节选）　风景区管理机构应当采取措施，加强对珍稀、濒危动植物资源的保护和管理，经批准可以在风景区内划定保护区域。
义务和选项分句分别核对
-/
def check_df2e58e35d50_12 : Rule :=
  ⟨⟨"风景区管理机构", .duty, "采取措施，加强对珍稀、濒危动植物资源的保护和管理"⟩, ⟨"经批准", .option, "在风景区内划定保护区域"⟩⟩
theorem rule_df2e58e35d50_12 (a b : Evidence) :
    verified check_df2e58e35d50_12.first a (review check_df2e58e35d50_12 a b).1 ∧
    verified check_df2e58e35d50_12.second b (review check_df2e58e35d50_12 a b).2 :=
  verified_pair check_df2e58e35d50_12 a b
example : tests check_df2e58e35d50_12 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十八条（节选）　市人民政府对于必须进行的计划和预算调整，应当编制调整方案，提交常务委员会审查和批准。
义务和义务分句分别核对
-/
def check_553514854e2c_18 : Rule :=
  ⟨⟨"市人民政府对于", .duty, "进行的计划和预算调整"⟩, ⟨"", .duty, "编制调整方案，提交常务委员会审查和批准"⟩⟩
theorem rule_553514854e2c_18 (a b : Evidence) :
    verified check_553514854e2c_18.first a (review check_553514854e2c_18 a b).1 ∧
    verified check_553514854e2c_18.second b (review check_553514854e2c_18 a b).2 :=
  verified_pair check_553514854e2c_18 a b
example : tests check_553514854e2c_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第三十二条（节选）　秦淮区人民政府、风景名胜区管理机构应当采取措施支持特色街区产业发展，举办各类有利于特色街区发展的活动；风景名胜区管理机构应当积极对外宣传、推介特色街区，提升国际、国内知名度。
义务和义务分句分别核对
-/
def check_76c6519fcf02_32 : Rule :=
  ⟨⟨"秦淮区人民政府、风景名胜区管理机构", .duty, "采取措施支持特色街区产业发展，举办各类有利于特色街区发展的活动"⟩, ⟨"风景名胜区管理机构", .duty, "积极对外宣传、推介特色街区，提升国际、国内知名度"⟩⟩
theorem rule_76c6519fcf02_32 (a b : Evidence) :
    verified check_76c6519fcf02_32.first a (review check_76c6519fcf02_32 a b).1 ∧
    verified check_76c6519fcf02_32.second b (review check_76c6519fcf02_32 a b).2 :=
  verified_pair check_76c6519fcf02_32 a b
example : tests check_76c6519fcf02_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十一条（节选）　一方持身份证、户口本和结婚证等证明夫妻关系的有效证件，可以依法向有关登记机构、部门申请查询配偶的不动产、车辆等财产状况，有关单位应当受理，并且依法提供相关信息。
选项和义务分句分别核对
-/
def check_b4f23f7b5c93_41 : Rule :=
  ⟨⟨"一方持身份证、户口本和结婚证等证明夫妻关系的有效证件，", .option, "依法向有关登记机构、部门申请查询配偶的不动产、车辆等财产状况"⟩, ⟨"有关单位", .duty, "受理，并且依法提供相关信息"⟩⟩
theorem rule_b4f23f7b5c93_41 (a b : Evidence) :
    verified check_b4f23f7b5c93_41.first a (review check_b4f23f7b5c93_41 a b).1 ∧
    verified check_b4f23f7b5c93_41.second b (review check_b4f23f7b5c93_41 a b).2 :=
  verified_pair check_b4f23f7b5c93_41 a b
example : tests check_b4f23f7b5c93_41 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十四条（节选）　在夫妻分居、离婚冷静期、离婚诉讼期间，任何人不得限制妇女的人身自由，不得侵害妇女的人身权益和其他合法权益。
禁令和禁令分句分别核对
-/
def check_b4f23f7b5c93_44 : Rule :=
  ⟨⟨"在夫妻分居、离婚冷静期、离婚诉讼期间，任何人", .ban, "限制妇女的人身自由"⟩, ⟨"", .ban, "侵害妇女的人身权益和其他合法权益"⟩⟩
theorem rule_b4f23f7b5c93_44 (a b : Evidence) :
    verified check_b4f23f7b5c93_44.first a (review check_b4f23f7b5c93_44 a b).1 ∧
    verified check_b4f23f7b5c93_44.second b (review check_b4f23f7b5c93_44 a b).2 :=
  verified_pair check_b4f23f7b5c93_44 a b
example : tests check_b4f23f7b5c93_44 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第五十条（节选）　二层以上农村房屋应当选用规划行政主管部门免费推广的设计方案，或者委托具有资质的设计单位、个人进行设计；其他农村房屋可以参照执行。
义务和选项分句分别核对
-/
def check_6d2f56e34b06_50 : Rule :=
  ⟨⟨"二层以上农村房屋", .duty, "选用规划行政主管部门免费推广的设计方案，或者委托具有资质的设计单位、个人进行设计"⟩, ⟨"其他农村房屋", .option, "参照执行"⟩⟩
theorem rule_6d2f56e34b06_50 (a b : Evidence) :
    verified check_6d2f56e34b06_50.first a (review check_6d2f56e34b06_50 a b).1 ∧
    verified check_6d2f56e34b06_50.second b (review check_6d2f56e34b06_50 a b).2 :=
  verified_pair check_6d2f56e34b06_50 a b
example : tests check_6d2f56e34b06_50 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十七条（节选）　社会信用主体在重点关注期内未再发生失信行为的，有效期届满后应当退出重点关注名单；发生失信行为的，应当转为失信主体。
义务和义务分句分别核对
-/
def check_515e0fb155dc_37 : Rule :=
  ⟨⟨"社会信用主体在重点关注期内未再发生失信行为的，有效期届满后", .duty, "退出重点关注名单"⟩, ⟨"发生失信行为的，", .duty, "转为失信主体"⟩⟩
theorem rule_515e0fb155dc_37 (a b : Evidence) :
    verified check_515e0fb155dc_37.first a (review check_515e0fb155dc_37 a b).1 ∧
    verified check_515e0fb155dc_37.second b (review check_515e0fb155dc_37 a b).2 :=
  verified_pair check_515e0fb155dc_37 a b
example : tests check_515e0fb155dc_37 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
