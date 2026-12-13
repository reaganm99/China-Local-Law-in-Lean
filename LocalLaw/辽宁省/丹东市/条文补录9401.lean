import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十条（节选）　严格执行请示报告制度，立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_ceb1fe453721_10 : Rule :=
  ⟨"严格执行请示报告制度，立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_ceb1fe453721_10 (e : Evidence) :
    review check_ceb1fe453721_10 e = success check_ceb1fe453721_10.mode ↔
    e.scope check_ceb1fe453721_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ceb1fe453721_10.authority = .yes ∧ e.version check_ceb1fe453721_10.authority = .yes ∧
    route check_ceb1fe453721_10 e = .yes ∧ e.performed check_ceb1fe453721_10.act = .yes ∧
    e.conformity check_ceb1fe453721_10.authority check_ceb1fe453721_10.act = .yes :=
  success_iff check_ceb1fe453721_10 e
example : tests check_ceb1fe453721_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十四条（节选）　市人民代表大会代表提出的建议、批评和意见，依照法律和有关规定办理。
按明文援引核对办理
-/
def check_62d3c5eccecc_34 : Rule :=
  ⟨"市人民代表大会代表提出的建议、批评和意见，", "依照", "法律和有关规定", "办理", .direct⟩
theorem rule_62d3c5eccecc_34 (e : Evidence) :
    review check_62d3c5eccecc_34 e = success check_62d3c5eccecc_34.mode ↔
    e.scope check_62d3c5eccecc_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_62d3c5eccecc_34.authority = .yes ∧ e.version check_62d3c5eccecc_34.authority = .yes ∧
    route check_62d3c5eccecc_34 e = .yes ∧ e.performed check_62d3c5eccecc_34.act = .yes ∧
    e.conformity check_62d3c5eccecc_34.authority check_62d3c5eccecc_34.act = .yes :=
  success_iff check_62d3c5eccecc_34 e
example : tests check_62d3c5eccecc_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_62d3c5eccecc_42 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_62d3c5eccecc_42 (e : Evidence) :
    review check_62d3c5eccecc_42 e = success check_62d3c5eccecc_42.mode ↔
    e.scope check_62d3c5eccecc_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_62d3c5eccecc_42.authority = .yes ∧ e.version check_62d3c5eccecc_42.authority = .yes ∧
    route check_62d3c5eccecc_42 e = .yes ∧ e.performed check_62d3c5eccecc_42.act = .yes ∧
    e.conformity check_62d3c5eccecc_42.authority check_62d3c5eccecc_42.act = .yes :=
  success_iff check_62d3c5eccecc_42 e
example : tests check_62d3c5eccecc_42 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第九条（节选）　流域性、区域性等国家、省管河道的管理范围，按照有关规定执行。
按明文援引核对办理
-/
def check_094012389146_9 : Rule :=
  ⟨"流域性、区域性等国家、省管河道的管理范围，", "按照", "有关规定", "执行", .direct⟩
theorem rule_094012389146_9 (e : Evidence) :
    review check_094012389146_9 e = success check_094012389146_9.mode ↔
    e.scope check_094012389146_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_094012389146_9.authority = .yes ∧ e.version check_094012389146_9.authority = .yes ∧
    route check_094012389146_9 e = .yes ∧ e.performed check_094012389146_9.act = .yes ∧
    e.conformity check_094012389146_9.authority check_094012389146_9.act = .yes :=
  success_iff check_094012389146_9 e
example : tests check_094012389146_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
