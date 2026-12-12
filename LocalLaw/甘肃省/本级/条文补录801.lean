import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障部门负责本行政区域内继续教育的综合管理、组织实施、指导协调和监督工作。
直接负责事项
-/
def check_01d800fe30f9_6 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障部门", "本行政区域内继续教育的综合管理、组织实施、指导协调和监督工作"⟩
theorem rule_01d800fe30f9_6 (x : Record) :
    assess check_01d800fe30f9_6 x = .missing ↔
      x.inScope check_01d800fe30f9_6.office check_01d800fe30f9_6.matter = .yes ∧
      allocation check_01d800fe30f9_6 x = .yes ∧ x.performed check_01d800fe30f9_6.office check_01d800fe30f9_6.matter = .no :=
  missing_iff _ _
example : tests check_01d800fe30f9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责，做好专利的相关工作。
职责分工事项
-/
def check_a8fc664d59d5_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好专利的相关工作"⟩
theorem rule_a8fc664d59d5_5 (x : Record) :
    assess check_a8fc664d59d5_5 x = .missing ↔
      x.inScope check_a8fc664d59d5_5.office check_a8fc664d59d5_5.matter = .yes ∧
      allocation check_a8fc664d59d5_5 x = .yes ∧ x.performed check_a8fc664d59d5_5.office check_a8fc664d59d5_5.matter = .no :=
  missing_iff _ _
example : tests check_a8fc664d59d5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五条（节选）　县级以上人民政府中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_67c369af68a3_5 : Rule := ⟨.direct, "县级以上人民政府中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_67c369af68a3_5 (x : Record) :
    assess check_67c369af68a3_5 x = .missing ↔
      x.inScope check_67c369af68a3_5.office check_67c369af68a3_5.matter = .yes ∧
      allocation check_67c369af68a3_5 x = .yes ∧ x.performed check_67c369af68a3_5.office check_67c369af68a3_5.matter = .no :=
  missing_iff _ _
example : tests check_67c369af68a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四条（节选）　县级以上人民政府公安、司法行政、自然资源、生态环境、住建（城市管理）、交通运输、文化旅游、卫生健康、应急管理、市场监管等部门根据各自职责，做好相关的学校安全工作。
职责分工事项
-/
def check_a5c6ea98f137_4 : Rule := ⟨.allocated, "县级以上人民政府公安、司法行政、自然资源、生态环境、住建（城市管理）、交通运输、文化旅游、卫生健康、应急管理、市场监管等部门", "做好相关的学校安全工作"⟩
theorem rule_a5c6ea98f137_4 (x : Record) :
    assess check_a5c6ea98f137_4 x = .missing ↔
      x.inScope check_a5c6ea98f137_4.office check_a5c6ea98f137_4.matter = .yes ∧
      allocation check_a5c6ea98f137_4 x = .yes ∧ x.performed check_a5c6ea98f137_4.office check_a5c6ea98f137_4.matter = .no :=
  missing_iff _ _
example : tests check_a5c6ea98f137_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查；
直接负责事项
-/
def check_27fb002d2d23_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_27fb002d2d23_5 (x : Record) :
    assess check_27fb002d2d23_5 x = .missing ↔
      x.inScope check_27fb002d2d23_5.office check_27fb002d2d23_5.matter = .yes ∧
      allocation check_27fb002d2d23_5 x = .yes ∧ x.performed check_27fb002d2d23_5.office check_27fb002d2d23_5.matter = .no :=
  missing_iff _ _
example : tests check_27fb002d2d23_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十九条（节选）　代表资格审查委员会负责对补选的本届乡镇人民代表大会代表和当选的下一届乡镇人民代表大会代表的代表资格进行审查。
直接负责事项
-/
def check_1c91a4cc3275_49 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届乡镇人民代表大会代表和当选的下一届乡镇人民代表大会代表的代表资格进行审查"⟩
theorem rule_1c91a4cc3275_49 (x : Record) :
    assess check_1c91a4cc3275_49 x = .missing ↔
      x.inScope check_1c91a4cc3275_49.office check_1c91a4cc3275_49.matter = .yes ∧
      allocation check_1c91a4cc3275_49 x = .yes ∧ x.performed check_1c91a4cc3275_49.office check_1c91a4cc3275_49.matter = .no :=
  missing_iff _ _
example : tests check_1c91a4cc3275_49 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内负责产品质量的监督工作。
职责分工事项
-/
def check_23e5babcda3f_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责产品质量的监督工作"⟩
theorem rule_23e5babcda3f_4 (x : Record) :
    assess check_23e5babcda3f_4 x = .missing ↔
      x.inScope check_23e5babcda3f_4.office check_23e5babcda3f_4.matter = .yes ∧
      allocation check_23e5babcda3f_4 x = .yes ∧ x.performed check_23e5babcda3f_4.office check_23e5babcda3f_4.matter = .no :=
  missing_iff _ _
example : tests check_23e5babcda3f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第五条（节选）　县级以上人民政府公安、自然资源、生态环境、住建、市场监管、应急等有关部门在各自职责范围内负责电力供应与使用监督管理工作。
职责分工事项
-/
def check_ceb74e470c72_5 : Rule := ⟨.allocated, "县级以上人民政府公安、自然资源、生态环境、住建、市场监管、应急等有关部门", "负责电力供应与使用监督管理工作"⟩
theorem rule_ceb74e470c72_5 (x : Record) :
    assess check_ceb74e470c72_5 x = .missing ↔
      x.inScope check_ceb74e470c72_5.office check_ceb74e470c72_5.matter = .yes ∧
      allocation check_ceb74e470c72_5 x = .yes ∧ x.performed check_ceb74e470c72_5.office check_ceb74e470c72_5.matter = .no :=
  missing_iff _ _
example : tests check_ceb74e470c72_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第五条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_096982c4a34c_5 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_096982c4a34c_5 (x : Record) :
    assess check_096982c4a34c_5 x = .missing ↔
      x.inScope check_096982c4a34c_5.office check_096982c4a34c_5.matter = .yes ∧
      allocation check_096982c4a34c_5 x = .yes ∧ x.performed check_096982c4a34c_5.office check_096982c4a34c_5.matter = .no :=
  missing_iff _ _
example : tests check_096982c4a34c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第五条（节选）　县级以上人民政府公安机关负责本行政区域内警务辅助人员管理工作。
直接负责事项
-/
def check_0038ef84349d_5 : Rule := ⟨.direct, "县级以上人民政府公安机关", "本行政区域内警务辅助人员管理工作"⟩
theorem rule_0038ef84349d_5 (x : Record) :
    assess check_0038ef84349d_5 x = .missing ↔
      x.inScope check_0038ef84349d_5.office check_0038ef84349d_5.matter = .yes ∧
      allocation check_0038ef84349d_5 x = .yes ∧ x.performed check_0038ef84349d_5.office check_0038ef84349d_5.matter = .no :=
  missing_iff _ _
example : tests check_0038ef84349d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第五条（节选）　县级以上人民政府卫生健康部门负责统筹推进医养结合和老年人健康服务工作；
直接负责事项
-/
def check_cc23b9ca1c1b_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康部门", "统筹推进医养结合和老年人健康服务工作"⟩
theorem rule_cc23b9ca1c1b_5 (x : Record) :
    assess check_cc23b9ca1c1b_5 x = .missing ↔
      x.inScope check_cc23b9ca1c1b_5.office check_cc23b9ca1c1b_5.matter = .yes ∧
      allocation check_cc23b9ca1c1b_5 x = .yes ∧ x.performed check_cc23b9ca1c1b_5.office check_cc23b9ca1c1b_5.matter = .no :=
  missing_iff _ _
example : tests check_cc23b9ca1c1b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内的农业机械管理工作。
直接负责事项
-/
def check_34baffc9cf3a_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内的农业机械管理工作"⟩
theorem rule_34baffc9cf3a_5 (x : Record) :
    assess check_34baffc9cf3a_5 x = .missing ↔
      x.inScope check_34baffc9cf3a_5.office check_34baffc9cf3a_5.matter = .yes ∧
      allocation check_34baffc9cf3a_5 x = .yes ∧ x.performed check_34baffc9cf3a_5.office check_34baffc9cf3a_5.matter = .no :=
  missing_iff _ _
