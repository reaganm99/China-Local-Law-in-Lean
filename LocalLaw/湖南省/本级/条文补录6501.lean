import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十六条（节选）　违反本条例第八条规定，破坏或者擅自移动一级保护区边界线上的标牌、界碑的，由县级以上人民政府生态环境部门责令改正、赔偿损失。
明示承办与办理环节
-/
def check_1194d1dd4b28_26 : Rule :=
  ⟨"违反本条例第八条规定，破坏或者擅自移动一级保护区边界线上的标牌、界碑的，", false, .department, "县级以上人民政府生态环境部门", .order, "责令改正、赔偿损失"⟩
theorem rule_1194d1dd4b28_26 (e : Evidence) :
    review check_1194d1dd4b28_26 e = .matched ↔ confirmed check_1194d1dd4b28_26 e :=
  matched_iff check_1194d1dd4b28_26 e
example : tests check_1194d1dd4b28_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第六条（节选）　乡镇人民代表大会举行会议时，选举主席团，由主席团主持本次会议，
明示承办与办理环节
-/
def check_42ec4a660a56_6 : Rule :=
  ⟨"乡镇人民代表大会举行会议时，选举主席团，", false, .presidium, "主席团", .operation, "主持本次会议"⟩
theorem rule_42ec4a660a56_6 (e : Evidence) :
    review check_42ec4a660a56_6 e = .matched ↔ confirmed check_42ec4a660a56_6 e :=
  matched_iff check_42ec4a660a56_6 e
example : tests check_42ec4a660a56_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十四条（节选）　乡镇人民代表大会主席、副主席辞去代表职务的请求被接受的，其主席、副主席的职务相应终止，由主席团予以公告。
明示承办与办理环节
-/
def check_42ec4a660a56_34 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席辞去代表职务的请求被接受的，其主席、副主席的职务相应终止，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_42ec4a660a56_34 (e : Evidence) :
    review check_42ec4a660a56_34 e = .matched ↔ confirmed check_42ec4a660a56_34 e :=
  matched_iff check_42ec4a660a56_34 e
example : tests check_42ec4a660a56_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十六条（节选）　代表资格审查委员会组成人员名单通过后，由主席团予以公告，
明示承办与办理环节
-/
def check_42ec4a660a56_36 : Rule :=
  ⟨"代表资格审查委员会组成人员名单通过后，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_42ec4a660a56_36 (e : Evidence) :
    review check_42ec4a660a56_36 e = .matched ↔ confirmed check_42ec4a660a56_36 e :=
  matched_iff check_42ec4a660a56_36 e
example : tests check_42ec4a660a56_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十八条（节选）　补选的乡镇人民代表大会代表依照本条规定进行代表资格审查后，由主席团公布代表名单。
明示承办与办理环节
-/
def check_42ec4a660a56_38 : Rule :=
  ⟨"补选的乡镇人民代表大会代表依照本条规定进行代表资格审查后，", false, .presidium, "主席团", .publication, "公布代表名单"⟩
theorem rule_42ec4a660a56_38 (e : Evidence) :
    review check_42ec4a660a56_38 e = .matched ↔ confirmed check_42ec4a660a56_38 e :=
  matched_iff check_42ec4a660a56_38 e
example : tests check_42ec4a660a56_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第五条（节选）　代表在省人民代表大会会议期间提出的建议、批评和意见，由省人民代表大会受理，
明示承办与办理环节
-/
def check_78973d791531_5 : Rule :=
  ⟨"代表在省人民代表大会会议期间提出的建议、批评和意见，", false, .assembly, "省人民代表大会", .operation, "受理"⟩
theorem rule_78973d791531_5 (e : Evidence) :
    review check_78973d791531_5 e = .matched ↔ confirmed check_78973d791531_5 e :=
  matched_iff check_78973d791531_5 e
example : tests check_78973d791531_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十九条（节选）　在常务委员会接受省人民检察院检察长的辞职后，由省人民检察院报经最高人民检察院检察长提请全国人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_6b30b4b9e108_19 : Rule :=
  ⟨"在常务委员会接受省人民检察院检察长的辞职后，", false, .procuratorate, "省人民检察院", .submission, "报经最高人民检察院检察长提请全国人民代表大会常务委员会批准"⟩
