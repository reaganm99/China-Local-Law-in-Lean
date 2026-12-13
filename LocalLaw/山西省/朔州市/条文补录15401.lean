import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第六条（节选）　下列事项不作为代表建议、批评和意见提出：（一）不属于本市有关机关、组织职权范围内的；（二）涉及解决代表本人及其亲属个人问题的；（三）代转人民群众来信的；（四）涉及具体司法案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容,缺乏针对性和可操作性的；（七）法律法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_880eefcdc7c9_6 : Rule :=
  ⟨"下列事项不作为代表建议、批评和意见提出：", .candidate, ["不属于本市有关机关、组织职权范围内的", "涉及解决代表本人及其亲属个人问题的", "代转人民群众来信的", "涉及具体司法案件的", "属于学术探讨、产品推介的", "没有实际内容,缺乏针对性和可操作性的", "法律法规规定的其他事项"]⟩
theorem rule_880eefcdc7c9_6 (e : Evidence) :
    confirmed check_880eefcdc7c9_6 e = true ↔ e.sameCase = true ∧ e.common check_880eefcdc7c9_6.head = .yes ∧
      (∃ s ∈ check_880eefcdc7c9_6.items, matched check_880eefcdc7c9_6 e s = true) ∧
      (requiresAll check_880eefcdc7c9_6.mode = true → ∀ s ∈ check_880eefcdc7c9_6.items, accounted check_880eefcdc7c9_6 e s = true) :=
  confirmed_iff check_880eefcdc7c9_6 e
set_option maxRecDepth 4096 in
example : tests check_880eefcdc7c9_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第六条（节选）　下列事项不作为代表议案提出：（一）市人民政府行政管理职权范围内的事项；（二）市中级人民法院和市人民检察院审判权、检察权范围内的事项；（三）应当由县（市、区）人民代表大会和县（市、区）人民政府处理的地方性事务；（四）其他不属于市人民代表大会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_14f0b318237e_6 : Rule :=
  ⟨"下列事项不作为代表议案提出：", .candidate, ["市人民政府行政管理职权范围内的事项", "市中级人民法院和市人民检察院审判权、检察权范围内的事项", "应当由县（市、区）人民代表大会和县（市、区）人民政府处理的地方性事务", "其他不属于市人民代表大会职权范围内的事项"]⟩
theorem rule_14f0b318237e_6 (e : Evidence) :
    confirmed check_14f0b318237e_6 e = true ↔ e.sameCase = true ∧ e.common check_14f0b318237e_6.head = .yes ∧
      (∃ s ∈ check_14f0b318237e_6.items, matched check_14f0b318237e_6 e s = true) ∧
      (requiresAll check_14f0b318237e_6.mode = true → ∀ s ∈ check_14f0b318237e_6.items, accounted check_14f0b318237e_6 e s = true) :=
  confirmed_iff check_14f0b318237e_6 e
set_option maxRecDepth 4096 in
example : tests check_14f0b318237e_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第二十二条（节选）　城市建成区、城乡结合部公共用地的裸露地面应当实施绿化或者透水铺装，其责任主体按照下列规定确定：（一）机关、团体、企业事业单位范围内的，由所在单位负责；（二）居住区范围内的，由物业服务人负责；没有物业服务人的，由所在地乡镇人民政府、街道办事处负责；（三）城市道路、铁路沿线、公共绿地、河道范围内的，由产权单位或者主管部门负责；（四）储备土地范围内的，由规划和自然资源主管部门负责；（五）其他裸露土地由土地使用权人负责，没有使用权人的，由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_3aa44e4adc25_22 : Rule :=
  ⟨"城市建成区、城乡结合部公共用地的裸露地面应当实施绿化或者透水铺装，其责任主体按照下列规定确定：", .candidate, ["机关、团体、企业事业单位范围内的，由所在单位负责", "居住区范围内的，由物业服务人负责；没有物业服务人的，由所在地乡镇人民政府、街道办事处负责", "城市道路、铁路沿线、公共绿地、河道范围内的，由产权单位或者主管部门负责", "储备土地范围内的，由规划和自然资源主管部门负责", "其他裸露土地由土地使用权人负责，没有使用权人的，由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_3aa44e4adc25_22 (e : Evidence) :
    confirmed check_3aa44e4adc25_22 e = true ↔ e.sameCase = true ∧ e.common check_3aa44e4adc25_22.head = .yes ∧
      (∃ s ∈ check_3aa44e4adc25_22.items, matched check_3aa44e4adc25_22 e s = true) ∧
      (requiresAll check_3aa44e4adc25_22.mode = true → ∀ s ∈ check_3aa44e4adc25_22.items, accounted check_3aa44e4adc25_22 e s = true) :=
  confirmed_iff check_3aa44e4adc25_22 e
set_option maxRecDepth 4096 in
example : tests check_3aa44e4adc25_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第三十七条（节选）　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：（一）逆向行驶的；（二）醉酒驾驶的；（三）驾驶拼装、改装、加装等改变电动自行车外形结构影响车辆安全行驶的；（四）超速行驶的；（五）故意遮挡、污损号牌的；（六）在城市快速路行驶的；（七）使用其他电动自行车号牌和行驶证的；（八）使用伪造、变造电动自行车号牌和行驶证的。
连续编号分项核对·择一事由的触发
-/
def check_1ccf96265737_37 : Rule :=
  ⟨"违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：", .reason, ["逆向行驶的", "醉酒驾驶的", "驾驶拼装、改装、加装等改变电动自行车外形结构影响车辆安全行驶的", "超速行驶的", "故意遮挡、污损号牌的", "在城市快速路行驶的", "使用其他电动自行车号牌和行驶证的", "使用伪造、变造电动自行车号牌和行驶证的"]⟩
theorem rule_1ccf96265737_37 (e : Evidence) :
    confirmed check_1ccf96265737_37 e = true ↔ e.sameCase = true ∧ e.common check_1ccf96265737_37.head = .yes ∧
      (∃ s ∈ check_1ccf96265737_37.items, matched check_1ccf96265737_37 e s = true) ∧
      (requiresAll check_1ccf96265737_37.mode = true → ∀ s ∈ check_1ccf96265737_37.items, accounted check_1ccf96265737_37 e s = true) :=
  confirmed_iff check_1ccf96265737_37 e
set_option maxRecDepth 4096 in
example : tests check_1ccf96265737_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
