import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第十二条（节选）　市、区县人民政府应当根据国家、省有关规定，采取措施，推进水泥、玻璃、钢铁、垃圾发电等行业限期完成超低排放改造。
按明文援引核对办理
-/
def check_7dcdbfa21c99_12 : Rule :=
  ⟨"市、区县人民政府应当", "根据", "国家、省有关规定", "采取措施，推进水泥、玻璃、钢铁、垃圾发电等行业限期完成超低排放改造", .direct⟩
theorem rule_7dcdbfa21c99_12 (e : Evidence) :
    review check_7dcdbfa21c99_12 e = success check_7dcdbfa21c99_12.mode ↔
    e.scope check_7dcdbfa21c99_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7dcdbfa21c99_12.authority = .yes ∧ e.version check_7dcdbfa21c99_12.authority = .yes ∧
    route check_7dcdbfa21c99_12 e = .yes ∧ e.performed check_7dcdbfa21c99_12.act = .yes ∧
    e.conformity check_7dcdbfa21c99_12.authority check_7dcdbfa21c99_12.act = .yes :=
  success_iff check_7dcdbfa21c99_12 e
example : tests check_7dcdbfa21c99_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十四条（节选）　居民委员会、村民委员会、业主委员会、行业协会等在依法制定居民公约、村规民约、管理规约、行业协会章程时，可以根据本条例规定，对文明行为相关内容予以具体约定，由成员共同遵守。
按明文援引核对办理
-/
def check_e82a6e792077_24 : Rule :=
  ⟨"居民委员会、村民委员会、业主委员会、行业协会等在依法制定居民公约、村规民约、管理规约、行业协会章程时，可以", "根据", "本条例规定", "对文明行为相关内容予以具体约定，由成员共同遵守", .direct⟩
theorem rule_e82a6e792077_24 (e : Evidence) :
    review check_e82a6e792077_24 e = success check_e82a6e792077_24.mode ↔
    e.scope check_e82a6e792077_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e82a6e792077_24.authority = .yes ∧ e.version check_e82a6e792077_24.authority = .yes ∧
    route check_e82a6e792077_24 e = .yes ∧ e.performed check_e82a6e792077_24.act = .yes ∧
    e.conformity check_e82a6e792077_24.authority check_e82a6e792077_24.act = .yes :=
  success_iff check_e82a6e792077_24 e
example : tests check_e82a6e792077_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第五十三条（节选）　业主决定不选聘物业服务人，实行自行管理的，依照本条例相关规定执行。
按明文援引核对办理
-/
def check_4b20664d0edc_53 : Rule :=
  ⟨"业主决定不选聘物业服务人，实行自行管理的，", "依照", "本条例相关规定", "执行", .direct⟩
theorem rule_4b20664d0edc_53 (e : Evidence) :
    review check_4b20664d0edc_53 e = success check_4b20664d0edc_53.mode ↔
    e.scope check_4b20664d0edc_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4b20664d0edc_53.authority = .yes ∧ e.version check_4b20664d0edc_53.authority = .yes ∧
    route check_4b20664d0edc_53 e = .yes ∧ e.performed check_4b20664d0edc_53.act = .yes ∧
    e.conformity check_4b20664d0edc_53.authority check_4b20664d0edc_53.act = .yes :=
  success_iff check_4b20664d0edc_53 e
example : tests check_4b20664d0edc_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
