import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第二十一条（节选）　华侨在本市投资经营所得合法利润用于公益捐赠的，其捐赠部分依法享受税收优惠；捐赠物资的，依法减征或者免征关税和进口环节的增值税。
两处明示条件及对应事项核对
-/
def check_1e1b99f27bb0_21 : Rule :=
  ⟨"华侨在本市投资经营所得合法利润用于公益捐赠的", "其捐赠部分依法享受税收优惠", "捐赠物资的", "依法减征或者免征关税和进口环节的增值税", .independent⟩
theorem rule_1e1b99f27bb0_21 (e : Evidence) :
    ((review check_1e1b99f27bb0_21 e).1 = .refer check_1e1b99f27bb0_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1e1b99f27bb0_21.first = .yes) ∧
    ((review check_1e1b99f27bb0_21 e).2 = .refer check_1e1b99f27bb0_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_1e1b99f27bb0_21.second = .yes ∧ additional check_1e1b99f27bb0_21 e = .yes) :=
  review_iff check_1e1b99f27bb0_21 e
set_option maxRecDepth 4096 in
example : tests check_1e1b99f27bb0_21 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第四十二条（节选）　突发环境事件或者环境污染案件中需要处置固体废物的，由有关责任人按照规定处置；无明确责任人的，由所在地的区人民政府、江北新区管理机构组织代为处置。
两处明示条件及对应事项核对
-/
def check_121b064c85d5_42 : Rule :=
  ⟨"突发环境事件或者环境污染案件中需要处置固体废物的", "由有关责任人按照规定处置", "无明确责任人的", "由所在地的区人民政府、江北新区管理机构组织代为处置", .independent⟩
theorem rule_121b064c85d5_42 (e : Evidence) :
    ((review check_121b064c85d5_42 e).1 = .refer check_121b064c85d5_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_121b064c85d5_42.first = .yes) ∧
    ((review check_121b064c85d5_42 e).2 = .refer check_121b064c85d5_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_121b064c85d5_42.second = .yes ∧ additional check_121b064c85d5_42 e = .yes) :=
  review_iff check_121b064c85d5_42 e
set_option maxRecDepth 4096 in
example : tests check_121b064c85d5_42 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十五条（节选）　符合法律、法规规定生育子女的夫妻，女方在享受国家规定产假的基础上，延长产假六十天，剖宫产、助娩产等难产的，另行延长产假十五天；一次生育多胞胎的，每多生育一个婴儿，可以增加产假十五天。
两处明示条件及对应事项核对
-/
def check_b4f23f7b5c93_35 : Rule :=
  ⟨"符合法律、法规规定生育子女的夫妻，女方在享受国家规定产假的基础上，延长产假六十天，剖宫产、助娩产等难产的", "另行延长产假十五天", "一次生育多胞胎的", "每多生育一个婴儿，可以增加产假十五天", .independent⟩
theorem rule_b4f23f7b5c93_35 (e : Evidence) :
    ((review check_b4f23f7b5c93_35 e).1 = .refer check_b4f23f7b5c93_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b4f23f7b5c93_35.first = .yes) ∧
    ((review check_b4f23f7b5c93_35 e).2 = .refer check_b4f23f7b5c93_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b4f23f7b5c93_35.second = .yes ∧ additional check_b4f23f7b5c93_35 e = .yes) :=
  review_iff check_b4f23f7b5c93_35 e
set_option maxRecDepth 4096 in
example : tests check_b4f23f7b5c93_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
