import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十六条（节选）　经审查批准的设计文件，涉及建筑物位置、立面、层数、平面、使用功能、建筑结构、公共利益、公共安全或者工程建设强制性标准的，任何组织或者个人不得擅自修改；确需修改的，应当由原设计单位或者具有相应资质等级的设计单位提出修改方案，经原审查批准的部门审查批准后，方可修改。
两处明示条件及对应事项核对
-/
def check_0fff5969e256_16 : Rule :=
  ⟨"经审查批准的设计文件，涉及建筑物位置、立面、层数、平面、使用功能、建筑结构、公共利益、公共安全或者工程建设强制性标准的", "任何组织或者个人不得擅自修改", "确需修改的", "应当由原设计单位或者具有相应资质等级的设计单位提出修改方案，经原审查批准的部门审查批准后，方可修改", .independent⟩
theorem rule_0fff5969e256_16 (e : Evidence) :
    ((review check_0fff5969e256_16 e).1 = .refer check_0fff5969e256_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0fff5969e256_16.first = .yes) ∧
    ((review check_0fff5969e256_16 e).2 = .refer check_0fff5969e256_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0fff5969e256_16.second = .yes ∧ additional check_0fff5969e256_16 e = .yes) :=
  review_iff check_0fff5969e256_16 e
set_option maxRecDepth 4096 in
example : tests check_0fff5969e256_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
