import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十三条（节选）　热费价格和收费办法由市人民政府制定，
明示承办与办理环节
-/
def check_196f303b1151_33 : Rule :=
  ⟨"热费价格和收费办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_196f303b1151_33 (e : Evidence) :
    review check_196f303b1151_33 e = .matched ↔ confirmed check_196f303b1151_33 e :=
  matched_iff check_196f303b1151_33 e
example : tests check_196f303b1151_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第五十条（节选）　违反本条例第三十四条规定，不按规定缴纳热费的，由县（区）供热用热行政主管部门责令限期缴纳；
明示承办与办理环节
-/
def check_196f303b1151_50 : Rule :=
  ⟨"违反本条例第三十四条规定，不按规定缴纳热费的，", false, .department, "县（区）供热用热行政主管部门", .order, "责令限期缴纳"⟩
theorem rule_196f303b1151_50 (e : Evidence) :
    review check_196f303b1151_50 e = .matched ↔ confirmed check_196f303b1151_50 e :=
  matched_iff check_196f303b1151_50 e
example : tests check_196f303b1151_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《兰州市保护城市重点公共绿地的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
原文节选
第六条（节选）　特别重要或规模很大的，由市人民政府提请市人大常委会审议决定。
明示承办与办理环节
-/
def check_e67948b6bf9f_6 : Rule :=
  ⟨"特别重要或规模很大的，", false, .government, "市人民政府", .submission, "提请市人大常委会审议决定"⟩
theorem rule_e67948b6bf9f_6 (e : Evidence) :
    review check_e67948b6bf9f_6 e = .matched ↔ confirmed check_e67948b6bf9f_6 e :=
  matched_iff check_e67948b6bf9f_6 e
example : tests check_e67948b6bf9f_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第三条（节选）　国家和省、市在本市行政区域内的重点工程建设项目，由市人民政府统一向社会公布，
明示承办与办理环节
-/
def check_c5bd880177c3_3 : Rule :=
  ⟨"国家和省、市在本市行政区域内的重点工程建设项目，", false, .government, "市人民政府", .publication, "统一向社会公布"⟩
theorem rule_c5bd880177c3_3 (e : Evidence) :
    review check_c5bd880177c3_3 e = .matched ↔ confirmed check_c5bd880177c3_3 e :=
  matched_iff check_c5bd880177c3_3 e
example : tests check_c5bd880177c3_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十六条（节选）　负有组织植树义务的单位不组织适龄公民履行植树义务的，由县（区）绿化委员会责令其完成义务植树任务。
明示承办与办理环节
-/
def check_dfee331216e8_16 : Rule :=
  ⟨"负有组织植树义务的单位不组织适龄公民履行植树义务的，", false, .committee, "县（区）绿化委员会", .order, "责令其完成义务植树任务"⟩
theorem rule_dfee331216e8_16 (e : Evidence) :
    review check_dfee331216e8_16 e = .matched ↔ confirmed check_dfee331216e8_16 e :=
  matched_iff check_dfee331216e8_16 e
example : tests check_dfee331216e8_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十七条（节选）　对无故未完成义务植树任务的单位，由所在县（区）绿化委员会责令其限期完成；
明示承办与办理环节
-/
def check_dfee331216e8_17 : Rule :=
  ⟨"对无故未完成义务植树任务的单位，", false, .committee, "所在县（区）绿化委员会", .order, "责令其限期完成"⟩
theorem rule_dfee331216e8_17 (e : Evidence) :
    review check_dfee331216e8_17 e = .matched ↔ confirmed check_dfee331216e8_17 e :=
  matched_iff check_dfee331216e8_17 e
example : tests check_dfee331216e8_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十条（节选）　违反本条例规定，在南北两山绿化建设范围的非公墓区设置坟地、坟墓的，由所在县（区）人民政府发布公告，
明示承办与办理环节
-/
def check_c7b9dc5af577_40 : Rule :=
  ⟨"违反本条例规定，在南北两山绿化建设范围的非公墓区设置坟地、坟墓的，", false, .government, "所在县（区）人民政府", .publication, "发布公告"⟩
theorem rule_c7b9dc5af577_40 (e : Evidence) :
    review check_c7b9dc5af577_40 e = .matched ↔ confirmed check_c7b9dc5af577_40 e :=
  matched_iff check_c7b9dc5af577_40 e
example : tests check_c7b9dc5af577_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六十九条（节选）　城镇临时建设工程未取得临时建设工程规划许可证或者未按照临时建设工程规划许可证许可内容进行建设或者逾期未拆除的，由城乡规划主管部门责令限期拆除，
明示承办与办理环节
-/
def check_63e4f5ba690c_69 : Rule :=
  ⟨"城镇临时建设工程未取得临时建设工程规划许可证或者未按照临时建设工程规划许可证许可内容进行建设或者逾期未拆除的，", false, .department, "城乡规划主管部门", .order, "责令限期拆除"⟩
theorem rule_63e4f5ba690c_69 (e : Evidence) :
    review check_63e4f5ba690c_69 e = .matched ↔ confirmed check_63e4f5ba690c_69 e :=
  matched_iff check_63e4f5ba690c_69 e
example : tests check_63e4f5ba690c_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
