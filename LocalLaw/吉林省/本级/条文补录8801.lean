import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十五条（节选）　候选人的提名人应当向主席团介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_d63fdf5fb53d_45 : Rule :=
  ⟨"候选人的提名人应当", "向主席团介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_d63fdf5fb53d_45 (e : Evidence) :
    review check_d63fdf5fb53d_45 e = .both ↔ e.scope = .yes ∧ e.record check_d63fdf5fb53d_45.first = .yes ∧
    e.record check_d63fdf5fb53d_45.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_d63fdf5fb53d_45 e
example : tests check_d63fdf5fb53d_45 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十九条（节选）　志愿服务组织开展专业性志愿服务，应当有相关专业技术人员参加并予以指导。
明示并列义务同案核对
-/
def check_00447b73b3b8_19 : Rule :=
  ⟨"志愿服务组织开展专业性志愿服务，应当", "有相关专业技术人员参加", "予以指导"⟩
theorem rule_00447b73b3b8_19 (e : Evidence) :
    review check_00447b73b3b8_19 e = .both ↔ e.scope = .yes ∧ e.record check_00447b73b3b8_19.first = .yes ∧
    e.record check_00447b73b3b8_19.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_00447b73b3b8_19 e
example : tests check_00447b73b3b8_19 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十六条（节选）　转让水能资源开发利用权，应当到原批准机关申报并办理变更手续。
明示并列义务同案核对
-/
def check_a85a2dc4d327_16 : Rule :=
  ⟨"转让水能资源开发利用权，应当", "到原批准机关申报", "办理变更手续"⟩
theorem rule_a85a2dc4d327_16 (e : Evidence) :
    review check_a85a2dc4d327_16 e = .both ↔ e.scope = .yes ∧ e.record check_a85a2dc4d327_16.first = .yes ∧
    e.record check_a85a2dc4d327_16.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a85a2dc4d327_16 e
example : tests check_a85a2dc4d327_16 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十一条（节选）　采伐森林、林木，必须按照法定时限完成更新造林任务，并严格执行更新造林合格证制度，
明示并列义务同案核对
-/
def check_7d0bac280339_31 : Rule :=
  ⟨"采伐森林、林木，必须", "按照法定时限完成更新造林任务", "严格执行更新造林合格证制度"⟩
theorem rule_7d0bac280339_31 (e : Evidence) :
    review check_7d0bac280339_31 e = .both ↔ e.scope = .yes ∧ e.record check_7d0bac280339_31.first = .yes ∧
    e.record check_7d0bac280339_31.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_7d0bac280339_31 e
example : tests check_7d0bac280339_31 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十五条（节选）　辐射项目的防护设施必须符合国家规定标准，并保证正常运行，
明示并列义务同案核对
-/
def check_480a04fad682_15 : Rule :=
  ⟨"辐射项目的防护设施必须", "符合国家规定标准", "保证正常运行"⟩
theorem rule_480a04fad682_15 (e : Evidence) :
    review check_480a04fad682_15 e = .both ↔ e.scope = .yes ∧ e.record check_480a04fad682_15.first = .yes ∧
    e.record check_480a04fad682_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_480a04fad682_15 e
example : tests check_480a04fad682_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
