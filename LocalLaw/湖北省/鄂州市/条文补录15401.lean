import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第七条（节选）　在全社会倡导下列文明行为：（一）热爱祖国，维护国家利益与荣誉，自觉抵制一切损害国家利益与荣誉的行为；（二）崇尚科学，反对封建迷信，自觉抵制邪教，不听、不信、不传邪教；（三）尊重公序良俗,自觉遵守市民文明公约、业主公约、学生守则、行业规范以及其他行为准则；（四）积极参与全民阅读，建设书香社会；（五）践行低碳、绿色生活方式，优先选择公交出行,文明用餐，分类投放生活垃圾；（六）尊老爱幼，关爱他人，在公共场所礼让老、弱、病、残、孕、幼，主动为其提供帮助；（七）文明节庆，喜事廉办、婚事新办、丧事简办、厚养薄葬；（八）文明就医，依法依规处理医疗纠纷，建立和谐医患关系；（九）文明旅游，自觉遵守旅游文明行为规范，尊重当地民俗习惯，爱护文物古迹和旅游设施；（十）爱岗敬业，诚实守信，尊重服务对象，提高服务水平;（十一）礼貌用语，在公共场合使用普通话；（十二）注重家庭建设、重视家庭教育、养成良好家风，构建和谐邻里关系。
连续编号分项核对·列举事项的分项归属
-/
def check_abfb1bdaf2ed_7 : Rule :=
  ⟨"在全社会倡导下列文明行为：", .candidate, ["热爱祖国，维护国家利益与荣誉，自觉抵制一切损害国家利益与荣誉的行为", "崇尚科学，反对封建迷信，自觉抵制邪教，不听、不信、不传邪教", "尊重公序良俗,自觉遵守市民文明公约、业主公约、学生守则、行业规范以及其他行为准则", "积极参与全民阅读，建设书香社会", "践行低碳、绿色生活方式，优先选择公交出行,文明用餐，分类投放生活垃圾", "尊老爱幼，关爱他人，在公共场所礼让老、弱、病、残、孕、幼，主动为其提供帮助", "文明节庆，喜事廉办、婚事新办、丧事简办、厚养薄葬", "文明就医，依法依规处理医疗纠纷，建立和谐医患关系", "文明旅游，自觉遵守旅游文明行为规范，尊重当地民俗习惯，爱护文物古迹和旅游设施", "爱岗敬业，诚实守信，尊重服务对象，提高服务水平", "礼貌用语，在公共场合使用普通话", "注重家庭建设、重视家庭教育、养成良好家风，构建和谐邻里关系"]⟩
theorem rule_abfb1bdaf2ed_7 (e : Evidence) :
    confirmed check_abfb1bdaf2ed_7 e = true ↔ e.sameCase = true ∧ e.common check_abfb1bdaf2ed_7.head = .yes ∧
      (∃ s ∈ check_abfb1bdaf2ed_7.items, matched check_abfb1bdaf2ed_7 e s = true) ∧
      (requiresAll check_abfb1bdaf2ed_7.mode = true → ∀ s ∈ check_abfb1bdaf2ed_7.items, accounted check_abfb1bdaf2ed_7 e s = true) :=
  confirmed_iff check_abfb1bdaf2ed_7 e
set_option maxRecDepth 4096 in
example : tests check_abfb1bdaf2ed_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十二条（节选）　公民积极参与文明乡村建设，遵守乡村文明公约，养成文明健康生活方式：（一）自觉保持房前屋后卫生、整洁；（二）圈养家禽家畜，及时清理畜禽粪便；（三）不在公路打场晒粮，不在公路、村塆道路堆放柴草。
连续编号分项核对·列举事项的分项归属
-/
def check_abfb1bdaf2ed_12 : Rule :=
  ⟨"公民积极参与文明乡村建设，遵守乡村文明公约，养成文明健康生活方式：", .candidate, ["自觉保持房前屋后卫生、整洁", "圈养家禽家畜，及时清理畜禽粪便", "不在公路打场晒粮，不在公路、村塆道路堆放柴草"]⟩
theorem rule_abfb1bdaf2ed_12 (e : Evidence) :
    confirmed check_abfb1bdaf2ed_12 e = true ↔ e.sameCase = true ∧ e.common check_abfb1bdaf2ed_12.head = .yes ∧
      (∃ s ∈ check_abfb1bdaf2ed_12.items, matched check_abfb1bdaf2ed_12 e s = true) ∧
      (requiresAll check_abfb1bdaf2ed_12.mode = true → ∀ s ∈ check_abfb1bdaf2ed_12.items, accounted check_abfb1bdaf2ed_12 e s = true) :=
  confirmed_iff check_abfb1bdaf2ed_12 e
set_option maxRecDepth 4096 in
example : tests check_abfb1bdaf2ed_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
