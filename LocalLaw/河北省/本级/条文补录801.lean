import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十六条（节选）　应急管理部门负责对塞罕坝机械林场以及周边区域消防工作的监督管理,依据职责对消防工作加强组织协调,指导协调塞罕坝森林草原火灾防治、火情监测预警和火灾扑救专业应急救援力量建设工作。
直接负责事项
-/
def check_53829ec33b70_16 : Rule := ⟨.direct, "应急管理部门", "对塞罕坝机械林场以及周边区域消防工作的监督管理,依据职责对消防工作加强组织协调,指导协调塞罕坝森林草原火灾防治、火情监测预警和火灾扑救专业应急救援力量建设工作"⟩
theorem rule_53829ec33b70_16 (x : Record) :
    assess check_53829ec33b70_16 x = .missing ↔
      x.inScope check_53829ec33b70_16.office check_53829ec33b70_16.matter = .yes ∧
      allocation check_53829ec33b70_16 x = .yes ∧ x.performed check_53829ec33b70_16.office check_53829ec33b70_16.matter = .no :=
  missing_iff _ _
example : tests check_53829ec33b70_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第二十一条（节选）　省、设区的市人民政府管理专利工作的部门负责处理本行政区域内的专利侵权纠纷。
直接负责事项
-/
def check_d0d27f7af7c3_21 : Rule := ⟨.direct, "省、设区的市人民政府管理专利工作的部门", "处理本行政区域内的专利侵权纠纷"⟩
theorem rule_d0d27f7af7c3_21 (x : Record) :
    assess check_d0d27f7af7c3_21 x = .missing ↔
      x.inScope check_d0d27f7af7c3_21.office check_d0d27f7af7c3_21.matter = .yes ∧
      allocation check_d0d27f7af7c3_21 x = .yes ∧ x.performed check_d0d27f7af7c3_21.office check_d0d27f7af7c3_21.matter = .no :=
  missing_iff _ _
example : tests check_d0d27f7af7c3_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第七条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_8d090338a9f8_7 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_8d090338a9f8_7 (x : Record) :
    assess check_8d090338a9f8_7 x = .missing ↔
      x.inScope check_8d090338a9f8_7.office check_8d090338a9f8_7.matter = .yes ∧
      allocation check_8d090338a9f8_7 x = .yes ∧ x.performed check_8d090338a9f8_7.office check_8d090338a9f8_7.matter = .no :=
  missing_iff _ _
example : tests check_8d090338a9f8_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第四条（节选）　县级以上人民政府发展改革、财政、住房城乡建设、农业农村、林业草原、水利、自然资源、商务、卫生健康等部门按照各自的职责，做好乡村环境保护和治理工作。
职责分工事项
-/
def check_7b6cd4d00a7e_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、住房城乡建设、农业农村、林业草原、水利、自然资源、商务、卫生健康等部门", "做好乡村环境保护和治理工作"⟩
theorem rule_7b6cd4d00a7e_4 (x : Record) :
    assess check_7b6cd4d00a7e_4 x = .missing ↔
      x.inScope check_7b6cd4d00a7e_4.office check_7b6cd4d00a7e_4.matter = .yes ∧
      allocation check_7b6cd4d00a7e_4 x = .yes ∧ x.performed check_7b6cd4d00a7e_4.office check_7b6cd4d00a7e_4.matter = .no :=
  missing_iff _ _
example : tests check_7b6cd4d00a7e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障主管部门负责本行政区域人力资源市场的管理工作。
直接负责事项
-/
def check_5e84e09d7002_5 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障主管部门", "本行政区域人力资源市场的管理工作"⟩
theorem rule_5e84e09d7002_5 (x : Record) :
    assess check_5e84e09d7002_5 x = .missing ↔
      x.inScope check_5e84e09d7002_5.office check_5e84e09d7002_5.matter = .yes ∧
      allocation check_5e84e09d7002_5 x = .yes ∧ x.performed check_5e84e09d7002_5.office check_5e84e09d7002_5.matter = .no :=
  missing_iff _ _
example : tests check_5e84e09d7002_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第三条（节选）　省人民代表大会监察和司法委员会负责监督司法机关工作的组织实施。
直接负责事项
-/
def check_65abac0ec069_3 : Rule := ⟨.direct, "省人民代表大会监察和司法委员会", "监督司法机关工作的组织实施"⟩
theorem rule_65abac0ec069_3 (x : Record) :
    assess check_65abac0ec069_3 x = .missing ↔
      x.inScope check_65abac0ec069_3.office check_65abac0ec069_3.matter = .yes ∧
      allocation check_65abac0ec069_3 x = .yes ∧ x.performed check_65abac0ec069_3.office check_65abac0ec069_3.matter = .no :=
  missing_iff _ _
example : tests check_65abac0ec069_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第五条（节选）　县级以上人民政府人民防空主管部门负责本行政区域内人民防空工程维护与使用的监督管理。
直接负责事项
-/
def check_a0f76a8a81c4_5 : Rule := ⟨.direct, "县级以上人民政府人民防空主管部门", "本行政区域内人民防空工程维护与使用的监督管理"⟩
theorem rule_a0f76a8a81c4_5 (x : Record) :
    assess check_a0f76a8a81c4_5 x = .missing ↔
      x.inScope check_a0f76a8a81c4_5.office check_a0f76a8a81c4_5.matter = .yes ∧
      allocation check_a0f76a8a81c4_5 x = .yes ∧ x.performed check_a0f76a8a81c4_5.office check_a0f76a8a81c4_5.matter = .no :=
  missing_iff _ _
example : tests check_a0f76a8a81c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第五条（节选）　县级以上人民政府财政、市场监管等有关部门在各自职责范围内，做好价格监督检查的相关工作。
职责分工事项
-/
def check_5c978e7381f0_5 : Rule := ⟨.allocated, "县级以上人民政府财政、市场监管等有关部门", "做好价格监督检查的相关工作"⟩
theorem rule_5c978e7381f0_5 (x : Record) :
    assess check_5c978e7381f0_5 x = .missing ↔
      x.inScope check_5c978e7381f0_5.office check_5c978e7381f0_5.matter = .yes ∧
      allocation check_5c978e7381f0_5 x = .yes ∧ x.performed check_5c978e7381f0_5.office check_5c978e7381f0_5.matter = .no :=
  missing_iff _ _
example : tests check_5c978e7381f0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第五条（节选）　县级以上人民政府体育行政主管部门负责本行政区域内体育设施的建设和使用管理工作。
直接负责事项
-/
def check_d0ae82183e88_5 : Rule := ⟨.direct, "县级以上人民政府体育行政主管部门", "本行政区域内体育设施的建设和使用管理工作"⟩
theorem rule_d0ae82183e88_5 (x : Record) :
    assess check_d0ae82183e88_5 x = .missing ↔
      x.inScope check_d0ae82183e88_5.office check_d0ae82183e88_5.matter = .yes ∧
      allocation check_d0ae82183e88_5 x = .yes ∧ x.performed check_d0ae82183e88_5.office check_d0ae82183e88_5.matter = .no :=
  missing_iff _ _
example : tests check_d0ae82183e88_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门负责全省供热用热工作的指导和监督管理。
直接负责事项
-/
def check_cd7fc4f3f073_4 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省供热用热工作的指导和监督管理"⟩
theorem rule_cd7fc4f3f073_4 (x : Record) :
    assess check_cd7fc4f3f073_4 x = .missing ↔
      x.inScope check_cd7fc4f3f073_4.office check_cd7fc4f3f073_4.matter = .yes ∧
      allocation check_cd7fc4f3f073_4 x = .yes ∧ x.performed check_cd7fc4f3f073_4.office check_cd7fc4f3f073_4.matter = .no :=
  missing_iff _ _
example : tests check_cd7fc4f3f073_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第五条（节选）　县级以上人民政府负责指导和协调本行政区域内的企业技术创新工作。
直接负责事项
-/
def check_7f143edc13b5_5 : Rule := ⟨.direct, "县级以上人民政府", "指导和协调本行政区域内的企业技术创新工作"⟩
theorem rule_7f143edc13b5_5 (x : Record) :
    assess check_7f143edc13b5_5 x = .missing ↔
      x.inScope check_7f143edc13b5_5.office check_7f143edc13b5_5.matter = .yes ∧
      allocation check_7f143edc13b5_5 x = .yes ∧ x.performed check_7f143edc13b5_5.office check_7f143edc13b5_5.matter = .no :=
  missing_iff _ _
example : tests check_7f143edc13b5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内绿色建筑活动的指导和监督管理。
直接负责事项
-/
def check_a3771ea957b4_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域内绿色建筑活动的指导和监督管理"⟩
theorem rule_a3771ea957b4_5 (x : Record) :
    assess check_a3771ea957b4_5 x = .missing ↔
      x.inScope check_a3771ea957b4_5.office check_a3771ea957b4_5.matter = .yes ∧
      allocation check_a3771ea957b4_5 x = .yes ∧ x.performed check_a3771ea957b4_5.office check_a3771ea957b4_5.matter = .no :=
  missing_iff _ _
example : tests check_a3771ea957b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第六条（节选）　县级以上人民政府体育主管部门负责本行政区域内的全民健身工作。
直接负责事项
-/
def check_0ddd2fef7141_6 : Rule := ⟨.direct, "县级以上人民政府体育主管部门", "本行政区域内的全民健身工作"⟩
theorem rule_0ddd2fef7141_6 (x : Record) :
    assess check_0ddd2fef7141_6 x = .missing ↔
      x.inScope check_0ddd2fef7141_6.office check_0ddd2fef7141_6.matter = .yes ∧
      allocation check_0ddd2fef7141_6 x = .yes ∧ x.performed check_0ddd2fef7141_6.office check_0ddd2fef7141_6.matter = .no :=
  missing_iff _ _
