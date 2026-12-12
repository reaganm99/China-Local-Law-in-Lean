import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第四条（节选）　县级以上人民政府其他行政主管部门依照各自职责做好水上交通安全相关工作。
职责分工事项
-/
def check_2916068213cd_4 : Rule := ⟨.allocated, "县级以上人民政府其他行政主管部门", "做好水上交通安全相关工作"⟩
theorem rule_2916068213cd_4 (x : Record) :
    assess check_2916068213cd_4 x = .missing ↔
      x.inScope check_2916068213cd_4.office check_2916068213cd_4.matter = .yes ∧
      allocation check_2916068213cd_4 x = .yes ∧ x.performed check_2916068213cd_4.office check_2916068213cd_4.matter = .no :=
  missing_iff _ _
example : tests check_2916068213cd_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第四条（节选）　县级以上人民政府发展和改革、财政、国土资源、农业、林业、水利、公安等有关部门按照各自职责，做好乡村公路的相关工作。
职责分工事项
-/
def check_d40ee9839b61_4 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、国土资源、农业、林业、水利、公安等有关部门", "做好乡村公路的相关工作"⟩
theorem rule_d40ee9839b61_4 (x : Record) :
    assess check_d40ee9839b61_4 x = .missing ↔
      x.inScope check_d40ee9839b61_4.office check_d40ee9839b61_4.matter = .yes ∧
      allocation check_d40ee9839b61_4 x = .yes ∧ x.performed check_d40ee9839b61_4.office check_d40ee9839b61_4.matter = .no :=
  missing_iff _ _
example : tests check_d40ee9839b61_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第三条（节选）　县级以上人民政府农业农村主管部门负责本行政区域乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_6454d1955f5a_3 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_6454d1955f5a_3 (x : Record) :
    assess check_6454d1955f5a_3 x = .missing ↔
      x.inScope check_6454d1955f5a_3.office check_6454d1955f5a_3.matter = .yes ∧
      allocation check_6454d1955f5a_3 x = .yes ∧ x.performed check_6454d1955f5a_3.office check_6454d1955f5a_3.matter = .no :=
  missing_iff _ _
example : tests check_6454d1955f5a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十七条（节选）　代表资格审查委员会负责对补选的本届乡镇人民代表大会代表和换届选举产生的下一届乡镇人民代表大会代表的代表资格进行审查。
直接负责事项
-/
def check_42ec4a660a56_37 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届乡镇人民代表大会代表和换届选举产生的下一届乡镇人民代表大会代表的代表资格进行审查"⟩
theorem rule_42ec4a660a56_37 (x : Record) :
    assess check_42ec4a660a56_37 x = .missing ↔
      x.inScope check_42ec4a660a56_37.office check_42ec4a660a56_37.matter = .yes ∧
      allocation check_42ec4a660a56_37 x = .yes ∧ x.performed check_42ec4a660a56_37.office check_42ec4a660a56_37.matter = .no :=
  missing_iff _ _
example : tests check_42ec4a660a56_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第三条（节选）　县级以上人民政府住房和城乡建设、应急管理、市场监督管理等部门在各自职责范围内，做好交通建设工程质量与安全生产监督管理的相关工作。
职责分工事项
-/
def check_402b560b7c07_3 : Rule := ⟨.allocated, "县级以上人民政府住房和城乡建设、应急管理、市场监督管理等部门", "做好交通建设工程质量与安全生产监督管理的相关工作"⟩
theorem rule_402b560b7c07_3 (x : Record) :
    assess check_402b560b7c07_3 x = .missing ↔
      x.inScope check_402b560b7c07_3.office check_402b560b7c07_3.matter = .yes ∧
      allocation check_402b560b7c07_3 x = .yes ∧ x.performed check_402b560b7c07_3.office check_402b560b7c07_3.matter = .no :=
  missing_iff _ _
example : tests check_402b560b7c07_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第二十条（节选）　省人民代表大会专门委员会负责有关建议、批评和意见的对口督办工作。
直接负责事项
-/
def check_78973d791531_20 : Rule := ⟨.direct, "省人民代表大会专门委员会", "有关建议、批评和意见的对口督办工作"⟩
theorem rule_78973d791531_20 (x : Record) :
    assess check_78973d791531_20 x = .missing ↔
      x.inScope check_78973d791531_20.office check_78973d791531_20.matter = .yes ∧
      allocation check_78973d791531_20 x = .yes ∧ x.performed check_78973d791531_20.office check_78973d791531_20.matter = .no :=
  missing_iff _ _
example : tests check_78973d791531_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第五条（节选）　县级以上人民政府体育行政部门负责本行政区域内体育后备人才选拔、训练、竞赛、输送等工作的监督管理；
直接负责事项
-/
def check_0014102361e9_5 : Rule := ⟨.direct, "县级以上人民政府体育行政部门", "本行政区域内体育后备人才选拔、训练、竞赛、输送等工作的监督管理"⟩
theorem rule_0014102361e9_5 (x : Record) :
    assess check_0014102361e9_5 x = .missing ↔
      x.inScope check_0014102361e9_5.office check_0014102361e9_5.matter = .yes ∧
      allocation check_0014102361e9_5 x = .yes ∧ x.performed check_0014102361e9_5.office check_0014102361e9_5.matter = .no :=
  missing_iff _ _
example : tests check_0014102361e9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省促进中小学生体育锻炼若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed83a542f4292
原文节选
第二条（节选）　促进中小学生体育锻炼工作坚持政府负责、部门协作、学校主导、家庭参与、社会支持的工作机制。
直接负责事项
-/
def check_62cbda9d1911_2 : Rule := ⟨.direct, "促进中小学生体育锻炼工作坚持政府", "、部门协作、学校主导、家庭参与、社会支持的工作机制"⟩
theorem rule_62cbda9d1911_2 (x : Record) :
    assess check_62cbda9d1911_2 x = .missing ↔
      x.inScope check_62cbda9d1911_2.office check_62cbda9d1911_2.matter = .yes ∧
      allocation check_62cbda9d1911_2 x = .yes ∧ x.performed check_62cbda9d1911_2.office check_62cbda9d1911_2.matter = .no :=
  missing_iff _ _
example : tests check_62cbda9d1911_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第四条（节选）　县级以上人民政府农业机械管理部门负责本行政区域内农业机械管理和农业机械化促进工作。
直接负责事项
-/
def check_45a90e957fdf_4 : Rule := ⟨.direct, "县级以上人民政府农业机械管理部门", "本行政区域内农业机械管理和农业机械化促进工作"⟩
theorem rule_45a90e957fdf_4 (x : Record) :
    assess check_45a90e957fdf_4 x = .missing ↔
      x.inScope check_45a90e957fdf_4.office check_45a90e957fdf_4.matter = .yes ∧
      allocation check_45a90e957fdf_4 x = .yes ∧ x.performed check_45a90e957fdf_4.office check_45a90e957fdf_4.matter = .no :=
  missing_iff _ _
example : tests check_45a90e957fdf_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第六条（节选）　县级以上人民政府其他有关部门按照各自的职责，做好农业环境保护的有关工作。
职责分工事项
-/
def check_0da9261f43f9_6 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好农业环境保护的有关工作"⟩
theorem rule_0da9261f43f9_6 (x : Record) :
    assess check_0da9261f43f9_6 x = .missing ↔
      x.inScope check_0da9261f43f9_6.office check_0da9261f43f9_6.matter = .yes ∧
      allocation check_0da9261f43f9_6 x = .yes ∧ x.performed check_0da9261f43f9_6.office check_0da9261f43f9_6.matter = .no :=
  missing_iff _ _
