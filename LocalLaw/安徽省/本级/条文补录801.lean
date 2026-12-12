import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第五条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利管理工作。
直接负责事项
-/
def check_f5980266d9bc_5 : Rule := ⟨.direct, "县级以上人民政府管理专利工作的部门", "本行政区域内的专利管理工作"⟩
theorem rule_f5980266d9bc_5 (x : Record) :
    assess check_f5980266d9bc_5 x = .missing ↔
      x.inScope check_f5980266d9bc_5.office check_f5980266d9bc_5.matter = .yes ∧
      allocation check_f5980266d9bc_5 x = .yes ∧ x.performed check_f5980266d9bc_5.office check_f5980266d9bc_5.matter = .no :=
  missing_iff _ _
example : tests check_f5980266d9bc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障行政部门负责本行政区域内人力资源市场的管理工作。
直接负责事项
-/
def check_9979e6132a52_5 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障行政部门", "本行政区域内人力资源市场的管理工作"⟩
theorem rule_9979e6132a52_5 (x : Record) :
    assess check_9979e6132a52_5 x = .missing ↔
      x.inScope check_9979e6132a52_5.office check_9979e6132a52_5.matter = .yes ∧
      allocation check_9979e6132a52_5 x = .yes ∧ x.performed check_9979e6132a52_5.office check_9979e6132a52_5.matter = .no :=
  missing_iff _ _
example : tests check_9979e6132a52_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第五条（节选）　县级以上人民政府工业和信息化主管部门负责本行政区域内企业技术改造的指导、协调、服务和管理工作。
直接负责事项
-/
def check_df579f29d354_5 : Rule := ⟨.direct, "县级以上人民政府工业和信息化主管部门", "本行政区域内企业技术改造的指导、协调、服务和管理工作"⟩
theorem rule_df579f29d354_5 (x : Record) :
    assess check_df579f29d354_5 x = .missing ↔
      x.inScope check_df579f29d354_5.office check_df579f29d354_5.matter = .yes ∧
      allocation check_df579f29d354_5 x = .yes ∧ x.performed check_df579f29d354_5.office check_df579f29d354_5.matter = .no :=
  missing_iff _ _
example : tests check_df579f29d354_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内传统村落保护传承利用工作。
直接负责事项
-/
def check_83b51928d353_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域内传统村落保护传承利用工作"⟩
theorem rule_83b51928d353_5 (x : Record) :
    assess check_83b51928d353_5 x = .missing ↔
      x.inScope check_83b51928d353_5.office check_83b51928d353_5.matter = .yes ∧
      allocation check_83b51928d353_5 x = .yes ∧ x.performed check_83b51928d353_5.office check_83b51928d353_5.matter = .no :=
  missing_iff _ _
example : tests check_83b51928d353_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四条（节选）　县级以上人民政府发展和改革部门负责本行政区域内促进战略性新兴产业集聚发展的组织管理和统筹协调工作。
直接负责事项
-/
def check_7e7f5cd456b2_4 : Rule := ⟨.direct, "县级以上人民政府发展和改革部门", "本行政区域内促进战略性新兴产业集聚发展的组织管理和统筹协调工作"⟩
theorem rule_7e7f5cd456b2_4 (x : Record) :
    assess check_7e7f5cd456b2_4 x = .missing ↔
      x.inScope check_7e7f5cd456b2_4.office check_7e7f5cd456b2_4.matter = .yes ∧
      allocation check_7e7f5cd456b2_4 x = .yes ∧ x.performed check_7e7f5cd456b2_4.office check_7e7f5cd456b2_4.matter = .no :=
  missing_iff _ _
example : tests check_7e7f5cd456b2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内茶产业发展工作。
直接负责事项
-/
def check_0bfba7b0e29b_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内茶产业发展工作"⟩
theorem rule_0bfba7b0e29b_5 (x : Record) :
    assess check_0bfba7b0e29b_5 x = .missing ↔
      x.inScope check_0bfba7b0e29b_5.office check_0bfba7b0e29b_5.matter = .yes ∧
      allocation check_0bfba7b0e29b_5 x = .yes ∧ x.performed check_0bfba7b0e29b_5.office check_0bfba7b0e29b_5.matter = .no :=
  missing_iff _ _
example : tests check_0bfba7b0e29b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五条（节选）　县级以上人民政府信息化主管部门负责本行政区域内信息化发展的统筹推进、指导协调和监督管理。
直接负责事项
-/
def check_37bd207a107a_5 : Rule := ⟨.direct, "县级以上人民政府信息化主管部门", "本行政区域内信息化发展的统筹推进、指导协调和监督管理"⟩
theorem rule_37bd207a107a_5 (x : Record) :
    assess check_37bd207a107a_5 x = .missing ↔
      x.inScope check_37bd207a107a_5.office check_37bd207a107a_5.matter = .yes ∧
      allocation check_37bd207a107a_5 x = .yes ∧ x.performed check_37bd207a107a_5.office check_37bd207a107a_5.matter = .no :=
  missing_iff _ _
example : tests check_37bd207a107a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第五条（节选）　县级以上人民政府公安机关负责辅警管理工作。
直接负责事项
-/
def check_ef64308d471f_5 : Rule := ⟨.direct, "县级以上人民政府公安机关", "辅警管理工作"⟩
theorem rule_ef64308d471f_5 (x : Record) :
    assess check_ef64308d471f_5 x = .missing ↔
      x.inScope check_ef64308d471f_5.office check_ef64308d471f_5.matter = .yes ∧
      allocation check_ef64308d471f_5 x = .yes ∧ x.performed check_ef64308d471f_5.office check_ef64308d471f_5.matter = .no :=
  missing_iff _ _
example : tests check_ef64308d471f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第五条（节选）　县级以上人民政府卫生健康部门负责医养结合工作并建立健全老年健康服务体系。
直接负责事项
-/
def check_11ce53b2c413_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康部门", "医养结合工作并建立健全老年健康服务体系"⟩
theorem rule_11ce53b2c413_5 (x : Record) :
    assess check_11ce53b2c413_5 x = .missing ↔
      x.inScope check_11ce53b2c413_5.office check_11ce53b2c413_5.matter = .yes ∧
      allocation check_11ce53b2c413_5 x = .yes ∧ x.performed check_11ce53b2c413_5.office check_11ce53b2c413_5.matter = .no :=
  missing_iff _ _
example : tests check_11ce53b2c413_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第四条（节选）　县级以上人民政府农业机械行政主管部门负责本行政区域内农业机械化促进与农业机械管理工作。
直接负责事项
-/
def check_ad99656251ee_4 : Rule := ⟨.direct, "县级以上人民政府农业机械行政主管部门", "本行政区域内农业机械化促进与农业机械管理工作"⟩
theorem rule_ad99656251ee_4 (x : Record) :
    assess check_ad99656251ee_4 x = .missing ↔
      x.inScope check_ad99656251ee_4.office check_ad99656251ee_4.matter = .yes ∧
      allocation check_ad99656251ee_4 x = .yes ∧ x.performed check_ad99656251ee_4.office check_ad99656251ee_4.matter = .no :=
  missing_iff _ _
example : tests check_ad99656251ee_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农产品质量安全监督管理工作；
直接负责事项
-/
def check_a962fe5dc407_4 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农产品质量安全监督管理工作"⟩
theorem rule_a962fe5dc407_4 (x : Record) :
    assess check_a962fe5dc407_4 x = .missing ↔
      x.inScope check_a962fe5dc407_4.office check_a962fe5dc407_4.matter = .yes ∧
      allocation check_a962fe5dc407_4 x = .yes ∧ x.performed check_a962fe5dc407_4.office check_a962fe5dc407_4.matter = .no :=
  missing_iff _ _
example : tests check_a962fe5dc407_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、公安、国土资源、环境保护、农业、林业、水行政、城乡规划、建设等部门应当按照各自职责，做好农村公路的相关工作。
职责分工事项
-/
def check_77511b143c63_6 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、公安、国土资源、环境保护、农业、林业、水行政、城乡规划、建设等部门", "做好农村公路的相关工作"⟩
theorem rule_77511b143c63_6 (x : Record) :
    assess check_77511b143c63_6 x = .missing ↔
      x.inScope check_77511b143c63_6.office check_77511b143c63_6.matter = .yes ∧
      allocation check_77511b143c63_6 x = .yes ∧ x.performed check_77511b143c63_6.office check_77511b143c63_6.matter = .no :=
  missing_iff _ _
