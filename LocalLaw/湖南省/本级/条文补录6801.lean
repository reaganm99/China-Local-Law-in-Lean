import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第五条（节选）　乡级人民政府负责编制本行政区域内乡道、村道规划及年度建设、养护计划，
分工和事项分别核对
-/
def check_d40ee9839b61_5 : Rule :=
  ⟨"乡级人民政府", "", .responsible, none, "编制本行政区域内乡道、村道规划及年度建设、养护计划"⟩
theorem rule_d40ee9839b61_5 (e : Evidence) :
    review check_d40ee9839b61_5 e = .matched ↔ confirmed check_d40ee9839b61_5 e :=
  matched_iff check_d40ee9839b61_5 e
example : tests check_d40ee9839b61_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十八条（节选）　省人民政府农业行政主管部门负责拟制地方农产品产地环境和质量安全标准，
分工和事项分别核对
-/
def check_0da9261f43f9_18 : Rule :=
  ⟨"省人民政府农业行政主管部门", "", .responsible, none, "拟制地方农产品产地环境和质量安全标准"⟩
theorem rule_0da9261f43f9_18 (e : Evidence) :
    review check_0da9261f43f9_18 e = .matched ↔ confirmed check_0da9261f43f9_18 e :=
  matched_iff check_0da9261f43f9_18 e
example : tests check_0da9261f43f9_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第六条（节选）　县级以上人民政府地质环境主管部门负责本行政区域内地质环境保护的预防和治理等监督管理工作，
分工和明示地域核对
-/
def check_d18d4c4b1a83_6 : Rule :=
  ⟨"县级以上人民政府地质环境主管部门", "", .responsible, (some "本行政区域内"), "地质环境保护的预防和治理等监督管理工作"⟩
theorem rule_d18d4c4b1a83_6 (e : Evidence) :
    review check_d18d4c4b1a83_6 e = .matched ↔ confirmed check_d18d4c4b1a83_6 e :=
  matched_iff check_d18d4c4b1a83_6 e
example : tests check_d18d4c4b1a83_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第四条（节选）　村（居）民委员会应当协助做好大气污染防治相关工作，
分工和事项分别核对
-/
def check_f247cf0f2efd_4 : Rule :=
  ⟨"村（居）民委员会", "应当", .assist, none, "做好大气污染防治相关工作"⟩
theorem rule_f247cf0f2efd_4 (e : Evidence) :
    review check_f247cf0f2efd_4 e = .matched ↔ confirmed check_f247cf0f2efd_4 e :=
  matched_iff check_f247cf0f2efd_4 e
example : tests check_f247cf0f2efd_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十六条（节选）　居民委员会向居民会议负责并报告工作。
分工和事项分别核对
-/
def check_6751b24836d2_16 : Rule :=
  ⟨"居民委员会向居民会议", "", .responsible, none, "并报告工作"⟩
theorem rule_6751b24836d2_16 (e : Evidence) :
    review check_6751b24836d2_16 e = .matched ↔ confirmed check_6751b24836d2_16 e :=
  matched_iff check_6751b24836d2_16 e
example : tests check_6751b24836d2_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第二条（节选）　县级以上人民政府教育行政部门主管本行政区域内的教师工作，
分工和明示地域核对
-/
def check_971b2ff5f8e6_2 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "", .inCharge, (some "本行政区域内的"), "教师工作"⟩
theorem rule_971b2ff5f8e6_2 (e : Evidence) :
    review check_971b2ff5f8e6_2 e = .matched ↔ confirmed check_971b2ff5f8e6_2 e :=
  matched_iff check_971b2ff5f8e6_2 e
example : tests check_971b2ff5f8e6_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第四条（节选）　禁毒委员会办事机构具体负责禁毒委员会的日常工作。
分工和事项分别核对
-/
def check_796b1feae33f_4 : Rule :=
  ⟨"禁毒委员会办事机构", "具体", .responsible, none, "禁毒委员会的日常工作"⟩