example : tests check_34baffc9cf3a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门和市（州）、县（市、区）人民政府环境卫生主管部门负责农村生活垃圾清扫、收集、运输和处置的监督管理工作。
直接负责事项
-/
def check_fb350007d8fa_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门和市（州）、县（市、区）人民政府环境卫生主管部门", "农村生活垃圾清扫、收集、运输和处置的监督管理工作"⟩
theorem rule_fb350007d8fa_5 (x : Record) :
    assess check_fb350007d8fa_5 x = .missing ↔
      x.inScope check_fb350007d8fa_5.office check_fb350007d8fa_5.matter = .yes ∧
      allocation check_fb350007d8fa_5 x = .yes ∧ x.performed check_fb350007d8fa_5.office check_fb350007d8fa_5.matter = .no :=
  missing_iff _ _
example : tests check_fb350007d8fa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第七条（节选）　县级以上人民政府其他有关部门在各自职责范围内做好有关工作。
职责分工事项
-/
def check_2af2d57af4c8_7 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好有关工作"⟩
theorem rule_2af2d57af4c8_7 (x : Record) :
    assess check_2af2d57af4c8_7 x = .missing ↔
      x.inScope check_2af2d57af4c8_7.office check_2af2d57af4c8_7.matter = .yes ∧
      allocation check_2af2d57af4c8_7 x = .yes ∧ x.performed check_2af2d57af4c8_7.office check_2af2d57af4c8_7.matter = .no :=
  missing_iff _ _
example : tests check_2af2d57af4c8_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内农村饮用水供水的监督管理。
直接负责事项
-/
def check_8a8a1fd97796_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内农村饮用水供水的监督管理"⟩
theorem rule_8a8a1fd97796_5 (x : Record) :
    assess check_8a8a1fd97796_5 x = .missing ↔
      x.inScope check_8a8a1fd97796_5.office check_8a8a1fd97796_5.matter = .yes ∧
      allocation check_8a8a1fd97796_5 x = .yes ∧ x.performed check_8a8a1fd97796_5.office check_8a8a1fd97796_5.matter = .no :=
  missing_iff _ _
example : tests check_8a8a1fd97796_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第六条（节选）　县级人民政府水行政主管部门负责农村饮用水集中供水工程的规划、建设和管理等工作。
直接负责事项
-/
def check_8a8a1fd97796_6 : Rule := ⟨.direct, "县级人民政府水行政主管部门", "农村饮用水集中供水工程的规划、建设和管理等工作"⟩
theorem rule_8a8a1fd97796_6 (x : Record) :
    assess check_8a8a1fd97796_6 x = .missing ↔
      x.inScope check_8a8a1fd97796_6.office check_8a8a1fd97796_6.matter = .yes ∧
      allocation check_8a8a1fd97796_6 x = .yes ∧ x.performed check_8a8a1fd97796_6.office check_8a8a1fd97796_6.matter = .no :=
  missing_iff _ _
example : tests check_8a8a1fd97796_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第六条（节选）　人社、教育、科技、发展改革、财政、乡村振兴等有关部门应当在各自职责范围内，做好农民教育培训的相关工作。
职责分工事项
-/
def check_5eb2087f7e16_6 : Rule := ⟨.allocated, "人社、教育、科技、发展改革、财政、乡村振兴等有关部门", "做好农民教育培训的相关工作"⟩
theorem rule_5eb2087f7e16_6 (x : Record) :
    assess check_5eb2087f7e16_6 x = .missing ↔
      x.inScope check_5eb2087f7e16_6.office check_5eb2087f7e16_6.matter = .yes ∧
      allocation check_5eb2087f7e16_6 x = .yes ∧ x.performed check_5eb2087f7e16_6.office check_5eb2087f7e16_6.matter = .no :=
  missing_iff _ _
example : tests check_5eb2087f7e16_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十一条（节选）　县级以上人民政府农业农村主管部门负责农业先进适用技术、农业职业技能培训政策的制定和组织实施；
直接负责事项
-/
def check_5eb2087f7e16_11 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "农业先进适用技术、农业职业技能培训政策的制定和组织实施"⟩
theorem rule_5eb2087f7e16_11 (x : Record) :
    assess check_5eb2087f7e16_11 x = .missing ↔
      x.inScope check_5eb2087f7e16_11.office check_5eb2087f7e16_11.matter = .yes ∧
      allocation check_5eb2087f7e16_11 x = .yes ∧ x.performed check_5eb2087f7e16_11.office check_5eb2087f7e16_11.matter = .no :=
  missing_iff _ _
example : tests check_5eb2087f7e16_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十三条（节选）　县级以上人民政府教育行政部门负责农村初、高中毕业生通过接受中高等职业教育实现带技能转移就业政策的制定和组织实施。
直接负责事项
-/
def check_5eb2087f7e16_13 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "农村初、高中毕业生通过接受中高等职业教育实现带技能转移就业政策的制定和组织实施"⟩
theorem rule_5eb2087f7e16_13 (x : Record) :
    assess check_5eb2087f7e16_13 x = .missing ↔
      x.inScope check_5eb2087f7e16_13.office check_5eb2087f7e16_13.matter = .yes ∧
      allocation check_5eb2087f7e16_13 x = .yes ∧ x.performed check_5eb2087f7e16_13.office check_5eb2087f7e16_13.matter = .no :=
  missing_iff _ _
example : tests check_5eb2087f7e16_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十四条（节选）　县级以上人民政府科技行政部门负责农业科技成果推广示范中农民教育培训计划的制定和组织实施。
直接负责事项
-/
def check_5eb2087f7e16_14 : Rule := ⟨.direct, "县级以上人民政府科技行政部门", "农业科技成果推广示范中农民教育培训计划的制定和组织实施"⟩
theorem rule_5eb2087f7e16_14 (x : Record) :
    assess check_5eb2087f7e16_14 x = .missing ↔
      x.inScope check_5eb2087f7e16_14.office check_5eb2087f7e16_14.matter = .yes ∧
      allocation check_5eb2087f7e16_14 x = .yes ∧ x.performed check_5eb2087f7e16_14.office check_5eb2087f7e16_14.matter = .no :=
  missing_iff _ _
example : tests check_5eb2087f7e16_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第五条（节选）　县级以上人民政府相关部门在各自职责范围内做好有关厂务公开工作。
职责分工事项
-/
def check_f0ab8200a442_5 : Rule := ⟨.allocated, "县级以上人民政府相关部门", "做好有关厂务公开工作"⟩
theorem rule_f0ab8200a442_5 (x : Record) :
    assess check_f0ab8200a442_5 x = .missing ↔
      x.inScope check_f0ab8200a442_5.office check_f0ab8200a442_5.matter = .yes ∧
      allocation check_f0ab8200a442_5 x = .yes ∧ x.performed check_f0ab8200a442_5.office check_f0ab8200a442_5.matter = .no :=
  missing_iff _ _
example : tests check_f0ab8200a442_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责做好反餐饮浪费相关工作。
职责分工事项
-/
def check_6576b4bf35c6_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好反餐饮浪费相关工作"⟩
theorem rule_6576b4bf35c6_5 (x : Record) :
    assess check_6576b4bf35c6_5 x = .missing ↔
      x.inScope check_6576b4bf35c6_5.office check_6576b4bf35c6_5.matter = .yes ∧
      allocation check_6576b4bf35c6_5 x = .yes ∧ x.performed check_6576b4bf35c6_5.office check_6576b4bf35c6_5.matter = .no :=
  missing_iff _ _
example : tests check_6576b4bf35c6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第四条（节选）　县级以上人民政府住房和城乡建设主管部门负责对房屋建筑及市政工程施工噪声污染防治实施监督管理。
直接负责事项
-/
def check_cf53ef22d39b_4 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "对房屋建筑及市政工程施工噪声污染防治实施监督管理"⟩
theorem rule_cf53ef22d39b_4 (x : Record) :
    assess check_cf53ef22d39b_4 x = .missing ↔
      x.inScope check_cf53ef22d39b_4.office check_cf53ef22d39b_4.matter = .yes ∧
      allocation check_cf53ef22d39b_4 x = .yes ∧ x.performed check_cf53ef22d39b_4.office check_cf53ef22d39b_4.matter = .no :=
  missing_iff _ _