example : tests check_0da9261f43f9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责负责本行政区域内农村可再生能源开发利用的有关监督管理工作。
职责分工事项
-/
def check_3c4cde2b26c8_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责本行政区域内农村可再生能源开发利用的有关监督管理工作"⟩
theorem rule_3c4cde2b26c8_4 (x : Record) :
    assess check_3c4cde2b26c8_4 x = .missing ↔
      x.inScope check_3c4cde2b26c8_4.office check_3c4cde2b26c8_4.matter = .yes ∧
      allocation check_3c4cde2b26c8_4 x = .yes ∧ x.performed check_3c4cde2b26c8_4.office check_3c4cde2b26c8_4.matter = .no :=
  missing_iff _ _
example : tests check_3c4cde2b26c8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第三条（节选）　县级以上人民政府有关行政部门根据各自职责，支持、协助人力资源和社会保障部门的劳动保障监察工作。
职责分工事项
-/
def check_869b89dc5a13_3 : Rule := ⟨.allocated, "县级以上人民政府有关行政部门", "支持、协助人力资源和社会保障部门的劳动保障监察工作"⟩
theorem rule_869b89dc5a13_3 (x : Record) :
    assess check_869b89dc5a13_3 x = .missing ↔
      x.inScope check_869b89dc5a13_3.office check_869b89dc5a13_3.matter = .yes ∧
      allocation check_869b89dc5a13_3 x = .yes ∧ x.performed check_869b89dc5a13_3.office check_869b89dc5a13_3.matter = .no :=
  missing_iff _ _
example : tests check_869b89dc5a13_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十四条（节选）　县级以上人民政府人力资源和社会保障部门负责对在同级市场监督管理、机构编制、民政等部门注册登记或者许可的用人单位、就业服务机构实施劳动保障监察。
直接负责事项
-/
def check_869b89dc5a13_14 : Rule := ⟨.direct, "县级以上人民政府人力资源和社会保障部门", "对在同级市场监督管理、机构编制、民政等部门注册登记或者许可的用人单位、就业服务机构实施劳动保障监察"⟩
theorem rule_869b89dc5a13_14 (x : Record) :
    assess check_869b89dc5a13_14 x = .missing ↔
      x.inScope check_869b89dc5a13_14.office check_869b89dc5a13_14.matter = .yes ∧
      allocation check_869b89dc5a13_14 x = .yes ∧ x.performed check_869b89dc5a13_14.office check_869b89dc5a13_14.matter = .no :=
  missing_iff _ _
example : tests check_869b89dc5a13_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内的募捐管理工作。
直接负责事项
-/
def check_34028403cd11_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内的募捐管理工作"⟩
theorem rule_34028403cd11_5 (x : Record) :
    assess check_34028403cd11_5 x = .missing ↔
      x.inScope check_34028403cd11_5.office check_34028403cd11_5.matter = .yes ∧
      allocation check_34028403cd11_5 x = .yes ∧ x.performed check_34028403cd11_5.office check_34028403cd11_5.matter = .no :=
  missing_iff _ _
example : tests check_34028403cd11_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第十条（节选）　常务委员会办事机构和工作机构负责常务委员会行使监督职权的有关工作。
直接负责事项
-/
def check_937e2cef25da_10 : Rule := ⟨.direct, "常务委员会办事机构和工作机构", "常务委员会行使监督职权的有关工作"⟩
theorem rule_937e2cef25da_10 (x : Record) :
    assess check_937e2cef25da_10 x = .missing ↔
      x.inScope check_937e2cef25da_10.office check_937e2cef25da_10.matter = .yes ∧
      allocation check_937e2cef25da_10 x = .yes ∧ x.performed check_937e2cef25da_10.office check_937e2cef25da_10.matter = .no :=
  missing_iff _ _
example : tests check_937e2cef25da_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第四条（节选）　土地开发整理机构负责土地开发整理的具体工作。
直接负责事项
-/
def check_1cfac0445d67_4 : Rule := ⟨.direct, "土地开发整理机构", "土地开发整理的具体工作"⟩
theorem rule_1cfac0445d67_4 (x : Record) :
    assess check_1cfac0445d67_4 x = .missing ↔
      x.inScope check_1cfac0445d67_4.office check_1cfac0445d67_4.matter = .yes ∧
      allocation check_1cfac0445d67_4 x = .yes ∧ x.performed check_1cfac0445d67_4.office check_1cfac0445d67_4.matter = .no :=
  missing_iff _ _
example : tests check_1cfac0445d67_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第四条（节选）　县级以上人民政府土地管理部门负责本行政区域内的土地监察工作。
直接负责事项
-/
def check_5139f0d95453_4 : Rule := ⟨.direct, "县级以上人民政府土地管理部门", "本行政区域内的土地监察工作"⟩
theorem rule_5139f0d95453_4 (x : Record) :
    assess check_5139f0d95453_4 x = .missing ↔
      x.inScope check_5139f0d95453_4.office check_5139f0d95453_4.matter = .yes ∧
      allocation check_5139f0d95453_4 x = .yes ∧ x.performed check_5139f0d95453_4.office check_5139f0d95453_4.matter = .no :=
  missing_iff _ _
example : tests check_5139f0d95453_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第五条（节选）　设区的市（自治州）、县（市、区）人民政府地方金融监督管理部门负责本行政区域内地方金融监督管理、金融风险防范与处置等具体工作。
直接负责事项
-/
def check_3267d4dc36fb_5 : Rule := ⟨.direct, "设区的市（自治州）、县（市、区）人民政府地方金融监督管理部门", "本行政区域内地方金融监督管理、金融风险防范与处置等具体工作"⟩
theorem rule_3267d4dc36fb_5 (x : Record) :
    assess check_3267d4dc36fb_5 x = .missing ↔
      x.inScope check_3267d4dc36fb_5.office check_3267d4dc36fb_5.matter = .yes ∧
      allocation check_3267d4dc36fb_5 x = .yes ∧ x.performed check_3267d4dc36fb_5.office check_3267d4dc36fb_5.matter = .no :=
  missing_iff _ _
example : tests check_3267d4dc36fb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第六条（节选）　省人民政府城市管理主管部门负责全省城市综合管理工作的业务指导、组织协调、监督检查。
直接负责事项
-/
def check_c80f74b9c063_6 : Rule := ⟨.direct, "省人民政府城市管理主管部门", "全省城市综合管理工作的业务指导、组织协调、监督检查"⟩
theorem rule_c80f74b9c063_6 (x : Record) :
    assess check_c80f74b9c063_6 x = .missing ↔
      x.inScope check_c80f74b9c063_6.office check_c80f74b9c063_6.matter = .yes ∧
      allocation check_c80f74b9c063_6 x = .yes ∧ x.performed check_c80f74b9c063_6.office check_c80f74b9c063_6.matter = .no :=
  missing_iff _ _
example : tests check_c80f74b9c063_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第五条（节选）　有移民工作任务的设区的市、州、县（市、区）人民政府移民管理部门负责本行政区域的移民工作。
直接负责事项
-/
def check_154248f7cd84_5 : Rule := ⟨.direct, "有移民工作任务的设区的市、州、县（市、区）人民政府移民管理部门", "本行政区域的移民工作"⟩
theorem rule_154248f7cd84_5 (x : Record) :
    assess check_154248f7cd84_5 x = .missing ↔
      x.inScope check_154248f7cd84_5.office check_154248f7cd84_5.matter = .yes ∧
      allocation check_154248f7cd84_5 x = .yes ∧ x.performed check_154248f7cd84_5.office check_154248f7cd84_5.matter = .no :=
  missing_iff _ _
