import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第五条（节选）　敦煌莫高窟保护管理机构具体负责敦煌莫高窟保护范围内的保护和管理工作，
分工和事项分别核对
-/
def check_5c4892e7d977_5 : Rule :=
  ⟨"敦煌莫高窟保护管理机构", "具体", .responsible, none, "敦煌莫高窟保护范围内的保护和管理工作"⟩
theorem rule_5c4892e7d977_5 (e : Evidence) :
    review check_5c4892e7d977_5 e = .matched ↔ confirmed check_5c4892e7d977_5 e :=
  matched_iff check_5c4892e7d977_5 e
example : tests check_5c4892e7d977_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第四条（节选）　省文物行政部门主管炳灵寺石窟文物保护工作。
分工和事项分别核对
-/
def check_7e3216d586dd_4 : Rule :=
  ⟨"省文物行政部门", "", .inCharge, none, "炳灵寺石窟文物保护工作"⟩
theorem rule_7e3216d586dd_4 (e : Evidence) :
    review check_7e3216d586dd_4 e = .matched ↔ confirmed check_7e3216d586dd_4 e :=
  matched_iff check_7e3216d586dd_4 e
example : tests check_7e3216d586dd_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第五条（节选）　县级以上人民政府农村扶贫开发主管机构负责统筹协调、决策服务、指导推动本行政区域的农村扶贫开发工作，
分工和事项分别核对
-/
def check_d2f1038df957_5 : Rule :=
  ⟨"县级以上人民政府农村扶贫开发主管机构", "", .responsible, none, "统筹协调、决策服务、指导推动本行政区域的农村扶贫开发工作"⟩
theorem rule_d2f1038df957_5 (e : Evidence) :
    review check_d2f1038df957_5 e = .matched ↔ confirmed check_d2f1038df957_5 e :=
  matched_iff check_d2f1038df957_5 e
example : tests check_d2f1038df957_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第七条（节选）　乡（镇）人民政府协助做好农村能源开发、利用、节约的组织、推广和安全生产宣传教育工作。
分工和事项分别核对
-/
def check_81a17cc5c82d_7 : Rule :=
  ⟨"乡（镇）人民政府", "", .assist, none, "做好农村能源开发、利用、节约的组织、推广和安全生产宣传教育工作"⟩
theorem rule_81a17cc5c82d_7 (e : Evidence) :
    review check_81a17cc5c82d_7 e = .matched ↔ confirmed check_81a17cc5c82d_7 e :=
  matched_iff check_81a17cc5c82d_7 e
example : tests check_81a17cc5c82d_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第六条（节选）　县级以上精神文明建设指导委员会办事机构负责组织开展反餐饮浪费的宣传教育和引导工作，
分工和事项分别核对
-/
def check_6576b4bf35c6_6 : Rule :=
  ⟨"县级以上精神文明建设指导委员会办事机构", "", .responsible, none, "组织开展反餐饮浪费的宣传教育和引导工作"⟩
theorem rule_6576b4bf35c6_6 (e : Evidence) :
    review check_6576b4bf35c6_6 e = .matched ↔ confirmed check_6576b4bf35c6_6 e :=
  matched_iff check_6576b4bf35c6_6 e
example : tests check_6576b4bf35c6_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第六十二条（节选）　乡镇人民代表大会主席团负责对报送备案的行政规范性文件进行审查，
分工和事项分别核对
-/
def check_d8449a05defa_62 : Rule :=
  ⟨"乡镇人民代表大会主席团", "", .responsible, none, "对报送备案的行政规范性文件进行审查"⟩
theorem rule_d8449a05defa_62 (e : Evidence) :
    review check_d8449a05defa_62 e = .matched ↔ confirmed check_d8449a05defa_62 e :=
  matched_iff check_d8449a05defa_62 e
example : tests check_d8449a05defa_62 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十九条（节选）　县级以上人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
分工和事项分别核对
-/
def check_261e897a005c_19 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "", .organize, none, "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_261e897a005c_19 (e : Evidence) :
    review check_261e897a005c_19 e = .matched ↔ confirmed check_261e897a005c_19 e :=
  matched_iff check_261e897a005c_19 e
example : tests check_261e897a005c_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第五条（节选）　省卫生行政部门主管全省母婴保健工作。
分工和明示地域核对
-/
def check_27584b7c4922_5 : Rule :=
  ⟨"省卫生行政部门", "", .inCharge, (some "全省"), "母婴保健工作"⟩
theorem rule_27584b7c4922_5 (e : Evidence) :
    review check_27584b7c4922_5 e = .matched ↔ confirmed check_27584b7c4922_5 e :=
  matched_iff check_27584b7c4922_5 e
example : tests check_27584b7c4922_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第四条（节选）　各级基层群众自治指导监督部门负责指导和监督本行政区域内居民委员会的换届选举工作。
分工和事项分别核对
-/
def check_844369fb9bf6_4 : Rule :=
  ⟨"各级基层群众自治指导监督部门", "", .responsible, none, "指导和监督本行政区域内居民委员会的换届选举工作"⟩
