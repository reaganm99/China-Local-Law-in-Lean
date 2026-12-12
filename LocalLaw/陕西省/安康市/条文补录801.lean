import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第四条（节选）　市12345热线管理机构负责全市12345热线工作的运行管理、指导协调、评价问效、监督督办等工作。
直接负责事项
-/
def check_59eb8441898c_4 : Rule := ⟨.direct, "市12345热线管理机构", "全市12345热线工作的运行管理、指导协调、评价问效、监督督办等工作"⟩
theorem rule_59eb8441898c_4 (x : Record) :
    assess check_59eb8441898c_4 x = .missing ↔
      x.inScope check_59eb8441898c_4.office check_59eb8441898c_4.matter = .yes ∧
      allocation check_59eb8441898c_4 x = .yes ∧ x.performed check_59eb8441898c_4.office check_59eb8441898c_4.matter = .no :=
  missing_iff _ _
example : tests check_59eb8441898c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第七条（节选）　市、县（市、区）人民政府教育行政主管部门负责中小学劳动教育工作指导和日常监管。
直接负责事项
-/
def check_5861900f2674_7 : Rule := ⟨.direct, "市、县（市、区）人民政府教育行政主管部门", "中小学劳动教育工作指导和日常监管"⟩
theorem rule_5861900f2674_7 (x : Record) :
    assess check_5861900f2674_7 x = .missing ↔
      x.inScope check_5861900f2674_7.office check_5861900f2674_7.matter = .yes ∧
      allocation check_5861900f2674_7 x = .yes ∧ x.performed check_5861900f2674_7.office check_5861900f2674_7.matter = .no :=
  missing_iff _ _
example : tests check_5861900f2674_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第七条（节选）　市、县（市、区）自然资源主管部门负责历史文化街区保护规划的审查、报审以及历史文化街区内建设项目的规划审批工作。
直接负责事项
-/
def check_32044757cabb_7 : Rule := ⟨.direct, "市、县（市、区）自然资源主管部门", "历史文化街区保护规划的审查、报审以及历史文化街区内建设项目的规划审批工作"⟩
theorem rule_32044757cabb_7 (x : Record) :
    assess check_32044757cabb_7 x = .missing ↔
      x.inScope check_32044757cabb_7.office check_32044757cabb_7.matter = .yes ∧
      allocation check_32044757cabb_7 x = .yes ∧ x.performed check_32044757cabb_7.office check_32044757cabb_7.matter = .no :=
  missing_iff _ _
example : tests check_32044757cabb_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第六条（节选）　自然资源主管部门负责组织、协调、指导、监督因暴雨引发的地质灾害防治工作。
直接负责事项
-/
def check_4936727d4114_6 : Rule := ⟨.direct, "自然资源主管部门", "组织、协调、指导、监督因暴雨引发的地质灾害防治工作"⟩
theorem rule_4936727d4114_6 (x : Record) :
    assess check_4936727d4114_6 x = .missing ↔
      x.inScope check_4936727d4114_6.office check_4936727d4114_6.matter = .yes ∧
      allocation check_4936727d4114_6 x = .yes ∧ x.performed check_4936727d4114_6.office check_4936727d4114_6.matter = .no :=
  missing_iff _ _
example : tests check_4936727d4114_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第五条（节选）　财政、行政审批、交通运输、应急管理、国防动员、生态环境、数据等行政主管部门按照各自职责，做好机动车停车管理相关工作。
职责分工事项
-/
def check_70263bde4585_5 : Rule := ⟨.allocated, "财政、行政审批、交通运输、应急管理、国防动员、生态环境、数据等行政主管部门", "做好机动车停车管理相关工作"⟩
theorem rule_70263bde4585_5 (x : Record) :
    assess check_70263bde4585_5 x = .missing ↔
      x.inScope check_70263bde4585_5.office check_70263bde4585_5.matter = .yes ∧
      allocation check_70263bde4585_5 x = .yes ∧ x.performed check_70263bde4585_5.office check_70263bde4585_5.matter = .no :=
  missing_iff _ _
