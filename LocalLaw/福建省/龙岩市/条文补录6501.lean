import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第三十八条（节选）　采取隐瞒、欺诈等非法手段骗取本条例规定的各项扶持的，由县级以上文化和相关主管部门取消其享受扶持政策的资格，
明示承办与办理环节
-/
def check_c731c0733e39_38 : Rule :=
  ⟨"采取隐瞒、欺诈等非法手段骗取本条例规定的各项扶持的，", false, .department, "县级以上文化和相关主管部门", .response, "取消其享受扶持政策的资格"⟩
theorem rule_c731c0733e39_38 (e : Evidence) :
    review check_c731c0733e39_38 e = .matched ↔ confirmed check_c731c0733e39_38 e :=
  matched_iff check_c731c0733e39_38 e
example : tests check_c731c0733e39_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第三十条（节选）　违反本条例第十七条第二款规定，大型户外广告设置许可有效期届满后未延期或者延期申请未获得批准，未按照规定拆除的，由城市管理主管部门责令限期拆除；
明示承办与办理环节
-/
def check_3da722b0da77_30 : Rule :=
  ⟨"违反本条例第十七条第二款规定，大型户外广告设置许可有效期届满后未延期或者延期申请未获得批准，未按照规定拆除的，", false, .department, "城市管理主管部门", .order, "责令限期拆除"⟩
theorem rule_3da722b0da77_30 (e : Evidence) :
    review check_3da722b0da77_30 e = .matched ↔ confirmed check_3da722b0da77_30 e :=
  matched_iff check_3da722b0da77_30 e
example : tests check_3da722b0da77_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三条（节选）　本条例所称长汀水土流失区是指长汀县行政区域内的河田镇、三洲镇、濯田镇、策武镇、新桥镇、南山镇和涂坊镇等现有水土流失和曾经水土流失严重的区域，具体范围由长汀县人民政府划定并公告。
明示承办与办理环节
-/
def check_02ca895d971c_3 : Rule :=
  ⟨"本条例所称长汀水土流失区是指长汀县行政区域内的河田镇、三洲镇、濯田镇、策武镇、新桥镇、南山镇和涂坊镇等现有水土流失和曾经水土流失严重的区域，具体范围", false, .government, "长汀县人民政府", .decision, "划定并公告"⟩
theorem rule_02ca895d971c_3 (e : Evidence) :
    review check_02ca895d971c_3 e = .matched ↔ confirmed check_02ca895d971c_3 e :=
  matched_iff check_02ca895d971c_3 e
example : tests check_02ca895d971c_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第十一条（节选）　农村自备集中式饮用水水源地，由所在地乡镇人民政府提出意见，
明示承办与办理环节
-/
def check_c2062644816b_11 : Rule :=
  ⟨"农村自备集中式饮用水水源地，", false, .government, "所在地乡镇人民政府", .drafting, "提出意见"⟩
theorem rule_c2062644816b_11 (e : Evidence) :
    review check_c2062644816b_11 e = .matched ↔ confirmed check_c2062644816b_11 e :=
  matched_iff check_c2062644816b_11 e
example : tests check_c2062644816b_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