example : tests check_154248f7cd84_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设、交通运输、水利等部门在各自的职责范围内依法对有关行业、领域的安全生产工作实施监督管理。
职责分工事项
-/
def check_a33ab50857a3_5 : Rule := ⟨.allocated, "县级以上人民政府住房和城乡建设、交通运输、水利等部门", "依法对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_a33ab50857a3_5 (x : Record) :
    assess check_a33ab50857a3_5 x = .missing ↔
      x.inScope check_a33ab50857a3_5.office check_a33ab50857a3_5.matter = .yes ∧
      allocation check_a33ab50857a3_5 x = .yes ∧ x.performed check_a33ab50857a3_5.office check_a33ab50857a3_5.matter = .no :=
  missing_iff _ _
example : tests check_a33ab50857a3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第三条（节选）　县级以上人民政府财政部门负责指导、监督和管理本行政区域内的会计工作。
直接负责事项
-/
def check_a645d43621d8_3 : Rule := ⟨.direct, "县级以上人民政府财政部门", "指导、监督和管理本行政区域内的会计工作"⟩
theorem rule_a645d43621d8_3 (x : Record) :
    assess check_a645d43621d8_3 x = .missing ↔
      x.inScope check_a645d43621d8_3.office check_a645d43621d8_3.matter = .yes ∧
      allocation check_a645d43621d8_3 x = .yes ∧ x.performed check_a645d43621d8_3.office check_a645d43621d8_3.matter = .no :=
  missing_iff _ _
example : tests check_a645d43621d8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第四条（节选）　乡镇人民政府负责本行政区域内农村土地承包及承包合同管理工作。
直接负责事项
-/
def check_48c22238d545_4 : Rule := ⟨.direct, "乡镇人民政府", "本行政区域内农村土地承包及承包合同管理工作"⟩
theorem rule_48c22238d545_4 (x : Record) :
    assess check_48c22238d545_4 x = .missing ↔
      x.inScope check_48c22238d545_4.office check_48c22238d545_4.matter = .yes ∧
      allocation check_48c22238d545_4 x = .yes ∧ x.performed check_48c22238d545_4.office check_48c22238d545_4.matter = .no :=
  missing_iff _ _
example : tests check_48c22238d545_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第六条（节选）　县级以上人民政府农村工作部门负责组织、协调本行政区域内农民专业合作社工作。
直接负责事项
-/
def check_f303f6afd141_6 : Rule := ⟨.direct, "县级以上人民政府农村工作部门", "组织、协调本行政区域内农民专业合作社工作"⟩
theorem rule_f303f6afd141_6 (x : Record) :
    assess check_f303f6afd141_6 x = .missing ↔
      x.inScope check_f303f6afd141_6.office check_f303f6afd141_6.matter = .yes ∧
      allocation check_f303f6afd141_6 x = .yes ∧ x.performed check_f303f6afd141_6.office check_f303f6afd141_6.matter = .no :=
  missing_iff _ _
example : tests check_f303f6afd141_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第六条（节选）　各级妇女联合会、工会、共产主义青年团、残疾人联合会、老龄工作机构应当在各自职责范围内，维护家庭暴力受害人合法权益。
职责分工事项
-/
def check_953d6b5ac9f7_6 : Rule := ⟨.allocated, "各级妇女联合会、工会、共产主义青年团、残疾人联合会、老龄工作机构", "维护家庭暴力受害人合法权益"⟩
theorem rule_953d6b5ac9f7_6 (x : Record) :
    assess check_953d6b5ac9f7_6 x = .missing ↔
      x.inScope check_953d6b5ac9f7_6.office check_953d6b5ac9f7_6.matter = .yes ∧
      allocation check_953d6b5ac9f7_6 x = .yes ∧ x.performed check_953d6b5ac9f7_6.office check_953d6b5ac9f7_6.matter = .no :=
  missing_iff _ _
example : tests check_953d6b5ac9f7_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第三条（节选）　固体废物管理机构负责固体废物污染环境防治监督管理的具体工作。
直接负责事项
-/
def check_fc4674586c53_3 : Rule := ⟨.direct, "固体废物管理机构", "固体废物污染环境防治监督管理的具体工作"⟩
theorem rule_fc4674586c53_3 (x : Record) :
    assess check_fc4674586c53_3 x = .missing ↔
      x.inScope check_fc4674586c53_3.office check_fc4674586c53_3.matter = .yes ∧
      allocation check_fc4674586c53_3 x = .yes ∧ x.performed check_fc4674586c53_3.office check_fc4674586c53_3.matter = .no :=
  missing_iff _ _
example : tests check_fc4674586c53_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第五条（节选）　县级以上人民政府语言文字工作部门负责管理和监督本行政区域内的国家通用语言文字的使用。
直接负责事项
-/
def check_113011d98c25_5 : Rule := ⟨.direct, "县级以上人民政府语言文字工作部门", "管理和监督本行政区域内的国家通用语言文字的使用"⟩
theorem rule_113011d98c25_5 (x : Record) :
    assess check_113011d98c25_5 x = .missing ↔
      x.inScope check_113011d98c25_5.office check_113011d98c25_5.matter = .yes ∧
      allocation check_113011d98c25_5 x = .yes ∧ x.performed check_113011d98c25_5.office check_113011d98c25_5.matter = .no :=
  missing_iff _ _
example : tests check_113011d98c25_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第四条（节选）　县级以上人民政府发展改革、财政、人力资源社会保障、生态环境、住房城乡建设、水利、林业、统计等有关部门应当按照各自职责，做好土地管理相关工作。
职责分工事项
-/
def check_291b9d3cfd4d_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、人力资源社会保障、生态环境、住房城乡建设、水利、林业、统计等有关部门", "做好土地管理相关工作"⟩
theorem rule_291b9d3cfd4d_4 (x : Record) :
    assess check_291b9d3cfd4d_4 x = .missing ↔
      x.inScope check_291b9d3cfd4d_4.office check_291b9d3cfd4d_4.matter = .yes ∧
      allocation check_291b9d3cfd4d_4 x = .yes ∧ x.performed check_291b9d3cfd4d_4.office check_291b9d3cfd4d_4.matter = .no :=
  missing_iff _ _
example : tests check_291b9d3cfd4d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第三条（节选）　县级以上人民政府其他有关部门按照各自职责做好促进就业的相关工作。
职责分工事项
-/
def check_af64e3cfc67c_3 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好促进就业的相关工作"⟩
theorem rule_af64e3cfc67c_3 (x : Record) :
    assess check_af64e3cfc67c_3 x = .missing ↔
      x.inScope check_af64e3cfc67c_3.office check_af64e3cfc67c_3.matter = .yes ∧
      allocation check_af64e3cfc67c_3 x = .yes ∧ x.performed check_af64e3cfc67c_3.office check_af64e3cfc67c_3.matter = .no :=
  missing_iff _ _