example : tests check_0ddd2fef7141_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第七条（节选）　县级以上人民政府公安机关负责辅警管理工作。
直接负责事项
-/
def check_b4cb86695b0f_7 : Rule := ⟨.direct, "县级以上人民政府公安机关", "辅警管理工作"⟩
theorem rule_b4cb86695b0f_7 (x : Record) :
    assess check_b4cb86695b0f_7 x = .missing ↔
      x.inScope check_b4cb86695b0f_7.office check_b4cb86695b0f_7.matter = .yes ∧
      allocation check_b4cb86695b0f_7 x = .yes ∧ x.performed check_b4cb86695b0f_7.office check_b4cb86695b0f_7.matter = .no :=
  missing_iff _ _
example : tests check_b4cb86695b0f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第五条（节选）　县级以上人民政府卫生健康部门负责统筹推进医养结合和老年人健康服务工作；
直接负责事项
-/
def check_12d8829bab6e_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康部门", "统筹推进医养结合和老年人健康服务工作"⟩
theorem rule_12d8829bab6e_5 (x : Record) :
    assess check_12d8829bab6e_5 x = .missing ↔
      x.inScope check_12d8829bab6e_5.office check_12d8829bab6e_5.matter = .yes ∧
      allocation check_12d8829bab6e_5 x = .yes ∧ x.performed check_12d8829bab6e_5.office check_12d8829bab6e_5.matter = .no :=
  missing_iff _ _
example : tests check_12d8829bab6e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第五条（节选）　县级以上人民政府农业机械主管部门负责本行政区域的农业机械化促进和农业机械管理工作。
直接负责事项
-/
def check_f7dd40b06231_5 : Rule := ⟨.direct, "县级以上人民政府农业机械主管部门", "本行政区域的农业机械化促进和农业机械管理工作"⟩
theorem rule_f7dd40b06231_5 (x : Record) :
    assess check_f7dd40b06231_5 x = .missing ↔
      x.inScope check_f7dd40b06231_5.office check_f7dd40b06231_5.matter = .yes ∧
      allocation check_f7dd40b06231_5 x = .yes ∧ x.performed check_f7dd40b06231_5.office check_f7dd40b06231_5.matter = .no :=
  missing_iff _ _
example : tests check_f7dd40b06231_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府农业机械主管部门负责监督本行政区域内牌证和有关操作证件的发放工作。
直接负责事项
-/
def check_f7dd40b06231_33 : Rule := ⟨.direct, "设区的市、县（市、区）人民政府农业机械主管部门", "监督本行政区域内牌证和有关操作证件的发放工作"⟩
theorem rule_f7dd40b06231_33 (x : Record) :
    assess check_f7dd40b06231_33 x = .missing ↔
      x.inScope check_f7dd40b06231_33.office check_f7dd40b06231_33.matter = .yes ∧
      allocation check_f7dd40b06231_33 x = .yes ∧ x.performed check_f7dd40b06231_33.office check_f7dd40b06231_33.matter = .no :=
  missing_iff _ _
example : tests check_f7dd40b06231_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四条（节选）　县级以上人民政府农业、林业等农村土地承包管理部门按照各自职责，负责本行政区域内农村土地承包及承包合同管理工作。
职责分工事项
-/
def check_178af47c225c_4 : Rule := ⟨.allocated, "县级以上人民政府农业、林业等农村土地承包管理部门", "负责本行政区域内农村土地承包及承包合同管理工作"⟩
theorem rule_178af47c225c_4 (x : Record) :
    assess check_178af47c225c_4 x = .missing ↔
      x.inScope check_178af47c225c_4.office check_178af47c225c_4.matter = .yes ∧
      allocation check_178af47c225c_4 x = .yes ∧ x.performed check_178af47c225c_4.office check_178af47c225c_4.matter = .no :=
  missing_iff _ _
example : tests check_178af47c225c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第五条（节选）　县级以上人民政府农业（农经）行政主管部门（以下统称农业行政主管部门）和乡（镇）人民政府负责对本行政区域内的农村集体资产管理工作进行统一指导和监督。
直接负责事项
-/
def check_42084d06dd79_5 : Rule := ⟨.direct, "县级以上人民政府农业（农经）行政主管部门（以下统称农业行政主管部门）和乡（镇）人民政府", "对本行政区域内的农村集体资产管理工作进行统一指导和监督"⟩
theorem rule_42084d06dd79_5 (x : Record) :
    assess check_42084d06dd79_5 x = .missing ↔
      x.inScope check_42084d06dd79_5.office check_42084d06dd79_5.matter = .yes ∧
      allocation check_42084d06dd79_5 x = .yes ∧ x.performed check_42084d06dd79_5.office check_42084d06dd79_5.matter = .no :=
  missing_iff _ _
example : tests check_42084d06dd79_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第五条（节选）　省人民政府农村工作部门负责全省农民合作社建设与发展的指导、扶持和服务工作。
直接负责事项
-/
def check_93c79d4d222c_5 : Rule := ⟨.direct, "省人民政府农村工作部门", "全省农民合作社建设与发展的指导、扶持和服务工作"⟩
theorem rule_93c79d4d222c_5 (x : Record) :
    assess check_93c79d4d222c_5 x = .missing ↔
      x.inScope check_93c79d4d222c_5.office check_93c79d4d222c_5.matter = .yes ∧
      allocation check_93c79d4d222c_5 x = .yes ∧ x.performed check_93c79d4d222c_5.office check_93c79d4d222c_5.matter = .no :=
  missing_iff _ _
example : tests check_93c79d4d222c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第五条（节选）　县级以上人民政府有关部门在各自的职责范围内，做好有关的劳动和社会保障监察工作。
职责分工事项
-/
def check_d625ad9909b8_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好有关的劳动和社会保障监察工作"⟩
theorem rule_d625ad9909b8_5 (x : Record) :
    assess check_d625ad9909b8_5 x = .missing ↔
      x.inScope check_d625ad9909b8_5.office check_d625ad9909b8_5.matter = .yes ∧
      allocation check_d625ad9909b8_5 x = .yes ∧ x.performed check_d625ad9909b8_5.office check_d625ad9909b8_5.matter = .no :=
  missing_iff _ _
example : tests check_d625ad9909b8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五条（节选）　保险监督管理机构负责对保险机构开展医疗责任保险和医疗意外保险等业务的监督管理。
直接负责事项
-/
def check_fe38963de0b1_5 : Rule := ⟨.direct, "保险监督管理机构", "对保险机构开展医疗责任保险和医疗意外保险等业务的监督管理"⟩
theorem rule_fe38963de0b1_5 (x : Record) :
    assess check_fe38963de0b1_5 x = .missing ↔
      x.inScope check_fe38963de0b1_5.office check_fe38963de0b1_5.matter = .yes ∧
      allocation check_fe38963de0b1_5 x = .yes ∧ x.performed check_fe38963de0b1_5.office check_fe38963de0b1_5.matter = .no :=
  missing_iff _ _
example : tests check_fe38963de0b1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第五条（节选）　省人民政府水行政主管部门负责配套工程运行安全的监督管理和供水统一调度工作。
直接负责事项
-/
def check_2d3df403292f_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "配套工程运行安全的监督管理和供水统一调度工作"⟩
theorem rule_2d3df403292f_5 (x : Record) :
    assess check_2d3df403292f_5 x = .missing ↔
      x.inScope check_2d3df403292f_5.office check_2d3df403292f_5.matter = .yes ∧
      allocation check_2d3df403292f_5 x = .yes ∧ x.performed check_2d3df403292f_5.office check_2d3df403292f_5.matter = .no :=
  missing_iff _ _
example : tests check_2d3df403292f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第六条（节选）　生态环境、工业和信息化、自然资源、财政、农业农村、商务、住房和城乡建设、市场监督管理、科学技术等有关主管部门和水行政主管部门按照各自的职责，负责发展循环经济的相关监督管理工作。
职责分工事项
-/
def check_7403c2f65118_6 : Rule := ⟨.allocated, "生态环境、工业和信息化、自然资源、财政、农业农村、商务、住房和城乡建设、市场监督管理、科学技术等有关主管部门和水行政主管部门", "负责发展循环经济的相关监督管理工作"⟩
theorem rule_7403c2f65118_6 (x : Record) :
    assess check_7403c2f65118_6 x = .missing ↔
      x.inScope check_7403c2f65118_6.office check_7403c2f65118_6.matter = .yes ∧
      allocation check_7403c2f65118_6 x = .yes ∧ x.performed check_7403c2f65118_6.office check_7403c2f65118_6.matter = .no :=
  missing_iff _ _
example : tests check_7403c2f65118_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第十三条（节选）　县级以上人民政府发展改革部门、生态环境主管部门和水行政主管部门应当按照各自的职责，对重点管理单位的总量控制指标落实情况实施重点监督管理。
职责分工事项
-/
def check_7403c2f65118_13 : Rule := ⟨.allocated, "县级以上人民政府发展改革部门、生态环境主管部门和水行政主管部门", "对重点管理单位的总量控制指标落实情况实施重点监督管理"⟩
theorem rule_7403c2f65118_13 (x : Record) :
    assess check_7403c2f65118_13 x = .missing ↔
      x.inScope check_7403c2f65118_13.office check_7403c2f65118_13.matter = .yes ∧
      allocation check_7403c2f65118_13 x = .yes ∧ x.performed check_7403c2f65118_13.office check_7403c2f65118_13.matter = .no :=
  missing_iff _ _
example : tests check_7403c2f65118_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第五条（节选）　设区的市和县、市、区人民政府技术监督部门负责本行政区域内商品条码的日常管理工作。
直接负责事项
-/
def check_a64179e8574b_5 : Rule := ⟨.direct, "设区的市和县、市、区人民政府技术监督部门", "本行政区域内商品条码的日常管理工作"⟩
theorem rule_a64179e8574b_5 (x : Record) :
    assess check_a64179e8574b_5 x = .missing ↔
      x.inScope check_a64179e8574b_5.office check_a64179e8574b_5.matter = .yes ∧
      allocation check_a64179e8574b_5 x = .yes ∧ x.performed check_a64179e8574b_5.office check_a64179e8574b_5.matter = .no :=
  missing_iff _ _
