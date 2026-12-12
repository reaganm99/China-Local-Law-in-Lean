import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第二十一条（节选）　违反本条例第十一条规定，擅自新建、改建、扩建建筑物、构筑物及其附属设施的，由城市管理行政执法部门责令停止建设、限期拆除，
明示承办与办理环节
-/
def check_d878293bde03_21 : Rule :=
  ⟨"违反本条例第十一条规定，擅自新建、改建、扩建建筑物、构筑物及其附属设施的，", false, .department, "城市管理行政执法部门", .order, "责令停止建设、限期拆除"⟩
theorem rule_d878293bde03_21 (e : Evidence) :
    review check_d878293bde03_21 e = .matched ↔ confirmed check_d878293bde03_21 e :=
  matched_iff check_d878293bde03_21 e
example : tests check_d878293bde03_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第二十二条（节选）　违反本条例第十九条第一款规定，将非经营性用房改作经营用途的，由城市管理行政执法部门责令限期改正、没收违法所得，
明示承办与办理环节
-/
def check_d878293bde03_22 : Rule :=
  ⟨"违反本条例第十九条第一款规定，将非经营性用房改作经营用途的，", false, .department, "城市管理行政执法部门", .order, "责令限期改正、没收违法所得"⟩
theorem rule_d878293bde03_22 (e : Evidence) :
    review check_d878293bde03_22 e = .matched ↔ confirmed check_d878293bde03_22 e :=
  matched_iff check_d878293bde03_22 e
example : tests check_d878293bde03_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第二条（节选）　主城区的具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_df4e2491fc71_2 : Rule :=
  ⟨"主城区的具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_df4e2491fc71_2 (e : Evidence) :
    review check_df4e2491fc71_2 e = .matched ↔ confirmed check_df4e2491fc71_2 e :=
  matched_iff check_df4e2491fc71_2 e
example : tests check_df4e2491fc71_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十四条（节选）　报请省人民代表大会常务委员会批准地方性法规，如有特殊原因需要撤回的，由市人民代表大会法制委员会提出意见，
明示承办与办理环节
-/
def check_30daabc5cd8f_54 : Rule :=
  ⟨"报请省人民代表大会常务委员会批准地方性法规，如有特殊原因需要撤回的，", false, .committee, "市人民代表大会法制委员会", .drafting, "提出意见"⟩
theorem rule_30daabc5cd8f_54 (e : Evidence) :
    review check_30daabc5cd8f_54 e = .matched ↔ confirmed check_30daabc5cd8f_54 e :=
  matched_iff check_30daabc5cd8f_54 e
example : tests check_30daabc5cd8f_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十九条（节选）　对退养后畜禽、水产养殖污染主体不明确或者主体消失的现有区域污染、历史遗留污染，由县级人民政府组织开展生态修复工作。
明示承办与办理环节
-/
def check_5e7772b01814_19 : Rule :=
  ⟨"对退养后畜禽、水产养殖污染主体不明确或者主体消失的现有区域污染、历史遗留污染，", false, .government, "县级人民政府", .operation, "组织开展生态修复工作"⟩
theorem rule_5e7772b01814_19 (e : Evidence) :
    review check_5e7772b01814_19 e = .matched ↔ confirmed check_5e7772b01814_19 e :=
  matched_iff check_5e7772b01814_19 e
example : tests check_5e7772b01814_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
