import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十六条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_716516e12e56_36 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_716516e12e56_36 (e : Evidence) :
    review check_716516e12e56_36 e = success check_716516e12e56_36.mode ↔
    e.scope check_716516e12e56_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_716516e12e56_36.authority = .yes ∧ e.version check_716516e12e56_36.authority = .yes ∧
    route check_716516e12e56_36 e = .yes ∧ e.performed check_716516e12e56_36.act = .yes ∧
    e.conformity check_716516e12e56_36.authority check_716516e12e56_36.act = .yes :=
  success_iff check_716516e12e56_36 e
example : tests check_716516e12e56_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第七条（节选）　华侨的身份需要界定和确认的，按照国家和本省有关规定执行。
按明文援引核对办理
-/
def check_09e86461a432_7 : Rule :=
  ⟨"华侨的身份需要界定和确认的，", "按照", "国家和本省有关规定", "执行", .direct⟩
theorem rule_09e86461a432_7 (e : Evidence) :
    review check_09e86461a432_7 e = success check_09e86461a432_7.mode ↔
    e.scope check_09e86461a432_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_09e86461a432_7.authority = .yes ∧ e.version check_09e86461a432_7.authority = .yes ∧
    route check_09e86461a432_7 e = .yes ∧ e.performed check_09e86461a432_7.act = .yes ∧
    e.conformity check_09e86461a432_7.authority check_09e86461a432_7.act = .yes :=
  success_iff check_09e86461a432_7 e
example : tests check_09e86461a432_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十三条（节选）　华侨与本省居民结婚以及夫妻双方均为华侨在本省生育的，或者因所生育子女均在境外定居申请在本省再生育的，按照国家和本省人口与计划生育的有关规定执行。
按明文援引核对办理
-/
def check_09e86461a432_13 : Rule :=
  ⟨"华侨与本省居民结婚以及夫妻双方均为华侨在本省生育的，或者因所生育子女均在境外定居申请在本省再生育的，", "按照", "国家和本省人口与计划生育的有关规定", "执行", .direct⟩
theorem rule_09e86461a432_13 (e : Evidence) :
    review check_09e86461a432_13 e = success check_09e86461a432_13.mode ↔
    e.scope check_09e86461a432_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_09e86461a432_13.authority = .yes ∧ e.version check_09e86461a432_13.authority = .yes ∧
    route check_09e86461a432_13 e = .yes ∧ e.performed check_09e86461a432_13.act = .yes ∧
    e.conformity check_09e86461a432_13.authority check_09e86461a432_13.act = .yes :=
  success_iff check_09e86461a432_13 e
example : tests check_09e86461a432_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十八条（节选）　鼓励和支持华侨、华侨投资企业和华侨团体依法捐赠兴办公益事业，其公益性捐赠支出按照有关税收法律、法规的规定予以税前扣除。
按明文援引核对办理
-/
def check_09e86461a432_28 : Rule :=
  ⟨"鼓励和支持华侨、华侨投资企业和华侨团体依法捐赠兴办公益事业，其公益性捐赠支出", "按照", "有关税收法律、法规的规定", "予以税前扣除", .direct⟩
theorem rule_09e86461a432_28 (e : Evidence) :
    review check_09e86461a432_28 e = success check_09e86461a432_28.mode ↔
    e.scope check_09e86461a432_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_09e86461a432_28.authority = .yes ∧ e.version check_09e86461a432_28.authority = .yes ∧
    route check_09e86461a432_28 e = .yes ∧ e.performed check_09e86461a432_28.act = .yes ∧
    e.conformity check_09e86461a432_28.authority check_09e86461a432_28.act = .yes :=
  success_iff check_09e86461a432_28 e
example : tests check_09e86461a432_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第八条（节选）　企业每年至少应当依照本条例第七条的规定向职工大会或者职工代表大会公开厂务一次。
按明文援引核对办理
-/
def check_49e727816ee5_8 : Rule :=
  ⟨"企业每年至少应当", "依照", "本条例第七条的规定", "向职工大会或者职工代表大会公开厂务一次", .direct⟩
theorem rule_49e727816ee5_8 (e : Evidence) :
    review check_49e727816ee5_8 e = success check_49e727816ee5_8.mode ↔
    e.scope check_49e727816ee5_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_49e727816ee5_8.authority = .yes ∧ e.version check_49e727816ee5_8.authority = .yes ∧
    route check_49e727816ee5_8 e = .yes ∧ e.performed check_49e727816ee5_8.act = .yes ∧
    e.conformity check_49e727816ee5_8.authority check_49e727816ee5_8.act = .yes :=
  success_iff check_49e727816ee5_8 e
