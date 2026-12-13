import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十五条（节选）　需要增补新的人选，依照前款规定办理。
按明文援引核对办理
-/
def check_6b30b4b9e108_15 : Rule :=
  ⟨"需要增补新的人选，", "依照", "前款规定", "办理", .direct⟩
theorem rule_6b30b4b9e108_15 (e : Evidence) :
    review check_6b30b4b9e108_15 e = success check_6b30b4b9e108_15.mode ↔
    e.scope check_6b30b4b9e108_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6b30b4b9e108_15.authority = .yes ∧ e.version check_6b30b4b9e108_15.authority = .yes ∧
    route check_6b30b4b9e108_15 e = .yes ∧ e.performed check_6b30b4b9e108_15.act = .yes ∧
    e.conformity check_6b30b4b9e108_15.authority check_6b30b4b9e108_15.act = .yes :=
  success_iff check_6b30b4b9e108_15 e
example : tests check_6b30b4b9e108_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第二条（节选）　县级以上人民代表大会常务委员会依据宪法、法律和本条例的规定，行使监督职权。
按明文援引核对办理
-/
def check_937e2cef25da_2 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "依据", "宪法、法律和本条例的规定", "行使监督职权", .direct⟩
theorem rule_937e2cef25da_2 (e : Evidence) :
    review check_937e2cef25da_2 e = success check_937e2cef25da_2.mode ↔
    e.scope check_937e2cef25da_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_937e2cef25da_2.authority = .yes ∧ e.version check_937e2cef25da_2.authority = .yes ∧
    route check_937e2cef25da_2 e = .yes ∧ e.performed check_937e2cef25da_2.act = .yes ∧
    e.conformity check_937e2cef25da_2.authority check_937e2cef25da_2.act = .yes :=
  success_iff check_937e2cef25da_2 e
example : tests check_937e2cef25da_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十条（节选）　常务委员会审议本章规定的有关报告后，审议意见的形成以及处理等，参照本条例第十五条、第十六条的规定执行。
按参照援引核对办理
-/
def check_937e2cef25da_30 : Rule :=
  ⟨"常务委员会审议本章规定的有关报告后，审议意见的形成以及处理等，", "参照", "本条例第十五条、第十六条的规定", "执行", .analogous⟩
theorem rule_937e2cef25da_30 (e : Evidence) :
    review check_937e2cef25da_30 e = success check_937e2cef25da_30.mode ↔
    e.scope check_937e2cef25da_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_937e2cef25da_30.authority = .yes ∧ e.version check_937e2cef25da_30.authority = .yes ∧
    route check_937e2cef25da_30 e = .yes ∧ e.performed check_937e2cef25da_30.act = .yes ∧
    e.conformity check_937e2cef25da_30.authority check_937e2cef25da_30.act = .yes :=
  success_iff check_937e2cef25da_30 e
example : tests check_937e2cef25da_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会审议执法检查报告后，审议意见的形成以及处理等，参照本条例第十五条、第十六条的规定执行。
按参照援引核对办理
-/
def check_937e2cef25da_40 : Rule :=
  ⟨"县级以上人民代表大会常务委员会审议执法检查报告后，审议意见的形成以及处理等，", "参照", "本条例第十五条、第十六条的规定", "执行", .analogous⟩
theorem rule_937e2cef25da_40 (e : Evidence) :
    review check_937e2cef25da_40 e = success check_937e2cef25da_40.mode ↔
    e.scope check_937e2cef25da_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_937e2cef25da_40.authority = .yes ∧ e.version check_937e2cef25da_40.authority = .yes ∧
    route check_937e2cef25da_40 e = .yes ∧ e.performed check_937e2cef25da_40.act = .yes ∧
    e.conformity check_937e2cef25da_40.authority check_937e2cef25da_40.act = .yes :=
  success_iff check_937e2cef25da_40 e
example : tests check_937e2cef25da_40 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十四条（节选）　县级以上人民代表大会常务委员会开展规范性文件备案审查工作，按照《湖南省规范性文件备案审查条例》的规定执行。
按明文援引核对办理
-/
def check_937e2cef25da_44 : Rule :=
  ⟨"县级以上人民代表大会常务委员会开展规范性文件备案审查工作，", "按照", "《湖南省规范性文件备案审查条例》的规定", "执行", .direct⟩
