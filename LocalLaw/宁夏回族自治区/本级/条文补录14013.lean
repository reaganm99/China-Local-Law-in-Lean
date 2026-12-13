import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第六十条（节选）　供热单位供热质量综合评价不合格的，由供热主管部门责令限期整改；
明示承办与办理环节
-/
def check_99fc5d1f9424_60 : Rule :=
  ⟨"供热单位供热质量综合评价不合格的，", false, .department, "供热主管部门", .order, "责令限期整改"⟩
theorem rule_99fc5d1f9424_60 (e : Evidence) :
    review check_99fc5d1f9424_60 e = .matched ↔ confirmed check_99fc5d1f9424_60 e :=
  matched_iff check_99fc5d1f9424_60 e
example : tests check_99fc5d1f9424_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第六十条（节选）　生活垃圾收集、运输单位将已经分类投放的生活垃圾混合收集、运输的，由县级以上人民政府环境卫生主管部门责令限期改正；
明示承办与办理环节
-/
def check_81eb94a0b204_60 : Rule :=
  ⟨"生活垃圾收集、运输单位将已经分类投放的生活垃圾混合收集、运输的，", false, .department, "县级以上人民政府环境卫生主管部门", .order, "责令限期改正"⟩
theorem rule_81eb94a0b204_60 (e : Evidence) :
    review check_81eb94a0b204_60 e = .matched ↔ confirmed check_81eb94a0b204_60 e :=
  matched_iff check_81eb94a0b204_60 e
example : tests check_81eb94a0b204_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第五十条（节选）　违反本条例规定，生产、加工枸杞及其制品使用不符合质量安全标准的枸杞做原料的，由县级以上人民政府市场监督管理部门责令停止生产、加工，
明示承办与办理环节
-/
def check_acb9fa39af93_50 : Rule :=
  ⟨"违反本条例规定，生产、加工枸杞及其制品使用不符合质量安全标准的枸杞做原料的，", false, .department, "县级以上人民政府市场监督管理部门", .order, "责令停止生产、加工"⟩
theorem rule_acb9fa39af93_50 (e : Evidence) :
    review check_acb9fa39af93_50 e = .matched ↔ confirmed check_acb9fa39af93_50 e :=
  matched_iff check_acb9fa39af93_50 e
example : tests check_acb9fa39af93_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十九条（节选）　公开出版自治区行政区域地图上的界线，依据国务院公布的界线数据，由自治区人民政府自然资源主管部门审核；
明示承办与办理环节
-/
def check_2ddb56b6a1aa_29 : Rule :=
  ⟨"公开出版自治区行政区域地图上的界线，依据国务院公布的界线数据，", false, .department, "自治区人民政府自然资源主管部门", .approval, "审核"⟩
theorem rule_2ddb56b6a1aa_29 (e : Evidence) :
    review check_2ddb56b6a1aa_29 e = .matched ↔ confirmed check_2ddb56b6a1aa_29 e :=
  matched_iff check_2ddb56b6a1aa_29 e
example : tests check_2ddb56b6a1aa_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十九条（节选）　本条例规定的降低资质等级、吊销测绘资质证书、暂扣测绘资质证书的行政处罚，由颁发资质证书的部门决定；
明示承办与办理环节
-/
def check_2ddb56b6a1aa_39 : Rule :=
  ⟨"本条例规定的降低资质等级、吊销测绘资质证书、暂扣测绘资质证书的行政处罚，", false, .department, "颁发资质证书的部门", .decision, "决定"⟩
theorem rule_2ddb56b6a1aa_39 (e : Evidence) :
    review check_2ddb56b6a1aa_39 e = .matched ↔ confirmed check_2ddb56b6a1aa_39 e :=
  matched_iff check_2ddb56b6a1aa_39 e
example : tests check_2ddb56b6a1aa_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十八条（节选）　企业和其他组织开展生态环境教育所需经费，由本单位承担。
明示承办与办理环节
-/
def check_7edd445f21b1_28 : Rule :=
  ⟨"企业和其他组织开展生态环境教育所需经费，", false, .unit, "本单位", .operation, "承担"⟩
theorem rule_7edd445f21b1_28 (e : Evidence) :
    review check_7edd445f21b1_28 e = .matched ↔ confirmed check_7edd445f21b1_28 e :=
  matched_iff check_7edd445f21b1_28 e
example : tests check_7edd445f21b1_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十五条（节选）　行政复议机关在办理行政复议案件过程中，发现公职人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，应当依照有关规定移送监察机关，由监察机关依法调查处置。
明示承办与办理环节
-/
def check_df8f935d28cb_65 : Rule :=
  ⟨"行政复议机关在办理行政复议案件过程中，发现公职人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，应当依照有关规定移送监察机关，", false, .body, "监察机关", .supervision, "依法调查处置"⟩
theorem rule_df8f935d28cb_65 (e : Evidence) :
    review check_df8f935d28cb_65 e = .matched ↔ confirmed check_df8f935d28cb_65 e :=
  matched_iff check_df8f935d28cb_65 e
example : tests check_df8f935d28cb_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十九条（节选）　违反本条例规定，食品小作坊、小餐饮生产经营者安排未取得有效健康证明的从业人员，由县级以上人民政府食品安全监督管理部门责令限期改正，
明示承办与办理环节
-/
def check_a1ca83c44c25_39 : Rule :=
  ⟨"违反本条例规定，食品小作坊、小餐饮生产经营者安排未取得有效健康证明的从业人员，", false, .department, "县级以上人民政府食品安全监督管理部门", .order, "责令限期改正"⟩
theorem rule_a1ca83c44c25_39 (e : Evidence) :
    review check_a1ca83c44c25_39 e = .matched ↔ confirmed check_a1ca83c44c25_39 e :=
  matched_iff check_a1ca83c44c25_39 e
example : tests check_a1ca83c44c25_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第四十一条（节选）　食品小作坊、小经营店和食品小摊点在一年内累计三次因违反本条例规定受到责令停产停业、吊销登记证或者收回备案卡以外处罚的，由县级以上人民政府食品安全监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_a1ca83c44c25_41 : Rule :=
  ⟨"食品小作坊、小经营店和食品小摊点在一年内累计三次因违反本条例规定受到责令停产停业、吊销登记证或者收回备案卡以外处罚的，", false, .department, "县级以上人民政府食品安全监督管理部门", .order, "责令停产停业"⟩
theorem rule_a1ca83c44c25_41 (e : Evidence) :
    review check_a1ca83c44c25_41 e = .matched ↔ confirmed check_a1ca83c44c25_41 e :=
  matched_iff check_a1ca83c44c25_41 e
example : tests check_a1ca83c44c25_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