example : tests check_49e727816ee5_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第七条（节选）　申报国家历史文化名城以及中国历史文化名镇、名村，划定中国历史文化街区，按照《历史文化名城名镇名村保护条例》以及国家有关规定执行。
按明文援引核对办理
-/
def check_4d2c208bd80d_7 : Rule :=
  ⟨"申报国家历史文化名城以及中国历史文化名镇、名村，划定中国历史文化街区，", "按照", "《历史文化名城名镇名村保护条例》以及国家有关规定", "执行", .direct⟩
theorem rule_4d2c208bd80d_7 (e : Evidence) :
    review check_4d2c208bd80d_7 e = success check_4d2c208bd80d_7.mode ↔
    e.scope check_4d2c208bd80d_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d2c208bd80d_7.authority = .yes ∧ e.version check_4d2c208bd80d_7.authority = .yes ∧
    route check_4d2c208bd80d_7 e = .yes ∧ e.performed check_4d2c208bd80d_7.act = .yes ∧
    e.conformity check_4d2c208bd80d_7.authority check_4d2c208bd80d_7.act = .yes :=
  success_iff check_4d2c208bd80d_7 e
example : tests check_4d2c208bd80d_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四十八条（节选）　本省行政区域内位于历史文化名城、名镇、名村以外的历史文化街区、历史地段、历史建筑的保护与管理，按照本条例有关规定执行。
按明文援引核对办理
-/
def check_4d2c208bd80d_48 : Rule :=
  ⟨"本省行政区域内位于历史文化名城、名镇、名村以外的历史文化街区、历史地段、历史建筑的保护与管理，", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_4d2c208bd80d_48 (e : Evidence) :
    review check_4d2c208bd80d_48 e = success check_4d2c208bd80d_48.mode ↔
    e.scope check_4d2c208bd80d_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4d2c208bd80d_48.authority = .yes ∧ e.version check_4d2c208bd80d_48.authority = .yes ∧
    route check_4d2c208bd80d_48 e = .yes ∧ e.performed check_4d2c208bd80d_48.act = .yes ∧
    e.conformity check_4d2c208bd80d_48.authority check_4d2c208bd80d_48.act = .yes :=
  success_iff check_4d2c208bd80d_48 e
example : tests check_4d2c208bd80d_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十四条（节选）　制定机关报送规范性文件备案和有关国家机关开展规范性文件备案审查工作情况，纳入法治广东建设考核内容并按照有关规定进行考核。
按明文援引核对办理
-/
def check_b392c501fc4c_44 : Rule :=
  ⟨"制定机关报送规范性文件备案和有关国家机关开展规范性文件备案审查工作情况，纳入法治广东建设考核内容并", "按照", "有关规定", "进行考核", .direct⟩
theorem rule_b392c501fc4c_44 (e : Evidence) :
    review check_b392c501fc4c_44 e = success check_b392c501fc4c_44.mode ↔
    e.scope check_b392c501fc4c_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b392c501fc4c_44.authority = .yes ∧ e.version check_b392c501fc4c_44.authority = .yes ∧
    route check_b392c501fc4c_44 e = .yes ∧ e.performed check_b392c501fc4c_44.act = .yes ∧
    e.conformity check_b392c501fc4c_44.authority check_b392c501fc4c_44.act = .yes :=
  success_iff check_b392c501fc4c_44 e
example : tests check_b392c501fc4c_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十九条（节选）　对补选或者另行选举产生的代表，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》第四十六条和本实施细则第四十九条的规定进行代表资格审查。
按明文援引核对办理
-/
def check_de57a38d7235_59 : Rule :=
  ⟨"对补选或者另行选举产生的代表，", "依照", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》第四十六条和本实施细则第四十九条的规定", "进行代表资格审查", .direct⟩
theorem rule_de57a38d7235_59 (e : Evidence) :
    review check_de57a38d7235_59 e = success check_de57a38d7235_59.mode ↔
    e.scope check_de57a38d7235_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_de57a38d7235_59.authority = .yes ∧ e.version check_de57a38d7235_59.authority = .yes ∧
    route check_de57a38d7235_59 e = .yes ∧ e.performed check_de57a38d7235_59.act = .yes ∧
    e.conformity check_de57a38d7235_59.authority check_de57a38d7235_59.act = .yes :=
  success_iff check_de57a38d7235_59 e
