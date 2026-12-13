import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十八条（节选）　前款第四项规定的居民休息时间，按照《遂宁市城市管理条例》的相关规定执行。
按明文援引核对办理
-/
def check_5414b83900be_18 : Rule :=
  ⟨"前款第四项规定的居民休息时间，", "按照", "《遂宁市城市管理条例》的相关规定", "执行", .direct⟩
theorem rule_5414b83900be_18 (e : Evidence) :
    review check_5414b83900be_18 e = success check_5414b83900be_18.mode ↔
    e.scope check_5414b83900be_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5414b83900be_18.authority = .yes ∧ e.version check_5414b83900be_18.authority = .yes ∧
    route check_5414b83900be_18 e = .yes ∧ e.performed check_5414b83900be_18.act = .yes ∧
    e.conformity check_5414b83900be_18.authority check_5414b83900be_18.act = .yes :=
  success_iff check_5414b83900be_18 e
example : tests check_5414b83900be_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第三十五条（节选）　本条例所称建设项目，限于应当按照本条例规定落实海绵城市建设相关标准和技术规范的新建、改建、扩建项目。
按明文援引核对办理
-/
def check_e854c666f069_35 : Rule :=
  ⟨"本条例所称建设项目，限于应当", "按照", "本条例规定", "落实海绵城市建设相关标准和技术规范的新建、改建、扩建项目", .direct⟩
theorem rule_e854c666f069_35 (e : Evidence) :
    review check_e854c666f069_35 e = success check_e854c666f069_35.mode ↔
    e.scope check_e854c666f069_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e854c666f069_35.authority = .yes ∧ e.version check_e854c666f069_35.authority = .yes ∧
    route check_e854c666f069_35 e = .yes ∧ e.performed check_e854c666f069_35.act = .yes ∧
    e.conformity check_e854c666f069_35.authority check_e854c666f069_35.act = .yes :=
  success_iff check_e854c666f069_35 e
example : tests check_e854c666f069_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