example : tests check_af64e3cfc67c_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第五条（节选）　县级以上人民政府劳动和社会保障行政部门以及民政、财政、人事、价格、国土资源、发展与改革、公安等行政部门按照各自职责做好民办教育的有关工作。
职责分工事项
-/
def check_72f84cd5052d_5 : Rule := ⟨.allocated, "县级以上人民政府劳动和社会保障行政部门以及民政、财政、人事、价格、国土资源、发展与改革、公安等行政部门", "做好民办教育的有关工作"⟩
theorem rule_72f84cd5052d_5 (x : Record) :
    assess check_72f84cd5052d_5 x = .missing ↔
      x.inScope check_72f84cd5052d_5.office check_72f84cd5052d_5.matter = .yes ∧
      allocation check_72f84cd5052d_5 x = .yes ∧ x.performed check_72f84cd5052d_5.office check_72f84cd5052d_5.matter = .no :=
  missing_iff _ _
example : tests check_72f84cd5052d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十三条（节选）　县级以上人民政府发展和改革、财政、城乡规划、住房和城乡建设、市场监督管理、教育、人力资源和社会保障等部门在各自职责范围内做好消防工作。
职责分工事项
-/
def check_043552042f00_13 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、财政、城乡规划、住房和城乡建设、市场监督管理、教育、人力资源和社会保障等部门", "做好消防工作"⟩
theorem rule_043552042f00_13 (x : Record) :
    assess check_043552042f00_13 x = .missing ↔
      x.inScope check_043552042f00_13.office check_043552042f00_13.matter = .yes ∧
      allocation check_043552042f00_13 x = .yes ∧ x.performed check_043552042f00_13.office check_043552042f00_13.matter = .no :=
  missing_iff _ _
example : tests check_043552042f00_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第五条（节选）　省人民政府工业和信息化行政主管部门负责组织、协调全省的清洁生产促进工作。
直接负责事项
-/
def check_60933b87521f_5 : Rule := ⟨.direct, "省人民政府工业和信息化行政主管部门", "组织、协调全省的清洁生产促进工作"⟩
theorem rule_60933b87521f_5 (x : Record) :
    assess check_60933b87521f_5 x = .missing ↔
      x.inScope check_60933b87521f_5.office check_60933b87521f_5.matter = .yes ∧
      allocation check_60933b87521f_5 x = .yes ∧ x.performed check_60933b87521f_5.office check_60933b87521f_5.matter = .no :=
  missing_iff _ _
example : tests check_60933b87521f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责做好港口的相关行政管理工作。
职责分工事项
-/
def check_45418695b22d_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好港口的相关行政管理工作"⟩
theorem rule_45418695b22d_4 (x : Record) :
    assess check_45418695b22d_4 x = .missing ↔
      x.inScope check_45418695b22d_4.office check_45418695b22d_4.matter = .yes ∧
      allocation check_45418695b22d_4 x = .yes ∧ x.performed check_45418695b22d_4.office check_45418695b22d_4.matter = .no :=
  missing_iff _ _
example : tests check_45418695b22d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第四条（节选）　县级以上人民政府卫生行政部门负责本行政区域内献血工作的监督管理。
直接负责事项
-/
def check_47a5c4ea0190_4 : Rule := ⟨.direct, "县级以上人民政府卫生行政部门", "本行政区域内献血工作的监督管理"⟩
theorem rule_47a5c4ea0190_4 (x : Record) :
    assess check_47a5c4ea0190_4 x = .missing ↔
      x.inScope check_47a5c4ea0190_4.office check_47a5c4ea0190_4.matter = .yes ∧
      allocation check_47a5c4ea0190_4 x = .yes ∧ x.performed check_47a5c4ea0190_4.office check_47a5c4ea0190_4.matter = .no :=
  missing_iff _ _
example : tests check_47a5c4ea0190_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第四条（节选）　其他部门按照各自职责，做好老年人权益保障工作。
职责分工事项
-/
def check_7771e2965c12_4 : Rule := ⟨.allocated, "其他部门", "做好老年人权益保障工作"⟩
theorem rule_7771e2965c12_4 (x : Record) :
    assess check_7771e2965c12_4 x = .missing ↔
      x.inScope check_7771e2965c12_4.office check_7771e2965c12_4.matter = .yes ∧
      allocation check_7771e2965c12_4 x = .yes ∧ x.performed check_7771e2965c12_4.office check_7771e2965c12_4.matter = .no :=
  missing_iff _ _
example : tests check_7771e2965c12_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a288383ef1
原文节选
第三条（节选）　设区的市、自治州、县（市、区）人民政府管理节能工作的部门负责本行政区域内节能监督管理工作。
直接负责事项
-/
def check_4c35e58240bc_3 : Rule := ⟨.direct, "设区的市、自治州、县（市、区）人民政府管理节能工作的部门", "本行政区域内节能监督管理工作"⟩
theorem rule_4c35e58240bc_3 (x : Record) :
    assess check_4c35e58240bc_3 x = .missing ↔
      x.inScope check_4c35e58240bc_3.office check_4c35e58240bc_3.matter = .yes ∧
      allocation check_4c35e58240bc_3 x = .yes ∧ x.performed check_4c35e58240bc_3.office check_4c35e58240bc_3.matter = .no :=
  missing_iff _ _
example : tests check_4c35e58240bc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第四条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_bd2f37a387fe_4 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_bd2f37a387fe_4 (x : Record) :
    assess check_bd2f37a387fe_4 x = .missing ↔
      x.inScope check_bd2f37a387fe_4.office check_bd2f37a387fe_4.matter = .yes ∧
      allocation check_bd2f37a387fe_4 x = .yes ∧ x.performed check_bd2f37a387fe_4.office check_bd2f37a387fe_4.matter = .no :=
  missing_iff _ _
example : tests check_bd2f37a387fe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第四条（节选）　县级以上人民政府文化主管部门负责本行政区域内的非物质文化遗产保护、保存的组织、协调、监督和管理工作；
直接负责事项
-/
def check_026da5afed9f_4 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内的非物质文化遗产保护、保存的组织、协调、监督和管理工作"⟩
theorem rule_026da5afed9f_4 (x : Record) :
    assess check_026da5afed9f_4 x = .missing ↔
      x.inScope check_026da5afed9f_4.office check_026da5afed9f_4.matter = .yes ∧
      allocation check_026da5afed9f_4 x = .yes ∧ x.performed check_026da5afed9f_4.office check_026da5afed9f_4.matter = .no :=
  missing_iff _ _
example : tests check_026da5afed9f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十二条（节选）　公安、教育、文化和旅游、市场监督管理等行政部门应当按照各自的职责加强学校及其周围环境的社会治安综合治理。
职责分工事项
-/
def check_edab4d55ca21_12 : Rule := ⟨.allocated, "公安、教育、文化和旅游、市场监督管理等行政部门", "加强学校及其周围环境的社会治安综合治理"⟩
theorem rule_edab4d55ca21_12 (x : Record) :
    assess check_edab4d55ca21_12 x = .missing ↔
      x.inScope check_edab4d55ca21_12.office check_edab4d55ca21_12.matter = .yes ∧
      allocation check_edab4d55ca21_12 x = .yes ∧ x.performed check_edab4d55ca21_12.office check_edab4d55ca21_12.matter = .no :=
  missing_iff _ _
example : tests check_edab4d55ca21_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十二条（节选）　审计机关负责审计地方金融机构及其直属单位的资产、负债、损益状况。
直接负责事项
-/
def check_eea4adf1c38c_12 : Rule := ⟨.direct, "审计机关", "审计地方金融机构及其直属单位的资产、负债、损益状况"⟩
theorem rule_eea4adf1c38c_12 (x : Record) :
    assess check_eea4adf1c38c_12 x = .missing ↔
      x.inScope check_eea4adf1c38c_12.office check_eea4adf1c38c_12.matter = .yes ∧
      allocation check_eea4adf1c38c_12 x = .yes ∧ x.performed check_eea4adf1c38c_12.office check_eea4adf1c38c_12.matter = .no :=
  missing_iff _ _
