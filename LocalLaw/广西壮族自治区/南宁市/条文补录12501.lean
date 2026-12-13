import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第十一条（节选）　违法小广告中标明通信工具号码、互联网用户账号的，由查处机关核实后，通知违法行为人接受处理；拒不接受处理的，查处机关应当将违法事实通知有关电信业务经营者、互联网信息服务提供者，由其根据服务协议采取暂停该号码的通信服务或者暂停账号使用等相关措施。
后续条件和初始情形分开核对
-/
def check_cdbf14db2846_11 : Rule :=
  ⟨"违法小广告中标明通信工具号码、互联网用户账号的", "由查处机关核实后，通知违法行为人接受处理", "拒不接受处理的", "查处机关应当将违法事实通知有关电信业务经营者、互联网信息服务提供者，由其根据服务协议采取暂停该号码的通信服务或者暂停账号使用等相关措施", .later⟩
theorem rule_cdbf14db2846_11 (e : Evidence) :
    ((review check_cdbf14db2846_11 e).1 = .refer check_cdbf14db2846_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cdbf14db2846_11.first = .yes) ∧
    ((review check_cdbf14db2846_11 e).2 = .refer check_cdbf14db2846_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cdbf14db2846_11.second = .yes ∧ additional check_cdbf14db2846_11 e = .yes) :=
  review_iff check_cdbf14db2846_11 e
set_option maxRecDepth 4096 in
example : tests check_cdbf14db2846_11 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