example : tests check_de57a38d7235_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第五十三条（节选）　在村庄规划确定的建设用地范围内使用国有土地进行工程建设，或者在城市、镇总体规划确定的建设用地范围内利用农村集体所有土地进行农村村民住宅建设的，按照本章第四节建设工程规划管理的有关规定执行。
按明文援引核对办理
-/
def check_af315c3996bd_53 : Rule :=
  ⟨"在村庄规划确定的建设用地范围内使用国有土地进行工程建设，或者在城市、镇总体规划确定的建设用地范围内利用农村集体所有土地进行农村村民住宅建设的，", "按照", "本章第四节建设工程规划管理的有关规定", "执行", .direct⟩
theorem rule_af315c3996bd_53 (e : Evidence) :
    review check_af315c3996bd_53 e = success check_af315c3996bd_53.mode ↔
    e.scope check_af315c3996bd_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_af315c3996bd_53.authority = .yes ∧ e.version check_af315c3996bd_53.authority = .yes ∧
    route check_af315c3996bd_53 e = .yes ∧ e.performed check_af315c3996bd_53.act = .yes ∧
    e.conformity check_af315c3996bd_53.authority check_af315c3996bd_53.act = .yes :=
  success_iff check_af315c3996bd_53 e
example : tests check_af315c3996bd_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第十四条（节选）　本省就业困难人员从事个体经营或者灵活就业，向当地人力资源和社会保障主管部门办理就业登记并缴纳社会保险费的，按照规定给予社会保险补贴。
按明文援引核对办理
-/
def check_2445601d2c54_14 : Rule :=
  ⟨"本省就业困难人员从事个体经营或者灵活就业，向当地人力资源和社会保障主管部门办理就业登记并缴纳社会保险费的，", "按照", "规定", "给予社会保险补贴", .direct⟩
theorem rule_2445601d2c54_14 (e : Evidence) :
    review check_2445601d2c54_14 e = success check_2445601d2c54_14.mode ↔
    e.scope check_2445601d2c54_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2445601d2c54_14.authority = .yes ∧ e.version check_2445601d2c54_14.authority = .yes ∧
    route check_2445601d2c54_14 e = .yes ∧ e.performed check_2445601d2c54_14.act = .yes ∧
    e.conformity check_2445601d2c54_14.authority check_2445601d2c54_14.act = .yes :=
  success_iff check_2445601d2c54_14 e
example : tests check_2445601d2c54_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第四条（节选）　工会发展全过程人民民主，组织和教育职工依照宪法和法律的规定行使民主权利，通过各种途径和形式参与管理国家事务、管理经济和文化事业、管理社会事务。
按明文援引核对办理
-/
def check_9aa041a76dfb_4 : Rule :=
  ⟨"工会发展全过程人民民主，组织和教育职工", "依照", "宪法和法律的规定", "行使民主权利，通过各种途径和形式参与管理国家事务、管理经济和文化事业、管理社会事务", .direct⟩
theorem rule_9aa041a76dfb_4 (e : Evidence) :
    review check_9aa041a76dfb_4 e = success check_9aa041a76dfb_4.mode ↔
    e.scope check_9aa041a76dfb_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9aa041a76dfb_4.authority = .yes ∧ e.version check_9aa041a76dfb_4.authority = .yes ∧
    route check_9aa041a76dfb_4 e = .yes ∧ e.performed check_9aa041a76dfb_4.act = .yes ∧
    e.conformity check_9aa041a76dfb_4.authority check_9aa041a76dfb_4.act = .yes :=
  success_iff check_9aa041a76dfb_4 e
example : tests check_9aa041a76dfb_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第八条（节选）　刑期届满后可依照国家有关规定申请恢复执业。
按明文援引核对办理
-/
def check_3f7309f9e04f_8 : Rule :=
  ⟨"刑期届满后可", "依照", "国家有关规定", "申请恢复执业", .direct⟩
theorem rule_3f7309f9e04f_8 (e : Evidence) :
    review check_3f7309f9e04f_8 e = success check_3f7309f9e04f_8.mode ↔
    e.scope check_3f7309f9e04f_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3f7309f9e04f_8.authority = .yes ∧ e.version check_3f7309f9e04f_8.authority = .yes ∧
    route check_3f7309f9e04f_8 e = .yes ∧ e.performed check_3f7309f9e04f_8.act = .yes ∧
    e.conformity check_3f7309f9e04f_8.authority check_3f7309f9e04f_8.act = .yes :=
  success_iff check_3f7309f9e04f_8 e
