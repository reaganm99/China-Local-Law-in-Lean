import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第十三条（节选）　其他镇的各专项规划，由镇人民政府组织编制，
明示承办与办理环节
-/
def check_9bed9089730c_13 : Rule :=
  ⟨"其他镇的各专项规划，", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_9bed9089730c_13 (e : Evidence) :
    review check_9bed9089730c_13 e = .matched ↔ confirmed check_9bed9089730c_13 e :=
  matched_iff check_9bed9089730c_13 e
example : tests check_9bed9089730c_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十九条（节选）　根据实际气温状况，提前或者延长供热时间，由市人民政府决定，
明示承办与办理环节
-/
def check_f0c5a083d1f8_19 : Rule :=
  ⟨"根据实际气温状况，提前或者延长供热时间，", false, .government, "市人民政府", .decision, "决定"⟩
theorem rule_f0c5a083d1f8_19 (e : Evidence) :
    review check_f0c5a083d1f8_19 e = .matched ↔ confirmed check_f0c5a083d1f8_19 e :=
  matched_iff check_f0c5a083d1f8_19 e
example : tests check_f0c5a083d1f8_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十九条（节选）　不缴纳污水处理费的，由城市排水主管部门责令限期缴纳；
明示承办与办理环节
-/
def check_b6fa0ff1c522_29 : Rule :=
  ⟨"不缴纳污水处理费的，", false, .department, "城市排水主管部门", .order, "责令限期缴纳"⟩
theorem rule_b6fa0ff1c522_29 (e : Evidence) :
    review check_b6fa0ff1c522_29 e = .matched ↔ confirmed check_b6fa0ff1c522_29 e :=
  matched_iff check_b6fa0ff1c522_29 e
example : tests check_b6fa0ff1c522_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第八条（节选）　城市绿地系统规划应当纳入城市总体规划，由城市人民政府组织城市规划行政主管部门和城市绿化行政主管部门共同编制，
明示承办与办理环节
-/
def check_1639ddf492bc_8 : Rule :=
  ⟨"城市绿地系统规划应当纳入城市总体规划，", false, .government, "城市人民政府", .operation, "组织城市规划行政主管部门和城市绿化行政主管部门共同编制"⟩
theorem rule_1639ddf492bc_8 (e : Evidence) :
    review check_1639ddf492bc_8 e = .matched ↔ confirmed check_1639ddf492bc_8 e :=
  matched_iff check_1639ddf492bc_8 e
example : tests check_1639ddf492bc_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第四条（节选）　各级人民政府对基本农田保护管理工作实行统一领导，并纳入国民经济和社会发展计划，作为政府领导任期目标责任制的重要内容，由上一级人民政府监督实施。
明示承办与办理环节
-/
def check_057d1334abd3_4 : Rule :=
  ⟨"各级人民政府对基本农田保护管理工作实行统一领导，并纳入国民经济和社会发展计划，作为政府领导任期目标责任制的重要内容，", false, .government, "上一级人民政府", .supervision, "监督实施"⟩
theorem rule_057d1334abd3_4 (e : Evidence) :
    review check_057d1334abd3_4 e = .matched ↔ confirmed check_057d1334abd3_4 e :=
  matched_iff check_057d1334abd3_4 e
example : tests check_057d1334abd3_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第五条（节选）　市、县城区内的文物修缮费用，根据项目情况，每年从城市维护费中列出一定数额的资金，由同级文物行政管理部门统一管理使用。
明示承办与办理环节
-/
def check_57bc783eebab_5 : Rule :=
  ⟨"市、县城区内的文物修缮费用，根据项目情况，每年从城市维护费中列出一定数额的资金，", false, .department, "同级文物行政管理部门", .operation, "统一管理使用"⟩
theorem rule_57bc783eebab_5 (e : Evidence) :
    review check_57bc783eebab_5 e = .matched ↔ confirmed check_57bc783eebab_5 e :=
  matched_iff check_57bc783eebab_5 e
example : tests check_57bc783eebab_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第四十一条（节选）　在水网饮用水水源保护区内设置排污口的，由县级以上地方人民政府责令限期拆除、恢复原状；
明示承办与办理环节
-/
def check_f6018a5a9fe2_41 : Rule :=
  ⟨"在水网饮用水水源保护区内设置排污口的，", false, .government, "县级以上地方人民政府", .order, "责令限期拆除、恢复原状"⟩
theorem rule_f6018a5a9fe2_41 (e : Evidence) :
    review check_f6018a5a9fe2_41 e = .matched ↔ confirmed check_f6018a5a9fe2_41 e :=
  matched_iff check_f6018a5a9fe2_41 e
example : tests check_f6018a5a9fe2_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第十七条（节选）　上级水行政主管部门或者流域管理机构分配的水量由市人民政府水行政主管部门负责分配。
明示承办与办理环节
-/
def check_f0d16e0372f3_17 : Rule :=
  ⟨"上级水行政主管部门或者流域管理机构分配的水量", false, .department, "市人民政府水行政主管部门", .operation, "负责分配"⟩
theorem rule_f0d16e0372f3_17 (e : Evidence) :
    review check_f0d16e0372f3_17 e = .matched ↔ confirmed check_f0d16e0372f3_17 e :=
  matched_iff check_f0d16e0372f3_17 e
example : tests check_f0d16e0372f3_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第三条（节选）　具体职责由同级防汛指挥机构统一制定。
明示承办与办理环节
-/
def check_2870ed6439a8_3 : Rule :=
  ⟨"具体职责", false, .agency, "同级防汛指挥机构", .drafting, "统一制定"⟩
theorem rule_2870ed6439a8_3 (e : Evidence) :
    review check_2870ed6439a8_3 e = .matched ↔ confirmed check_2870ed6439a8_3 e :=
  matched_iff check_2870ed6439a8_3 e
example : tests check_2870ed6439a8_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
