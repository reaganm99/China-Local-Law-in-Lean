import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第三条（节选）　物业管理区域内中国共产党的基层组织，依照《中国共产党章程》的规定，积极发挥作用。
明列依据与办理记录核对
-/
def check_5f4a28452e50_3 : Rule :=
  ⟨"物业管理区域内中国共产党的基层组织，", .record, .rule, "依照《中国共产党章程》的规定", "积极发挥作用"⟩
theorem rule_5f4a28452e50_3 (e : Evidence) :
    review check_5f4a28452e50_3 e = .matched ↔ confirmed check_5f4a28452e50_3 e :=
  matched_iff check_5f4a28452e50_3 e
example : tests check_5f4a28452e50_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十一条（节选）　在茶园内建设直接用于或者服务于茶叶种植的生产设施和与生产直接关联的辅助设施符合设施农业用地申请条件的，按照设施农业用地有关规定办理。
明列依据与办理记录核对
-/
def check_91177504fb57_21 : Rule :=
  ⟨"在茶园内建设直接用于或者服务于茶叶种植的生产设施和与生产直接关联的辅助设施符合设施农业用地申请条件的，", .record, .rule, "按照设施农业用地有关规定", "办理"⟩
theorem rule_91177504fb57_21 (e : Evidence) :
    review check_91177504fb57_21 e = .matched ↔ confirmed check_91177504fb57_21 e :=
  matched_iff check_91177504fb57_21 e
example : tests check_91177504fb57_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十八条（节选）　城乡基层网格化服务管理工作主管部门（机构）根据工作需要，通过网格化服务管理信息平台，
实际情况和需要核对
-/
def check_8b3dcc4daedd_28 : Rule :=
  ⟨"城乡基层网格化服务管理工作主管部门（机构）", .record, .need, "根据工作需要", "通过网格化服务管理信息平台"⟩
theorem rule_8b3dcc4daedd_28 (e : Evidence) :
    review check_8b3dcc4daedd_28 e = .matched ↔ confirmed check_8b3dcc4daedd_28 e :=
  matched_iff check_8b3dcc4daedd_28 e
example : tests check_8b3dcc4daedd_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第四条（节选）　市、县（市、区）人民政府的发展和改革、财政、交通运输、水利、生态环境、林业、文化广电旅游体育、卫生健康、人力资源等行政主管部门以及广播电视、电力、通信、邮政等相关单位按照各自职责，做好村庄规划和建设管理的相关工作。
明列依据与办理记录核对
-/
def check_410b59294965_4 : Rule :=
  ⟨"市、县（市、区）人民政府的发展和改革、财政、交通运输、水利、生态环境、林业、文化广电旅游体育、卫生健康、人力资源等行政主管部门以及广播电视、电力、通信、邮政等相关单位", .record, .division, "按照各自职责", "做好村庄规划和建设管理的相关工作"⟩
theorem rule_410b59294965_4 (e : Evidence) :
    review check_410b59294965_4 e = .matched ↔ confirmed check_410b59294965_4 e :=
  matched_iff check_410b59294965_4 e
example : tests check_410b59294965_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
