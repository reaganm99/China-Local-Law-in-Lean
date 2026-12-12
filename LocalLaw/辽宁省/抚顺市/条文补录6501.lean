import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第五条（节选）　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_b5313527971d_5 : Rule :=
  ⟨"规定本行政区域特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_b5313527971d_5 (e : Evidence) :
    review check_b5313527971d_5 e = .matched ↔ confirmed check_b5313527971d_5 e :=
  matched_iff check_b5313527971d_5 e
example : tests check_b5313527971d_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十一条（节选）　地方性法规经批准后，由常务委员会发布公告予以公布，
明示承办与办理环节
-/
def check_b5313527971d_41 : Rule :=
  ⟨"地方性法规经批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_b5313527971d_41 (e : Evidence) :
    review check_b5313527971d_41 e = .matched ↔ confirmed check_b5313527971d_41 e :=
  matched_iff check_b5313527971d_41 e
example : tests check_b5313527971d_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五十五条（节选）　违反本条例第三十七条规定，在镇、乡、村庄规划区内未依法取得乡村建设规划许可证或者未按乡村建设规划许可证的规定进行建设的，由建设工程所在地乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_65f26fa73389_55 : Rule :=
  ⟨"违反本条例第三十七条规定，在镇、乡、村庄规划区内未依法取得乡村建设规划许可证或者未按乡村建设规划许可证的规定进行建设的，", false, .government, "建设工程所在地乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_65f26fa73389_55 (e : Evidence) :
    review check_65f26fa73389_55 e = .matched ↔ confirmed check_65f26fa73389_55 e :=
  matched_iff check_65f26fa73389_55 e
example : tests check_65f26fa73389_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第二十二条（节选）　绿地补偿费和树木砍伐补偿费应当用于绿化建设，由市城市绿化行政主管部门监督使用，
明示承办与办理环节
-/
def check_f6ee7d367eff_22 : Rule :=
  ⟨"绿地补偿费和树木砍伐补偿费应当用于绿化建设，", false, .department, "市城市绿化行政主管部门", .supervision, "监督使用"⟩
theorem rule_f6ee7d367eff_22 (e : Evidence) :
    review check_f6ee7d367eff_22 e = .matched ↔ confirmed check_f6ee7d367eff_22 e :=
  matched_iff check_f6ee7d367eff_22 e
example : tests check_f6ee7d367eff_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十八条（节选）　违反本条例第二十条、第二十一条规定，由道路运输管理机构责令改正，
明示承办与办理环节
-/
def check_b84f5c8a54a7_38 : Rule :=
  ⟨"违反本条例第二十条、第二十一条规定，", false, .agency, "道路运输管理机构", .order, "责令改正"⟩
theorem rule_b84f5c8a54a7_38 (e : Evidence) :
    review check_b84f5c8a54a7_38 e = .matched ↔ confirmed check_b84f5c8a54a7_38 e :=
  matched_iff check_b84f5c8a54a7_38 e
example : tests check_b84f5c8a54a7_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第四十条（节选）　违反本条例规定，客运出租汽车经营企业所属车辆在1个月内受到处罚人次累计达到车辆总数3%的，由道路运输管理机构责令改正，
明示承办与办理环节
-/
def check_b84f5c8a54a7_40 : Rule :=
  ⟨"违反本条例规定，客运出租汽车经营企业所属车辆在1个月内受到处罚人次累计达到车辆总数3%的，", false, .agency, "道路运输管理机构", .order, "责令改正"⟩
theorem rule_b84f5c8a54a7_40 (e : Evidence) :
    review check_b84f5c8a54a7_40 e = .matched ↔ confirmed check_b84f5c8a54a7_40 e :=
  matched_iff check_b84f5c8a54a7_40 e
example : tests check_b84f5c8a54a7_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第十一条（节选）　林地和林地上的森林、林木的所有权、使用权，由县级以上不动产登记机构统一登记造册，
明示承办与办理环节
-/
def check_6de4a3562e15_11 : Rule :=
  ⟨"林地和林地上的森林、林木的所有权、使用权，", false, .agency, "县级以上不动产登记机构", .operation, "统一登记造册"⟩