theorem rule_796b1feae33f_4 (e : Evidence) :
    review check_796b1feae33f_4 e = .matched ↔ confirmed check_796b1feae33f_4 e :=
  matched_iff check_796b1feae33f_4 e
example : tests check_796b1feae33f_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第五条（节选）　档案主管部门主管本行政区域内的档案工作，
分工和明示地域核对
-/
def check_8a4430e6e9e7_5 : Rule :=
  ⟨"档案主管部门", "", .inCharge, (some "本行政区域内的"), "档案工作"⟩
theorem rule_8a4430e6e9e7_5 (e : Evidence) :
    review check_8a4430e6e9e7_5 e = .matched ↔ confirmed check_8a4430e6e9e7_5 e :=
  matched_iff check_8a4430e6e9e7_5 e
example : tests check_8a4430e6e9e7_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第二十九条（节选）　洞庭湖区水利工程管理机构负责辖区内的防洪保安以及水工程设施的运行、维护、管理，
分工和明示地域核对
-/
def check_ef5783cf724e_29 : Rule :=
  ⟨"洞庭湖区水利工程管理机构", "", .responsible, (some "辖区内的"), "防洪保安以及水工程设施的运行、维护、管理"⟩
theorem rule_ef5783cf724e_29 (e : Evidence) :
    review check_ef5783cf724e_29 e = .matched ↔ confirmed check_ef5783cf724e_29 e :=
  matched_iff check_ef5783cf724e_29 e
example : tests check_ef5783cf724e_29 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第四条（节选）　县级以上人民政府的渔业渔政主管部门主管本行政区域内的渔业工作。
分工和明示地域核对
-/
def check_120c656d809b_4 : Rule :=
  ⟨"县级以上人民政府的渔业渔政主管部门", "", .inCharge, (some "本行政区域内的"), "渔业工作"⟩
theorem rule_120c656d809b_4 (e : Evidence) :
    review check_120c656d809b_4 e = .matched ↔ confirmed check_120c656d809b_4 e :=
  matched_iff check_120c656d809b_4 e
example : tests check_120c656d809b_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第五条（节选）　居（村）民委员会协助街道办事处或乡镇人民政府开展物业管理相关工作，
分工和事项分别核对
-/
def check_f6cb45b649f8_5 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "街道办事处或乡镇人民政府开展物业管理相关工作"⟩
theorem rule_f6cb45b649f8_5 (e : Evidence) :
    review check_f6cb45b649f8_5 e = .matched ↔ confirmed check_f6cb45b649f8_5 e :=
  matched_iff check_f6cb45b649f8_5 e
example : tests check_f6cb45b649f8_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第十六条（节选）　各级人民政府以及司法行政等部门负责健全区域间矛盾纠纷联防联调协作机制，
分工和事项分别核对
-/
def check_5972eb4140d5_16 : Rule :=
  ⟨"各级人民政府以及司法行政等部门", "", .responsible, none, "健全区域间矛盾纠纷联防联调协作机制"⟩
theorem rule_5972eb4140d5_16 (e : Evidence) :
    review check_5972eb4140d5_16 e = .matched ↔ confirmed check_5972eb4140d5_16 e :=
  matched_iff check_5972eb4140d5_16 e
example : tests check_5972eb4140d5_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第五条（节选）　县级以上人民政府的法制工作机构负责本条例实施的具体工作，
分工和事项分别核对
-/
def check_012111d661a3_5 : Rule :=
  ⟨"县级以上人民政府的法制工作机构", "", .responsible, none, "本条例实施的具体工作"⟩
theorem rule_012111d661a3_5 (e : Evidence) :
    review check_012111d661a3_5 e = .matched ↔ confirmed check_012111d661a3_5 e :=
  matched_iff check_012111d661a3_5 e
example : tests check_012111d661a3_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
