import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十一条（节选）　暂不付表决的地方性法规案，经过修改或者协调，法规草案中的重大问题或者其他问题得到解决的，由主任会议决定提请常务委员会会议继续审议。
明示承办与办理环节
-/
def check_a86a5b2b49ea_41 : Rule :=
  ⟨"暂不付表决的地方性法规案，经过修改或者协调，法规草案中的重大问题或者其他问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请常务委员会会议继续审议"⟩
theorem rule_a86a5b2b49ea_41 (e : Evidence) :
    review check_a86a5b2b49ea_41 e = .matched ↔ confirmed check_a86a5b2b49ea_41 e :=
  matched_iff check_a86a5b2b49ea_41 e
example : tests check_a86a5b2b49ea_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十条（节选）　报请省人民代表大会常务委员会批准地方性法规的议案，如有特殊原因需要撤回的，由主任会议决定，
明示承办与办理环节
-/
def check_a86a5b2b49ea_60 : Rule :=
  ⟨"报请省人民代表大会常务委员会批准地方性法规的议案，如有特殊原因需要撤回的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_a86a5b2b49ea_60 (e : Evidence) :
    review check_a86a5b2b49ea_60 e = .matched ↔ confirmed check_a86a5b2b49ea_60 e :=
  matched_iff check_a86a5b2b49ea_60 e
example : tests check_a86a5b2b49ea_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二十五条（节选）　本市各级人民政府及其有关部门、单位和经济区管理机构或者其工作人员未按照本规定履行职责或者侵犯企业合法权益的，由有权机关责令改正，
明示承办与办理环节
-/
def check_d43d648e1cc1_25 : Rule :=
  ⟨"本市各级人民政府及其有关部门、单位和经济区管理机构或者其工作人员未按照本规定履行职责或者侵犯企业合法权益的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_d43d648e1cc1_25 (e : Evidence) :
    review check_d43d648e1cc1_25 e = .matched ↔ confirmed check_d43d648e1cc1_25 e :=
  matched_iff check_d43d648e1cc1_25 e
example : tests check_d43d648e1cc1_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第十二条（节选）　县级文物保护单位石窟的环境协调区，经县级人民政府文物行政主管部门会同自然资源和规划行政主管部门报请同级人民政府批准后，由文物行政主管部门划定并公布。
明示承办与办理环节
-/
def check_8a715ae5fc2c_12 : Rule :=
  ⟨"县级文物保护单位石窟的环境协调区，经县级人民政府文物行政主管部门会同自然资源和规划行政主管部门报请同级人民政府批准后，", false, .department, "文物行政主管部门", .decision, "划定并公布"⟩
theorem rule_8a715ae5fc2c_12 (e : Evidence) :
    review check_8a715ae5fc2c_12 e = .matched ↔ confirmed check_8a715ae5fc2c_12 e :=
  matched_iff check_8a715ae5fc2c_12 e
example : tests check_8a715ae5fc2c_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第三十九条（节选）　文物行政主管部门以及其他行政部门，不履行石窟保护和管理职责的，由同级人民政府责令改正。
明示承办与办理环节
-/
def check_8a715ae5fc2c_39 : Rule :=
  ⟨"文物行政主管部门以及其他行政部门，不履行石窟保护和管理职责的，", false, .government, "同级人民政府", .order, "责令改正"⟩
theorem rule_8a715ae5fc2c_39 (e : Evidence) :
    review check_8a715ae5fc2c_39 e = .matched ↔ confirmed check_8a715ae5fc2c_39 e :=
  matched_iff check_8a715ae5fc2c_39 e
example : tests check_8a715ae5fc2c_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
