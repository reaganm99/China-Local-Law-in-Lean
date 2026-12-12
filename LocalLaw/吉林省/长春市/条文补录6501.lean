import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十四条（节选）　常务委员会组成人员在审议时，提出的建议、批评和意见，由常务委员会办事机构负责整理并转交有关部门办理。
明示承办与办理环节
-/
def check_9873515ea450_44 : Rule :=
  ⟨"常务委员会组成人员在审议时，提出的建议、批评和意见，", false, .agency, "常务委员会办事机构", .operation, "负责整理并转交有关部门办理"⟩
theorem rule_9873515ea450_44 (e : Evidence) :
    review check_9873515ea450_44 e = .matched ↔ confirmed check_9873515ea450_44 e :=
  matched_iff check_9873515ea450_44 e
example : tests check_9873515ea450_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_ba56b5dabdff_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_ba56b5dabdff_7 (e : Evidence) :
    review check_ba56b5dabdff_7 e = .matched ↔ confirmed check_ba56b5dabdff_7 e :=
  matched_iff check_ba56b5dabdff_7 e
example : tests check_ba56b5dabdff_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十三条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_ba56b5dabdff_13 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_ba56b5dabdff_13 (e : Evidence) :
    review check_ba56b5dabdff_13 e = .matched ↔ confirmed check_ba56b5dabdff_13 e :=
  matched_iff check_ba56b5dabdff_13 e
example : tests check_ba56b5dabdff_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七十四条（节选）　市人民代表大会通过的地方性法规，经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_ba56b5dabdff_74 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_ba56b5dabdff_74 (e : Evidence) :
    review check_ba56b5dabdff_74 e = .matched ↔ confirmed check_ba56b5dabdff_74 e :=
  matched_iff check_ba56b5dabdff_74 e
example : tests check_ba56b5dabdff_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第七十六条（节选）　本规则在市人民代表大会会议期间，由主席团解释；
明示承办与办理环节
-/
def check_ba56b5dabdff_76 : Rule :=
  ⟨"本规则在市人民代表大会会议期间，", false, .presidium, "主席团", .response, "解释"⟩
theorem rule_ba56b5dabdff_76 (e : Evidence) :
    review check_ba56b5dabdff_76 e = .matched ↔ confirmed check_ba56b5dabdff_76 e :=
  matched_iff check_ba56b5dabdff_76 e
example : tests check_ba56b5dabdff_76 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十八条（节选）　违反本条例第十条第一款、第二款、第十一条第一款、第二款、第十二条规定的，由主管企业负担监督管理工作的部门责令其限期改正；
明示承办与办理环节
-/
def check_b9d7096a1780_18 : Rule :=
  ⟨"违反本条例第十条第一款、第二款、第十一条第一款、第二款、第十二条规定的，", false, .department, "主管企业负担监督管理工作的部门", .order, "责令其限期改正"⟩
theorem rule_b9d7096a1780_18 (e : Evidence) :
    review check_b9d7096a1780_18 e = .matched ↔ confirmed check_b9d7096a1780_18 e :=
  matched_iff check_b9d7096a1780_18 e
example : tests check_b9d7096a1780_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第二十六条（节选）　对违反本条例、侵犯老年人合法权益的单位，由上级主管部门责令限期改正，
明示承办与办理环节
-/
def check_80470668d3a0_26 : Rule :=
  ⟨"对违反本条例、侵犯老年人合法权益的单位，", false, .department, "上级主管部门", .order, "责令限期改正"⟩
theorem rule_80470668d3a0_26 (e : Evidence) :
    review check_80470668d3a0_26 e = .matched ↔ confirmed check_80470668d3a0_26 e :=
  matched_iff check_80470668d3a0_26 e
example : tests check_80470668d3a0_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三十六条（节选）　本条例由长春市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_f2cfa542b52f_36 : Rule :=
  ⟨"本条例", false, .standing, "长春市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_f2cfa542b52f_36 (e : Evidence) :
    review check_f2cfa542b52f_36 e = .matched ↔ confirmed check_f2cfa542b52f_36 e :=
  matched_iff check_f2cfa542b52f_36 e