example : tests check_a64179e8574b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十五条（节选）　卫生健康、生态环境、交通运输等主管部门应当在各自职责范围内加强对医疗废物收集、贮存、运输、处置的监督管理。
职责分工事项
-/
def check_9283ed4b6456_55 : Rule := ⟨.allocated, "卫生健康、生态环境、交通运输等主管部门", "加强对医疗废物收集、贮存、运输、处置的监督管理"⟩
theorem rule_9283ed4b6456_55 (x : Record) :
    assess check_9283ed4b6456_55 x = .missing ↔
      x.inScope check_9283ed4b6456_55.office check_9283ed4b6456_55.matter = .yes ∧
      allocation check_9283ed4b6456_55 x = .yes ∧ x.performed check_9283ed4b6456_55.office check_9283ed4b6456_55.matter = .no :=
  missing_iff _ _
example : tests check_9283ed4b6456_55 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第五条（节选）　县级以上人民政府发展和改革、国土资源、环境保护、住房和城乡建设、农业、林业、水利、科学技术等行政主管部门应当在各自的职责范围内，做好国土保护和治理工作。
职责分工事项
-/
def check_205d0eab00a0_5 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、国土资源、环境保护、住房和城乡建设、农业、林业、水利、科学技术等行政主管部门", "做好国土保护和治理工作"⟩
theorem rule_205d0eab00a0_5 (x : Record) :
    assess check_205d0eab00a0_5 x = .missing ↔
      x.inScope check_205d0eab00a0_5.office check_205d0eab00a0_5.matter = .yes ∧
      allocation check_205d0eab00a0_5 x = .yes ∧ x.performed check_205d0eab00a0_5.office check_205d0eab00a0_5.matter = .no :=
  missing_iff _ _
example : tests check_205d0eab00a0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十八条（节选）　省人大常委会代表工作部门负责联系代表的日常工作。
直接负责事项
-/
def check_595d2e57a812_18 : Rule := ⟨.direct, "省人大常委会代表工作部门", "联系代表的日常工作"⟩
theorem rule_595d2e57a812_18 (x : Record) :
    assess check_595d2e57a812_18 x = .missing ↔
      x.inScope check_595d2e57a812_18.office check_595d2e57a812_18.matter = .yes ∧
      allocation check_595d2e57a812_18 x = .yes ∧ x.performed check_595d2e57a812_18.office check_595d2e57a812_18.matter = .no :=
  missing_iff _ _
example : tests check_595d2e57a812_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第五条（节选）　省人民政府负责计划的编制和执行。
直接负责事项
-/
def check_d0deee9a156b_5 : Rule := ⟨.direct, "省人民政府", "计划的编制和执行"⟩
theorem rule_d0deee9a156b_5 (x : Record) :
    assess check_d0deee9a156b_5 x = .missing ↔
      x.inScope check_d0deee9a156b_5.office check_d0deee9a156b_5.matter = .yes ∧
      allocation check_d0deee9a156b_5 x = .yes ∧ x.performed check_d0deee9a156b_5.office check_d0deee9a156b_5.matter = .no :=
  missing_iff _ _
example : tests check_d0deee9a156b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自的职责范围内，做好本行政区域内土地管理和监督有关工作。
职责分工事项
-/
def check_ee9f3207d4c1_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好本行政区域内土地管理和监督有关工作"⟩
theorem rule_ee9f3207d4c1_5 (x : Record) :
    assess check_ee9f3207d4c1_5 x = .missing ↔
      x.inScope check_ee9f3207d4c1_5.office check_ee9f3207d4c1_5.matter = .yes ∧
      allocation check_ee9f3207d4c1_5 x = .yes ∧ x.performed check_ee9f3207d4c1_5.office check_ee9f3207d4c1_5.matter = .no :=
  missing_iff _ _
example : tests check_ee9f3207d4c1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六十一条（节选）　县级以上人民政府公安、发展改革、住房城乡建设、生态环境、交通运输、林业和草原、水利、农业农村、金融等有关部门应当按照各自职责，落实共同责任。
职责分工事项
-/
def check_ee9f3207d4c1_61 : Rule := ⟨.allocated, "县级以上人民政府公安、发展改革、住房城乡建设、生态环境、交通运输、林业和草原、水利、农业农村、金融等有关部门", "落实共同责任"⟩
theorem rule_ee9f3207d4c1_61 (x : Record) :
    assess check_ee9f3207d4c1_61 x = .missing ↔
      x.inScope check_ee9f3207d4c1_61.office check_ee9f3207d4c1_61.matter = .yes ∧
      allocation check_ee9f3207d4c1_61 x = .yes ∧ x.performed check_ee9f3207d4c1_61.office check_ee9f3207d4c1_61.matter = .no :=
  missing_iff _ _
example : tests check_ee9f3207d4c1_61 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第四条（节选）　县级以上人民政府水行政主管部门负责本行政区域内地下水的统一管理和监督工作。
直接负责事项
-/
def check_128de23a49b2_4 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内地下水的统一管理和监督工作"⟩
theorem rule_128de23a49b2_4 (x : Record) :
    assess check_128de23a49b2_4 x = .missing ↔
      x.inScope check_128de23a49b2_4.office check_128de23a49b2_4.matter = .yes ∧
      allocation check_128de23a49b2_4 x = .yes ∧ x.performed check_128de23a49b2_4.office check_128de23a49b2_4.matter = .no :=
  missing_iff _ _
example : tests check_128de23a49b2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十二条（节选）　省人民代表大会专门委员会和常务委员会工作机构应当在各自职责范围内做好立法规划和立法计划项目相关工作。
职责分工事项
-/
def check_acb76ce5812d_12 : Rule := ⟨.allocated, "省人民代表大会专门委员会和常务委员会工作机构", "做好立法规划和立法计划项目相关工作"⟩
theorem rule_acb76ce5812d_12 (x : Record) :
    assess check_acb76ce5812d_12 x = .missing ↔
      x.inScope check_acb76ce5812d_12.office check_acb76ce5812d_12.matter = .yes ∧
      allocation check_acb76ce5812d_12 x = .yes ∧ x.performed check_acb76ce5812d_12.office check_acb76ce5812d_12.matter = .no :=
  missing_iff _ _
example : tests check_acb76ce5812d_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三条（节选）　县级以上人民政府发展改革、建设、财政、国土资源、水利、安全生产监督管理、公安等有关部门在各自的职责范围内，做好地方铁路管理的有关工作。
职责分工事项
-/
def check_7f664a7cd69b_3 : Rule := ⟨.allocated, "县级以上人民政府发展改革、建设、财政、国土资源、水利、安全生产监督管理、公安等有关部门", "做好地方铁路管理的有关工作"⟩
theorem rule_7f664a7cd69b_3 (x : Record) :
    assess check_7f664a7cd69b_3 x = .missing ↔
      x.inScope check_7f664a7cd69b_3.office check_7f664a7cd69b_3.matter = .yes ∧
      allocation check_7f664a7cd69b_3 x = .yes ∧ x.performed check_7f664a7cd69b_3.office check_7f664a7cd69b_3.matter = .no :=
  missing_iff _ _
example : tests check_7f664a7cd69b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第六条（节选）　县级以上人民政府地质矿产行政主管部门负责本行政区域内地热资源的统一管理工作。
直接负责事项
-/
def check_a3371e1abf57_6 : Rule := ⟨.direct, "县级以上人民政府地质矿产行政主管部门", "本行政区域内地热资源的统一管理工作"⟩
theorem rule_a3371e1abf57_6 (x : Record) :
    assess check_a3371e1abf57_6 x = .missing ↔
      x.inScope check_a3371e1abf57_6.office check_a3371e1abf57_6.matter = .yes ∧
      allocation check_a3371e1abf57_6 x = .yes ∧ x.performed check_a3371e1abf57_6.office check_a3371e1abf57_6.matter = .no :=
  missing_iff _ _
example : tests check_a3371e1abf57_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四条（节选）　县级以上人民政府地质矿产主管部门负责本行政区域内地质勘查的监督管理工作。
直接负责事项
-/
def check_edd9a7f1d50c_4 : Rule := ⟨.direct, "县级以上人民政府地质矿产主管部门", "本行政区域内地质勘查的监督管理工作"⟩
theorem rule_edd9a7f1d50c_4 (x : Record) :
    assess check_edd9a7f1d50c_4 x = .missing ↔
      x.inScope check_edd9a7f1d50c_4.office check_edd9a7f1d50c_4.matter = .yes ∧
      allocation check_edd9a7f1d50c_4 x = .yes ∧ x.performed check_edd9a7f1d50c_4.office check_edd9a7f1d50c_4.matter = .no :=
  missing_iff _ _
example : tests check_edd9a7f1d50c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第三条（节选）　县级以上人民政府地震工作主管部门负责本行政区域内地震安全性评价和抗震设防要求的监督管理工作。
直接负责事项
-/
def check_55fbc00c655a_3 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门", "本行政区域内地震安全性评价和抗震设防要求的监督管理工作"⟩
theorem rule_55fbc00c655a_3 (x : Record) :
    assess check_55fbc00c655a_3 x = .missing ↔
      x.inScope check_55fbc00c655a_3.office check_55fbc00c655a_3.matter = .yes ∧
      allocation check_55fbc00c655a_3 x = .yes ∧ x.performed check_55fbc00c655a_3.office check_55fbc00c655a_3.matter = .no :=
  missing_iff _ _
example : tests check_55fbc00c655a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第八条（节选）　省人民政府城乡规划主管部门负责全省的城乡规划管理工作。
直接负责事项
-/
def check_0713ee63705a_8 : Rule := ⟨.direct, "省人民政府城乡规划主管部门", "全省的城乡规划管理工作"⟩
theorem rule_0713ee63705a_8 (x : Record) :
    assess check_0713ee63705a_8 x = .missing ↔
      x.inScope check_0713ee63705a_8.office check_0713ee63705a_8.matter = .yes ∧
      allocation check_0713ee63705a_8 x = .yes ∧ x.performed check_0713ee63705a_8.office check_0713ee63705a_8.matter = .no :=
  missing_iff _ _
