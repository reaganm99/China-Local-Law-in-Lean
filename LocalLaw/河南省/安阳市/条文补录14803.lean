import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十三条（节选）　违反本条例第十九条规定，在中小学校、幼儿园用地范围内、围墙上建造或者倚建与教育教学无关的建筑物、构筑物及其他设施的，由城管执法部门责令停止建设、限期拆除；逾期不拆除的，由本级人民政府责成有关部门依法强制拆除。
后续条件和初始情形分开核对
-/
def check_1854fdbb75aa_33 : Rule :=
  ⟨"违反本条例第十九条规定，在中小学校、幼儿园用地范围内、围墙上建造或者倚建与教育教学无关的建筑物、构筑物及其他设施的", "由城管执法部门责令停止建设、限期拆除", "逾期不拆除的", "由本级人民政府责成有关部门依法强制拆除", .later⟩
theorem rule_1854fdbb75aa_33 (e : Evidence) :
    ((review check_1854fdbb75aa_33 e).1 = .refer check_1854fdbb75aa_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1854fdbb75aa_33.first = .yes) ∧
    ((review check_1854fdbb75aa_33 e).2 = .refer check_1854fdbb75aa_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1854fdbb75aa_33.second = .yes ∧ additional check_1854fdbb75aa_33 e = .yes) :=
  review_iff check_1854fdbb75aa_33 e
set_option maxRecDepth 4096 in
example : tests check_1854fdbb75aa_33 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十四条（节选）　违反本条例第二十条第二款规定，毗邻现有中小学校、幼儿园建筑物、构筑物和其他设施妨碍学校的通风、采光和日照，或者影响中小学校、幼儿园规划建设实施的，由城管执法部门责令停止建设、限期拆除；逾期不拆除的，由本级人民政府责成有关部门依法强制拆除。
后续条件和初始情形分开核对
-/
def check_1854fdbb75aa_34 : Rule :=
  ⟨"违反本条例第二十条第二款规定，毗邻现有中小学校、幼儿园建筑物、构筑物和其他设施妨碍学校的通风、采光和日照，或者影响中小学校、幼儿园规划建设实施的", "由城管执法部门责令停止建设、限期拆除", "逾期不拆除的", "由本级人民政府责成有关部门依法强制拆除", .later⟩
theorem rule_1854fdbb75aa_34 (e : Evidence) :
    ((review check_1854fdbb75aa_34 e).1 = .refer check_1854fdbb75aa_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1854fdbb75aa_34.first = .yes) ∧
    ((review check_1854fdbb75aa_34 e).2 = .refer check_1854fdbb75aa_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1854fdbb75aa_34.second = .yes ∧ additional check_1854fdbb75aa_34 e = .yes) :=
  review_iff check_1854fdbb75aa_34 e
set_option maxRecDepth 4096 in
example : tests check_1854fdbb75aa_34 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
