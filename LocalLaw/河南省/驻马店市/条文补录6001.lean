import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第六条（节选）　市、县（区）人民政府应当对本级人民政府有关部门和机构执行本条例情况进行监督，并将执行情况纳入政府目标管理和绩效年度考核。
同案两步履行核对
-/
def check_2e9d104412a2_6 : Rule :=
  ⟨"市、县（区）人民政府应当", "对本级人民政府有关部门和机构执行本条例情况进行监督", "并", "将执行情况纳入政府目标管理和绩效年度考核", .must⟩
theorem rule_2e9d104412a2_6 (e : Evidence) :
    review check_2e9d104412a2_6 e = .met ↔ complete check_2e9d104412a2_6 e :=
  met_iff check_2e9d104412a2_6 e
example : tests check_2e9d104412a2_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十四条（节选）　市、县人民政府依照有关法律、法规规定，采取限制部分机动车行驶措施的，市、县限行车牌尾号应当一致，并向社会公告。
同案两步履行核对
-/
def check_814908832c88_34 : Rule :=
  ⟨"市、县人民政府依照有关法律、法规规定，采取限制部分机动车行驶措施的，市、县限行车牌尾号应当", "一致", "并", "向社会公告", .must⟩
theorem rule_814908832c88_34 (e : Evidence) :
    review check_814908832c88_34 e = .met ↔ complete check_814908832c88_34 e :=
  met_iff check_814908832c88_34 e
example : tests check_814908832c88_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第八条（节选）　山体权属单位、管理单位、承包人和使用人等相关权利主体应当履行保护山体的义务，接受当地人民政府以及有关部门的监督管理。
并列行动分别核对
-/
def check_5feb71f4ca71_8 : Rule :=
  ⟨"山体权属单位、管理单位、承包人和使用人等相关权利主体应当", "履行保护山体的义务", "", "接受当地人民政府以及有关部门的监督管理", .must⟩
theorem rule_5feb71f4ca71_8 (e : Evidence) :
    review check_5feb71f4ca71_8 e = .met ↔ complete check_5feb71f4ca71_8 e :=
  met_iff check_5feb71f4ca71_8 e
example : tests check_5feb71f4ca71_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