example : tests check_77511b143c63_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第八条（节选）　乡（镇）人民政府负责本行政区域内农村能源建设与管理工作。
直接负责事项
-/
def check_4d620c48defe_8 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内农村能源建设与管理工作"⟩
theorem rule_4d620c48defe_8 (x : Record) :
    assess check_4d620c48defe_8 x = .missing ↔
      x.inScope check_4d620c48defe_8.office check_4d620c48defe_8.matter = .yes ∧
      allocation check_4d620c48defe_8 x = .yes ∧ x.performed check_4d620c48defe_8.office check_4d620c48defe_8.matter = .no :=
  missing_iff _ _
example : tests check_4d620c48defe_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第五条（节选）　县级以上人民政府有关部门按照各自职责做好劳动人事争议处理相关工作。
职责分工事项
-/
def check_5546a2343297_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好劳动人事争议处理相关工作"⟩
theorem rule_5546a2343297_5 (x : Record) :
    assess check_5546a2343297_5 x = .missing ↔
      x.inScope check_5546a2343297_5.office check_5546a2343297_5.matter = .yes ∧
      allocation check_5546a2343297_5 x = .yes ∧ x.performed check_5546a2343297_5.office check_5546a2343297_5.matter = .no :=
  missing_iff _ _
example : tests check_5546a2343297_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第十二条（节选）　特种设备安全监督管理部门负责锅炉、压力容器、压力管道、电梯、起重机械等危险性较大的特种设备的安全监察工作。
直接负责事项
-/
def check_4c8391f57392_12 : Rule := ⟨.direct, "特种设备安全监督管理部门", "锅炉、压力容器、压力管道、电梯、起重机械等危险性较大的特种设备的安全监察工作"⟩
theorem rule_4c8391f57392_12 (x : Record) :
    assess check_4c8391f57392_12 x = .missing ↔
      x.inScope check_4c8391f57392_12.office check_4c8391f57392_12.matter = .yes ∧
      allocation check_4c8391f57392_12 x = .yes ∧ x.performed check_4c8391f57392_12.office check_4c8391f57392_12.matter = .no :=
  missing_iff _ _
example : tests check_4c8391f57392_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第五条（节选）　县级以上人民政府侨务部门负责华侨捐赠事务的指导、协调、服务和监督。
直接负责事项
-/
def check_0cd88a91fe5b_5 : Rule := ⟨.direct, "县级以上人民政府侨务部门", "华侨捐赠事务的指导、协调、服务和监督"⟩
theorem rule_0cd88a91fe5b_5 (x : Record) :
    assess check_0cd88a91fe5b_5 x = .missing ↔
      x.inScope check_0cd88a91fe5b_5.office check_0cd88a91fe5b_5.matter = .yes ∧
      allocation check_0cd88a91fe5b_5 x = .yes ∧ x.performed check_0cd88a91fe5b_5.office check_0cd88a91fe5b_5.matter = .no :=
  missing_iff _ _
example : tests check_0cd88a91fe5b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第四条（节选）　县级以上人民政府工商行政管理部门负责对不正当竞争行为进行监督检查；
直接负责事项
-/
def check_9dac0ab1fb2e_4 : Rule := ⟨.direct, "县级以上人民政府工商行政管理部门", "对不正当竞争行为进行监督检查"⟩
theorem rule_9dac0ab1fb2e_4 (x : Record) :
    assess check_9dac0ab1fb2e_4 x = .missing ↔
      x.inScope check_9dac0ab1fb2e_4.office check_9dac0ab1fb2e_4.matter = .yes ∧
      allocation check_9dac0ab1fb2e_4 x = .yes ∧ x.performed check_9dac0ab1fb2e_4.office check_9dac0ab1fb2e_4.matter = .no :=
  missing_iff _ _
example : tests check_9dac0ab1fb2e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责，做好发展新型墙体材料的有关工作。
职责分工事项
-/
def check_f331111242ed_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好发展新型墙体材料的有关工作"⟩
theorem rule_f331111242ed_5 (x : Record) :
    assess check_f331111242ed_5 x = .missing ↔
      x.inScope check_f331111242ed_5.office check_f331111242ed_5.matter = .yes ∧
      allocation check_f331111242ed_5 x = .yes ∧ x.performed check_f331111242ed_5.office check_f331111242ed_5.matter = .no :=
  missing_iff _ _
example : tests check_f331111242ed_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第五条（节选）　县级以上人民政府林业、城市绿化等行政主管部门按照各自职责，负责古树名木的保护管理工作。
职责分工事项
-/
def check_9b05e902156a_5 : Rule := ⟨.allocated, "县级以上人民政府林业、城市绿化等行政主管部门", "负责古树名木的保护管理工作"⟩
theorem rule_9b05e902156a_5 (x : Record) :
    assess check_9b05e902156a_5 x = .missing ↔
      x.inScope check_9b05e902156a_5.office check_9b05e902156a_5.matter = .yes ∧
      allocation check_9b05e902156a_5 x = .yes ∧ x.performed check_9b05e902156a_5.office check_9b05e902156a_5.matter = .no :=
  missing_iff _ _
example : tests check_9b05e902156a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第四条（节选）　县级以上人民政府发展改革、公安、财政、住房城乡建设、水利、审计、林业等有关部门按照各自职责，做好土地监督检查有关工作。
职责分工事项
-/
def check_6cdff15f2dab_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、公安、财政、住房城乡建设、水利、审计、林业等有关部门", "做好土地监督检查有关工作"⟩
theorem rule_6cdff15f2dab_4 (x : Record) :
    assess check_6cdff15f2dab_4 x = .missing ↔
      x.inScope check_6cdff15f2dab_4.office check_6cdff15f2dab_4.matter = .yes ∧
      allocation check_6cdff15f2dab_4 x = .yes ∧ x.performed check_6cdff15f2dab_4.office check_6cdff15f2dab_4.matter = .no :=
  missing_iff _ _
example : tests check_6cdff15f2dab_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第六条（节选）　县级以上人民政府以及有关部门按照各自职责做好相关工作。
职责分工事项
-/
def check_3dc27f4d1066_6 : Rule := ⟨.allocated, "县级以上人民政府以及有关部门", "做好相关工作"⟩
theorem rule_3dc27f4d1066_6 (x : Record) :
    assess check_3dc27f4d1066_6 x = .missing ↔
      x.inScope check_3dc27f4d1066_6.office check_3dc27f4d1066_6.matter = .yes ∧
      allocation check_3dc27f4d1066_6 x = .yes ∧ x.performed check_3dc27f4d1066_6.office check_3dc27f4d1066_6.matter = .no :=
  missing_iff _ _
example : tests check_3dc27f4d1066_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第四条（节选）　省人民政府建设行政主管部门负责本省行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_1c86b9f9bc44_4 : Rule := ⟨.direct, "省人民政府建设行政主管部门", "本省行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_1c86b9f9bc44_4 (x : Record) :
    assess check_1c86b9f9bc44_4 x = .missing ↔
      x.inScope check_1c86b9f9bc44_4.office check_1c86b9f9bc44_4.matter = .yes ∧
      allocation check_1c86b9f9bc44_4 x = .yes ∧ x.performed check_1c86b9f9bc44_4.office check_1c86b9f9bc44_4.matter = .no :=
  missing_iff _ _
example : tests check_1c86b9f9bc44_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责，共同做好城镇供水用水的有关工作。
职责分工事项
-/
def check_d8df6690cc69_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "共同做好城镇供水用水的有关工作"⟩
theorem rule_d8df6690cc69_5 (x : Record) :
    assess check_d8df6690cc69_5 x = .missing ↔
      x.inScope check_d8df6690cc69_5.office check_d8df6690cc69_5.matter = .yes ∧
      allocation check_d8df6690cc69_5 x = .yes ∧ x.performed check_d8df6690cc69_5.office check_d8df6690cc69_5.matter = .no :=
  missing_iff _ _
example : tests check_d8df6690cc69_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第五条（节选）　县级以上人民政府燃气管理部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_5a97323663a8_5 : Rule := ⟨.direct, "县级以上人民政府燃气管理部门", "本行政区域内的燃气管理工作"⟩
theorem rule_5a97323663a8_5 (x : Record) :
    assess check_5a97323663a8_5 x = .missing ↔
      x.inScope check_5a97323663a8_5.office check_5a97323663a8_5.matter = .yes ∧
      allocation check_5a97323663a8_5 x = .yes ∧ x.performed check_5a97323663a8_5.office check_5a97323663a8_5.matter = .no :=
  missing_iff _ _
example : tests check_5a97323663a8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第六条（节选）　其他各有关部门按照各自的职责，协同土地管理部门和农业行政主管部门实施基本农田保护工作。
职责分工事项
-/
def check_65c0a827f5db_6 : Rule := ⟨.allocated, "其他各有关部门", "协同土地管理部门和农业行政主管部门实施基本农田保护工作"⟩
theorem rule_65c0a827f5db_6 (x : Record) :
    assess check_65c0a827f5db_6 x = .missing ↔
      x.inScope check_65c0a827f5db_6.office check_65c0a827f5db_6.matter = .yes ∧
      allocation check_65c0a827f5db_6 x = .yes ∧ x.performed check_65c0a827f5db_6.office check_65c0a827f5db_6.matter = .no :=
  missing_iff _ _