example : tests check_eea4adf1c38c_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第六条（节选）　县级以上人民政府妇女儿童工作委员会负责组织、协调、指导、督促有关部门和单位做好家庭教育工作。
直接负责事项
-/
def check_1a7c0d9fe3ff_6 : Rule := ⟨.direct, "县级以上人民政府妇女儿童工作委员会", "组织、协调、指导、督促有关部门和单位做好家庭教育工作"⟩
theorem rule_1a7c0d9fe3ff_6 (x : Record) :
    assess check_1a7c0d9fe3ff_6 x = .missing ↔
      x.inScope check_1a7c0d9fe3ff_6.office check_1a7c0d9fe3ff_6.matter = .yes ∧
      allocation check_1a7c0d9fe3ff_6 x = .yes ∧ x.performed check_1a7c0d9fe3ff_6.office check_1a7c0d9fe3ff_6.matter = .no :=
  missing_iff _ _
example : tests check_1a7c0d9fe3ff_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省居民自建房安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01854d9cf0c54147
原文节选
第三条（节选）　县级以上人民政府农业农村主管部门负责指导本行政区域内农村居民自建房宅基地管理。
直接负责事项
-/
def check_908427f30307_3 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "指导本行政区域内农村居民自建房宅基地管理"⟩
theorem rule_908427f30307_3 (x : Record) :
    assess check_908427f30307_3 x = .missing ↔
      x.inScope check_908427f30307_3.office check_908427f30307_3.matter = .yes ∧
      allocation check_908427f30307_3 x = .yes ∧ x.performed check_908427f30307_3.office check_908427f30307_3.matter = .no :=
  missing_iff _ _
example : tests check_908427f30307_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第五条（节选）　崀山风景名胜区管理机构负责崀山风景名胜区的保护、利用和统一管理工作。
直接负责事项
-/
def check_a7a7aa1d3ac1_5 : Rule := ⟨.direct, "崀山风景名胜区管理机构", "崀山风景名胜区的保护、利用和统一管理工作"⟩
theorem rule_a7a7aa1d3ac1_5 (x : Record) :
    assess check_a7a7aa1d3ac1_5 x = .missing ↔
      x.inScope check_a7a7aa1d3ac1_5.office check_a7a7aa1d3ac1_5.matter = .yes ∧
      allocation check_a7a7aa1d3ac1_5 x = .yes ∧ x.performed check_a7a7aa1d3ac1_5.office check_a7a7aa1d3ac1_5.matter = .no :=
  missing_iff _ _
example : tests check_a7a7aa1d3ac1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设行政管理部门负责对本行政区域内建筑市场实施统一监督管理。
直接负责事项
-/
def check_67368b9b6757_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设行政管理部门", "对本行政区域内建筑市场实施统一监督管理"⟩
theorem rule_67368b9b6757_5 (x : Record) :
    assess check_67368b9b6757_5 x = .missing ↔
      x.inScope check_67368b9b6757_5.office check_67368b9b6757_5.matter = .yes ∧
      allocation check_67368b9b6757_5 x = .yes ∧ x.performed check_67368b9b6757_5.office check_67368b9b6757_5.matter = .no :=
  missing_iff _ _
example : tests check_67368b9b6757_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第五条（节选）　省人民政府建设行政主管部门和有关部门负责发布推广应用和淘汰使用的工程建设材料、工艺、设备和技术的目录。
直接负责事项
-/
def check_c7d028f60503_5 : Rule := ⟨.direct, "省人民政府建设行政主管部门和有关部门", "发布推广应用和淘汰使用的工程建设材料、工艺、设备和技术的目录"⟩
theorem rule_c7d028f60503_5 (x : Record) :
    assess check_c7d028f60503_5 x = .missing ↔
      x.inScope check_c7d028f60503_5.office check_c7d028f60503_5.matter = .yes ∧
      allocation check_c7d028f60503_5 x = .yes ∧ x.performed check_c7d028f60503_5.office check_c7d028f60503_5.matter = .no :=
  missing_iff _ _
example : tests check_c7d028f60503_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第五条（节选）　省人民政府发展和改革部门负责统筹全省开发区的指导协调、管理服务、综合评价等工作。
直接负责事项
-/
def check_119c4f63454a_5 : Rule := ⟨.direct, "省人民政府发展和改革部门", "统筹全省开发区的指导协调、管理服务、综合评价等工作"⟩
theorem rule_119c4f63454a_5 (x : Record) :
    assess check_119c4f63454a_5 x = .missing ↔
      x.inScope check_119c4f63454a_5.office check_119c4f63454a_5.matter = .yes ∧
      allocation check_119c4f63454a_5 x = .yes ∧ x.performed check_119c4f63454a_5.office check_119c4f63454a_5.matter = .no :=
  missing_iff _ _
example : tests check_119c4f63454a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第五条（节选）　县级以上人民政府商务主管部门负责统筹协调、督促指导开放型经济促进的相关工作。
直接负责事项
-/
def check_30369ea3c088_5 : Rule := ⟨.direct, "县级以上人民政府商务主管部门", "统筹协调、督促指导开放型经济促进的相关工作"⟩
theorem rule_30369ea3c088_5 (x : Record) :
    assess check_30369ea3c088_5 x = .missing ↔
      x.inScope check_30369ea3c088_5.office check_30369ea3c088_5.matter = .yes ∧
      allocation check_30369ea3c088_5 x = .yes ∧ x.performed check_30369ea3c088_5.office check_30369ea3c088_5.matter = .no :=
  missing_iff _ _
example : tests check_30369ea3c088_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第六条（节选）　县级以上人民政府志愿服务工作协调机构负责规划、指导、协调和促进本行政区域内的志愿服务活动。
直接负责事项
-/
def check_5f2c037b88ce_6 : Rule := ⟨.direct, "县级以上人民政府志愿服务工作协调机构", "规划、指导、协调和促进本行政区域内的志愿服务活动"⟩
theorem rule_5f2c037b88ce_6 (x : Record) :
    assess check_5f2c037b88ce_6 x = .missing ↔
      x.inScope check_5f2c037b88ce_6.office check_5f2c037b88ce_6.matter = .yes ∧
      allocation check_5f2c037b88ce_6 x = .yes ∧ x.performed check_5f2c037b88ce_6.office check_5f2c037b88ce_6.matter = .no :=
  missing_iff _ _
example : tests check_5f2c037b88ce_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第五条（节选）　省、设区的市、自治州、革命老区县（市、区）人民政府革命老区工作主管部门负责扶持革命老区发展工作。
直接负责事项
-/
def check_6e03cfe2ca23_5 : Rule := ⟨.direct, "省、设区的市、自治州、革命老区县（市、区）人民政府革命老区工作主管部门", "扶持革命老区发展工作"⟩
theorem rule_6e03cfe2ca23_5 (x : Record) :
    assess check_6e03cfe2ca23_5 x = .missing ↔
      x.inScope check_6e03cfe2ca23_5.office check_6e03cfe2ca23_5.matter = .yes ∧
      allocation check_6e03cfe2ca23_5 x = .yes ∧ x.performed check_6e03cfe2ca23_5.office check_6e03cfe2ca23_5.matter = .no :=
  missing_iff _ _
