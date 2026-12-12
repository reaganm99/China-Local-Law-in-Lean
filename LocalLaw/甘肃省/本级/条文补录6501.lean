import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十九条（节选）　申请在敦煌莫高窟保护范围内从事经营活动的单位和个人，应当事先征得敦煌莫高窟保护管理机构的同意后，由敦煌市人民政府有关部门办理相关手续。
明示承办与办理环节
-/
def check_5c4892e7d977_29 : Rule :=
  ⟨"申请在敦煌莫高窟保护范围内从事经营活动的单位和个人，应当事先征得敦煌莫高窟保护管理机构的同意后，", false, .department, "敦煌市人民政府有关部门", .operation, "办理相关手续"⟩
theorem rule_5c4892e7d977_29 (e : Evidence) :
    review check_5c4892e7d977_29 e = .matched ↔ confirmed check_5c4892e7d977_29 e :=
  matched_iff check_5c4892e7d977_29 e
example : tests check_5c4892e7d977_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十六条（节选）　违反本条例规定，造成敦煌莫高窟文物及其环境污染的，由敦煌市人民政府环境保护行政部门责令限期治理并依照有关法律、法规的规定给予处罚。
明示承办与办理环节
-/
def check_5c4892e7d977_36 : Rule :=
  ⟨"违反本条例规定，造成敦煌莫高窟文物及其环境污染的，", false, .department, "敦煌市人民政府环境保护行政部门", .order, "责令限期治理并依照有关法律、法规的规定给予处罚"⟩
theorem rule_5c4892e7d977_36 (e : Evidence) :
    review check_5c4892e7d977_36 e = .matched ↔ confirmed check_5c4892e7d977_36 e :=
  matched_iff check_5c4892e7d977_36 e
example : tests check_5c4892e7d977_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十八条（节选）　违反本条例第二十七条规定的，由省文物行政部门责令停止复制，
明示承办与办理环节
-/
def check_5c4892e7d977_38 : Rule :=
  ⟨"违反本条例第二十七条规定的，", false, .department, "省文物行政部门", .order, "责令停止复制"⟩
theorem rule_5c4892e7d977_38 (e : Evidence) :
    review check_5c4892e7d977_38 e = .matched ↔ confirmed check_5c4892e7d977_38 e :=
  matched_iff check_5c4892e7d977_38 e
example : tests check_5c4892e7d977_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第四十条（节选）　本条例实施中的具体应用问题，由省文物行政部门负责解释。
明示承办与办理环节
-/
def check_5c4892e7d977_40 : Rule :=
  ⟨"本条例实施中的具体应用问题，", false, .department, "省文物行政部门", .response, "负责解释"⟩
theorem rule_5c4892e7d977_40 (e : Evidence) :
    review check_5c4892e7d977_40 e = .matched ↔ confirmed check_5c4892e7d977_40 e :=
  matched_iff check_5c4892e7d977_40 e
example : tests check_5c4892e7d977_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十一条（节选）　由主席团主持本次乡镇人民代表大会会议，
明示承办与办理环节
-/
def check_1c91a4cc3275_11 : Rule :=
  ⟨"", false, .presidium, "主席团", .operation, "主持本次乡镇人民代表大会会议"⟩
theorem rule_1c91a4cc3275_11 (e : Evidence) :
    review check_1c91a4cc3275_11 e = .matched ↔ confirmed check_1c91a4cc3275_11 e :=
  matched_iff check_1c91a4cc3275_11 e
example : tests check_1c91a4cc3275_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十七条（节选）　乡镇人民代表大会每次会议前举行预备会议，由乡镇人民代表大会主席团主持。
明示承办与办理环节
-/
def check_1c91a4cc3275_17 : Rule :=
  ⟨"乡镇人民代表大会每次会议前举行预备会议，", false, .presidium, "乡镇人民代表大会主席团", .operation, "主持"⟩