example : tests check_f2cfa542b52f_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第四十三条（节选）　违反本条例第二十九条、第三十条第二款规定的，由农业机械管理部门责令停止推广；
明示承办与办理环节
-/
def check_9a302beea501_43 : Rule :=
  ⟨"违反本条例第二十九条、第三十条第二款规定的，", false, .department, "农业机械管理部门", .order, "责令停止推广"⟩
theorem rule_9a302beea501_43 (e : Evidence) :
    review check_9a302beea501_43 e = .matched ↔ confirmed check_9a302beea501_43 e :=
  matched_iff check_9a302beea501_43 e
example : tests check_9a302beea501_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第七十七条（节选）　建设单位或者个人未取得建设工程规划许可证进行建设的，由城乡规划主管部门责令停止建设，
明示承办与办理环节
-/
def check_5152916e18a2_77 : Rule :=
  ⟨"建设单位或者个人未取得建设工程规划许可证进行建设的，", false, .department, "城乡规划主管部门", .order, "责令停止建设"⟩
theorem rule_5152916e18a2_77 (e : Evidence) :
    review check_5152916e18a2_77 e = .matched ↔ confirmed check_5152916e18a2_77 e :=
  matched_iff check_5152916e18a2_77 e
example : tests check_5152916e18a2_77 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第七十八条（节选）　建设单位或者个人未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门责令停止建设，
明示承办与办理环节
-/
def check_5152916e18a2_78 : Rule :=
  ⟨"建设单位或者个人未按照建设工程规划许可证的规定进行建设的，", false, .department, "城乡规划主管部门", .order, "责令停止建设"⟩
theorem rule_5152916e18a2_78 (e : Evidence) :
    review check_5152916e18a2_78 e = .matched ↔ confirmed check_5152916e18a2_78 e :=
  matched_iff check_5152916e18a2_78 e
example : tests check_5152916e18a2_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第三十三条（节选）　本条例由长春市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_8fad988accee_33 : Rule :=
  ⟨"本条例", false, .standing, "长春市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_8fad988accee_33 (e : Evidence) :
    review check_8fad988accee_33 e = .matched ↔ confirmed check_8fad988accee_33 e :=
  matched_iff check_8fad988accee_33 e
example : tests check_8fad988accee_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第三十七条（节选）　违反本条例第十九条规定，未按期完成绿化工程的，由市园林绿化主管部门责令限期完成；
明示承办与办理环节
-/
def check_6bf7c35e6774_37 : Rule :=
  ⟨"违反本条例第十九条规定，未按期完成绿化工程的，", false, .department, "市园林绿化主管部门", .order, "责令限期完成"⟩
theorem rule_6bf7c35e6774_37 (e : Evidence) :
    review check_6bf7c35e6774_37 e = .matched ↔ confirmed check_6bf7c35e6774_37 e :=
  matched_iff check_6bf7c35e6774_37 e
example : tests check_6bf7c35e6774_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第五十条（节选）　本条例规定的砍伐、移植树木和临时占用绿地等补偿费的具体标准，由市人民政府另行制定。
明示承办与办理环节
-/
def check_6bf7c35e6774_50 : Rule :=
  ⟨"本条例规定的砍伐、移植树木和临时占用绿地等补偿费的具体标准，", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_6bf7c35e6774_50 (e : Evidence) :
    review check_6bf7c35e6774_50 e = .matched ↔ confirmed check_6bf7c35e6774_50 e :=
  matched_iff check_6bf7c35e6774_50 e
example : tests check_6bf7c35e6774_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十八条（节选）　本条例由市人民代表大会常务委员会负责解释，
明示承办与办理环节
-/
def check_fcab172d4a99_38 : Rule :=
  ⟨"本条例", false, .standing, "市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_fcab172d4a99_38 (e : Evidence) :
    review check_fcab172d4a99_38 e = .matched ↔ confirmed check_fcab172d4a99_38 e :=
  matched_iff check_fcab172d4a99_38 e
