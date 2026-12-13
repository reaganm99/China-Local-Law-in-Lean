import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十四条（节选）　用户水表自然损坏无法计量的，按照用户前三个抄表周期的平均用水量收费；因特殊原因不能安装水表的，按照供用双方约定定量收费。
两处明示条件及对应事项核对
-/
def check_d57f67a8d2c5_24 : Rule :=
  ⟨"用户水表自然损坏无法计量的", "按照用户前三个抄表周期的平均用水量收费", "因特殊原因不能安装水表的", "按照供用双方约定定量收费", .independent⟩
theorem rule_d57f67a8d2c5_24 (e : Evidence) :
    ((review check_d57f67a8d2c5_24 e).1 = .refer check_d57f67a8d2c5_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d57f67a8d2c5_24.first = .yes) ∧
    ((review check_d57f67a8d2c5_24 e).2 = .refer check_d57f67a8d2c5_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d57f67a8d2c5_24.second = .yes ∧ additional check_d57f67a8d2c5_24 e = .yes) :=
  review_iff check_d57f67a8d2c5_24 e
set_option maxRecDepth 4096 in
example : tests check_d57f67a8d2c5_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