theorem rule_6b30b4b9e108_19 (e : Evidence) :
    review check_6b30b4b9e108_19 e = .matched ↔ confirmed check_6b30b4b9e108_19 e :=
  matched_iff check_6b30b4b9e108_19 e
example : tests check_6b30b4b9e108_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第十三条（节选）　常务委员会组成人员的缺席情况，在当次会议上通报，并由常务委员会办事机构通报其所在单位和有关部门；
明示承办与办理环节
-/
def check_6c4c3da238b9_13 : Rule :=
  ⟨"常务委员会组成人员的缺席情况，在当次会议上通报，并", false, .agency, "常务委员会办事机构", .publication, "通报其所在单位和有关部门"⟩
theorem rule_6c4c3da238b9_13 (e : Evidence) :
    review check_6c4c3da238b9_13 e = .matched ↔ confirmed check_6c4c3da238b9_13 e :=
  matched_iff check_6c4c3da238b9_13 e
example : tests check_6c4c3da238b9_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_af71b7de1f3a_3 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_af71b7de1f3a_3 (e : Evidence) :
    review check_af71b7de1f3a_3 e = .matched ↔ confirmed check_af71b7de1f3a_3 e :=
  matched_iff check_af71b7de1f3a_3 e
example : tests check_af71b7de1f3a_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第十条（节选）　省人民代表大会预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_af71b7de1f3a_10 : Rule :=
  ⟨"省人民代表大会预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_af71b7de1f3a_10 (e : Evidence) :
    review check_af71b7de1f3a_10 e = .matched ↔ confirmed check_af71b7de1f3a_10 e :=
  matched_iff check_af71b7de1f3a_10 e
example : tests check_af71b7de1f3a_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十九条（节选）　各项工作报告经各代表团审议后，由会议作出相应的决议。
明示承办与办理环节
-/
def check_af71b7de1f3a_29 : Rule :=
  ⟨"各项工作报告经各代表团审议后，", false, .meeting, "会议", .decision, "作出相应的决议"⟩
theorem rule_af71b7de1f3a_29 (e : Evidence) :
    review check_af71b7de1f3a_29 e = .matched ↔ confirmed check_af71b7de1f3a_29 e :=
  matched_iff check_af71b7de1f3a_29 e
example : tests check_af71b7de1f3a_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第五十八条（节选）　省人民代表大会会议表决议案和其他事项，采用按电子表决器方式或者其他方式，由主席团决定。
明示承办与办理环节
-/
def check_af71b7de1f3a_58 : Rule :=
  ⟨"省人民代表大会会议表决议案和其他事项，采用按电子表决器方式或者其他方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_af71b7de1f3a_58 (e : Evidence) :
    review check_af71b7de1f3a_58 e = .matched ↔ confirmed check_af71b7de1f3a_58 e :=
  matched_iff check_af71b7de1f3a_58 e
example : tests check_af71b7de1f3a_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第六十条（节选）　本规则由省人民代表大会主席团解释；
明示承办与办理环节
-/
def check_af71b7de1f3a_60 : Rule :=
  ⟨"本规则", false, .presidium, "省人民代表大会主席团", .response, "解释"⟩
theorem rule_af71b7de1f3a_60 (e : Evidence) :
    review check_af71b7de1f3a_60 e = .matched ↔ confirmed check_af71b7de1f3a_60 e :=
  matched_iff check_af71b7de1f3a_60 e
example : tests check_af71b7de1f3a_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十七条（节选）　募捐人违反本条例第十一条规定，接受募捐财产不开具捐赠专用收据的，由县级以上人民政府民政部门依法处理。
明示承办与办理环节
-/
def check_34028403cd11_37 : Rule :=
  ⟨"募捐人违反本条例第十一条规定，接受募捐财产不开具捐赠专用收据的，", false, .department, "县级以上人民政府民政部门", .response, "依法处理"⟩
theorem rule_34028403cd11_37 (e : Evidence) :
    review check_34028403cd11_37 e = .matched ↔ confirmed check_34028403cd11_37 e :=
  matched_iff check_34028403cd11_37 e