theorem rule_1c91a4cc3275_17 (e : Evidence) :
    review check_1c91a4cc3275_17 e = .matched ↔ confirmed check_1c91a4cc3275_17 e :=
  matched_iff check_1c91a4cc3275_17 e
example : tests check_1c91a4cc3275_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三十五条（节选）　在主席团会议上提出的申辩意见或者书面提出的申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_1c91a4cc3275_35 : Rule :=
  ⟨"在主席团会议上提出的申辩意见或者书面提出的申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_1c91a4cc3275_35 (e : Evidence) :
    review check_1c91a4cc3275_35 e = .matched ↔ confirmed check_1c91a4cc3275_35 e :=
  matched_iff check_1c91a4cc3275_35 e
example : tests check_1c91a4cc3275_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十八条（节选）　代表资格审查委员会的组成人员在任期内需要调整的，由主席团提请乡镇人民代表大会通过。
明示承办与办理环节
-/
def check_1c91a4cc3275_48 : Rule :=
  ⟨"代表资格审查委员会的组成人员在任期内需要调整的，", false, .presidium, "主席团", .submission, "提请乡镇人民代表大会通过"⟩
theorem rule_1c91a4cc3275_48 (e : Evidence) :
    review check_1c91a4cc3275_48 e = .matched ↔ confirmed check_1c91a4cc3275_48 e :=
  matched_iff check_1c91a4cc3275_48 e
example : tests check_1c91a4cc3275_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第五十条（节选）　补选产生的乡镇人民代表大会代表依照本条规定进行代表资格审查后，由主席团公布代表名单。
明示承办与办理环节
-/
def check_1c91a4cc3275_50 : Rule :=
  ⟨"补选产生的乡镇人民代表大会代表依照本条规定进行代表资格审查后，", false, .presidium, "主席团", .publication, "公布代表名单"⟩
theorem rule_1c91a4cc3275_50 (e : Evidence) :
    review check_1c91a4cc3275_50 e = .matched ↔ confirmed check_1c91a4cc3275_50 e :=
  matched_iff check_1c91a4cc3275_50 e
example : tests check_1c91a4cc3275_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第五十一条（节选）　代表资格终止的，由乡镇人民代表大会予以公告。
明示承办与办理环节
-/
def check_1c91a4cc3275_51 : Rule :=
  ⟨"代表资格终止的，", false, .assembly, "乡镇人民代表大会", .publication, "予以公告"⟩
theorem rule_1c91a4cc3275_51 (e : Evidence) :
    review check_1c91a4cc3275_51 e = .matched ↔ confirmed check_1c91a4cc3275_51 e :=
  matched_iff check_1c91a4cc3275_51 e
example : tests check_1c91a4cc3275_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_12b985e4e692_5 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_12b985e4e692_5 (e : Evidence) :
    review check_12b985e4e692_5 e = .matched ↔ confirmed check_12b985e4e692_5 e :=
  matched_iff check_12b985e4e692_5 e
example : tests check_12b985e4e692_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_12b985e4e692_10 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_12b985e4e692_10 (e : Evidence) :
    review check_12b985e4e692_10 e = .matched ↔ confirmed check_12b985e4e692_10 e :=
  matched_iff check_12b985e4e692_10 e
example : tests check_12b985e4e692_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十九条（节选）　选举结果，由会议主持人当场宣布。
明示承办与办理环节
-/
def check_12b985e4e692_39 : Rule :=
  ⟨"选举结果，", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_12b985e4e692_39 (e : Evidence) :
    review check_12b985e4e692_39 e = .matched ↔ confirmed check_12b985e4e692_39 e :=
  matched_iff check_12b985e4e692_39 e
example : tests check_12b985e4e692_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十四条（节选）　或者由主席团提出建议，
明示承办与办理环节
-/
def check_12b985e4e692_44 : Rule :=
  ⟨"或者", false, .presidium, "主席团", .drafting, "提出建议"⟩
