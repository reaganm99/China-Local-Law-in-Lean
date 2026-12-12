import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第七条（节选）　专门委员会的职务被终止的，由常务委员会予以公告。
明示承办与办理环节
-/
def check_d82efa15a255_7 : Rule :=
  ⟨"专门委员会的职务被终止的，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_d82efa15a255_7 (e : Evidence) :
    review check_d82efa15a255_7 e = .matched ↔ confirmed check_d82efa15a255_7 e :=
  matched_iff check_d82efa15a255_7 e
example : tests check_d82efa15a255_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十七条（节选）　对工作协同中遇到的问题，必要时由常务委员会办事机构提请常务委员会秘书长协调。
明示承办与办理环节
-/
def check_d82efa15a255_27 : Rule :=
  ⟨"对工作协同中遇到的问题，必要时", false, .agency, "常务委员会办事机构", .submission, "提请常务委员会秘书长协调"⟩
theorem rule_d82efa15a255_27 (e : Evidence) :
    review check_d82efa15a255_27 e = .matched ↔ confirmed check_d82efa15a255_27 e :=
  matched_iff check_d82efa15a255_27 e
example : tests check_d82efa15a255_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第九条（节选）　规定本行政区域内特别重大事项的地方性法规，应当由省人民代表大会制定，
明示承办与办理环节
-/
def check_52bf21deac90_9 : Rule :=
  ⟨"规定本行政区域内特别重大事项的地方性法规，应当", false, .assembly, "省人民代表大会", .drafting, "制定"⟩
theorem rule_52bf21deac90_9 (e : Evidence) :
    review check_52bf21deac90_9 e = .matched ↔ confirmed check_52bf21deac90_9 e :=
  matched_iff check_52bf21deac90_9 e
example : tests check_52bf21deac90_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十二条（节选）　省人民代表大会通过的法规由主席团发布公告予以公布。
明示承办与办理环节
-/
def check_52bf21deac90_32 : Rule :=
  ⟨"省人民代表大会通过的法规", false, .presidium, "主席团", .publication, "发布公告予以公布"⟩
theorem rule_52bf21deac90_32 (e : Evidence) :
    review check_52bf21deac90_32 e = .matched ↔ confirmed check_52bf21deac90_32 e :=
  matched_iff check_52bf21deac90_32 e
example : tests check_52bf21deac90_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十五条（节选）　省人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_52bf21deac90_65 : Rule :=
  ⟨"省人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_52bf21deac90_65 (e : Evidence) :
    review check_52bf21deac90_65 e = .matched ↔ confirmed check_52bf21deac90_65 e :=
  matched_iff check_52bf21deac90_65 e
example : tests check_52bf21deac90_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第四十二条（节选）　罢免案和撤职案经常委会会议审议后，由主任会议提请常委会全体会议表决。
明示承办与办理环节
-/
def check_38997af1f283_42 : Rule :=
  ⟨"罢免案和撤职案经常委会会议审议后，", false, .meeting, "主任会议", .submission, "提请常委会全体会议表决"⟩
theorem rule_38997af1f283_42 (e : Evidence) :
    review check_38997af1f283_42 e = .matched ↔ confirmed check_38997af1f283_42 e :=
  matched_iff check_38997af1f283_42 e
example : tests check_38997af1f283_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五条（节选）　省人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_84590a6880d3_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_84590a6880d3_5 (e : Evidence) :
    review check_84590a6880d3_5 e = .matched ↔ confirmed check_84590a6880d3_5 e :=
  matched_iff check_84590a6880d3_5 e
example : tests check_84590a6880d3_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十一条（节选）　预备会议由常务委员会主持，
明示承办与办理环节
-/
def check_84590a6880d3_11 : Rule :=
  ⟨"预备会议", false, .standing, "常务委员会", .operation, "主持"⟩
theorem rule_84590a6880d3_11 (e : Evidence) :
    review check_84590a6880d3_11 e = .matched ↔ confirmed check_84590a6880d3_11 e :=
  matched_iff check_84590a6880d3_11 e
example : tests check_84590a6880d3_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十六条（节选）　如果提名的候选人人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后进行选举。
明示承办与办理环节
-/
def check_84590a6880d3_46 : Rule :=
  ⟨"如果提名的候选人人数符合选举办法规定的差额数，", false, .presidium, "主席团", .submission, "提交代表酝酿、讨论后进行选举"⟩