example : tests check_3f7309f9e04f_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第六条（节选）　教师资格的取得，应当按照国家的有关规定，经本人申请，由县级以上教育行政部门或者有关部门以及有认定权的高等学校依法予以认定。
按明文援引核对办理
-/
def check_af53c6979373_6 : Rule :=
  ⟨"教师资格的取得，应当", "按照", "国家的有关规定", "经本人申请，由县级以上教育行政部门或者有关部门以及有认定权的高等学校依法予以认定", .direct⟩
theorem rule_af53c6979373_6 (e : Evidence) :
    review check_af53c6979373_6 e = success check_af53c6979373_6.mode ↔
    e.scope check_af53c6979373_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_af53c6979373_6.authority = .yes ∧ e.version check_af53c6979373_6.authority = .yes ∧
    route check_af53c6979373_6 e = .yes ∧ e.performed check_af53c6979373_6.act = .yes ∧
    e.conformity check_af53c6979373_6.authority check_af53c6979373_6.act = .yes :=
  success_iff check_af53c6979373_6 e
example : tests check_af53c6979373_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第十六条（节选）　村民委员会全体成员集体辞职时，由中国共产党在农村的基层组织临时主持村务工作，按照《广东省村民委员会选举办法》的规定选举新的村民委员会成员。
按明文援引核对办理
-/
def check_232e4e643036_16 : Rule :=
  ⟨"村民委员会全体成员集体辞职时，由中国共产党在农村的基层组织临时主持村务工作，", "按照", "《广东省村民委员会选举办法》的规定", "选举新的村民委员会成员", .direct⟩
theorem rule_232e4e643036_16 (e : Evidence) :
    review check_232e4e643036_16 e = success check_232e4e643036_16.mode ↔
    e.scope check_232e4e643036_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_232e4e643036_16.authority = .yes ∧ e.version check_232e4e643036_16.authority = .yes ∧
    route check_232e4e643036_16 e = .yes ∧ e.performed check_232e4e643036_16.act = .yes ∧
    e.conformity check_232e4e643036_16.authority check_232e4e643036_16.act = .yes :=
  success_iff check_232e4e643036_16 e
example : tests check_232e4e643036_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第三十五条（节选）　村务监督委员会成员的罢免、辞职、职务终止以及补选，参照《广东省村民委员会选举办法》的有关规定执行。
按参照援引核对办理
-/
def check_232e4e643036_35 : Rule :=
  ⟨"村务监督委员会成员的罢免、辞职、职务终止以及补选，", "参照", "《广东省村民委员会选举办法》的有关规定", "执行", .analogous⟩
theorem rule_232e4e643036_35 (e : Evidence) :
    review check_232e4e643036_35 e = success check_232e4e643036_35.mode ↔
    e.scope check_232e4e643036_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_232e4e643036_35.authority = .yes ∧ e.version check_232e4e643036_35.authority = .yes ∧
    route check_232e4e643036_35 e = .yes ∧ e.performed check_232e4e643036_35.act = .yes ∧
    e.conformity check_232e4e643036_35.authority check_232e4e643036_35.act = .yes :=
  success_iff check_232e4e643036_35 e
example : tests check_232e4e643036_35 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十九条（节选）　新建、扩建民办学校，按照公益事业用地及建设的有关规定给予优惠。
按明文援引核对办理
-/
def check_3af66db4b8d8_29 : Rule :=
  ⟨"新建、扩建民办学校，", "按照", "公益事业用地及建设的有关规定", "给予优惠", .direct⟩
theorem rule_3af66db4b8d8_29 (e : Evidence) :
    review check_3af66db4b8d8_29 e = success check_3af66db4b8d8_29.mode ↔
    e.scope check_3af66db4b8d8_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3af66db4b8d8_29.authority = .yes ∧ e.version check_3af66db4b8d8_29.authority = .yes ∧
    route check_3af66db4b8d8_29 e = .yes ∧ e.performed check_3af66db4b8d8_29.act = .yes ∧
    e.conformity check_3af66db4b8d8_29.authority check_3af66db4b8d8_29.act = .yes :=
  success_iff check_3af66db4b8d8_29 e
