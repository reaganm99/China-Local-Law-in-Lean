import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十三条（节选）　所有权人下落不明、无法与所有权人取得联系或者房屋权属不清的，代管人为保护责任人；没有代管人的，使用人为保护责任人。
两处明示条件及对应事项核对
-/
def check_be1e75f810e4_23 : Rule :=
  ⟨"所有权人下落不明、无法与所有权人取得联系或者房屋权属不清的", "代管人为保护责任人", "没有代管人的", "使用人为保护责任人", .independent⟩
theorem rule_be1e75f810e4_23 (e : Evidence) :
    ((review check_be1e75f810e4_23 e).1 = .refer check_be1e75f810e4_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_be1e75f810e4_23.first = .yes) ∧
    ((review check_be1e75f810e4_23 e).2 = .refer check_be1e75f810e4_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_be1e75f810e4_23.second = .yes ∧ additional check_be1e75f810e4_23 e = .yes) :=
  review_iff check_be1e75f810e4_23 e
set_option maxRecDepth 4096 in
example : tests check_be1e75f810e4_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第三十六条（节选）　交通运输主管部门在监督检查中，发现出租汽车经营者、车辆不再具备本条例规定的行政许可条件的，应当责令限期改正；逾期不改正的，依法撤销或者移送许可机关撤销其行政许可。
后续条件和初始情形分开核对
-/
def check_ad6801cd932a_36 : Rule :=
  ⟨"交通运输主管部门在监督检查中，发现出租汽车经营者、车辆不再具备本条例规定的行政许可条件的", "应当责令限期改正", "逾期不改正的", "依法撤销或者移送许可机关撤销其行政许可", .later⟩
theorem rule_ad6801cd932a_36 (e : Evidence) :
    ((review check_ad6801cd932a_36 e).1 = .refer check_ad6801cd932a_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ad6801cd932a_36.first = .yes) ∧
    ((review check_ad6801cd932a_36 e).2 = .refer check_ad6801cd932a_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ad6801cd932a_36.second = .yes ∧ additional check_ad6801cd932a_36 e = .yes) :=
  review_iff check_ad6801cd932a_36 e
set_option maxRecDepth 4096 in
example : tests check_ad6801cd932a_36 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第八十四条（节选）　业主委员会未履行本条例规定相关职责损害业主合法权益的，由物业所在地的街道办事处（镇人民政府）责令限期履行；逾期未履行的，通告全体业主，必要时组织召开业主大会会议决定有关事项。
后续条件和初始情形分开核对
-/
def check_8eaa158c8689_84 : Rule :=
  ⟨"业主委员会未履行本条例规定相关职责损害业主合法权益的", "由物业所在地的街道办事处（镇人民政府）责令限期履行", "逾期未履行的", "通告全体业主，必要时组织召开业主大会会议决定有关事项", .later⟩
theorem rule_8eaa158c8689_84 (e : Evidence) :
    ((review check_8eaa158c8689_84 e).1 = .refer check_8eaa158c8689_84.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8eaa158c8689_84.first = .yes) ∧
    ((review check_8eaa158c8689_84 e).2 = .refer check_8eaa158c8689_84.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8eaa158c8689_84.second = .yes ∧ additional check_8eaa158c8689_84 e = .yes) :=
  review_iff check_8eaa158c8689_84 e
set_option maxRecDepth 4096 in
example : tests check_8eaa158c8689_84 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第三十三条（节选）　受托参与预算绩效管理工作的专家、中介机构，违反本条例第八条第二款规定的，由财政部门、预算部门按照规定解除委托协议、取消相关资格；情节严重的，移交有关部门处理。
程度条件与前段情形分开核对
-/
def check_a4cb8e30f921_33 : Rule :=
  ⟨"受托参与预算绩效管理工作的专家、中介机构，违反本条例第八条第二款规定的", "由财政部门、预算部门按照规定解除委托协议、取消相关资格", "情节严重的", "移交有关部门处理", .degree⟩
theorem rule_a4cb8e30f921_33 (e : Evidence) :
    ((review check_a4cb8e30f921_33 e).1 = .refer check_a4cb8e30f921_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a4cb8e30f921_33.first = .yes) ∧
    ((review check_a4cb8e30f921_33 e).2 = .refer check_a4cb8e30f921_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a4cb8e30f921_33.second = .yes ∧ additional check_a4cb8e30f921_33 e = .yes) :=
  review_iff check_a4cb8e30f921_33 e
set_option maxRecDepth 4096 in
example : tests check_a4cb8e30f921_33 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
