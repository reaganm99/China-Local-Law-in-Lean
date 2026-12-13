import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第五条（节选）　倡导下列文明行为：（一）遵守社会公德，文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法；（二）恪守职业道德，爱岗敬业、诚实守信、办事公道、热情服务、奉献社会；（三）弘扬家庭美德，尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助；（四）提升个人品德，爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律；（五）传承本地优秀传统文化，保护本地历史文化遗产；（六）尊崇褒扬、关心关爱先进人物和英雄模范；（七）参与敬老救孤、恤病助残、扶危济困、环境保护、文明劝导、健康指导、无偿献血等志愿服务活动；（八）移风易俗，抵制封建迷信思想，厚养薄葬，文明祭祀。
连续编号分项核对·列举事项的分项归属
-/
def check_f006f1565eb7_5 : Rule :=
  ⟨"倡导下列文明行为：", .candidate, ["遵守社会公德，文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法", "恪守职业道德，爱岗敬业、诚实守信、办事公道、热情服务、奉献社会", "弘扬家庭美德，尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助", "提升个人品德，爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律", "传承本地优秀传统文化，保护本地历史文化遗产", "尊崇褒扬、关心关爱先进人物和英雄模范", "参与敬老救孤、恤病助残、扶危济困、环境保护、文明劝导、健康指导、无偿献血等志愿服务活动", "移风易俗，抵制封建迷信思想，厚养薄葬，文明祭祀"]⟩
theorem rule_f006f1565eb7_5 (e : Evidence) :
    confirmed check_f006f1565eb7_5 e = true ↔ e.sameCase = true ∧ e.common check_f006f1565eb7_5.head = .yes ∧
      (∃ s ∈ check_f006f1565eb7_5.items, matched check_f006f1565eb7_5 e s = true) ∧
      (requiresAll check_f006f1565eb7_5.mode = true → ∀ s ∈ check_f006f1565eb7_5.items, accounted check_f006f1565eb7_5 e s = true) :=
  confirmed_iff check_f006f1565eb7_5 e
set_option maxRecDepth 4096 in
example : tests check_f006f1565eb7_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第六条（节选）　公民应当遵守下列文明行为规范：（一）遵守城市市容环境卫生法律法规和公共场所秩序，衣着得体、言行文明、有序礼让、控制噪声，爱护公共设施、公共绿地和环境卫生，文明如厕，不在禁止吸烟的场所吸烟，不侵占公共通道、公共空间，不堵塞、私占公共及他人车库、停车位；（二）遵守交通安全法律法规，安全驾驶机动车，规范使用灯光和喇叭，让行执行紧急任务车辆，礼让行人，通过积水路段防止溅污行人，不在车内向外抛物，下车时要先进行安全确认。
连续编号分项核对·逐项要求的履行记录
-/
def check_f006f1565eb7_6 : Rule :=
  ⟨"公民应当遵守下列文明行为规范：", .duty, ["遵守城市市容环境卫生法律法规和公共场所秩序，衣着得体、言行文明、有序礼让、控制噪声，爱护公共设施、公共绿地和环境卫生，文明如厕，不在禁止吸烟的场所吸烟，不侵占公共通道、公共空间，不堵塞、私占公共及他人车库、停车位", "遵守交通安全法律法规，安全驾驶机动车，规范使用灯光和喇叭，让行执行紧急任务车辆，礼让行人，通过积水路段防止溅污行人，不在车内向外抛物，下车时要先进行安全确认"]⟩
theorem rule_f006f1565eb7_6 (e : Evidence) :
    confirmed check_f006f1565eb7_6 e = true ↔ e.sameCase = true ∧ e.common check_f006f1565eb7_6.head = .yes ∧
      (∃ s ∈ check_f006f1565eb7_6.items, matched check_f006f1565eb7_6 e s = true) ∧
      (requiresAll check_f006f1565eb7_6.mode = true → ∀ s ∈ check_f006f1565eb7_6.items, accounted check_f006f1565eb7_6 e s = true) :=
  confirmed_iff check_f006f1565eb7_6 e
set_option maxRecDepth 4096 in
example : tests check_f006f1565eb7_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