example : tests check_fcab172d4a99_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十五条（节选）　本条例由长春市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_0f14257b68c7_45 : Rule :=
  ⟨"本条例", false, .standing, "长春市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_0f14257b68c7_45 (e : Evidence) :
    review check_0f14257b68c7_45 e = .matched ↔ confirmed check_0f14257b68c7_45 e :=
  matched_iff check_0f14257b68c7_45 e
example : tests check_0f14257b68c7_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第八十条（节选）　登记机构及其工作人员违反本条例规定办理房屋登记，给他人造成损害的，由登记机构承担相应的法律责任。
明示承办与办理环节
-/
def check_d00e61dcbfa1_80 : Rule :=
  ⟨"登记机构及其工作人员违反本条例规定办理房屋登记，给他人造成损害的，", false, .agency, "登记机构", .operation, "承担相应的法律责任"⟩
theorem rule_d00e61dcbfa1_80 (e : Evidence) :
    review check_d00e61dcbfa1_80 e = .matched ↔ confirmed check_d00e61dcbfa1_80 e :=
  matched_iff check_d00e61dcbfa1_80 e
example : tests check_d00e61dcbfa1_80 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第四十一条（节选）　本条例由长春市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_9ee2f44c6a15_41 : Rule :=
  ⟨"本条例", false, .standing, "长春市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_9ee2f44c6a15_41 (e : Evidence) :
    review check_9ee2f44c6a15_41 e = .matched ↔ confirmed check_9ee2f44c6a15_41 e :=
  matched_iff check_9ee2f44c6a15_41 e
example : tests check_9ee2f44c6a15_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第二十二条（节选）　本条例由长春市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_7edb59493f97_22 : Rule :=
  ⟨"本条例", false, .standing, "长春市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_7edb59493f97_22 (e : Evidence) :
    review check_7edb59493f97_22 e = .matched ↔ confirmed check_7edb59493f97_22 e :=
  matched_iff check_7edb59493f97_22 e
example : tests check_7edb59493f97_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十七条（节选）　使用林地面积0.67公顷以下的，由县级人民政府审批；
明示承办与办理环节
-/
def check_08b28a7c83e7_27 : Rule :=
  ⟨"使用林地面积0.67公顷以下的，", false, .government, "县级人民政府", .approval, "审批"⟩
theorem rule_08b28a7c83e7_27 (e : Evidence) :
    review check_08b28a7c83e7_27 e = .matched ↔ confirmed check_08b28a7c83e7_27 e :=
  matched_iff check_08b28a7c83e7_27 e
example : tests check_08b28a7c83e7_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四十二条（节选）　违反本条例第十二条规定的，由林业行政主管部门责令限期补植。
明示承办与办理环节
-/
def check_08b28a7c83e7_42 : Rule :=
  ⟨"违反本条例第十二条规定的，", false, .department, "林业行政主管部门", .order, "责令限期补植"⟩
theorem rule_08b28a7c83e7_42 (e : Evidence) :
    review check_08b28a7c83e7_42 e = .matched ↔ confirmed check_08b28a7c83e7_42 e :=
  matched_iff check_08b28a7c83e7_42 e
example : tests check_08b28a7c83e7_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四十七条（节选）　违反本条例第二十一条第二款规定的，由林业行政主管部门责令停止违法活动，
明示承办与办理环节
-/
def check_08b28a7c83e7_47 : Rule :=
  ⟨"违反本条例第二十一条第二款规定的，", false, .department, "林业行政主管部门", .order, "责令停止违法活动"⟩
theorem rule_08b28a7c83e7_47 (e : Evidence) :
    review check_08b28a7c83e7_47 e = .matched ↔ confirmed check_08b28a7c83e7_47 e :=
  matched_iff check_08b28a7c83e7_47 e