example : tests check_0713ee63705a_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责全省城市地下管网的规划、建设、运行维护及其信息档案管理等活动的指导监督工作。
直接负责事项
-/
def check_18369956bb4f_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省城市地下管网的规划、建设、运行维护及其信息档案管理等活动的指导监督工作"⟩
theorem rule_18369956bb4f_5 (x : Record) :
    assess check_18369956bb4f_5 x = .missing ↔
      x.inScope check_18369956bb4f_5.office check_18369956bb4f_5.matter = .yes ∧
      allocation check_18369956bb4f_5 x = .yes ∧ x.performed check_18369956bb4f_5.office check_18369956bb4f_5.matter = .no :=
  missing_iff _ _
example : tests check_18369956bb4f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第三条（节选）　省人民政府建设行政主管部门负责全省城市市容和环境卫生管理工作。
直接负责事项
-/
def check_204ded70c591_3 : Rule := ⟨.direct, "省人民政府建设行政主管部门", "全省城市市容和环境卫生管理工作"⟩
theorem rule_204ded70c591_3 (x : Record) :
    assess check_204ded70c591_3 x = .missing ↔
      x.inScope check_204ded70c591_3.office check_204ded70c591_3.matter = .yes ∧
      allocation check_204ded70c591_3 x = .yes ∧ x.performed check_204ded70c591_3.office check_204ded70c591_3.matter = .no :=
  missing_iff _ _
example : tests check_204ded70c591_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第三条（节选）　县级以上人民政府发展和改革、水利、林业、建设、规划、环境保护等部门按照各自职责，协助土地行政主管部门和农业行政主管部门做好基本农田保护工作。
职责分工事项
-/
def check_701435618c7e_3 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、水利、林业、建设、规划、环境保护等部门", "协助土地行政主管部门和农业行政主管部门做好基本农田保护工作"⟩
theorem rule_701435618c7e_3 (x : Record) :
    assess check_701435618c7e_3 x = .missing ↔
      x.inScope check_701435618c7e_3.office check_701435618c7e_3.matter = .yes ∧
      allocation check_701435618c7e_3 x = .yes ∧ x.performed check_701435618c7e_3.office check_701435618c7e_3.matter = .no :=
  missing_iff _ _
example : tests check_701435618c7e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第五条（节选）　县级以上人民政府负责见义勇为行为人的奖励和保护工作。
直接负责事项
-/
def check_98777e5c8912_5 : Rule := ⟨.direct, "县级以上人民政府", "见义勇为行为人的奖励和保护工作"⟩
theorem rule_98777e5c8912_5 (x : Record) :
    assess check_98777e5c8912_5 x = .missing ↔
      x.inScope check_98777e5c8912_5.office check_98777e5c8912_5.matter = .yes ∧
      allocation check_98777e5c8912_5 x = .yes ∧ x.performed check_98777e5c8912_5.office check_98777e5c8912_5.matter = .no :=
  missing_iff _ _
example : tests check_98777e5c8912_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十九条（节选）　应急管理部门负责危险化学品安全监督管理综合工作。
直接负责事项
-/
def check_e731cc5329d4_19 : Rule := ⟨.direct, "应急管理部门", "危险化学品安全监督管理综合工作"⟩
theorem rule_e731cc5329d4_19 (x : Record) :
    assess check_e731cc5329d4_19 x = .missing ↔
      x.inScope check_e731cc5329d4_19.office check_e731cc5329d4_19.matter = .yes ∧
      allocation check_e731cc5329d4_19 x = .yes ∧ x.performed check_e731cc5329d4_19.office check_e731cc5329d4_19.matter = .no :=
  missing_iff _ _
example : tests check_e731cc5329d4_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第六条（节选）　各级安全生产委员会负责统筹协调本行政区域内安全生产重大事项。
直接负责事项
-/
def check_16c5d607e5bb_6 : Rule := ⟨.direct, "各级安全生产委员会", "统筹协调本行政区域内安全生产重大事项"⟩
theorem rule_16c5d607e5bb_6 (x : Record) :
    assess check_16c5d607e5bb_6 x = .missing ↔
      x.inScope check_16c5d607e5bb_6.office check_16c5d607e5bb_6.matter = .yes ∧
      allocation check_16c5d607e5bb_6 x = .yes ∧ x.performed check_16c5d607e5bb_6.office check_16c5d607e5bb_6.matter = .no :=
  missing_iff _ _
example : tests check_16c5d607e5bb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第九条（节选）　省人民政府标准化行政主管部门负责安全生产省地方标准的立项、编号、对外通报和批准发布。
直接负责事项
-/
def check_16c5d607e5bb_9 : Rule := ⟨.direct, "省人民政府标准化行政主管部门", "安全生产省地方标准的立项、编号、对外通报和批准发布"⟩
theorem rule_16c5d607e5bb_9 (x : Record) :
    assess check_16c5d607e5bb_9 x = .missing ↔
      x.inScope check_16c5d607e5bb_9.office check_16c5d607e5bb_9.matter = .yes ∧
      allocation check_16c5d607e5bb_9 x = .yes ∧ x.performed check_16c5d607e5bb_9.office check_16c5d607e5bb_9.matter = .no :=
  missing_iff _ _
example : tests check_16c5d607e5bb_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自的职责范围内负责义务教育实施的有关工作。
职责分工事项
-/
def check_f9114d1f9da8_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责义务教育实施的有关工作"⟩
theorem rule_f9114d1f9da8_5 (x : Record) :
    assess check_f9114d1f9da8_5 x = .missing ↔
      x.inScope check_f9114d1f9da8_5.office check_f9114d1f9da8_5.matter = .yes ∧
      allocation check_f9114d1f9da8_5 x = .yes ∧ x.performed check_f9114d1f9da8_5.office check_f9114d1f9da8_5.matter = .no :=
  missing_iff _ _
example : tests check_f9114d1f9da8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三条（节选）　人民代表大会专门委员会或者常务委员会工作机构负责常务委员会监督工作的组织实施。
直接负责事项
-/
def check_8d5e0ad5b425_3 : Rule := ⟨.direct, "人民代表大会专门委员会或者常务委员会工作机构", "常务委员会监督工作的组织实施"⟩
theorem rule_8d5e0ad5b425_3 (x : Record) :
    assess check_8d5e0ad5b425_3 x = .missing ↔
      x.inScope check_8d5e0ad5b425_3.office check_8d5e0ad5b425_3.matter = .yes ∧
      allocation check_8d5e0ad5b425_3 x = .yes ∧ x.performed check_8d5e0ad5b425_3.office check_8d5e0ad5b425_3.matter = .no :=
  missing_iff _ _
example : tests check_8d5e0ad5b425_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第五条（节选）　县级以上人民政府语言文字工作主管部门负责本行政区域内国家通用语言文字工作的管理和监督。
直接负责事项
-/
def check_e8c2bda906c2_5 : Rule := ⟨.direct, "县级以上人民政府语言文字工作主管部门", "本行政区域内国家通用语言文字工作的管理和监督"⟩
theorem rule_e8c2bda906c2_5 (x : Record) :
    assess check_e8c2bda906c2_5 x = .missing ↔
      x.inScope check_e8c2bda906c2_5.office check_e8c2bda906c2_5.matter = .yes ∧
      allocation check_e8c2bda906c2_5 x = .yes ∧ x.performed check_e8c2bda906c2_5.office check_e8c2bda906c2_5.matter = .no :=
  missing_iff _ _
example : tests check_e8c2bda906c2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十六条（节选）　县级以上人民政府语言文字工作主管部门负责国家通用语言文字培训测试工作的组织协调和指导监督。
直接负责事项
-/
def check_e8c2bda906c2_16 : Rule := ⟨.direct, "县级以上人民政府语言文字工作主管部门", "国家通用语言文字培训测试工作的组织协调和指导监督"⟩
theorem rule_e8c2bda906c2_16 (x : Record) :
    assess check_e8c2bda906c2_16 x = .missing ↔
      x.inScope check_e8c2bda906c2_16.office check_e8c2bda906c2_16.matter = .yes ∧
      allocation check_e8c2bda906c2_16 x = .yes ∧ x.performed check_e8c2bda906c2_16.office check_e8c2bda906c2_16.matter = .no :=
  missing_iff _ _
example : tests check_e8c2bda906c2_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第四条（节选）　县级以上人民政府人力资源和社会保障行政部门负责本行政区域的促进就业工作。
直接负责事项
-/
def check_72cbf271705b_4 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障行政部门", "本行政区域的促进就业工作"⟩
theorem rule_72cbf271705b_4 (x : Record) :
    assess check_72cbf271705b_4 x = .missing ↔
      x.inScope check_72cbf271705b_4.office check_72cbf271705b_4.matter = .yes ∧
      allocation check_72cbf271705b_4 x = .yes ∧ x.performed check_72cbf271705b_4.office check_72cbf271705b_4.matter = .no :=
  missing_iff _ _
example : tests check_72cbf271705b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第四条（节选）　县级以上人民政府发展计划部门负责本行政区域内招标投标工作的指导和协调。
直接负责事项
-/
def check_8362e02d1fea_4 : Rule := ⟨.direct, "县级以上人民政府发展计划部门", "本行政区域内招标投标工作的指导和协调"⟩
theorem rule_8362e02d1fea_4 (x : Record) :
    assess check_8362e02d1fea_4 x = .missing ↔
      x.inScope check_8362e02d1fea_4.office check_8362e02d1fea_4.matter = .yes ∧
      allocation check_8362e02d1fea_4 x = .yes ∧ x.performed check_8362e02d1fea_4.office check_8362e02d1fea_4.matter = .no :=
  missing_iff _ _
