import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第六十条（节选）　招标代理机构违反本条例第三十条规定的，由有关行政监督部门给予警告、责令改正；情节严重的，报请国家、省有关行政监督部门暂停直至取消相应的招标代理资格。
程度条件与前段情形分开核对
-/
def check_c4f65ec0abb4_60 : Rule :=
  ⟨"招标代理机构违反本条例第三十条规定的", "由有关行政监督部门给予警告、责令改正", "情节严重的", "报请国家、省有关行政监督部门暂停直至取消相应的招标代理资格", .degree⟩
theorem rule_c4f65ec0abb4_60 (e : Evidence) :
    ((review check_c4f65ec0abb4_60 e).1 = .refer check_c4f65ec0abb4_60.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c4f65ec0abb4_60.first = .yes) ∧
    ((review check_c4f65ec0abb4_60 e).2 = .refer check_c4f65ec0abb4_60.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c4f65ec0abb4_60.second = .yes ∧ additional check_c4f65ec0abb4_60 e = .yes) :=
  review_iff check_c4f65ec0abb4_60 e
set_option maxRecDepth 4096 in
example : tests check_c4f65ec0abb4_60 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第六十一条（节选）　政府投资项目的招标人或者其委托的招标代理机构违反本条例第三十一条规定，未从政府或者政府有关部门组建的评标专家库中抽取确定专家的，由有关行政监督部门认定评标无效；情节严重的，给予警告。
程度条件与前段情形分开核对
-/
def check_c4f65ec0abb4_61 : Rule :=
  ⟨"政府投资项目的招标人或者其委托的招标代理机构违反本条例第三十一条规定，未从政府或者政府有关部门组建的评标专家库中抽取确定专家的", "由有关行政监督部门认定评标无效", "情节严重的", "给予警告", .degree⟩
theorem rule_c4f65ec0abb4_61 (e : Evidence) :
    ((review check_c4f65ec0abb4_61 e).1 = .refer check_c4f65ec0abb4_61.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c4f65ec0abb4_61.first = .yes) ∧
    ((review check_c4f65ec0abb4_61 e).2 = .refer check_c4f65ec0abb4_61.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c4f65ec0abb4_61.second = .yes ∧ additional check_c4f65ec0abb4_61 e = .yes) :=
  review_iff check_c4f65ec0abb4_61 e
set_option maxRecDepth 4096 in
example : tests check_c4f65ec0abb4_61 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