theorem rule_937e2cef25da_44 (e : Evidence) :
    review check_937e2cef25da_44 e = success check_937e2cef25da_44.mode ↔
    e.scope check_937e2cef25da_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_937e2cef25da_44.authority = .yes ∧ e.version check_937e2cef25da_44.authority = .yes ∧
    route check_937e2cef25da_44 e = .yes ∧ e.performed check_937e2cef25da_44.act = .yes ∧
    e.conformity check_937e2cef25da_44.authority check_937e2cef25da_44.act = .yes :=
  success_iff check_937e2cef25da_44 e
example : tests check_937e2cef25da_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第六十二条（节选）　县级以上人民代表大会常务委员会对上级国家机关在其行政区域内设立的实行垂直管理的机关，参照本条例的规定实施监督。
按参照援引核对办理
-/
def check_937e2cef25da_62 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对上级国家机关在其行政区域内设立的实行垂直管理的机关，", "参照", "本条例的规定", "实施监督", .analogous⟩
theorem rule_937e2cef25da_62 (e : Evidence) :
    review check_937e2cef25da_62 e = success check_937e2cef25da_62.mode ↔
    e.scope check_937e2cef25da_62.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_937e2cef25da_62.authority = .yes ∧ e.version check_937e2cef25da_62.authority = .yes ∧
    route check_937e2cef25da_62 e = .yes ∧ e.performed check_937e2cef25da_62.act = .yes ∧
    e.conformity check_937e2cef25da_62.authority check_937e2cef25da_62.act = .yes :=
  success_iff check_937e2cef25da_62 e
example : tests check_937e2cef25da_62 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二条（节选）　省人民政府和设区的市、自治州人民政府制定、修改和废止规章，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_fc8a9b27dd84_2 : Rule :=
  ⟨"省人民政府和设区的市、自治州人民政府制定、修改和废止规章，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_fc8a9b27dd84_2 (e : Evidence) :
    review check_fc8a9b27dd84_2 e = success check_fc8a9b27dd84_2.mode ↔
    e.scope check_fc8a9b27dd84_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fc8a9b27dd84_2.authority = .yes ∧ e.version check_fc8a9b27dd84_2.authority = .yes ∧
    route check_fc8a9b27dd84_2 e = .yes ∧ e.performed check_fc8a9b27dd84_2.act = .yes ∧
    e.conformity check_fc8a9b27dd84_2.authority check_fc8a9b27dd84_2.act = .yes :=
  success_iff check_fc8a9b27dd84_2 e
example : tests check_fc8a9b27dd84_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第七条（节选）　转让划拨土地使用权办理出让手续，土地使用者应当持国有土地使用证、地上建筑物和其他附着物所有权证以及与受让方签订的转让意向书，向有批准权的人民政府的自然资源部门提出书面申请，按照本条例第五条的规定报经批准。
按明文援引核对办理
-/
def check_76d5e200440f_7 : Rule :=
  ⟨"转让划拨土地使用权办理出让手续，土地使用者应当持国有土地使用证、地上建筑物和其他附着物所有权证以及与受让方签订的转让意向书，向有批准权的人民政府的自然资源部门提出书面申请，", "按照", "本条例第五条的规定", "报经批准", .direct⟩
theorem rule_76d5e200440f_7 (e : Evidence) :
    review check_76d5e200440f_7 e = success check_76d5e200440f_7.mode ↔
    e.scope check_76d5e200440f_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76d5e200440f_7.authority = .yes ∧ e.version check_76d5e200440f_7.authority = .yes ∧
    route check_76d5e200440f_7 e = .yes ∧ e.performed check_76d5e200440f_7.act = .yes ∧
    e.conformity check_76d5e200440f_7.authority check_76d5e200440f_7.act = .yes :=
  success_iff check_76d5e200440f_7 e
example : tests check_76d5e200440f_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第五十三条（节选）　本条例实施以后本省行政区域内兴建小型水库，可以参照本条例的有关规定对移民给予适当扶持。
按参照援引核对办理
-/
def check_154248f7cd84_53 : Rule :=
  ⟨"本条例实施以后本省行政区域内兴建小型水库，可以", "参照", "本条例的有关规定", "对移民给予适当扶持", .analogous⟩
theorem rule_154248f7cd84_53 (e : Evidence) :
    review check_154248f7cd84_53 e = success check_154248f7cd84_53.mode ↔
    e.scope check_154248f7cd84_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_154248f7cd84_53.authority = .yes ∧ e.version check_154248f7cd84_53.authority = .yes ∧
    route check_154248f7cd84_53 e = .yes ∧ e.performed check_154248f7cd84_53.act = .yes ∧
    e.conformity check_154248f7cd84_53.authority check_154248f7cd84_53.act = .yes :=
  success_iff check_154248f7cd84_53 e
