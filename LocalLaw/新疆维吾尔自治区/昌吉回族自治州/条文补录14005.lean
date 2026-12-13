import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第七条（节选）　新建、扩建、改建的建设项目，在再生水管网覆盖范围内的，应当建设再生水利用设施；不在再生水管网覆盖范围内的，鼓励自建再生水利用设施。
两处明示条件及对应事项核对
-/
def check_775e4a0c3ed5_7 : Rule :=
  ⟨"新建、扩建、改建的建设项目，在再生水管网覆盖范围内的", "应当建设再生水利用设施", "不在再生水管网覆盖范围内的", "鼓励自建再生水利用设施", .independent⟩
theorem rule_775e4a0c3ed5_7 (e : Evidence) :
    ((review check_775e4a0c3ed5_7 e).1 = .refer check_775e4a0c3ed5_7.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_775e4a0c3ed5_7.first = .yes) ∧
    ((review check_775e4a0c3ed5_7 e).2 = .refer check_775e4a0c3ed5_7.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_775e4a0c3ed5_7.second = .yes ∧ additional check_775e4a0c3ed5_7 e = .yes) :=
  review_iff check_775e4a0c3ed5_7 e
set_option maxRecDepth 4096 in
example : tests check_775e4a0c3ed5_7 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十四条（节选）　确定责任区时，所有权人、管理人、使用权人之间约定管理责任的，由约定的责任人负责；范围和权属不清或者有争议的，由县（市）、乡（镇）人民政府或者城乡容貌和环境卫生主管部门确定。
两处明示条件及对应事项核对
-/
def check_9c2b5acbd204_34 : Rule :=
  ⟨"确定责任区时，所有权人、管理人、使用权人之间约定管理责任的", "由约定的责任人负责", "范围和权属不清或者有争议的", "由县（市）、乡（镇）人民政府或者城乡容貌和环境卫生主管部门确定", .independent⟩
theorem rule_9c2b5acbd204_34 (e : Evidence) :
    ((review check_9c2b5acbd204_34 e).1 = .refer check_9c2b5acbd204_34.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c2b5acbd204_34.first = .yes) ∧
    ((review check_9c2b5acbd204_34 e).2 = .refer check_9c2b5acbd204_34.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c2b5acbd204_34.second = .yes ∧ additional check_9c2b5acbd204_34 e = .yes) :=
  review_iff check_9c2b5acbd204_34 e
set_option maxRecDepth 4096 in
example : tests check_9c2b5acbd204_34 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四十三条（节选）　违反本条例第二十七条规定，在乡村规划区内占用公共场所堆放粪便、柴草、垃圾等物品的，由城乡容貌和环境卫生主管部门或者其委托的组织责令改正；逾期不改正的，应当予以拆除。
后续条件和初始情形分开核对
-/
def check_9c2b5acbd204_43 : Rule :=
  ⟨"违反本条例第二十七条规定，在乡村规划区内占用公共场所堆放粪便、柴草、垃圾等物品的", "由城乡容貌和环境卫生主管部门或者其委托的组织责令改正", "逾期不改正的", "应当予以拆除", .later⟩
theorem rule_9c2b5acbd204_43 (e : Evidence) :
    ((review check_9c2b5acbd204_43 e).1 = .refer check_9c2b5acbd204_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c2b5acbd204_43.first = .yes) ∧
    ((review check_9c2b5acbd204_43 e).2 = .refer check_9c2b5acbd204_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9c2b5acbd204_43.second = .yes ∧ additional check_9c2b5acbd204_43 e = .yes) :=
  review_iff check_9c2b5acbd204_43 e
set_option maxRecDepth 4096 in
example : tests check_9c2b5acbd204_43 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement
