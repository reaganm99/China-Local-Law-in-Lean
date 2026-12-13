import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十五条（节选）　违反本条例第二十二条规定情形之一的，由粮食和储备行政管理部门责令改正，
责令事项核对
-/
def check_1fdda9137c3d_45 : Rule := ⟨"违反本条例第二十二条规定情形之一的", "粮食和储备行政管理部门", "", .unmarked, "改正"⟩
theorem rule_1fdda9137c3d_45 (e : Evidence) :
    review check_1fdda9137c3d_45 e = .matched ↔ matched check_1fdda9137c3d_45 e :=
  matched_iff check_1fdda9137c3d_45 e
example : tests check_1fdda9137c3d_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十七条（节选）　违反本条例规定，拒不服从统一调度，不执行调度指令的，由县级以上人民政府水行政主管部门责令改正，
责令事项核对
-/
def check_d4cfe08f06ad_37 : Rule := ⟨"违反本条例规定，拒不服从统一调度，不执行调度指令的", "县级以上人民政府水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_d4cfe08f06ad_37 (e : Evidence) :
    review check_d4cfe08f06ad_37 e = .matched ↔ matched check_d4cfe08f06ad_37 e :=
  matched_iff check_d4cfe08f06ad_37 e
example : tests check_d4cfe08f06ad_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五十二条（节选）　有本条例第四十五条所列行为之一，给他人注册商标、专用标志专用权造成损害的，由县级以上人民政府市场监督管理部门责令立即停止违法行为，
立即指令核对
-/
def check_acb9fa39af93_52 : Rule := ⟨"有本条例第四十五条所列行为之一，给他人注册商标、专用标志专用权造成损害的", "县级以上人民政府市场监督管理部门", "", .immediate, "停止违法行为"⟩
theorem rule_acb9fa39af93_52 (e : Evidence) :
    review check_acb9fa39af93_52 e = .matched ↔ matched check_acb9fa39af93_52 e :=
  matched_iff check_acb9fa39af93_52 e
example : tests check_acb9fa39af93_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .timingGap, .matched, .timingGap, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五十二条（节选）　违反本条例第三十五条规定行为之一的，由县级以上人民政府市场监督管理部门依法责令立即停止违法行为，
立即指令核对
-/
def check_c53e3c463fea_52 : Rule := ⟨"违反本条例第三十五条规定行为之一的", "县级以上人民政府市场监督管理部门", "依法", .immediate, "停止违法行为"⟩
theorem rule_c53e3c463fea_52 (e : Evidence) :
    review check_c53e3c463fea_52 e = .matched ↔ matched check_c53e3c463fea_52 e :=
  matched_iff check_c53e3c463fea_52 e
example : tests check_c53e3c463fea_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .timingGap, .matched, .timingGap, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十六条（节选）　食品小作坊、小经营店和食品小摊点违反本条例第二十条规定情形之一的，由县级以上人民政府食品安全监督管理部门责令限期改正，
限期指令核对
-/
def check_a1ca83c44c25_36 : Rule := ⟨"食品小作坊、小经营店和食品小摊点违反本条例第二十条规定情形之一的", "县级以上人民政府食品安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_a1ca83c44c25_36 (e : Evidence) :
    review check_a1ca83c44c25_36 e = .matched ↔ matched check_a1ca83c44c25_36 e :=
  matched_iff check_a1ca83c44c25_36 e
example : tests check_a1ca83c44c25_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十七条（节选）　食品小作坊、小经营店和食品小摊点违反本条例第二十一条规定情形之一的，由县级以上人民政府食品安全监督管理部门责令限期改正，
限期指令核对
-/
def check_a1ca83c44c25_37 : Rule := ⟨"食品小作坊、小经营店和食品小摊点违反本条例第二十一条规定情形之一的", "县级以上人民政府食品安全监督管理部门", "", .deadline, "改正"⟩
theorem rule_a1ca83c44c25_37 (e : Evidence) :
    review check_a1ca83c44c25_37 e = .matched ↔ matched check_a1ca83c44c25_37 e :=
  matched_iff check_a1ca83c44c25_37 e
example : tests check_a1ca83c44c25_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