theorem rule_6de4a3562e15_11 (e : Evidence) :
    review check_6de4a3562e15_11 e = .matched ↔ confirmed check_6de4a3562e15_11 e :=
  matched_iff check_6de4a3562e15_11 e
example : tests check_6de4a3562e15_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第三十四条（节选）　对殡仪服务人员刁难丧户，向丧户索取钱物，由管理部门负责令其如数退还丧户，
明示承办与办理环节
-/
def check_7540a8dd8169_34 : Rule :=
  ⟨"对殡仪服务人员刁难丧户，向丧户索取钱物，", false, .department, "管理部门", .operation, "负责令其如数退还丧户"⟩
theorem rule_7540a8dd8169_34 (e : Evidence) :
    review check_7540a8dd8169_34 e = .matched ↔ confirmed check_7540a8dd8169_34 e :=
  matched_iff check_7540a8dd8169_34 e
example : tests check_7540a8dd8169_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第三十八条（节选）　本条例应用中的具体问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_7540a8dd8169_38 : Rule :=
  ⟨"本条例应用中的具体问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_7540a8dd8169_38 (e : Evidence) :
    review check_7540a8dd8169_38 e = .matched ↔ confirmed check_7540a8dd8169_38 e :=
  matched_iff check_7540a8dd8169_38 e
example : tests check_7540a8dd8169_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第九条（节选）　对挤占河道，壅水、阻水，影响行洪和危及堤防安全的地上、地下各类建筑物、构筑物及设施，由县以上水行政主管部门提出方案，
明示承办与办理环节
-/
def check_7bc2d5dfc859_9 : Rule :=
  ⟨"对挤占河道，壅水、阻水，影响行洪和危及堤防安全的地上、地下各类建筑物、构筑物及设施，", false, .department, "县以上水行政主管部门", .drafting, "提出方案"⟩
theorem rule_7bc2d5dfc859_9 (e : Evidence) :
    review check_7bc2d5dfc859_9 e = .matched ↔ confirmed check_7bc2d5dfc859_9 e :=
  matched_iff check_7bc2d5dfc859_9 e
example : tests check_7bc2d5dfc859_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六十九条（节选）　违反本条例第四十七条规定，擅自向业主收取或者变相收取各种名目抵押金的，由县（区）物业管理主管部门责令限期退还已收取的抵押金。
明示承办与办理环节
-/
def check_59f22f234ef8_69 : Rule :=
  ⟨"违反本条例第四十七条规定，擅自向业主收取或者变相收取各种名目抵押金的，", false, .department, "县（区）物业管理主管部门", .order, "责令限期退还已收取的抵押金"⟩
theorem rule_59f22f234ef8_69 (e : Evidence) :
    review check_59f22f234ef8_69 e = .matched ↔ confirmed check_59f22f234ef8_69 e :=
  matched_iff check_59f22f234ef8_69 e
example : tests check_59f22f234ef8_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十五条（节选）　属农村居民的，由乡（镇）人民政府组织集中供养，
明示承办与办理环节
-/
def check_1d737ae02982_15 : Rule :=
  ⟨"属农村居民的，", false, .government, "乡（镇）人民政府", .operation, "组织集中供养"⟩
theorem rule_1d737ae02982_15 (e : Evidence) :
    review check_1d737ae02982_15 e = .matched ↔ confirmed check_1d737ae02982_15 e :=
  matched_iff check_1d737ae02982_15 e
example : tests check_1d737ae02982_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第三十一条（节选）　擅自改变老年人生活、活动配套设施用途的单位和个人，由当地人民政府责令其限期恢复，
明示承办与办理环节
-/
def check_1d737ae02982_31 : Rule :=
  ⟨"擅自改变老年人生活、活动配套设施用途的单位和个人，", false, .government, "当地人民政府", .order, "责令其限期恢复"⟩
theorem rule_1d737ae02982_31 (e : Evidence) :
    review check_1d737ae02982_31 e = .matched ↔ confirmed check_1d737ae02982_31 e :=
  matched_iff check_1d737ae02982_31 e
example : tests check_1d737ae02982_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
