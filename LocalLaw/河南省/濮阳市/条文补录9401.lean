import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第二十六条（节选）　新区开发、旧城改造以及住宅建设项目需要配建中小学校、幼儿园的，除政府投资建设外，可以由开发建设单位根据中小学校、幼儿园布局规划及有关规定予以配建。
按明文援引核对办理
-/
def check_27540e950a77_26 : Rule :=
  ⟨"新区开发、旧城改造以及住宅建设项目需要配建中小学校、幼儿园的，除政府投资建设外，可以由开发建设单位", "根据", "中小学校、幼儿园布局规划及有关规定", "予以配建", .direct⟩
theorem rule_27540e950a77_26 (e : Evidence) :
    review check_27540e950a77_26 e = success check_27540e950a77_26.mode ↔
    e.scope check_27540e950a77_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_27540e950a77_26.authority = .yes ∧ e.version check_27540e950a77_26.authority = .yes ∧
    route check_27540e950a77_26 e = .yes ∧ e.performed check_27540e950a77_26.act = .yes ∧
    e.conformity check_27540e950a77_26.authority check_27540e950a77_26.act = .yes :=
  success_iff check_27540e950a77_26 e
example : tests check_27540e950a77_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第七十三条（节选）　市人民政府规章的审查程序，按照《河南省各级人民代表大会常务委员会规范性文件备案审查条例》和市人民代表大会及其常务委员会的有关规定执行。
按明文援引核对办理
-/
def check_8197d3d17f94_73 : Rule :=
  ⟨"市人民政府规章的审查程序，", "按照", "《河南省各级人民代表大会常务委员会规范性文件备案审查条例》和市人民代表大会及其常务委员会的有关规定", "执行", .direct⟩
theorem rule_8197d3d17f94_73 (e : Evidence) :
    review check_8197d3d17f94_73 e = success check_8197d3d17f94_73.mode ↔
    e.scope check_8197d3d17f94_73.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8197d3d17f94_73.authority = .yes ∧ e.version check_8197d3d17f94_73.authority = .yes ∧
    route check_8197d3d17f94_73 e = .yes ∧ e.performed check_8197d3d17f94_73.act = .yes ∧
    e.conformity check_8197d3d17f94_73.authority check_8197d3d17f94_73.act = .yes :=
  success_iff check_8197d3d17f94_73 e
example : tests check_8197d3d17f94_73 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
