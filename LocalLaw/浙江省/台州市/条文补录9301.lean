import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十六条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构进行立法调研，应当通过下列方式发挥市人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求有关代表的意见;（二）按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见;（三）必要时,组织有关代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_53d701852949_36 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构进行立法调研，应当通过下列方式发挥市人民代表大会代表的作用：", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见", "必要时,组织有关代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_53d701852949_36 (i : Nat) (e : Evidence) :
    review check_53d701852949_36 i e = positive check_53d701852949_36.mode ↔
    e.scope check_53d701852949_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53d701852949_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53d701852949_36 i e
example : tests check_53d701852949_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第十九条（节选）　市、县（市、区）人民政府及有关部门应当科学规划、合理布局，建设完善下列设备设施：（一）人行横道、过街天桥、地下通道、停车泊位、公共厕所等市政设施；（二）盲道、无障碍通道、无障碍厕所等无障碍设施；（三）垃圾分类投放、收集、运输、处置等环卫设施；（四）其他与文明行为促进有关的设备设施。
按项核对办理要求
-/
def check_25db63ff0069_19 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门应当科学规划、合理布局，建设完善下列设备设施：", .duty, ["人行横道、过街天桥、地下通道、停车泊位、公共厕所等市政设施", "盲道、无障碍通道、无障碍厕所等无障碍设施", "垃圾分类投放、收集、运输、处置等环卫设施", "其他与文明行为促进有关的设备设施"]⟩
theorem rule_25db63ff0069_19 (i : Nat) (e : Evidence) :
    review check_25db63ff0069_19 i e = positive check_25db63ff0069_19.mode ↔
    e.scope check_25db63ff0069_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25db63ff0069_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25db63ff0069_19 i e
example : tests check_25db63ff0069_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第二十四条（节选）　业主委员会应当及时将下列信息在物业管理区域内的显著位置公示，并通过电子信息技术等方式告知全体业主，接受业主监督：（一）业主大会议事规则、管理规约；（二）业主委员会年度工作报告；（三）物业专项维修资金筹集以及使用情况；（四）业主共有财物及其使用、经营与收益情况；（五）业主大会、业主委员会工作经费支出；（六）选聘和解聘物业服务人情况以及物业服务合同；（七）物业管理区域内的其他重大管理事项。
按项核对办理要求
-/
def check_2a6797460486_24 : Rule :=
  ⟨"业主委员会应当及时将下列信息在物业管理区域内的显著位置公示，并通过电子信息技术等方式告知全体业主，接受业主监督：", .duty, ["业主大会议事规则、管理规约", "业主委员会年度工作报告", "物业专项维修资金筹集以及使用情况", "业主共有财物及其使用、经营与收益情况", "业主大会、业主委员会工作经费支出", "选聘和解聘物业服务人情况以及物业服务合同", "物业管理区域内的其他重大管理事项"]⟩
theorem rule_2a6797460486_24 (i : Nat) (e : Evidence) :
    review check_2a6797460486_24 i e = positive check_2a6797460486_24.mode ↔
    e.scope check_2a6797460486_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a6797460486_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a6797460486_24 i e
example : tests check_2a6797460486_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
