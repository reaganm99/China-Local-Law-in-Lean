import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十七条（节选）　主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_f3d48d5c2350_27 : Rule := ⟨"主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_f3d48d5c2350_27 (e : Evidence) (c : Claim) :
    review check_f3d48d5c2350_27 e c = .matched ↔ matchesRule check_f3d48d5c2350_27 e c :=
  matches_iff check_f3d48d5c2350_27 e c
example : tests check_f3d48d5c2350_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十四条（节选）　海洋牧场建设主体在项目投入运行之日三十个工作日前，应当向原核准部门申请环境保护设施的验收。
义务接收对象核对
-/
def check_a6b684cc7f61_14 : Rule := ⟨"海洋牧场建设主体在项目投入运行之日三十个工作日前，", .obligation, none, "原核准部门", "申请", "环境保护设施的验收"⟩
theorem rule_a6b684cc7f61_14 (e : Evidence) (c : Claim) :
    review check_a6b684cc7f61_14 e c = .matched ↔ matchesRule check_a6b684cc7f61_14 e c :=
  matches_iff check_a6b684cc7f61_14 e c
example : tests check_a6b684cc7f61_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十条（节选）　对污染滨海湿地环境、破坏生态系统，损害社会公共利益的行为，符合法律规定的社会组织和检察机关可以依法向人民法院提起诉讼。
可选程序对象核对
-/
def check_d34e704fd617_30 : Rule := ⟨"对污染滨海湿地环境、破坏生态系统，损害社会公共利益的行为，符合法律规定的社会组织和检察机关", .permission, some "依法", "人民法院", "提起", "诉讼"⟩
theorem rule_d34e704fd617_30 (e : Evidence) (c : Claim) :
    review check_d34e704fd617_30 e c = .matched ↔ matchesRule check_d34e704fd617_30 e c :=
  matches_iff check_d34e704fd617_30 e c
example : tests check_d34e704fd617_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