example : tests check_70263bde4585_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第五条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内的汉调二黄艺术保护传承发展工作。
直接负责事项
-/
def check_5b9ac36e4944_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内的汉调二黄艺术保护传承发展工作"⟩
theorem rule_5b9ac36e4944_5 (x : Record) :
    assess check_5b9ac36e4944_5 x = .missing ↔
      x.inScope check_5b9ac36e4944_5.office check_5b9ac36e4944_5.matter = .yes ∧
      allocation check_5b9ac36e4944_5 x = .yes ∧ x.performed check_5b9ac36e4944_5.office check_5b9ac36e4944_5.matter = .no :=
  missing_iff _ _
example : tests check_5b9ac36e4944_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第五条（节选）　汉阴县人民政府发展和改革、财政、自然资源、生态环境、住房和城乡建设、水利、农业农村、林业、文化和旅游广电、文物等有关部门在各自职责范围内，做好与凤堰梯田保护利用有关的工作。
职责分工事项
-/
def check_f31e7a2909a0_5 : Rule := ⟨.allocated, "汉阴县人民政府发展和改革、财政、自然资源、生态环境、住房和城乡建设、水利、农业农村、林业、文化和旅游广电、文物等有关部门", "做好与凤堰梯田保护利用有关的工作"⟩
theorem rule_f31e7a2909a0_5 (x : Record) :
    assess check_f31e7a2909a0_5 x = .missing ↔
      x.inScope check_f31e7a2909a0_5.office check_f31e7a2909a0_5.matter = .yes ∧
      allocation check_f31e7a2909a0_5 x = .yes ∧ x.performed check_f31e7a2909a0_5.office check_f31e7a2909a0_5.matter = .no :=
  missing_iff _ _
example : tests check_f31e7a2909a0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第五条（节选）　市、县（市、区）人民政府水行政主管部门负责本行政区域内河道的保护和监督管理工作。
直接负责事项
-/
def check_37668a2b39dc_5 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "本行政区域内河道的保护和监督管理工作"⟩
theorem rule_37668a2b39dc_5 (x : Record) :
    assess check_37668a2b39dc_5 x = .missing ↔
      x.inScope check_37668a2b39dc_5.office check_37668a2b39dc_5.matter = .yes ∧
      allocation check_37668a2b39dc_5 x = .yes ∧ x.performed check_37668a2b39dc_5.office check_37668a2b39dc_5.matter = .no :=
  missing_iff _ _
example : tests check_37668a2b39dc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第四条（节选）　公安机关负责烟花爆竹的公共安全管理。
直接负责事项
-/
def check_47d8b8d954ee_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹的公共安全管理"⟩
theorem rule_47d8b8d954ee_4 (x : Record) :
    assess check_47d8b8d954ee_4 x = .missing ↔
      x.inScope check_47d8b8d954ee_4.office check_47d8b8d954ee_4.matter = .yes ∧
      allocation check_47d8b8d954ee_4 x = .yes ∧ x.performed check_47d8b8d954ee_4.office check_47d8b8d954ee_4.matter = .no :=
  missing_iff _ _
example : tests check_47d8b8d954ee_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四十四条（节选）　街道办事处或者镇人民政府负责组建物业管理委员会。
直接负责事项
-/
def check_653562bb8a03_44 : Rule := ⟨.direct, "街道办事处或者镇人民政府", "组建物业管理委员会"⟩
theorem rule_653562bb8a03_44 (x : Record) :
    assess check_653562bb8a03_44 x = .missing ↔
      x.inScope check_653562bb8a03_44.office check_653562bb8a03_44.matter = .yes ∧
      allocation check_653562bb8a03_44 x = .yes ∧ x.performed check_653562bb8a03_44.office check_653562bb8a03_44.matter = .no :=
  missing_iff _ _
example : tests check_653562bb8a03_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第五条（节选）　农业农村、林业、水利、住房和城乡建设、应急管理、工业和信息化、城市管理、卫生健康、行政审批、教育等行政主管部门按照各自职责，做好生态文明建设相关工作。
职责分工事项
-/
def check_5d7e0c0b3893_5 : Rule := ⟨.allocated, "农业农村、林业、水利、住房和城乡建设、应急管理、工业和信息化、城市管理、卫生健康、行政审批、教育等行政主管部门", "做好生态文明建设相关工作"⟩
theorem rule_5d7e0c0b3893_5 (x : Record) :
    assess check_5d7e0c0b3893_5 x = .missing ↔
      x.inScope check_5d7e0c0b3893_5.office check_5d7e0c0b3893_5.matter = .yes ∧
      allocation check_5d7e0c0b3893_5 x = .yes ∧ x.performed check_5d7e0c0b3893_5.office check_5d7e0c0b3893_5.matter = .no :=
  missing_iff _ _
