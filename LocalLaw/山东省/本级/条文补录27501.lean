import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十七条（节选）　由省人民政府司法行政部门制定
原句承办机关与指定办理环节
-/
def check_ff516fa19743_47 : Rule :=
  ⟨"", false, .department, "省人民政府司法行政部门", .drafting, "制定"⟩
theorem rule_ff516fa19743_47 (e : Evidence) :
    review check_ff516fa19743_47 e = .matched ↔ confirmed check_ff516fa19743_47 e :=
  matched_iff check_ff516fa19743_47 e
example : tests check_ff516fa19743_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四十条（节选）　由所在地街道办事处或者乡镇人民政府组织收集处理
原句承办机关与指定办理环节
-/
def check_25adf47f94ad_40 : Rule :=
  ⟨"", false, .government, "所在地街道办事处或者乡镇人民政府", .operation, "组织收集处理"⟩
theorem rule_25adf47f94ad_40 (e : Evidence) :
    review check_25adf47f94ad_40 e = .matched ↔ confirmed check_25adf47f94ad_40 e :=
  matched_iff check_25adf47f94ad_40 e
example : tests check_25adf47f94ad_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第六十五条（节选）　由本级人民代表大会常务委员会予以公告
原句承办机关与指定办理环节
-/
def check_23bea56af515_65 : Rule :=
  ⟨"", false, .standing, "本级人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_23bea56af515_65 (e : Evidence) :
    review check_23bea56af515_65 e = .matched ↔ confirmed check_23bea56af515_65 e :=
  matched_iff check_23bea56af515_65 e
example : tests check_23bea56af515_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十条（节选）　必须由技术监督行政部门指定所属或者授权的计量检定机构定期鉴定
原句承办机关与指定办理环节
-/
def check_79f283f17670_20 : Rule :=
  ⟨"必须", false, .department, "技术监督行政部门", .decision, "指定所属或者授权的计量检定机构定期鉴定"⟩
theorem rule_79f283f17670_20 (e : Evidence) :
    review check_79f283f17670_20 e = .matched ↔ confirmed check_79f283f17670_20 e :=
  matched_iff check_79f283f17670_20 e
example : tests check_79f283f17670_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十六条（节选）　由县级以上人民政府人力资源社会保障部门责令改正
原句承办机关与指定办理环节
-/
def check_6d6846166020_26 : Rule :=
  ⟨"", false, .department, "县级以上人民政府人力资源社会保障部门", .order, "责令改正"⟩
theorem rule_6d6846166020_26 (e : Evidence) :
    review check_6d6846166020_26 e = .matched ↔ confirmed check_6d6846166020_26 e :=
  matched_iff check_6d6846166020_26 e
example : tests check_6d6846166020_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十三条（节选）　由有关部门依法作出行政处理
原句承办机关与指定办理环节
-/
def check_e5fa8420741b_33 : Rule :=
  ⟨"", false, .department, "有关部门", .decision, "依法作出行政处理"⟩
theorem rule_e5fa8420741b_33 (e : Evidence) :
    review check_e5fa8420741b_33 e = .matched ↔ confirmed check_e5fa8420741b_33 e :=
  matched_iff check_e5fa8420741b_33 e
example : tests check_e5fa8420741b_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十八条（节选）　由建设单位负责投资建设
原句承办机关与指定办理环节
-/
def check_643007594580_18 : Rule :=
  ⟨"", false, .unit, "建设单位", .operation, "负责投资建设"⟩
theorem rule_643007594580_18 (e : Evidence) :
    review check_643007594580_18 e = .matched ↔ confirmed check_643007594580_18 e :=
  matched_iff check_643007594580_18 e
example : tests check_643007594580_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
