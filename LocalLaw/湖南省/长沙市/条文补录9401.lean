import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第五十一条（节选）　单位申请养犬的，参照本条例有关个人养犬的规定执行。
按参照援引核对办理
-/
def check_ec363f4c69fb_51 : Rule :=
  ⟨"单位申请养犬的，", "参照", "本条例有关个人养犬的规定", "执行", .analogous⟩
theorem rule_ec363f4c69fb_51 (e : Evidence) :
    review check_ec363f4c69fb_51 e = success check_ec363f4c69fb_51.mode ↔
    e.scope check_ec363f4c69fb_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ec363f4c69fb_51.authority = .yes ∧ e.version check_ec363f4c69fb_51.authority = .yes ∧
    route check_ec363f4c69fb_51 e = .yes ∧ e.performed check_ec363f4c69fb_51.act = .yes ∧
    e.conformity check_ec363f4c69fb_51.authority check_ec363f4c69fb_51.act = .yes :=
  success_iff check_ec363f4c69fb_51 e
example : tests check_ec363f4c69fb_51 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第九条（节选）　属建设项目配套工程的地下管线工程档案应当按照本条例的规定，与建设工程档案一并移交或者单独移交。
按明文援引核对办理
-/
def check_d5d0d0730aab_9 : Rule :=
  ⟨"属建设项目配套工程的地下管线工程档案应当", "按照", "本条例的规定", "与建设工程档案一并移交或者单独移交", .direct⟩
theorem rule_d5d0d0730aab_9 (e : Evidence) :
    review check_d5d0d0730aab_9 e = success check_d5d0d0730aab_9.mode ↔
    e.scope check_d5d0d0730aab_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d5d0d0730aab_9.authority = .yes ∧ e.version check_d5d0d0730aab_9.authority = .yes ∧
    route check_d5d0d0730aab_9 e = .yes ∧ e.performed check_d5d0d0730aab_9.act = .yes ∧
    e.conformity check_d5d0d0730aab_9.authority check_d5d0d0730aab_9.act = .yes :=
  success_iff check_d5d0d0730aab_9 e
example : tests check_d5d0d0730aab_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第十五条（节选）　大围山区域管理机构应当组织对大围山区域内生态资源和人文资源进行分类调查和等级评价，建立档案，编制资源保护名录，依照相关规定向社会公布。
按明文援引核对办理
-/
def check_23dc8af0ed94_15 : Rule :=
  ⟨"大围山区域管理机构应当组织对大围山区域内生态资源和人文资源进行分类调查和等级评价，建立档案，编制资源保护名录，", "依照", "相关规定", "向社会公布", .direct⟩
theorem rule_23dc8af0ed94_15 (e : Evidence) :
    review check_23dc8af0ed94_15 e = success check_23dc8af0ed94_15.mode ↔
    e.scope check_23dc8af0ed94_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_23dc8af0ed94_15.authority = .yes ∧ e.version check_23dc8af0ed94_15.authority = .yes ∧
    route check_23dc8af0ed94_15 e = .yes ∧ e.performed check_23dc8af0ed94_15.act = .yes ∧
    e.conformity check_23dc8af0ed94_15.authority check_23dc8af0ed94_15.act = .yes :=
  success_iff check_23dc8af0ed94_15 e
example : tests check_23dc8af0ed94_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十条（节选）　遗体因特殊原因需要运出本市的，按照国家、省有关规定执行。
按明文援引核对办理
-/
def check_7017398b2769_20 : Rule :=
  ⟨"遗体因特殊原因需要运出本市的，", "按照", "国家、省有关规定", "执行", .direct⟩
theorem rule_7017398b2769_20 (e : Evidence) :
    review check_7017398b2769_20 e = success check_7017398b2769_20.mode ↔
    e.scope check_7017398b2769_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7017398b2769_20.authority = .yes ∧ e.version check_7017398b2769_20.authority = .yes ∧
    route check_7017398b2769_20 e = .yes ∧ e.performed check_7017398b2769_20.act = .yes ∧
    e.conformity check_7017398b2769_20.authority check_7017398b2769_20.act = .yes :=
  success_iff check_7017398b2769_20 e
example : tests check_7017398b2769_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第六十三条（节选）　长沙高新技术产业开发区管理委员会依照市人民政府规定在本区域内履行生活垃圾管理职责。
按明文援引核对办理
-/
def check_9a13eacbc090_63 : Rule :=
  ⟨"长沙高新技术产业开发区管理委员会", "依照", "市人民政府规定", "在本区域内履行生活垃圾管理职责", .direct⟩
theorem rule_9a13eacbc090_63 (e : Evidence) :
    review check_9a13eacbc090_63 e = success check_9a13eacbc090_63.mode ↔
    e.scope check_9a13eacbc090_63.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9a13eacbc090_63.authority = .yes ∧ e.version check_9a13eacbc090_63.authority = .yes ∧
    route check_9a13eacbc090_63 e = .yes ∧ e.performed check_9a13eacbc090_63.act = .yes ∧
    e.conformity check_9a13eacbc090_63.authority check_9a13eacbc090_63.act = .yes :=
  success_iff check_9a13eacbc090_63 e
example : tests check_9a13eacbc090_63 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