example : tests check_154248f7cd84_53 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第二十六条（节选）　学校应当按照有关法律、法规、规章的规定，建立学生管理制度。
按明文援引核对办理
-/
def check_86fa7b368847_26 : Rule :=
  ⟨"学校应当", "按照", "有关法律、法规、规章的规定", "建立学生管理制度", .direct⟩
theorem rule_86fa7b368847_26 (e : Evidence) :
    review check_86fa7b368847_26 e = success check_86fa7b368847_26.mode ↔
    e.scope check_86fa7b368847_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_86fa7b368847_26.authority = .yes ∧ e.version check_86fa7b368847_26.authority = .yes ∧
    route check_86fa7b368847_26 e = .yes ∧ e.performed check_86fa7b368847_26.act = .yes ∧
    e.conformity check_86fa7b368847_26.authority check_86fa7b368847_26.act = .yes :=
  success_iff check_86fa7b368847_26 e
example : tests check_86fa7b368847_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第五十一条（节选）　特殊教育学校学生人均公用经费的拨款标准按照国家规定执行。
按明文援引核对办理
-/
def check_86fa7b368847_51 : Rule :=
  ⟨"特殊教育学校学生人均公用经费的拨款标准", "按照", "国家规定", "执行", .direct⟩
theorem rule_86fa7b368847_51 (e : Evidence) :
    review check_86fa7b368847_51 e = success check_86fa7b368847_51.mode ↔
    e.scope check_86fa7b368847_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_86fa7b368847_51.authority = .yes ∧ e.version check_86fa7b368847_51.authority = .yes ∧
    route check_86fa7b368847_51 e = .yes ∧ e.performed check_86fa7b368847_51.act = .yes ∧
    e.conformity check_86fa7b368847_51.authority check_86fa7b368847_51.act = .yes :=
  success_iff check_86fa7b368847_51 e
example : tests check_86fa7b368847_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十七条（节选）　经营性收费公路，包括受让收费权公路的路政管理职责，由公路管理机构行使，所需经费由经营性收费公路经营者按照省人民政府交通运输主管部门和财政部门的规定拨付。
按明文援引核对办理
-/
def check_34628f8b2e6d_27 : Rule :=
  ⟨"经营性收费公路，包括受让收费权公路的路政管理职责，由公路管理机构行使，所需经费由经营性收费公路经营者", "按照", "省人民政府交通运输主管部门和财政部门的规定", "拨付", .direct⟩
theorem rule_34628f8b2e6d_27 (e : Evidence) :
    review check_34628f8b2e6d_27 e = success check_34628f8b2e6d_27.mode ↔
    e.scope check_34628f8b2e6d_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34628f8b2e6d_27.authority = .yes ∧ e.version check_34628f8b2e6d_27.authority = .yes ∧
    route check_34628f8b2e6d_27 e = .yes ∧ e.performed check_34628f8b2e6d_27.act = .yes ∧
    e.conformity check_34628f8b2e6d_27.authority check_34628f8b2e6d_27.act = .yes :=
  success_iff check_34628f8b2e6d_27 e
example : tests check_34628f8b2e6d_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十八条（节选）　三个以上农民专业合作社自愿联合组成农民专业合作社联合社的，依法办理市场主体登记，按照法律法规和章程的规定开展生产经营活动。
按明文援引核对办理
-/
def check_f303f6afd141_28 : Rule :=
  ⟨"三个以上农民专业合作社自愿联合组成农民专业合作社联合社的，依法办理市场主体登记，", "按照", "法律法规和章程的规定", "开展生产经营活动", .direct⟩
theorem rule_f303f6afd141_28 (e : Evidence) :
    review check_f303f6afd141_28 e = success check_f303f6afd141_28.mode ↔
    e.scope check_f303f6afd141_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f303f6afd141_28.authority = .yes ∧ e.version check_f303f6afd141_28.authority = .yes ∧
    route check_f303f6afd141_28 e = .yes ∧ e.performed check_f303f6afd141_28.act = .yes ∧
    e.conformity check_f303f6afd141_28.authority check_f303f6afd141_28.act = .yes :=
  success_iff check_f303f6afd141_28 e
example : tests check_f303f6afd141_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十条（节选）　未利用地的区片综合地价参照农用地的有关规定执行。
按参照援引核对办理
-/
def check_291b9d3cfd4d_30 : Rule :=
  ⟨"未利用地的区片综合地价", "参照", "农用地的有关规定", "执行", .analogous⟩