example : tests check_8362e02d1fea_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第五条（节选）　市（地）、县教育行政部门按照各自的职责范围，主管本行政区域的教师工作。
职责分工事项
-/
def check_63b1c111e238_5 : Rule := ⟨.allocated, "市（地）、县教育行政部门", "主管本行政区域的教师工作"⟩
theorem rule_63b1c111e238_5 (x : Record) :
    assess check_63b1c111e238_5 x = .missing ↔
      x.inScope check_63b1c111e238_5.office check_63b1c111e238_5.matter = .yes ∧
      allocation check_63b1c111e238_5 x = .yes ∧ x.performed check_63b1c111e238_5.office check_63b1c111e238_5.matter = .no :=
  missing_iff _ _
example : tests check_63b1c111e238_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_b2b559d2d279_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_b2b559d2d279_4 (x : Record) :
    assess check_b2b559d2d279_4 x = .missing ↔
      x.inScope check_b2b559d2d279_4.office check_b2b559d2d279_4.matter = .yes ∧
      allocation check_b2b559d2d279_4 x = .yes ∧ x.performed check_b2b559d2d279_4.office check_b2b559d2d279_4.matter = .no :=
  missing_iff _ _
example : tests check_b2b559d2d279_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十三条（节选）　省人民政府文物行政主管部门负责组织编制本辖区内的全国重点文物保护单位和省级文物保护单位的保护规划。
直接负责事项
-/
def check_b2b559d2d279_13 : Rule := ⟨.direct, "省人民政府文物行政主管部门", "组织编制本辖区内的全国重点文物保护单位和省级文物保护单位的保护规划"⟩
theorem rule_b2b559d2d279_13 (x : Record) :
    assess check_b2b559d2d279_13 x = .missing ↔
      x.inScope check_b2b559d2d279_13.office check_b2b559d2d279_13.matter = .yes ∧
      allocation check_b2b559d2d279_13 x = .yes ∧ x.performed check_b2b559d2d279_13.office check_b2b559d2d279_13.matter = .no :=
  missing_iff _ _
example : tests check_b2b559d2d279_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第三十一条（节选）　省人民政府发展和改革主管部门、水行政主管部门负责全省水资源的宏观调配。
直接负责事项
-/
def check_68cbbe0d7045_31 : Rule := ⟨.direct, "省人民政府发展和改革主管部门、水行政主管部门", "全省水资源的宏观调配"⟩
theorem rule_68cbbe0d7045_31 (x : Record) :
    assess check_68cbbe0d7045_31 x = .missing ↔
      x.inScope check_68cbbe0d7045_31.office check_68cbbe0d7045_31.matter = .yes ∧
      allocation check_68cbbe0d7045_31 x = .yes ∧ x.performed check_68cbbe0d7045_31.office check_68cbbe0d7045_31.matter = .no :=
  missing_iff _ _
example : tests check_68cbbe0d7045_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域的道路交通安全管理工作。
直接负责事项
-/
def check_50416c5d08e1_4 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域的道路交通安全管理工作"⟩
theorem rule_50416c5d08e1_4 (x : Record) :
    assess check_50416c5d08e1_4 x = .missing ↔
      x.inScope check_50416c5d08e1_4.office check_50416c5d08e1_4.matter = .yes ∧
      allocation check_50416c5d08e1_4 x = .yes ∧ x.performed check_50416c5d08e1_4.office check_50416c5d08e1_4.matter = .no :=
  missing_iff _ _
example : tests check_50416c5d08e1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三条（节选）　县级以上人民政府水行政主管部门负责本行政区域内防洪的组织、协调、监督、指导等日常工作；
直接负责事项
-/
def check_b1dc87ef592f_3 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内防洪的组织、协调、监督、指导等日常工作"⟩
theorem rule_b1dc87ef592f_3 (x : Record) :
    assess check_b1dc87ef592f_3 x = .missing ↔
      x.inScope check_b1dc87ef592f_3.office check_b1dc87ef592f_3.matter = .yes ∧
      allocation check_b1dc87ef592f_3 x = .yes ∧ x.performed check_b1dc87ef592f_3.office check_b1dc87ef592f_3.matter = .no :=
  missing_iff _ _
example : tests check_b1dc87ef592f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第五条（节选）　县级以上人民政府负责组织和协调本行政区域内的封山育林工作。
直接负责事项
-/
def check_d9a14071480b_5 : Rule := ⟨.direct, "县级以上人民政府", "组织和协调本行政区域内的封山育林工作"⟩
theorem rule_d9a14071480b_5 (x : Record) :
    assess check_d9a14071480b_5 x = .missing ↔
      x.inScope check_d9a14071480b_5.office check_d9a14071480b_5.matter = .yes ∧
      allocation check_d9a14071480b_5 x = .yes ∧ x.performed check_d9a14071480b_5.office check_d9a14071480b_5.matter = .no :=
  missing_iff _ _
example : tests check_d9a14071480b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第八条（节选）　县级以上人民政府民政部门负责居家养老服务的指导、规范、监督和管理工作。
直接负责事项
-/
def check_4a5cec0e75f6_8 : Rule := ⟨.direct, "县级以上人民政府民政部门", "居家养老服务的指导、规范、监督和管理工作"⟩
theorem rule_4a5cec0e75f6_8 (x : Record) :
    assess check_4a5cec0e75f6_8 x = .missing ↔
      x.inScope check_4a5cec0e75f6_8.office check_4a5cec0e75f6_8.matter = .yes ∧
      allocation check_4a5cec0e75f6_8 x = .yes ∧ x.performed check_4a5cec0e75f6_8.office check_4a5cec0e75f6_8.matter = .no :=
  missing_iff _ _
example : tests check_4a5cec0e75f6_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第六条（节选）　县级以上民政部门负责本行政区域内志愿服务行政管理工作。
直接负责事项
-/
def check_7e0768fe959d_6 : Rule := ⟨.direct, "县级以上民政部门", "本行政区域内志愿服务行政管理工作"⟩
theorem rule_7e0768fe959d_6 (x : Record) :
    assess check_7e0768fe959d_6 x = .missing ↔
      x.inScope check_7e0768fe959d_6.office check_7e0768fe959d_6.matter = .yes ∧
      allocation check_7e0768fe959d_6 x = .yes ∧ x.performed check_7e0768fe959d_6.office check_7e0768fe959d_6.matter = .no :=
  missing_iff _ _
example : tests check_7e0768fe959d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第六条（节选）　人力资源和社会保障部门负责京津冀一卡通服务管理工作。
直接负责事项
-/
def check_e02e09e1c7c2_6 : Rule := ⟨.direct, "人力资源和社会保障部门", "京津冀一卡通服务管理工作"⟩
theorem rule_e02e09e1c7c2_6 (x : Record) :
    assess check_e02e09e1c7c2_6 x = .missing ↔
      x.inScope check_e02e09e1c7c2_6.office check_e02e09e1c7c2_6.matter = .yes ∧
      allocation check_e02e09e1c7c2_6 x = .yes ∧ x.performed check_e02e09e1c7c2_6.office check_e02e09e1c7c2_6.matter = .no :=
  missing_iff _ _
example : tests check_e02e09e1c7c2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第五条（节选）　省通信管理部门负责推进全省信息通信网络布局和建设。
直接负责事项
-/
def check_85c95cf21135_5 : Rule := ⟨.direct, "省通信管理部门", "推进全省信息通信网络布局和建设"⟩
theorem rule_85c95cf21135_5 (x : Record) :
    assess check_85c95cf21135_5 x = .missing ↔
      x.inScope check_85c95cf21135_5.office check_85c95cf21135_5.matter = .yes ∧
      allocation check_85c95cf21135_5 x = .yes ∧ x.performed check_85c95cf21135_5.office check_85c95cf21135_5.matter = .no :=
  missing_iff _ _
example : tests check_85c95cf21135_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第五条（节选）　县级以上人民政府能源主管部门负责本行政区域内新能源发展促进工作。
直接负责事项
-/
def check_d5f07b27a876_5 : Rule := ⟨.direct, "县级以上人民政府能源主管部门", "本行政区域内新能源发展促进工作"⟩
theorem rule_d5f07b27a876_5 (x : Record) :
    assess check_d5f07b27a876_5 x = .missing ↔
      x.inScope check_d5f07b27a876_5.office check_d5f07b27a876_5.matter = .yes ∧
      allocation check_d5f07b27a876_5 x = .yes ∧ x.performed check_d5f07b27a876_5.office check_d5f07b27a876_5.matter = .no :=
  missing_iff _ _
example : tests check_d5f07b27a876_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第九条（节选）　省、设区的市人民政府能源主管部门负责组织和协调本行政区域新能源资源的调查。
直接负责事项
-/
def check_d5f07b27a876_9 : Rule := ⟨.direct, "省、设区的市人民政府能源主管部门", "组织和协调本行政区域新能源资源的调查"⟩
theorem rule_d5f07b27a876_9 (x : Record) :
    assess check_d5f07b27a876_9 x = .missing ↔
      x.inScope check_d5f07b27a876_9.office check_d5f07b27a876_9.matter = .yes ∧
      allocation check_d5f07b27a876_9 x = .yes ∧ x.performed check_d5f07b27a876_9.office check_d5f07b27a876_9.matter = .no :=
  missing_iff _ _
example : tests check_d5f07b27a876_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四条（节选）　各级人民政府计划、民政、计划生育、财政、物价、公安等部门按照各自职责，配合卫生行政部门做好母婴保健工作。
职责分工事项
-/
def check_78aeaaba71f9_4 : Rule := ⟨.allocated, "各级人民政府计划、民政、计划生育、财政、物价、公安等部门", "配合卫生行政部门做好母婴保健工作"⟩
theorem rule_78aeaaba71f9_4 (x : Record) :
    assess check_78aeaaba71f9_4 x = .missing ↔
      x.inScope check_78aeaaba71f9_4.office check_78aeaaba71f9_4.matter = .yes ∧
      allocation check_78aeaaba71f9_4 x = .yes ∧ x.performed check_78aeaaba71f9_4.office check_78aeaaba71f9_4.matter = .no :=
  missing_iff _ _