example : tests check_3af66db4b8d8_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十五条（节选）　供养亲属的具体范围按照国务院社会保险行政部门的规定执行。
按明文援引核对办理
-/
def check_bc79c915c2e6_35 : Rule :=
  ⟨"供养亲属的具体范围", "按照", "国务院社会保险行政部门的规定", "执行", .direct⟩
theorem rule_bc79c915c2e6_35 (e : Evidence) :
    review check_bc79c915c2e6_35 e = success check_bc79c915c2e6_35.mode ↔
    e.scope check_bc79c915c2e6_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc79c915c2e6_35.authority = .yes ∧ e.version check_bc79c915c2e6_35.authority = .yes ∧
    route check_bc79c915c2e6_35 e = .yes ∧ e.performed check_bc79c915c2e6_35.act = .yes ∧
    e.conformity check_bc79c915c2e6_35.authority check_bc79c915c2e6_35.act = .yes :=
  success_iff check_bc79c915c2e6_35 e
example : tests check_bc79c915c2e6_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十七条（节选）　工伤预防费、工伤取证费和劳动能力鉴定费作为专项经费管理使用，专项经费管理使用按照国家和省的有关规定执行。
按明文援引核对办理
-/
def check_bc79c915c2e6_47 : Rule :=
  ⟨"工伤预防费、工伤取证费和劳动能力鉴定费作为专项经费管理使用，专项经费管理使用", "按照", "国家和省的有关规定", "执行", .direct⟩
theorem rule_bc79c915c2e6_47 (e : Evidence) :
    review check_bc79c915c2e6_47 e = success check_bc79c915c2e6_47.mode ↔
    e.scope check_bc79c915c2e6_47.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc79c915c2e6_47.authority = .yes ∧ e.version check_bc79c915c2e6_47.authority = .yes ∧
    route check_bc79c915c2e6_47 e = .yes ∧ e.performed check_bc79c915c2e6_47.act = .yes ∧
    e.conformity check_bc79c915c2e6_47.authority check_bc79c915c2e6_47.act = .yes :=
  success_iff check_bc79c915c2e6_47 e
example : tests check_bc79c915c2e6_47 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第五十二条（节选）　职工与用人单位发生工伤待遇方面的争议，按照处理劳动争议的有关规定处理。
按明文援引核对办理
-/
def check_bc79c915c2e6_52 : Rule :=
  ⟨"职工与用人单位发生工伤待遇方面的争议，", "按照", "处理劳动争议的有关规定", "处理", .direct⟩
theorem rule_bc79c915c2e6_52 (e : Evidence) :
    review check_bc79c915c2e6_52 e = success check_bc79c915c2e6_52.mode ↔
    e.scope check_bc79c915c2e6_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc79c915c2e6_52.authority = .yes ∧ e.version check_bc79c915c2e6_52.authority = .yes ∧
    route check_bc79c915c2e6_52 e = .yes ∧ e.performed check_bc79c915c2e6_52.act = .yes ∧
    e.conformity check_bc79c915c2e6_52.authority check_bc79c915c2e6_52.act = .yes :=
  success_iff check_bc79c915c2e6_52 e
example : tests check_bc79c915c2e6_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第三十五条（节选）　工艺美术大师创办工艺美术企业或者建立个人工作室，经依法登记后，按照有关规定享受中小企业、民营企业和个人创业贷款扶持等优惠政策。
按明文援引核对办理
-/
def check_b2616f76cfd7_35 : Rule :=
  ⟨"工艺美术大师创办工艺美术企业或者建立个人工作室，经依法登记后，", "按照", "有关规定", "享受中小企业、民营企业和个人创业贷款扶持等优惠政策", .direct⟩
theorem rule_b2616f76cfd7_35 (e : Evidence) :
    review check_b2616f76cfd7_35 e = success check_b2616f76cfd7_35.mode ↔
    e.scope check_b2616f76cfd7_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b2616f76cfd7_35.authority = .yes ∧ e.version check_b2616f76cfd7_35.authority = .yes ∧
    route check_b2616f76cfd7_35 e = .yes ∧ e.performed check_b2616f76cfd7_35.act = .yes ∧
    e.conformity check_b2616f76cfd7_35.authority check_b2616f76cfd7_35.act = .yes :=
  success_iff check_b2616f76cfd7_35 e
