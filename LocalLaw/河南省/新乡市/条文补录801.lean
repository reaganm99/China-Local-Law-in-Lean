import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第六条（节选）　城乡规划、住房和城乡建设、国土资源、发展和改革、财政、不动产登记和交易等有关部门应当按照各自职责，配合做好中小学校、幼儿园规划和建设的有关工作。
职责分工事项
-/
def check_bc5d833a08e2_6 : Rule := ⟨.allocated, "城乡规划、住房和城乡建设、国土资源、发展和改革、财政、不动产登记和交易等有关部门", "配合做好中小学校、幼儿园规划和建设的有关工作"⟩
theorem rule_bc5d833a08e2_6 (x : Record) :
    assess check_bc5d833a08e2_6 x = .missing ↔
      x.inScope check_bc5d833a08e2_6.office check_bc5d833a08e2_6.matter = .yes ∧
      allocation check_bc5d833a08e2_6 x = .yes ∧ x.performed check_bc5d833a08e2_6.office check_bc5d833a08e2_6.matter = .no :=
  missing_iff _ _
example : tests check_bc5d833a08e2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第二十三条（节选）　市、区人民政府负责市区范围内中小学校、幼儿园年度建设计划的组织实施工作。
直接负责事项
-/
def check_bc5d833a08e2_23 : Rule := ⟨.direct, "市、区人民政府", "市区范围内中小学校、幼儿园年度建设计划的组织实施工作"⟩
theorem rule_bc5d833a08e2_23 (x : Record) :
    assess check_bc5d833a08e2_23 x = .missing ↔
      x.inScope check_bc5d833a08e2_23.office check_bc5d833a08e2_23.matter = .yes ∧
      allocation check_bc5d833a08e2_23 x = .yes ∧ x.performed check_bc5d833a08e2_23.office check_bc5d833a08e2_23.matter = .no :=
  missing_iff _ _
example : tests check_bc5d833a08e2_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第五条（节选）　文化和旅游部门负责指导、监督传统村落内文化资源的保护与利用。
直接负责事项
-/
def check_1cb0576e86c9_5 : Rule := ⟨.direct, "文化和旅游部门", "指导、监督传统村落内文化资源的保护与利用"⟩
theorem rule_1cb0576e86c9_5 (x : Record) :
    assess check_1cb0576e86c9_5 x = .missing ↔
      x.inScope check_1cb0576e86c9_5.office check_1cb0576e86c9_5.matter = .yes ∧
      allocation check_1cb0576e86c9_5 x = .yes ∧ x.performed check_1cb0576e86c9_5.office check_1cb0576e86c9_5.matter = .no :=
  missing_iff _ _
example : tests check_1cb0576e86c9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第五条（节选）　市人民政府生态环境主管部门负责卫河流域生态保护的统一监督管理工作。
直接负责事项
-/
def check_83843349cb10_5 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "卫河流域生态保护的统一监督管理工作"⟩
theorem rule_83843349cb10_5 (x : Record) :
    assess check_83843349cb10_5 x = .missing ↔
      x.inScope check_83843349cb10_5.office check_83843349cb10_5.matter = .yes ∧
      allocation check_83843349cb10_5 x = .yes ∧ x.performed check_83843349cb10_5.office check_83843349cb10_5.matter = .no :=
  missing_iff _ _
example : tests check_83843349cb10_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第四条（节选）　林业主管部门负责城市化管理区域外古树名木的保护管理；
直接负责事项
-/
def check_41c80db29a2b_4 : Rule := ⟨.direct, "林业主管部门", "城市化管理区域外古树名木的保护管理"⟩
theorem rule_41c80db29a2b_4 (x : Record) :
    assess check_41c80db29a2b_4 x = .missing ↔
      x.inScope check_41c80db29a2b_4.office check_41c80db29a2b_4.matter = .yes ∧
      allocation check_41c80db29a2b_4 x = .yes ∧ x.performed check_41c80db29a2b_4.office check_41c80db29a2b_4.matter = .no :=
  missing_iff _ _