example : tests check_34028403cd11_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第六十条（节选）　撤职案提请人民代表大会常务委员会全体会议表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发全体会议。
明示承办与办理环节
-/
def check_937e2cef25da_60 : Rule :=
  ⟨"撤职案提请人民代表大会常务委员会全体会议表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，", false, .meeting, "主任会议", .decision, "决定印发全体会议"⟩
theorem rule_937e2cef25da_60 (e : Evidence) :
    review check_937e2cef25da_60 e = .matched ↔ confirmed check_937e2cef25da_60 e :=
  matched_iff check_937e2cef25da_60 e
example : tests check_937e2cef25da_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十四条（节选）　县级人民代表大会常务委员会组成人员的代表职务被罢免的，其常务委员会组成人员的职务相应撤销，由常务委员会予以公告。
明示承办与办理环节
-/
def check_27397d0c188a_44 : Rule :=
  ⟨"县级人民代表大会常务委员会组成人员的代表职务被罢免的，其常务委员会组成人员的职务相应撤销，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_27397d0c188a_44 (e : Evidence) :
    review check_27397d0c188a_44 e = .matched ↔ confirmed check_27397d0c188a_44 e :=
  matched_iff check_27397d0c188a_44 e
example : tests check_27397d0c188a_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十五条（节选）　县级人民代表大会常务委员会组成人员辞去代表职务的请求被接受的，其常务委员会组成人员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_27397d0c188a_45 : Rule :=
  ⟨"县级人民代表大会常务委员会组成人员辞去代表职务的请求被接受的，其常务委员会组成人员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_27397d0c188a_45 (e : Evidence) :
    review check_27397d0c188a_45 e = .matched ↔ confirmed check_27397d0c188a_45 e :=
  matched_iff check_27397d0c188a_45 e
example : tests check_27397d0c188a_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第十三条（节选）　其中，县级人民政府所在地的镇的土地利用总体规划由省人民政府批准，
明示承办与办理环节
-/
def check_7d17c1adf523_13 : Rule :=
  ⟨"其中，县级人民政府所在地的镇的土地利用总体规划", false, .government, "省人民政府", .approval, "批准"⟩
theorem rule_7d17c1adf523_13 (e : Evidence) :
    review check_7d17c1adf523_13 e = .matched ↔ confirmed check_7d17c1adf523_13 e :=
  matched_iff check_7d17c1adf523_13 e
example : tests check_7d17c1adf523_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十四条（节选）　省人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_fc8a9b27dd84_34 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_fc8a9b27dd84_34 (e : Evidence) :
    review check_fc8a9b27dd84_34 e = .matched ↔ confirmed check_fc8a9b27dd84_34 e :=
  matched_iff check_fc8a9b27dd84_34 e
example : tests check_fc8a9b27dd84_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第三十六条（节选）　常务委员会法制工作委员会会同有关专门委员会研究拟订地方性法规解释草案，由主任会议提请常务委员会审议。
明示承办与办理环节
-/
def check_fc8a9b27dd84_36 : Rule :=
  ⟨"常务委员会法制工作委员会会同有关专门委员会研究拟订地方性法规解释草案，", false, .meeting, "主任会议", .submission, "提请常务委员会审议"⟩
theorem rule_fc8a9b27dd84_36 (e : Evidence) :
    review check_fc8a9b27dd84_36 e = .matched ↔ confirmed check_fc8a9b27dd84_36 e :=
  matched_iff check_fc8a9b27dd84_36 e
example : tests check_fc8a9b27dd84_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十八条（节选）　违反本条例第十条、第十一条规定，土地使用者不缴纳划拨土地使用权出让金或者土地收益的，由县级以上人民政府自然资源部门责令限期缴纳，
明示承办与办理环节
-/
def check_76d5e200440f_18 : Rule :=
  ⟨"违反本条例第十条、第十一条规定，土地使用者不缴纳划拨土地使用权出让金或者土地收益的，", false, .department, "县级以上人民政府自然资源部门", .order, "责令限期缴纳"⟩
