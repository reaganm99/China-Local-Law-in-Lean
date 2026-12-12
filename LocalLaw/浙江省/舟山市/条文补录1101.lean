import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第十四条（节选）　养犬的单位应当配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只。
并列两项任务
-/
def check_771c48d5516c_14 : Rule := ⟨"养犬的单位", "配备犬笼、犬舍、围墙等封闭安全防护设施", "安排专人饲养和管理犬只", []⟩
theorem rule_771c48d5516c_14 (x : Record) :
    review check_771c48d5516c_14 x = .missing ↔ gap check_771c48d5516c_14 x :=
  missing_iff check_771c48d5516c_14 x
example : tests check_771c48d5516c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三十六条（节选）　渔业等主管部门、海事管理机构和保护区管理机构应当加强保护区监测网络和预警体系建设，强化大数据分析研判，推动智能化、闭环化监督管理。
并列三项任务
-/
def check_8ea69aa23dd1_36 : Rule := ⟨"渔业等主管部门、海事管理机构和保护区管理机构", "加强保护区监测网络和预警体系建设", "强化大数据分析研判", ["推动智能化、闭环化监督管理"]⟩
theorem rule_8ea69aa23dd1_36 (x : Record) :
    review check_8ea69aa23dd1_36 x = .missing ↔ gap check_8ea69aa23dd1_36 x :=
  missing_iff check_8ea69aa23dd1_36 x
example : tests check_8ea69aa23dd1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第五条（节选）　社区、村（居）民委员会应当加强对文明行为的宣传和引导，配合乡（镇）人民政府、街道办事处推进文明行为促进工作。
并列两项任务
-/
def check_93f0a4f444e3_5 : Rule := ⟨"社区、村（居）民委员会", "加强对文明行为的宣传和引导", "配合乡（镇）人民政府、街道办事处推进文明行为促进工作", []⟩
theorem rule_93f0a4f444e3_5 (x : Record) :
    review check_93f0a4f444e3_5 x = .missing ↔ gap check_93f0a4f444e3_5 x :=
  missing_iff check_93f0a4f444e3_5 x
example : tests check_93f0a4f444e3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十五条（节选）　互联网信息管理部门应当完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，协助公安机关查处利用网络散布、传播虚假有害信息等违法行为。
并列三项任务
-/
def check_93f0a4f444e3_25 : Rule := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制", "加强对网络不文明行为的监测", ["协助公安机关查处利用网络散布、传播虚假有害信息等违法行为"]⟩
theorem rule_93f0a4f444e3_25 (x : Record) :
    review check_93f0a4f444e3_25 x = .missing ↔ gap check_93f0a4f444e3_25 x :=
  missing_iff check_93f0a4f444e3_25 x
example : tests check_93f0a4f444e3_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第十一条（节选）　交通运输部门应当优化海岛公共交通线路设计，完善客运出租汽车和包车客运管理；
并列两项任务
-/
def check_2c5f88ec1d8a_11 : Rule := ⟨"交通运输部门", "优化海岛公共交通线路设计", "完善客运出租汽车和包车客运管理", []⟩
theorem rule_2c5f88ec1d8a_11 (x : Record) :
    review check_2c5f88ec1d8a_11 x = .missing ↔ gap check_2c5f88ec1d8a_11 x :=
  missing_iff check_2c5f88ec1d8a_11 x
example : tests check_2c5f88ec1d8a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第十五条（节选）　相关部门应当优化海岛民宿经营相关行政许可流程，提高证照办理效率。
并列两项任务
-/
def check_2c5f88ec1d8a_15 : Rule := ⟨"相关部门", "优化海岛民宿经营相关行政许可流程", "提高证照办理效率", []⟩
theorem rule_2c5f88ec1d8a_15 (x : Record) :
    review check_2c5f88ec1d8a_15 x = .missing ↔ gap check_2c5f88ec1d8a_15 x :=
  missing_iff check_2c5f88ec1d8a_15 x
example : tests check_2c5f88ec1d8a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第六条（节选）　市、县（区）人民政府应当加强对船舶污染物管理工作的领导，建立船舶污染物管理协调机制，研究解决船舶污染物管理中的重大问题。
并列三项任务
-/
def check_490b523c692c_6 : Rule := ⟨"市、县（区）人民政府", "加强对船舶污染物管理工作的领导", "建立船舶污染物管理协调机制", ["研究解决船舶污染物管理中的重大问题"]⟩
theorem rule_490b523c692c_6 (x : Record) :
    review check_490b523c692c_6 x = .missing ↔ gap check_490b523c692c_6 x :=
  missing_iff check_490b523c692c_6 x
example : tests check_490b523c692c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三十一条（节选）　市、县（区）人民政府应当加强船舶污染物污染环境应急能力建设，完善应急反应机制，制定应急预案。
并列三项任务
-/
def check_490b523c692c_31 : Rule := ⟨"市、县（区）人民政府", "加强船舶污染物污染环境应急能力建设", "完善应急反应机制", ["制定应急预案"]⟩
theorem rule_490b523c692c_31 (x : Record) :
    review check_490b523c692c_31 x = .missing ↔ gap check_490b523c692c_31 x :=
  missing_iff check_490b523c692c_31 x
example : tests check_490b523c692c_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
原文节选
第三条（节选）　市、县（区）人民政府应当加强对烟花爆竹经营、燃放等管理工作的领导，统筹协调有关重大事项。
并列两项任务
-/
def check_e0cfd87f881b_3 : Rule := ⟨"市、县（区）人民政府", "加强对烟花爆竹经营、燃放等管理工作的领导", "统筹协调有关重大事项", []⟩
theorem rule_e0cfd87f881b_3 (x : Record) :
    review check_e0cfd87f881b_3 x = .missing ↔ gap check_e0cfd87f881b_3 x :=
  missing_iff check_e0cfd87f881b_3 x
