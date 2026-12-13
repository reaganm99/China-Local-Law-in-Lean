import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第四十三条（节选）　本条例中下列用语的含义：（一）区人民政府，是指新华区、卫东区、湛河区人民政府；（二）管委会，是指城乡一体化示范区管委会、高新技术产业开发区管委会；（三）处理机关，是指城乡规划主管部门，乡（镇）人民政府，城市管理部门以及市级人民政府责成的县级人民政府、管委会和有关部门。
连续编号分项核对·列举事项的分项归属
-/
def check_fc9e81568cf3_43 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["区人民政府，是指新华区、卫东区、湛河区人民政府", "管委会，是指城乡一体化示范区管委会、高新技术产业开发区管委会", "处理机关，是指城乡规划主管部门，乡（镇）人民政府，城市管理部门以及市级人民政府责成的县级人民政府、管委会和有关部门"]⟩
theorem rule_fc9e81568cf3_43 (e : Evidence) :
    confirmed check_fc9e81568cf3_43 e = true ↔ e.sameCase = true ∧ e.common check_fc9e81568cf3_43.head = .yes ∧
      (∃ s ∈ check_fc9e81568cf3_43.items, matched check_fc9e81568cf3_43 e s = true) ∧
      (requiresAll check_fc9e81568cf3_43.mode = true → ∀ s ∈ check_fc9e81568cf3_43.items, accounted check_fc9e81568cf3_43 e s = true) :=
  confirmed_iff check_fc9e81568cf3_43 e
set_option maxRecDepth 4096 in
example : tests check_fc9e81568cf3_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十九条（节选）　公民应当参与文明乡村建设，自觉遵守下列规范：（一）树立文明乡风，不倚强凌弱；（二）文明节俭办理红白喜事，不索要高价彩礼，不大操大办，不铺张浪费；（三）保持庭院及房前屋后卫生、整洁，不占用公共巷道摆放垃圾、粪便、土石、柴草等杂物；（四）家禽家畜集中圈养，保持养殖区卫生，不影响周边生活环境，及时清理圈养家禽家畜粪便；（五）不在公路上打场晒粮；（六）不随意丢弃病死畜禽、农药及其包装物；（七）不参与赌博、迷信、邪教和其他低俗活动；（八）其他应当遵守的文明乡村行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_050614f793e3_19 : Rule :=
  ⟨"公民应当参与文明乡村建设，自觉遵守下列规范：", .duty, ["树立文明乡风，不倚强凌弱", "文明节俭办理红白喜事，不索要高价彩礼，不大操大办，不铺张浪费", "保持庭院及房前屋后卫生、整洁，不占用公共巷道摆放垃圾、粪便、土石、柴草等杂物", "家禽家畜集中圈养，保持养殖区卫生，不影响周边生活环境，及时清理圈养家禽家畜粪便", "不在公路上打场晒粮", "不随意丢弃病死畜禽、农药及其包装物", "不参与赌博、迷信、邪教和其他低俗活动", "其他应当遵守的文明乡村行为规范"]⟩
theorem rule_050614f793e3_19 (e : Evidence) :
    confirmed check_050614f793e3_19 e = true ↔ e.sameCase = true ∧ e.common check_050614f793e3_19.head = .yes ∧
      (∃ s ∈ check_050614f793e3_19.items, matched check_050614f793e3_19 e s = true) ∧
      (requiresAll check_050614f793e3_19.mode = true → ∀ s ∈ check_050614f793e3_19.items, accounted check_050614f793e3_19 e s = true) :=
  confirmed_iff check_050614f793e3_19 e
set_option maxRecDepth 4096 in
example : tests check_050614f793e3_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第二十一条（节选）　倡导健康文明绿色环保生活方式：（一）节约粮食，树立文明、健康、理性、绿色的消费理念，就餐时适量点餐，提倡分餐，使用公筷、公勺；（二）低碳生活，节约水、电、气、暖等资源，减少使用一次性消费用品，优先使用可循环利用的产品，拒绝过度包装；（三）绿色低碳出行，优先选择步行、骑行等出行方式，提倡乘坐、使用公共交通工具；（四）倡导全民阅读，建设书香社会；（五）讲究卫生，养成健康生活习惯，科学预防疾病；（六）其他倡导的文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_050614f793e3_21 : Rule :=
  ⟨"倡导健康文明绿色环保生活方式：", .candidate, ["节约粮食，树立文明、健康、理性、绿色的消费理念，就餐时适量点餐，提倡分餐，使用公筷、公勺", "低碳生活，节约水、电、气、暖等资源，减少使用一次性消费用品，优先使用可循环利用的产品，拒绝过度包装", "绿色低碳出行，优先选择步行、骑行等出行方式，提倡乘坐、使用公共交通工具", "倡导全民阅读，建设书香社会", "讲究卫生，养成健康生活习惯，科学预防疾病", "其他倡导的文明行为"]⟩
theorem rule_050614f793e3_21 (e : Evidence) :
    confirmed check_050614f793e3_21 e = true ↔ e.sameCase = true ∧ e.common check_050614f793e3_21.head = .yes ∧
      (∃ s ∈ check_050614f793e3_21.items, matched check_050614f793e3_21 e s = true) ∧
      (requiresAll check_050614f793e3_21.mode = true → ∀ s ∈ check_050614f793e3_21.items, accounted check_050614f793e3_21 e s = true) :=
  confirmed_iff check_050614f793e3_21 e
set_option maxRecDepth 4096 in
example : tests check_050614f793e3_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第十八条（节选）　阻碍行洪的障碍物包括：（一）严重壅水、阻水危及安全泄洪的桥梁、引道、泵房和其他跨河工程设施；（二）拦河渔具、道路、渠道、堤坝、围墙、房屋；（三）排放污水、废水造成的淤积物；（四）在河道两岸以及山体滑坡等自然灾害多发地段开矿、采石、修路等造成河道淤积或者缩窄的障碍物；（五）其他影响河道安全泄洪的障碍物。
连续编号分项核对·列举事项的分项归属
-/
def check_64c74ade5b74_18 : Rule :=
  ⟨"阻碍行洪的障碍物包括：", .candidate, ["严重壅水、阻水危及安全泄洪的桥梁、引道、泵房和其他跨河工程设施", "拦河渔具、道路、渠道、堤坝、围墙、房屋", "排放污水、废水造成的淤积物", "在河道两岸以及山体滑坡等自然灾害多发地段开矿、采石、修路等造成河道淤积或者缩窄的障碍物", "其他影响河道安全泄洪的障碍物"]⟩
theorem rule_64c74ade5b74_18 (e : Evidence) :
    confirmed check_64c74ade5b74_18 e = true ↔ e.sameCase = true ∧ e.common check_64c74ade5b74_18.head = .yes ∧
      (∃ s ∈ check_64c74ade5b74_18.items, matched check_64c74ade5b74_18 e s = true) ∧
      (requiresAll check_64c74ade5b74_18.mode = true → ∀ s ∈ check_64c74ade5b74_18.items, accounted check_64c74ade5b74_18 e s = true) :=
  confirmed_iff check_64c74ade5b74_18 e
set_option maxRecDepth 4096 in
example : tests check_64c74ade5b74_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