example : tests check_b2616f76cfd7_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第十条（节选）　林权争议有关证据材料的效力，参照最高人民法院关于诉讼证据的有关规定认定。
按参照援引核对办理
-/
def check_49b213a3db02_10 : Rule :=
  ⟨"林权争议有关证据材料的效力，", "参照", "最高人民法院关于诉讼证据的有关规定", "认定", .analogous⟩
theorem rule_49b213a3db02_10 (e : Evidence) :
    review check_49b213a3db02_10 e = success check_49b213a3db02_10.mode ↔
    e.scope check_49b213a3db02_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_49b213a3db02_10.authority = .yes ∧ e.version check_49b213a3db02_10.authority = .yes ∧
    route check_49b213a3db02_10 e = .yes ∧ e.performed check_49b213a3db02_10.act = .yes ∧
    e.conformity check_49b213a3db02_10.authority check_49b213a3db02_10.act = .yes :=
  success_iff check_49b213a3db02_10 e
example : tests check_49b213a3db02_10 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十三条（节选）　单位和个人对档案界定及进馆范围有异议的，由档案行政管理部门按照档案管理的有关规定作出决定，并书面通知有关单位和当事人。
按明文援引核对办理
-/
def check_a0809deadbb0_23 : Rule :=
  ⟨"单位和个人对档案界定及进馆范围有异议的，由档案行政管理部门", "按照", "档案管理的有关规定", "作出决定，并书面通知有关单位和当事人", .direct⟩
theorem rule_a0809deadbb0_23 (e : Evidence) :
    review check_a0809deadbb0_23 e = success check_a0809deadbb0_23.mode ↔
    e.scope check_a0809deadbb0_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0809deadbb0_23.authority = .yes ∧ e.version check_a0809deadbb0_23.authority = .yes ∧
    route check_a0809deadbb0_23 e = .yes ∧ e.performed check_a0809deadbb0_23.act = .yes ∧
    e.conformity check_a0809deadbb0_23.authority check_a0809deadbb0_23.act = .yes :=
  success_iff check_a0809deadbb0_23 e
example : tests check_a0809deadbb0_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第三十六条（节选）　船舶污染物接收单证和相关记录文书应当按照规定保存备查。
按明文援引核对办理
-/
def check_fa0ffd2b5a0f_36 : Rule :=
  ⟨"船舶污染物接收单证和相关记录文书应当", "按照", "规定", "保存备查", .direct⟩
theorem rule_fa0ffd2b5a0f_36 (e : Evidence) :
    review check_fa0ffd2b5a0f_36 e = success check_fa0ffd2b5a0f_36.mode ↔
    e.scope check_fa0ffd2b5a0f_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fa0ffd2b5a0f_36.authority = .yes ∧ e.version check_fa0ffd2b5a0f_36.authority = .yes ∧
    route check_fa0ffd2b5a0f_36 e = .yes ∧ e.performed check_fa0ffd2b5a0f_36.act = .yes ∧
    e.conformity check_fa0ffd2b5a0f_36.authority check_fa0ffd2b5a0f_36.act = .yes :=
  success_iff check_fa0ffd2b5a0f_36 e
example : tests check_fa0ffd2b5a0f_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十四条（节选）　流动人口在居住地居住半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以按照规定申领居住证。
按明文援引核对办理
-/
def check_a6d1dc385501_14 : Rule :=
  ⟨"流动人口在居住地居住半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以", "按照", "规定", "申领居住证", .direct⟩
theorem rule_a6d1dc385501_14 (e : Evidence) :
    review check_a6d1dc385501_14 e = success check_a6d1dc385501_14.mode ↔
    e.scope check_a6d1dc385501_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a6d1dc385501_14.authority = .yes ∧ e.version check_a6d1dc385501_14.authority = .yes ∧
    route check_a6d1dc385501_14 e = .yes ∧ e.performed check_a6d1dc385501_14.act = .yes ∧
    e.conformity check_a6d1dc385501_14.authority check_a6d1dc385501_14.act = .yes :=
  success_iff check_a6d1dc385501_14 e
example : tests check_a6d1dc385501_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十四条（节选）　测绘项目应当实行招标的，按照国家和省有关招投标的规定执行。
按明文援引核对办理
-/
def check_ba3a17fc959b_24 : Rule :=
  ⟨"测绘项目应当实行招标的，", "按照", "国家和省有关招投标的规定", "执行", .direct⟩
