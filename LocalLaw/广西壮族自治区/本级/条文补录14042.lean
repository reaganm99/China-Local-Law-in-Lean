import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第十一条（节选）　常委会协助代表按照便于组织和开展活动的原则，
分工和事项分别核对
-/
def check_254c8ffc1a27_11 : Rule :=
  ⟨"常委会", "", .assist, none, "代表按照便于组织和开展活动的原则"⟩
theorem rule_254c8ffc1a27_11 (e : Evidence) :
    review check_254c8ffc1a27_11 e = .matched ↔ confirmed check_254c8ffc1a27_11 e :=
  matched_iff check_254c8ffc1a27_11 e
example : tests check_254c8ffc1a27_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第四条（节选）　县级以上人民政府农业机械主管部门负责本行政区域内的农业机械安全监督管理工作，
分工和明示地域核对
-/
def check_db16ac8789e5_4 : Rule :=
  ⟨"县级以上人民政府农业机械主管部门", "", .responsible, (some "本行政区域内的"), "农业机械安全监督管理工作"⟩
theorem rule_db16ac8789e5_4 (e : Evidence) :
    review check_db16ac8789e5_4 e = .matched ↔ confirmed check_db16ac8789e5_4 e :=
  matched_iff check_db16ac8789e5_4 e
example : tests check_db16ac8789e5_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第六条（节选）　县级以上人民政府自然资源行政主管部门负责本行政区域内地质环境保护的监督管理工作，
分工和明示地域核对
-/
def check_092116ffa523_6 : Rule :=
  ⟨"县级以上人民政府自然资源行政主管部门", "", .responsible, (some "本行政区域内"), "地质环境保护的监督管理工作"⟩
theorem rule_092116ffa523_6 (e : Evidence) :
    review check_092116ffa523_6 e = .matched ↔ confirmed check_092116ffa523_6 e :=
  matched_iff check_092116ffa523_6 e
example : tests check_092116ffa523_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第九条（节选）　有关协会组织依照法律、法规和章程加强行业自律和诚信建设，
分工和事项分别核对
-/
def check_5a84430c13b4_9 : Rule :=
  ⟨"有关协会", "", .organize, none, "依照法律、法规和章程加强行业自律和诚信建设"⟩
theorem rule_5a84430c13b4_9 (e : Evidence) :
    review check_5a84430c13b4_9 e = .matched ↔ confirmed check_5a84430c13b4_9 e :=
  matched_iff check_5a84430c13b4_9 e
example : tests check_5a84430c13b4_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第十二条（节选）　自治区管理语言文字工作的部门负责组织实施普通话水平测试，
分工和事项分别核对
-/
def check_598f5d1b749b_12 : Rule :=
  ⟨"自治区管理语言文字工作的部门", "", .responsible, none, "组织实施普通话水平测试"⟩
theorem rule_598f5d1b749b_12 (e : Evidence) :
    review check_598f5d1b749b_12 e = .matched ↔ confirmed check_598f5d1b749b_12 e :=
  matched_iff check_598f5d1b749b_12 e
example : tests check_598f5d1b749b_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第九条（节选）　县级以上城市人民政府应当组织水行政、住房城乡建设、自然资源等主管部门进行多方案的城市供水水源论证，
分工和事项分别核对
-/
def check_1082d7ebd9a5_9 : Rule :=
  ⟨"县级以上城市人民政府", "应当", .organize, none, "水行政、住房城乡建设、自然资源等主管部门进行多方案的城市供水水源论证"⟩
theorem rule_1082d7ebd9a5_9 (e : Evidence) :
    review check_1082d7ebd9a5_9 e = .matched ↔ confirmed check_1082d7ebd9a5_9 e :=
  matched_iff check_1082d7ebd9a5_9 e
example : tests check_1082d7ebd9a5_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十三条（节选）　县级以上人民政府统一负责本行政区域内的旅游安全工作，
分工和明示地域核对
-/
def check_568236a136d9_53 : Rule :=
  ⟨"县级以上人民政府", "统一", .responsible, (some "本行政区域内的"), "旅游安全工作"⟩
theorem rule_568236a136d9_53 (e : Evidence) :
    review check_568236a136d9_53 e = .matched ↔ confirmed check_568236a136d9_53 e :=
  matched_iff check_568236a136d9_53 e
example : tests check_568236a136d9_53 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十条（节选）　县级以上人民政府应当组织制定和实施城乡饮用水安全保障规划，
分工和事项分别核对
-/
def check_ffdad61ffdf1_20 : Rule :=
  ⟨"县级以上人民政府", "应当", .organize, none, "制定和实施城乡饮用水安全保障规划"⟩
theorem rule_ffdad61ffdf1_20 (e : Evidence) :
    review check_ffdad61ffdf1_20 e = .matched ↔ confirmed check_ffdad61ffdf1_20 e :=
  matched_iff check_ffdad61ffdf1_20 e
example : tests check_ffdad61ffdf1_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十一条（节选）　海事管理机构负责铁路桥梁水域通航安全的监督管理工作，
分工和事项分别核对
-/
def check_2defe9659d0d_11 : Rule :=
  ⟨"海事管理机构", "", .responsible, none, "铁路桥梁水域通航安全的监督管理工作"⟩
theorem rule_2defe9659d0d_11 (e : Evidence) :
    review check_2defe9659d0d_11 e = .matched ↔ confirmed check_2defe9659d0d_11 e :=
  matched_iff check_2defe9659d0d_11 e
example : tests check_2defe9659d0d_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第四条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处做好预防中小学生溺水相关工作，
分工和事项分别核对
-/
def check_2ede376892dc_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡镇人民政府、街道办事处做好预防中小学生溺水相关工作"⟩
theorem rule_2ede376892dc_4 (e : Evidence) :
    review check_2ede376892dc_4 e = .matched ↔ confirmed check_2ede376892dc_4 e :=
  matched_iff check_2ede376892dc_4 e
example : tests check_2ede376892dc_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