example : tests check_cf53ef22d39b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第六条（节选）　省语言文字工作部门负责核发普通话水平等级证书和汉字应用水平等级证书。
直接负责事项
-/
def check_539e7d7ce588_6 : Rule := ⟨.direct, "省语言文字工作部门", "核发普通话水平等级证书和汉字应用水平等级证书"⟩
theorem rule_539e7d7ce588_6 (x : Record) :
    assess check_539e7d7ce588_6 x = .missing ↔
      x.inScope check_539e7d7ce588_6.office check_539e7d7ce588_6.matter = .yes ∧
      allocation check_539e7d7ce588_6 x = .yes ∧ x.performed check_539e7d7ce588_6.office check_539e7d7ce588_6.matter = .no :=
  missing_iff _ _
example : tests check_539e7d7ce588_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第二十三条（节选）　省人民政府司法行政部门负责由政府各部门承担的立法规划、立法计划的组织、协调、督促和落实工作。
直接负责事项
-/
def check_32091514bb1a_23 : Rule := ⟨.direct, "省人民政府司法行政部门", "由政府各部门承担的立法规划、立法计划的组织、协调、督促和落实工作"⟩
theorem rule_32091514bb1a_23 (x : Record) :
    assess check_32091514bb1a_23 x = .missing ↔
      x.inScope check_32091514bb1a_23.office check_32091514bb1a_23.matter = .yes ∧
      allocation check_32091514bb1a_23 x = .yes ∧ x.performed check_32091514bb1a_23.office check_32091514bb1a_23.matter = .no :=
  missing_iff _ _
example : tests check_32091514bb1a_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十六条（节选）　省人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_32091514bb1a_66 : Rule := ⟨.direct, "省人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_32091514bb1a_66 (x : Record) :
    assess check_32091514bb1a_66 x = .missing ↔
      x.inScope check_32091514bb1a_66.office check_32091514bb1a_66.matter = .yes ∧
      allocation check_32091514bb1a_66 x = .yes ∧ x.performed check_32091514bb1a_66.office check_32091514bb1a_66.matter = .no :=
  missing_iff _ _
example : tests check_32091514bb1a_66 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第五条（节选）　县级以上人民政府地震工作主管部门或者机构负责本行政区域内的地震安全性评价的监督管理工作。
直接负责事项
-/
def check_d934c067feff_5 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门或者机构", "本行政区域内的地震安全性评价的监督管理工作"⟩
theorem rule_d934c067feff_5 (x : Record) :
    assess check_d934c067feff_5 x = .missing ↔
      x.inScope check_d934c067feff_5.office check_d934c067feff_5.matter = .yes ∧
      allocation check_d934c067feff_5 x = .yes ∧ x.performed check_d934c067feff_5.office check_d934c067feff_5.matter = .no :=
  missing_iff _ _
example : tests check_d934c067feff_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第三条（节选）　县级以上人民政府房地产主管部门负责本行政区域内城市房地产的监督管理工作。
直接负责事项
-/
def check_bd49e22160c2_3 : Rule := ⟨.direct, "县级以上人民政府房地产主管部门", "本行政区域内城市房地产的监督管理工作"⟩
theorem rule_bd49e22160c2_3 (x : Record) :
    assess check_bd49e22160c2_3 x = .missing ↔
      x.inScope check_bd49e22160c2_3.office check_bd49e22160c2_3.matter = .yes ∧
      allocation check_bd49e22160c2_3 x = .yes ∧ x.performed check_bd49e22160c2_3.office check_bd49e22160c2_3.matter = .no :=
  missing_iff _ _
example : tests check_bd49e22160c2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第五条（节选）　公安、财政、卫生健康、民政、人社、教育、司法行政、退役军人、住建、应急管理等部门应当按照各自职责，做好见义勇为人员的奖励和保障工作。
职责分工事项
-/
def check_17d1838a5481_5 : Rule := ⟨.allocated, "公安、财政、卫生健康、民政、人社、教育、司法行政、退役军人、住建、应急管理等部门", "做好见义勇为人员的奖励和保障工作"⟩
theorem rule_17d1838a5481_5 (x : Record) :
    assess check_17d1838a5481_5 x = .missing ↔
      x.inScope check_17d1838a5481_5.office check_17d1838a5481_5.matter = .yes ∧
      allocation check_17d1838a5481_5 x = .yes ∧ x.performed check_17d1838a5481_5.office check_17d1838a5481_5.matter = .no :=
  missing_iff _ _
example : tests check_17d1838a5481_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四条（节选）　县级以上人民政府发展改革、财政、人社、生态环境、住建、交通运输、水利、农业农村、林草、统计等有关主管部门按照各自职责，做好土地管理相关工作。
职责分工事项
-/
def check_b31370d62281_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、人社、生态环境、住建、交通运输、水利、农业农村、林草、统计等有关主管部门", "做好土地管理相关工作"⟩
theorem rule_b31370d62281_4 (x : Record) :
    assess check_b31370d62281_4 x = .missing ↔
      x.inScope check_b31370d62281_4.office check_b31370d62281_4.matter = .yes ∧
      allocation check_b31370d62281_4 x = .yes ∧ x.performed check_b31370d62281_4.office check_b31370d62281_4.matter = .no :=
  missing_iff _ _
example : tests check_b31370d62281_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第五十五条（节选）　县级以上人民政府发展和改革、公安、交通运输、文化和旅游、自然资源、生态环境、住房和城乡建设、水利等部门按照各自职责，做好与森林公园相关的监督管理工作。
职责分工事项
-/
def check_f705b04fed9c_55 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、公安、交通运输、文化和旅游、自然资源、生态环境、住房和城乡建设、水利等部门", "做好与森林公园相关的监督管理工作"⟩
theorem rule_f705b04fed9c_55 (x : Record) :
    assess check_f705b04fed9c_55 x = .missing ↔
      x.inScope check_f705b04fed9c_55.office check_f705b04fed9c_55.matter = .yes ∧
      allocation check_f705b04fed9c_55 x = .yes ∧ x.performed check_f705b04fed9c_55.office check_f705b04fed9c_55.matter = .no :=
  missing_iff _ _
example : tests check_f705b04fed9c_55 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四条（节选）　省人民政府水行政主管部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_0c3c655e3f95_4 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_0c3c655e3f95_4 (x : Record) :
    assess check_0c3c655e3f95_4 x = .missing ↔
      x.inScope check_0c3c655e3f95_4.office check_0c3c655e3f95_4.matter = .yes ∧
      allocation check_0c3c655e3f95_4 x = .yes ∧ x.performed check_0c3c655e3f95_4.office check_0c3c655e3f95_4.matter = .no :=
  missing_iff _ _
example : tests check_0c3c655e3f95_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责湿地资源权属登记等工作。
直接负责事项
-/
def check_33c0bf768101_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "湿地资源权属登记等工作"⟩
theorem rule_33c0bf768101_4 (x : Record) :
    assess check_33c0bf768101_4 x = .missing ↔
      x.inScope check_33c0bf768101_4.office check_33c0bf768101_4.matter = .yes ∧
      allocation check_33c0bf768101_4 x = .yes ∧ x.performed check_33c0bf768101_4.office check_33c0bf768101_4.matter = .no :=
  missing_iff _ _
example : tests check_33c0bf768101_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第三条（节选）　县级以上地方各级人民政府管理矿山企业的部门根据各自的职责，对所属矿山企业安全工作进行管理。
职责分工事项
-/
def check_921601252106_3 : Rule := ⟨.allocated, "县级以上地方各级人民政府管理矿山企业的部门", "对所属矿山企业安全工作进行管理"⟩
theorem rule_921601252106_3 (x : Record) :
    assess check_921601252106_3 x = .missing ↔
      x.inScope check_921601252106_3.office check_921601252106_3.matter = .yes ∧
      allocation check_921601252106_3 x = .yes ∧ x.performed check_921601252106_3.office check_921601252106_3.matter = .no :=
  missing_iff _ _
