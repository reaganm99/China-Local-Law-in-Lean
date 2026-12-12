import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_3cc0e546483a_20 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_3cc0e546483a_20 (e : Evidence) (c : Claim) :
    review check_3cc0e546483a_20 e c = .matched ↔ matchesRule check_3cc0e546483a_20 e c :=
  matches_iff check_3cc0e546483a_20 e c
example : tests check_3cc0e546483a_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十四条（节选）　建设项目开工前，建设单位应当向城建档案管理机构申请查明地下供水管网情况，
义务接收对象核对
-/
def check_10e8fa9cbdc0_14 : Rule := ⟨"建设项目开工前，建设单位", .obligation, none, "城建档案管理机构", "申请", "查明地下供水管网情况"⟩
theorem rule_10e8fa9cbdc0_14 (e : Evidence) (c : Claim) :
    review check_10e8fa9cbdc0_14 e c = .matched ↔ matchesRule check_10e8fa9cbdc0_14 e c :=
  matches_iff check_10e8fa9cbdc0_14 e c
example : tests check_10e8fa9cbdc0_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第三十二条（节选）　对污染黄海湿地环境、破坏黄海湿地生态系统，损害公共利益的行为，检察机关和符合法律规定的社会组织可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_621d53efe274_32 : Rule := ⟨"对污染黄海湿地环境、破坏黄海湿地生态系统，损害公共利益的行为，检察机关和符合法律规定的社会组织", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_621d53efe274_32 (e : Evidence) (c : Claim) :
    review check_621d53efe274_32 e c = .matched ↔ matchesRule check_621d53efe274_32 e c :=
  matches_iff check_621d53efe274_32 e c
example : tests check_621d53efe274_32 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