theorem rule_291b9d3cfd4d_30 (e : Evidence) :
    review check_291b9d3cfd4d_30 e = success check_291b9d3cfd4d_30.mode ↔
    e.scope check_291b9d3cfd4d_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_291b9d3cfd4d_30.authority = .yes ∧ e.version check_291b9d3cfd4d_30.authority = .yes ∧
    route check_291b9d3cfd4d_30 e = .yes ∧ e.performed check_291b9d3cfd4d_30.act = .yes ∧
    e.conformity check_291b9d3cfd4d_30.authority check_291b9d3cfd4d_30.act = .yes :=
  success_iff check_291b9d3cfd4d_30 e
example : tests check_291b9d3cfd4d_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第五十八条（节选）　国有农场、牧场、渔场职工在场内建住宅，参照本办法农村村民申请建住宅的有关规定执行。
按参照援引核对办理
-/
def check_291b9d3cfd4d_58 : Rule :=
  ⟨"国有农场、牧场、渔场职工在场内建住宅，", "参照", "本办法农村村民申请建住宅的有关规定", "执行", .analogous⟩
theorem rule_291b9d3cfd4d_58 (e : Evidence) :
    review check_291b9d3cfd4d_58 e = success check_291b9d3cfd4d_58.mode ↔
    e.scope check_291b9d3cfd4d_58.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_291b9d3cfd4d_58.authority = .yes ∧ e.version check_291b9d3cfd4d_58.authority = .yes ∧
    route check_291b9d3cfd4d_58 e = .yes ∧ e.performed check_291b9d3cfd4d_58.act = .yes ∧
    e.conformity check_291b9d3cfd4d_58.authority check_291b9d3cfd4d_58.act = .yes :=
  success_iff check_291b9d3cfd4d_58 e
example : tests check_291b9d3cfd4d_58 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176935a1c8a231f
原文节选
第十八条（节选）　其他单位在职的归侨、侨眷出境探亲待遇，可以参照前款规定执行。
按参照援引核对办理
-/
def check_b1fc0502039e_18 : Rule :=
  ⟨"其他单位在职的归侨、侨眷出境探亲待遇，可以", "参照", "前款规定", "执行", .analogous⟩
theorem rule_b1fc0502039e_18 (e : Evidence) :
    review check_b1fc0502039e_18 e = success check_b1fc0502039e_18.mode ↔
    e.scope check_b1fc0502039e_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b1fc0502039e_18.authority = .yes ∧ e.version check_b1fc0502039e_18.authority = .yes ∧
    route check_b1fc0502039e_18 e = .yes ∧ e.performed check_b1fc0502039e_18.act = .yes ∧
    e.conformity check_b1fc0502039e_18.authority check_b1fc0502039e_18.act = .yes :=
  success_iff check_b1fc0502039e_18 e
example : tests check_b1fc0502039e_18 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第十四条（节选）　取得深水岸线使用权的单位或者个人有前款规定的情况的，按照国家有关规定处理。
按明文援引核对办理
-/
def check_45418695b22d_14 : Rule :=
  ⟨"取得深水岸线使用权的单位或者个人有前款规定的情况的，", "按照", "国家有关规定", "处理", .direct⟩
theorem rule_45418695b22d_14 (e : Evidence) :
    review check_45418695b22d_14 e = success check_45418695b22d_14.mode ↔
    e.scope check_45418695b22d_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_45418695b22d_14.authority = .yes ∧ e.version check_45418695b22d_14.authority = .yes ∧
    route check_45418695b22d_14 e = .yes ∧ e.performed check_45418695b22d_14.act = .yes ∧
    e.conformity check_45418695b22d_14.authority check_45418695b22d_14.act = .yes :=
  success_iff check_45418695b22d_14 e
example : tests check_45418695b22d_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第三条（节选）　长江湖南段和洞庭湖的防洪规划，按照《防洪法》的有关规定制定。
按明文援引核对办理
-/
def check_ec2268f15ef2_3 : Rule :=
  ⟨"长江湖南段和洞庭湖的防洪规划，", "按照", "《防洪法》的有关规定", "制定", .direct⟩
