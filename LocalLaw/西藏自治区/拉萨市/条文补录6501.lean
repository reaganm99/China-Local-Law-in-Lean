import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十四条（节选）　代表视察结束后，对视察中发现的重大问题，应当在视察报告中提出，由常务委员会依法督促有关机关限期处理或改正。
明示承办与办理环节
-/
def check_fc288d91b5cd_24 : Rule :=
  ⟨"代表视察结束后，对视察中发现的重大问题，应当在视察报告中提出，", false, .standing, "常务委员会", .supervision, "依法督促有关机关限期处理或改正"⟩
theorem rule_fc288d91b5cd_24 (e : Evidence) :
    review check_fc288d91b5cd_24 e = .matched ↔ confirmed check_fc288d91b5cd_24 e :=
  matched_iff check_fc288d91b5cd_24 e
example : tests check_fc288d91b5cd_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十八条（节选）　市人大常委会任免的国家机关工作人员，由市人大常委会予以公告，
明示承办与办理环节
-/
def check_bf5276af94bf_18 : Rule :=
  ⟨"市人大常委会任免的国家机关工作人员，", false, .standing, "市人大常委会", .publication, "予以公告"⟩
theorem rule_bf5276af94bf_18 (e : Evidence) :
    review check_bf5276af94bf_18 e = .matched ↔ confirmed check_bf5276af94bf_18 e :=
  matched_iff check_bf5276af94bf_18 e
example : tests check_bf5276af94bf_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十五条（节选）　市人大常委会决定接受市人民检察院检察长辞职后，由市人民检察院报经自治区人民检察院检察长提请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_bf5276af94bf_25 : Rule :=
  ⟨"市人大常委会决定接受市人民检察院检察长辞职后，", false, .procuratorate, "市人民检察院", .submission, "报经自治区人民检察院检察长提请自治区人民代表大会常务委员会批准"⟩
theorem rule_bf5276af94bf_25 (e : Evidence) :
    review check_bf5276af94bf_25 e = .matched ↔ confirmed check_bf5276af94bf_25 e :=
  matched_iff check_bf5276af94bf_25 e
example : tests check_bf5276af94bf_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三十四条（节选）　市人大常委会决定接受辞职的、决定撤职的和因代表职务被罢免或代表资格终止其担任的市人大常委会或市人大专委会的职务相应撤销或免除的，由市人大常委会予以公告。
明示承办与办理环节
-/
def check_bf5276af94bf_34 : Rule :=
  ⟨"市人大常委会决定接受辞职的、决定撤职的和因代表职务被罢免或代表资格终止其担任的市人大常委会或市人大专委会的职务相应撤销或免除的，", false, .standing, "市人大常委会", .publication, "予以公告"⟩
theorem rule_bf5276af94bf_34 (e : Evidence) :
    review check_bf5276af94bf_34 e = .matched ↔ confirmed check_bf5276af94bf_34 e :=
  matched_iff check_bf5276af94bf_34 e
example : tests check_bf5276af94bf_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_ebd26707a46a_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_ebd26707a46a_7 (e : Evidence) :
    review check_ebd26707a46a_7 e = .matched ↔ confirmed check_ebd26707a46a_7 e :=
  matched_iff check_ebd26707a46a_7 e
example : tests check_ebd26707a46a_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十四条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_ebd26707a46a_14 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_ebd26707a46a_14 (e : Evidence) :
    review check_ebd26707a46a_14 e = .matched ↔ confirmed check_ebd26707a46a_14 e :=
  matched_iff check_ebd26707a46a_14 e
example : tests check_ebd26707a46a_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十三条（节选）　秘书处根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决。
明示承办与办理环节
-/
def check_ebd26707a46a_33 : Rule :=
  ⟨"秘书处根据各代表团的审议意见进行修改，提出表决稿，", false, .presidium, "主席团", .submission, "提请大会全体会议表决"⟩
theorem rule_ebd26707a46a_33 (e : Evidence) :
    review check_ebd26707a46a_33 e = .matched ↔ confirmed check_ebd26707a46a_33 e :=
  matched_iff check_ebd26707a46a_33 e
example : tests check_ebd26707a46a_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第五十四条（节选）　会议表决议案采用投票方式、举手方式或者其他方式，由主席团决定。
明示承办与办理环节
-/
def check_ebd26707a46a_54 : Rule :=
  ⟨"会议表决议案采用投票方式、举手方式或者其他方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_ebd26707a46a_54 (e : Evidence) :
    review check_ebd26707a46a_54 e = .matched ↔ confirmed check_ebd26707a46a_54 e :=
  matched_iff check_ebd26707a46a_54 e
