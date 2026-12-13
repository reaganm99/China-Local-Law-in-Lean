import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第二条（节选）　本办法所称约见，是指代表对闭会期间参加省人大常委会统一安排组织的视察、专题调研、执法检查和代表小组活动中发现的重要问题，按照规定的程序以个人或者联名的方式，向本级或者下级有关国家机关负责人当面进行询问、提出问题，被约见人予以答复或者解决的活动。
定义的属类与限定语核对
-/
def check_72a3a43f4e28_2 : Rule :=
  ⟨"约见", "代表对闭会期间参加省人大常委会统一安排组织的视察、专题调研、执法检查和代表小组活动中发现的重要问题，按照规定的程序以个人或者联名的方式，向本级或者下级有关国家机关负责人当面进行询问、提出问题，被约见人予以答复或者解决", "活动", []⟩
theorem rule_72a3a43f4e28_2 (e : Evidence) :
    review check_72a3a43f4e28_2 e = .matched ↔ fits check_72a3a43f4e28_2 e :=
  matched_iff check_72a3a43f4e28_2 e
example : tests check_72a3a43f4e28_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第二条（节选）　本条例所称内部审计，是指对本单位及所属单位财政收支、财务收支、经济活动、数据资产管理、内部控制、风险管理、绩效管理等实施监督、评价和建议，以促进单位完善治理、防范风险、提质增效的活动。
定义的属类与限定语核对
-/
def check_2db6416b9e89_2 : Rule :=
  ⟨"内部审计", "对本单位及所属单位财政收支、财务收支、经济活动、数据资产管理、内部控制、风险管理、绩效管理等实施监督、评价和建议，以促进单位完善治理、防范风险、提质增效", "活动", []⟩
theorem rule_2db6416b9e89_2 (e : Evidence) :
    review check_2db6416b9e89_2 e = .matched ↔ fits check_2db6416b9e89_2 e :=
  matched_iff check_2db6416b9e89_2 e
example : tests check_2db6416b9e89_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第二条（节选）　本条例所称劳动和社会保障监察是指县级以上人民政府劳动和社会保障行政部门依法对用人单位、劳动和社会保障服务机构遵守劳动和社会保障法律、法规的情况进行监督检查，并对违法行为进行处理的行政执法行为。
定义的属类与限定语核对
-/
def check_09dc49391441_2 : Rule :=
  ⟨"劳动和社会保障监察", "县级以上人民政府劳动和社会保障行政部门依法对用人单位、劳动和社会保障服务机构遵守劳动和社会保障法律、法规的情况进行监督检查，并对违法行为进行处理", "行政执法行为", []⟩
theorem rule_09dc49391441_2 (e : Evidence) :
    review check_09dc49391441_2 e = .matched ↔ fits check_09dc49391441_2 e :=
  matched_iff check_09dc49391441_2 e
example : tests check_09dc49391441_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第五十六条（节选）　本条例所称二次供水，是指通过储存、加压等设施，将城镇公共供水和自建设施供水的集中式管道水经储存、加压后向用户提供用水的方式。
定义的属类与限定语核对
-/
def check_8d89cff50cae_56 : Rule :=
  ⟨"二次供水", "通过储存、加压等设施，将城镇公共供水和自建设施供水的集中式管道水经储存、加压后向用户提供用水", "方式", []⟩
theorem rule_8d89cff50cae_56 (e : Evidence) :
    review check_8d89cff50cae_56 e = .matched ↔ fits check_8d89cff50cae_56 e :=
  matched_iff check_8d89cff50cae_56 e
example : tests check_8d89cff50cae_56 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三条（节选）　本条例所称志愿服务，是指不以获取报酬为目的，自愿以自己的时间、知识、技能和体力等帮助他人、服务社会的公益性活动。
定义的属类与限定语核对
-/
def check_2ea001829bc1_3 : Rule :=
  ⟨"志愿服务", "不以获取报酬为目的，自愿以自己的时间、知识、技能和体力等帮助他人、服务社会", "公益性活动", []⟩
theorem rule_2ea001829bc1_3 (e : Evidence) :
    review check_2ea001829bc1_3 e = .matched ↔ fits check_2ea001829bc1_3 e :=
  matched_iff check_2ea001829bc1_3 e
example : tests check_2ea001829bc1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第五十九条（节选）　本条例所称的旅游经营者，是指旅行社、景区、网络旅游经营者以及为旅游者提供交通、住宿、餐饮、购物、娱乐等经营服务的单位或者个人。
定义的列明主体择一核对
-/
def check_f1ee77ccddae_59 : Rule :=
  ⟨"旅游经营者", "旅行社、景区、网络旅游经营者以及为旅游者提供交通、住宿、餐饮、购物、娱乐等经营服务", "单位", ["个人"]⟩
theorem rule_f1ee77ccddae_59 (e : Evidence) :
    review check_f1ee77ccddae_59 e = .matched ↔ fits check_f1ee77ccddae_59 e :=
  matched_iff check_f1ee77ccddae_59 e
example : tests check_f1ee77ccddae_59 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三条（节选）　本条例所称森林资源流转是指森林、林木的所有权人、使用权人或者林地的使用权人，不改变林地所有权性质和用途，依法将全部或者部分林权转移给他人的行为。
定义的属类与限定语核对
-/
def check_e2a8a2e390c8_3 : Rule :=
  ⟨"森林资源流转", "森林、林木的所有权人、使用权人或者林地的使用权人，不改变林地所有权性质和用途，依法将全部或者部分林权转移给他人", "行为", []⟩
theorem rule_e2a8a2e390c8_3 (e : Evidence) :
    review check_e2a8a2e390c8_3 e = .matched ↔ fits check_e2a8a2e390c8_3 e :=
  matched_iff check_e2a8a2e390c8_3 e
example : tests check_e2a8a2e390c8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二条（节选）　本条例所称行政执法，是指行政执法机关在对行政相对人实施行政管理活动中，执行法律、法规、规章的行为。
定义的属类与限定语核对
-/
def check_5c25e84629db_2 : Rule :=
  ⟨"行政执法", "行政执法机关在对行政相对人实施行政管理活动中，执行法律、法规、规章", "行为", []⟩
theorem rule_5c25e84629db_2 (e : Evidence) :
    review check_5c25e84629db_2 e = .matched ↔ fits check_5c25e84629db_2 e :=
  matched_iff check_5c25e84629db_2 e
example : tests check_5c25e84629db_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第三条（节选）　本条例所称集体协商，是指用人单位与职工一方就签订、履行集体合同进行平等协商的行为。
定义的属类与限定语核对
-/
def check_a22c73038ed0_3 : Rule :=
  ⟨"集体协商", "用人单位与职工一方就签订、履行集体合同进行平等协商", "行为", []⟩
theorem rule_a22c73038ed0_3 (e : Evidence) :
    review check_a22c73038ed0_3 e = .matched ↔ fits check_a22c73038ed0_3 e :=
  matched_iff check_a22c73038ed0_3 e
example : tests check_a22c73038ed0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
