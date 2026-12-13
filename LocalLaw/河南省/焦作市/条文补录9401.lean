import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十五条（节选）　新区开发、旧城改造以及住宅建设项目需要配建中小学校、幼儿园的，除政府组织建设外，可以委托开发建设单位根据中小学校、幼儿园专项规划及有关规定予以配建。
按明文援引核对办理
-/
def check_ac034c418a84_25 : Rule :=
  ⟨"新区开发、旧城改造以及住宅建设项目需要配建中小学校、幼儿园的，除政府组织建设外，可以委托开发建设单位", "根据", "中小学校、幼儿园专项规划及有关规定", "予以配建", .direct⟩
theorem rule_ac034c418a84_25 (e : Evidence) :
    review check_ac034c418a84_25 e = success check_ac034c418a84_25.mode ↔
    e.scope check_ac034c418a84_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ac034c418a84_25.authority = .yes ∧ e.version check_ac034c418a84_25.authority = .yes ∧
    route check_ac034c418a84_25 e = .yes ∧ e.performed check_ac034c418a84_25.act = .yes ∧
    e.conformity check_ac034c418a84_25.authority check_ac034c418a84_25.act = .yes :=
  success_iff check_ac034c418a84_25 e
example : tests check_ac034c418a84_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第十三条（节选）　养老服务机构按照有关规定享受税收优惠和行政事业性收费减免政策。
按明文援引核对办理
-/
def check_fcbba564cc12_13 : Rule :=
  ⟨"养老服务机构", "按照", "有关规定", "享受税收优惠和行政事业性收费减免政策", .direct⟩
theorem rule_fcbba564cc12_13 (e : Evidence) :
    review check_fcbba564cc12_13 e = success check_fcbba564cc12_13.mode ↔
    e.scope check_fcbba564cc12_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fcbba564cc12_13.authority = .yes ∧ e.version check_fcbba564cc12_13.authority = .yes ∧
    route check_fcbba564cc12_13 e = .yes ∧ e.performed check_fcbba564cc12_13.act = .yes ∧
    e.conformity check_fcbba564cc12_13.authority check_fcbba564cc12_13.act = .yes :=
  success_iff check_fcbba564cc12_13 e
example : tests check_fcbba564cc12_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第二十四条（节选）　房屋建筑、拆迁改造、市政基础设施施工、水利工程施工和道路建设工程施工等可能产生扬尘污染的施工项目，应当按照规定设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。
按明文援引核对办理
-/
def check_0abe56a7124d_24 : Rule :=
  ⟨"房屋建筑、拆迁改造、市政基础设施施工、水利工程施工和道路建设工程施工等可能产生扬尘污染的施工项目，应当", "按照", "规定", "设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .direct⟩
theorem rule_0abe56a7124d_24 (e : Evidence) :
    review check_0abe56a7124d_24 e = success check_0abe56a7124d_24.mode ↔
    e.scope check_0abe56a7124d_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0abe56a7124d_24.authority = .yes ∧ e.version check_0abe56a7124d_24.authority = .yes ∧
    route check_0abe56a7124d_24 e = .yes ∧ e.performed check_0abe56a7124d_24.act = .yes ∧
    e.conformity check_0abe56a7124d_24.authority check_0abe56a7124d_24.act = .yes :=
  success_iff check_0abe56a7124d_24 e
example : tests check_0abe56a7124d_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
