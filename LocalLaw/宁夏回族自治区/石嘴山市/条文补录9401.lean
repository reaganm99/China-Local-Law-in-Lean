import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十六条（节选）　涉及市人民政府制定的规章、县级以上人民政府及其办公室制定的规范性文件，县级以上监察委员会、人民法院、人民检察院制定的规范性文件，以及其他依法应当向本级或者上一级人大常委会报送的规范性文件的备案和审查，按照全国人民代表大会及其常务委员会和宁夏回族自治区人民代表大会及其常务委员会制定的相关法律、法规的规定执行。
按明文援引核对办理
-/
def check_0230585ca992_56 : Rule :=
  ⟨"涉及市人民政府制定的规章、县级以上人民政府及其办公室制定的规范性文件，县级以上监察委员会、人民法院、人民检察院制定的规范性文件，以及其他依法应当向本级或者上一级人大常委会报送的规范性文件的备案和审查，", "按照", "全国人民代表大会及其常务委员会和宁夏回族自治区人民代表大会及其常务委员会制定的相关法律、法规的规定", "执行", .direct⟩
theorem rule_0230585ca992_56 (e : Evidence) :
    review check_0230585ca992_56 e = success check_0230585ca992_56.mode ↔
    e.scope check_0230585ca992_56.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0230585ca992_56.authority = .yes ∧ e.version check_0230585ca992_56.authority = .yes ∧
    route check_0230585ca992_56 e = .yes ∧ e.performed check_0230585ca992_56.act = .yes ∧
    e.conformity check_0230585ca992_56.authority check_0230585ca992_56.act = .yes :=
  success_iff check_0230585ca992_56 e
example : tests check_0230585ca992_56 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十九条（节选）　建设单位应当在物业建成后，将供水、供电、供气、供热、通信、有线电视等设施，按照规定移交给专业经营服务单位进行维护管理。
按明文援引核对办理
-/
def check_e18d872fbe8c_49 : Rule :=
  ⟨"建设单位应当在物业建成后，将供水、供电、供气、供热、通信、有线电视等设施，", "按照", "规定", "移交给专业经营服务单位进行维护管理", .direct⟩
theorem rule_e18d872fbe8c_49 (e : Evidence) :
    review check_e18d872fbe8c_49 e = success check_e18d872fbe8c_49.mode ↔
    e.scope check_e18d872fbe8c_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e18d872fbe8c_49.authority = .yes ∧ e.version check_e18d872fbe8c_49.authority = .yes ∧
    route check_e18d872fbe8c_49 e = .yes ∧ e.performed check_e18d872fbe8c_49.act = .yes ∧
    e.conformity check_e18d872fbe8c_49.authority check_e18d872fbe8c_49.act = .yes :=
  success_iff check_e18d872fbe8c_49 e
example : tests check_e18d872fbe8c_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