example : tests check_921601252106_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第五条（节选）　教育、公安、自然资源、生态环境、交通运输、水行政、文旅、卫生健康、应急、市场监管、邮政管理、海关等部门应当按照各自职责，做好野生动物保护相关工作。
职责分工事项
-/
def check_32cd9c7b7453_5 : Rule := ⟨.allocated, "教育、公安、自然资源、生态环境、交通运输、水行政、文旅、卫生健康、应急、市场监管、邮政管理、海关等部门", "做好野生动物保护相关工作"⟩
theorem rule_32cd9c7b7453_5 (x : Record) :
    assess check_32cd9c7b7453_5 x = .missing ↔
      x.inScope check_32cd9c7b7453_5.office check_32cd9c7b7453_5.matter = .yes ∧
      allocation check_32cd9c7b7453_5 x = .yes ∧ x.performed check_32cd9c7b7453_5.office check_32cd9c7b7453_5.matter = .no :=
  missing_iff _ _
example : tests check_32cd9c7b7453_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第五条（节选）　省人民政府林业和草原主管部门负责全省的防沙治沙工作。
直接负责事项
-/
def check_1355fee6d584_5 : Rule := ⟨.direct, "省人民政府林业和草原主管部门", "全省的防沙治沙工作"⟩
theorem rule_1355fee6d584_5 (x : Record) :
    assess check_1355fee6d584_5 x = .missing ↔
      x.inScope check_1355fee6d584_5.office check_1355fee6d584_5.matter = .yes ∧
      allocation check_1355fee6d584_5 x = .yes ∧ x.performed check_1355fee6d584_5.office check_1355fee6d584_5.matter = .no :=
  missing_iff _ _
example : tests check_1355fee6d584_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第二十二条（节选）　县级以上人民政府劳务工作机构负责组织、实施本行政区域内城乡劳动力劳务输转的管理和协调服务工作。
直接负责事项
-/
def check_dfe0c77d9a1e_22 : Rule := ⟨.direct, "县级以上人民政府劳务工作机构", "组织、实施本行政区域内城乡劳动力劳务输转的管理和协调服务工作"⟩
theorem rule_dfe0c77d9a1e_22 (x : Record) :
    assess check_dfe0c77d9a1e_22 x = .missing ↔
      x.inScope check_dfe0c77d9a1e_22.office check_dfe0c77d9a1e_22.matter = .yes ∧
      allocation check_dfe0c77d9a1e_22 x = .yes ∧ x.performed check_dfe0c77d9a1e_22.office check_dfe0c77d9a1e_22.matter = .no :=
  missing_iff _ _
example : tests check_dfe0c77d9a1e_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第四十八条（节选）　其他有关部门按照各自职责，负责大型群众性活动相关安全工作。
职责分工事项
-/
def check_977271dc10d2_48 : Rule := ⟨.allocated, "其他有关部门", "负责大型群众性活动相关安全工作"⟩
theorem rule_977271dc10d2_48 (x : Record) :
    assess check_977271dc10d2_48 x = .missing ↔
      x.inScope check_977271dc10d2_48.office check_977271dc10d2_48.matter = .yes ∧
      allocation check_977271dc10d2_48 x = .yes ∧ x.performed check_977271dc10d2_48.office check_977271dc10d2_48.matter = .no :=
  missing_iff _ _
example : tests check_977271dc10d2_48 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责农膜使用、废旧农膜回收利用监督管理工作。
直接负责事项
-/
def check_ca489e241d4b_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "农膜使用、废旧农膜回收利用监督管理工作"⟩
theorem rule_ca489e241d4b_5 (x : Record) :
    assess check_ca489e241d4b_5 x = .missing ↔
      x.inScope check_ca489e241d4b_5.office check_ca489e241d4b_5.matter = .yes ∧
      allocation check_ca489e241d4b_5 x = .yes ∧ x.performed check_ca489e241d4b_5.office check_ca489e241d4b_5.matter = .no :=
  missing_iff _ _
example : tests check_ca489e241d4b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第六条（节选）　县级以上人民政府财政部门负责废旧农膜回收利用的资金筹措、预算编制和资金管理；
直接负责事项
-/
def check_ca489e241d4b_6 : Rule := ⟨.direct, "县级以上人民政府财政部门", "废旧农膜回收利用的资金筹措、预算编制和资金管理"⟩
theorem rule_ca489e241d4b_6 (x : Record) :
    assess check_ca489e241d4b_6 x = .missing ↔
      x.inScope check_ca489e241d4b_6.office check_ca489e241d4b_6.matter = .yes ∧
      allocation check_ca489e241d4b_6 x = .yes ∧ x.performed check_ca489e241d4b_6.office check_ca489e241d4b_6.matter = .no :=
  missing_iff _ _
example : tests check_ca489e241d4b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第七条（节选）　乡（镇）人民政府负责本辖区内废旧农膜回收利用的组织、宣传和监督管理工作。
直接负责事项
-/
def check_ca489e241d4b_7 : Rule := ⟨.direct, "乡（镇）人民政府", "本辖区内废旧农膜回收利用的组织、宣传和监督管理工作"⟩
theorem rule_ca489e241d4b_7 (x : Record) :
    assess check_ca489e241d4b_7 x = .missing ↔
      x.inScope check_ca489e241d4b_7.office check_ca489e241d4b_7.matter = .yes ∧
      allocation check_ca489e241d4b_7 x = .yes ∧ x.performed check_ca489e241d4b_7.office check_ca489e241d4b_7.matter = .no :=
  missing_iff _ _
example : tests check_ca489e241d4b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第四条（节选）　县级以上人民政府有关部门依照各自职责，共同做好建筑市场的监督管理工作。
职责分工事项
-/
def check_29f5b95a65f5_4 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "共同做好建筑市场的监督管理工作"⟩
theorem rule_29f5b95a65f5_4 (x : Record) :
    assess check_29f5b95a65f5_4 x = .missing ↔
      x.inScope check_29f5b95a65f5_4.office check_29f5b95a65f5_4.matter = .yes ∧
      allocation check_29f5b95a65f5_4 x = .yes ∧ x.performed check_29f5b95a65f5_4.office check_29f5b95a65f5_4.matter = .no :=
  missing_iff _ _
example : tests check_29f5b95a65f5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第三条（节选）　县级以上人民政府交通运输、水利等有关部门在各自职责范围内，对本行政区域内的有关专业建设工程勘察、设计活动实施监督管理。
职责分工事项
-/
def check_87475d177329_3 : Rule := ⟨.allocated, "县级以上人民政府交通运输、水利等有关部门", "对本行政区域内的有关专业建设工程勘察、设计活动实施监督管理"⟩
theorem rule_87475d177329_3 (x : Record) :
    assess check_87475d177329_3 x = .missing ↔
      x.inScope check_87475d177329_3.office check_87475d177329_3.matter = .yes ∧
      allocation check_87475d177329_3 x = .yes ∧ x.performed check_87475d177329_3.office check_87475d177329_3.matter = .no :=
  missing_iff _ _
example : tests check_87475d177329_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四条（节选）　县级以上人民政府负责安全生产监督管理的部门依法对本行政区域内的建设工程安全生产工作实施综合监督管理。
直接负责事项
-/
def check_40eb5e28222a_4 : Rule := ⟨.direct, "县级以上人民政府", "安全生产监督管理的部门依法对本行政区域内的建设工程安全生产工作实施综合监督管理"⟩
theorem rule_40eb5e28222a_4 (x : Record) :
    assess check_40eb5e28222a_4 x = .missing ↔
      x.inScope check_40eb5e28222a_4.office check_40eb5e28222a_4.matter = .yes ∧
      allocation check_40eb5e28222a_4 x = .yes ∧ x.performed check_40eb5e28222a_4.office check_40eb5e28222a_4.matter = .no :=
  missing_iff _ _