example : tests check_5d7e0c0b3893_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十三条（节选）　市、县（市、区）人民政府其他相关行政主管部门按照各自职责协助同级自然资源、水利等行政主管部门依法进行硒资源勘查、开采的监督管理工作。
职责分工事项
-/
def check_cb192b0190a6_13 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他相关行政主管部门", "协助同级自然资源、水利等行政主管部门依法进行硒资源勘查、开采的监督管理工作"⟩
theorem rule_cb192b0190a6_13 (x : Record) :
    assess check_cb192b0190a6_13 x = .missing ↔
      x.inScope check_cb192b0190a6_13.office check_cb192b0190a6_13.matter = .yes ∧
      allocation check_cb192b0190a6_13 x = .yes ∧ x.performed check_cb192b0190a6_13.office check_cb192b0190a6_13.matter = .no :=
  missing_iff _ _
example : tests check_cb192b0190a6_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第七条（节选）　市、县（市、区）文物行政主管部门负责本行政区域内红色文化遗存监督管理工作。
直接负责事项
-/
def check_279066df337a_7 : Rule := ⟨.direct, "市、县（市、区）文物行政主管部门", "本行政区域内红色文化遗存监督管理工作"⟩
theorem rule_279066df337a_7 (x : Record) :
    assess check_279066df337a_7 x = .missing ↔
      x.inScope check_279066df337a_7.office check_279066df337a_7.matter = .yes ∧
      allocation check_279066df337a_7 x = .yes ∧ x.performed check_279066df337a_7.office check_279066df337a_7.matter = .no :=
  missing_iff _ _
example : tests check_279066df337a_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十二条（节选）　市、县（市、区）文物行政主管部门负责开展本行政区域内的红色文化遗存认定工作。
直接负责事项
-/
def check_279066df337a_12 : Rule := ⟨.direct, "市、县（市、区）文物行政主管部门", "开展本行政区域内的红色文化遗存认定工作"⟩
theorem rule_279066df337a_12 (x : Record) :
    assess check_279066df337a_12 x = .missing ↔
      x.inScope check_279066df337a_12.office check_279066df337a_12.matter = .yes ∧
      allocation check_279066df337a_12 x = .yes ∧ x.performed check_279066df337a_12.office check_279066df337a_12.matter = .no :=
  missing_iff _ _
example : tests check_279066df337a_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二十六条（节选）　市、县（市、区）文物行政主管部门负责对红色文化遗存修缮、修复、保养活动进行指导和监督。
直接负责事项
-/
def check_279066df337a_26 : Rule := ⟨.direct, "市、县（市、区）文物行政主管部门", "对红色文化遗存修缮、修复、保养活动进行指导和监督"⟩
theorem rule_279066df337a_26 (x : Record) :
    assess check_279066df337a_26 x = .missing ↔
      x.inScope check_279066df337a_26.office check_279066df337a_26.matter = .yes ∧
      allocation check_279066df337a_26 x = .yes ∧ x.performed check_279066df337a_26.office check_279066df337a_26.matter = .no :=
  missing_iff _ _
example : tests check_279066df337a_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内陕南民歌保护传承发展工作。
直接负责事项
-/
def check_335dc8225a58_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内陕南民歌保护传承发展工作"⟩
theorem rule_335dc8225a58_6 (x : Record) :
    assess check_335dc8225a58_6 x = .missing ↔
      x.inScope check_335dc8225a58_6.office check_335dc8225a58_6.matter = .yes ∧
      allocation check_335dc8225a58_6 x = .yes ∧ x.performed check_335dc8225a58_6.office check_335dc8225a58_6.matter = .no :=
  missing_iff _ _
example : tests check_335dc8225a58_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
