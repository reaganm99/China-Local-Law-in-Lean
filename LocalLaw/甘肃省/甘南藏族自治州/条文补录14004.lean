import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十一条（节选）　采用书面征求意见的，应当将征求意见书直接送达业主；无法直接送达的，应当在物业管理区域内显著位置公示。
两处明示条件及对应事项核对
-/
def check_594403bd1123_11 : Rule :=
  ⟨"采用书面征求意见的", "应当将征求意见书直接送达业主", "无法直接送达的", "应当在物业管理区域内显著位置公示", .independent⟩
theorem rule_594403bd1123_11 (e : Evidence) :
    ((review check_594403bd1123_11 e).1 = .refer check_594403bd1123_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_594403bd1123_11.first = .yes) ∧
    ((review check_594403bd1123_11 e).2 = .refer check_594403bd1123_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_594403bd1123_11.second = .yes ∧ additional check_594403bd1123_11 e = .yes) :=
  review_iff check_594403bd1123_11 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十条（节选）　业主违反物业服务合同约定逾期不支付物业服务费的，物业服务人可以催告其在合理期限内支付；合理期限届满仍不支付的，物业服务人可以依法申请仲裁或者提起诉讼。
两处明示条件及对应事项核对
-/
def check_594403bd1123_20 : Rule :=
  ⟨"业主违反物业服务合同约定逾期不支付物业服务费的", "物业服务人可以催告其在合理期限内支付", "合理期限届满仍不支付的", "物业服务人可以依法申请仲裁或者提起诉讼", .independent⟩
theorem rule_594403bd1123_20 (e : Evidence) :
    ((review check_594403bd1123_20 e).1 = .refer check_594403bd1123_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_594403bd1123_20.first = .yes) ∧
    ((review check_594403bd1123_20 e).2 = .refer check_594403bd1123_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_594403bd1123_20.second = .yes ∧ additional check_594403bd1123_20 e = .yes) :=
  review_iff check_594403bd1123_20 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_20 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十八条（节选）　建设拆除同时进行的，应当安排过渡的公共文化设施；公共文化设施新建后，原有设施能够继续发挥作用的，应当作为公共文化设施予以保留并对公众开放。
两处明示条件及对应事项核对
-/
def check_0d34c929c5ad_18 : Rule :=
  ⟨"建设拆除同时进行的", "应当安排过渡的公共文化设施", "公共文化设施新建后，原有设施能够继续发挥作用的", "应当作为公共文化设施予以保留并对公众开放", .independent⟩
theorem rule_0d34c929c5ad_18 (e : Evidence) :
    ((review check_0d34c929c5ad_18 e).1 = .refer check_0d34c929c5ad_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0d34c929c5ad_18.first = .yes) ∧
    ((review check_0d34c929c5ad_18 e).2 = .refer check_0d34c929c5ad_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0d34c929c5ad_18.second = .yes ∧ additional check_0d34c929c5ad_18 e = .yes) :=
  review_iff check_0d34c929c5ad_18 e
set_option maxRecDepth 4096 in
example : tests check_0d34c929c5ad_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
