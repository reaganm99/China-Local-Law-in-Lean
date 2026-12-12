import Std

/- 《宁夏回族自治区预防接种管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2008-11-28，施行日 2009-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区预防接种管理条例»

/- 原文
第三十六条　卫生行政主管部门和食品药品监督管理部门应当建立举报制度，公布举报电话、信箱或者电子邮箱，受理对违反本条例规定行为的举报，并及时依法进行处理。
-/

/- 全条。主管部门须建立举报制度，公布电话、信箱或电子邮箱，受理举报并及时依法处理。 -/
def article36ReportSystemCompliant
    (system phone mailbox email accepts timelyLawfulHandling : Bool) : Bool :=
  system && (phone || mailbox || email) && accepts && timelyLawfulHandling

theorem article36_report_channel_requirement :
    article36ReportSystemCompliant true false false true true true = true ∧
      article36ReportSystemCompliant true false false false true true = false := by
  decide

example : article36ReportSystemCompliant true false true false true true = true := by decide
example : article36ReportSystemCompliant true true false false true false = false := by decide

/- 原文
第四十八条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。逾期不申请行政复议，也不提起行政诉讼，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
-/

/- 全条。当事人不服可依法申请复议或向法院起诉。逾期未申请复议、未起诉且未履行决定的，由作出处罚决定的机关向法院申请强制执行。 -/
def article48ReviewOrSuitAvailable (disagrees : Bool) : Bool := disagrees

def article48AuthorityAppliesToCourt (deadlinePassed reviewFiled suitFiled performed : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !performed

theorem article48_court_enforcement_application :
    article48AuthorityAppliesToCourt true false false false = true := by
  decide

example : article48AuthorityAppliesToCourt true false false false = true := by decide
example : article48AuthorityAppliesToCourt true false true false = false := by decide
example : article48AuthorityAppliesToCourt false false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区预防接种管理条例»
