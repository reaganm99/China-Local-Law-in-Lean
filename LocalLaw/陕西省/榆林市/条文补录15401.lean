import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第二十二条（节选）　国土空间规划确定的建设用地范围内的裸露地面，按照下列规定确定责任主体进行绿化，不具备绿化条件的，应当采取覆盖或者硬化等扬尘污染防治措施：（一）单位范围内的裸露地面，由所在单位负责；（二）居住区内的裸露地面，由物业服务人、业主委员会和物业管理委员会协商负责；（三）市政道路、公共绿地范围内的裸露地面，由相关管理部门负责；（四）储备土地的裸露地面，由自然资源和规划部门负责；（五）闲置土地的裸露地面，由土地所有权人、使用权人或者管理人负责；（六）其他区域的裸露地面，由所在地乡（镇）人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_c17c298c4dee_22 : Rule :=
  ⟨"国土空间规划确定的建设用地范围内的裸露地面，按照下列规定确定责任主体进行绿化，不具备绿化条件的，应当采取覆盖或者硬化等扬尘污染防治措施：", .candidate, ["单位范围内的裸露地面，由所在单位负责", "居住区内的裸露地面，由物业服务人、业主委员会和物业管理委员会协商负责", "市政道路、公共绿地范围内的裸露地面，由相关管理部门负责", "储备土地的裸露地面，由自然资源和规划部门负责", "闲置土地的裸露地面，由土地所有权人、使用权人或者管理人负责", "其他区域的裸露地面，由所在地乡（镇）人民政府、街道办事处负责"]⟩
theorem rule_c17c298c4dee_22 (e : Evidence) :
    confirmed check_c17c298c4dee_22 e = true ↔ e.sameCase = true ∧ e.common check_c17c298c4dee_22.head = .yes ∧
      (∃ s ∈ check_c17c298c4dee_22.items, matched check_c17c298c4dee_22 e s = true) ∧
      (requiresAll check_c17c298c4dee_22.mode = true → ∀ s ∈ check_c17c298c4dee_22.items, accounted check_c17c298c4dee_22 e s = true) :=
  confirmed_iff check_c17c298c4dee_22 e
set_option maxRecDepth 4096 in
example : tests check_c17c298c4dee_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第六十八条（节选）　违反本条例规定，排污单位有下列情形之一，受到罚款处罚，被责令改正，依法作出处罚决定的生态环境主管部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：（一）超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的；（二）通过暗管、渗井、渗坑或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式排放水污染物的；（三）排放法律法规规定禁止排放的污染物的；（四）违法倾倒危险废物的；（五）城镇污水处理设施维护运营单位擅自停运城镇污水处理设施的；（六）其他违法排放污染物行为。
连续编号分项核对·择一事由的触发
-/
def check_4454751c6179_68 : Rule :=
  ⟨"违反本条例规定，排污单位有下列情形之一，受到罚款处罚，被责令改正，依法作出处罚决定的生态环境主管部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：", .reason, ["超过国家或者地方规定的污染物排放标准，或者超过重点污染物排放总量控制指标排放污染物的", "通过暗管、渗井、渗坑或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式排放水污染物的", "排放法律法规规定禁止排放的污染物的", "违法倾倒危险废物的", "城镇污水处理设施维护运营单位擅自停运城镇污水处理设施的", "其他违法排放污染物行为"]⟩
theorem rule_4454751c6179_68 (e : Evidence) :
    confirmed check_4454751c6179_68 e = true ↔ e.sameCase = true ∧ e.common check_4454751c6179_68.head = .yes ∧
      (∃ s ∈ check_4454751c6179_68.items, matched check_4454751c6179_68 e s = true) ∧
      (requiresAll check_4454751c6179_68.mode = true → ∀ s ∈ check_4454751c6179_68.items, accounted check_4454751c6179_68 e s = true) :=
  confirmed_iff check_4454751c6179_68 e
set_option maxRecDepth 4096 in
example : tests check_4454751c6179_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第六条（节选）　确定重点单位应当综合考虑下列因素：（一）单位所处区域的气象灾害风险等级；（二）单位的位置及其所处区域的地形、地质、地貌、气候环境条件；（三）单位的工作特性及其对经济社会发展和民生保障的重要性；（四）单位遭受气象灾害时可能造成的损失程度。
连续编号分项核对·列举事项的分项归属
-/
def check_bfac67d6177d_6 : Rule :=
  ⟨"确定重点单位应当综合考虑下列因素：", .candidate, ["单位所处区域的气象灾害风险等级", "单位的位置及其所处区域的地形、地质、地貌、气候环境条件", "单位的工作特性及其对经济社会发展和民生保障的重要性", "单位遭受气象灾害时可能造成的损失程度"]⟩
theorem rule_bfac67d6177d_6 (e : Evidence) :
    confirmed check_bfac67d6177d_6 e = true ↔ e.sameCase = true ∧ e.common check_bfac67d6177d_6.head = .yes ∧
      (∃ s ∈ check_bfac67d6177d_6.items, matched check_bfac67d6177d_6 e s = true) ∧
      (requiresAll check_bfac67d6177d_6.mode = true → ∀ s ∈ check_bfac67d6177d_6.items, accounted check_bfac67d6177d_6 e s = true) :=
  confirmed_iff check_bfac67d6177d_6 e
set_option maxRecDepth 4096 in
example : tests check_bfac67d6177d_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