example : tests check_65c0a827f5db_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第五条（节选）　县级以上人民政府数据资源主管部门负责统筹推进大数据发展工作。
直接负责事项
-/
def check_c9e07fee6bf6_5 : Rule := ⟨.direct, "县级以上人民政府数据资源主管部门", "统筹推进大数据发展工作"⟩
theorem rule_c9e07fee6bf6_5 (x : Record) :
    assess check_c9e07fee6bf6_5 x = .missing ↔
      x.inScope check_c9e07fee6bf6_5.office check_c9e07fee6bf6_5.matter = .yes ∧
      allocation check_c9e07fee6bf6_5 x = .yes ∧ x.performed check_c9e07fee6bf6_5.office check_c9e07fee6bf6_5.matter = .no :=
  missing_iff _ _
example : tests check_c9e07fee6bf6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第二条（节选）　县级以上人民政府有关部门在各自的职责范围内负责产品质量监督工作。
职责分工事项
-/
def check_2ddd2eea2da8_2 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责产品质量监督工作"⟩
theorem rule_2ddd2eea2da8_2 (x : Record) :
    assess check_2ddd2eea2da8_2 x = .missing ↔
      x.inScope check_2ddd2eea2da8_2.office check_2ddd2eea2da8_2.matter = .yes ∧
      allocation check_2ddd2eea2da8_2 x = .yes ∧ x.performed check_2ddd2eea2da8_2.office check_2ddd2eea2da8_2.matter = .no :=
  missing_iff _ _
example : tests check_2ddd2eea2da8_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内管理相关体育工作。
职责分工事项
-/
def check_e178674ad6ff_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "管理相关体育工作"⟩
theorem rule_e178674ad6ff_4 (x : Record) :
    assess check_e178674ad6ff_4 x = .missing ↔
      x.inScope check_e178674ad6ff_4.office check_e178674ad6ff_4.matter = .yes ∧
      allocation check_e178674ad6ff_4 x = .yes ∧ x.performed check_e178674ad6ff_4.office check_e178674ad6ff_4.matter = .no :=
  missing_iff _ _
example : tests check_e178674ad6ff_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第四条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_497408186716_4 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_497408186716_4 (x : Record) :
    assess check_497408186716_4 x = .missing ↔
      x.inScope check_497408186716_4.office check_497408186716_4.matter = .yes ∧
      allocation check_497408186716_4 x = .yes ∧ x.performed check_497408186716_4.office check_497408186716_4.matter = .no :=
  missing_iff _ _
example : tests check_497408186716_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第五条（节选）　县级以上地方人民政府农业、林业等行政主管部门依照各自职责，负责本行政区域内农村土地承包及承包合同管理。
职责分工事项
-/
def check_f13257741bc5_5 : Rule := ⟨.allocated, "县级以上地方人民政府农业、林业等行政主管部门", "负责本行政区域内农村土地承包及承包合同管理"⟩
theorem rule_f13257741bc5_5 (x : Record) :
    assess check_f13257741bc5_5 x = .missing ↔
      x.inScope check_f13257741bc5_5.office check_f13257741bc5_5.matter = .yes ∧
      allocation check_f13257741bc5_5 x = .yes ∧ x.performed check_f13257741bc5_5.office check_f13257741bc5_5.matter = .no :=
  missing_iff _ _
example : tests check_f13257741bc5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第十五条（节选）　发包方、乡（镇）人民政府或者街道办事处和县级人民政府农业、林业等行政主管部门应当依照各自职责，负责承包合同、土地承包经营权证或者林权证等证书的登记、建档和查询等工作。
职责分工事项
-/
def check_f13257741bc5_15 : Rule := ⟨.allocated, "发包方、乡（镇）人民政府或者街道办事处和县级人民政府农业、林业等行政主管部门", "负责承包合同、土地承包经营权证或者林权证等证书的登记、建档和查询等工作"⟩
theorem rule_f13257741bc5_15 (x : Record) :
    assess check_f13257741bc5_15 x = .missing ↔
      x.inScope check_f13257741bc5_15.office check_f13257741bc5_15.matter = .yes ∧
      allocation check_f13257741bc5_15 x = .yes ∧ x.performed check_f13257741bc5_15.office check_f13257741bc5_15.matter = .no :=
  missing_iff _ _
example : tests check_f13257741bc5_15 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农民专业合作社的指导、扶持和服务工作。
直接负责事项
-/
def check_df2309c455d7_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农民专业合作社的指导、扶持和服务工作"⟩
theorem rule_df2309c455d7_5 (x : Record) :
    assess check_df2309c455d7_5 x = .missing ↔
      x.inScope check_df2309c455d7_5.office check_df2309c455d7_5.matter = .yes ∧
      allocation check_df2309c455d7_5 x = .yes ∧ x.performed check_df2309c455d7_5.office check_df2309c455d7_5.matter = .no :=
  missing_iff _ _
example : tests check_df2309c455d7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第五条（节选）　县级以上人民政府语言文字工作部门负责本行政区域内国家通用语言文字使用的管理和监督工作。
直接负责事项
-/
def check_b5b9dd7015e2_5 : Rule := ⟨.direct, "县级以上人民政府语言文字工作部门", "本行政区域内国家通用语言文字使用的管理和监督工作"⟩
theorem rule_b5b9dd7015e2_5 (x : Record) :
    assess check_b5b9dd7015e2_5 x = .missing ↔
      x.inScope check_b5b9dd7015e2_5.office check_b5b9dd7015e2_5.matter = .yes ∧
      allocation check_b5b9dd7015e2_5 x = .yes ∧ x.performed check_b5b9dd7015e2_5.office check_b5b9dd7015e2_5.matter = .no :=
  missing_iff _ _
example : tests check_b5b9dd7015e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第四条（节选）　县级以上人民政府农业农村部门和其他有关部门在各自职责范围内，负责有关土地的管理和监督工作。
职责分工事项
-/
def check_9f8569187095_4 : Rule := ⟨.allocated, "县级以上人民政府农业农村部门和其他有关部门", "负责有关土地的管理和监督工作"⟩
theorem rule_9f8569187095_4 (x : Record) :
    assess check_9f8569187095_4 x = .missing ↔
      x.inScope check_9f8569187095_4.office check_9f8569187095_4.matter = .yes ∧
      allocation check_9f8569187095_4 x = .yes ∧ x.performed check_9f8569187095_4.office check_9f8569187095_4.matter = .no :=
  missing_iff _ _
example : tests check_9f8569187095_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第五条（节选）　县级以上人民政府自然资源、住房城乡建设、农业农村、林业等部门在各自职责范围内对土壤污染防治工作实施监督管理。
职责分工事项
-/
def check_f81f171ae96c_5 : Rule := ⟨.allocated, "县级以上人民政府自然资源、住房城乡建设、农业农村、林业等部门", "对土壤污染防治工作实施监督管理"⟩
theorem rule_f81f171ae96c_5 (x : Record) :
    assess check_f81f171ae96c_5 x = .missing ↔
      x.inScope check_f81f171ae96c_5.office check_f81f171ae96c_5.matter = .yes ∧
      allocation check_f81f171ae96c_5 x = .yes ∧ x.performed check_f81f171ae96c_5.office check_f81f171ae96c_5.matter = .no :=
  missing_iff _ _
example : tests check_f81f171ae96c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第七条（节选）　县级以上人民政府发展改革、教育、财政、经济和信息化、商务、住房和城乡建设、国土资源、农业、工商行政管理、税务以及金融等有关部门依照各自职责，共同做好促进就业工作。
职责分工事项
-/
def check_f70dffa541a2_7 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、财政、经济和信息化、商务、住房和城乡建设、国土资源、农业、工商行政管理、税务以及金融等有关部门", "共同做好促进就业工作"⟩
theorem rule_f70dffa541a2_7 (x : Record) :
    assess check_f70dffa541a2_7 x = .missing ↔
      x.inScope check_f70dffa541a2_7.office check_f70dffa541a2_7.matter = .yes ∧
      allocation check_f70dffa541a2_7 x = .yes ∧ x.performed check_f70dffa541a2_7.office check_f70dffa541a2_7.matter = .no :=
  missing_iff _ _