theorem rule_12b985e4e692_44 (e : Evidence) :
    review check_12b985e4e692_44 e = .matched ↔ confirmed check_12b985e4e692_44 e :=
  matched_iff check_12b985e4e692_44 e
example : tests check_12b985e4e692_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十五条（节选）　罢免案提交省人民代表大会全体会议表决以前，被提出罢免的人员有权在主席团会议或者省人民代表大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_12b985e4e692_45 : Rule :=
  ⟨"罢免案提交省人民代表大会全体会议表决以前，被提出罢免的人员有权在主席团会议或者省人民代表大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_12b985e4e692_45 (e : Evidence) :
    review check_12b985e4e692_45 e = .matched ↔ confirmed check_12b985e4e692_45 e :=
  matched_iff check_12b985e4e692_45 e
example : tests check_12b985e4e692_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十七条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_12b985e4e692_47 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_12b985e4e692_47 (e : Evidence) :
    review check_12b985e4e692_47 e = .matched ↔ confirmed check_12b985e4e692_47 e :=
  matched_iff check_12b985e4e692_47 e
example : tests check_12b985e4e692_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第二十七条（节选）　科技人员所属单位违反本条例规定，未依法或者依约定对完成和转化职务科技成果做出重要贡献的科技人员给予奖励和报酬的，由该单位主管部门责令限期改正；
明示承办与办理环节
-/
def check_b231509666f4_27 : Rule :=
  ⟨"科技人员所属单位违反本条例规定，未依法或者依约定对完成和转化职务科技成果做出重要贡献的科技人员给予奖励和报酬的，", false, .department, "该单位主管部门", .order, "责令限期改正"⟩
theorem rule_b231509666f4_27 (e : Evidence) :
    review check_b231509666f4_27 e = .matched ↔ confirmed check_b231509666f4_27 e :=
  matched_iff check_b231509666f4_27 e
example : tests check_b231509666f4_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十条（节选）　必要时，由上一级人民政府协调解决。
明示承办与办理环节
-/
def check_85b302223cfa_30 : Rule :=
  ⟨"必要时，", false, .government, "上一级人民政府", .response, "协调解决"⟩
theorem rule_85b302223cfa_30 (e : Evidence) :
    review check_85b302223cfa_30 e = .matched ↔ confirmed check_85b302223cfa_30 e :=
  matched_iff check_85b302223cfa_30 e
example : tests check_85b302223cfa_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第四十九条（节选）　对不符合扶贫条件并因此骗取扶贫对象资格的，由县级人民政府农村扶贫开发主管机构取消其扶贫资格及相关优惠待遇，
明示承办与办理环节
-/
def check_d2f1038df957_49 : Rule :=
  ⟨"对不符合扶贫条件并因此骗取扶贫对象资格的，", false, .agency, "县级人民政府农村扶贫开发主管机构", .response, "取消其扶贫资格及相关优惠待遇"⟩
theorem rule_d2f1038df957_49 (e : Evidence) :
    review check_d2f1038df957_49 e = .matched ↔ confirmed check_d2f1038df957_49 e :=
  matched_iff check_d2f1038df957_49 e
example : tests check_d2f1038df957_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第五十二条（节选）　违反本条例第四十一条规定，农村扶贫项目实施单位及其工作人员虚报、冒领、套取、截留、挤占、挪用农村扶贫资金的，由有关部门责令其改正、退还财物，
明示承办与办理环节
-/
def check_d2f1038df957_52 : Rule :=
  ⟨"违反本条例第四十一条规定，农村扶贫项目实施单位及其工作人员虚报、冒领、套取、截留、挤占、挪用农村扶贫资金的，", false, .department, "有关部门", .order, "责令其改正、退还财物"⟩
theorem rule_d2f1038df957_52 (e : Evidence) :
    review check_d2f1038df957_52 e = .matched ↔ confirmed check_d2f1038df957_52 e :=
  matched_iff check_d2f1038df957_52 e