example : tests check_78aeaaba71f9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四条（节选）　县级以上人民政府建设主管部门负责本行政区域内民用建筑节能监督管理工作。
直接负责事项
-/
def check_b8f215997880_4 : Rule := ⟨.direct, "县级以上人民政府建设主管部门", "本行政区域内民用建筑节能监督管理工作"⟩
theorem rule_b8f215997880_4 (x : Record) :
    assess check_b8f215997880_4 x = .missing ↔
      x.inScope check_b8f215997880_4.office check_b8f215997880_4.matter = .yes ∧
      allocation check_b8f215997880_4 x = .yes ∧ x.performed check_b8f215997880_4.office check_b8f215997880_4.matter = .no :=
  missing_iff _ _
example : tests check_b8f215997880_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第八条（节选）　县级以上人民政府气象主管机构负责本行政区域内气候资源综合调查工作。
直接负责事项
-/
def check_bae668b900a5_8 : Rule := ⟨.direct, "县级以上人民政府气象主管机构", "本行政区域内气候资源综合调查工作"⟩
theorem rule_bae668b900a5_8 (x : Record) :
    assess check_bae668b900a5_8 x = .missing ↔
      x.inScope check_bae668b900a5_8.office check_bae668b900a5_8.matter = .yes ∧
      allocation check_bae668b900a5_8 x = .yes ∧ x.performed check_bae668b900a5_8.office check_bae668b900a5_8.matter = .no :=
  missing_iff _ _
example : tests check_bae668b900a5_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第三条（节选）　省人民政府水行政主管部门负责全省水利工程的统一管理工作。
直接负责事项
-/
def check_7c2b09fcee1e_3 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水利工程的统一管理工作"⟩
theorem rule_7c2b09fcee1e_3 (x : Record) :
    assess check_7c2b09fcee1e_3 x = .missing ↔
      x.inScope check_7c2b09fcee1e_3.office check_7c2b09fcee1e_3.matter = .yes ∧
      allocation check_7c2b09fcee1e_3 x = .yes ∧ x.performed check_7c2b09fcee1e_3.office check_7c2b09fcee1e_3.matter = .no :=
  missing_iff _ _
example : tests check_7c2b09fcee1e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第四条（节选）　省人民政府水行政主管部门负责全省的水文工作。
直接负责事项
-/
def check_27b0267123e0_4 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省的水文工作"⟩
theorem rule_27b0267123e0_4 (x : Record) :
    assess check_27b0267123e0_4 x = .missing ↔
      x.inScope check_27b0267123e0_4.office check_27b0267123e0_4.matter = .yes ∧
      allocation check_27b0267123e0_4 x = .yes ∧ x.performed check_27b0267123e0_4.office check_27b0267123e0_4.matter = .no :=
  missing_iff _ _
example : tests check_27b0267123e0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五条（节选）　县级以上人民政府有关部门在各自的职责范围内对水污染防治实施监督管理。
职责分工事项
-/
def check_2fc163dd2369_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "对水污染防治实施监督管理"⟩
theorem rule_2fc163dd2369_5 (x : Record) :
    assess check_2fc163dd2369_5 x = .missing ↔
      x.inScope check_2fc163dd2369_5.office check_2fc163dd2369_5.matter = .yes ∧
      allocation check_2fc163dd2369_5 x = .yes ∧ x.performed check_2fc163dd2369_5.office check_2fc163dd2369_5.matter = .no :=
  missing_iff _ _
example : tests check_2fc163dd2369_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第六条（节选）　永定河流域县级以上人民政府水行政主管部门负责永定河流域水旱灾害防御、水资源保护、水生态保护修复以及水利设施、水域及其岸线的管理、保护与综合利用和相关监督管理工作。
直接负责事项
-/
def check_6f3c9167d9fc_6 : Rule := ⟨.direct, "永定河流域县级以上人民政府水行政主管部门", "永定河流域水旱灾害防御、水资源保护、水生态保护修复以及水利设施、水域及其岸线的管理、保护与综合利用和相关监督管理工作"⟩
theorem rule_6f3c9167d9fc_6 (x : Record) :
    assess check_6f3c9167d9fc_6 x = .missing ↔
      x.inScope check_6f3c9167d9fc_6.office check_6f3c9167d9fc_6.matter = .yes ∧
      allocation check_6f3c9167d9fc_6 x = .yes ∧ x.performed check_6f3c9167d9fc_6.office check_6f3c9167d9fc_6.matter = .no :=
  missing_iff _ _
example : tests check_6f3c9167d9fc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第五条（节选）　各级公安边防机关负责本辖区内的沿海船舶边防治安管理。
直接负责事项
-/
def check_5fe9abf6c46b_5 : Rule := ⟨.direct, "各级公安边防机关", "本辖区内的沿海船舶边防治安管理"⟩
theorem rule_5fe9abf6c46b_5 (x : Record) :
    assess check_5fe9abf6c46b_5 x = .missing ↔
      x.inScope check_5fe9abf6c46b_5.office check_5fe9abf6c46b_5.matter = .yes ∧
      allocation check_5fe9abf6c46b_5 x = .yes ∧ x.performed check_5fe9abf6c46b_5.office check_5fe9abf6c46b_5.matter = .no :=
  missing_iff _ _
example : tests check_5fe9abf6c46b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第五条（节选）　县级以上人民政府其他有关部门依照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_78fa0e06bc4f_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "为法律援助工作提供支持和保障"⟩
theorem rule_78fa0e06bc4f_5 (x : Record) :
    assess check_78fa0e06bc4f_5 x = .missing ↔
      x.inScope check_78fa0e06bc4f_5.office check_78fa0e06bc4f_5.matter = .yes ∧
      allocation check_78fa0e06bc4f_5 x = .yes ∧ x.performed check_78fa0e06bc4f_5.office check_78fa0e06bc4f_5.matter = .no :=
  missing_iff _ _
example : tests check_78fa0e06bc4f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域测绘地理信息工作的统一监督管理。
直接负责事项
-/
def check_cd176c1254da_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域测绘地理信息工作的统一监督管理"⟩
theorem rule_cd176c1254da_4 (x : Record) :
    assess check_cd176c1254da_4 x = .missing ↔
      x.inScope check_cd176c1254da_4.office check_cd176c1254da_4.matter = .yes ∧
      allocation check_cd176c1254da_4 x = .yes ∧ x.performed check_cd176c1254da_4.office check_cd176c1254da_4.matter = .no :=
  missing_iff _ _
example : tests check_cd176c1254da_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第十一条（节选）　县（市）人民政府自然资源主管部门负责组织实施本行政区域的1∶500、1∶1000、1∶2000比例尺地图、影像图和数字化产品的测制和更新以及法律、法规确定由其组织实施的基础测绘项目。
直接负责事项
-/
def check_cd176c1254da_11 : Rule := ⟨.direct, "县（市）人民政府自然资源主管部门", "组织实施本行政区域的1∶500、1∶1000、1∶2000比例尺地图、影像图和数字化产品的测制和更新以及法律、法规确定由其组织实施的基础测绘项目"⟩
theorem rule_cd176c1254da_11 (x : Record) :
    assess check_cd176c1254da_11 x = .missing ↔
      x.inScope check_cd176c1254da_11.office check_cd176c1254da_11.matter = .yes ∧
      allocation check_cd176c1254da_11 x = .yes ∧ x.performed check_cd176c1254da_11.office check_cd176c1254da_11.matter = .no :=
  missing_iff _ _
example : tests check_cd176c1254da_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第七条（节选）　省人民政府及沿海设区的市、县级人民政府海洋行政主管部门负责本行政区毗邻海域使用的监督管理。
直接负责事项
-/
def check_67c069c82dd8_7 : Rule := ⟨.direct, "省人民政府及沿海设区的市、县级人民政府海洋行政主管部门", "本行政区毗邻海域使用的监督管理"⟩
theorem rule_67c069c82dd8_7 (x : Record) :
    assess check_67c069c82dd8_7 x = .missing ↔
      x.inScope check_67c069c82dd8_7.office check_67c069c82dd8_7.matter = .yes ∧
      allocation check_67c069c82dd8_7 x = .yes ∧ x.performed check_67c069c82dd8_7.office check_67c069c82dd8_7.matter = .no :=
  missing_iff _ _
example : tests check_67c069c82dd8_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_7f6d626aee9b_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的消防工作"⟩
theorem rule_7f6d626aee9b_4 (x : Record) :
    assess check_7f6d626aee9b_4 x = .missing ↔
      x.inScope check_7f6d626aee9b_4.office check_7f6d626aee9b_4.matter = .yes ∧
      allocation check_7f6d626aee9b_4 x = .yes ∧ x.performed check_7f6d626aee9b_4.office check_7f6d626aee9b_4.matter = .no :=
  missing_iff _ _
example : tests check_7f6d626aee9b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十七条（节选）　文物主管部门负责监督指导博物馆、世界文化遗产和文物保护单位的消防安全工作。
直接负责事项
-/
def check_7f6d626aee9b_17 : Rule := ⟨.direct, "文物主管部门", "监督指导博物馆、世界文化遗产和文物保护单位的消防安全工作"⟩
theorem rule_7f6d626aee9b_17 (x : Record) :
    assess check_7f6d626aee9b_17 x = .missing ↔
      x.inScope check_7f6d626aee9b_17.office check_7f6d626aee9b_17.matter = .yes ∧
      allocation check_7f6d626aee9b_17 x = .yes ∧ x.performed check_7f6d626aee9b_17.office check_7f6d626aee9b_17.matter = .no :=
  missing_iff _ _