theorem rule_ec2268f15ef2_3 (e : Evidence) :
    review check_ec2268f15ef2_3 e = success check_ec2268f15ef2_3.mode ↔
    e.scope check_ec2268f15ef2_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ec2268f15ef2_3.authority = .yes ∧ e.version check_ec2268f15ef2_3.authority = .yes ∧
    route check_ec2268f15ef2_3 e = .yes ∧ e.performed check_ec2268f15ef2_3.act = .yes ∧
    e.conformity check_ec2268f15ef2_3.authority check_ec2268f15ef2_3.act = .yes :=
  success_iff check_ec2268f15ef2_3 e
example : tests check_ec2268f15ef2_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十六条（节选）　长江湖南段的防御洪水方案，按照《防洪法》的有关规定制定。
按明文援引核对办理
-/
def check_ec2268f15ef2_16 : Rule :=
  ⟨"长江湖南段的防御洪水方案，", "按照", "《防洪法》的有关规定", "制定", .direct⟩
theorem rule_ec2268f15ef2_16 (e : Evidence) :
    review check_ec2268f15ef2_16 e = success check_ec2268f15ef2_16.mode ↔
    e.scope check_ec2268f15ef2_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ec2268f15ef2_16.authority = .yes ∧ e.version check_ec2268f15ef2_16.authority = .yes ∧
    route check_ec2268f15ef2_16 e = .yes ∧ e.performed check_ec2268f15ef2_16.act = .yes ∧
    e.conformity check_ec2268f15ef2_16.authority check_ec2268f15ef2_16.act = .yes :=
  success_iff check_ec2268f15ef2_16 e
example : tests check_ec2268f15ef2_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第十四条（节选）　县级以上人民政府文化主管部门对本级人民政府公布的非物质文化遗产代表性项目，可以参照本办法关于非物质文化遗产代表性项目评审的有关规定认定代表性传承人，并向社会公布。
按参照援引核对办理
-/
def check_026da5afed9f_14 : Rule :=
  ⟨"县级以上人民政府文化主管部门对本级人民政府公布的非物质文化遗产代表性项目，可以", "参照", "本办法关于非物质文化遗产代表性项目评审的有关规定", "认定代表性传承人，并向社会公布", .analogous⟩
theorem rule_026da5afed9f_14 (e : Evidence) :
    review check_026da5afed9f_14 e = success check_026da5afed9f_14.mode ↔
    e.scope check_026da5afed9f_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_026da5afed9f_14.authority = .yes ∧ e.version check_026da5afed9f_14.authority = .yes ∧
    route check_026da5afed9f_14 e = .yes ∧ e.performed check_026da5afed9f_14.act = .yes ∧
    e.conformity check_026da5afed9f_14.authority check_026da5afed9f_14.act = .yes :=
  success_iff check_026da5afed9f_14 e
example : tests check_026da5afed9f_14 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第二十六条（节选）　在崀山风景名胜区内从事旅游、餐饮、住宿、销售、旅游运输、广告、娱乐、摄影等经营活动应当符合规划，经崀山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准，在指定的地点依法经营，并遵守卫生管理制度，保持景区整洁、卫生。
按明文援引核对办理
-/
def check_a7a7aa1d3ac1_26 : Rule :=
  ⟨"在崀山风景名胜区内从事旅游、餐饮、住宿、销售、旅游运输、广告、娱乐、摄影等经营活动应当符合规划，经崀山风景名胜区管理机构审核后，", "依照", "有关法律、法规的规定", "报有关主管部门批准，在指定的地点依法经营，并遵守卫生管理制度，保持景区整洁、卫生", .direct⟩
theorem rule_a7a7aa1d3ac1_26 (e : Evidence) :
    review check_a7a7aa1d3ac1_26 e = success check_a7a7aa1d3ac1_26.mode ↔
    e.scope check_a7a7aa1d3ac1_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a7a7aa1d3ac1_26.authority = .yes ∧ e.version check_a7a7aa1d3ac1_26.authority = .yes ∧
    route check_a7a7aa1d3ac1_26 e = .yes ∧ e.performed check_a7a7aa1d3ac1_26.act = .yes ∧
    e.conformity check_a7a7aa1d3ac1_26.authority check_a7a7aa1d3ac1_26.act = .yes :=
  success_iff check_a7a7aa1d3ac1_26 e
example : tests check_a7a7aa1d3ac1_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二十二条（节选）　施工单位应当按照国家和省有关规定提取专项教育培训经费，用于其管理、作业人员的教育培训。
按明文援引核对办理
-/
def check_c7d028f60503_22 : Rule :=
  ⟨"施工单位应当", "按照", "国家和省有关规定", "提取专项教育培训经费，用于其管理、作业人员的教育培训", .direct⟩