example : tests check_d2f1038df957_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第三十条（节选）　本条例执行中的具体应用问题，由省工商行政管理部门负责解释。
明示承办与办理环节
-/
def check_997b5354c23e_30 : Rule :=
  ⟨"本条例执行中的具体应用问题，", false, .department, "省工商行政管理部门", .response, "负责解释"⟩
theorem rule_997b5354c23e_30 (e : Evidence) :
    review check_997b5354c23e_30 e = .matched ↔ confirmed check_997b5354c23e_30 e :=
  matched_iff check_997b5354c23e_30 e
example : tests check_997b5354c23e_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第七条（节选）　在县、乡两级换届选举时，省、设区的市、自治州的人民代表大会常务委员会指导本行政区域内县、乡两级人民代表大会代表的选举工作，成立选举工作指导小组及办事机构，选举工作指导小组成员由本级人民代表大会常务委员会决定。
明示承办与办理环节
-/
def check_c41837ddbaee_7 : Rule :=
  ⟨"在县、乡两级换届选举时，省、设区的市、自治州的人民代表大会常务委员会指导本行政区域内县、乡两级人民代表大会代表的选举工作，成立选举工作指导小组及办事机构，选举工作指导小组成员", false, .standing, "本级人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_c41837ddbaee_7 (e : Evidence) :
    review check_c41837ddbaee_7 e = .matched ↔ confirmed check_c41837ddbaee_7 e :=
  matched_iff check_c41837ddbaee_7 e
example : tests check_c41837ddbaee_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十四条（节选）　县级以上的各级人民代表大会常务委员会组成人员和人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_c41837ddbaee_54 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会组成人员和人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_c41837ddbaee_54 (e : Evidence) :
    review check_c41837ddbaee_54 e = .matched ↔ confirmed check_c41837ddbaee_54 e :=
  matched_iff check_c41837ddbaee_54 e
example : tests check_c41837ddbaee_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十九条（节选）　县级以上选举委员会及其工作机构违反选举法规定的，由各该级人民代表大会常务委员会受理；
明示承办与办理环节
-/
def check_c41837ddbaee_59 : Rule :=
  ⟨"县级以上选举委员会及其工作机构违反选举法规定的，", false, .standing, "各该级人民代表大会常务委员会", .operation, "受理"⟩
theorem rule_c41837ddbaee_59 (e : Evidence) :
    review check_c41837ddbaee_59 e = .matched ↔ confirmed check_c41837ddbaee_59 e :=
  matched_iff check_c41837ddbaee_59 e
example : tests check_c41837ddbaee_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七十八条（节选）　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上口头或者书面提出申辩意见，书面申辩意见由主任会议决定印发常务委员会会议。
明示承办与办理环节
-/
def check_e774851a4655_78 : Rule :=
  ⟨"撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上口头或者书面提出申辩意见，书面申辩意见", false, .meeting, "主任会议", .decision, "决定印发常务委员会会议"⟩
theorem rule_e774851a4655_78 (e : Evidence) :
    review check_e774851a4655_78 e = .matched ↔ confirmed check_e774851a4655_78 e :=
  matched_iff check_e774851a4655_78 e
example : tests check_e774851a4655_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二条（节选）　归侨、侨眷身份由其户籍所在县级以上人民政府侨务部门审核认定。
明示承办与办理环节
-/
def check_0bada2df6129_2 : Rule :=
  ⟨"归侨、侨眷身份", false, .department, "其户籍所在县级以上人民政府侨务部门", .approval, "审核认定"⟩
theorem rule_0bada2df6129_2 (e : Evidence) :
    review check_0bada2df6129_2 e = .matched ↔ confirmed check_0bada2df6129_2 e :=
  matched_iff check_0bada2df6129_2 e
example : tests check_0bada2df6129_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第九条（节选）　用不正当手段取得教师资格或被开除公职的教师，由认定机关取消教师资格。
明示承办与办理环节
-/
def check_3ffcf0a7a46a_9 : Rule :=
  ⟨"用不正当手段取得教师资格或被开除公职的教师，", false, .body, "认定机关", .response, "取消教师资格"⟩