theorem rule_76d5e200440f_18 (e : Evidence) :
    review check_76d5e200440f_18 e = .matched ↔ confirmed check_76d5e200440f_18 e :=
  matched_iff check_76d5e200440f_18 e
example : tests check_76d5e200440f_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第十六条（节选）　在受益县（市、区）或者其他县（市、区）安置的，由共同的上级人民政府组织迁出地和安置地县级人民政府签订协议，
明示承办与办理环节
-/
def check_154248f7cd84_16 : Rule :=
  ⟨"在受益县（市、区）或者其他县（市、区）安置的，", false, .government, "共同的上级人民政府", .operation, "组织迁出地和安置地县级人民政府签订协议"⟩
theorem rule_154248f7cd84_16 (e : Evidence) :
    review check_154248f7cd84_16 e = .matched ↔ confirmed check_154248f7cd84_16 e :=
  matched_iff check_154248f7cd84_16 e
example : tests check_154248f7cd84_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第四十条（节选）　库区的排渍费、高扬程提灌站的运行费，由县级以上人民政府督促项目法人和有关单位从大中型水库发电、大中型水库其他收益中解决。
明示承办与办理环节
-/
def check_154248f7cd84_40 : Rule :=
  ⟨"库区的排渍费、高扬程提灌站的运行费，", false, .government, "县级以上人民政府", .supervision, "督促项目法人和有关单位从大中型水库发电、大中型水库其他收益中解决"⟩
theorem rule_154248f7cd84_40 (e : Evidence) :
    review check_154248f7cd84_40 e = .matched ↔ confirmed check_154248f7cd84_40 e :=
  matched_iff check_154248f7cd84_40 e
example : tests check_154248f7cd84_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第六条（节选）　公路及其附属设施用地，由公路管理机构提出申请，
明示承办与办理环节
-/
def check_34628f8b2e6d_6 : Rule :=
  ⟨"公路及其附属设施用地，", false, .agency, "公路管理机构", .drafting, "提出申请"⟩
theorem rule_34628f8b2e6d_6 (e : Evidence) :
    review check_34628f8b2e6d_6 e = .matched ↔ confirmed check_34628f8b2e6d_6 e :=
  matched_iff check_34628f8b2e6d_6 e
example : tests check_34628f8b2e6d_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第四十一条（节选）　违反本办法第十九条第一款规定，用人单位和职业中介机构对劳动者就业给予不平等待遇的，由县级以上人民政府人力资源和社会保障行政部门责令改正；
明示承办与办理环节
-/
def check_af64e3cfc67c_41 : Rule :=
  ⟨"违反本办法第十九条第一款规定，用人单位和职业中介机构对劳动者就业给予不平等待遇的，", false, .department, "县级以上人民政府人力资源和社会保障行政部门", .order, "责令改正"⟩
theorem rule_af64e3cfc67c_41 (e : Evidence) :
    review check_af64e3cfc67c_41 e = .matched ↔ confirmed check_af64e3cfc67c_41 e :=
  matched_iff check_af64e3cfc67c_41 e
example : tests check_af64e3cfc67c_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十二条（节选）　违反本办法第十六条第一款规定，应当公开招标而未公开招标的，招标结果无效，由项目审批部门责令限期改正，
明示承办与办理环节
-/
def check_4067b4996b07_42 : Rule :=
  ⟨"违反本办法第十六条第一款规定，应当公开招标而未公开招标的，招标结果无效，", false, .department, "项目审批部门", .order, "责令限期改正"⟩
theorem rule_4067b4996b07_42 (e : Evidence) :
    review check_4067b4996b07_42 e = .matched ↔ confirmed check_4067b4996b07_42 e :=
  matched_iff check_4067b4996b07_42 e
example : tests check_4067b4996b07_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十三条（节选）　由矿山安全生产监督管理部门责令停止施工。
明示承办与办理环节
-/
def check_fd41d37ee818_23 : Rule :=
  ⟨"", false, .department, "矿山安全生产监督管理部门", .order, "责令停止施工"⟩
theorem rule_fd41d37ee818_23 (e : Evidence) :
    review check_fd41d37ee818_23 e = .matched ↔ confirmed check_fd41d37ee818_23 e :=
  matched_iff check_fd41d37ee818_23 e
