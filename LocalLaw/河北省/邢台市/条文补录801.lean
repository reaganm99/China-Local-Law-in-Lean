import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第六条（节选）　市、县级人民政府财政、生态环境、民族宗教、农业农村、应急管理、交通、水利、消防救援、城市管理综合执法、自然资源和规划等有关部门应当按照各自职责，做好传统村落保护相关工作。
职责分工事项
-/
def check_4c5890a747ac_6 : Rule := ⟨.allocated, "市、县级人民政府财政、生态环境、民族宗教、农业农村、应急管理、交通、水利、消防救援、城市管理综合执法、自然资源和规划等有关部门", "做好传统村落保护相关工作"⟩
theorem rule_4c5890a747ac_6 (x : Record) :
    assess check_4c5890a747ac_6 x = .missing ↔
      x.inScope check_4c5890a747ac_6.office check_4c5890a747ac_6.matter = .yes ∧
      allocation check_4c5890a747ac_6 x = .yes ∧ x.performed check_4c5890a747ac_6.office check_4c5890a747ac_6.matter = .no :=
  missing_iff _ _
example : tests check_4c5890a747ac_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第五条（节选）　市、县级人民政府文化广电和旅游主管部门负责本行政区域内有关的文物、非物质文化遗产等保护工作。
直接负责事项
-/
def check_30d470be526d_5 : Rule := ⟨.direct, "市、县级人民政府文化广电和旅游主管部门", "本行政区域内有关的文物、非物质文化遗产等保护工作"⟩
theorem rule_30d470be526d_5 (x : Record) :
    assess check_30d470be526d_5 x = .missing ↔
      x.inScope check_30d470be526d_5.office check_30d470be526d_5.matter = .yes ∧
      allocation check_30d470be526d_5 x = .yes ∧ x.performed check_30d470be526d_5.office check_30d470be526d_5.matter = .no :=
  missing_iff _ _
example : tests check_30d470be526d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第五条（节选）　县级人民政府环境卫生行政主管部门负责本行政区域内城乡生活垃圾的管理工作。
直接负责事项
-/
def check_46c7c08395e7_5 : Rule := ⟨.direct, "县级人民政府环境卫生行政主管部门", "本行政区域内城乡生活垃圾的管理工作"⟩
theorem rule_46c7c08395e7_5 (x : Record) :
    assess check_46c7c08395e7_5 x = .missing ↔
      x.inScope check_46c7c08395e7_5.office check_46c7c08395e7_5.matter = .yes ∧
      allocation check_46c7c08395e7_5 x = .yes ∧ x.performed check_46c7c08395e7_5.office check_46c7c08395e7_5.matter = .no :=
  missing_iff _ _
example : tests check_46c7c08395e7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十三条（节选）　县级人民政府负责对农村生活垃圾处理的经费保障。
直接负责事项
-/
def check_46c7c08395e7_23 : Rule := ⟨.direct, "县级人民政府", "对农村生活垃圾处理的经费保障"⟩
theorem rule_46c7c08395e7_23 (x : Record) :
    assess check_46c7c08395e7_23 x = .missing ↔
      x.inScope check_46c7c08395e7_23.office check_46c7c08395e7_23.matter = .yes ∧
      allocation check_46c7c08395e7_23 x = .yes ∧ x.performed check_46c7c08395e7_23.office check_46c7c08395e7_23.matter = .no :=
  missing_iff _ _
example : tests check_46c7c08395e7_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第五条（节选）　市、县级人民政府城市管理综合行政执法部门负责本行政区域的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_b29cbe1416e3_5 : Rule := ⟨.direct, "市、县级人民政府城市管理综合行政执法部门", "本行政区域的城市市容和环境卫生管理工作"⟩
theorem rule_b29cbe1416e3_5 (x : Record) :
    assess check_b29cbe1416e3_5 x = .missing ↔
      x.inScope check_b29cbe1416e3_5.office check_b29cbe1416e3_5.matter = .yes ∧
      allocation check_b29cbe1416e3_5 x = .yes ∧ x.performed check_b29cbe1416e3_5.office check_b29cbe1416e3_5.matter = .no :=
  missing_iff _ _