theorem rule_84590a6880d3_46 (e : Evidence) :
    review check_84590a6880d3_46 e = .matched ↔ confirmed check_84590a6880d3_46 e :=
  matched_iff check_84590a6880d3_46 e
example : tests check_84590a6880d3_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十二条（节选）　选举结果由会议主持人宣布。
明示承办与办理环节
-/
def check_84590a6880d3_52 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人宣布"⟩
theorem rule_84590a6880d3_52 (e : Evidence) :
    review check_84590a6880d3_52 e = .matched ↔ confirmed check_84590a6880d3_52 e :=
  matched_iff check_84590a6880d3_52 e
example : tests check_84590a6880d3_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第四十八条（节选）　本条例所称茶叶主产区，由省人民政府农业农村主管部门确定。
明示承办与办理环节
-/
def check_77bfe32ea24e_48 : Rule :=
  ⟨"本条例所称茶叶主产区，", false, .department, "省人民政府农业农村主管部门", .decision, "确定"⟩
theorem rule_77bfe32ea24e_48 (e : Evidence) :
    review check_77bfe32ea24e_48 e = .matched ↔ confirmed check_77bfe32ea24e_48 e :=
  matched_iff check_77bfe32ea24e_48 e
example : tests check_77bfe32ea24e_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十一条（节选）　承包耕地实施退耕还林工程后，原承包关系不变，由县级以上人民政府收回并注销土地承包经营权证，
明示承办与办理环节
-/
def check_5f82e110aae9_11 : Rule :=
  ⟨"承包耕地实施退耕还林工程后，原承包关系不变，", false, .government, "县级以上人民政府", .response, "收回并注销土地承包经营权证"⟩
theorem rule_5f82e110aae9_11 (e : Evidence) :
    review check_5f82e110aae9_11 e = .matched ↔ confirmed check_5f82e110aae9_11 e :=
  matched_iff check_5f82e110aae9_11 e
example : tests check_5f82e110aae9_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十九条（节选）　具体办法由省人民政府规定。
明示承办与办理环节
-/
def check_b9f8042eab38_29 : Rule :=
  ⟨"具体办法", false, .government, "省人民政府", .decision, "规定"⟩
theorem rule_b9f8042eab38_29 (e : Evidence) :
    review check_b9f8042eab38_29 e = .matched ↔ confirmed check_b9f8042eab38_29 e :=
  matched_iff check_b9f8042eab38_29 e
example : tests check_b9f8042eab38_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第四十二条（节选）　违反本条例第三十一条第三款规定，货主或者承运人中途转运、销售、更换、增加动物和动物产品的，由县级以上人民政府农业农村主管部门责令改正，
明示承办与办理环节
-/
def check_9375f55d4569_42 : Rule :=
  ⟨"违反本条例第三十一条第三款规定，货主或者承运人中途转运、销售、更换、增加动物和动物产品的，", false, .department, "县级以上人民政府农业农村主管部门", .order, "责令改正"⟩
theorem rule_9375f55d4569_42 (e : Evidence) :
    review check_9375f55d4569_42 e = .matched ↔ confirmed check_9375f55d4569_42 e :=
  matched_iff check_9375f55d4569_42 e
example : tests check_9375f55d4569_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十条（节选）　县级人民代表大会常务委员会组成人员或者专门委员会成员的代表职务被罢免的，其常务委员会组成人员或者专门委员会成员的职务相应撤销，由常务委员会予以公告。
明示承办与办理环节
-/
def check_1baae04b3e56_50 : Rule :=
  ⟨"县级人民代表大会常务委员会组成人员或者专门委员会成员的代表职务被罢免的，其常务委员会组成人员或者专门委员会成员的职务相应撤销，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_1baae04b3e56_50 (e : Evidence) :
    review check_1baae04b3e56_50 e = .matched ↔ confirmed check_1baae04b3e56_50 e :=
  matched_iff check_1baae04b3e56_50 e
example : tests check_1baae04b3e56_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十五条（节选）　决定接受辞职后，由本级人民检察院报经上一级人民检察院检察长提请该级人大常委会批准，
明示承办与办理环节
-/
def check_6d0701d9bc1f_25 : Rule :=
  ⟨"决定接受辞职后，", false, .procuratorate, "本级人民检察院", .submission, "报经上一级人民检察院检察长提请该级人大常委会批准"⟩