example : tests check_fd41d37ee818_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十四条（节选）　逾期仍不具备安全生产条件的，由矿山安全生产监督管理部门提请县级以上人民政府决定责令停产整顿或者由有关主管部门吊销其《采矿许可证》和营业执照。
明示承办与办理环节
-/
def check_fd41d37ee818_24 : Rule :=
  ⟨"逾期仍不具备安全生产条件的，", false, .department, "矿山安全生产监督管理部门", .submission, "提请县级以上人民政府决定责令停产整顿或者由有关主管部门吊销其《采矿许可证》和营业执照"⟩
theorem rule_fd41d37ee818_24 (e : Evidence) :
    review check_fd41d37ee818_24 e = .matched ↔ confirmed check_fd41d37ee818_24 e :=
  matched_iff check_fd41d37ee818_24 e
example : tests check_fd41d37ee818_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十五条（节选）　矿山企业存在严重事故隐患收到《安全监督指令书》后，逾期仍不具备安全生产条件的，由矿山安全生产监督管理部门提请县级以上人民政府决定责令停产整顿。
明示承办与办理环节
-/
def check_fd41d37ee818_25 : Rule :=
  ⟨"矿山企业存在严重事故隐患收到《安全监督指令书》后，逾期仍不具备安全生产条件的，", false, .department, "矿山安全生产监督管理部门", .submission, "提请县级以上人民政府决定责令停产整顿"⟩
theorem rule_fd41d37ee818_25 (e : Evidence) :
    review check_fd41d37ee818_25 e = .matched ↔ confirmed check_fd41d37ee818_25 e :=
  matched_iff check_fd41d37ee818_25 e
example : tests check_fd41d37ee818_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十六条（节选）　违反本办法规定，有关单位未落实对老年人优待服务的，由其主管部门责令改正、通报批评，
明示承办与办理环节
-/
def check_7771e2965c12_36 : Rule :=
  ⟨"违反本办法规定，有关单位未落实对老年人优待服务的，", false, .department, "其主管部门", .order, "责令改正、通报批评"⟩
theorem rule_7771e2965c12_36 (e : Evidence) :
    review check_7771e2965c12_36 e = .matched ↔ confirmed check_7771e2965c12_36 e :=
  matched_iff check_7771e2965c12_36 e
example : tests check_7771e2965c12_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第二十五条（节选）　公民、法人或者其他组织在申报非物质文化遗产代表性项目、保护单位或者代表性传承人的过程中弄虚作假的，由县级以上人民政府文化主管部门取消其参评资格；
明示承办与办理环节
-/
def check_026da5afed9f_25 : Rule :=
  ⟨"公民、法人或者其他组织在申报非物质文化遗产代表性项目、保护单位或者代表性传承人的过程中弄虚作假的，", false, .department, "县级以上人民政府文化主管部门", .response, "取消其参评资格"⟩
theorem rule_026da5afed9f_25 (e : Evidence) :
    review check_026da5afed9f_25 e = .matched ↔ confirmed check_026da5afed9f_25 e :=
  matched_iff check_026da5afed9f_25 e
example : tests check_026da5afed9f_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三十三条（节选）　被审计单位违反审计法律、法规的规定，转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与财政、财务收支有关的资料的，由审计机关责令改正，
明示承办与办理环节
-/
def check_eea4adf1c38c_33 : Rule :=
  ⟨"被审计单位违反审计法律、法规的规定，转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与财政、财务收支有关的资料的，", false, .body, "审计机关", .order, "责令改正"⟩
theorem rule_eea4adf1c38c_33 (e : Evidence) :
    review check_eea4adf1c38c_33 e = .matched ↔ confirmed check_eea4adf1c38c_33 e :=
  matched_iff check_eea4adf1c38c_33 e
example : tests check_eea4adf1c38c_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十二条（节选）　体格检查工作人员、政治审查工作人员在被抽调参加征兵工作期间，其工资、奖金和福利待遇不变，由原单位负责。
明示承办与办理环节
-/
def check_aee67845f267_22 : Rule :=
  ⟨"体格检查工作人员、政治审查工作人员在被抽调参加征兵工作期间，其工资、奖金和福利待遇不变，", false, .unit, "原单位", .operation, "负责"⟩