example : tests check_41c80db29a2b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第五条（节选）　市、县（市、区）城市市容和环境卫生行政主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_c7acdcf67786_5 : Rule := ⟨.direct, "市、县（市、区）城市市容和环境卫生行政主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_c7acdcf67786_5 (x : Record) :
    assess check_c7acdcf67786_5 x = .missing ↔
      x.inScope check_c7acdcf67786_5.office check_c7acdcf67786_5.matter = .yes ∧
      allocation check_c7acdcf67786_5 x = .yes ∧ x.performed check_c7acdcf67786_5.office check_c7acdcf67786_5.matter = .no :=
  missing_iff _ _
example : tests check_c7acdcf67786_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第四条（节选）　市、县（市）、区人民政府城市管理主管部门负责建筑垃圾管理工作。
直接负责事项
-/
def check_fc7c392e9bd1_4 : Rule := ⟨.direct, "市、县（市）、区人民政府城市管理主管部门", "建筑垃圾管理工作"⟩
theorem rule_fc7c392e9bd1_4 (x : Record) :
    assess check_fc7c392e9bd1_4 x = .missing ↔
      x.inScope check_fc7c392e9bd1_4.office check_fc7c392e9bd1_4.matter = .yes ∧
      allocation check_fc7c392e9bd1_4 x = .yes ∧ x.performed check_fc7c392e9bd1_4.office check_fc7c392e9bd1_4.matter = .no :=
  missing_iff _ _
example : tests check_fc7c392e9bd1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三条（节选）　市城市绿化行政主管部门负责本市城市绿化工作。
直接负责事项
-/
def check_bb090d543ca6_3 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市城市绿化工作"⟩
theorem rule_bb090d543ca6_3 (x : Record) :
    assess check_bb090d543ca6_3 x = .missing ↔
      x.inScope check_bb090d543ca6_3.office check_bb090d543ca6_3.matter = .yes ∧
      allocation check_bb090d543ca6_3 x = .yes ∧ x.performed check_bb090d543ca6_3.office check_bb090d543ca6_3.matter = .no :=
  missing_iff _ _
example : tests check_bb090d543ca6_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第五条（节选）　市城市管理行政主管部门负责户外广告设置的监督管理工作。
直接负责事项
-/
def check_fc66f68e80e6_5 : Rule := ⟨.direct, "市城市管理行政主管部门", "户外广告设置的监督管理工作"⟩
theorem rule_fc66f68e80e6_5 (x : Record) :
    assess check_fc66f68e80e6_5 x = .missing ↔
      x.inScope check_fc66f68e80e6_5.office check_fc66f68e80e6_5.matter = .yes ∧
      allocation check_fc66f68e80e6_5 x = .yes ∧ x.performed check_fc66f68e80e6_5.office check_fc66f68e80e6_5.matter = .no :=
  missing_iff _ _
example : tests check_fc66f68e80e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第五条（节选）　政务服务部门按照各自职责做好政务服务工作。
职责分工事项
-/
def check_2ddb49be5c22_5 : Rule := ⟨.allocated, "政务服务部门", "做好政务服务工作"⟩
theorem rule_2ddb49be5c22_5 (x : Record) :
    assess check_2ddb49be5c22_5 x = .missing ↔
      x.inScope check_2ddb49be5c22_5.office check_2ddb49be5c22_5.matter = .yes ∧
      allocation check_2ddb49be5c22_5 x = .yes ∧ x.performed check_2ddb49be5c22_5.office check_2ddb49be5c22_5.matter = .no :=
  missing_iff _ _
example : tests check_2ddb49be5c22_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第五条（节选）　发展改革、公安、财政、自然资源和规划、林业、生态环境、住房城乡建设、城市管理、农业农村、文化和旅游、应急管理等部门应当按照各自职责，做好河道保护与管理的相关工作。
职责分工事项
-/
def check_1804721f0bae_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、林业、生态环境、住房城乡建设、城市管理、农业农村、文化和旅游、应急管理等部门", "做好河道保护与管理的相关工作"⟩
theorem rule_1804721f0bae_5 (x : Record) :
    assess check_1804721f0bae_5 x = .missing ↔
      x.inScope check_1804721f0bae_5.office check_1804721f0bae_5.matter = .yes ∧
      allocation check_1804721f0bae_5 x = .yes ∧ x.performed check_1804721f0bae_5.office check_1804721f0bae_5.matter = .no :=
  missing_iff _ _
example : tests check_1804721f0bae_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