theorem rule_6d0701d9bc1f_25 (e : Evidence) :
    review check_6d0701d9bc1f_25 e = .matched ↔ confirmed check_6d0701d9bc1f_25 e :=
  matched_iff check_6d0701d9bc1f_25 e
example : tests check_6d0701d9bc1f_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十九条（节选）　撤职案在提请表决前，被提出撤职的人员有权在人大常委会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发人大常委会组成人员。
明示承办与办理环节
-/
def check_6d0701d9bc1f_39 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在人大常委会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发人大常委会组成人员"⟩
theorem rule_6d0701d9bc1f_39 (e : Evidence) :
    review check_6d0701d9bc1f_39 e = .matched ↔ confirmed check_6d0701d9bc1f_39 e :=
  matched_iff check_6d0701d9bc1f_39 e
example : tests check_6d0701d9bc1f_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十九条（节选）　在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员的代表资格被终止的，其人大常委会组成人员、专门委员会组成人员的职务相应终止，由本级人大常委会予以公告。
明示承办与办理环节
-/
def check_6d0701d9bc1f_49 : Rule :=
  ⟨"在人民代表大会闭会期间，人大常委会组成人员、专门委员会组成人员的代表资格被终止的，其人大常委会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "本级人大常委会", .publication, "予以公告"⟩
theorem rule_6d0701d9bc1f_49 (e : Evidence) :
    review check_6d0701d9bc1f_49 e = .matched ↔ confirmed check_6d0701d9bc1f_49 e :=
  matched_iff check_6d0701d9bc1f_49 e
example : tests check_6d0701d9bc1f_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十七条（节选）　应当由省人民政府批准以出让、划拨等方式提供国有土地使用权的建设用地，
明示承办与办理环节
-/
def check_4631bcea6ac5_27 : Rule :=
  ⟨"应当", false, .government, "省人民政府", .approval, "批准以出让、划拨等方式提供国有土地使用权的建设用地"⟩
theorem rule_4631bcea6ac5_27 (e : Evidence) :
    review check_4631bcea6ac5_27 e = .matched ↔ confirmed check_4631bcea6ac5_27 e :=
  matched_iff check_4631bcea6ac5_27 e
example : tests check_4631bcea6ac5_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十七条（节选）　土地使用权出让、转让、出租、抵押、作价出资或者入股等，必须进行土地资产评估、确认，由审批有偿使用的机关组织具有土地估价资质的评估机构进行评估，
明示承办与办理环节
-/
def check_4631bcea6ac5_37 : Rule :=
  ⟨"土地使用权出让、转让、出租、抵押、作价出资或者入股等，必须进行土地资产评估、确认，", false, .body, "审批有偿使用的机关", .operation, "组织具有土地估价资质的评估机构进行评估"⟩
theorem rule_4631bcea6ac5_37 (e : Evidence) :
    review check_4631bcea6ac5_37 e = .matched ↔ confirmed check_4631bcea6ac5_37 e :=
  matched_iff check_4631bcea6ac5_37 e
example : tests check_4631bcea6ac5_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四十三条（节选）　新建居民住宅的二次供水设施，经验收合格，应当移交供水单位，由供水单位负责运行、维护和管理。
明示承办与办理环节
-/
def check_8d89cff50cae_43 : Rule :=
  ⟨"新建居民住宅的二次供水设施，经验收合格，应当移交供水单位，", false, .unit, "供水单位", .operation, "负责运行、维护和管理"⟩
theorem rule_8d89cff50cae_43 (e : Evidence) :
    review check_8d89cff50cae_43 e = .matched ↔ confirmed check_8d89cff50cae_43 e :=
  matched_iff check_8d89cff50cae_43 e
example : tests check_8d89cff50cae_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第九条（节选）　不注明、不提供产品采用的标准以及产品采用的标准、质量指标不合法或者不合理的，其质量判定依据由省市场监督管理部门确定。
明示承办与办理环节
-/
def check_eb8144c73feb_9 : Rule :=
  ⟨"不注明、不提供产品采用的标准以及产品采用的标准、质量指标不合法或者不合理的，其质量判定依据", false, .department, "省市场监督管理部门", .decision, "确定"⟩
theorem rule_eb8144c73feb_9 (e : Evidence) :
    review check_eb8144c73feb_9 e = .matched ↔ confirmed check_eb8144c73feb_9 e :=
  matched_iff check_eb8144c73feb_9 e