theorem rule_aee67845f267_22 (e : Evidence) :
    review check_aee67845f267_22 e = .matched ↔ confirmed check_aee67845f267_22 e :=
  matched_iff check_aee67845f267_22 e
example : tests check_aee67845f267_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十七条（节选）　新兵交接前所需费用由所在地征兵办公室负责；
明示承办与办理环节
-/
def check_aee67845f267_27 : Rule :=
  ⟨"新兵交接前所需费用", false, .office, "所在地征兵办公室", .operation, "负责"⟩
theorem rule_aee67845f267_27 (e : Evidence) :
    review check_aee67845f267_27 e = .matched ↔ confirmed check_aee67845f267_27 e :=
  matched_iff check_aee67845f267_27 e
example : tests check_aee67845f267_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十二条（节选）　对已有的影响文物保护单位历史风貌的建筑物或者构筑物，由当地人民政府组织改建或者搬迁。
明示承办与办理环节
-/
def check_62f449e0197c_12 : Rule :=
  ⟨"对已有的影响文物保护单位历史风貌的建筑物或者构筑物，", false, .government, "当地人民政府", .operation, "组织改建或者搬迁"⟩
theorem rule_62f449e0197c_12 (e : Evidence) :
    review check_62f449e0197c_12 e = .matched ↔ confirmed check_62f449e0197c_12 e :=
  matched_iff check_62f449e0197c_12 e
example : tests check_62f449e0197c_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二十八条（节选）　违反本条例第二十四条规定，占用耕地建窑或者在耕地上取土生产粘土砖的，由县级以上人民政府自然资源管理部门依法处理。
明示承办与办理环节
-/
def check_3c67da2c6372_28 : Rule :=
  ⟨"违反本条例第二十四条规定，占用耕地建窑或者在耕地上取土生产粘土砖的，", false, .department, "县级以上人民政府自然资源管理部门", .response, "依法处理"⟩
theorem rule_3c67da2c6372_28 (e : Evidence) :
    review check_3c67da2c6372_28 e = .matched ↔ confirmed check_3c67da2c6372_28 e :=
  matched_iff check_3c67da2c6372_28 e
example : tests check_3c67da2c6372_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第二十二条（节选）　违反本条例第九条第二款规定的，由县级以上人民政府林业行政主管部门责令停止采集、生产，
明示承办与办理环节
-/
def check_476285bee129_22 : Rule :=
  ⟨"违反本条例第九条第二款规定的，", false, .department, "县级以上人民政府林业行政主管部门", .order, "责令停止采集、生产"⟩
theorem rule_476285bee129_22 (e : Evidence) :
    review check_476285bee129_22 e = .matched ↔ confirmed check_476285bee129_22 e :=
  matched_iff check_476285bee129_22 e
example : tests check_476285bee129_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第十五条（节选）　水利工程确需调整原有功能的，水利工程所有者或者管理者应当进行技术论证，征求利害关系人意见，由有管辖权的水行政主管部门审查批准。
明示承办与办理环节
-/
def check_d4af416641b6_15 : Rule :=
  ⟨"水利工程确需调整原有功能的，水利工程所有者或者管理者应当进行技术论证，征求利害关系人意见，", false, .department, "有管辖权的水行政主管部门", .approval, "审查批准"⟩
theorem rule_d4af416641b6_15 (e : Evidence) :
    review check_d4af416641b6_15 e = .matched ↔ confirmed check_d4af416641b6_15 e :=
  matched_iff check_d4af416641b6_15 e
example : tests check_d4af416641b6_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二十六条（节选）　违反本条例第十八条第三款规定，擅自移动、破坏水利工程界桩、公告牌、警示标志等标识的，由县级以上人民政府水行政主管部门责令停止违法行为、限期恢复原状或者赔偿损失。
明示承办与办理环节
-/
def check_d4af416641b6_26 : Rule :=
  ⟨"违反本条例第十八条第三款规定，擅自移动、破坏水利工程界桩、公告牌、警示标志等标识的，", false, .department, "县级以上人民政府水行政主管部门", .order, "责令停止违法行为、限期恢复原状或者赔偿损失"⟩
