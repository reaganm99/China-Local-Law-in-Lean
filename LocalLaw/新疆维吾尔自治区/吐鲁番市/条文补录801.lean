import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十四条（节选）　常务委员会有关工作机构负责督促立法规划和立法计划的落实。
直接负责事项
-/
def check_6a70113aa015_14 : Rule := ⟨.direct, "常务委员会有关工作机构", "督促立法规划和立法计划的落实"⟩
theorem rule_6a70113aa015_14 (x : Record) :
    assess check_6a70113aa015_14 x = .missing ↔
      x.inScope check_6a70113aa015_14.office check_6a70113aa015_14.matter = .yes ∧
      allocation check_6a70113aa015_14 x = .yes ∧ x.performed check_6a70113aa015_14.office check_6a70113aa015_14.matter = .no :=
  missing_iff _ _
example : tests check_6a70113aa015_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第六条（节选）　市、区（县）人民政府水行政主管部门负责本行政区域内的地下水资源监督管理工作。
直接负责事项
-/
def check_ae5f29ab3957_6 : Rule := ⟨.direct, "市、区（县）人民政府水行政主管部门", "本行政区域内的地下水资源监督管理工作"⟩
theorem rule_ae5f29ab3957_6 (x : Record) :
    assess check_ae5f29ab3957_6 x = .missing ↔
      x.inScope check_ae5f29ab3957_6.office check_ae5f29ab3957_6.matter = .yes ∧
      allocation check_ae5f29ab3957_6 x = .yes ∧ x.performed check_ae5f29ab3957_6.office check_ae5f29ab3957_6.matter = .no :=
  missing_iff _ _
example : tests check_ae5f29ab3957_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第五条（节选）　区（县）人民政府住房和城乡建设主管部门负责本行政区域内的城乡环境卫生管理工作。
直接负责事项
-/
def check_e4f296a0cd49_5 : Rule := ⟨.direct, "区（县）人民政府住房和城乡建设主管部门", "本行政区域内的城乡环境卫生管理工作"⟩
theorem rule_e4f296a0cd49_5 (x : Record) :
    assess check_e4f296a0cd49_5 x = .missing ↔
      x.inScope check_e4f296a0cd49_5.office check_e4f296a0cd49_5.matter = .yes ∧
      allocation check_e4f296a0cd49_5 x = .yes ∧ x.performed check_e4f296a0cd49_5.office check_e4f296a0cd49_5.matter = .no :=
  missing_iff _ _
example : tests check_e4f296a0cd49_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文节选
第三条（节选）　消防救援机构负责城镇居民住宅小区电动车停放充电消防安全的监督管理。
直接负责事项
-/
def check_0e5ddd85cdab_3 : Rule := ⟨.direct, "消防救援机构", "城镇居民住宅小区电动车停放充电消防安全的监督管理"⟩
theorem rule_0e5ddd85cdab_3 (x : Record) :
    assess check_0e5ddd85cdab_3 x = .missing ↔
      x.inScope check_0e5ddd85cdab_3.office check_0e5ddd85cdab_3.matter = .yes ∧
      allocation check_0e5ddd85cdab_3 x = .yes ∧ x.performed check_0e5ddd85cdab_3.office check_0e5ddd85cdab_3.matter = .no :=
  missing_iff _ _
example : tests check_0e5ddd85cdab_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第五条（节选）　市、区（县）气象主管机构负责本行政区域内大风灾害性天气的监测、预报预警、普查、风险评估和气候可行性论证等工作。
直接负责事项
-/
def check_afc1b4cfc2f7_5 : Rule := ⟨.direct, "市、区（县）气象主管机构", "本行政区域内大风灾害性天气的监测、预报预警、普查、风险评估和气候可行性论证等工作"⟩
theorem rule_afc1b4cfc2f7_5 (x : Record) :
    assess check_afc1b4cfc2f7_5 x = .missing ↔
      x.inScope check_afc1b4cfc2f7_5.office check_afc1b4cfc2f7_5.matter = .yes ∧
      allocation check_afc1b4cfc2f7_5 x = .yes ∧ x.performed check_afc1b4cfc2f7_5.office check_afc1b4cfc2f7_5.matter = .no :=
  missing_iff _ _
