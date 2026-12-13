import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十一条（节选）　市场开办者应当对农贸市场道路、消防、安全、给排水、供电、市容环境卫生等基础配套设施进行维护维修，
对字限定与同案行为核对
-/
def check_e89975e9bbcb_21 : Rule :=
  ⟨"市场开办者", false, .regarding, "农贸市场道路、消防、安全、给排水、供电、市容环境卫生等基础配套设施", "进行", "维护维修"⟩
theorem rule_e89975e9bbcb_21 (e : Evidence) :
    review check_e89975e9bbcb_21 e = .matched ↔ confirmed check_e89975e9bbcb_21 e :=
  matched_iff check_e89975e9bbcb_21 e
example : tests check_e89975e9bbcb_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二十四条（节选）　道路两侧及隔离带种植的树木或者其他植物，应当与交通设施保持必要的距离，
与字限定与同案行为核对
-/
def check_7a4e2b8569ae_24 : Rule :=
  ⟨"道路两侧及隔离带种植的树木或者其他植物，", false, .withParty, "交通设施", "保持", "必要的距离"⟩
theorem rule_7a4e2b8569ae_24 (e : Evidence) :
    review check_7a4e2b8569ae_24 e = .matched ↔ confirmed check_7a4e2b8569ae_24 e :=
  matched_iff check_7a4e2b8569ae_24 e
example : tests check_7a4e2b8569ae_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第二十六条（节选）　村（居）民委员会、业主委员会、行业协会在依法组织制定的村（居）民公约、管理规约、协会章程中，应当对文明行为相关内容进行约定，
对字限定与同案行为核对
-/
def check_5414b83900be_26 : Rule :=
  ⟨"村（居）民委员会、业主委员会、行业协会在依法组织制定的村（居）民公约、管理规约、协会章程中，", false, .regarding, "文明行为相关内容", "进行", "约定"⟩
theorem rule_5414b83900be_26 (e : Evidence) :
    review check_5414b83900be_26 e = .matched ↔ confirmed check_5414b83900be_26 e :=
  matched_iff check_5414b83900be_26 e
example : tests check_5414b83900be_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第三十二条（节选）　物业服务合同解除或者终止的，物业服务人应当在退出物业服务项目三十日前在物业服务区域显著位置公示，
在字限定与同案行为核对
-/
def check_8fcc0df56b5b_32 : Rule :=
  ⟨"物业服务合同解除或者终止的，物业服务人", false, .setting, "退出物业服务项目三十日前在物业服务区域显著位置", "公示", ""⟩
theorem rule_8fcc0df56b5b_32 (e : Evidence) :
    review check_8fcc0df56b5b_32 e = .matched ↔ confirmed check_8fcc0df56b5b_32 e :=
  matched_iff check_8fcc0df56b5b_32 e
example : tests check_8fcc0df56b5b_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