example : tests check_ebd26707a46a_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十七条（节选）　地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由市人民代表大会常务委员会主任会议决定，
明示承办与办理环节
-/
def check_44fe35306cd6_47 : Rule :=
  ⟨"地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "市人民代表大会常务委员会主任会议", .decision, "决定"⟩
theorem rule_44fe35306cd6_47 (e : Evidence) :
    review check_44fe35306cd6_47 e = .matched ↔ confirmed check_44fe35306cd6_47 e :=
  matched_iff check_44fe35306cd6_47 e
example : tests check_44fe35306cd6_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十条（节选）　南北山绿化规划区域内的林地、林木所有权、使用权，由不动产登记机构统一登记造册，
明示承办与办理环节
-/
def check_3a6084630615_10 : Rule :=
  ⟨"南北山绿化规划区域内的林地、林木所有权、使用权，", false, .agency, "不动产登记机构", .operation, "统一登记造册"⟩
theorem rule_3a6084630615_10 (e : Evidence) :
    review check_3a6084630615_10 e = .matched ↔ confirmed check_3a6084630615_10 e :=
  matched_iff check_3a6084630615_10 e
example : tests check_3a6084630615_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第十四条（节选）　生产超薄塑料购物袋的，由县级以上市场监督管理部门责令停止生产，
明示承办与办理环节
-/
def check_2d1ca9f2a705_14 : Rule :=
  ⟨"生产超薄塑料购物袋的，", false, .department, "县级以上市场监督管理部门", .order, "责令停止生产"⟩
theorem rule_2d1ca9f2a705_14 (e : Evidence) :
    review check_2d1ca9f2a705_14 e = .matched ↔ confirmed check_2d1ca9f2a705_14 e :=
  matched_iff check_2d1ca9f2a705_14 e
example : tests check_2d1ca9f2a705_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第十六条（节选）　销售超薄塑料购物袋的，由县级以上市场监督管理部门责令停止销售，
明示承办与办理环节
-/
def check_2d1ca9f2a705_16 : Rule :=
  ⟨"销售超薄塑料购物袋的，", false, .department, "县级以上市场监督管理部门", .order, "责令停止销售"⟩
theorem rule_2d1ca9f2a705_16 (e : Evidence) :
    review check_2d1ca9f2a705_16 e = .matched ↔ confirmed check_2d1ca9f2a705_16 e :=
  matched_iff check_2d1ca9f2a705_16 e
example : tests check_2d1ca9f2a705_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第二十一条（节选）　将本条例禁止生产销售使用的超薄塑料购物袋用于服务性活动的，由县级以上市场监督管理部门责令停止使用；
明示承办与办理环节
-/
def check_2d1ca9f2a705_21 : Rule :=
  ⟨"将本条例禁止生产销售使用的超薄塑料购物袋用于服务性活动的，", false, .department, "县级以上市场监督管理部门", .order, "责令停止使用"⟩
theorem rule_2d1ca9f2a705_21 (e : Evidence) :
    review check_2d1ca9f2a705_21 e = .matched ↔ confirmed check_2d1ca9f2a705_21 e :=
  matched_iff check_2d1ca9f2a705_21 e
example : tests check_2d1ca9f2a705_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十五条（节选）　市容环境卫生责任人不明确的，由所在地市政市容主管部门确定。
明示承办与办理环节
-/
def check_bd5b83cfad63_15 : Rule :=
  ⟨"市容环境卫生责任人不明确的，", false, .department, "所在地市政市容主管部门", .decision, "确定"⟩
theorem rule_bd5b83cfad63_15 (e : Evidence) :
    review check_bd5b83cfad63_15 e = .matched ↔ confirmed check_bd5b83cfad63_15 e :=
  matched_iff check_bd5b83cfad63_15 e
example : tests check_bd5b83cfad63_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十八条（节选）　本条例施行中的具体问题由拉萨市人民政府负责解释。
明示承办与办理环节
-/
def check_f6f1d07f3e52_38 : Rule :=
  ⟨"本条例施行中的具体问题", false, .government, "拉萨市人民政府", .response, "负责解释"⟩
theorem rule_f6f1d07f3e52_38 (e : Evidence) :
    review check_f6f1d07f3e52_38 e = .matched ↔ confirmed check_f6f1d07f3e52_38 e :=
  matched_iff check_f6f1d07f3e52_38 e
example : tests check_f6f1d07f3e52_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