example : tests check_7f6d626aee9b_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第四条（节选）　工商、卫生、经济贸易、技术监督等部门依照各自职责，做好清真食品的管理监督工作。
职责分工事项
-/
def check_68f1d18be020_4 : Rule := ⟨.allocated, "工商、卫生、经济贸易、技术监督等部门", "做好清真食品的管理监督工作"⟩
theorem rule_68f1d18be020_4 (x : Record) :
    assess check_68f1d18be020_4 x = .missing ↔
      x.inScope check_68f1d18be020_4.office check_68f1d18be020_4.matter = .yes ∧
      allocation check_68f1d18be020_4 x = .yes ∧ x.performed check_68f1d18be020_4.office check_68f1d18be020_4.matter = .no :=
  missing_iff _ _
example : tests check_68f1d18be020_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第五条（节选）　县级以上人民政府渔业行政主管部门负责本辖区内渔业船舶和渔业港口的管理工作。
直接负责事项
-/
def check_aadfa7586b43_5 : Rule := ⟨.direct, "县级以上人民政府渔业行政主管部门", "本辖区内渔业船舶和渔业港口的管理工作"⟩
theorem rule_aadfa7586b43_5 (x : Record) :
    assess check_aadfa7586b43_5 x = .missing ↔
      x.inScope check_aadfa7586b43_5.office check_aadfa7586b43_5.matter = .yes ∧
      allocation check_aadfa7586b43_5 x = .yes ∧ x.performed check_aadfa7586b43_5.office check_aadfa7586b43_5.matter = .no :=
  missing_iff _ _
example : tests check_aadfa7586b43_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三十四条（节选）　县级以上人民政府渔业行政主管部门负责休闲渔业船舶安全的监督管理工作。
直接负责事项
-/
def check_aadfa7586b43_34 : Rule := ⟨.direct, "县级以上人民政府渔业行政主管部门", "休闲渔业船舶安全的监督管理工作"⟩
theorem rule_aadfa7586b43_34 (x : Record) :
    assess check_aadfa7586b43_34 x = .missing ↔
      x.inScope check_aadfa7586b43_34.office check_aadfa7586b43_34.matter = .yes ∧
      allocation check_aadfa7586b43_34 x = .yes ∧ x.performed check_aadfa7586b43_34.office check_aadfa7586b43_34.matter = .no :=
  missing_iff _ _
example : tests check_aadfa7586b43_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第五条（节选）　海事管理机构负责辖区内水上交通安全监督管理、防治船舶污染等行政管理工作。
直接负责事项
-/
def check_eec7fa385f1c_5 : Rule := ⟨.direct, "海事管理机构", "辖区内水上交通安全监督管理、防治船舶污染等行政管理工作"⟩
theorem rule_eec7fa385f1c_5 (x : Record) :
    assess check_eec7fa385f1c_5 x = .missing ↔
      x.inScope check_eec7fa385f1c_5.office check_eec7fa385f1c_5.matter = .yes ∧
      allocation check_eec7fa385f1c_5 x = .yes ∧ x.performed check_eec7fa385f1c_5.office check_eec7fa385f1c_5.matter = .no :=
  missing_iff _ _
example : tests check_eec7fa385f1c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第四十八条（节选）　海事管理机构负责引航安全监督管理工作。
直接负责事项
-/
def check_eec7fa385f1c_48 : Rule := ⟨.direct, "海事管理机构", "引航安全监督管理工作"⟩
theorem rule_eec7fa385f1c_48 (x : Record) :
    assess check_eec7fa385f1c_48 x = .missing ↔
      x.inScope check_eec7fa385f1c_48.office check_eec7fa385f1c_48.matter = .yes ∧
      allocation check_eec7fa385f1c_48 x = .yes ∧ x.performed check_eec7fa385f1c_48.office check_eec7fa385f1c_48.matter = .no :=
  missing_iff _ _
example : tests check_eec7fa385f1c_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内河流、湖泊范围内湿地的保护、修复、管理等工作。
直接负责事项
-/
def check_a1e3bca57542_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内河流、湖泊范围内湿地的保护、修复、管理等工作"⟩
theorem rule_a1e3bca57542_5 (x : Record) :
    assess check_a1e3bca57542_5 x = .missing ↔
      x.inScope check_a1e3bca57542_5.office check_a1e3bca57542_5.matter = .yes ∧
      allocation check_a1e3bca57542_5 x = .yes ∧ x.performed check_a1e3bca57542_5.office check_a1e3bca57542_5.matter = .no :=
  missing_iff _ _
example : tests check_a1e3bca57542_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五条（节选）　发展改革、市场监督管理、应急管理、公安、交通运输、自然资源、行政审批等部门在各自职责范围内负责燃气管理有关工作。
职责分工事项
-/
def check_b321c6bf1871_5 : Rule := ⟨.allocated, "发展改革、市场监督管理、应急管理、公安、交通运输、自然资源、行政审批等部门", "负责燃气管理有关工作"⟩
theorem rule_b321c6bf1871_5 (x : Record) :
    assess check_b321c6bf1871_5 x = .missing ↔
      x.inScope check_b321c6bf1871_5.office check_b321c6bf1871_5.matter = .yes ∧
      allocation check_b321c6bf1871_5 x = .yes ∧ x.performed check_b321c6bf1871_5.office check_b321c6bf1871_5.matter = .no :=
  missing_iff _ _
example : tests check_b321c6bf1871_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第八条（节选）　爱卫会各成员部门应当按照各自的职责，共同做好爱国卫生工作。
职责分工事项
-/
def check_b40629d06a8d_8 : Rule := ⟨.allocated, "爱卫会各成员部门", "共同做好爱国卫生工作"⟩
theorem rule_b40629d06a8d_8 (x : Record) :
    assess check_b40629d06a8d_8 x = .missing ↔
      x.inScope check_b40629d06a8d_8.office check_b40629d06a8d_8.matter = .yes ∧
      allocation check_b40629d06a8d_8 x = .yes ∧ x.performed check_b40629d06a8d_8.office check_b40629d06a8d_8.matter = .no :=
  missing_iff _ _
example : tests check_b40629d06a8d_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第四条（节选）　省电信主管部门负责本省电信设施建设和保护的组织协调和监督管理工作。
直接负责事项
-/
def check_a9ba5b68939c_4 : Rule := ⟨.direct, "省电信主管部门", "本省电信设施建设和保护的组织协调和监督管理工作"⟩
theorem rule_a9ba5b68939c_4 (x : Record) :
    assess check_a9ba5b68939c_4 x = .missing ↔
      x.inScope check_a9ba5b68939c_4.office check_a9ba5b68939c_4.matter = .yes ∧
      allocation check_a9ba5b68939c_4 x = .yes ∧ x.performed check_a9ba5b68939c_4.office check_a9ba5b68939c_4.matter = .no :=
  missing_iff _ _
example : tests check_a9ba5b68939c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第五条（节选）　市场监督管理部门负责电动自行车及其零部件等产品生产、销售的监督管理和电动自行车的强制性产品认证的监督管理。
直接负责事项
-/
def check_5929cc01053f_5 : Rule := ⟨.direct, "市场监督管理部门", "电动自行车及其零部件等产品生产、销售的监督管理和电动自行车的强制性产品认证的监督管理"⟩
theorem rule_5929cc01053f_5 (x : Record) :
    assess check_5929cc01053f_5 x = .missing ↔
      x.inScope check_5929cc01053f_5.office check_5929cc01053f_5.matter = .yes ∧
      allocation check_5929cc01053f_5 x = .yes ∧ x.performed check_5929cc01053f_5.office check_5929cc01053f_5.matter = .no :=
  missing_iff _ _
example : tests check_5929cc01053f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内畜禽屠宰活动的监督管理。
直接负责事项
-/
def check_66b50374a6d6_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内畜禽屠宰活动的监督管理"⟩
theorem rule_66b50374a6d6_5 (x : Record) :
    assess check_66b50374a6d6_5 x = .missing ↔
      x.inScope check_66b50374a6d6_5.office check_66b50374a6d6_5.matter = .yes ∧
      allocation check_66b50374a6d6_5 x = .yes ∧ x.performed check_66b50374a6d6_5.office check_66b50374a6d6_5.matter = .no :=
  missing_iff _ _
example : tests check_66b50374a6d6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第五条（节选）　县级以上人民政府知识产权主管部门负责组织、协调、实施知识产权保护和促进工作。
直接负责事项
-/
def check_e6bc2931737d_5 : Rule := ⟨.direct, "县级以上人民政府知识产权主管部门", "组织、协调、实施知识产权保护和促进工作"⟩
theorem rule_e6bc2931737d_5 (x : Record) :
    assess check_e6bc2931737d_5 x = .missing ↔
      x.inScope check_e6bc2931737d_5.office check_e6bc2931737d_5.matter = .yes ∧
      allocation check_e6bc2931737d_5 x = .yes ∧ x.performed check_e6bc2931737d_5.office check_e6bc2931737d_5.matter = .no :=
  missing_iff _ _
example : tests check_e6bc2931737d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五条（节选）　县级以上人民政府发展改革、科技、公安、财政、人力资源社会保障、自然资源、市场监督管理等部门按照各自职责，做好种业相关工作。
职责分工事项
-/
def check_072129e34398_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、科技、公安、财政、人力资源社会保障、自然资源、市场监督管理等部门", "做好种业相关工作"⟩
theorem rule_072129e34398_5 (x : Record) :
    assess check_072129e34398_5 x = .missing ↔
      x.inScope check_072129e34398_5.office check_072129e34398_5.matter = .yes ∧
      allocation check_072129e34398_5 x = .yes ∧ x.performed check_072129e34398_5.office check_072129e34398_5.matter = .no :=
  missing_iff _ _
example : tests check_072129e34398_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第十一条（节选）　县级以上人民政府科学技术行政主管部门负责统筹协调和组织推动科学技术进步工作。
直接负责事项
-/
def check_cbd3cffa2f55_11 : Rule := ⟨.direct, "县级以上人民政府科学技术行政主管部门", "统筹协调和组织推动科学技术进步工作"⟩
theorem rule_cbd3cffa2f55_11 (x : Record) :
    assess check_cbd3cffa2f55_11 x = .missing ↔
      x.inScope check_cbd3cffa2f55_11.office check_cbd3cffa2f55_11.matter = .yes ∧
      allocation check_cbd3cffa2f55_11 x = .yes ∧ x.performed check_cbd3cffa2f55_11.office check_cbd3cffa2f55_11.matter = .no :=
  missing_iff _ _