example : tests check_40eb5e28222a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第三条（节选）　省住房城乡建设行政主管部门负责全省城乡建设行政执法工作；
直接负责事项
-/
def check_92de523f6f46_3 : Rule := ⟨.direct, "省住房城乡建设行政主管部门", "全省城乡建设行政执法工作"⟩
theorem rule_92de523f6f46_3 (x : Record) :
    assess check_92de523f6f46_3 x = .missing ↔
      x.inScope check_92de523f6f46_3.office check_92de523f6f46_3.matter = .yes ∧
      allocation check_92de523f6f46_3 x = .yes ∧ x.performed check_92de523f6f46_3.office check_92de523f6f46_3.matter = .no :=
  missing_iff _ _
example : tests check_92de523f6f46_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第六条（节选）　人社部门负责指导技师学院、高级技工学校开展征兵工作；
直接负责事项
-/
def check_f9888a05829f_6 : Rule := ⟨.direct, "人社部门", "指导技师学院、高级技工学校开展征兵工作"⟩
theorem rule_f9888a05829f_6 (x : Record) :
    assess check_f9888a05829f_6 x = .missing ↔
      x.inScope check_f9888a05829f_6.office check_f9888a05829f_6.matter = .yes ∧
      allocation check_f9888a05829f_6 x = .yes ∧ x.performed check_f9888a05829f_6.office check_f9888a05829f_6.matter = .no :=
  missing_iff _ _
example : tests check_f9888a05829f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五条（节选）　县级以上人民政府有关部门在各自职责范围内，负责循环经济的监督管理工作。
职责分工事项
-/
def check_4a43c0af6082_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责循环经济的监督管理工作"⟩
theorem rule_4a43c0af6082_5 (x : Record) :
    assess check_4a43c0af6082_5 x = .missing ↔
      x.inScope check_4a43c0af6082_5.office check_4a43c0af6082_5.matter = .yes ∧
      allocation check_4a43c0af6082_5 x = .yes ∧ x.performed check_4a43c0af6082_5.office check_4a43c0af6082_5.matter = .no :=
  missing_iff _ _
example : tests check_4a43c0af6082_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第三条（节选）　县级以上人民政府发展改革部门负责指导、协调本行政区域内的招标投标工作；
直接负责事项
-/
def check_bbe0c75b8c95_3 : Rule := ⟨.direct, "县级以上人民政府发展改革部门", "指导、协调本行政区域内的招标投标工作"⟩
theorem rule_bbe0c75b8c95_3 (x : Record) :
    assess check_bbe0c75b8c95_3 x = .missing ↔
      x.inScope check_bbe0c75b8c95_3.office check_bbe0c75b8c95_3.matter = .yes ∧
      allocation check_bbe0c75b8c95_3 x = .yes ∧ x.performed check_bbe0c75b8c95_3.office check_bbe0c75b8c95_3.matter = .no :=
  missing_iff _ _
example : tests check_bbe0c75b8c95_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五条（节选）　省人民政府发展改革部门负责统筹协调推进数据基础设施规划建设和数字经济发展等工作。
直接负责事项
-/
def check_178da1c14f8d_5 : Rule := ⟨.direct, "省人民政府发展改革部门", "统筹协调推进数据基础设施规划建设和数字经济发展等工作"⟩
theorem rule_178da1c14f8d_5 (x : Record) :
    assess check_178da1c14f8d_5 x = .missing ↔
      x.inScope check_178da1c14f8d_5.office check_178da1c14f8d_5.matter = .yes ∧
      allocation check_178da1c14f8d_5 x = .yes ∧ x.performed check_178da1c14f8d_5.office check_178da1c14f8d_5.matter = .no :=
  missing_iff _ _
example : tests check_178da1c14f8d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第五条（节选）　县级以上承担精神文明建设工作的部门负责本行政区域内文明行为促进工作的指导、协调、监督、检查和宣传等事宜。
直接负责事项
-/
def check_7b990d1ddba2_5 : Rule := ⟨.direct, "县级以上承担精神文明建设工作的部门", "本行政区域内文明行为促进工作的指导、协调、监督、检查和宣传等事宜"⟩
theorem rule_7b990d1ddba2_5 (x : Record) :
    assess check_7b990d1ddba2_5 x = .missing ↔
      x.inScope check_7b990d1ddba2_5.office check_7b990d1ddba2_5.matter = .yes ∧
      allocation check_7b990d1ddba2_5 x = .yes ∧ x.performed check_7b990d1ddba2_5.office check_7b990d1ddba2_5.matter = .no :=
  missing_iff _ _
example : tests check_7b990d1ddba2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第四条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_a7cee6142817_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_a7cee6142817_4 (x : Record) :
    assess check_a7cee6142817_4 x = .missing ↔
      x.inScope check_a7cee6142817_4.office check_a7cee6142817_4.matter = .yes ∧
      allocation check_a7cee6142817_4 x = .yes ∧ x.performed check_a7cee6142817_4.office check_a7cee6142817_4.matter = .no :=
  missing_iff _ _
example : tests check_a7cee6142817_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十三条（节选）　省人民政府文物行政部门负责组织开展本行政区域内馆藏文物定级工作。
直接负责事项
-/
def check_a7cee6142817_23 : Rule := ⟨.direct, "省人民政府文物行政部门", "组织开展本行政区域内馆藏文物定级工作"⟩
theorem rule_a7cee6142817_23 (x : Record) :
    assess check_a7cee6142817_23 x = .missing ↔
      x.inScope check_a7cee6142817_23.office check_a7cee6142817_23.matter = .yes ∧
      allocation check_a7cee6142817_23 x = .yes ∧ x.performed check_a7cee6142817_23.office check_a7cee6142817_23.matter = .no :=
  missing_iff _ _
example : tests check_a7cee6142817_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第五条（节选）　县级以上人民政府旅游主管部门负责本行政区域内旅游业的综合协调、行业指导、监督管理和公共服务等工作。
直接负责事项
-/
def check_00a1e21648f1_5 : Rule := ⟨.direct, "县级以上人民政府旅游主管部门", "本行政区域内旅游业的综合协调、行业指导、监督管理和公共服务等工作"⟩
theorem rule_00a1e21648f1_5 (x : Record) :
    assess check_00a1e21648f1_5 x = .missing ↔
      x.inScope check_00a1e21648f1_5.office check_00a1e21648f1_5.matter = .yes ∧
      allocation check_00a1e21648f1_5 x = .yes ∧ x.performed check_00a1e21648f1_5.office check_00a1e21648f1_5.matter = .no :=
  missing_iff _ _
example : tests check_00a1e21648f1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第四条（节选）　其他相关部门按照各自职责，做好林木种苗监督管理工作。
职责分工事项
-/
def check_72699bfb0296_4 : Rule := ⟨.allocated, "其他相关部门", "做好林木种苗监督管理工作"⟩
theorem rule_72699bfb0296_4 (x : Record) :
    assess check_72699bfb0296_4 x = .missing ↔
      x.inScope check_72699bfb0296_4.office check_72699bfb0296_4.matter = .yes ∧
      allocation check_72699bfb0296_4 x = .yes ∧ x.performed check_72699bfb0296_4.office check_72699bfb0296_4.matter = .no :=
  missing_iff _ _
example : tests check_72699bfb0296_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第六条（节选）　县级以上林木种苗管理机构负责林木良种的初审和推荐。
直接负责事项
-/
def check_72699bfb0296_6 : Rule := ⟨.direct, "县级以上林木种苗管理机构", "林木良种的初审和推荐"⟩
theorem rule_72699bfb0296_6 (x : Record) :
    assess check_72699bfb0296_6 x = .missing ↔
      x.inScope check_72699bfb0296_6.office check_72699bfb0296_6.matter = .yes ∧
      allocation check_72699bfb0296_6 x = .yes ∧ x.performed check_72699bfb0296_6.office check_72699bfb0296_6.matter = .no :=
  missing_iff _ _
example : tests check_72699bfb0296_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第六条（节选）　县级以上气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估及人工影响天气作业工作；
直接负责事项
-/
def check_fbe069d32dbf_6 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估及人工影响天气作业工作"⟩
theorem rule_fbe069d32dbf_6 (x : Record) :
    assess check_fbe069d32dbf_6 x = .missing ↔
      x.inScope check_fbe069d32dbf_6.office check_fbe069d32dbf_6.matter = .yes ∧
      allocation check_fbe069d32dbf_6 x = .yes ∧ x.performed check_fbe069d32dbf_6.office check_fbe069d32dbf_6.matter = .no :=
  missing_iff _ _