theorem rule_c7d028f60503_22 (e : Evidence) :
    review check_c7d028f60503_22 e = success check_c7d028f60503_22.mode ↔
    e.scope check_c7d028f60503_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c7d028f60503_22.authority = .yes ∧ e.version check_c7d028f60503_22.authority = .yes ∧
    route check_c7d028f60503_22 e = .yes ∧ e.performed check_c7d028f60503_22.act = .yes ∧
    e.conformity check_c7d028f60503_22.authority check_c7d028f60503_22.act = .yes :=
  success_iff check_c7d028f60503_22 e
example : tests check_c7d028f60503_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十六条（节选）　资源有偿使用费的设立和征收办法由省人民政府按照国家有关规定办理。
按明文援引核对办理
-/
def check_74947b0dd3d5_36 : Rule :=
  ⟨"资源有偿使用费的设立和征收办法由省人民政府", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_74947b0dd3d5_36 (e : Evidence) :
    review check_74947b0dd3d5_36 e = success check_74947b0dd3d5_36.mode ↔
    e.scope check_74947b0dd3d5_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_74947b0dd3d5_36.authority = .yes ∧ e.version check_74947b0dd3d5_36.authority = .yes ∧
    route check_74947b0dd3d5_36 e = .yes ∧ e.performed check_74947b0dd3d5_36.act = .yes ∧
    e.conformity check_74947b0dd3d5_36.authority check_74947b0dd3d5_36.act = .yes :=
  success_iff check_74947b0dd3d5_36 e
example : tests check_74947b0dd3d5_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十九条（节选）　测绘成果涉及知识产权保护和管理的，依照有关法律、法规的规定执行。
按明文援引核对办理
-/
def check_9f50402cc913_19 : Rule :=
  ⟨"测绘成果涉及知识产权保护和管理的，", "依照", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_9f50402cc913_19 (e : Evidence) :
    review check_9f50402cc913_19 e = success check_9f50402cc913_19.mode ↔
    e.scope check_9f50402cc913_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9f50402cc913_19.authority = .yes ∧ e.version check_9f50402cc913_19.authority = .yes ∧
    route check_9f50402cc913_19 e = .yes ∧ e.performed check_9f50402cc913_19.act = .yes ∧
    e.conformity check_9f50402cc913_19.authority check_9f50402cc913_19.act = .yes :=
  success_iff check_9f50402cc913_19 e
example : tests check_9f50402cc913_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第七十三条（节选）　业主大会及业主委员会指导细则、物业管理联席会议制度、物业承接查验办法及住宅物业住房品质分类制度等，由省人民政府物业管理行政主管部门按照《湖南省地方立法条例》的有关规定制定。
按明文援引核对办理
-/
def check_f6cb45b649f8_73 : Rule :=
  ⟨"业主大会及业主委员会指导细则、物业管理联席会议制度、物业承接查验办法及住宅物业住房品质分类制度等，由省人民政府物业管理行政主管部门", "按照", "《湖南省地方立法条例》的有关规定", "制定", .direct⟩
theorem rule_f6cb45b649f8_73 (e : Evidence) :
    review check_f6cb45b649f8_73 e = success check_f6cb45b649f8_73.mode ↔
    e.scope check_f6cb45b649f8_73.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f6cb45b649f8_73.authority = .yes ∧ e.version check_f6cb45b649f8_73.authority = .yes ∧
    route check_f6cb45b649f8_73 e = .yes ∧ e.performed check_f6cb45b649f8_73.act = .yes ∧
    e.conformity check_f6cb45b649f8_73.authority check_f6cb45b649f8_73.act = .yes :=
  success_iff check_f6cb45b649f8_73 e
example : tests check_f6cb45b649f8_73 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十四条（节选）　编制地方失信惩戒措施补充清单，应当广泛征求有关地方、部门和相关市场主体、行业协会商会、法律服务机构、专家学者和社会公众意见，按照规定报送上级部门并向社会公开。
按明文援引核对办理
-/
def check_891491d45673_24 : Rule :=
  ⟨"编制地方失信惩戒措施补充清单，应当广泛征求有关地方、部门和相关市场主体、行业协会商会、法律服务机构、专家学者和社会公众意见，", "按照", "规定", "报送上级部门并向社会公开", .direct⟩