example : tests check_6e03cfe2ca23_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十条（节选）　省、设区的市、自治州、革命老区县（市、区）人民政府财政、审计、监察等部门应当按照各自职责，加强对扶持革命老区发展资金使用情况的监督检查。
职责分工事项
-/
def check_6e03cfe2ca23_10 : Rule := ⟨.allocated, "省、设区的市、自治州、革命老区县（市、区）人民政府财政、审计、监察等部门", "加强对扶持革命老区发展资金使用情况的监督检查"⟩
theorem rule_6e03cfe2ca23_10 (x : Record) :
    assess check_6e03cfe2ca23_10 x = .missing ↔
      x.inScope check_6e03cfe2ca23_10.office check_6e03cfe2ca23_10.matter = .yes ∧
      allocation check_6e03cfe2ca23_10 x = .yes ∧ x.performed check_6e03cfe2ca23_10.office check_6e03cfe2ca23_10.matter = .no :=
  missing_iff _ _
example : tests check_6e03cfe2ca23_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_62f449e0197c_3 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_62f449e0197c_3 (x : Record) :
    assess check_62f449e0197c_3 x = .missing ↔
      x.inScope check_62f449e0197c_3.office check_62f449e0197c_3.matter = .yes ∧
      allocation check_62f449e0197c_3 x = .yes ∧ x.performed check_62f449e0197c_3.office check_62f449e0197c_3.matter = .no :=
  missing_iff _ _
example : tests check_62f449e0197c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责，做好新型墙体材料推广应用的有关工作。
职责分工事项
-/
def check_3c67da2c6372_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好新型墙体材料推广应用的有关工作"⟩
theorem rule_3c67da2c6372_4 (x : Record) :
    assess check_3c67da2c6372_4 x = .missing ↔
      x.inScope check_3c67da2c6372_4.office check_3c67da2c6372_4.matter = .yes ∧
      allocation check_3c67da2c6372_4 x = .yes ∧ x.performed check_3c67da2c6372_4.office check_3c67da2c6372_4.matter = .no :=
  missing_iff _ _
example : tests check_3c67da2c6372_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第二条（节选）　县级以上人民政府交通运输、卫生健康、教育、自然资源、文化和旅游、体育、财政、城市管理、应急管理、广播电视等部门应当按照各自职责做好无障碍环境建设工作。
职责分工事项
-/
def check_16f71831bde0_2 : Rule := ⟨.allocated, "县级以上人民政府交通运输、卫生健康、教育、自然资源、文化和旅游、体育、财政、城市管理、应急管理、广播电视等部门", "做好无障碍环境建设工作"⟩
theorem rule_16f71831bde0_2 (x : Record) :
    assess check_16f71831bde0_2 x = .missing ↔
      x.inScope check_16f71831bde0_2.office check_16f71831bde0_2.matter = .yes ∧
      allocation check_16f71831bde0_2 x = .yes ∧ x.performed check_16f71831bde0_2.office check_16f71831bde0_2.matter = .no :=
  missing_iff _ _
example : tests check_16f71831bde0_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第四条（节选）　县级以上人民政府水行政主管部门负责水能资源开发利用的统一监督管理。
直接负责事项
-/
def check_f565fc4ebdf5_4 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "水能资源开发利用的统一监督管理"⟩
theorem rule_f565fc4ebdf5_4 (x : Record) :
    assess check_f565fc4ebdf5_4 x = .missing ↔
      x.inScope check_f565fc4ebdf5_4.office check_f565fc4ebdf5_4.matter = .yes ∧
      allocation check_f565fc4ebdf5_4 x = .yes ∧ x.performed check_f565fc4ebdf5_4.office check_f565fc4ebdf5_4.matter = .no :=
  missing_iff _ _
example : tests check_f565fc4ebdf5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第六条（节选）　县级以上人民政府公安机关负责查处河道采砂及其管理活动中的违法犯罪行为。
直接负责事项
-/
def check_21f949f58c39_6 : Rule := ⟨.direct, "县级以上人民政府公安机关", "查处河道采砂及其管理活动中的违法犯罪行为"⟩
theorem rule_21f949f58c39_6 (x : Record) :
    assess check_21f949f58c39_6 x = .missing ↔
      x.inScope check_21f949f58c39_6.office check_21f949f58c39_6.matter = .yes ∧
      allocation check_21f949f58c39_6 x = .yes ∧ x.performed check_21f949f58c39_6.office check_21f949f58c39_6.matter = .no :=
  missing_iff _ _
example : tests check_21f949f58c39_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第五条（节选）　县级以上人民政府发展和改革、工业和信息化、财政、自然资源、住房和城乡建设、城市管理、水行政、应急管理、市场监督管理等有关部门应当按照各自职责，做好货运车辆超限超载治理工作。
职责分工事项
-/
def check_58d2dc9e7847_5 : Rule := ⟨.allocated, "县级以上人民政府发展和改革、工业和信息化、财政、自然资源、住房和城乡建设、城市管理、水行政、应急管理、市场监督管理等有关部门", "做好货运车辆超限超载治理工作"⟩
theorem rule_58d2dc9e7847_5 (x : Record) :
    assess check_58d2dc9e7847_5 x = .missing ↔
      x.inScope check_58d2dc9e7847_5.office check_58d2dc9e7847_5.matter = .yes ∧
      allocation check_58d2dc9e7847_5 x = .yes ∧ x.performed check_58d2dc9e7847_5.office check_58d2dc9e7847_5.matter = .no :=
  missing_iff _ _
example : tests check_58d2dc9e7847_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第五条（节选）　洞庭湖区设区的市、县（市、区）人民政府水行政主管部门负责本行政区域内水利管理工作。
直接负责事项
-/
def check_ef5783cf724e_5 : Rule := ⟨.direct, "洞庭湖区设区的市、县（市、区）人民政府水行政主管部门", "本行政区域内水利管理工作"⟩
theorem rule_ef5783cf724e_5 (x : Record) :
    assess check_ef5783cf724e_5 x = .missing ↔
      x.inScope check_ef5783cf724e_5.office check_ef5783cf724e_5.matter = .yes ∧
      allocation check_ef5783cf724e_5 x = .yes ∧ x.performed check_ef5783cf724e_5.office check_ef5783cf724e_5.matter = .no :=
  missing_iff _ _
example : tests check_ef5783cf724e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第三条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案物价格鉴证活动的监督管理。
直接负责事项
-/
def check_1e5077812212_3 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内涉案物价格鉴证活动的监督管理"⟩
theorem rule_1e5077812212_3 (x : Record) :
    assess check_1e5077812212_3 x = .missing ↔
      x.inScope check_1e5077812212_3.office check_1e5077812212_3.matter = .yes ∧
      allocation check_1e5077812212_3 x = .yes ∧ x.performed check_1e5077812212_3.office check_1e5077812212_3.matter = .no :=
  missing_iff _ _
example : tests check_1e5077812212_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第六条（节选）　湘江流域县级以上人民政府水利、环境保护、交通运输、发展和改革、国土资源、林业、农业、畜牧水产等有关部门应当按照各自职责，做好本行政区域内湘江保护的有关工作。
职责分工事项
-/
def check_e44140fc931c_6 : Rule := ⟨.allocated, "湘江流域县级以上人民政府水利、环境保护、交通运输、发展和改革、国土资源、林业、农业、畜牧水产等有关部门", "做好本行政区域内湘江保护的有关工作"⟩
theorem rule_e44140fc931c_6 (x : Record) :
    assess check_e44140fc931c_6 x = .missing ↔
      x.inScope check_e44140fc931c_6.office check_e44140fc931c_6.matter = .yes ∧
      allocation check_e44140fc931c_6 x = .yes ∧ x.performed check_e44140fc931c_6.office check_e44140fc931c_6.matter = .no :=
  missing_iff _ _