example : tests check_fbe069d32dbf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第五条（节选）　县级以上人民政府发展和改革、工业和信息化、自然资源、生态环境、住房和城乡建设、农业农村、林业和草原等部门按照各自职责，做好有关水土流失预防和治理工作。
职责分工事项
-/
def check_bf5fd5d5fa35_5 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、工业和信息化、自然资源、生态环境、住房和城乡建设、农业农村、林业和草原等部门", "做好有关水土流失预防和治理工作"⟩
theorem rule_bf5fd5d5fa35_5 (x : Record) :
    assess check_bf5fd5d5fa35_5 x = .missing ↔
      x.inScope check_bf5fd5d5fa35_5.office check_bf5fd5d5fa35_5.matter = .yes ∧
      allocation check_bf5fd5d5fa35_5 x = .yes ∧ x.performed check_bf5fd5d5fa35_5.office check_bf5fd5d5fa35_5.matter = .no :=
  missing_iff _ _
example : tests check_bf5fd5d5fa35_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十九条（节选）　县级以上人民政府水行政主管部门负责对水土保持重点工程、水土流失监测点、生产建设项目等水土保持工作情况进行监督检查。
直接负责事项
-/
def check_bf5fd5d5fa35_39 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "对水土保持重点工程、水土流失监测点、生产建设项目等水土保持工作情况进行监督检查"⟩
theorem rule_bf5fd5d5fa35_39 (x : Record) :
    assess check_bf5fd5d5fa35_39 x = .missing ↔
      x.inScope check_bf5fd5d5fa35_39.office check_bf5fd5d5fa35_39.matter = .yes ∧
      allocation check_bf5fd5d5fa35_39 x = .yes ∧ x.performed check_bf5fd5d5fa35_39.office check_bf5fd5d5fa35_39.matter = .no :=
  missing_iff _ _
example : tests check_bf5fd5d5fa35_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第七条（节选）　县级以上人民政府有关部门按照各自职责，做好河道管理的相关工作。
职责分工事项
-/
def check_e2029201b2bb_7 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好河道管理的相关工作"⟩
theorem rule_e2029201b2bb_7 (x : Record) :
    assess check_e2029201b2bb_7 x = .missing ↔
      x.inScope check_e2029201b2bb_7.office check_e2029201b2bb_7.matter = .yes ∧
      allocation check_e2029201b2bb_7 x = .yes ∧ x.performed check_e2029201b2bb_7.office check_e2029201b2bb_7.matter = .no :=
  missing_iff _ _
example : tests check_e2029201b2bb_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内测绘工作的统一监督管理。
直接负责事项
-/
def check_7426b1d4b6c0_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内测绘工作的统一监督管理"⟩
theorem rule_7426b1d4b6c0_4 (x : Record) :
    assess check_7426b1d4b6c0_4 x = .missing ↔
      x.inScope check_7426b1d4b6c0_4.office check_7426b1d4b6c0_4.matter = .yes ∧
      allocation check_7426b1d4b6c0_4 x = .yes ∧ x.performed check_7426b1d4b6c0_4.office check_7426b1d4b6c0_4.matter = .no :=
  missing_iff _ _
example : tests check_7426b1d4b6c0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第十四条（节选）　县级以上民族事务行政主管部门负责对所在地生产、加工、经营清真食品的各类企业、个体工商户和宾馆、饭店、招待所、机关清真餐厅进行检查。
直接负责事项
-/
def check_feaacc421ac2_14 : Rule := ⟨.direct, "县级以上民族事务行政主管部门", "对所在地生产、加工、经营清真食品的各类企业、个体工商户和宾馆、饭店、招待所、机关清真餐厅进行检查"⟩
theorem rule_feaacc421ac2_14 (x : Record) :
    assess check_feaacc421ac2_14 x = .missing ↔
      x.inScope check_feaacc421ac2_14.office check_feaacc421ac2_14.matter = .yes ∧
      allocation check_feaacc421ac2_14 x = .yes ∧ x.performed check_feaacc421ac2_14.office check_feaacc421ac2_14.matter = .no :=
  missing_iff _ _
example : tests check_feaacc421ac2_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第二条（节选）　县级以上烟草专卖行政主管部门负责本行政区域内的烟草专卖工作。
直接负责事项
-/
def check_a0dd52356138_2 : Rule := ⟨.direct, "县级以上烟草专卖行政主管部门", "本行政区域内的烟草专卖工作"⟩
theorem rule_a0dd52356138_2 (x : Record) :
    assess check_a0dd52356138_2 x = .missing ↔
      x.inScope check_a0dd52356138_2.office check_a0dd52356138_2.matter = .yes ∧
      allocation check_a0dd52356138_2 x = .yes ∧ x.performed check_a0dd52356138_2.office check_a0dd52356138_2.matter = .no :=
  missing_iff _ _
example : tests check_a0dd52356138_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第五条（节选）　市（州）、县（市、区）人民政府农业农村主管部门负责本行政区域甘味农产品品牌培育管理工作。
直接负责事项
-/
def check_8507c6f5107d_5 : Rule := ⟨.direct, "市（州）、县（市、区）人民政府农业农村主管部门", "本行政区域甘味农产品品牌培育管理工作"⟩
theorem rule_8507c6f5107d_5 (x : Record) :
    assess check_8507c6f5107d_5 x = .missing ↔
      x.inScope check_8507c6f5107d_5.office check_8507c6f5107d_5.matter = .yes ∧
      allocation check_8507c6f5107d_5 x = .yes ∧ x.performed check_8507c6f5107d_5.office check_8507c6f5107d_5.matter = .no :=
  missing_iff _ _
example : tests check_8507c6f5107d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第六条（节选）　县级以上人民政府疾病预防控制部门负责本行政区域内生活饮用水卫生监督管理工作。
直接负责事项
-/
def check_793aa82f8cb6_6 : Rule := ⟨.direct, "县级以上人民政府疾病预防控制部门", "本行政区域内生活饮用水卫生监督管理工作"⟩
theorem rule_793aa82f8cb6_6 (x : Record) :
    assess check_793aa82f8cb6_6 x = .missing ↔
      x.inScope check_793aa82f8cb6_6.office check_793aa82f8cb6_6.matter = .yes ∧
      allocation check_793aa82f8cb6_6 x = .yes ∧ x.performed check_793aa82f8cb6_6.office check_793aa82f8cb6_6.matter = .no :=
  missing_iff _ _
example : tests check_793aa82f8cb6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责组织开展本行政区域内农业种质资源、水产种质资源和水生野生动植物资源的监督管理工作。
直接负责事项
-/
def check_85c5596222b0_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "组织开展本行政区域内农业种质资源、水产种质资源和水生野生动植物资源的监督管理工作"⟩
theorem rule_85c5596222b0_5 (x : Record) :
    assess check_85c5596222b0_5 x = .missing ↔
      x.inScope check_85c5596222b0_5.office check_85c5596222b0_5.matter = .yes ∧
      allocation check_85c5596222b0_5 x = .yes ∧ x.performed check_85c5596222b0_5.office check_85c5596222b0_5.matter = .no :=
  missing_iff _ _
example : tests check_85c5596222b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第六条（节选）　省电信管理机构负责全省电信设施建设和保护的组织协调、监督管理等工作。
直接负责事项
-/
def check_2b94c47f8c63_6 : Rule := ⟨.direct, "省电信管理机构", "全省电信设施建设和保护的组织协调、监督管理等工作"⟩
theorem rule_2b94c47f8c63_6 (x : Record) :
    assess check_2b94c47f8c63_6 x = .missing ↔
      x.inScope check_2b94c47f8c63_6.office check_2b94c47f8c63_6.matter = .yes ∧
      allocation check_2b94c47f8c63_6 x = .yes ∧ x.performed check_2b94c47f8c63_6.office check_2b94c47f8c63_6.matter = .no :=
  missing_iff _ _