theorem rule_ba3a17fc959b_24 (e : Evidence) :
    review check_ba3a17fc959b_24 e = success check_ba3a17fc959b_24.mode ↔
    e.scope check_ba3a17fc959b_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba3a17fc959b_24.authority = .yes ∧ e.version check_ba3a17fc959b_24.authority = .yes ∧
    route check_ba3a17fc959b_24 e = .yes ∧ e.performed check_ba3a17fc959b_24.act = .yes ∧
    e.conformity check_ba3a17fc959b_24.authority check_ba3a17fc959b_24.act = .yes :=
  success_iff check_ba3a17fc959b_24 e
example : tests check_ba3a17fc959b_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第三十九条（节选）　本条第一款、第二款规定的审批的权限和程序按照国家有关地图管理的规定办理。
按明文援引核对办理
-/
def check_ba3a17fc959b_39 : Rule :=
  ⟨"本条第一款、第二款规定的审批的权限和程序", "按照", "国家有关地图管理的规定", "办理", .direct⟩
theorem rule_ba3a17fc959b_39 (e : Evidence) :
    review check_ba3a17fc959b_39 e = success check_ba3a17fc959b_39.mode ↔
    e.scope check_ba3a17fc959b_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba3a17fc959b_39.authority = .yes ∧ e.version check_ba3a17fc959b_39.authority = .yes ∧
    route check_ba3a17fc959b_39 e = .yes ∧ e.performed check_ba3a17fc959b_39.act = .yes ∧
    e.conformity check_ba3a17fc959b_39.authority check_ba3a17fc959b_39.act = .yes :=
  success_iff check_ba3a17fc959b_39 e
example : tests check_ba3a17fc959b_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第十五条（节选）　但同一项目用海中包含应当由国务院审批的海域使用类型的，按照国家规定执行。
按明文援引核对办理
-/
def check_fc170a2f30e4_15 : Rule :=
  ⟨"但同一项目用海中包含应当由国务院审批的海域使用类型的，", "按照", "国家规定", "执行", .direct⟩
theorem rule_fc170a2f30e4_15 (e : Evidence) :
    review check_fc170a2f30e4_15 e = success check_fc170a2f30e4_15.mode ↔
    e.scope check_fc170a2f30e4_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fc170a2f30e4_15.authority = .yes ∧ e.version check_fc170a2f30e4_15.authority = .yes ∧
    route check_fc170a2f30e4_15 e = .yes ∧ e.performed check_fc170a2f30e4_15.act = .yes ∧
    e.conformity check_fc170a2f30e4_15.authority check_fc170a2f30e4_15.act = .yes :=
  success_iff check_fc170a2f30e4_15 e
example : tests check_fc170a2f30e4_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第二十五条（节选）　行政裁决的具体程序和要求，按照国家和省的有关规定执行。
按明文援引核对办理
-/
def check_8e1f04055e97_25 : Rule :=
  ⟨"行政裁决的具体程序和要求，", "按照", "国家和省的有关规定", "执行", .direct⟩
theorem rule_8e1f04055e97_25 (e : Evidence) :
    review check_8e1f04055e97_25 e = success check_8e1f04055e97_25.mode ↔
    e.scope check_8e1f04055e97_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8e1f04055e97_25.authority = .yes ∧ e.version check_8e1f04055e97_25.authority = .yes ∧
    route check_8e1f04055e97_25 e = .yes ∧ e.performed check_8e1f04055e97_25.act = .yes ∧
    e.conformity check_8e1f04055e97_25.authority check_8e1f04055e97_25.act = .yes :=
  success_iff check_8e1f04055e97_25 e
example : tests check_8e1f04055e97_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第九十三条（节选）　驻粤高等学校、科研机构在本省开展科技创新活动的，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_85cd4dd0c58e_93 : Rule :=
  ⟨"驻粤高等学校、科研机构在本省开展科技创新活动的，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_85cd4dd0c58e_93 (e : Evidence) :
    review check_85cd4dd0c58e_93 e = success check_85cd4dd0c58e_93.mode ↔
    e.scope check_85cd4dd0c58e_93.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_85cd4dd0c58e_93.authority = .yes ∧ e.version check_85cd4dd0c58e_93.authority = .yes ∧
    route check_85cd4dd0c58e_93 e = .yes ∧ e.performed check_85cd4dd0c58e_93.act = .yes ∧
    e.conformity check_85cd4dd0c58e_93.authority check_85cd4dd0c58e_93.act = .yes :=
  success_iff check_85cd4dd0c58e_93 e