example : tests check_08b28a7c83e7_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十条（节选）　违反本条例第三十条规定，擅自拆除林地上直接为林业生产服务的设施、建筑的，由林业行政主管部门责令停止。
明示承办与办理环节
-/
def check_08b28a7c83e7_50 : Rule :=
  ⟨"违反本条例第三十条规定，擅自拆除林地上直接为林业生产服务的设施、建筑的，", false, .department, "林业行政主管部门", .order, "责令停止"⟩
theorem rule_08b28a7c83e7_50 (e : Evidence) :
    review check_08b28a7c83e7_50 e = .matched ↔ confirmed check_08b28a7c83e7_50 e :=
  matched_iff check_08b28a7c83e7_50 e
example : tests check_08b28a7c83e7_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三十七条（节选）　逾期不拆除或者不封闭其取水工程或者设施的，由水行政主管部门组织拆除或者封闭，
明示承办与办理环节
-/
def check_16ca5008cc00_37 : Rule :=
  ⟨"逾期不拆除或者不封闭其取水工程或者设施的，", false, .department, "水行政主管部门", .operation, "组织拆除或者封闭"⟩
theorem rule_16ca5008cc00_37 (e : Evidence) :
    review check_16ca5008cc00_37 e = .matched ↔ confirmed check_16ca5008cc00_37 e :=
  matched_iff check_16ca5008cc00_37 e
example : tests check_16ca5008cc00_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第四十二条（节选）　本条例由长春市人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_ed6aa9107147_42 : Rule :=
  ⟨"本条例", false, .standing, "长春市人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_ed6aa9107147_42 (e : Evidence) :
    review check_ed6aa9107147_42 e = .matched ↔ confirmed check_ed6aa9107147_42 e :=
  matched_iff check_ed6aa9107147_42 e
example : tests check_ed6aa9107147_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第二十条（节选）　剽窃他人研究成果的或者以其他不正当手段骗取奖励的，由评审委员会报请市人民政府撤销奖励，
明示承办与办理环节
-/
def check_bc76fff56a18_20 : Rule :=
  ⟨"剽窃他人研究成果的或者以其他不正当手段骗取奖励的，", false, .committee, "评审委员会", .submission, "报请市人民政府撤销奖励"⟩
theorem rule_bc76fff56a18_20 (e : Evidence) :
    review check_bc76fff56a18_20 e = .matched ↔ confirmed check_bc76fff56a18_20 e :=
  matched_iff check_bc76fff56a18_20 e
example : tests check_bc76fff56a18_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十二条（节选）　违反本条例第十四条第一款规定，企业在生产过程中单位产品能耗高于国家和省规定的能耗限额的，由节能行政主管部门责令用能单位限期治理，
明示承办与办理环节
-/
def check_a3affde58831_22 : Rule :=
  ⟨"违反本条例第十四条第一款规定，企业在生产过程中单位产品能耗高于国家和省规定的能耗限额的，", false, .department, "节能行政主管部门", .order, "责令用能单位限期治理"⟩
theorem rule_a3affde58831_22 (e : Evidence) :
    review check_a3affde58831_22 e = .matched ↔ confirmed check_a3affde58831_22 e :=
  matched_iff check_a3affde58831_22 e
example : tests check_a3affde58831_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第五十条（节选）　行政机关及其工作人员违反本条例第十六条、第十七条规定的，其行政行为无效，并由有关机关责令改正；
明示承办与办理环节
-/
def check_4604e8b75234_50 : Rule :=
  ⟨"行政机关及其工作人员违反本条例第十六条、第十七条规定的，其行政行为无效，并", false, .body, "有关机关", .order, "责令改正"⟩
theorem rule_4604e8b75234_50 (e : Evidence) :
    review check_4604e8b75234_50 e = .matched ↔ confirmed check_4604e8b75234_50 e :=
  matched_iff check_4604e8b75234_50 e
example : tests check_4604e8b75234_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