example : tests check_eb8144c73feb_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十五条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_8ce4bcdbcd26_45 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_8ce4bcdbcd26_45 (e : Evidence) :
    review check_8ce4bcdbcd26_45 e = .matched ↔ confirmed check_8ce4bcdbcd26_45 e :=
  matched_iff check_8ce4bcdbcd26_45 e
example : tests check_8ce4bcdbcd26_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十三条（节选）　对报送备案的规范性文件，由常务委员会有关办事机构负责统一登记、建档，
明示承办与办理环节
-/
def check_7398f4c8ec8c_33 : Rule :=
  ⟨"对报送备案的规范性文件，", false, .agency, "常务委员会有关办事机构", .operation, "负责统一登记、建档"⟩
theorem rule_7398f4c8ec8c_33 (e : Evidence) :
    review check_7398f4c8ec8c_33 e = .matched ↔ confirmed check_7398f4c8ec8c_33 e :=
  matched_iff check_7398f4c8ec8c_33 e
example : tests check_7398f4c8ec8c_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第四条（节选）　城市土地资源和地政、地籍工作的统一管理，城市土地的征用、划拨、出让和土地使用权的登记发证工作，城市土地权属纠纷和土地案件的查处，以及本办法规定的涉及城市土地管理的其他工作，由县级以上人民政府土地管理部门负责。
明示承办与办理环节
-/
def check_fda55aeaff0f_4 : Rule :=
  ⟨"城市土地资源和地政、地籍工作的统一管理，城市土地的征用、划拨、出让和土地使用权的登记发证工作，城市土地权属纠纷和土地案件的查处，以及本办法规定的涉及城市土地管理的其他工作，", false, .department, "县级以上人民政府土地管理部门", .operation, "负责"⟩
theorem rule_fda55aeaff0f_4 (e : Evidence) :
    review check_fda55aeaff0f_4 e = .matched ↔ confirmed check_fda55aeaff0f_4 e :=
  matched_iff check_fda55aeaff0f_4 e
example : tests check_fda55aeaff0f_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十条（节选）　以出让或者划拨方式取得土地使用权，应当向县级以上人民政府土地管理部门申请登记，经土地管理部门核实，由本级人民政府颁发土地使用权证书。
明示承办与办理环节
-/
def check_fda55aeaff0f_30 : Rule :=
  ⟨"以出让或者划拨方式取得土地使用权，应当向县级以上人民政府土地管理部门申请登记，经土地管理部门核实，", false, .government, "本级人民政府", .operation, "颁发土地使用权证书"⟩
theorem rule_fda55aeaff0f_30 (e : Evidence) :
    review check_fda55aeaff0f_30 e = .matched ↔ confirmed check_fda55aeaff0f_30 e :=
  matched_iff check_fda55aeaff0f_30 e
example : tests check_fda55aeaff0f_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十七条（节选）　违反本办法第二十条第一款的规定转让房地产的，由县级以上人民政府土地管理部门责令缴纳土地使用权出让金，
明示承办与办理环节
-/
def check_fda55aeaff0f_37 : Rule :=
  ⟨"违反本办法第二十条第一款的规定转让房地产的，", false, .department, "县级以上人民政府土地管理部门", .order, "责令缴纳土地使用权出让金"⟩
theorem rule_fda55aeaff0f_37 (e : Evidence) :
    review check_fda55aeaff0f_37 e = .matched ↔ confirmed check_fda55aeaff0f_37 e :=
  matched_iff check_fda55aeaff0f_37 e
example : tests check_fda55aeaff0f_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十八条（节选）　违反本办法的规定预售商品房的，由县级以上人民政府房产管理部门责令停止预售活动，
明示承办与办理环节
-/
def check_fda55aeaff0f_38 : Rule :=
  ⟨"违反本办法的规定预售商品房的，", false, .department, "县级以上人民政府房产管理部门", .order, "责令停止预售活动"⟩
theorem rule_fda55aeaff0f_38 (e : Evidence) :
    review check_fda55aeaff0f_38 e = .matched ↔ confirmed check_fda55aeaff0f_38 e :=
  matched_iff check_fda55aeaff0f_38 e