example : tests check_2b94c47f8c63_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第五条（节选）　县级以上人民政府知识产权主管部门负责组织、协调、实施知识产权促进和保护工作；
直接负责事项
-/
def check_564b468649c5_5 : Rule := ⟨.direct, "县级以上人民政府知识产权主管部门", "组织、协调、实施知识产权促进和保护工作"⟩
theorem rule_564b468649c5_5 (x : Record) :
    assess check_564b468649c5_5 x = .missing ↔
      x.inScope check_564b468649c5_5.office check_564b468649c5_5.matter = .yes ∧
      allocation check_564b468649c5_5 x = .yes ∧ x.performed check_564b468649c5_5.office check_564b468649c5_5.matter = .no :=
  missing_iff _ _
example : tests check_564b468649c5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第四条（节选）　省人民政府水行政主管部门负责流域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_ae6cbba6408a_4 : Rule := ⟨.direct, "省人民政府水行政主管部门", "流域内水资源的统一管理和监督工作"⟩
theorem rule_ae6cbba6408a_4 (x : Record) :
    assess check_ae6cbba6408a_4 x = .missing ↔
      x.inScope check_ae6cbba6408a_4.office check_ae6cbba6408a_4.matter = .yes ∧
      allocation check_ae6cbba6408a_4 x = .yes ∧ x.performed check_ae6cbba6408a_4.office check_ae6cbba6408a_4.matter = .no :=
  missing_iff _ _
example : tests check_ae6cbba6408a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十三条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水利工程设施的管理、保护和利用等监督管理工作。
直接负责事项
-/
def check_ae6cbba6408a_13 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内水利工程设施的管理、保护和利用等监督管理工作"⟩
theorem rule_ae6cbba6408a_13 (x : Record) :
    assess check_ae6cbba6408a_13 x = .missing ↔
      x.inScope check_ae6cbba6408a_13.office check_ae6cbba6408a_13.matter = .yes ∧
      allocation check_ae6cbba6408a_13 x = .yes ∧ x.performed check_ae6cbba6408a_13.office check_ae6cbba6408a_13.matter = .no :=
  missing_iff _ _
example : tests check_ae6cbba6408a_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第三条（节选）　县级以上人民政府人口和计划生育行政部门负责组织、协调本规定的实施。
直接负责事项
-/
def check_53e39423bf9b_3 : Rule := ⟨.direct, "县级以上人民政府人口和计划生育行政部门", "组织、协调本规定的实施"⟩
theorem rule_53e39423bf9b_3 (x : Record) :
    assess check_53e39423bf9b_3 x = .missing ↔
      x.inScope check_53e39423bf9b_3.office check_53e39423bf9b_3.matter = .yes ∧
      allocation check_53e39423bf9b_3 x = .yes ∧ x.performed check_53e39423bf9b_3.office check_53e39423bf9b_3.matter = .no :=
  missing_iff _ _
example : tests check_53e39423bf9b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第五条（节选）　省人民政府科学技术行政部门负责全省科学技术进步工作的组织管理、统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_f2dfcc3c08bb_5 : Rule := ⟨.direct, "省人民政府科学技术行政部门", "全省科学技术进步工作的组织管理、统筹协调、服务保障和监督实施"⟩
theorem rule_f2dfcc3c08bb_5 (x : Record) :
    assess check_f2dfcc3c08bb_5 x = .missing ↔
      x.inScope check_f2dfcc3c08bb_5.office check_f2dfcc3c08bb_5.matter = .yes ∧
      allocation check_f2dfcc3c08bb_5 x = .yes ∧ x.performed check_f2dfcc3c08bb_5.office check_f2dfcc3c08bb_5.matter = .no :=
  missing_iff _ _
example : tests check_f2dfcc3c08bb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第四条（节选）　县级以上人民政府其他部门在各自职责范围内负责有关的精神卫生工作。
职责分工事项
-/
def check_306315bf40c7_4 : Rule := ⟨.allocated, "县级以上人民政府其他部门", "负责有关的精神卫生工作"⟩
theorem rule_306315bf40c7_4 (x : Record) :
    assess check_306315bf40c7_4 x = .missing ↔
      x.inScope check_306315bf40c7_4.office check_306315bf40c7_4.matter = .yes ∧
      allocation check_306315bf40c7_4 x = .yes ∧ x.performed check_306315bf40c7_4.office check_306315bf40c7_4.matter = .no :=
  missing_iff _ _
example : tests check_306315bf40c7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三条（节选）　县级以上人民政府统计机构负责本行政区域内统计工作的组织实施和监督检查。
直接负责事项
-/
def check_2072d20e77dd_3 : Rule := ⟨.direct, "县级以上人民政府统计机构", "本行政区域内统计工作的组织实施和监督检查"⟩
theorem rule_2072d20e77dd_3 (x : Record) :
    assess check_2072d20e77dd_3 x = .missing ↔
      x.inScope check_2072d20e77dd_3.office check_2072d20e77dd_3.matter = .yes ∧
      allocation check_2072d20e77dd_3 x = .yes ∧ x.performed check_2072d20e77dd_3.office check_2072d20e77dd_3.matter = .no :=
  missing_iff _ _
example : tests check_2072d20e77dd_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第四条（节选）　县级以上人民政府草原行政主管部门负责本行政区域内的草原规划、保护、修复、利用和监督管理工作；
直接负责事项
-/
def check_5b8b8f54d7cc_4 : Rule := ⟨.direct, "县级以上人民政府草原行政主管部门", "本行政区域内的草原规划、保护、修复、利用和监督管理工作"⟩
theorem rule_5b8b8f54d7cc_4 (x : Record) :
    assess check_5b8b8f54d7cc_4 x = .missing ↔
      x.inScope check_5b8b8f54d7cc_4.office check_5b8b8f54d7cc_4.matter = .yes ∧
      allocation check_5b8b8f54d7cc_4 x = .yes ∧ x.performed check_5b8b8f54d7cc_4.office check_5b8b8f54d7cc_4.matter = .no :=
  missing_iff _ _
example : tests check_5b8b8f54d7cc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第五条（节选）　县级以上人民政府自然资源、应急、农业农村、水利、公安、市场监管、生态环境、住建、交通运输、文旅、气象等有关部门和机构应当根据各自职责，做好草原保护工作。
职责分工事项
-/
def check_5b8b8f54d7cc_5 : Rule := ⟨.allocated, "县级以上人民政府自然资源、应急、农业农村、水利、公安、市场监管、生态环境、住建、交通运输、文旅、气象等有关部门和机构", "做好草原保护工作"⟩
theorem rule_5b8b8f54d7cc_5 (x : Record) :
    assess check_5b8b8f54d7cc_5 x = .missing ↔
      x.inScope check_5b8b8f54d7cc_5.office check_5b8b8f54d7cc_5.matter = .yes ∧
      allocation check_5b8b8f54d7cc_5 x = .yes ∧ x.performed check_5b8b8f54d7cc_5.office check_5b8b8f54d7cc_5.matter = .no :=
  missing_iff _ _
example : tests check_5b8b8f54d7cc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第三条（节选）　县级以上人民政府法制工作机构负责本行政区域内行政执法监督的具体工作。
直接负责事项
-/
def check_36cd3de60d74_3 : Rule := ⟨.direct, "县级以上人民政府法制工作机构", "本行政区域内行政执法监督的具体工作"⟩
theorem rule_36cd3de60d74_3 (x : Record) :
    assess check_36cd3de60d74_3 x = .missing ↔
      x.inScope check_36cd3de60d74_3.office check_36cd3de60d74_3.matter = .yes ∧
      allocation check_36cd3de60d74_3 x = .yes ∧ x.performed check_36cd3de60d74_3.office check_36cd3de60d74_3.matter = .no :=
  missing_iff _ _
example : tests check_36cd3de60d74_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第三条（节选）　县级以上人民政府有关部门在各自职责范围内负责计量监督管理工作。
职责分工事项
-/
def check_93924bd2c634_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责计量监督管理工作"⟩
theorem rule_93924bd2c634_3 (x : Record) :
    assess check_93924bd2c634_3 x = .missing ↔
      x.inScope check_93924bd2c634_3.office check_93924bd2c634_3.matter = .yes ∧
      allocation check_93924bd2c634_3 x = .yes ∧ x.performed check_93924bd2c634_3.office check_93924bd2c634_3.matter = .no :=
  missing_iff _ _