example : tests check_f70dffa541a2_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第六条（节选）　公安机关负责协助核查并办理常住户口登记手续。
直接负责事项
-/
def check_e5efa481b26e_6 : Rule := ⟨.direct, "公安机关", "协助核查并办理常住户口登记手续"⟩
theorem rule_e5efa481b26e_6 (x : Record) :
    assess check_e5efa481b26e_6 x = .missing ↔
      x.inScope check_e5efa481b26e_6.office check_e5efa481b26e_6.matter = .yes ∧
      allocation check_e5efa481b26e_6 x = .yes ∧ x.performed check_e5efa481b26e_6.office check_e5efa481b26e_6.matter = .no :=
  missing_iff _ _
example : tests check_e5efa481b26e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第三条（节选）　省人民政府建设行政主管部门负责本省行政区域内各类房屋建筑工程项目招标投标活动的监督工作。
直接负责事项
-/
def check_a387c888d0f2_3 : Rule := ⟨.direct, "省人民政府建设行政主管部门", "本省行政区域内各类房屋建筑工程项目招标投标活动的监督工作"⟩
theorem rule_a387c888d0f2_3 (x : Record) :
    assess check_a387c888d0f2_3 x = .missing ↔
      x.inScope check_a387c888d0f2_3.office check_a387c888d0f2_3.matter = .yes ∧
      allocation check_a387c888d0f2_3 x = .yes ∧ x.performed check_a387c888d0f2_3.office check_a387c888d0f2_3.matter = .no :=
  missing_iff _ _
example : tests check_a387c888d0f2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第三条（节选）　人事、财政、计划、劳动、经贸、建设、卫生等有关部门在各自职责范围内，负责有关的教师工作。
职责分工事项
-/
def check_1c27c6e89571_3 : Rule := ⟨.allocated, "人事、财政、计划、劳动、经贸、建设、卫生等有关部门", "负责有关的教师工作"⟩
theorem rule_1c27c6e89571_3 (x : Record) :
    assess check_1c27c6e89571_3 x = .missing ↔
      x.inScope check_1c27c6e89571_3.office check_1c27c6e89571_3.matter = .yes ∧
      allocation check_1c27c6e89571_3 x = .yes ∧ x.performed check_1c27c6e89571_3.office check_1c27c6e89571_3.matter = .no :=
  missing_iff _ _
example : tests check_1c27c6e89571_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_13b2d9a92c3e_3 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_13b2d9a92c3e_3 (x : Record) :
    assess check_13b2d9a92c3e_3 x = .missing ↔
      x.inScope check_13b2d9a92c3e_3.office check_13b2d9a92c3e_3.matter = .yes ∧
      allocation check_13b2d9a92c3e_3 x = .yes ∧ x.performed check_13b2d9a92c3e_3.office check_13b2d9a92c3e_3.matter = .no :=
  missing_iff _ _
example : tests check_13b2d9a92c3e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第四条（节选）　政府其他有关部门按照各自职责配合卫生健康主管部门做好母婴保健工作。
职责分工事项
-/
def check_69b69d4a2061_4 : Rule := ⟨.allocated, "政府其他有关部门", "配合卫生健康主管部门做好母婴保健工作"⟩
theorem rule_69b69d4a2061_4 (x : Record) :
    assess check_69b69d4a2061_4 x = .missing ↔
      x.inScope check_69b69d4a2061_4.office check_69b69d4a2061_4.matter = .yes ∧
      allocation check_69b69d4a2061_4 x = .yes ∧ x.performed check_69b69d4a2061_4.office check_69b69d4a2061_4.matter = .no :=
  missing_iff _ _
example : tests check_69b69d4a2061_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第四条（节选）　县级以上人民政府有关部门按照各自职责，做好水土保持相关工作。
职责分工事项
-/
def check_7613982e552a_4 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好水土保持相关工作"⟩
theorem rule_7613982e552a_4 (x : Record) :
    assess check_7613982e552a_4 x = .missing ↔
      x.inScope check_7613982e552a_4.office check_7613982e552a_4.matter = .yes ∧
      allocation check_7613982e552a_4 x = .yes ∧ x.performed check_7613982e552a_4.office check_7613982e552a_4.matter = .no :=
  missing_iff _ _
example : tests check_7613982e552a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第三十一条（节选）　县级以上人民政府水行政主管部门负责对水土保持情况进行监督检查。
直接负责事项
-/
def check_7613982e552a_31 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "对水土保持情况进行监督检查"⟩
theorem rule_7613982e552a_31 (x : Record) :
    assess check_7613982e552a_31 x = .missing ↔
      x.inScope check_7613982e552a_31.office check_7613982e552a_31.matter = .yes ∧
      allocation check_7613982e552a_31 x = .yes ∧ x.performed check_7613982e552a_31.office check_7613982e552a_31.matter = .no :=
  missing_iff _ _
example : tests check_7613982e552a_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十五条（节选）　县级以上渔业行政主管部门和饲料主管部门依照各自职责加强对鱼药、饵料和饲料使用的监督检查。
职责分工事项
-/
def check_8d566647e2ed_15 : Rule := ⟨.allocated, "县级以上渔业行政主管部门和饲料主管部门", "加强对鱼药、饵料和饲料使用的监督检查"⟩
theorem rule_8d566647e2ed_15 (x : Record) :
    assess check_8d566647e2ed_15 x = .missing ↔
      x.inScope check_8d566647e2ed_15.office check_8d566647e2ed_15.matter = .yes ∧
      allocation check_8d566647e2ed_15 x = .yes ∧ x.performed check_8d566647e2ed_15.office check_8d566647e2ed_15.matter = .no :=
  missing_iff _ _
example : tests check_8d566647e2ed_15 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第五条（节选）　县级以上人民政府发展改革、教育、公安、财政、城市管理、交通运输、文化和旅游、国有资产监督管理、医疗保障等部门按照各自职责，做好献血相关工作。
职责分工事项
-/
def check_b50419df9aef_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、公安、财政、城市管理、交通运输、文化和旅游、国有资产监督管理、医疗保障等部门", "做好献血相关工作"⟩
theorem rule_b50419df9aef_5 (x : Record) :
    assess check_b50419df9aef_5 x = .missing ↔
      x.inScope check_b50419df9aef_5.office check_b50419df9aef_5.matter = .yes ∧
      allocation check_b50419df9aef_5 x = .yes ∧ x.performed check_b50419df9aef_5.office check_b50419df9aef_5.matter = .no :=
  missing_iff _ _
example : tests check_b50419df9aef_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五条（节选）　县级以上人民政府电力管理部门负责本行政区域内电力事业监督管理。
直接负责事项
-/
def check_b06286f3bb1d_5 : Rule := ⟨.direct, "县级以上人民政府电力管理部门", "本行政区域内电力事业监督管理"⟩
theorem rule_b06286f3bb1d_5 (x : Record) :
    assess check_b06286f3bb1d_5 x = .missing ↔
      x.inScope check_b06286f3bb1d_5.office check_b06286f3bb1d_5.matter = .yes ∧
      allocation check_b06286f3bb1d_5 x = .yes ∧ x.performed check_b06286f3bb1d_5.office check_b06286f3bb1d_5.matter = .no :=
  missing_iff _ _
example : tests check_b06286f3bb1d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第三条（节选）　县级以上人民政府有关部门按照各自职责做好红十字相关工作。
职责分工事项
-/
def check_91d7f8d04b25_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好红十字相关工作"⟩
theorem rule_91d7f8d04b25_3 (x : Record) :
    assess check_91d7f8d04b25_3 x = .missing ↔
      x.inScope check_91d7f8d04b25_3.office check_91d7f8d04b25_3.matter = .yes ∧
      allocation check_91d7f8d04b25_3 x = .yes ∧ x.performed check_91d7f8d04b25_3.office check_91d7f8d04b25_3.matter = .no :=
  missing_iff _ _
example : tests check_91d7f8d04b25_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第十一条（节选）　省人民政府统计机构和有关部门负责提供设区的市地区生产总值统一核算所需的行业或者领域统计资料、财务资料和行政记录等基础资料；
直接负责事项
-/
def check_dcaaf31cb32e_11 : Rule := ⟨.direct, "省人民政府统计机构和有关部门", "提供设区的市地区生产总值统一核算所需的行业或者领域统计资料、财务资料和行政记录等基础资料"⟩
theorem rule_dcaaf31cb32e_11 (x : Record) :
    assess check_dcaaf31cb32e_11 x = .missing ↔
      x.inScope check_dcaaf31cb32e_11.office check_dcaaf31cb32e_11.matter = .yes ∧
      allocation check_dcaaf31cb32e_11 x = .yes ∧ x.performed check_dcaaf31cb32e_11.office check_dcaaf31cb32e_11.matter = .no :=
  missing_iff _ _
