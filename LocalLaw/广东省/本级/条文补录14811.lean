import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十一条（节选）　经营范围涉及前置许可事项的，应当按照相关批准文件表述；批准文件没有表述或者表述不规范的，参照国民经济行业分类表述。
两处明示条件及对应事项核对
-/
def check_9722add26f57_21 : Rule :=
  ⟨"经营范围涉及前置许可事项的", "应当按照相关批准文件表述", "批准文件没有表述或者表述不规范的", "参照国民经济行业分类表述", .independent⟩
theorem rule_9722add26f57_21 (e : Evidence) :
    ((review check_9722add26f57_21 e).1 = .refer check_9722add26f57_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9722add26f57_21.first = .yes) ∧
    ((review check_9722add26f57_21 e).2 = .refer check_9722add26f57_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9722add26f57_21.second = .yes ∧ additional check_9722add26f57_21 e = .yes) :=
  review_iff check_9722add26f57_21 e
set_option maxRecDepth 4096 in
example : tests check_9722add26f57_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十四条（节选）　政府部门及其工作人员未按照本条例履行职责的，由有关机关责令改正；情节严重的，对负有责任的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_9722add26f57_64 : Rule :=
  ⟨"政府部门及其工作人员未按照本条例履行职责的", "由有关机关责令改正", "情节严重的", "对负有责任的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_9722add26f57_64 (e : Evidence) :
    ((review check_9722add26f57_64 e).1 = .refer check_9722add26f57_64.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9722add26f57_64.first = .yes) ∧
    ((review check_9722add26f57_64 e).2 = .refer check_9722add26f57_64.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9722add26f57_64.second = .yes ∧ additional check_9722add26f57_64 e = .yes) :=
  review_iff check_9722add26f57_64 e
set_option maxRecDepth 4096 in
example : tests check_9722add26f57_64 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十六条（节选）　逾期未办理签注手续的，居住证使用功能中止；补办签注手续的，居住证的使用功能恢复，居住证持有人在居住地的居住年限自补办签注手续之日起连续计算。
两处明示条件及对应事项核对
-/
def check_a6d1dc385501_16 : Rule :=
  ⟨"逾期未办理签注手续的", "居住证使用功能中止", "补办签注手续的", "居住证的使用功能恢复，居住证持有人在居住地的居住年限自补办签注手续之日起连续计算", .independent⟩
theorem rule_a6d1dc385501_16 (e : Evidence) :
    ((review check_a6d1dc385501_16 e).1 = .refer check_a6d1dc385501_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6d1dc385501_16.first = .yes) ∧
    ((review check_a6d1dc385501_16 e).2 = .refer check_a6d1dc385501_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6d1dc385501_16.second = .yes ∧ additional check_a6d1dc385501_16 e = .yes) :=
  review_iff check_a6d1dc385501_16 e
set_option maxRecDepth 4096 in
example : tests check_a6d1dc385501_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