example : tests check_e44140fc931c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第三条（节选）　省人民政府住房和城乡建设主管部门负责全省的燃气管理工作。
直接负责事项
-/
def check_f34796336f02_3 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "全省的燃气管理工作"⟩
theorem rule_f34796336f02_3 (x : Record) :
    assess check_f34796336f02_3 x = .missing ↔
      x.inScope check_f34796336f02_3.office check_f34796336f02_3.matter = .yes ∧
      allocation check_f34796336f02_3 x = .yes ∧ x.performed check_f34796336f02_3.office check_f34796336f02_3.matter = .no :=
  missing_iff _ _
example : tests check_f34796336f02_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第五条（节选）　爱卫会各成员部门应当按照各自的职责，做好爱国卫生工作。
职责分工事项
-/
def check_e37cac71110d_5 : Rule := ⟨.allocated, "爱卫会各成员部门", "做好爱国卫生工作"⟩
theorem rule_e37cac71110d_5 (x : Record) :
    assess check_e37cac71110d_5 x = .missing ↔
      x.inScope check_e37cac71110d_5.office check_e37cac71110d_5.matter = .yes ∧
      allocation check_e37cac71110d_5 x = .yes ∧ x.performed check_e37cac71110d_5.office check_e37cac71110d_5.matter = .no :=
  missing_iff _ _
example : tests check_e37cac71110d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第四条（节选）　著作权主管部门负责著作权的保护和促进工作；
直接负责事项
-/
def check_e35dfb48d30c_4 : Rule := ⟨.direct, "著作权主管部门", "著作权的保护和促进工作"⟩
theorem rule_e35dfb48d30c_4 (x : Record) :
    assess check_e35dfb48d30c_4 x = .missing ↔
      x.inScope check_e35dfb48d30c_4.office check_e35dfb48d30c_4.matter = .yes ∧
      allocation check_e35dfb48d30c_4 x = .yes ∧ x.performed check_e35dfb48d30c_4.office check_e35dfb48d30c_4.matter = .no :=
  missing_iff _ _
example : tests check_e35dfb48d30c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十三条（节选）　金融监管部门负责对社会保险合作银行有关社会保障卡业务开展和工作人员行为进行监督。
直接负责事项
-/
def check_6201debd981a_23 : Rule := ⟨.direct, "金融监管部门", "对社会保险合作银行有关社会保障卡业务开展和工作人员行为进行监督"⟩
theorem rule_6201debd981a_23 (x : Record) :
    assess check_6201debd981a_23 x = .missing ↔
      x.inScope check_6201debd981a_23.office check_6201debd981a_23.matter = .yes ∧
      allocation check_6201debd981a_23 x = .yes ∧ x.performed check_6201debd981a_23.office check_6201debd981a_23.matter = .no :=
  missing_iff _ _
example : tests check_6201debd981a_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省社区居家养老助餐服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018519366cda145a
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责社区居家养老助餐服务的食品安全监督管理。
直接负责事项
-/
def check_444a93d7f56a_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "社区居家养老助餐服务的食品安全监督管理"⟩
theorem rule_444a93d7f56a_5 (x : Record) :
    assess check_444a93d7f56a_5 x = .missing ↔
      x.inScope check_444a93d7f56a_5.office check_444a93d7f56a_5.matter = .yes ∧
      allocation check_444a93d7f56a_5 x = .yes ∧ x.performed check_444a93d7f56a_5.office check_444a93d7f56a_5.matter = .no :=
  missing_iff _ _
example : tests check_444a93d7f56a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第四条（节选）　县级以上人民政府科学技术行政部门负责本行政区域的科学技术进步工作；
直接负责事项
-/
def check_93489db5f353_4 : Rule := ⟨.direct, "县级以上人民政府科学技术行政部门", "本行政区域的科学技术进步工作"⟩
theorem rule_93489db5f353_4 (x : Record) :
    assess check_93489db5f353_4 x = .missing ↔
      x.inScope check_93489db5f353_4.office check_93489db5f353_4.matter = .yes ∧
      allocation check_93489db5f353_4 x = .yes ∧ x.performed check_93489db5f353_4.office check_93489db5f353_4.matter = .no :=
  missing_iff _ _
example : tests check_93489db5f353_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第四条（节选）　省人民政府林业主管部门负责风景名胜区的监督管理工作。
直接负责事项
-/
def check_702541819ee8_4 : Rule := ⟨.direct, "省人民政府林业主管部门", "风景名胜区的监督管理工作"⟩
theorem rule_702541819ee8_4 (x : Record) :
    assess check_702541819ee8_4 x = .missing ↔
      x.inScope check_702541819ee8_4.office check_702541819ee8_4.matter = .yes ∧
      allocation check_702541819ee8_4 x = .yes ∧ x.performed check_702541819ee8_4.office check_702541819ee8_4.matter = .no :=
  missing_iff _ _
example : tests check_702541819ee8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第五条（节选）　新化县人民政府设置的风景名胜区管理机构负责风景名胜区的保护、利用和统一管理工作。
直接负责事项
-/
def check_702541819ee8_5 : Rule := ⟨.direct, "新化县人民政府设置的风景名胜区管理机构", "风景名胜区的保护、利用和统一管理工作"⟩
theorem rule_702541819ee8_5 (x : Record) :
    assess check_702541819ee8_5 x = .missing ↔
      x.inScope check_702541819ee8_5.office check_702541819ee8_5.matter = .yes ∧
      allocation check_702541819ee8_5 x = .yes ∧ x.performed check_702541819ee8_5.office check_702541819ee8_5.matter = .no :=
  missing_iff _ _
example : tests check_702541819ee8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内绿色建筑发展的指导和监督管理工作。
直接负责事项
-/
def check_373c4c22b665_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内绿色建筑发展的指导和监督管理工作"⟩
theorem rule_373c4c22b665_5 (x : Record) :
    assess check_373c4c22b665_5 x = .missing ↔
      x.inScope check_373c4c22b665_5.office check_373c4c22b665_5.matter = .yes ∧
      allocation check_373c4c22b665_5 x = .yes ∧ x.performed check_373c4c22b665_5.office check_373c4c22b665_5.matter = .no :=
  missing_iff _ _
example : tests check_373c4c22b665_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第二十四条（节选）　县级以上人民政府市场监督管理、住房和城乡建设等部门应当按照各自职责，对绿色建材的质量进行监督检查。
职责分工事项
-/
def check_373c4c22b665_24 : Rule := ⟨.allocated, "县级以上人民政府市场监督管理、住房和城乡建设等部门", "对绿色建材的质量进行监督检查"⟩
theorem rule_373c4c22b665_24 (x : Record) :
    assess check_373c4c22b665_24 x = .missing ↔
      x.inScope check_373c4c22b665_24.office check_373c4c22b665_24.matter = .yes ∧
      allocation check_373c4c22b665_24 x = .yes ∧ x.performed check_373c4c22b665_24.office check_373c4c22b665_24.matter = .no :=
  missing_iff _ _