example : tests check_e0cfd87f881b_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第八条（节选）　市、县（区）人民政府应当加强对青少年的科学技术教育，提高青少年科技创新能力。
并列两项任务
-/
def check_f721f1f9ba54_8 : Rule := ⟨"市、县（区）人民政府", "加强对青少年的科学技术教育", "提高青少年科技创新能力", []⟩
theorem rule_f721f1f9ba54_8 (x : Record) :
    review check_f721f1f9ba54_8 x = .missing ↔ gap check_f721f1f9ba54_8 x :=
  missing_iff check_f721f1f9ba54_8 x
example : tests check_f721f1f9ba54_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十条（节选）　市、县（区）人民政府应当制定促进人才培养的有效措施，拓宽人才培养渠道，加强创新型人才的后备队伍建设。
并列三项任务
-/
def check_f721f1f9ba54_20 : Rule := ⟨"市、县（区）人民政府", "制定促进人才培养的有效措施", "拓宽人才培养渠道", ["加强创新型人才的后备队伍建设"]⟩
theorem rule_f721f1f9ba54_20 (x : Record) :
    review check_f721f1f9ba54_20 x = .missing ↔ gap check_f721f1f9ba54_20 x :=
  missing_iff check_f721f1f9ba54_20 x
example : tests check_f721f1f9ba54_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强渔（农）业科技创新和推广体系建设，支持建立多种所有制形式的渔（农）业技术推广机构，完善渔（农）业科技服务网络。
并列三项任务
-/
def check_f721f1f9ba54_29 : Rule := ⟨"市、县（区）人民政府", "加强渔（农）业科技创新和推广体系建设", "支持建立多种所有制形式的渔（农）业技术推广机构", ["完善渔（农）业科技服务网络"]⟩
theorem rule_f721f1f9ba54_29 (x : Record) :
    review check_f721f1f9ba54_29 x = .missing ↔ gap check_f721f1f9ba54_29 x :=
  missing_iff check_f721f1f9ba54_29 x
example : tests check_f721f1f9ba54_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十二条（节选）　市、县（区）人民政府应当设立创业风险投资引导基金，引导社会资金对科技创业企业进行投资，引导社会资本进入科技风险投资领域，扶持适应经济社会发展需要的初创科技企业和有前景的高新技术产业项目。
并列四项任务
-/
def check_f721f1f9ba54_32 : Rule := ⟨"市、县（区）人民政府", "设立创业风险投资引导基金", "引导社会资金对科技创业企业进行投资", ["引导社会资本进入科技风险投资领域", "扶持适应经济社会发展需要的初创科技企业和有前景的高新技术产业项目"]⟩
theorem rule_f721f1f9ba54_32 (x : Record) :
    review check_f721f1f9ba54_32 x = .missing ↔ gap check_f721f1f9ba54_32 x :=
  missing_iff check_f721f1f9ba54_32 x
example : tests check_f721f1f9ba54_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十六条（节选）　市、县（区）人民政府应当加大对高新技术产业园区、大学科技园、农业科技园等各类科技创新园区的投入，提高其基础设施配套水平和管理服务水平。
并列两项任务
-/
def check_f721f1f9ba54_36 : Rule := ⟨"市、县（区）人民政府", "加大对高新技术产业园区、大学科技园、农业科技园等各类科技创新园区的投入", "提高其基础设施配套水平和管理服务水平", []⟩
theorem rule_f721f1f9ba54_36 (x : Record) :
    review check_f721f1f9ba54_36 x = .missing ↔ gap check_f721f1f9ba54_36 x :=
  missing_iff check_f721f1f9ba54_36 x
example : tests check_f721f1f9ba54_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十七条（节选）　市、县（区）人民政府应当促进服务科技创新的技术咨询、技术评估、技术转让、专利代理、科技信息、法律服务等科技中介服务机构的发展，完善技术服务市场管理体制和运行机制，推动建立与科技创新和经济发展相适应的科技中介服务体系。
并列三项任务
-/
def check_f721f1f9ba54_37 : Rule := ⟨"市、县（区）人民政府", "促进服务科技创新的技术咨询、技术评估、技术转让、专利代理、科技信息、法律服务等科技中介服务机构的发展", "完善技术服务市场管理体制和运行机制", ["推动建立与科技创新和经济发展相适应的科技中介服务体系"]⟩
theorem rule_f721f1f9ba54_37 (x : Record) :
    review check_f721f1f9ba54_37 x = .missing ↔ gap check_f721f1f9ba54_37 x :=
  missing_iff check_f721f1f9ba54_37 x
example : tests check_f721f1f9ba54_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第四十条（节选）　市、县（区）人民政府应当建立财政资金支持项目实施及经费使用管理制度，完善财政科技经费使用情况的公开公示制度。
并列两项任务
-/
def check_f721f1f9ba54_40 : Rule := ⟨"市、县（区）人民政府", "建立财政资金支持项目实施及经费使用管理制度", "完善财政科技经费使用情况的公开公示制度", []⟩
theorem rule_f721f1f9ba54_40 (x : Record) :
    review check_f721f1f9ba54_40 x = .missing ↔ gap check_f721f1f9ba54_40 x :=
  missing_iff check_f721f1f9ba54_40 x
example : tests check_f721f1f9ba54_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
