import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第五条（节选）　规定本市行政区域内特别重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_c7b1e84ae1de_5 : Rule :=
  ⟨"规定本市行政区域内特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_c7b1e84ae1de_5 (e : Evidence) :
    review check_c7b1e84ae1de_5 e = .matched ↔ confirmed check_c7b1e84ae1de_5 e :=
  matched_iff check_c7b1e84ae1de_5 e
example : tests check_c7b1e84ae1de_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第三十一条（节选）　地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_c7b1e84ae1de_31 : Rule :=
  ⟨"地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_c7b1e84ae1de_31 (e : Evidence) :
    review check_c7b1e84ae1de_31 e = .matched ↔ confirmed check_c7b1e84ae1de_31 e :=
  matched_iff check_c7b1e84ae1de_31 e
example : tests check_c7b1e84ae1de_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第三十二条（节选）　村民未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定建设住房的，由乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_a48e59a5e5f7_32 : Rule :=
  ⟨"村民未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定建设住房的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_a48e59a5e5f7_32 (e : Evidence) :
    review check_a48e59a5e5f7_32 e = .matched ↔ confirmed check_a48e59a5e5f7_32 e :=
  matched_iff check_a48e59a5e5f7_32 e
example : tests check_a48e59a5e5f7_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二条（节选）　本条例所称孙水河流域，是指娄底市境内雨水汇入孙水河的区域，包括孙水河干流及其支流、白马水库的集雨区，具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_eda45f650239_2 : Rule :=
  ⟨"本条例所称孙水河流域，是指娄底市境内雨水汇入孙水河的区域，包括孙水河干流及其支流、白马水库的集雨区，具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_eda45f650239_2 (e : Evidence) :
    review check_eda45f650239_2 e = .matched ↔ confirmed check_eda45f650239_2 e :=
  matched_iff check_eda45f650239_2 e
example : tests check_eda45f650239_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第三十一条（节选）　已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
明示承办与办理环节
-/
def check_eda45f650239_31 : Rule :=
  ⟨"已建成的排放污染物的建设项目，", false, .government, "县级以上人民政府", .order, "责令拆除或者关闭"⟩
theorem rule_eda45f650239_31 (e : Evidence) :
    review check_eda45f650239_31 e = .matched ↔ confirmed check_eda45f650239_31 e :=
  matched_iff check_eda45f650239_31 e
example : tests check_eda45f650239_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第九条（节选）　因建设、保护和管理湄江风景名胜区对湄江风景名胜区内的土地、森林等自然资源和建筑物、构筑物等财产的所有权人、使用权人造成损失的，应当依法给予补偿，具体补偿办法由涟源市人民政府制定。
明示承办与办理环节
-/
def check_b65071f4cc50_9 : Rule :=
  ⟨"因建设、保护和管理湄江风景名胜区对湄江风景名胜区内的土地、森林等自然资源和建筑物、构筑物等财产的所有权人、使用权人造成损失的，应当依法给予补偿，具体补偿办法", false, .government, "涟源市人民政府", .drafting, "制定"⟩
theorem rule_b65071f4cc50_9 (e : Evidence) :
    review check_b65071f4cc50_9 e = .matched ↔ confirmed check_b65071f4cc50_9 e :=
  matched_iff check_b65071f4cc50_9 e
example : tests check_b65071f4cc50_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二条（节选）　本条例所称资江流域是指本市境内资江干流及其支流形成的集水区域，具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_38abec50d712_2 : Rule :=
  ⟨"本条例所称资江流域是指本市境内资江干流及其支流形成的集水区域，具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_38abec50d712_2 (e : Evidence) :
    review check_38abec50d712_2 e = .matched ↔ confirmed check_38abec50d712_2 e :=
  matched_iff check_38abec50d712_2 e
example : tests check_38abec50d712_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
