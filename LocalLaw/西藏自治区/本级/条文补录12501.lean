import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十三条（节选）　全国人民代表大会专门委员会对自治区人民代表大会常务委员会报请批准的自治条例、单行条例审查提出意见或者修改建议的，由自治区人民代表大会常务委员会工作机构说明情况；需要作修改的，按法规修改程序进行修改后，在规定期限内向全国人民代表大会有关的专门委员会反馈。
两处明示条件及对应事项核对
-/
def check_53969ad9ee78_73 : Rule :=
  ⟨"全国人民代表大会专门委员会对自治区人民代表大会常务委员会报请批准的自治条例、单行条例审查提出意见或者修改建议的", "由自治区人民代表大会常务委员会工作机构说明情况", "需要作修改的", "按法规修改程序进行修改后，在规定期限内向全国人民代表大会有关的专门委员会反馈", .independent⟩
theorem rule_53969ad9ee78_73 (e : Evidence) :
    ((review check_53969ad9ee78_73 e).1 = .refer check_53969ad9ee78_73.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_53969ad9ee78_73.first = .yes) ∧
    ((review check_53969ad9ee78_73 e).2 = .refer check_53969ad9ee78_73.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_53969ad9ee78_73.second = .yes ∧ additional check_53969ad9ee78_73 e = .yes) :=
  review_iff check_53969ad9ee78_73 e
set_option maxRecDepth 4096 in
example : tests check_53969ad9ee78_73 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第二十五条（节选）　财政部门对违反财政法律、法规行为的，可以按照有关规定暂停拨付或者核减与违法行为直接有关的款项；已经拨付的，可以责令其暂停使用或者予以收回。
两处明示条件及对应事项核对
-/
def check_0ca0e597db78_25 : Rule :=
  ⟨"财政部门对违反财政法律、法规行为的", "可以按照有关规定暂停拨付或者核减与违法行为直接有关的款项", "已经拨付的", "可以责令其暂停使用或者予以收回", .independent⟩
theorem rule_0ca0e597db78_25 (e : Evidence) :
    ((review check_0ca0e597db78_25 e).1 = .refer check_0ca0e597db78_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ca0e597db78_25.first = .yes) ∧
    ((review check_0ca0e597db78_25 e).2 = .refer check_0ca0e597db78_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0ca0e597db78_25.second = .yes ∧ additional check_0ca0e597db78_25 e = .yes) :=
  review_iff check_0ca0e597db78_25 e
set_option maxRecDepth 4096 in
example : tests check_0ca0e597db78_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