example : tests check_cbd3cffa2f55_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第六条（节选）　住房和城乡建设部门负责房屋租赁中介机构和物业服务企业的监督管理工作。
直接负责事项
-/
def check_4158a3f5597b_6 : Rule := ⟨.direct, "住房和城乡建设部门", "房屋租赁中介机构和物业服务企业的监督管理工作"⟩
theorem rule_4158a3f5597b_6 (x : Record) :
    assess check_4158a3f5597b_6 x = .missing ↔
      x.inScope check_4158a3f5597b_6.office check_4158a3f5597b_6.matter = .yes ∧
      allocation check_4158a3f5597b_6 x = .yes ∧ x.performed check_4158a3f5597b_6.office check_4158a3f5597b_6.matter = .no :=
  missing_iff _ _
example : tests check_4158a3f5597b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第七条（节选）　发展和改革、工业和信息化、财政、自然资源、农业农村、卫生健康、市场监督管理、税务等部门按照各自职责协助做好租赁房屋治安管理的相关工作。
职责分工事项
-/
def check_4158a3f5597b_7 : Rule := ⟨.allocated, "发展和改革、工业和信息化、财政、自然资源、农业农村、卫生健康、市场监督管理、税务等部门", "协助做好租赁房屋治安管理的相关工作"⟩
theorem rule_4158a3f5597b_7 (x : Record) :
    assess check_4158a3f5597b_7 x = .missing ↔
      x.inScope check_4158a3f5597b_7.office check_4158a3f5597b_7.matter = .yes ∧
      allocation check_4158a3f5597b_7 x = .yes ∧ x.performed check_4158a3f5597b_7.office check_4158a3f5597b_7.matter = .no :=
  missing_iff _ _
example : tests check_4158a3f5597b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五条（节选）　省人民政府其他有关部门按照各自职责，推进节约用水各项政策措施落实。
职责分工事项
-/
def check_353a25516855_5 : Rule := ⟨.allocated, "省人民政府其他有关部门", "推进节约用水各项政策措施落实"⟩
theorem rule_353a25516855_5 (x : Record) :
    assess check_353a25516855_5 x = .missing ↔
      x.inScope check_353a25516855_5.office check_353a25516855_5.matter = .yes ∧
      allocation check_353a25516855_5 x = .yes ∧ x.performed check_353a25516855_5.office check_353a25516855_5.matter = .no :=
  missing_iff _ _
example : tests check_353a25516855_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第五条（节选）　行政执法部门承担法制工作的机构负责本部门行政执法监督的具体工作。
直接负责事项
-/
def check_a9b7f9daf9b9_5 : Rule := ⟨.direct, "行政执法部门承担法制工作的机构", "本部门行政执法监督的具体工作"⟩
theorem rule_a9b7f9daf9b9_5 (x : Record) :
    assess check_a9b7f9daf9b9_5 x = .missing ↔
      x.inScope check_a9b7f9daf9b9_5.office check_a9b7f9daf9b9_5.matter = .yes ∧
      allocation check_a9b7f9daf9b9_5 x = .yes ∧ x.performed check_a9b7f9daf9b9_5.office check_a9b7f9daf9b9_5.matter = .no :=
  missing_iff _ _
example : tests check_a9b7f9daf9b9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第三条（节选）　县级以上计量行政主管部门负责对本行政区域内的计量活动实施监督管理。
直接负责事项
-/
def check_e319d6a5d829_3 : Rule := ⟨.direct, "县级以上计量行政主管部门", "对本行政区域内的计量活动实施监督管理"⟩
theorem rule_e319d6a5d829_3 (x : Record) :
    assess check_e319d6a5d829_3 x = .missing ↔
      x.inScope check_e319d6a5d829_3.office check_e319d6a5d829_3.matter = .yes ∧
      allocation check_e319d6a5d829_3 x = .yes ∧ x.performed check_e319d6a5d829_3.office check_e319d6a5d829_3.matter = .no :=
  missing_iff _ _
example : tests check_e319d6a5d829_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内的道路运输管理工作。
直接负责事项
-/
def check_58bf283e4050_5 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内的道路运输管理工作"⟩
theorem rule_58bf283e4050_5 (x : Record) :
    assess check_58bf283e4050_5 x = .missing ↔
      x.inScope check_58bf283e4050_5.office check_58bf283e4050_5.matter = .yes ∧
      allocation check_58bf283e4050_5 x = .yes ∧ x.performed check_58bf283e4050_5.office check_58bf283e4050_5.matter = .no :=
  missing_iff _ _
example : tests check_58bf283e4050_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第二十二条（节选）　县级以上人民政府地震工作主管部门负责本行政区域内抗震设防要求和地震安全性评价的监督管理工作。
直接负责事项
-/
def check_61f683a2d737_22 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门", "本行政区域内抗震设防要求和地震安全性评价的监督管理工作"⟩
theorem rule_61f683a2d737_22 (x : Record) :
    assess check_61f683a2d737_22 x = .missing ↔
      x.inScope check_61f683a2d737_22.office check_61f683a2d737_22.matter = .yes ∧
      allocation check_61f683a2d737_22 x = .yes ∧ x.performed check_61f683a2d737_22.office check_61f683a2d737_22.matter = .no :=
  missing_iff _ _
example : tests check_61f683a2d737_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第五条（节选）　县级人民政府负责企业治理责任主体灭失或者不明非煤矿山的综合治理工作。
直接负责事项
-/
def check_7508e01623e8_5 : Rule := ⟨.direct, "县级人民政府", "企业治理责任主体灭失或者不明非煤矿山的综合治理工作"⟩
theorem rule_7508e01623e8_5 (x : Record) :
    assess check_7508e01623e8_5 x = .missing ↔
      x.inScope check_7508e01623e8_5.office check_7508e01623e8_5.matter = .yes ∧
      allocation check_7508e01623e8_5 x = .yes ∧ x.performed check_7508e01623e8_5.office check_7508e01623e8_5.matter = .no :=
  missing_iff _ _
example : tests check_7508e01623e8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第六条（节选）　县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产的保护、保存工作。
直接负责事项
-/
def check_0930f9e5febf_6 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内非物质文化遗产的保护、保存工作"⟩
theorem rule_0930f9e5febf_6 (x : Record) :
    assess check_0930f9e5febf_6 x = .missing ↔
      x.inScope check_0930f9e5febf_6.office check_0930f9e5febf_6.matter = .yes ∧
      allocation check_0930f9e5febf_6 x = .yes ∧ x.performed check_0930f9e5febf_6.office check_0930f9e5febf_6.matter = .no :=
  missing_iff _ _
example : tests check_0930f9e5febf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责对本行政区域内小作坊、小餐饮、小摊点的生产经营实施监督管理。
直接负责事项
-/
def check_aa22771d1c87_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "对本行政区域内小作坊、小餐饮、小摊点的生产经营实施监督管理"⟩
theorem rule_aa22771d1c87_5 (x : Record) :
    assess check_aa22771d1c87_5 x = .missing ↔
      x.inScope check_aa22771d1c87_5.office check_aa22771d1c87_5.matter = .yes ∧
      allocation check_aa22771d1c87_5 x = .yes ∧ x.performed check_aa22771d1c87_5.office check_aa22771d1c87_5.matter = .no :=
  missing_iff _ _
example : tests check_aa22771d1c87_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第五条（节选）　雄安新区交通运输主管部门负责组织实施轨道快线运营安全监督管理的具体工作。
直接负责事项
-/
def check_0c61d0d66c1f_5 : Rule := ⟨.direct, "雄安新区交通运输主管部门", "组织实施轨道快线运营安全监督管理的具体工作"⟩
theorem rule_0c61d0d66c1f_5 (x : Record) :
    assess check_0c61d0d66c1f_5 x = .missing ↔
      x.inScope check_0c61d0d66c1f_5.office check_0c61d0d66c1f_5.matter = .yes ∧
      allocation check_0c61d0d66c1f_5 x = .yes ∧ x.performed check_0c61d0d66c1f_5.office check_0c61d0d66c1f_5.matter = .no :=
  missing_iff _ _
example : tests check_0c61d0d66c1f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第六条（节选）　省人民政府负责白洋淀流域生态环境治理和保护总体工作。
直接负责事项
-/
def check_907bf1a50a3d_6 : Rule := ⟨.direct, "省人民政府", "白洋淀流域生态环境治理和保护总体工作"⟩
theorem rule_907bf1a50a3d_6 (x : Record) :
    assess check_907bf1a50a3d_6 x = .missing ↔
      x.inScope check_907bf1a50a3d_6.office check_907bf1a50a3d_6.matter = .yes ∧
      allocation check_907bf1a50a3d_6 x = .yes ∧ x.performed check_907bf1a50a3d_6.office check_907bf1a50a3d_6.matter = .no :=
  missing_iff _ _
example : tests check_907bf1a50a3d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四条（节选）　省、衡水市人民政府林业和草原主管部门负责自然保护区的监督管理。
直接负责事项
-/
def check_98953e5f8e97_4 : Rule := ⟨.direct, "省、衡水市人民政府林业和草原主管部门", "自然保护区的监督管理"⟩
theorem rule_98953e5f8e97_4 (x : Record) :
    assess check_98953e5f8e97_4 x = .missing ↔
      x.inScope check_98953e5f8e97_4.office check_98953e5f8e97_4.matter = .yes ∧
      allocation check_98953e5f8e97_4 x = .yes ∧ x.performed check_98953e5f8e97_4.office check_98953e5f8e97_4.matter = .no :=
  missing_iff _ _
example : tests check_98953e5f8e97_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
