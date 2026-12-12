import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十条（节选）　听取市人民代表大会专门委员会或者常务委员会法制工作委员会提出的关于撤销县（市、区）人民政府不适当的规范性文件的议案、建议，由主任会议决定以书面形式建议县（市、区）人民代表大会常务委员会予以撤销。
明示承办与办理环节
-/
def check_9b4706e3e2e7_20 : Rule :=
  ⟨"听取市人民代表大会专门委员会或者常务委员会法制工作委员会提出的关于撤销县（市、区）人民政府不适当的规范性文件的议案、建议，", false, .meeting, "主任会议", .decision, "决定以书面形式建议县（市、区）人民代表大会常务委员会予以撤销"⟩
theorem rule_9b4706e3e2e7_20 (e : Evidence) :
    review check_9b4706e3e2e7_20 e = .matched ↔ confirmed check_9b4706e3e2e7_20 e :=
  matched_iff check_9b4706e3e2e7_20 e
example : tests check_9b4706e3e2e7_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第六条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_cad2e06e1f75_6 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_cad2e06e1f75_6 (e : Evidence) :
    review check_cad2e06e1f75_6 e = .matched ↔ confirmed check_cad2e06e1f75_6 e :=
  matched_iff check_cad2e06e1f75_6 e
example : tests check_cad2e06e1f75_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十二条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_cad2e06e1f75_12 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_cad2e06e1f75_12 (e : Evidence) :
    review check_cad2e06e1f75_12 e = .matched ↔ confirmed check_cad2e06e1f75_12 e :=
  matched_iff check_cad2e06e1f75_12 e
example : tests check_cad2e06e1f75_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十九条（节选）　选举或者表决结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_cad2e06e1f75_39 : Rule :=
  ⟨"选举或者表决结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_cad2e06e1f75_39 (e : Evidence) :
    review check_cad2e06e1f75_39 e = .matched ↔ confirmed check_cad2e06e1f75_39 e :=
  matched_iff check_cad2e06e1f75_39 e
example : tests check_cad2e06e1f75_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十八条（节选）　市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_cad2e06e1f75_48 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会组成人员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_cad2e06e1f75_48 (e : Evidence) :
    review check_cad2e06e1f75_48 e = .matched ↔ confirmed check_cad2e06e1f75_48 e :=
  matched_iff check_cad2e06e1f75_48 e
example : tests check_cad2e06e1f75_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三十三条（节选）　违反本条例第十七条第三项规定，在公共通道、楼道、楼顶、绿地、地下室等公共区域饲养犬只的，由城市管理行政执法部门责令限期改正，
明示承办与办理环节
-/
def check_d1a1f976935f_33 : Rule :=
  ⟨"违反本条例第十七条第三项规定，在公共通道、楼道、楼顶、绿地、地下室等公共区域饲养犬只的，", false, .department, "城市管理行政执法部门", .order, "责令限期改正"⟩
theorem rule_d1a1f976935f_33 (e : Evidence) :
    review check_d1a1f976935f_33 e = .matched ↔ confirmed check_d1a1f976935f_33 e :=
  matched_iff check_d1a1f976935f_33 e
example : tests check_d1a1f976935f_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第二十八条（节选）　复核评估费用由原评估机构承担。
明示承办与办理环节
-/
def check_bd5c2bb2fe08_28 : Rule :=
  ⟨"复核评估费用", false, .agency, "原评估机构", .operation, "承担"⟩
theorem rule_bd5c2bb2fe08_28 (e : Evidence) :
    review check_bd5c2bb2fe08_28 e = .matched ↔ confirmed check_bd5c2bb2fe08_28 e :=
  matched_iff check_bd5c2bb2fe08_28 e
example : tests check_bd5c2bb2fe08_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