theorem rule_d4af416641b6_26 (e : Evidence) :
    review check_d4af416641b6_26 e = .matched ↔ confirmed check_d4af416641b6_26 e :=
  matched_iff check_d4af416641b6_26 e
example : tests check_d4af416641b6_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第五十条（节选）　本条例规定的行政处罚，在洞庭湖实行生态环境保护综合行政执法的区域，由综合行政执法机构实施；
明示承办与办理环节
-/
def check_d5d34d1941fb_50 : Rule :=
  ⟨"本条例规定的行政处罚，在洞庭湖实行生态环境保护综合行政执法的区域，", false, .agency, "综合行政执法机构", .operation, "实施"⟩
theorem rule_d5d34d1941fb_50 (e : Evidence) :
    review check_d5d34d1941fb_50 e = .matched ↔ confirmed check_d5d34d1941fb_50 e :=
  matched_iff check_d5d34d1941fb_50 e
example : tests check_d5d34d1941fb_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第三十条（节选）　经整顿仍不具备相应条件的，由有关部门提请人民政府予以取缔。
明示承办与办理环节
-/
def check_f34796336f02_30 : Rule :=
  ⟨"经整顿仍不具备相应条件的，", false, .department, "有关部门", .submission, "提请人民政府予以取缔"⟩
theorem rule_f34796336f02_30 (e : Evidence) :
    review check_f34796336f02_30 e = .matched ↔ confirmed check_f34796336f02_30 e :=
  matched_iff check_f34796336f02_30 e
example : tests check_f34796336f02_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第二十条（节选）　社会科学普及基地不按照社会科学普及规划开展科普活动的,由同级人民政府责令改正。
明示承办与办理环节
-/
def check_2944a0f4e6bb_20 : Rule :=
  ⟨"社会科学普及基地不按照社会科学普及规划开展科普活动的,", false, .government, "同级人民政府", .order, "责令改正"⟩
theorem rule_2944a0f4e6bb_20 (e : Evidence) :
    review check_2944a0f4e6bb_20 e = .matched ↔ confirmed check_2944a0f4e6bb_20 e :=
  matched_iff check_2944a0f4e6bb_20 e
example : tests check_2944a0f4e6bb_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第二条（节选）　本款所指部分地区的具体范围由省人民政府确定。
明示承办与办理环节
-/
def check_e14b7212c4f1_2 : Rule :=
  ⟨"本款所指部分地区的具体范围", false, .government, "省人民政府", .decision, "确定"⟩
theorem rule_e14b7212c4f1_2 (e : Evidence) :
    review check_e14b7212c4f1_2 e = .matched ↔ confirmed check_e14b7212c4f1_2 e :=
  matched_iff check_e14b7212c4f1_2 e
example : tests check_e14b7212c4f1_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第五条（节选）　绿心村庄规划由乡（镇）人民政府依据绿心规划组织编制，
明示承办与办理环节
-/
def check_a82c2c0dc2e1_5 : Rule :=
  ⟨"绿心村庄规划", false, .organization, "乡（镇）人民政府依据绿心规划组织", .drafting, "编制"⟩
theorem rule_a82c2c0dc2e1_5 (e : Evidence) :
    review check_a82c2c0dc2e1_5 e = .matched ↔ confirmed check_a82c2c0dc2e1_5 e :=
  matched_iff check_a82c2c0dc2e1_5 e
example : tests check_a82c2c0dc2e1_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第九条（节选）　乡（镇）、村饮用水水源地，由所在地乡（镇）人民政府提出意见，
明示承办与办理环节
-/
def check_f37370784f9c_9 : Rule :=
  ⟨"乡（镇）、村饮用水水源地，", false, .government, "所在地乡（镇）人民政府", .drafting, "提出意见"⟩
theorem rule_f37370784f9c_9 (e : Evidence) :
    review check_f37370784f9c_9 e = .matched ↔ confirmed check_f37370784f9c_9 e :=
  matched_iff check_f37370784f9c_9 e
example : tests check_f37370784f9c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