example : tests check_85cd4dd0c58e_93 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十八条（节选）　日常监督的程序，按照有关法律、法规、规章的规定执行。
按明文援引核对办理
-/
def check_c63a87e21e80_18 : Rule :=
  ⟨"日常监督的程序，", "按照", "有关法律、法规、规章的规定", "执行", .direct⟩
theorem rule_c63a87e21e80_18 (e : Evidence) :
    review check_c63a87e21e80_18 e = success check_c63a87e21e80_18.mode ↔
    e.scope check_c63a87e21e80_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c63a87e21e80_18.authority = .yes ∧ e.version check_c63a87e21e80_18.authority = .yes ∧
    route check_c63a87e21e80_18 e = .yes ∧ e.performed check_c63a87e21e80_18.act = .yes ∧
    e.conformity check_c63a87e21e80_18.authority check_c63a87e21e80_18.act = .yes :=
  success_iff check_c63a87e21e80_18 e
example : tests check_c63a87e21e80_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十七条（节选）　监察机关、机构编制管理机关和上级行政机关接到公民、法人和其他组织对行政机关变相设定或者实施行政许可的举报和投诉后，应当及时核实，按照前款规定处理，并将核实处理情况告知举报人或者投诉人。
按明文援引核对办理
-/
def check_dcb392ab084b_37 : Rule :=
  ⟨"监察机关、机构编制管理机关和上级行政机关接到公民、法人和其他组织对行政机关变相设定或者实施行政许可的举报和投诉后，应当及时核实，", "按照", "前款规定", "处理，并将核实处理情况告知举报人或者投诉人", .direct⟩
theorem rule_dcb392ab084b_37 (e : Evidence) :
    review check_dcb392ab084b_37 e = success check_dcb392ab084b_37.mode ↔
    e.scope check_dcb392ab084b_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dcb392ab084b_37.authority = .yes ∧ e.version check_dcb392ab084b_37.authority = .yes ∧
    route check_dcb392ab084b_37 e = .yes ∧ e.performed check_dcb392ab084b_37.act = .yes ∧
    e.conformity check_dcb392ab084b_37.authority check_dcb392ab084b_37.act = .yes :=
  success_iff check_dcb392ab084b_37 e
example : tests check_dcb392ab084b_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十八条（节选）　对符合社会救助条件的见义勇为人员及其家庭，依照有关法律法规的规定给予救助。
按明文援引核对办理
-/
def check_7bee37c14c0c_28 : Rule :=
  ⟨"对符合社会救助条件的见义勇为人员及其家庭，", "依照", "有关法律法规的规定", "给予救助", .direct⟩
theorem rule_7bee37c14c0c_28 (e : Evidence) :
    review check_7bee37c14c0c_28 e = success check_7bee37c14c0c_28.mode ↔
    e.scope check_7bee37c14c0c_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7bee37c14c0c_28.authority = .yes ∧ e.version check_7bee37c14c0c_28.authority = .yes ∧
    route check_7bee37c14c0c_28 e = .yes ∧ e.performed check_7bee37c14c0c_28.act = .yes ∧
    e.conformity check_7bee37c14c0c_28.authority check_7bee37c14c0c_28.act = .yes :=
  success_iff check_7bee37c14c0c_28 e
example : tests check_7bee37c14c0c_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十三条（节选）　铁路运输企业未派员对铁路线路安全保护区内施工现场进行安全监督的，由铁路监督管理机构依照《铁路安全管理条例》的有关规定处理。
按明文援引核对办理
-/
def check_e0da50bc38ba_43 : Rule :=
  ⟨"铁路运输企业未派员对铁路线路安全保护区内施工现场进行安全监督的，由铁路监督管理机构", "依照", "《铁路安全管理条例》的有关规定", "处理", .direct⟩
theorem rule_e0da50bc38ba_43 (e : Evidence) :
    review check_e0da50bc38ba_43 e = success check_e0da50bc38ba_43.mode ↔
    e.scope check_e0da50bc38ba_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e0da50bc38ba_43.authority = .yes ∧ e.version check_e0da50bc38ba_43.authority = .yes ∧
    route check_e0da50bc38ba_43 e = .yes ∧ e.performed check_e0da50bc38ba_43.act = .yes ∧
    e.conformity check_e0da50bc38ba_43.authority check_e0da50bc38ba_43.act = .yes :=
  success_iff check_e0da50bc38ba_43 e
example : tests check_e0da50bc38ba_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