theorem rule_3ffcf0a7a46a_9 (e : Evidence) :
    review check_3ffcf0a7a46a_9 e = .matched ↔ confirmed check_3ffcf0a7a46a_9 e :=
  matched_iff check_3ffcf0a7a46a_9 e
example : tests check_3ffcf0a7a46a_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第五十条（节选）　确需使用自备水源的，应当根据审批管理权限，由相应的县级以上人民政府水行政主管部门审批。
明示承办与办理环节
-/
def check_0c3c655e3f95_50 : Rule :=
  ⟨"确需使用自备水源的，应当根据审批管理权限，", false, .department, "相应的县级以上人民政府水行政主管部门", .approval, "审批"⟩
theorem rule_0c3c655e3f95_50 (e : Evidence) :
    review check_0c3c655e3f95_50 e = .matched ↔ confirmed check_0c3c655e3f95_50 e :=
  matched_iff check_0c3c655e3f95_50 e
example : tests check_0c3c655e3f95_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第五十六条（节选）　违反本条例规定，职业中介机构扣押劳动者居民身份证等证件的，由人力资源和社会保障部门责令限期退还劳动者，
明示承办与办理环节
-/
def check_dfe0c77d9a1e_56 : Rule :=
  ⟨"违反本条例规定，职业中介机构扣押劳动者居民身份证等证件的，", false, .department, "人力资源和社会保障部门", .order, "责令限期退还劳动者"⟩
theorem rule_dfe0c77d9a1e_56 (e : Evidence) :
    review check_dfe0c77d9a1e_56 e = .matched ↔ confirmed check_dfe0c77d9a1e_56 e :=
  matched_iff check_dfe0c77d9a1e_56 e
example : tests check_dfe0c77d9a1e_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十条（节选）　建设工程设计的投资估算、投资概算应当由承担该项目设计业务的设计单位编制，
明示承办与办理环节
-/
def check_87475d177329_20 : Rule :=
  ⟨"建设工程设计的投资估算、投资概算应当", false, .unit, "承担该项目设计业务的设计单位", .drafting, "编制"⟩
theorem rule_87475d177329_20 (e : Evidence) :
    review check_87475d177329_20 e = .matched ↔ confirmed check_87475d177329_20 e :=
  matched_iff check_87475d177329_20 e
example : tests check_87475d177329_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第七条（节选）　通过审定的林木良种，在推广使用过程中出现不可克服的严重缺陷等情况不宜继续推广、销售的，经原审定委员会审核确认后，撤销审定，由原公告部门发布公告，
明示承办与办理环节
-/
def check_72699bfb0296_7 : Rule :=
  ⟨"通过审定的林木良种，在推广使用过程中出现不可克服的严重缺陷等情况不宜继续推广、销售的，经原审定委员会审核确认后，撤销审定，", false, .department, "原公告部门", .publication, "发布公告"⟩
theorem rule_72699bfb0296_7 (e : Evidence) :
    review check_72699bfb0296_7 e = .matched ↔ confirmed check_72699bfb0296_7 e :=
  matched_iff check_72699bfb0296_7 e
example : tests check_72699bfb0296_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第四十条（节选）　机关、团体、企业事业单位开展民兵、预备役工作的日常性开支和自行组织的民兵、预备役活动所需经费，由本单位解决。
明示承办与办理环节
-/
def check_42a50e4b00ba_40 : Rule :=
  ⟨"机关、团体、企业事业单位开展民兵、预备役工作的日常性开支和自行组织的民兵、预备役活动所需经费，", false, .unit, "本单位", .response, "解决"⟩
theorem rule_42a50e4b00ba_40 (e : Evidence) :
    review check_42a50e4b00ba_40 e = .matched ↔ confirmed check_42a50e4b00ba_40 e :=
  matched_iff check_42a50e4b00ba_40 e