example : tests check_afc1b4cfc2f7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市婚丧事宜移风易俗规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf
原文节选
第四条（节选）　市、区县民政主管部门负责婚丧事宜移风易俗工作的指导、监督等工作。
直接负责事项
-/
def check_80b63f73ca76_4 : Rule := ⟨.direct, "市、区县民政主管部门", "婚丧事宜移风易俗工作的指导、监督等工作"⟩
theorem rule_80b63f73ca76_4 (x : Record) :
    assess check_80b63f73ca76_4 x = .missing ↔
      x.inScope check_80b63f73ca76_4.office check_80b63f73ca76_4.matter = .yes ∧
      allocation check_80b63f73ca76_4 x = .yes ∧ x.performed check_80b63f73ca76_4.office check_80b63f73ca76_4.matter = .no :=
  missing_iff _ _
example : tests check_80b63f73ca76_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第五条（节选）　市、区（县）精神文明建设委员会负责统筹推进本市行政区域内文明行为促进工作。
直接负责事项
-/
def check_830dcdfbbb1d_5 : Rule := ⟨.direct, "市、区（县）精神文明建设委员会", "统筹推进本市行政区域内文明行为促进工作"⟩
theorem rule_830dcdfbbb1d_5 (x : Record) :
    assess check_830dcdfbbb1d_5 x = .missing ↔
      x.inScope check_830dcdfbbb1d_5.office check_830dcdfbbb1d_5.matter = .yes ∧
      allocation check_830dcdfbbb1d_5 x = .yes ∧ x.performed check_830dcdfbbb1d_5.office check_830dcdfbbb1d_5.matter = .no :=
  missing_iff _ _
example : tests check_830dcdfbbb1d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第五条（节选）　市林业主管部门负责本市行政区域内林木资源保护管理工作。
直接负责事项
-/
def check_25ff0a544b86_5 : Rule := ⟨.direct, "市林业主管部门", "本市行政区域内林木资源保护管理工作"⟩
theorem rule_25ff0a544b86_5 (x : Record) :
    assess check_25ff0a544b86_5 x = .missing ↔
      x.inScope check_25ff0a544b86_5.office check_25ff0a544b86_5.matter = .yes ∧
      allocation check_25ff0a544b86_5 x = .yes ∧ x.performed check_25ff0a544b86_5.office check_25ff0a544b86_5.matter = .no :=
  missing_iff _ _
example : tests check_25ff0a544b86_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第六条（节选）　财政、水利、农业、国土资源、电力、交通、住房城乡建设（城乡规划）等部门依照各自职责配合做好林木管护工作。
职责分工事项
-/
def check_25ff0a544b86_6 : Rule := ⟨.allocated, "财政、水利、农业、国土资源、电力、交通、住房城乡建设（城乡规划）等部门", "配合做好林木管护工作"⟩
theorem rule_25ff0a544b86_6 (x : Record) :
    assess check_25ff0a544b86_6 x = .missing ↔
      x.inScope check_25ff0a544b86_6.office check_25ff0a544b86_6.matter = .yes ∧
      allocation check_25ff0a544b86_6 x = .yes ∧ x.performed check_25ff0a544b86_6.office check_25ff0a544b86_6.matter = .no :=
  missing_iff _ _
example : tests check_25ff0a544b86_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第五条（节选）　市、高昌区人民政府林业和草原主管部门负责组织、协调、指导和监督艾丁湖湿地保护工作。
直接负责事项
-/
def check_32a54ee923d0_5 : Rule := ⟨.direct, "市、高昌区人民政府林业和草原主管部门", "组织、协调、指导和监督艾丁湖湿地保护工作"⟩
theorem rule_32a54ee923d0_5 (x : Record) :
    assess check_32a54ee923d0_5 x = .missing ↔
      x.inScope check_32a54ee923d0_5.office check_32a54ee923d0_5.matter = .yes ∧
      allocation check_32a54ee923d0_5 x = .yes ∧ x.performed check_32a54ee923d0_5.office check_32a54ee923d0_5.matter = .no :=
  missing_iff _ _
example : tests check_32a54ee923d0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第四条（节选）　市、区（县）林业和草原、农业农村、市场监督管理、生态环境等部门按照各自职责，做好葡萄干质量管理相关工作。
职责分工事项
-/
def check_c22d4a6dd07b_4 : Rule := ⟨.allocated, "市、区（县）林业和草原、农业农村、市场监督管理、生态环境等部门", "做好葡萄干质量管理相关工作"⟩
theorem rule_c22d4a6dd07b_4 (x : Record) :
    assess check_c22d4a6dd07b_4 x = .missing ↔
      x.inScope check_c22d4a6dd07b_4.office check_c22d4a6dd07b_4.matter = .yes ∧
      allocation check_c22d4a6dd07b_4 x = .yes ∧ x.performed check_c22d4a6dd07b_4.office check_c22d4a6dd07b_4.matter = .no :=
  missing_iff _ _
example : tests check_c22d4a6dd07b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