example : tests check_fda55aeaff0f_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第三十九条（节选）　违反本办法，未取得营业执照擅自从事房地产中介服务业务的，由县级以上人民政府工商行政管理部门责令停止房地产中介服务业务活动，
明示承办与办理环节
-/
def check_fda55aeaff0f_39 : Rule :=
  ⟨"违反本办法，未取得营业执照擅自从事房地产中介服务业务的，", false, .department, "县级以上人民政府工商行政管理部门", .order, "责令停止房地产中介服务业务活动"⟩
theorem rule_fda55aeaff0f_39 (e : Evidence) :
    review check_fda55aeaff0f_39 e = .matched ↔ confirmed check_fda55aeaff0f_39 e :=
  matched_iff check_fda55aeaff0f_39 e
example : tests check_fda55aeaff0f_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二条（节选）　同华侨、归侨有5年以上抚养关系的其他亲属，且申请侨眷身份时仍保持抚养关系的，其侨眷身份由公证机关出具抚养公证文书后审核认定。
明示承办与办理环节
-/
def check_51376753f2ce_2 : Rule :=
  ⟨"同华侨、归侨有5年以上抚养关系的其他亲属，且申请侨眷身份时仍保持抚养关系的，其侨眷身份", false, .body, "公证机关", .operation, "出具抚养公证文书后审核认定"⟩
theorem rule_51376753f2ce_2 (e : Evidence) :
    review check_51376753f2ce_2 e = .matched ↔ confirmed check_51376753f2ce_2 e :=
  matched_iff check_51376753f2ce_2 e
example : tests check_51376753f2ce_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十五条（节选）　归侨、侨眷接受境外亲友赠与的物资，直接用于公益事业的，由举办该项公益事业的组织提出申请，
明示承办与办理环节
-/
def check_51376753f2ce_15 : Rule :=
  ⟨"归侨、侨眷接受境外亲友赠与的物资，直接用于公益事业的，", false, .organization, "举办该项公益事业的组织", .drafting, "提出申请"⟩
theorem rule_51376753f2ce_15 (e : Evidence) :
    review check_51376753f2ce_15 e = .matched ↔ confirmed check_51376753f2ce_15 e :=
  matched_iff check_51376753f2ce_15 e
example : tests check_51376753f2ce_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三十一条（节选）　违反本办法规定进行婚检的，由县以上卫生健康主管部门责令其改正；
明示承办与办理环节
-/
def check_55aa4e3a1c75_31 : Rule :=
  ⟨"违反本办法规定进行婚检的，", false, .department, "县以上卫生健康主管部门", .order, "责令其改正"⟩
theorem rule_55aa4e3a1c75_31 (e : Evidence) :
    review check_55aa4e3a1c75_31 e = .matched ↔ confirmed check_55aa4e3a1c75_31 e :=
  matched_iff check_55aa4e3a1c75_31 e
example : tests check_55aa4e3a1c75_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十九条（节选）　淘汰报废、非法拼装的烟草专用机械，残次的卷烟纸、滤嘴棒、烟用丝束及下脚料，由当地烟草专卖行政主管部门监督处理，
明示承办与办理环节
-/
def check_2ebef7767791_29 : Rule :=
  ⟨"淘汰报废、非法拼装的烟草专用机械，残次的卷烟纸、滤嘴棒、烟用丝束及下脚料，", false, .department, "当地烟草专卖行政主管部门", .supervision, "监督处理"⟩
theorem rule_2ebef7767791_29 (e : Evidence) :
    review check_2ebef7767791_29 e = .matched ↔ confirmed check_2ebef7767791_29 e :=
  matched_iff check_2ebef7767791_29 e
example : tests check_2ebef7767791_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三十八条（节选）　就业失业登记证由省人民政府人力资源和社会保障部门统一制作，
明示承办与办理环节
-/
def check_436973e351c5_38 : Rule :=
  ⟨"就业失业登记证", false, .department, "省人民政府人力资源和社会保障部门", .drafting, "统一制作"⟩
theorem rule_436973e351c5_38 (e : Evidence) :
    review check_436973e351c5_38 e = .matched ↔ confirmed check_436973e351c5_38 e :=
  matched_iff check_436973e351c5_38 e