example : tests check_42a50e4b00ba_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第三十七条（节选）　工程设施建设严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位承担；
明示承办与办理环节
-/
def check_e2029201b2bb_37 : Rule :=
  ⟨"工程设施建设严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_e2029201b2bb_37 (e : Evidence) :
    review check_e2029201b2bb_37 e = .matched ↔ confirmed check_e2029201b2bb_37 e :=
  matched_iff check_e2029201b2bb_37 e
example : tests check_e2029201b2bb_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第十三条（节选）　法律援助机构之间因受理申请有异议的，由其共同的上一级司法行政部门确定。
明示承办与办理环节
-/
def check_a6b504e9dcdb_13 : Rule :=
  ⟨"法律援助机构之间因受理申请有异议的，", false, .department, "其共同的上一级司法行政部门", .decision, "确定"⟩
theorem rule_a6b504e9dcdb_13 (e : Evidence) :
    review check_a6b504e9dcdb_13 e = .matched ↔ confirmed check_a6b504e9dcdb_13 e :=
  matched_iff check_a6b504e9dcdb_13 e
example : tests check_a6b504e9dcdb_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第三条（节选）　县（市、区）未设烟草专卖行政机构的，由所在市（州）烟草专卖行政主管部门负责许可发证。
明示承办与办理环节
-/
def check_a0dd52356138_3 : Rule :=
  ⟨"县（市、区）未设烟草专卖行政机构的，", false, .department, "所在市（州）烟草专卖行政主管部门", .operation, "负责许可发证"⟩
theorem rule_a0dd52356138_3 (e : Evidence) :
    review check_a0dd52356138_3 e = .matched ↔ confirmed check_a0dd52356138_3 e :=
  matched_iff check_a0dd52356138_3 e
example : tests check_a0dd52356138_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第八条（节选）　省级、市（州）级、县（市、区）级自然保护区由所在地县级以上人民政府有关自然保护区行政主管部门管理。
明示承办与办理环节
-/
def check_a20a495ffee9_8 : Rule :=
  ⟨"省级、市（州）级、县（市、区）级自然保护区", false, .department, "所在地县级以上人民政府有关自然保护区行政主管部门", .operation, "管理"⟩
theorem rule_a20a495ffee9_8 (e : Evidence) :
    review check_a20a495ffee9_8 e = .matched ↔ confirmed check_a20a495ffee9_8 e :=
  matched_iff check_a20a495ffee9_8 e
example : tests check_a20a495ffee9_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二十九条（节选）　违反本条例规定进行节能评估和审查，或者节能审查未获通过，擅自开工建设或者擅自投入生产、使用的固定资产投资项目，由节能行政主管部门责令停止建设或者停止生产、使用，
明示承办与办理环节
-/
def check_458f84237c09_29 : Rule :=
  ⟨"违反本条例规定进行节能评估和审查，或者节能审查未获通过，擅自开工建设或者擅自投入生产、使用的固定资产投资项目，", false, .department, "节能行政主管部门", .order, "责令停止建设或者停止生产、使用"⟩
theorem rule_458f84237c09_29 (e : Evidence) :
    review check_458f84237c09_29 e = .matched ↔ confirmed check_458f84237c09_29 e :=
  matched_iff check_458f84237c09_29 e
example : tests check_458f84237c09_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第九条（节选）　全省长城保护规划和重要长城段落保护详细规划经国务院文物主管部门同意后，由省人民政府公布实施。
明示承办与办理环节
-/
def check_3652e865cf0c_9 : Rule :=
  ⟨"全省长城保护规划和重要长城段落保护详细规划经国务院文物主管部门同意后，", false, .government, "省人民政府", .publication, "公布实施"⟩
theorem rule_3652e865cf0c_9 (e : Evidence) :
    review check_3652e865cf0c_9 e = .matched ↔ confirmed check_3652e865cf0c_9 e :=
  matched_iff check_3652e865cf0c_9 e