example : tests check_dcaaf31cb32e_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_aef7a980b8d3_4 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_aef7a980b8d3_4 (x : Record) :
    assess check_aef7a980b8d3_4 x = .missing ↔
      x.inScope check_aef7a980b8d3_4.office check_aef7a980b8d3_4.matter = .yes ∧
      allocation check_aef7a980b8d3_4 x = .yes ∧ x.performed check_aef7a980b8d3_4.office check_aef7a980b8d3_4.matter = .no :=
  missing_iff _ _
example : tests check_aef7a980b8d3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第六条（节选）　县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促有关部门和单位做好家庭教育工作。
直接负责事项
-/
def check_129b2d25c469_6 : Rule := ⟨.direct, "县级以上人民政府妇女儿童工作委员会", "组织、协调、指导、督促有关部门和单位做好家庭教育工作"⟩
theorem rule_129b2d25c469_6 (x : Record) :
    assess check_129b2d25c469_6 x = .missing ↔
      x.inScope check_129b2d25c469_6.office check_129b2d25c469_6.matter = .yes ∧
      allocation check_129b2d25c469_6 x = .yes ∧ x.performed check_129b2d25c469_6.office check_129b2d25c469_6.matter = .no :=
  missing_iff _ _
example : tests check_129b2d25c469_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第五条（节选）　县级以上人民政府工业经济行政主管部门负责本行政区域内企业技术进步工作的指导、协调、服务和管理。
直接负责事项
-/
def check_0eb8de38e23c_5 : Rule := ⟨.direct, "县级以上人民政府工业经济行政主管部门", "本行政区域内企业技术进步工作的指导、协调、服务和管理"⟩
theorem rule_0eb8de38e23c_5 (x : Record) :
    assess check_0eb8de38e23c_5 x = .missing ↔
      x.inScope check_0eb8de38e23c_5.office check_0eb8de38e23c_5.matter = .yes ∧
      allocation check_0eb8de38e23c_5 x = .yes ∧ x.performed check_0eb8de38e23c_5.office check_0eb8de38e23c_5.matter = .no :=
  missing_iff _ _
example : tests check_0eb8de38e23c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第六条（节选）　省人民政府住房和城乡建设主管部门负责本省市政设施管理工作。
直接负责事项
-/
def check_e721475e534e_6 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "本省市政设施管理工作"⟩
theorem rule_e721475e534e_6 (x : Record) :
    assess check_e721475e534e_6 x = .missing ↔
      x.inScope check_e721475e534e_6.office check_e721475e534e_6.matter = .yes ∧
      allocation check_e721475e534e_6 x = .yes ∧ x.performed check_e721475e534e_6.office check_e721475e534e_6.matter = .no :=
  missing_iff _ _
example : tests check_e721475e534e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域建筑市场的统一监督管理工作。
直接负责事项
-/
def check_7e4076edc1b0_3 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域建筑市场的统一监督管理工作"⟩
theorem rule_7e4076edc1b0_3 (x : Record) :
    assess check_7e4076edc1b0_3 x = .missing ↔
      x.inScope check_7e4076edc1b0_3.office check_7e4076edc1b0_3.matter = .yes ∧
      allocation check_7e4076edc1b0_3 x = .yes ∧ x.performed check_7e4076edc1b0_3.office check_7e4076edc1b0_3.matter = .no :=
  missing_iff _ _
example : tests check_7e4076edc1b0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第四条（节选）　县级以上人民政府发展改革、财政、审计等部门按照各自职责做好建设工程造价管理监督的相关工作。
职责分工事项
-/
def check_49976b2cb930_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、审计等部门", "做好建设工程造价管理监督的相关工作"⟩
theorem rule_49976b2cb930_4 (x : Record) :
    assess check_49976b2cb930_4 x = .missing ↔
      x.inScope check_49976b2cb930_4.office check_49976b2cb930_4.matter = .yes ∧
      allocation check_49976b2cb930_4 x = .yes ∧ x.performed check_49976b2cb930_4.office check_49976b2cb930_4.matter = .no :=
  missing_iff _ _
example : tests check_49976b2cb930_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、商务部门在各自的职责范围内，负责指导开发区建设等工作；
职责分工事项
-/
def check_f9a55d8ca21e_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、商务部门", "负责指导开发区建设等工作"⟩
theorem rule_f9a55d8ca21e_5 (x : Record) :
    assess check_f9a55d8ca21e_5 x = .missing ↔
      x.inScope check_f9a55d8ca21e_5.office check_f9a55d8ca21e_5.matter = .yes ∧
      allocation check_f9a55d8ca21e_5 x = .yes ∧ x.performed check_f9a55d8ca21e_5.office check_f9a55d8ca21e_5.matter = .no :=
  missing_iff _ _
example : tests check_f9a55d8ca21e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十一条（节选）　县级人民政府征兵办公室负责协调并组织实施新兵交接运输等工作。
直接负责事项
-/
def check_57076d6f3e8a_31 : Rule := ⟨.direct, "县级人民政府征兵办公室", "协调并组织实施新兵交接运输等工作"⟩
theorem rule_57076d6f3e8a_31 (x : Record) :
    assess check_57076d6f3e8a_31 x = .missing ↔
      x.inScope check_57076d6f3e8a_31.office check_57076d6f3e8a_31.matter = .yes ∧
      allocation check_57076d6f3e8a_31 x = .yes ∧ x.performed check_57076d6f3e8a_31.office check_57076d6f3e8a_31.matter = .no :=
  missing_iff _ _
example : tests check_57076d6f3e8a_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第四条（节选）　县级以上人民政府退役军人工作主管部门负责组织实施本行政区域的拥军优属工作；
直接负责事项
-/
def check_95cb8e645411_4 : Rule := ⟨.direct, "县级以上人民政府退役军人工作主管部门", "组织实施本行政区域的拥军优属工作"⟩
theorem rule_95cb8e645411_4 (x : Record) :
    assess check_95cb8e645411_4 x = .missing ↔
      x.inScope check_95cb8e645411_4.office check_95cb8e645411_4.matter = .yes ∧
      allocation check_95cb8e645411_4 x = .yes ∧ x.performed check_95cb8e645411_4.office check_95cb8e645411_4.matter = .no :=
  missing_iff _ _
example : tests check_95cb8e645411_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障部门负责本行政区域内社会保障卡居民服务一卡通服务管理工作。
直接负责事项
-/
def check_8762c8b02065_6 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障部门", "本行政区域内社会保障卡居民服务一卡通服务管理工作"⟩
theorem rule_8762c8b02065_6 (x : Record) :
    assess check_8762c8b02065_6 x = .missing ↔
      x.inScope check_8762c8b02065_6.office check_8762c8b02065_6.matter = .yes ∧
      allocation check_8762c8b02065_6 x = .yes ∧ x.performed check_8762c8b02065_6.office check_8762c8b02065_6.matter = .no :=
  missing_iff _ _
example : tests check_8762c8b02065_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第七条（节选）　公安部门负责对文化经营场所的治安、消防安全和文化经营活动涉及的信息网络安全实施监督管理；
直接负责事项
-/
def check_fe34fe33036a_7 : Rule := ⟨.direct, "公安部门", "对文化经营场所的治安、消防安全和文化经营活动涉及的信息网络安全实施监督管理"⟩
theorem rule_fe34fe33036a_7 (x : Record) :
    assess check_fe34fe33036a_7 x = .missing ↔
      x.inScope check_fe34fe33036a_7.office check_fe34fe33036a_7.matter = .yes ∧
      allocation check_fe34fe33036a_7 x = .yes ∧ x.performed check_fe34fe33036a_7.office check_fe34fe33036a_7.matter = .no :=
  missing_iff _ _
example : tests check_fe34fe33036a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三十四条（节选）　省、设区的市、县（市、区）人民政府文化行政部门负责法定权限内和上级人民政府文化行政部门依法委托的文化经营活动的审批工作。
直接负责事项
-/
def check_fe34fe33036a_34 : Rule := ⟨.direct, "省、设区的市、县（市、区）人民政府文化行政部门", "法定权限内和上级人民政府文化行政部门依法委托的文化经营活动的审批工作"⟩
theorem rule_fe34fe33036a_34 (x : Record) :
    assess check_fe34fe33036a_34 x = .missing ↔
      x.inScope check_fe34fe33036a_34.office check_fe34fe33036a_34.matter = .yes ∧
      allocation check_fe34fe33036a_34 x = .yes ∧ x.performed check_fe34fe33036a_34.office check_fe34fe33036a_34.matter = .no :=
  missing_iff _ _