example : tests check_b29cbe1416e3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第五条（节选）　市、县级人民政府发展和改革、工业和信息化、自然资源和规划、行政审批、交通运输、市场监管、公安等部门在各自职责范围内对工业企业大气污染防治实施监督管理。
职责分工事项
-/
def check_f05aa59b9a07_5 : Rule := ⟨.allocated, "市、县级人民政府发展和改革、工业和信息化、自然资源和规划、行政审批、交通运输、市场监管、公安等部门", "对工业企业大气污染防治实施监督管理"⟩
theorem rule_f05aa59b9a07_5 (x : Record) :
    assess check_f05aa59b9a07_5 x = .missing ↔
      x.inScope check_f05aa59b9a07_5.office check_f05aa59b9a07_5.matter = .yes ∧
      allocation check_f05aa59b9a07_5 x = .yes ∧ x.performed check_f05aa59b9a07_5.office check_f05aa59b9a07_5.matter = .no :=
  missing_iff _ _
example : tests check_f05aa59b9a07_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第五条（节选）　市、县级人民政府负责本行政区域内工业遗产的保护与利用工作。
直接负责事项
-/
def check_fe9b8ebaac3c_5 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内工业遗产的保护与利用工作"⟩
theorem rule_fe9b8ebaac3c_5 (x : Record) :
    assess check_fe9b8ebaac3c_5 x = .missing ↔
      x.inScope check_fe9b8ebaac3c_5.office check_fe9b8ebaac3c_5.matter = .yes ∧
      allocation check_fe9b8ebaac3c_5 x = .yes ∧ x.performed check_fe9b8ebaac3c_5.office check_fe9b8ebaac3c_5.matter = .no :=
  missing_iff _ _
example : tests check_fe9b8ebaac3c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第四条（节选）　市邮政管理部门负责全市快递业的发展促进和监督管理工作。
直接负责事项
-/
def check_34e1cbc683f0_4 : Rule := ⟨.direct, "市邮政管理部门", "全市快递业的发展促进和监督管理工作"⟩
theorem rule_34e1cbc683f0_4 (x : Record) :
    assess check_34e1cbc683f0_4 x = .missing ↔
      x.inScope check_34e1cbc683f0_4.office check_34e1cbc683f0_4.matter = .yes ∧
      allocation check_34e1cbc683f0_4 x = .yes ∧ x.performed check_34e1cbc683f0_4.office check_34e1cbc683f0_4.matter = .no :=
  missing_iff _ _
example : tests check_34e1cbc683f0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第六条（节选）　市、县级人民政府政务服务管理部门负责统筹、协调、指导和监督本行政区域的政务服务工作。
直接负责事项
-/
def check_f181d0377f91_6 : Rule := ⟨.direct, "市、县级人民政府政务服务管理部门", "统筹、协调、指导和监督本行政区域的政务服务工作"⟩
theorem rule_f181d0377f91_6 (x : Record) :
    assess check_f181d0377f91_6 x = .missing ↔
      x.inScope check_f181d0377f91_6.office check_f181d0377f91_6.matter = .yes ∧
      allocation check_f181d0377f91_6 x = .yes ∧ x.performed check_f181d0377f91_6.office check_f181d0377f91_6.matter = .no :=
  missing_iff _ _
example : tests check_f181d0377f91_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第十二条（节选）　县级人民政府行政许可部门负责上述河道的支流河道及县管河道的许可。
直接负责事项
-/
def check_f451e0e16617_12 : Rule := ⟨.direct, "县级人民政府行政许可部门", "上述河道的支流河道及县管河道的许可"⟩
theorem rule_f451e0e16617_12 (x : Record) :
    assess check_f451e0e16617_12 x = .missing ↔
      x.inScope check_f451e0e16617_12.office check_f451e0e16617_12.matter = .yes ∧
      allocation check_f451e0e16617_12 x = .yes ∧ x.performed check_f451e0e16617_12.office check_f451e0e16617_12.matter = .no :=
  missing_iff _ _
example : tests check_f451e0e16617_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第六条（节选）　市和相关县级人民政府文化和旅游主管部门负责本行政区域内的邢窑文化保护传承利用工作。
直接负责事项
-/
def check_fe77a4f81f68_6 : Rule := ⟨.direct, "市和相关县级人民政府文化和旅游主管部门", "本行政区域内的邢窑文化保护传承利用工作"⟩
theorem rule_fe77a4f81f68_6 (x : Record) :
    assess check_fe77a4f81f68_6 x = .missing ↔
      x.inScope check_fe77a4f81f68_6.office check_fe77a4f81f68_6.matter = .yes ∧
      allocation check_fe77a4f81f68_6 x = .yes ∧ x.performed check_fe77a4f81f68_6.office check_fe77a4f81f68_6.matter = .no :=
  missing_iff _ _
example : tests check_fe77a4f81f68_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