example : tests check_3652e865cf0c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第五十一条（节选）　用人单位违反本条例规定，解除或者终止职工一方协商代表劳动合同的，由人力资源和社会保障行政主管部门责令用人单位限期恢复其工作，
明示承办与办理环节
-/
def check_b260650b176f_51 : Rule :=
  ⟨"用人单位违反本条例规定，解除或者终止职工一方协商代表劳动合同的，", false, .department, "人力资源和社会保障行政主管部门", .order, "责令用人单位限期恢复其工作"⟩
theorem rule_b260650b176f_51 (e : Evidence) :
    review check_b260650b176f_51 e = .matched ↔ confirmed check_b260650b176f_51 e :=
  matched_iff check_b260650b176f_51 e
example : tests check_b260650b176f_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十五条（节选）　违反本条例规定，在申请、推荐代表性项目、代表性传承人、项目保护单位中弄虚作假的，由文化和旅游主管部门取消参评资格。
明示承办与办理环节
-/
def check_3ff8b573fae6_55 : Rule :=
  ⟨"违反本条例规定，在申请、推荐代表性项目、代表性传承人、项目保护单位中弄虚作假的，", false, .department, "文化和旅游主管部门", .response, "取消参评资格"⟩
theorem rule_3ff8b573fae6_55 (e : Evidence) :
    review check_3ff8b573fae6_55 e = .matched ↔ confirmed check_3ff8b573fae6_55 e :=
  matched_iff check_3ff8b573fae6_55 e
example : tests check_3ff8b573fae6_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十九条（节选）　县级以上人民政府财政部门编制本级决算草案，经本级人民政府审计部门审计后，报本级人民政府审定，由本级人民政府提请本级人大常委会审查和批准，
明示承办与办理环节
-/
def check_82d8b8c1f167_29 : Rule :=
  ⟨"县级以上人民政府财政部门编制本级决算草案，经本级人民政府审计部门审计后，报本级人民政府审定，", false, .government, "本级人民政府", .submission, "提请本级人大常委会审查和批准"⟩
theorem rule_82d8b8c1f167_29 (e : Evidence) :
    review check_82d8b8c1f167_29 e = .matched ↔ confirmed check_82d8b8c1f167_29 e :=
  matched_iff check_82d8b8c1f167_29 e
example : tests check_82d8b8c1f167_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第四十三条（节选）　已取得登记证（卡）的食品小作坊、小经营店和小摊点不符合本条例第十七条、第二十三条、第二十五条、第二十六条第一、二、三、四、五、六项规定的，由县级以上人民政府市场监督管理部门责令停产停业，
明示承办与办理环节
-/
def check_7331dedaea1a_43 : Rule :=
  ⟨"已取得登记证（卡）的食品小作坊、小经营店和小摊点不符合本条例第十七条、第二十三条、第二十五条、第二十六条第一、二、三、四、五、六项规定的，", false, .department, "县级以上人民政府市场监督管理部门", .order, "责令停产停业"⟩
theorem rule_7331dedaea1a_43 (e : Evidence) :
    review check_7331dedaea1a_43 e = .matched ↔ confirmed check_7331dedaea1a_43 e :=
  matched_iff check_7331dedaea1a_43 e
example : tests check_7331dedaea1a_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第三十六条（节选）　违反本条例规定，建设单位对临时建筑物、构筑物超过批准期限未拆除的，由城乡规划主管部门责令限期拆除，
明示承办与办理环节
-/
def check_d24f97614274_36 : Rule :=
  ⟨"违反本条例规定，建设单位对临时建筑物、构筑物超过批准期限未拆除的，", false, .department, "城乡规划主管部门", .order, "责令限期拆除"⟩
theorem rule_d24f97614274_36 (e : Evidence) :
    review check_d24f97614274_36 e = .matched ↔ confirmed check_d24f97614274_36 e :=
  matched_iff check_d24f97614274_36 e
example : tests check_d24f97614274_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