example : tests check_373c4c22b665_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第五条（节选）　县级以上人民政府工业和信息化、发展改革、科技、公安、财政、政务等部门和国家安全机关、省通信管理机构按照各自职责做好网络安全和信息化相关工作。
职责分工事项
-/
def check_b68416f482f4_5 : Rule := ⟨.allocated, "县级以上人民政府工业和信息化、发展改革、科技、公安、财政、政务等部门和国家安全机关、省通信管理机构", "做好网络安全和信息化相关工作"⟩
theorem rule_b68416f482f4_5 (x : Record) :
    assess check_b68416f482f4_5 x = .missing ↔
      x.inScope check_b68416f482f4_5.office check_b68416f482f4_5.matter = .yes ∧
      allocation check_b68416f482f4_5 x = .yes ∧ x.performed check_b68416f482f4_5.office check_b68416f482f4_5.matter = .no :=
  missing_iff _ _
example : tests check_b68416f482f4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第五条（节选）　县级以上人民政府国土资源、环境保护、水利、财政等部门按照各自的职责，做好耕地质量保护的有关工作。
职责分工事项
-/
def check_76716ab7445e_5 : Rule := ⟨.allocated, "县级以上人民政府国土资源、环境保护、水利、财政等部门", "做好耕地质量保护的有关工作"⟩
theorem rule_76716ab7445e_5 (x : Record) :
    assess check_76716ab7445e_5 x = .missing ↔
      x.inScope check_76716ab7445e_5.office check_76716ab7445e_5.matter = .yes ∧
      allocation check_76716ab7445e_5 x = .yes ∧ x.performed check_76716ab7445e_5.office check_76716ab7445e_5.matter = .no :=
  missing_iff _ _
example : tests check_76716ab7445e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第四条（节选）　血防区县级以上人民政府卫生、农业（畜牧兽医、渔业、农机）、水利、林业、交通等主管部门依照各自职责，负责本行政区域内的血防及其监督管理工作。
职责分工事项
-/
def check_1d70a33be870_4 : Rule := ⟨.allocated, "血防区县级以上人民政府卫生、农业（畜牧兽医、渔业、农机）、水利、林业、交通等主管部门", "负责本行政区域内的血防及其监督管理工作"⟩
theorem rule_1d70a33be870_4 (x : Record) :
    assess check_1d70a33be870_4 x = .missing ↔
      x.inScope check_1d70a33be870_4.office check_1d70a33be870_4.matter = .yes ∧
      allocation check_1d70a33be870_4 x = .yes ∧ x.performed check_1d70a33be870_4.office check_1d70a33be870_4.matter = .no :=
  missing_iff _ _
example : tests check_1d70a33be870_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第六条（节选）　省人民政府科学技术主管部门负责自创区建设的对口协调和业务指导工作。
直接负责事项
-/
def check_92f6502760a3_6 : Rule := ⟨.direct, "省人民政府科学技术主管部门", "自创区建设的对口协调和业务指导工作"⟩
theorem rule_92f6502760a3_6 (x : Record) :
    assess check_92f6502760a3_6 x = .missing ↔
      x.inScope check_92f6502760a3_6.office check_92f6502760a3_6.matter = .yes ∧
      allocation check_92f6502760a3_6 x = .yes ∧ x.performed check_92f6502760a3_6.office check_92f6502760a3_6.matter = .no :=
  missing_iff _ _
example : tests check_92f6502760a3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第四条（节选）　县级以上气象主管机构负责组织管理本行政区域内的防雷工作；
直接负责事项
-/
def check_b42ffe59787e_4 : Rule := ⟨.direct, "县级以上气象主管机构", "组织管理本行政区域内的防雷工作"⟩
theorem rule_b42ffe59787e_4 (x : Record) :
    assess check_b42ffe59787e_4 x = .missing ↔
      x.inScope check_b42ffe59787e_4.office check_b42ffe59787e_4.matter = .yes ∧
      allocation check_b42ffe59787e_4 x = .yes ∧ x.performed check_b42ffe59787e_4.office check_b42ffe59787e_4.matter = .no :=
  missing_iff _ _
example : tests check_b42ffe59787e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第五条（节选）　韶山市人民政府负责韶山风景名胜区的保护、建设和管理工作。
直接负责事项
-/
def check_0810c7e216df_5 : Rule := ⟨.direct, "韶山市人民政府", "韶山风景名胜区的保护、建设和管理工作"⟩
theorem rule_0810c7e216df_5 (x : Record) :
    assess check_0810c7e216df_5 x = .missing ↔
      x.inScope check_0810c7e216df_5.office check_0810c7e216df_5.matter = .yes ∧
      allocation check_0810c7e216df_5 x = .yes ∧ x.performed check_0810c7e216df_5.office check_0810c7e216df_5.matter = .no :=
  missing_iff _ _
example : tests check_0810c7e216df_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第五条（节选）　县级以上人民政府自然资源、生态环境、住房和城乡建设、水利、文化和旅游、文物、宗教等有关部门按照各自职责，做好风景名胜区的有关监督管理工作。
职责分工事项
-/
def check_5c502569772d_5 : Rule := ⟨.allocated, "县级以上人民政府自然资源、生态环境、住房和城乡建设、水利、文化和旅游、文物、宗教等有关部门", "做好风景名胜区的有关监督管理工作"⟩
theorem rule_5c502569772d_5 (x : Record) :
    assess check_5c502569772d_5 x = .missing ↔
      x.inScope check_5c502569772d_5.office check_5c502569772d_5.matter = .yes ∧
      allocation check_5c502569772d_5 x = .yes ∧ x.performed check_5c502569772d_5.office check_5c502569772d_5.matter = .no :=
  missing_iff _ _
example : tests check_5c502569772d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第六条（节选）　风景名胜区管理机构负责风景名胜区的保护、利用和统一管理工作。
直接负责事项
-/
def check_5c502569772d_6 : Rule := ⟨.direct, "风景名胜区管理机构", "风景名胜区的保护、利用和统一管理工作"⟩
theorem rule_5c502569772d_6 (x : Record) :
    assess check_5c502569772d_6 x = .missing ↔
      x.inScope check_5c502569772d_6.office check_5c502569772d_6.matter = .yes ∧
      allocation check_5c502569772d_6 x = .yes ∧ x.performed check_5c502569772d_6.office check_5c502569772d_6.matter = .no :=
  missing_iff _ _
example : tests check_5c502569772d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门负责对本行政区域内小作坊、小餐饮和食品摊贩的食品安全进行监督管理和指导。
直接负责事项
-/
def check_8f5076f2d086_4 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "对本行政区域内小作坊、小餐饮和食品摊贩的食品安全进行监督管理和指导"⟩
theorem rule_8f5076f2d086_4 (x : Record) :
    assess check_8f5076f2d086_4 x = .missing ↔
      x.inScope check_8f5076f2d086_4.office check_8f5076f2d086_4.matter = .yes ∧
      allocation check_8f5076f2d086_4 x = .yes ∧ x.performed check_8f5076f2d086_4.office check_8f5076f2d086_4.matter = .no :=
  missing_iff _ _
example : tests check_8f5076f2d086_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第四条（节选）　县级以上人民政府财政、经济、教育、国土资源、建设、农业等有关部门按照各自职责，做好高新技术发展的有关工作。
职责分工事项
-/
def check_416b856e0530_4 : Rule := ⟨.allocated, "县级以上人民政府财政、经济、教育、国土资源、建设、农业等有关部门", "做好高新技术发展的有关工作"⟩
theorem rule_416b856e0530_4 (x : Record) :
    assess check_416b856e0530_4 x = .missing ↔
      x.inScope check_416b856e0530_4.office check_416b856e0530_4.matter = .yes ∧
      allocation check_416b856e0530_4 x = .yes ∧ x.performed check_416b856e0530_4.office check_416b856e0530_4.matter = .no :=
  missing_iff _ _
example : tests check_416b856e0530_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