example : tests check_436973e351c5_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十一条（节选）　慈善组织清算后的剩余财产，应当按照慈善组织章程的规定转给宗旨相同或者相近的慈善组织;章程未规定的，由其登记的民政部门主持转给宗旨相同或者相近的慈善组织，
明示承办与办理环节
-/
def check_43035e93b678_11 : Rule :=
  ⟨"慈善组织清算后的剩余财产，应当按照慈善组织章程的规定转给宗旨相同或者相近的慈善组织;章程未规定的，", false, .department, "其登记的民政部门", .operation, "主持转给宗旨相同或者相近的慈善组织"⟩
theorem rule_43035e93b678_11 (e : Evidence) :
    review check_43035e93b678_11 e = .matched ↔ confirmed check_43035e93b678_11 e :=
  matched_iff check_43035e93b678_11 e
example : tests check_43035e93b678_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十条（节选）　民族村的建立，由该村村民委员会提出申请，
明示承办与办理环节
-/
def check_862d13e5b518_10 : Rule :=
  ⟨"民族村的建立，", false, .committee, "该村村民委员会", .drafting, "提出申请"⟩
theorem rule_862d13e5b518_10 (e : Evidence) :
    review check_862d13e5b518_10 e = .matched ↔ confirmed check_862d13e5b518_10 e :=
  matched_iff check_862d13e5b518_10 e
example : tests check_862d13e5b518_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第四十一条（节选）　违反本条例第十三条第一款规定，未按照国家规定缴纳无线电频率占用费的，由无线电管理机构责令限期缴纳；
明示承办与办理环节
-/
def check_f4f7a9a06d81_41 : Rule :=
  ⟨"违反本条例第十三条第一款规定，未按照国家规定缴纳无线电频率占用费的，", false, .agency, "无线电管理机构", .order, "责令限期缴纳"⟩
theorem rule_f4f7a9a06d81_41 (e : Evidence) :
    review check_f4f7a9a06d81_41 e = .matched ↔ confirmed check_f4f7a9a06d81_41 e :=
  matched_iff check_f4f7a9a06d81_41 e
example : tests check_f4f7a9a06d81_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十五条（节选）　违反本条例第十二条、第十六条第二款的规定，擅自改变林地用途的，由县级以上林业主管部门责令限期恢复植被和林业生产条件，
明示承办与办理环节
-/
def check_c5379a1fe1a7_25 : Rule :=
  ⟨"违反本条例第十二条、第十六条第二款的规定，擅自改变林地用途的，", false, .department, "县级以上林业主管部门", .order, "责令限期恢复植被和林业生产条件"⟩
theorem rule_c5379a1fe1a7_25 (e : Evidence) :
    review check_c5379a1fe1a7_25 e = .matched ↔ confirmed check_c5379a1fe1a7_25 e :=
  matched_iff check_c5379a1fe1a7_25 e
example : tests check_c5379a1fe1a7_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十七条（节选）　建筑所有权人或者使用权人违反本条例第二十四条规定，未报送年度建筑能耗情况或者报送情况不实的，由县级以上建设主管部门责令限期改正；
明示承办与办理环节
-/
def check_eb0208c26ead_37 : Rule :=
  ⟨"建筑所有权人或者使用权人违反本条例第二十四条规定，未报送年度建筑能耗情况或者报送情况不实的，", false, .department, "县级以上建设主管部门", .order, "责令限期改正"⟩
theorem rule_eb0208c26ead_37 (e : Evidence) :
    review check_eb0208c26ead_37 e = .matched ↔ confirmed check_eb0208c26ead_37 e :=
  matched_iff check_eb0208c26ead_37 e
example : tests check_eb0208c26ead_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第七十四条（节选）　本条例规定的业主公约或者管理规约、业主大会议事规则、业主委员会工作规则、物业服务合同示范文本，由省人民政府住房和城乡建设行政主管部门制订。
明示承办与办理环节
-/
def check_298c3d502484_74 : Rule :=
  ⟨"本条例规定的业主公约或者管理规约、业主大会议事规则、业主委员会工作规则、物业服务合同示范文本，", false, .department, "省人民政府住房和城乡建设行政主管部门", .drafting, "制订"⟩
theorem rule_298c3d502484_74 (e : Evidence) :
    review check_298c3d502484_74 e = .matched ↔ confirmed check_298c3d502484_74 e :=
  matched_iff check_298c3d502484_74 e
example : tests check_298c3d502484_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十七条（节选）　破坏或者擅自移动矿区范围界桩、地面标志的，由县级以上地质矿产管理部门责令限期恢复；
明示承办与办理环节
-/
def check_5816917c217b_27 : Rule :=
  ⟨"破坏或者擅自移动矿区范围界桩、地面标志的，", false, .department, "县级以上地质矿产管理部门", .order, "责令限期恢复"⟩