theorem rule_891491d45673_24 (e : Evidence) :
    review check_891491d45673_24 e = success check_891491d45673_24.mode ↔
    e.scope check_891491d45673_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_891491d45673_24.authority = .yes ∧ e.version check_891491d45673_24.authority = .yes ∧
    route check_891491d45673_24 e = .yes ∧ e.performed check_891491d45673_24.act = .yes ∧
    e.conformity check_891491d45673_24.authority check_891491d45673_24.act = .yes :=
  success_iff check_891491d45673_24 e
example : tests check_891491d45673_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三十六条（节选）　在查询期限内，信用主体主动纠正失信行为、消除不利影响的，可以向社会信用信息提供单位提出书面修复申请以及相关证明材料，社会信用信息提供单位受理后应当按照国家有关规定进行处理，并将处理结果及时书面告知申请人。
按明文援引核对办理
-/
def check_891491d45673_36 : Rule :=
  ⟨"在查询期限内，信用主体主动纠正失信行为、消除不利影响的，可以向社会信用信息提供单位提出书面修复申请以及相关证明材料，社会信用信息提供单位受理后应当", "按照", "国家有关规定", "进行处理，并将处理结果及时书面告知申请人", .direct⟩
theorem rule_891491d45673_36 (e : Evidence) :
    review check_891491d45673_36 e = success check_891491d45673_36.mode ↔
    e.scope check_891491d45673_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_891491d45673_36.authority = .yes ∧ e.version check_891491d45673_36.authority = .yes ∧
    route check_891491d45673_36 e = .yes ∧ e.performed check_891491d45673_36.act = .yes ∧
    e.conformity check_891491d45673_36.authority check_891491d45673_36.act = .yes :=
  success_iff check_891491d45673_36 e
example : tests check_891491d45673_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第九条（节选）　事业单位职工代表大会的职权，参照本条例第七条和第八条的规定执行。
按参照援引核对办理
-/
def check_ea90f1dccf19_9 : Rule :=
  ⟨"事业单位职工代表大会的职权，", "参照", "本条例第七条和第八条的规定", "执行", .analogous⟩
theorem rule_ea90f1dccf19_9 (e : Evidence) :
    review check_ea90f1dccf19_9 e = success check_ea90f1dccf19_9.mode ↔
    e.scope check_ea90f1dccf19_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ea90f1dccf19_9.authority = .yes ∧ e.version check_ea90f1dccf19_9.authority = .yes ∧
    route check_ea90f1dccf19_9 e = .yes ∧ e.performed check_ea90f1dccf19_9.act = .yes ∧
    e.conformity check_ea90f1dccf19_9.authority check_ea90f1dccf19_9.act = .yes :=
  success_iff check_ea90f1dccf19_9 e
example : tests check_ea90f1dccf19_9 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三条（节选）　行政性收费是国家行政机关以及其他依法行使行政管理职权的单位进行行政管理活动，按照法律、行政法规和本条例规定实施的收费。
按明文援引核对办理
-/
def check_0e36a742b807_3 : Rule :=
  ⟨"行政性收费是国家行政机关以及其他依法行使行政管理职权的单位进行行政管理活动，", "按照", "法律、行政法规和本条例规定", "实施的收费", .direct⟩
theorem rule_0e36a742b807_3 (e : Evidence) :
    review check_0e36a742b807_3 e = success check_0e36a742b807_3.mode ↔
    e.scope check_0e36a742b807_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0e36a742b807_3.authority = .yes ∧ e.version check_0e36a742b807_3.authority = .yes ∧
    route check_0e36a742b807_3 e = .yes ∧ e.performed check_0e36a742b807_3.act = .yes ∧
    e.conformity check_0e36a742b807_3.authority check_0e36a742b807_3.act = .yes :=
  success_iff check_0e36a742b807_3 e
example : tests check_0e36a742b807_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十三条（节选）　规范性文件审查结束后，备案审查工作机构按照规定将审查结果告知提出审查要求或者审查建议的国家机关或者社会团体、企业事业组织以及公民。
按明文援引核对办理
-/
def check_2c926628545b_23 : Rule :=
  ⟨"规范性文件审查结束后，备案审查工作机构", "按照", "规定", "将审查结果告知提出审查要求或者审查建议的国家机关或者社会团体、企业事业组织以及公民", .direct⟩
theorem rule_2c926628545b_23 (e : Evidence) :
    review check_2c926628545b_23 e = success check_2c926628545b_23.mode ↔
    e.scope check_2c926628545b_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2c926628545b_23.authority = .yes ∧ e.version check_2c926628545b_23.authority = .yes ∧
    route check_2c926628545b_23 e = .yes ∧ e.performed check_2c926628545b_23.act = .yes ∧
    e.conformity check_2c926628545b_23.authority check_2c926628545b_23.act = .yes :=
  success_iff check_2c926628545b_23 e
