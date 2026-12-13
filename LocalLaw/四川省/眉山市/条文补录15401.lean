import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第八条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）本市行政区域内特别重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6fd0924362eb_8 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .candidate, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "本市行政区域内特别重大事项"]⟩
theorem rule_6fd0924362eb_8 (e : Evidence) :
    confirmed check_6fd0924362eb_8 e = true ↔ e.sameCase = true ∧ e.common check_6fd0924362eb_8.head = .yes ∧
      (∃ s ∈ check_6fd0924362eb_8.items, matched check_6fd0924362eb_8 e s = true) ∧
      (requiresAll check_6fd0924362eb_8.mode = true → ∀ s ∈ check_6fd0924362eb_8.items, accounted check_6fd0924362eb_8 e s = true) :=
  confirmed_iff check_6fd0924362eb_8 e
set_option maxRecDepth 4096 in
example : tests check_6fd0924362eb_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十九条（节选）　违法建设行为有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：（一）取得建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可证要求的；（二）未取得建设工程规划许可证即开工建设，但已取得城乡规划主管部门的建设项目规划设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的。
连续编号分项核对·择一事由的触发
-/
def check_adfa622165bf_59 : Rule :=
  ⟨"违法建设行为有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：", .reason, ["取得建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设，在限期内采取局部拆除等整改措施，能够使建设工程符合建设工程规划许可证要求的", "未取得建设工程规划许可证即开工建设，但已取得城乡规划主管部门的建设项目规划设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后能够符合审查文件要求的"]⟩
theorem rule_adfa622165bf_59 (e : Evidence) :
    confirmed check_adfa622165bf_59 e = true ↔ e.sameCase = true ∧ e.common check_adfa622165bf_59.head = .yes ∧
      (∃ s ∈ check_adfa622165bf_59.items, matched check_adfa622165bf_59 e s = true) ∧
      (requiresAll check_adfa622165bf_59.mode = true → ∀ s ∈ check_adfa622165bf_59.items, accounted check_adfa622165bf_59 e s = true) :=
  confirmed_iff check_adfa622165bf_59 e
set_option maxRecDepth 4096 in
example : tests check_adfa622165bf_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十七条（节选）　运载垃圾、泥土、砂石、水泥、混凝土、灰浆、煤炭等易飘洒物和流体物料的车辆，应当采取下列措施防治扬尘污染：（一）出场前对车身及车轮进行清理，车辆经除泥、冲洗后方可上路行驶，不得带泥上路；（二）上路行驶应当对运载物料采取密闭、覆盖等措施，不得泄漏遗撒和违规倾倒；（三）法律法规规定的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_5ab7482024a3_27 : Rule :=
  ⟨"运载垃圾、泥土、砂石、水泥、混凝土、灰浆、煤炭等易飘洒物和流体物料的车辆，应当采取下列措施防治扬尘污染：", .duty, ["出场前对车身及车轮进行清理，车辆经除泥、冲洗后方可上路行驶，不得带泥上路", "上路行驶应当对运载物料采取密闭、覆盖等措施，不得泄漏遗撒和违规倾倒", "法律法规规定的其他措施"]⟩
theorem rule_5ab7482024a3_27 (e : Evidence) :
    confirmed check_5ab7482024a3_27 e = true ↔ e.sameCase = true ∧ e.common check_5ab7482024a3_27.head = .yes ∧
      (∃ s ∈ check_5ab7482024a3_27.items, matched check_5ab7482024a3_27 e s = true) ∧
      (requiresAll check_5ab7482024a3_27.mode = true → ∀ s ∈ check_5ab7482024a3_27.items, accounted check_5ab7482024a3_27 e s = true) :=
  confirmed_iff check_5ab7482024a3_27 e
set_option maxRecDepth 4096 in
example : tests check_5ab7482024a3_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十七条（节选）　市、区县人民政府及有关部门、单位应当科学规划、合理布局、建设完善下列设施设备：（一）公交站牌、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位、消防等市政设施。
连续编号分项核对·列举事项的分项归属
-/
def check_35ace803d647_17 : Rule :=
  ⟨"市、区县人民政府及有关部门、单位应当科学规划、合理布局、建设完善下列设施设备：", .candidate, ["公交站牌、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位、消防等市政设施"]⟩
theorem rule_35ace803d647_17 (e : Evidence) :
    confirmed check_35ace803d647_17 e = true ↔ e.sameCase = true ∧ e.common check_35ace803d647_17.head = .yes ∧
      (∃ s ∈ check_35ace803d647_17.items, matched check_35ace803d647_17 e s = true) ∧
      (requiresAll check_35ace803d647_17.mode = true → ∀ s ∈ check_35ace803d647_17.items, accounted check_35ace803d647_17 e s = true) :=
  confirmed_iff check_35ace803d647_17 e
set_option maxRecDepth 4096 in
example : tests check_35ace803d647_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