theorem rule_844369fb9bf6_4 (e : Evidence) :
    review check_844369fb9bf6_4 e = .matched ↔ confirmed check_844369fb9bf6_4 e :=
  matched_iff check_844369fb9bf6_4 e
example : tests check_844369fb9bf6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第四条（节选）　其所属的建设工程造价管理机构，负责建设工程造价的日常监督管理工作。
分工和事项分别核对
-/
def check_e2086a87a87f_4 : Rule :=
  ⟨"其所属的建设工程造价管理机构", "", .responsible, none, "建设工程造价的日常监督管理工作"⟩
theorem rule_e2086a87a87f_4 (e : Evidence) :
    review check_e2086a87a87f_4 e = .matched ↔ confirmed check_e2086a87a87f_4 e :=
  matched_iff check_e2086a87a87f_4 e
example : tests check_e2086a87a87f_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十六条（节选）　县级以上人民政府征兵办公室统一组织体格检查，
分工和事项分别核对
-/
def check_f9888a05829f_16 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "统一", .organize, none, "体格检查"⟩
theorem rule_f9888a05829f_16 (e : Evidence) :
    review check_f9888a05829f_16 e = .matched ↔ confirmed check_f9888a05829f_16 e :=
  matched_iff check_f9888a05829f_16 e
example : tests check_f9888a05829f_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十六条（节选）　县级以上人民政府统一负责旅游安全工作。
分工和事项分别核对
-/
def check_00a1e21648f1_46 : Rule :=
  ⟨"县级以上人民政府", "统一", .responsible, none, "旅游安全工作"⟩
theorem rule_00a1e21648f1_46 (e : Evidence) :
    review check_00a1e21648f1_46 e = .matched ↔ confirmed check_00a1e21648f1_46 e :=
  matched_iff check_00a1e21648f1_46 e
example : tests check_00a1e21648f1_46 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第四条（节选）　各级基层群众自治指导监督部门负责指导和监督本行政区域内村民委员会的换届选举工作。
分工和事项分别核对
-/
def check_6171613955d9_4 : Rule :=
  ⟨"各级基层群众自治指导监督部门", "", .responsible, none, "指导和监督本行政区域内村民委员会的换届选举工作"⟩
theorem rule_6171613955d9_4 (e : Evidence) :
    review check_6171613955d9_4 e = .matched ↔ confirmed check_6171613955d9_4 e :=
  matched_iff check_6171613955d9_4 e
example : tests check_6171613955d9_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第六条（节选）　县级以上气象主管机构负责本行政区域内气候资源保护和开发利用工作的服务、指导和监督，
分工和明示地域核对
-/
def check_b51748c5ba90_6 : Rule :=
  ⟨"县级以上气象主管机构", "", .responsible, (some "本行政区域内"), "气候资源保护和开发利用工作的服务、指导和监督"⟩
theorem rule_b51748c5ba90_6 (e : Evidence) :
    review check_b51748c5ba90_6 e = .matched ↔ confirmed check_b51748c5ba90_6 e :=
  matched_iff check_b51748c5ba90_6 e
example : tests check_b51748c5ba90_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第五条（节选）　村（居）民委员会依法协助做好矛盾纠纷预防化解工作。
分工和事项分别核对
-/
def check_0a64da2d4846_5 : Rule :=
  ⟨"村（居）民委员会", "依法", .assist, none, "做好矛盾纠纷预防化解工作"⟩
theorem rule_0a64da2d4846_5 (e : Evidence) :
    review check_0a64da2d4846_5 e = .matched ↔ confirmed check_0a64da2d4846_5 e :=
  matched_iff check_0a64da2d4846_5 e
example : tests check_0a64da2d4846_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第六条（节选）　各级人民政府主管本行政区域内的科学技术事业，
分工和明示地域核对
-/
def check_084502eb7457_6 : Rule :=
  ⟨"各级人民政府", "", .inCharge, (some "本行政区域内的"), "科学技术事业"⟩
theorem rule_084502eb7457_6 (e : Evidence) :
    review check_084502eb7457_6 e = .matched ↔ confirmed check_084502eb7457_6 e :=
  matched_iff check_084502eb7457_6 e
example : tests check_084502eb7457_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第六十八条（节选）　省人民政府组织制定碳达峰碳中和实施方案及配套政策制度，
分工和事项分别核对
-/
def check_480693c61ae8_68 : Rule :=
  ⟨"省人民政府", "", .organize, none, "制定碳达峰碳中和实施方案及配套政策制度"⟩
theorem rule_480693c61ae8_68 (e : Evidence) :
    review check_480693c61ae8_68 e = .matched ↔ confirmed check_480693c61ae8_68 e :=
  matched_iff check_480693c61ae8_68 e
example : tests check_480693c61ae8_68 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