example : tests check_2c926628545b_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第十二条（节选）　采集国家一级保护野生植物的，按照国家有关规定办理。
按明文援引核对办理
-/
def check_34c58cabc6c3_12 : Rule :=
  ⟨"采集国家一级保护野生植物的，", "按照", "国家有关规定", "办理", .direct⟩
theorem rule_34c58cabc6c3_12 (e : Evidence) :
    review check_34c58cabc6c3_12 e = success check_34c58cabc6c3_12.mode ↔
    e.scope check_34c58cabc6c3_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_34c58cabc6c3_12.authority = .yes ∧ e.version check_34c58cabc6c3_12.authority = .yes ∧
    route check_34c58cabc6c3_12 e = .yes ∧ e.performed check_34c58cabc6c3_12.act = .yes ∧
    e.conformity check_34c58cabc6c3_12.authority check_34c58cabc6c3_12.act = .yes :=
  success_iff check_34c58cabc6c3_12 e
example : tests check_34c58cabc6c3_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第四十四条（节选）　乡、民族乡、镇人民代表大会的预算审查监督工作依照《湖南省乡镇人民代表大会工作条例》的有关规定执行。
按明文援引核对办理
-/
def check_7f6c61f49d03_44 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会的预算审查监督工作", "依照", "《湖南省乡镇人民代表大会工作条例》的有关规定", "执行", .direct⟩
theorem rule_7f6c61f49d03_44 (e : Evidence) :
    review check_7f6c61f49d03_44 e = success check_7f6c61f49d03_44.mode ↔
    e.scope check_7f6c61f49d03_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7f6c61f49d03_44.authority = .yes ∧ e.version check_7f6c61f49d03_44.authority = .yes ∧
    route check_7f6c61f49d03_44 e = .yes ∧ e.performed check_7f6c61f49d03_44.act = .yes ∧
    e.conformity check_7f6c61f49d03_44.authority check_7f6c61f49d03_44.act = .yes :=
  success_iff check_7f6c61f49d03_44 e
example : tests check_7f6c61f49d03_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第二十二条（节选）　小餐饮进货查验记录以及相关凭证保存期限按照本条例第十五条第一款、第三款的规定执行。
按明文援引核对办理
-/
def check_8f5076f2d086_22 : Rule :=
  ⟨"小餐饮进货查验记录以及相关凭证保存期限", "按照", "本条例第十五条第一款、第三款的规定", "执行", .direct⟩
theorem rule_8f5076f2d086_22 (e : Evidence) :
    review check_8f5076f2d086_22 e = success check_8f5076f2d086_22.mode ↔
    e.scope check_8f5076f2d086_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8f5076f2d086_22.authority = .yes ∧ e.version check_8f5076f2d086_22.authority = .yes ∧
    route check_8f5076f2d086_22 e = .yes ∧ e.performed check_8f5076f2d086_22.act = .yes ∧
    e.conformity check_8f5076f2d086_22.authority check_8f5076f2d086_22.act = .yes :=
  success_iff check_8f5076f2d086_22 e
example : tests check_8f5076f2d086_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十二条（节选）　高新区管理委员会按照省、设区的市、自治州人民政府的规定对高新区依法实行管理，建立有利于高新技术产业发展的运行机制，并接受省人民政府科学技术行政部门的业务指导。
按明文援引核对办理
-/
def check_416b856e0530_32 : Rule :=
  ⟨"高新区管理委员会", "按照", "省、设区的市、自治州人民政府的规定", "对高新区依法实行管理，建立有利于高新技术产业发展的运行机制，并接受省人民政府科学技术行政部门的业务指导", .direct⟩
theorem rule_416b856e0530_32 (e : Evidence) :
    review check_416b856e0530_32 e = success check_416b856e0530_32.mode ↔
    e.scope check_416b856e0530_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_416b856e0530_32.authority = .yes ∧ e.version check_416b856e0530_32.authority = .yes ∧
    route check_416b856e0530_32 e = .yes ∧ e.performed check_416b856e0530_32.act = .yes ∧
    e.conformity check_416b856e0530_32.authority check_416b856e0530_32.act = .yes :=
  success_iff check_416b856e0530_32 e
example : tests check_416b856e0530_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
