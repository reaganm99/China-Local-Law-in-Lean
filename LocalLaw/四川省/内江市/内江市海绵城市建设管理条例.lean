import Std

/- 《内江市海绵城市建设管理条例》
内江市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
-/

namespace LocalLaw.«四川省».«内江市».«内江市海绵城市建设管理条例»

/- 原文
第五条　市、县（市、区）人民政府是全面推进海绵城市建设的责任主体，统筹海绵城市建设与运行管理，将海绵城市建设纳入国民经济和社会发展规划、国土空间规划，制定海绵城市建设管理的评价考核办法。
-/

/- 推进建设的政府职责。统筹建设和运行，纳入经济社会发展规划、国土空间规划，并制定评价考核办法 -/
def spongeCityGovernance (coordinate socioeconomicPlan spatialPlan evaluation : Bool) : Bool := coordinate && socioeconomicPlan && spatialPlan && evaluation

theorem spongeCityGovernanceRule (coordinate socioeconomicPlan spatialPlan evaluation : Bool) (h : spongeCityGovernance coordinate socioeconomicPlan spatialPlan evaluation = true) : coordinate = true := by
  simp [spongeCityGovernance, Bool.and_eq_true] at h
  exact h.1.1.1

example : spongeCityGovernance true true true true = true := by decide
example : spongeCityGovernance false true true true = false := by decide

/- 原文
第十四条　建设项目相关责任单位应当按照下列要求落实海绵城市建设责任：
（一）建设单位编制项目建议书、可行性研究报告和设计招标文件应当明确海绵城市建设要求和内容；按照海绵城市建设专项规划、海绵城市技术规范和标准、建设项目设计文件要求，科学合理统筹建设；组织对建设项目中海绵城市建设内容进行专项验收；
（二）设计单位开展项目方案设计、初步设计和施工图设计时，按照海绵城市技术规范和标准，同步编制海绵城市建设设计专篇；
（三）施工图审查机构依法对海绵城市设计内容进行审查；审查不合格的，将施工图退回建设单位并出具审查意见告知书，说明不合格原因；
（四）施工单位按照海绵城市技术规范和标准、建设项目设计文件进行施工，对工程质量负责；
（五）监理单位按照海绵城市技术规范和标准、建设项目设计文件等实施工程监理，代表建设单位对施工质量实施监理；
（六）法律法规规定的其他责任。
-/

/- 施工图审查不合格处理。审查不合格须退回施工图并书面告知原因 -/
def reviewResponse (passed returned writtenNotice explainsReason : Bool) : Bool := passed || (returned && writtenNotice && explainsReason)

theorem reviewResponseRule (r e : Bool) : reviewResponse false r false e = false := by simp [reviewResponse]

example : reviewResponse false true true true = true := by decide
example : reviewResponse false true true false = false := by decide

/- 原文
第十九条　城市道路广场、公园绿地、排水防涝设施、城市水系等市政基础设施项目的海绵城市设施由相关主管部门或者其委托的单位运行维护。
公共建筑、住宅小区、工业项目等其他项目的海绵城市设施由所有权人、使用人或者其委托的单位运行维护。
-/

/- 海绵城市设施运行维护主体。市政基础设施由主管部门或受托单位负责，其他项目由所有权人、使用人或其受托单位负责 -/
def maintenanceAuthorized (municipal authority authorityDelegate owner user ownerOrUserDelegate : Bool) : Bool := if municipal then authority || authorityDelegate else owner || user || ownerOrUserDelegate

theorem maintenanceAuthorizedRule (a b c d : Bool) : maintenanceAuthorized true a true b c d = true := by simp [maintenanceAuthorized]

example : maintenanceAuthorized false false false false true false = true := by decide
example : maintenanceAuthorized true false false true false false = false := by decide

/- 原文
第二十一条　城市雨水行泄通道、易发生内涝路段、下穿隧道、下凹式绿地、雨水花园等设置海绵城市设施的区域，由负有管理责任的单位设置警示标识，制定应急处理措施。
-/

/- 警示标识和应急安排管理职责。设施设置区域内由负有管理责任的单位设置警示标识并制定应急处理措施 -/
def siteSafeguards (facilityArea manager signs emergencyPlan : Bool) : Bool := !(facilityArea && manager) || (signs && emergencyPlan)

theorem siteSafeguardsRule (s : Bool) : siteSafeguards true true s false = false := by simp [siteSafeguards]

example : siteSafeguards true true true true = true := by decide
example : siteSafeguards true true false true = false := by decide

/- 原文
第二十四条　建设、设计、施工、监理、工程质量检测、施工图审查、运行维护等单位违反本条例规定的行为，依照国家规定记入建筑市场信用监管系统。
-/

/- 建筑市场信用监管记录。列明单位有违反条例行为的，依国家规定纳入信用监管系统 -/
def creditRecordingRequired (covered violated : Bool) : Bool := covered && violated

theorem creditRecordingRequiredRule (c : Bool) : creditRecordingRequired c false = false := by simp [creditRecordingRequired]

example : creditRecordingRequired true true = true := by decide
example : creditRecordingRequired false true = false := by decide

/- 原文
第二十八条　本条例下列用语的含义：
（一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
（二）海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
1.透水铺装、绿地屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
2.湿塘、蓄水池、雨水罐等集蓄利用设施；
3.调节塘、调节池等调节设施；
4.植草沟、渗管、渗渠等转输设施；
5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施；
6.监测设备。
-/

/- 年径流总量控制率。以得到控制的年均降雨量为分子、年均降雨总量为分母，零分母时比值不定义 -/
def annualRunoffControlRatio (controlled total : Nat) : Option (Nat × Nat) := if total = 0 then none else some (controlled, total)

theorem annualRunoffControlRatioRule (c : Nat) : annualRunoffControlRatio c 0 = none := rfl

example : annualRunoffControlRatio 100 200 = some (100, 200) := by decide
example : annualRunoffControlRatio 100 0 ≠ some (100, 0) := by decide

end LocalLaw.«四川省».«内江市».«内江市海绵城市建设管理条例»
