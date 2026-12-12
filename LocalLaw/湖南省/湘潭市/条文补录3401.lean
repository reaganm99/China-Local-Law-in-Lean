import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第三十条（节选）　国家机关及其工作人员有下列情形之一的，由其所在单位、监察机关或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任：（一）违法批准在灌区专项规划范围内建设的；（二）不执行供水调度、防汛抗旱调度命令的；（三）发现破坏灌区工程的违法行为或者接到对违法行为的举报不及时查处的；（四）侵占、挪用、截留水利资金、水费的；（五）违法实施行政处罚的；（六）有其他玩忽职守、滥用职权或者徇私舞弊行为的。
列举行为处分核对
-/
def check_21aae30947d7_30 : Rule := ⟨"国家机关及其工作人员", "由其所在单位、监察机关或者上级主管部门给予处分", some "其所在单位、监察机关或者上级主管部门", none, .discipline,
    "违法批准在灌区专项规划范围内建设的", ["不执行供水调度、防汛抗旱调度命令的", "发现破坏灌区工程的违法行为或者接到对违法行为的举报不及时查处的", "侵占、挪用、截留水利资金、水费的", "违法实施行政处罚的", "有其他玩忽职守、滥用职权或者徇私舞弊行为的"]⟩
theorem rule_21aae30947d7_30 (e : Evidence) :
    review check_21aae30947d7_30 e = .matched ↔ supported check_21aae30947d7_30 e :=
  matched_iff check_21aae30947d7_30 e
example : tests check_21aae30947d7_30 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
