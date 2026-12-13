import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十五条（节选）　社会保险经办机构工作人员违反规定向失业人员或者非失业人员开具领取失业保险金或者享受其他失业保险待遇单证，致使失业保险基金损失的，由劳动保障行政部门责令追回；
明示承办与办理环节
-/
def check_fe251720b6fc_45 : Rule :=
  ⟨"社会保险经办机构工作人员违反规定向失业人员或者非失业人员开具领取失业保险金或者享受其他失业保险待遇单证，致使失业保险基金损失的，", false, .department, "劳动保障行政部门", .order, "责令追回"⟩
theorem rule_fe251720b6fc_45 (e : Evidence) :
    review check_fe251720b6fc_45 e = .matched ↔ confirmed check_fe251720b6fc_45 e :=
  matched_iff check_fe251720b6fc_45 e
example : tests check_fe251720b6fc_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第七条（节选）　具体规划，由县级以上（含县级）各级人民政府制定，
明示承办与办理环节
-/
def check_32b7abce4e02_7 : Rule :=
  ⟨"具体规划，", false, .government, "县级以上（含县级）各级人民政府", .drafting, "制定"⟩
theorem rule_32b7abce4e02_7 (e : Evidence) :
    review check_32b7abce4e02_7 e = .matched ↔ confirmed check_32b7abce4e02_7 e :=
  matched_iff check_32b7abce4e02_7 e
example : tests check_32b7abce4e02_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第六十条（节选）　本条例第五十四条规定的行政处罚，由省人民政府地质矿产主管部门决定；
明示承办与办理环节
-/
def check_0ec45ceee83f_60 : Rule :=
  ⟨"本条例第五十四条规定的行政处罚，", false, .department, "省人民政府地质矿产主管部门", .decision, "决定"⟩
theorem rule_0ec45ceee83f_60 (e : Evidence) :
    review check_0ec45ceee83f_60 e = .matched ↔ confirmed check_0ec45ceee83f_60 e :=
  matched_iff check_0ec45ceee83f_60 e
example : tests check_0ec45ceee83f_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十六条（节选）　用人单位违反本条例第十条规定，扣发、降低协商代表的工资或者福利的，由人力资源和社会保障行政部门责令用人单位支付其工资、福利，
明示承办与办理环节
-/
def check_13379cd1c1cf_46 : Rule :=
  ⟨"用人单位违反本条例第十条规定，扣发、降低协商代表的工资或者福利的，", false, .department, "人力资源和社会保障行政部门", .order, "责令用人单位支付其工资、福利"⟩
theorem rule_13379cd1c1cf_46 (e : Evidence) :
    review check_13379cd1c1cf_46 e = .matched ↔ confirmed check_13379cd1c1cf_46 e :=
  matched_iff check_13379cd1c1cf_46 e
example : tests check_13379cd1c1cf_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