example : tests check_93924bd2c634_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责，对相关的辐射污染防治实施监督管理。
职责分工事项
-/
def check_45366ff3a45e_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "对相关的辐射污染防治实施监督管理"⟩
theorem rule_45366ff3a45e_5 (x : Record) :
    assess check_45366ff3a45e_5 x = .missing ↔
      x.inScope check_45366ff3a45e_5.office check_45366ff3a45e_5.matter = .yes ∧
      allocation check_45366ff3a45e_5 x = .yes ∧ x.performed check_45366ff3a45e_5.office check_45366ff3a45e_5.matter = .no :=
  missing_iff _ _
example : tests check_45366ff3a45e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第八条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_00d78b626194_8 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_00d78b626194_8 (x : Record) :
    assess check_00d78b626194_8 x = .missing ↔
      x.inScope check_00d78b626194_8.office check_00d78b626194_8.matter = .yes ∧
      allocation check_00d78b626194_8 x = .yes ∧ x.performed check_00d78b626194_8.office check_00d78b626194_8.matter = .no :=
  missing_iff _ _
example : tests check_00d78b626194_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十二条（节选）　省人民政府交通运输主管部门负责指导全省出租汽车管理工作。
直接负责事项
-/
def check_1e792596ecdc_32 : Rule := ⟨.direct, "省人民政府交通运输主管部门", "指导全省出租汽车管理工作"⟩
theorem rule_1e792596ecdc_32 (x : Record) :
    assess check_1e792596ecdc_32 x = .missing ↔
      x.inScope check_1e792596ecdc_32.office check_1e792596ecdc_32.matter = .yes ∧
      allocation check_1e792596ecdc_32 x = .yes ∧ x.performed check_1e792596ecdc_32.office check_1e792596ecdc_32.matter = .no :=
  missing_iff _ _
example : tests check_1e792596ecdc_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三十九条（节选）　县级以上人民政府负责本行政区域的超限超载治理工作。
直接负责事项
-/
def check_1e792596ecdc_39 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域的超限超载治理工作"⟩
theorem rule_1e792596ecdc_39 (x : Record) :
    assess check_1e792596ecdc_39 x = .missing ↔
      x.inScope check_1e792596ecdc_39.office check_1e792596ecdc_39.matter = .yes ∧
      allocation check_1e792596ecdc_39 x = .yes ∧ x.performed check_1e792596ecdc_39.office check_1e792596ecdc_39.matter = .no :=
  missing_iff _ _
example : tests check_1e792596ecdc_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四条（节选）　省邮政管理部门负责全省邮政普遍服务和邮政市场的监督管理工作；
直接负责事项
-/
def check_8bdce6e75612_4 : Rule := ⟨.direct, "省邮政管理部门", "全省邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_8bdce6e75612_4 (x : Record) :
    assess check_8bdce6e75612_4 x = .missing ↔
      x.inScope check_8bdce6e75612_4.office check_8bdce6e75612_4.matter = .yes ∧
      allocation check_8bdce6e75612_4 x = .yes ∧ x.performed check_8bdce6e75612_4.office check_8bdce6e75612_4.matter = .no :=
  missing_iff _ _
example : tests check_8bdce6e75612_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第六条（节选）　省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门负责本行政区域内陇剧保护传承发展工作。
直接负责事项
-/
def check_41afca0ff24d_6 : Rule := ⟨.direct, "省人民政府和陇剧流传、分布的相关市、县（区）人民政府文化主管部门", "本行政区域内陇剧保护传承发展工作"⟩
theorem rule_41afca0ff24d_6 (x : Record) :
    assess check_41afca0ff24d_6 x = .missing ↔
      x.inScope check_41afca0ff24d_6.office check_41afca0ff24d_6.matter = .yes ∧
      allocation check_41afca0ff24d_6 x = .yes ∧ x.performed check_41afca0ff24d_6.office check_41afca0ff24d_6.matter = .no :=
  missing_iff _ _
example : tests check_41afca0ff24d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第五条（节选）　县级以上人大常委会有关工作机构负责审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作。
直接负责事项
-/
def check_82d8b8c1f167_5 : Rule := ⟨.direct, "县级以上人大常委会有关工作机构", "审查预算草案、预算调整方案、决算草案和监督预算执行等方面的具体工作"⟩
theorem rule_82d8b8c1f167_5 (x : Record) :
    assess check_82d8b8c1f167_5 x = .missing ↔
      x.inScope check_82d8b8c1f167_5.office check_82d8b8c1f167_5.matter = .yes ∧
      allocation check_82d8b8c1f167_5 x = .yes ∧ x.performed check_82d8b8c1f167_5.office check_82d8b8c1f167_5.matter = .no :=
  missing_iff _ _
example : tests check_82d8b8c1f167_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第三条（节选）　县级以上人民政府市场监督管理部门负责本行政区域内食品小作坊、小经营店和小摊点的食品安全监督管理工作。
直接负责事项
-/
def check_7331dedaea1a_3 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "本行政区域内食品小作坊、小经营店和小摊点的食品安全监督管理工作"⟩
theorem rule_7331dedaea1a_3 (x : Record) :
    assess check_7331dedaea1a_3 x = .missing ↔
      x.inScope check_7331dedaea1a_3.office check_7331dedaea1a_3.matter = .yes ∧
      allocation check_7331dedaea1a_3 x = .yes ∧ x.performed check_7331dedaea1a_3.office check_7331dedaea1a_3.matter = .no :=
  missing_iff _ _
example : tests check_7331dedaea1a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第六条（节选）　县级以上人民政府发展和改革、财政、自然资源、水利、生态环境、交通运输、林业和草原等有关部门在各自职责范围内，做好高标准农田建设管理相关工作。
职责分工事项
-/
def check_49d6357abb60_6 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、自然资源、水利、生态环境、交通运输、林业和草原等有关部门", "做好高标准农田建设管理相关工作"⟩
theorem rule_49d6357abb60_6 (x : Record) :
    assess check_49d6357abb60_6 x = .missing ↔
      x.inScope check_49d6357abb60_6.office check_49d6357abb60_6.matter = .yes ∧
      allocation check_49d6357abb60_6 x = .yes ∧ x.performed check_49d6357abb60_6.office check_49d6357abb60_6.matter = .no :=
  missing_iff _ _
example : tests check_49d6357abb60_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第四条（节选）　黄河流域有关市（州）、县（市、区）人民政府负责本行政区域内黄河流域生态保护和高质量发展工作。
直接负责事项
-/
def check_480693c61ae8_4 : Rule := ⟨.direct, "黄河流域有关市（州）、县（市、区）人民政府", "本行政区域内黄河流域生态保护和高质量发展工作"⟩
theorem rule_480693c61ae8_4 (x : Record) :
    assess check_480693c61ae8_4 x = .missing ↔
      x.inScope check_480693c61ae8_4.office check_480693c61ae8_4.matter = .yes ∧
      allocation check_480693c61ae8_4 x = .yes ∧ x.performed check_480693c61ae8_4.office check_480693c61ae8_4.matter = .no :=
  missing_iff _ _
example : tests check_480693c61ae8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第六条（节选）　省环境保护行政主管部门负责保护区的综合管理。
直接负责事项
-/
def check_1e1f4e18ed9e_6 : Rule := ⟨.direct, "省环境保护行政主管部门", "保护区的综合管理"⟩
theorem rule_1e1f4e18ed9e_6 (x : Record) :
    assess check_1e1f4e18ed9e_6 x = .missing ↔
      x.inScope check_1e1f4e18ed9e_6.office check_1e1f4e18ed9e_6.matter = .yes ∧
      allocation check_1e1f4e18ed9e_6 x = .yes ∧ x.performed check_1e1f4e18ed9e_6.office check_1e1f4e18ed9e_6.matter = .no :=
  missing_iff _ _
example : tests check_1e1f4e18ed9e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