theorem rule_5816917c217b_27 (e : Evidence) :
    review check_5816917c217b_27 e = .matched ↔ confirmed check_5816917c217b_27 e :=
  matched_iff check_5816917c217b_27 e
example : tests check_5816917c217b_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第三十六条（节选）　本条例施行后牺牲并被评定为烈士的，省人民政府对其遗属发放一次性抚慰金，具体办法由省人民政府制定并公布实施。
明示承办与办理环节
-/
def check_ebb28f10c8a3_36 : Rule :=
  ⟨"本条例施行后牺牲并被评定为烈士的，省人民政府对其遗属发放一次性抚慰金，具体办法", false, .government, "省人民政府", .drafting, "制定并公布实施"⟩
theorem rule_ebb28f10c8a3_36 (e : Evidence) :
    review check_ebb28f10c8a3_36 e = .matched ↔ confirmed check_ebb28f10c8a3_36 e :=
  matched_iff check_ebb28f10c8a3_36 e
example : tests check_ebb28f10c8a3_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第九条（节选）　因设立风景名胜区对相关土地、森林、滩涂、水流等自然资源和建（构）筑物、其他地上附着物等合法财产的所有权人、使用权人造成损失的，应当依法给予补偿，补偿具体办法由省人民政府制定。
明示承办与办理环节
-/
def check_bb41621a16cb_9 : Rule :=
  ⟨"因设立风景名胜区对相关土地、森林、滩涂、水流等自然资源和建（构）筑物、其他地上附着物等合法财产的所有权人、使用权人造成损失的，应当依法给予补偿，补偿具体办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_bb41621a16cb_9 (e : Evidence) :
    review check_bb41621a16cb_9 e = .matched ↔ confirmed check_bb41621a16cb_9 e :=
  matched_iff check_bb41621a16cb_9 e
example : tests check_bb41621a16cb_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十二条（节选）　因不可抗力因素导致风景名胜资源遭受严重破坏，省人民政府林业主管部门应当组织进行评估，对不符合风景名胜区设立条件且无法恢复的，国家级风景名胜区由省人民政府提请国务院撤销，
明示承办与办理环节
-/
def check_bb41621a16cb_12 : Rule :=
  ⟨"因不可抗力因素导致风景名胜资源遭受严重破坏，省人民政府林业主管部门应当组织进行评估，对不符合风景名胜区设立条件且无法恢复的，国家级风景名胜区", false, .government, "省人民政府", .submission, "提请国务院撤销"⟩
theorem rule_bb41621a16cb_12 (e : Evidence) :
    review check_bb41621a16cb_12 e = .matched ↔ confirmed check_bb41621a16cb_12 e :=
  matched_iff check_bb41621a16cb_12 e
example : tests check_bb41621a16cb_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八十二条（节选）　食品生产加工小作坊、小餐饮服务提供者在一年内累计三次因违反本条例规定受到责令停产停业、吊销许可证以外处罚的，由县级以上人民政府食品安全监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_73230c315ebb_82 : Rule :=
  ⟨"食品生产加工小作坊、小餐饮服务提供者在一年内累计三次因违反本条例规定受到责令停产停业、吊销许可证以外处罚的，", false, .department, "县级以上人民政府食品安全监督管理部门", .order, "责令停产停业"⟩
theorem rule_73230c315ebb_82 (e : Evidence) :
    review check_73230c315ebb_82 e = .matched ↔ confirmed check_73230c315ebb_82 e :=
  matched_iff check_73230c315ebb_82 e
example : tests check_73230c315ebb_82 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十六条（节选）　高速公路消防安全工作由所在地消防救援机构负责。
明示承办与办理环节
-/
def check_b3ba3e7c2f82_36 : Rule :=
  ⟨"高速公路消防安全工作", false, .agency, "所在地消防救援机构", .operation, "负责"⟩
theorem rule_b3ba3e7c2f82_36 (e : Evidence) :
    review check_b3ba3e7c2f82_36 e = .matched ↔ confirmed check_b3ba3e7c2f82_36 e :=
  matched_iff check_b3ba3e7c2f82_36 e
example : tests check_b3ba3e7c2f82_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