example : tests check_fe34fe33036a_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第三十三条（节选）　县级以上人民政府发展改革、财政、审计等部门按照各自职责，对机关运行经费、资产和服务管理工作等进行监督。
职责分工事项
-/
def check_2aa9dca3357f_33 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、审计等部门", "对机关运行经费、资产和服务管理工作等进行监督"⟩
theorem rule_2aa9dca3357f_33 (x : Record) :
    assess check_2aa9dca3357f_33 x = .missing ↔
      x.inScope check_2aa9dca3357f_33.office check_2aa9dca3357f_33.matter = .yes ∧
      allocation check_2aa9dca3357f_33 x = .yes ∧ x.performed check_2aa9dca3357f_33.office check_2aa9dca3357f_33.matter = .no :=
  missing_iff _ _
example : tests check_2aa9dca3357f_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第六条（节选）　县级以上人民政府以及有关部门按照各自职责做好相关工作。
职责分工事项
-/
def check_c9e3feb27a86_6 : Rule := ⟨.allocated, "县级以上人民政府以及有关部门", "做好相关工作"⟩
theorem rule_c9e3feb27a86_6 (x : Record) :
    assess check_c9e3feb27a86_6 x = .missing ↔
      x.inScope check_c9e3feb27a86_6.office check_c9e3feb27a86_6.matter = .yes ∧
      allocation check_c9e3feb27a86_6 x = .yes ∧ x.performed check_c9e3feb27a86_6.office check_c9e3feb27a86_6.matter = .no :=
  missing_iff _ _
example : tests check_c9e3feb27a86_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第四条（节选）　县级以上人民政府林业行政主管部门负责本行政区域内林权管理工作。
直接负责事项
-/
def check_bad1e7055965_4 : Rule := ⟨.direct, "县级以上人民政府林业行政主管部门", "本行政区域内林权管理工作"⟩
theorem rule_bad1e7055965_4 (x : Record) :
    assess check_bad1e7055965_4 x = .missing ↔
      x.inScope check_bad1e7055965_4.office check_bad1e7055965_4.matter = .yes ∧
      allocation check_bad1e7055965_4 x = .yes ∧ x.performed check_bad1e7055965_4.office check_bad1e7055965_4.matter = .no :=
  missing_iff _ _
example : tests check_bad1e7055965_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第五条（节选）　县级以上人民政府民族工作部门负责本行政区域内少数民族工作。
直接负责事项
-/
def check_0c2e78fc951c_5 : Rule := ⟨.direct, "县级以上人民政府民族工作部门", "本行政区域内少数民族工作"⟩
theorem rule_0c2e78fc951c_5 (x : Record) :
    assess check_0c2e78fc951c_5 x = .missing ↔
      x.inScope check_0c2e78fc951c_5.office check_0c2e78fc951c_5.matter = .yes ∧
      allocation check_0c2e78fc951c_5 x = .yes ∧ x.performed check_0c2e78fc951c_5.office check_0c2e78fc951c_5.matter = .no :=
  missing_iff _ _
example : tests check_0c2e78fc951c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第五条（节选）　体育行政部门负责体育活动船艇的安全监督管理。
直接负责事项
-/
def check_43af8a84b3e8_5 : Rule := ⟨.direct, "体育行政部门", "体育活动船艇的安全监督管理"⟩
theorem rule_43af8a84b3e8_5 (x : Record) :
    assess check_43af8a84b3e8_5 x = .missing ↔
      x.inScope check_43af8a84b3e8_5.office check_43af8a84b3e8_5.matter = .yes ∧
      allocation check_43af8a84b3e8_5 x = .yes ∧ x.performed check_43af8a84b3e8_5.office check_43af8a84b3e8_5.matter = .no :=
  missing_iff _ _
example : tests check_43af8a84b3e8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第四条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水工程的行业管理。
直接负责事项
-/
def check_8c4a1da34f05_4 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内水工程的行业管理"⟩
theorem rule_8c4a1da34f05_4 (x : Record) :
    assess check_8c4a1da34f05_4 x = .missing ↔
      x.inScope check_8c4a1da34f05_4.office check_8c4a1da34f05_4.matter = .yes ∧
      allocation check_8c4a1da34f05_4 x = .yes ∧ x.performed check_8c4a1da34f05_4.office check_8c4a1da34f05_4.matter = .no :=
  missing_iff _ _
example : tests check_8c4a1da34f05_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第五条（节选）　设区的市、县级人民政府水路运输管理部门或者机构负责本行政区域水路运输管理工作。
直接负责事项
-/
def check_ecdabc431c35_5 : Rule := ⟨.direct, "设区的市、县级人民政府水路运输管理部门或者机构", "本行政区域水路运输管理工作"⟩
theorem rule_ecdabc431c35_5 (x : Record) :
    assess check_ecdabc431c35_5 x = .missing ↔
      x.inScope check_ecdabc431c35_5.office check_ecdabc431c35_5.matter = .yes ∧
      allocation check_ecdabc431c35_5 x = .yes ∧ x.performed check_ecdabc431c35_5.office check_ecdabc431c35_5.matter = .no :=
  missing_iff _ _
example : tests check_ecdabc431c35_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第四条（节选）　县级以上人民政府经济和信息化、工商行政管理、质量技术监督、安全生产、农业、水利、国土资源、财政、价格、监察等部门按照各自职责，做好货运车辆超限超载治理相关工作。
职责分工事项
-/
def check_63873c4e4175_4 : Rule := ⟨.allocated, "县级以上人民政府经济和信息化、工商行政管理、质量技术监督、安全生产、农业、水利、国土资源、财政、价格、监察等部门", "做好货运车辆超限超载治理相关工作"⟩
theorem rule_63873c4e4175_4 (x : Record) :
    assess check_63873c4e4175_4 x = .missing ↔
      x.inScope check_63873c4e4175_4.office check_63873c4e4175_4.matter = .yes ∧
      allocation check_63873c4e4175_4 x = .yes ∧ x.performed check_63873c4e4175_4.office check_63873c4e4175_4.matter = .no :=
  missing_iff _ _
example : tests check_63873c4e4175_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十四条（节选）　交通运输行政主管部门、公路管理机构负责固定超限超载检测站点的监督管理。
直接负责事项
-/
def check_63873c4e4175_14 : Rule := ⟨.direct, "交通运输行政主管部门、公路管理机构", "固定超限超载检测站点的监督管理"⟩
theorem rule_63873c4e4175_14 (x : Record) :
    assess check_63873c4e4175_14 x = .missing ↔
      x.inScope check_63873c4e4175_14.office check_63873c4e4175_14.matter = .yes ∧
      allocation check_63873c4e4175_14 x = .yes ∧ x.performed check_63873c4e4175_14.office check_63873c4e4175_14.matter = .no :=
  missing_iff _ _
example : tests check_63873c4e4175_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第四条（节选）　县级以上人民政府其他有关部门依照各自职责，为法律援助工作提供支持和保障。
职责分工事项
-/
def check_fedb2f4f837a_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "为法律援助工作提供支持和保障"⟩
theorem rule_fedb2f4f837a_4 (x : Record) :
    assess check_fedb2f4f837a_4 x = .missing ↔
      x.inScope check_fedb2f4f837a_4.office check_fedb2f4f837a_4.matter = .yes ∧
      allocation check_fedb2f4f837a_4 x = .yes ∧ x.performed check_fedb2f4f837a_4.office check_fedb2f4f837a_4.matter = .no :=
  missing_iff _ _
example : tests check_fedb2f4f837a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自的职责范围内，依法做好消防工作。
职责分工事项
-/
def check_797aea3f5e44_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "依法做好消防工作"⟩
theorem rule_797aea3f5e44_5 (x : Record) :
    assess check_797aea3f5e44_5 x = .missing ↔
      x.inScope check_797aea3f5e44_5.office check_797aea3f5e44_5.matter = .yes ∧
      allocation check_797aea3f5e44_5 x = .yes ∧ x.performed check_797aea3f5e44_5.office check_797aea3f5e44_5.matter = .no :=
  missing_iff _ _
example : tests check_797aea3f5e44_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第五条（节选）　县级以上人民政府发展改革、环境保护、交通运输、国土资源、农业（渔业）、林业、电力管理、旅游等部门按照各自职责，做好湖泊管理和保护的相关工作。
职责分工事项
-/
def check_859254ef0180_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、环境保护、交通运输、国土资源、农业（渔业）、林业、电力管理、旅游等部门", "做好湖泊管理和保护的相关工作"⟩
theorem rule_859254ef0180_5 (x : Record) :
    assess check_859254ef0180_5 x = .missing ↔
      x.inScope check_859254ef0180_5.office check_859254ef0180_5.matter = .yes ∧
      allocation check_859254ef0180_5 x = .yes ∧ x.performed check_859254ef0180_5.office check_859254ef0180_5.matter = .no :=
  missing_iff _ _
