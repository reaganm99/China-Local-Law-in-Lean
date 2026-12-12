import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十五条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_d3f3ca786257_35 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_d3f3ca786257_35 (e : Evidence) :
    review check_d3f3ca786257_35 e = .matched ↔ confirmed check_d3f3ca786257_35 e :=
  matched_iff check_d3f3ca786257_35 e
example : tests check_d3f3ca786257_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_d3f3ca786257_37 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_d3f3ca786257_37 (e : Evidence) :
    review check_d3f3ca786257_37 e = .matched ↔ confirmed check_d3f3ca786257_37 e :=
  matched_iff check_d3f3ca786257_37 e
example : tests check_d3f3ca786257_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文节选
第二十二条（节选）　本规定的具体应用问题，由长沙市人民政府解释。
明示承办与办理环节
-/
def check_0871af04e981_22 : Rule :=
  ⟨"本规定的具体应用问题，", false, .government, "长沙市人民政府", .response, "解释"⟩
theorem rule_0871af04e981_22 (e : Evidence) :
    review check_0871af04e981_22 e = .matched ↔ confirmed check_0871af04e981_22 e :=
  matched_iff check_0871af04e981_22 e
example : tests check_0871af04e981_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十七条（节选）　具有一定历史意义、艺术特色或者科学研究价值的近现代保护建筑、传统民居、商铺及构筑物，由市人民政府组织调查、认定并公布为历史建筑，
明示承办与办理环节
-/
def check_8cd18d6a2722_27 : Rule :=
  ⟨"具有一定历史意义、艺术特色或者科学研究价值的近现代保护建筑、传统民居、商铺及构筑物，", false, .government, "市人民政府", .operation, "组织调查、认定并公布为历史建筑"⟩
theorem rule_8cd18d6a2722_27 (e : Evidence) :
    review check_8cd18d6a2722_27 e = .matched ↔ confirmed check_8cd18d6a2722_27 e :=
  matched_iff check_8cd18d6a2722_27 e
example : tests check_8cd18d6a2722_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十八条（节选）　违反本条例第十一条、第十五条规定的，由有关行政部门责令改正或者依法处罚。
明示承办与办理环节
-/
def check_d68ae3c5c176_18 : Rule :=
  ⟨"违反本条例第十一条、第十五条规定的，", false, .department, "有关行政部门", .order, "责令改正或者依法处罚"⟩
theorem rule_d68ae3c5c176_18 (e : Evidence) :
    review check_d68ae3c5c176_18 e = .matched ↔ confirmed check_d68ae3c5c176_18 e :=
  matched_iff check_d68ae3c5c176_18 e
example : tests check_d68ae3c5c176_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十四条（节选）　城市二次供水设施应当按照确保用水安全的原则，实行统一管理和维护，具体办法由市人民政府另行制定。
明示承办与办理环节
-/
def check_d905177eea96_14 : Rule :=
  ⟨"城市二次供水设施应当按照确保用水安全的原则，实行统一管理和维护，具体办法", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_d905177eea96_14 (e : Evidence) :
    review check_d905177eea96_14 e = .matched ↔ confirmed check_d905177eea96_14 e :=
  matched_iff check_d905177eea96_14 e
example : tests check_d905177eea96_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第四十四条（节选）　违反本条例第三十四条，应当按规划纳入综合管廊而不进入，在综合管廊外进行建设的，由市自然资源和规划行政主管部门责令地下管线权属单位停止建设；
明示承办与办理环节
-/
def check_526bc4b7236d_44 : Rule :=
  ⟨"违反本条例第三十四条，应当按规划纳入综合管廊而不进入，在综合管廊外进行建设的，", false, .department, "市自然资源和规划行政主管部门", .order, "责令地下管线权属单位停止建设"⟩
theorem rule_526bc4b7236d_44 (e : Evidence) :
    review check_526bc4b7236d_44 e = .matched ↔ confirmed check_526bc4b7236d_44 e :=
  matched_iff check_526bc4b7236d_44 e
example : tests check_526bc4b7236d_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二十八条（节选）　对管辖权发生异议的，由市城市管理部门指定管辖。
明示承办与办理环节
-/
def check_936d43f730bf_28 : Rule :=
  ⟨"对管辖权发生异议的，", false, .department, "市城市管理部门", .decision, "指定管辖"⟩
theorem rule_936d43f730bf_28 (e : Evidence) :
    review check_936d43f730bf_28 e = .matched ↔ confirmed check_936d43f730bf_28 e :=
  matched_iff check_936d43f730bf_28 e
example : tests check_936d43f730bf_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十三条（节选）　违反本条例第八条第二款规定，破坏和擅自移动保护区分界标志的，由株树桥水库管理机构责令改正、赔偿损失。
明示承办与办理环节
-/
def check_d35091af297d_23 : Rule :=
  ⟨"违反本条例第八条第二款规定，破坏和擅自移动保护区分界标志的，", false, .agency, "株树桥水库管理机构", .order, "责令改正、赔偿损失"⟩
theorem rule_d35091af297d_23 (e : Evidence) :
    review check_d35091af297d_23 e = .matched ↔ confirmed check_d35091af297d_23 e :=
  matched_iff check_d35091af297d_23 e
example : tests check_d35091af297d_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十四条（节选）　按照统一监管与市场机制相结合的原则，优化水资源配置，建立水权交易制度，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_93c037c72ffe_24 : Rule :=
  ⟨"按照统一监管与市场机制相结合的原则，优化水资源配置，建立水权交易制度，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_93c037c72ffe_24 (e : Evidence) :
    review check_93c037c72ffe_24 e = .matched ↔ confirmed check_93c037c72ffe_24 e :=
  matched_iff check_93c037c72ffe_24 e
example : tests check_93c037c72ffe_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
