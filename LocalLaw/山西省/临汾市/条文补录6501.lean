import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_b6a7b4277352_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_b6a7b4277352_7 (e : Evidence) :
    review check_b6a7b4277352_7 e = .matched ↔ confirmed check_b6a7b4277352_7 e :=
  matched_iff check_b6a7b4277352_7 e
example : tests check_b6a7b4277352_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十九条（节选）　大会秘书处起草关于各项工作报告的决议草案，提请主席团会议审议，经各代表团审议后，由主席团决定提请大会全体会议表决。
明示承办与办理环节
-/
def check_b6a7b4277352_39 : Rule :=
  ⟨"大会秘书处起草关于各项工作报告的决议草案，提请主席团会议审议，经各代表团审议后，", false, .presidium, "主席团", .decision, "决定提请大会全体会议表决"⟩
theorem rule_b6a7b4277352_39 (e : Evidence) :
    review check_b6a7b4277352_39 e = .matched ↔ confirmed check_b6a7b4277352_39 e :=
  matched_iff check_b6a7b4277352_39 e
example : tests check_b6a7b4277352_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四十四条（节选）　如果提名的候选人人数符合选举办法规定的差额数，由主席团提交代表酝酿讨论后进行选举。
明示承办与办理环节
-/
def check_b6a7b4277352_44 : Rule :=
  ⟨"如果提名的候选人人数符合选举办法规定的差额数，", false, .presidium, "主席团", .submission, "提交代表酝酿讨论后进行选举"⟩
theorem rule_b6a7b4277352_44 (e : Evidence) :
    review check_b6a7b4277352_44 e = .matched ↔ confirmed check_b6a7b4277352_44 e :=
  matched_iff check_b6a7b4277352_44 e
example : tests check_b6a7b4277352_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四十九条（节选）　选举结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_b6a7b4277352_49 : Rule :=
  ⟨"选举结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_b6a7b4277352_49 (e : Evidence) :
    review check_b6a7b4277352_49 e = .matched ↔ confirmed check_b6a7b4277352_49 e :=
  matched_iff check_b6a7b4277352_49 e
example : tests check_b6a7b4277352_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十五条（节选）　市人民代表大会通过的法规，经省人民代表大会常务委员会批准后，由市人大常委会公告予以公布。
明示承办与办理环节
-/
def check_b6a7b4277352_65 : Rule :=
  ⟨"市人民代表大会通过的法规，经省人民代表大会常务委员会批准后，", false, .standing, "市人大常委会", .publication, "公告予以公布"⟩
theorem rule_b6a7b4277352_65 (e : Evidence) :
    review check_b6a7b4277352_65 e = .matched ↔ confirmed check_b6a7b4277352_65 e :=
  matched_iff check_b6a7b4277352_65 e
example : tests check_b6a7b4277352_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十九条（节选）　违反本条例规定，在农村环境卫生综合治理规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_d2161f2e7789_49 : Rule :=
  ⟨"违反本条例规定，在农村环境卫生综合治理规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_d2161f2e7789_49 (e : Evidence) :
    review check_d2161f2e7789_49 e = .matched ↔ confirmed check_d2161f2e7789_49 e :=
  matched_iff check_d2161f2e7789_49 e
example : tests check_d2161f2e7789_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四十九条（节选）　违反本条例规定，在公共场所随地便溺、随意倾倒污水、随意丢弃垃圾，或者在公共区域私搭乱建、种植花草菜蔬，或者从建（构）筑物内向外抛洒垃圾或者其他废弃物的，由城市管理行政执法部门依法处理。
明示承办与办理环节
-/
def check_f2d790909ac1_49 : Rule :=
  ⟨"违反本条例规定，在公共场所随地便溺、随意倾倒污水、随意丢弃垃圾，或者在公共区域私搭乱建、种植花草菜蔬，或者从建（构）筑物内向外抛洒垃圾或者其他废弃物的，", false, .department, "城市管理行政执法部门", .response, "依法处理"⟩
theorem rule_f2d790909ac1_49 (e : Evidence) :
    review check_f2d790909ac1_49 e = .matched ↔ confirmed check_f2d790909ac1_49 e :=
  matched_iff check_f2d790909ac1_49 e
example : tests check_f2d790909ac1_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文节选
第十条（节选）　重大公共活动和重大节日期间，需要举办焰火晚会或者其他大型焰火燃放活动的，由市人民政府决定并发布公告。
明示承办与办理环节
-/
def check_3aa56ace5c8f_10 : Rule :=
  ⟨"重大公共活动和重大节日期间，需要举办焰火晚会或者其他大型焰火燃放活动的，", false, .government, "市人民政府", .decision, "决定并发布公告"⟩
theorem rule_3aa56ace5c8f_10 (e : Evidence) :
    review check_3aa56ace5c8f_10 e = .matched ↔ confirmed check_3aa56ace5c8f_10 e :=
  matched_iff check_3aa56ace5c8f_10 e
example : tests check_3aa56ace5c8f_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