example : tests check_859254ef0180_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第四条（节选）　县级以上人民政府公安机关负责特种行业治安管理工作。
直接负责事项
-/
def check_87282fd196db_4 : Rule := ⟨.direct, "县级以上人民政府公安机关", "特种行业治安管理工作"⟩
theorem rule_87282fd196db_4 (x : Record) :
    assess check_87282fd196db_4 x = .missing ↔
      x.inScope check_87282fd196db_4.office check_87282fd196db_4.matter = .yes ∧
      allocation check_87282fd196db_4 x = .yes ∧ x.performed check_87282fd196db_4.office check_87282fd196db_4.matter = .no :=
  missing_iff _ _
example : tests check_87282fd196db_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第五条（节选）　省住房和城乡建设主管部门负责全省城市生活垃圾分类管理工作的组织、协调、指导和监督；
直接负责事项
-/
def check_10eb88f5813f_5 : Rule := ⟨.direct, "省住房和城乡建设主管部门", "全省城市生活垃圾分类管理工作的组织、协调、指导和监督"⟩
theorem rule_10eb88f5813f_5 (x : Record) :
    assess check_10eb88f5813f_5 x = .missing ↔
      x.inScope check_10eb88f5813f_5.office check_10eb88f5813f_5.matter = .yes ∧
      allocation check_10eb88f5813f_5 x = .yes ∧ x.performed check_10eb88f5813f_5.office check_10eb88f5813f_5.matter = .no :=
  missing_iff _ _
example : tests check_10eb88f5813f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第五条（节选）　县级以上人民政府经济和信息化部门负责电动自行车生产企业的行业管理工作。
直接负责事项
-/
def check_8b0b2a698710_5 : Rule := ⟨.direct, "县级以上人民政府经济和信息化部门", "电动自行车生产企业的行业管理工作"⟩
theorem rule_8b0b2a698710_5 (x : Record) :
    assess check_8b0b2a698710_5 x = .missing ↔
      x.inScope check_8b0b2a698710_5.office check_8b0b2a698710_5.matter = .yes ∧
      allocation check_8b0b2a698710_5 x = .yes ∧ x.performed check_8b0b2a698710_5.office check_8b0b2a698710_5.matter = .no :=
  missing_iff _ _
example : tests check_8b0b2a698710_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第五条（节选）　县级以上版权主管部门负责本行政区域内版权保护和促进工作。
直接负责事项
-/
def check_ba9d82092c0d_5 : Rule := ⟨.direct, "县级以上版权主管部门", "本行政区域内版权保护和促进工作"⟩
theorem rule_ba9d82092c0d_5 (x : Record) :
    assess check_ba9d82092c0d_5 x = .missing ↔
      x.inScope check_ba9d82092c0d_5.office check_ba9d82092c0d_5.matter = .yes ∧
      allocation check_ba9d82092c0d_5 x = .yes ∧ x.performed check_ba9d82092c0d_5.office check_ba9d82092c0d_5.matter = .no :=
  missing_iff _ _
example : tests check_ba9d82092c0d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第五条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内矿区生态保护修复的监督管理工作。
直接负责事项
-/
def check_113bc7058f59_5 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内矿区生态保护修复的监督管理工作"⟩
theorem rule_113bc7058f59_5 (x : Record) :
    assess check_113bc7058f59_5 x = .missing ↔
      x.inScope check_113bc7058f59_5.office check_113bc7058f59_5.matter = .yes ∧
      allocation check_113bc7058f59_5 x = .yes ∧ x.performed check_113bc7058f59_5.office check_113bc7058f59_5.matter = .no :=
  missing_iff _ _
example : tests check_113bc7058f59_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第六条（节选）　禁毒委员会办公室负责禁毒委员会的日常工作。
直接负责事项
-/
def check_5438c35b5889_6 : Rule := ⟨.direct, "禁毒委员会办公室", "禁毒委员会的日常工作"⟩
theorem rule_5438c35b5889_6 (x : Record) :
    assess check_5438c35b5889_6 x = .missing ↔
      x.inScope check_5438c35b5889_6.office check_5438c35b5889_6.matter = .yes ∧
      allocation check_5438c35b5889_6 x = .yes ∧ x.performed check_5438c35b5889_6.office check_5438c35b5889_6.matter = .no :=
  missing_iff _ _
example : tests check_5438c35b5889_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第九条（节选）　县级以上人民政府有关部门按照各自的职责范围，负责有关的科普工作。
职责分工事项
-/
def check_253f3f6f4997_9 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责有关的科普工作"⟩
theorem rule_253f3f6f4997_9 (x : Record) :
    assess check_253f3f6f4997_9 x = .missing ↔
      x.inScope check_253f3f6f4997_9.office check_253f3f6f4997_9.matter = .yes ∧
      allocation check_253f3f6f4997_9 x = .yes ∧ x.performed check_253f3f6f4997_9.office check_253f3f6f4997_9.matter = .no :=
  missing_iff _ _
example : tests check_253f3f6f4997_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内粮食作物生长期保护的管理和监督工作。
直接负责事项
-/
def check_93a8f2147b5d_4 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内粮食作物生长期保护的管理和监督工作"⟩
theorem rule_93a8f2147b5d_4 (x : Record) :
    assess check_93a8f2147b5d_4 x = .missing ↔
      x.inScope check_93a8f2147b5d_4.office check_93a8f2147b5d_4.matter = .yes ∧
      allocation check_93a8f2147b5d_4 x = .yes ∧ x.performed check_93a8f2147b5d_4.office check_93a8f2147b5d_4.matter = .no :=
  missing_iff _ _
example : tests check_93a8f2147b5d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第六条（节选）　县级以上人民政府退役军人事务部门负责红色资源中烈士纪念设施的保护利用、监督以及烈士褒扬纪念等工作。
直接负责事项
-/
def check_e62c607305a7_6 : Rule := ⟨.direct, "县级以上人民政府退役军人事务部门", "红色资源中烈士纪念设施的保护利用、监督以及烈士褒扬纪念等工作"⟩
theorem rule_e62c607305a7_6 (x : Record) :
    assess check_e62c607305a7_6 x = .missing ↔
      x.inScope check_e62c607305a7_6.office check_e62c607305a7_6.matter = .yes ∧
      allocation check_e62c607305a7_6 x = .yes ∧ x.performed check_e62c607305a7_6.office check_e62c607305a7_6.matter = .no :=
  missing_iff _ _
example : tests check_e62c607305a7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域绿色建筑活动的指导和监督管理工作。
直接负责事项
-/
def check_f0a440e9a47d_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域绿色建筑活动的指导和监督管理工作"⟩
theorem rule_f0a440e9a47d_5 (x : Record) :
    assess check_f0a440e9a47d_5 x = .missing ↔
      x.inScope check_f0a440e9a47d_5.office check_f0a440e9a47d_5.matter = .yes ∧
      allocation check_f0a440e9a47d_5 x = .yes ∧ x.performed check_f0a440e9a47d_5.office check_f0a440e9a47d_5.matter = .no :=
  missing_iff _ _
example : tests check_f0a440e9a47d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第五条（节选）　编制、老干部等部门在各自职责范围内做好老年教育工作。
职责分工事项
-/
def check_43e4e6395104_5 : Rule := ⟨.allocated, "编制、老干部等部门", "做好老年教育工作"⟩
theorem rule_43e4e6395104_5 (x : Record) :
    assess check_43e4e6395104_5 x = .missing ↔
      x.inScope check_43e4e6395104_5.office check_43e4e6395104_5.matter = .yes ∧
      allocation check_43e4e6395104_5 x = .yes ∧ x.performed check_43e4e6395104_5.office check_43e4e6395104_5.matter = .no :=
  missing_iff _ _
example : tests check_43e4e6395104_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内自建房屋安全监督管理。
直接负责事项
-/
def check_79468768a60d_5 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域内自建房屋安全监督管理"⟩
theorem rule_79468768a60d_5 (x : Record) :
    assess check_79468768a60d_5 x = .missing ↔
      x.inScope check_79468768a60d_5.office check_79468768a60d_5.matter = .yes ∧
      allocation check_79468768a60d_5 x = .yes ∧ x.performed check_79468768a60d_5.office check_79468768a60d_5.matter = .no :=
  missing_iff _ _
example : tests check_79468768a60d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十七条（节选）　数据资源部门负责指导房屋综合管理信息化建设等相关工作；
直接负责事项
-/
def check_79468768a60d_17 : Rule := ⟨.direct, "数据资源部门", "指导房屋综合管理信息化建设等相关工作"⟩
theorem rule_79468768a60d_17 (x : Record) :
    assess check_79468768a60d_17 x = .missing ↔
      x.inScope check_79468768a60d_17.office check_79468768a60d_17.matter = .yes ∧
      allocation check_79468768a60d_17 x = .yes ∧ x.performed check_79468768a60d_17.office check_79468768a60d_17.matter = .no :=
  missing_iff _ _
