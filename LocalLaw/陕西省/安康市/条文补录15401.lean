import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第四十六条（节选）　本条例下列用语的含义：（一）排水，是指向排水设施排放雨水、污水，以及收集、输送、处理雨水、污水的行为；（二）污水处理，是指对污水采用物理、化学、生物等方法，进行净化处理后达到排放标准的行为；（三）排水与污水处理设施，是指排放、收纳、输送、处理、再生利用的雨水和污水设施，包括排水管网、窨井、具有排水功能的沟渠、雨污水泵站、污水处理设施、污水再生利用设施、雨水排放设施及其相关附属设施等；（四）公共排水设施，是指政府投资或者参与建设的供公众使用的排水设施；（五）自用排水设施，是指产权单位或者个人出资建设，仅供本区域或者个人专用，不承担转输上游排水功能的相对独立的排水设施。
连续编号分项核对·列举事项的分项归属
-/
def check_9aef9bf942a0_46 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["排水，是指向排水设施排放雨水、污水，以及收集、输送、处理雨水、污水的行为", "污水处理，是指对污水采用物理、化学、生物等方法，进行净化处理后达到排放标准的行为", "排水与污水处理设施，是指排放、收纳、输送、处理、再生利用的雨水和污水设施，包括排水管网、窨井、具有排水功能的沟渠、雨污水泵站、污水处理设施、污水再生利用设施、雨水排放设施及其相关附属设施等", "公共排水设施，是指政府投资或者参与建设的供公众使用的排水设施", "自用排水设施，是指产权单位或者个人出资建设，仅供本区域或者个人专用，不承担转输上游排水功能的相对独立的排水设施"]⟩
theorem rule_9aef9bf942a0_46 (e : Evidence) :
    confirmed check_9aef9bf942a0_46 e = true ↔ e.sameCase = true ∧ e.common check_9aef9bf942a0_46.head = .yes ∧
      (∃ s ∈ check_9aef9bf942a0_46.items, matched check_9aef9bf942a0_46 e s = true) ∧
      (requiresAll check_9aef9bf942a0_46.mode = true → ∀ s ∈ check_9aef9bf942a0_46.items, accounted check_9aef9bf942a0_46 e s = true) :=
  confirmed_iff check_9aef9bf942a0_46 e
set_option maxRecDepth 4096 in
example : tests check_9aef9bf942a0_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十四条（节选）　公民应当文明就医，自觉遵守下列行为规范：（一）遵守诊疗制度和医疗卫生服务秩序；（二）尊重医务人员和医学规律，不得扰乱正常医疗秩序；（三）通过合法途径，有序、文明、理性处理医患矛盾和解决医疗纠纷；（四）其他维护医疗秩序文明的行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_a08ed858e78d_14 : Rule :=
  ⟨"公民应当文明就医，自觉遵守下列行为规范：", .duty, ["遵守诊疗制度和医疗卫生服务秩序", "尊重医务人员和医学规律，不得扰乱正常医疗秩序", "通过合法途径，有序、文明、理性处理医患矛盾和解决医疗纠纷", "其他维护医疗秩序文明的行为规范"]⟩
theorem rule_a08ed858e78d_14 (e : Evidence) :
    confirmed check_a08ed858e78d_14 e = true ↔ e.sameCase = true ∧ e.common check_a08ed858e78d_14.head = .yes ∧
      (∃ s ∈ check_a08ed858e78d_14.items, matched check_a08ed858e78d_14 e s = true) ∧
      (requiresAll check_a08ed858e78d_14.mode = true → ∀ s ∈ check_a08ed858e78d_14.items, accounted check_a08ed858e78d_14 e s = true) :=
  confirmed_iff check_a08ed858e78d_14 e
set_option maxRecDepth 4096 in
example : tests check_a08ed858e78d_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