example : tests check_79468768a60d_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第六条（节选）　省、设区的市人民政府生态环境部门负责自然保护区生态环境监管以及相关执法工作。
直接负责事项
-/
def check_49216ee8e179_6 : Rule := ⟨.direct, "省、设区的市人民政府生态环境部门", "自然保护区生态环境监管以及相关执法工作"⟩
theorem rule_49216ee8e179_6 (x : Record) :
    assess check_49216ee8e179_6 x = .missing ↔
      x.inScope check_49216ee8e179_6.office check_49216ee8e179_6.matter = .yes ∧
      allocation check_49216ee8e179_6 x = .yes ∧ x.performed check_49216ee8e179_6.office check_49216ee8e179_6.matter = .no :=
  missing_iff _ _
example : tests check_49216ee8e179_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内节约用水工作。
直接负责事项
-/
def check_bbd6fd231906_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内节约用水工作"⟩
theorem rule_bbd6fd231906_5 (x : Record) :
    assess check_bbd6fd231906_5 x = .missing ↔
      x.inScope check_bbd6fd231906_5.office check_bbd6fd231906_5.matter = .yes ∧
      allocation check_bbd6fd231906_5 x = .yes ∧ x.performed check_bbd6fd231906_5.office check_bbd6fd231906_5.matter = .no :=
  missing_iff _ _
example : tests check_bbd6fd231906_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第五条（节选）　县级以上人民政府法制工作机构负责本行政区域行政执法监督的具体工作。
直接负责事项
-/
def check_8caffbd33df9_5 : Rule := ⟨.direct, "县级以上人民政府法制工作机构", "本行政区域行政执法监督的具体工作"⟩
theorem rule_8caffbd33df9_5 (x : Record) :
    assess check_8caffbd33df9_5 x = .missing ↔
      x.inScope check_8caffbd33df9_5.office check_8caffbd33df9_5.matter = .yes ∧
      allocation check_8caffbd33df9_5 x = .yes ∧ x.performed check_8caffbd33df9_5.office check_8caffbd33df9_5.matter = .no :=
  missing_iff _ _
example : tests check_8caffbd33df9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第五条（节选）　县级以上人民政府质量主管部门负责质量促进工作的组织、协调、指导等工作。
直接负责事项
-/
def check_9caecd392556_5 : Rule := ⟨.direct, "县级以上人民政府质量主管部门", "质量促进工作的组织、协调、指导等工作"⟩
theorem rule_9caecd392556_5 (x : Record) :
    assess check_9caecd392556_5 x = .missing ↔
      x.inScope check_9caecd392556_5.office check_9caecd392556_5.matter = .yes ∧
      allocation check_9caecd392556_5 x = .yes ∧ x.performed check_9caecd392556_5.office check_9caecd392556_5.matter = .no :=
  missing_iff _ _
example : tests check_9caecd392556_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第六条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内的道路运输管理工作。
直接负责事项
-/
def check_36842c2a0965_6 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内的道路运输管理工作"⟩
theorem rule_36842c2a0965_6 (x : Record) :
    assess check_36842c2a0965_6 x = .missing ↔
      x.inScope check_36842c2a0965_6.office check_36842c2a0965_6.matter = .yes ∧
      allocation check_36842c2a0965_6 x = .yes ∧ x.performed check_36842c2a0965_6.office check_36842c2a0965_6.matter = .no :=
  missing_iff _ _
example : tests check_36842c2a0965_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第四条（节选）　县级以上人民政府有关部门依照各自职责做好邮政管理的相关工作。
职责分工事项
-/
def check_38ca8aab94c8_4 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好邮政管理的相关工作"⟩
theorem rule_38ca8aab94c8_4 (x : Record) :
    assess check_38ca8aab94c8_4 x = .missing ↔
      x.inScope check_38ca8aab94c8_4.office check_38ca8aab94c8_4.matter = .yes ∧
      allocation check_38ca8aab94c8_4 x = .yes ∧ x.performed check_38ca8aab94c8_4.office check_38ca8aab94c8_4.matter = .no :=
  missing_iff _ _
example : tests check_38ca8aab94c8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第十三条（节选）　村民委员会负责村邮站的日常管理和人员选派。
直接负责事项
-/
def check_38ca8aab94c8_13 : Rule := ⟨.direct, "村民委员会", "村邮站的日常管理和人员选派"⟩
theorem rule_38ca8aab94c8_13 (x : Record) :
    assess check_38ca8aab94c8_13 x = .missing ↔
      x.inScope check_38ca8aab94c8_13.office check_38ca8aab94c8_13.matter = .yes ∧
      allocation check_38ca8aab94c8_13 x = .yes ∧ x.performed check_38ca8aab94c8_13.office check_38ca8aab94c8_13.matter = .no :=
  missing_iff _ _
example : tests check_38ca8aab94c8_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第五条（节选）　县级以上人民政府城乡规划、国土资源、安全生产、公安、工商、环境保护、水利、林业等部门按照各自职责，做好非煤矿山监督管理的相关工作。
职责分工事项
-/
def check_9a6a6185dab3_5 : Rule := ⟨.allocated, "县级以上人民政府城乡规划、国土资源、安全生产、公安、工商、环境保护、水利、林业等部门", "做好非煤矿山监督管理的相关工作"⟩
theorem rule_9a6a6185dab3_5 (x : Record) :
    assess check_9a6a6185dab3_5 x = .missing ↔
      x.inScope check_9a6a6185dab3_5.office check_9a6a6185dab3_5.matter = .yes ∧
      allocation check_9a6a6185dab3_5 x = .yes ∧ x.performed check_9a6a6185dab3_5.office check_9a6a6185dab3_5.matter = .no :=
  missing_iff _ _
example : tests check_9a6a6185dab3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第四条（节选）　坚持政府主导、部门负责、社会参与的原则。
直接负责事项
-/
def check_68013b865e6c_4 : Rule := ⟨.direct, "坚持政府主导、部门", "、社会参与的原则"⟩
theorem rule_68013b865e6c_4 (x : Record) :
    assess check_68013b865e6c_4 x = .missing ↔
      x.inScope check_68013b865e6c_4.office check_68013b865e6c_4.matter = .yes ∧
      allocation check_68013b865e6c_4 x = .yes ∧ x.performed check_68013b865e6c_4.office check_68013b865e6c_4.matter = .no :=
  missing_iff _ _
example : tests check_68013b865e6c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第六条（节选）　县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产工作。
直接负责事项
-/
def check_68013b865e6c_6 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内非物质文化遗产工作"⟩
theorem rule_68013b865e6c_6 (x : Record) :
    assess check_68013b865e6c_6 x = .missing ↔
      x.inScope check_68013b865e6c_6.office check_68013b865e6c_6.matter = .yes ∧
      allocation check_68013b865e6c_6 x = .yes ∧ x.performed check_68013b865e6c_6.office check_68013b865e6c_6.matter = .no :=
  missing_iff _ _
example : tests check_68013b865e6c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第六条（节选）　县级以上人民政府价格、审计等部门以及中国人民银行分支机构按照各自职责，做好非税收入管理、监督相关工作。
职责分工事项
-/
def check_375558b297a5_6 : Rule := ⟨.allocated, "县级以上人民政府价格、审计等部门以及中国人民银行分支机构", "做好非税收入管理、监督相关工作"⟩
theorem rule_375558b297a5_6 (x : Record) :
    assess check_375558b297a5_6 x = .missing ↔
      x.inScope check_375558b297a5_6.office check_375558b297a5_6.matter = .yes ∧
      allocation check_375558b297a5_6 x = .yes ∧ x.performed check_375558b297a5_6.office check_375558b297a5_6.matter = .no :=
  missing_iff _ _
example : tests check_375558b297a5_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第十六条（节选）　生态环境主管部门负责水环境质量监测和水功能区的水资源质量状况监测。
直接负责事项
-/
def check_f2a9deaf6849_16 : Rule := ⟨.direct, "生态环境主管部门", "水环境质量监测和水功能区的水资源质量状况监测"⟩
theorem rule_f2a9deaf6849_16 (x : Record) :
    assess check_f2a9deaf6849_16 x = .missing ↔
      x.inScope check_f2a9deaf6849_16.office check_f2a9deaf6849_16.matter = .yes ∧
      allocation check_f2a9deaf6849_16 x = .yes ∧ x.performed check_f2a9deaf6849_16.office check_f2a9deaf6849_16.matter = .no :=
  missing_iff _ _
example : tests check_f2a9deaf6849_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
