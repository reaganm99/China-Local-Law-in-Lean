import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文
第二条　本市行政区域内产业工人的职业发展、服务保障、权益维护等工作，适用本条例。
本条例所称产业工人，是指与生产性企业、生产性服务业企业建立劳动关系，从事生产劳动并获得劳动报酬的劳动者。
地域和事项 · 「本市行政区域内产业工人的职业发展、服务保障、权益维护等工作，适用本条例。」
-/
def domain_9dd47e6b6c41_2 : Domain := ⟨"江苏省", "宿迁市", "产业工人的职业发展、服务保障、权益维护等工作", false⟩
def check_9dd47e6b6c41_2 := route domain_9dd47e6b6c41_2
theorem rule_9dd47e6b6c41_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dd47e6b6c41_2 p c fact other = .included ↔ territory domain_9dd47e6b6c41_2 p c ∧
    fact domain_9dd47e6b6c41_2.subject = .yes ∧ (domain_9dd47e6b6c41_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dd47e6b6c41_2 p c fact other
example : check_9dd47e6b6c41_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_9dd47e6b6c41_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dd47e6b6c41_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文
第十条　行政检查工作人员实施现场检查时，除应当遵守法律、法规规定的程序外，还应当遵守下列规定：
（一）制定检查方案并经行政检查主体负责人批准；
（二）主动出示载明检查事由、依据和范围的检查通知书和行政执法证件，并告知企业相关权利义务；
（三）登录涉企行政检查公示与备案系统，实时上传检查主体、人员、事项等数据；
（四）采用现场检查笔录、录音或者影像等方式，对检查的相关情况进行记录。
行政检查记录应当妥善保存，保存期限按照相关法律、法规及档案管理规定执行。
分项义务 · 「行政检查工作人员实施现场检查时，除应当遵守法律、法规规定的程序外，还应当遵守下列规定：」
-/
def check_a7fbb1ecba24_10 := review .obligation 4
theorem rule_a7fbb1ecba24_10 (xs : List Item) :
    check_a7fbb1ecba24_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a7fbb1ecba24_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a7fbb1ecba24_10 (List.replicate 4 .yes) = .clear := by decide
example : check_a7fbb1ecba24_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_a7fbb1ecba24_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第二条　本市行政区域内住宅物业的使用、维护、服务及其监督管理活动，适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指业主通过选聘物业服务企业，或者业主自行对住宅物业管理区域（以下简称物业管理区域）内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内住宅物业的使用、维护、服务及其监督管理活动，适用本条例。」
-/
def domain_9df7081475d8_2 : Domain := ⟨"江苏省", "宿迁市", "住宅物业的使用、维护、服务及其监督管理活动", false⟩
def check_9df7081475d8_2 := route domain_9df7081475d8_2
theorem rule_9df7081475d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9df7081475d8_2 p c fact other = .included ↔ territory domain_9df7081475d8_2 p c ∧
    fact domain_9df7081475d8_2.subject = .yes ∧ (domain_9df7081475d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9df7081475d8_2 p c fact other
example : check_9df7081475d8_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_9df7081475d8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9df7081475d8_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第十三条　筹备组成员应当符合下列条件：
（一）具有完全民事行为能力；
（二）本人及其配偶、直系亲属未在同一物业管理区域内提供前期物业服务的企业任职；
（三）无索取、非法收受建设单位、物业服务企业的利益或者报酬的行为；
（四）无严重失信行为；
（五）法律、法规规定的其他条件。
筹备组中的业主成员应当从遵纪守法、热心公益事业、责任心强、具有一定组织能力，并且本人及其配偶、直系亲属未在本物业管理区域建设单位任职的业主中产生。
分项义务 · 「筹备组成员应当符合下列条件：」
-/
def check_9df7081475d8_13 := review .obligation 5
theorem rule_9df7081475d8_13 (xs : List Item) :
    check_9df7081475d8_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9df7081475d8_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9df7081475d8_13 (List.replicate 5 .yes) = .clear := by decide
example : check_9df7081475d8_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_9df7081475d8_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第十四条　业主大会会议分为定期会议和临时会议。
业主大会定期会议，由业主委员会按照业主大会议事规则的规定组织召开。有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：
（一）专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上的业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主委员会不按照规定组织召开业主大会定期会议和临时会议的，由街道办事处（乡镇人民政府）责令限期组织召开。逾期仍不组织召开的，由街道办事处（乡镇人民政府）组织召开，并公告全体业主。
除业主委员会和街道办事处（乡镇人民政府）外，其他任何单位和个人不得组织召开业主大会会议。
列举情形之一 · 「有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：」
-/
def check_9df7081475d8_14 := review .alternative 3
theorem rule_9df7081475d8_14 (xs : List Item) :
    check_9df7081475d8_14 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9df7081475d8_14 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9df7081475d8_14 (List.replicate 3 .no) = .clear := by decide
example : check_9df7081475d8_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_9df7081475d8_14 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第六十四条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）将没有防水要求的房间或者阳台等改为卫生间、厨房或其他用途，或者将卫生间改在下层住户的厨房、卧室、起居室和书房的上方；
（三）擅自改变房屋外观；
（四）违法搭建建筑物、构筑物；
（五）损坏或者擅自占用、改建物业共用部位；
（六）损坏或者擅自占用、移装共用设施设备；
（七）侵占绿地、损坏绿化和绿化设施；
（八）擅自摆摊设点、占道经营，无序停放车辆；
（九）乱丢垃圾，高空抛物；
（十）发出超过规定标准的噪声；
（十一）擅自在建筑物、构筑物或者树木上悬挂、张贴、涂写、刻画；
（十二）擅自架设电线、电缆；
（十三）违规饲养动物，影响物业管理区域的卫生和业主的正常生活；
（十四）生产、储存、经营易燃、易爆、放射性等危险物品，存放、铺设超负荷物品；
（十五）占用、堵塞、封闭消防通道，在消防通道上设置路障，损坏、挪用或者停用消防设备；
（十六）法律、法规和管理规约（临时管理规约）禁止的其他行为。
有前款所列行为之一的，物业服务企业、业主委员会应当及时进行劝阻、制止；劝阻、制止无效的，应当及时向相关主管部门报告，相关主管部门接到报告后应当及时登记、处理；业主对侵害自己合法权益的行为，可以依法向人民法院提起诉讼；业主委员会可以对侵害业主共同利益的行为向人民法院提起诉讼。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_9df7081475d8_64 := review .prohibition 16
theorem rule_9df7081475d8_64 (xs : List Item) :
    check_9df7081475d8_64 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_9df7081475d8_64 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_9df7081475d8_64 (List.replicate 16 .no) = .clear := by decide
example : check_9df7081475d8_64 (List.replicate 16 .unknown) = .pending := by decide
example : check_9df7081475d8_64 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第八十二条　物业服务企业有下列情形之一的，由物业管理行政主管部门按照信用管理规定，依据生效的法律文书，将相关企业及其法定代表人的失信信息录入信用管理档案：
（一）未按照本条例第四十七条第一款规定移交相关资料的；
（二）无正当理由违反物业服务合同约定，停止服务的；
（三）违反物业管理法律、法规的其他情形。
建设单位违反本条例第二十八条、第二十九条规定，未通过招标投标方式选聘物业服务企业，或者未经批准采取协议方式选聘物业服务企业的，由物业管理行政主管部门按照信用管理规定，依据生效的法律文书，将相关企业及其法定代表人的失信信息录入信用管理档案。
列举情形之一 · 「物业服务企业有下列情形之一的，由物业管理行政主管部门按照信用管理规定，依据生效的法律文书，将相关企业及其法定代表人的失信信息录入信用管理档案：」
-/
def check_9df7081475d8_82 := review .alternative 3
theorem rule_9df7081475d8_82 (xs : List Item) :
    check_9df7081475d8_82 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9df7081475d8_82 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9df7081475d8_82 (List.replicate 3 .no) = .clear := by decide
example : check_9df7081475d8_82 (List.replicate 3 .unknown) = .pending := by decide
example : check_9df7081475d8_82 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文
第八十三条　业主有下列行为之一的，由街道办事处（乡镇人民政府）按照信用管理规定，依据生效的法律文书，将相关业主的失信信息报送信用管理行政主管部门，录入信用管理档案：
（一）欠交物业费，经仲裁裁决或者生效判决确认后应当交纳而仍不交纳的；
（二）违反管理规约（临时管理规约）或者违反本条例第六十四条第一款规定的情形，情节严重的；
（三）违反物业管理法律、法规的其他情形。
业主委员会不按照本条例第二十二条第一款规定移交相关材料物品的，由街道办事处（乡镇人民政府）按照信用管理规定，依据生效的法律文书，将业主委员会的相关责任人员的失信信息报送信用管理行政主管部门，录入信用管理档案。
列举情形之一 · 「业主有下列行为之一的，由街道办事处（乡镇人民政府）按照信用管理规定，依据生效的法律文书，将相关业主的失信信息报送信用管理行政主管部门，录入信用管理档案：」
-/
def check_9df7081475d8_83 := review .alternative 3
theorem rule_9df7081475d8_83 (xs : List Item) :
    check_9df7081475d8_83 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9df7081475d8_83 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9df7081475d8_83 (List.replicate 3 .no) = .clear := by decide
example : check_9df7081475d8_83 (List.replicate 3 .unknown) = .pending := by decide
example : check_9df7081475d8_83 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十三条　个人申请养犬登记的，应当具有完全民事行为能力、有固定住所并独户居住、有本市户籍或者在本市长期居住。
个人申请养犬登记应当提供下列材料：
（一）居民身份证、户口簿或者居住证等合法身份证明；
（二）不动产权属证明或者房屋租赁合同等固定住所合法证明；
（三）犬只狂犬病免疫证明；
（四）犬只近期正面、侧面照片；
（五）法律、法规规定的其他材料。
分项义务 · 「个人申请养犬登记应当提供下列材料：」
-/
def check_c80d78761488_13 := review .obligation 5
theorem rule_c80d78761488_13 (xs : List Item) :
    check_c80d78761488_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c80d78761488_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c80d78761488_13 (List.replicate 5 .yes) = .clear := by decide
example : check_c80d78761488_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_c80d78761488_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文
第十四条　单位申请养犬登记的，应当提供下列材料：
（一）统一社会信用代码；
（二）单位法定代表人或者主要负责人、犬只专门管理人的合法身份证明；
（三）犬只的品种、数量以及养犬必要性的说明；
（四）犬只狂犬病免疫证明；
（五）犬只近期正面、侧面照片；
（六）单位饲养场所、安全防护设施的证明；
（七）法律、法规规定的其他材料。
分项义务 · 「单位申请养犬登记的，应当提供下列材料：」
-/
def check_c80d78761488_14 := review .obligation 7
theorem rule_c80d78761488_14 (xs : List Item) :
    check_c80d78761488_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c80d78761488_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c80d78761488_14 (List.replicate 7 .yes) = .clear := by decide
example : check_c80d78761488_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_c80d78761488_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文
第二条　本条例适用于本市行政区域内农村公路的规划、建设、管理、养护、运营、服务及其相关活动。
本条例所称农村公路，是指纳入农村公路（含桥梁、隧道和渡口）规划，并按照公路工程技术标准修建的县道、乡道、村道及其所属设施。
地域和事项 · 「本条例适用于本市行政区域内农村公路的规划、建设、管理、养护、运营、服务及其相关活动。」
-/
def domain_0bdce701464a_2 : Domain := ⟨"江苏省", "宿迁市", "农村公路的规划、建设、管理、养护、运营、服务及其相关活动", false⟩
def check_0bdce701464a_2 := route domain_0bdce701464a_2
theorem rule_0bdce701464a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0bdce701464a_2 p c fact other = .included ↔ territory domain_0bdce701464a_2 p c ∧
    fact domain_0bdce701464a_2.subject = .yes ∧ (domain_0bdce701464a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0bdce701464a_2 p c fact other
example : check_0bdce701464a_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_0bdce701464a_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0bdce701464a_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文
第二条　本市行政区域内农村水体管护以及监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内农村水体管护以及监督管理工作，适用本条例。」
-/
def domain_29418b13b1a1_2 : Domain := ⟨"江苏省", "宿迁市", "农村水体管护以及监督管理工作", false⟩
def check_29418b13b1a1_2 := route domain_29418b13b1a1_2
theorem rule_29418b13b1a1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29418b13b1a1_2 p c fact other = .included ↔ territory domain_29418b13b1a1_2 p c ∧
    fact domain_29418b13b1a1_2.subject = .yes ∧ (domain_29418b13b1a1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29418b13b1a1_2 p c fact other
example : check_29418b13b1a1_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_29418b13b1a1_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29418b13b1a1_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文
第二条　本市行政区域内的市、县中心城区农贸市场的规划、建设、经营和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内的市、县中心城区农贸市场的规划、建设、经营和监督管理等活动，适用本条例。」
-/
def domain_713f456be461_2 : Domain := ⟨"江苏省", "宿迁市", "的市、县中心城区农贸市场的规划、建设、经营和监督管理等活动", false⟩
def check_713f456be461_2 := route domain_713f456be461_2
theorem rule_713f456be461_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_713f456be461_2 p c fact other = .included ↔ territory domain_713f456be461_2 p c ∧
    fact domain_713f456be461_2.subject = .yes ∧ (domain_713f456be461_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_713f456be461_2 p c fact other
example : check_713f456be461_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_713f456be461_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_713f456be461_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文
第二十条　在雨水汇入古黄河、马陵河、西民便河的区域内进行建设和生产经营活动，应当符合下列规定：
（一）新建、扩建、改建广场、绿地和住宅区、单位庭院的，应当建设雨水滞渗、过滤或者收集利用设施；
（二）新建住宅小区或者进行老旧小区改造的，应当在住宅楼阳台设置污水立管并接入城镇污水管网；
（三）运输、贮存危险化学品或者有毒液体的，应当在符合生态环境保护标准和规范的清洗点清洗运输车辆和贮存容器；
（四）种植农作物的，应当科学合理安全使用农药、肥料等农业投入品。
前款所指雨水汇入古黄河、马陵河、西民便河区域的具体范围由市、有关县（区）人民政府根据河道周边的地理环境确定。
分项义务 · 「在雨水汇入古黄河、马陵河、西民便河的区域内进行建设和生产经营活动，应当符合下列规定：」
-/
def check_5dc8c9ed18b2_20 := review .obligation 4
theorem rule_5dc8c9ed18b2_20 (xs : List Item) :
    check_5dc8c9ed18b2_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5dc8c9ed18b2_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5dc8c9ed18b2_20 (List.replicate 4 .yes) = .clear := by decide
example : check_5dc8c9ed18b2_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_5dc8c9ed18b2_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文
第二十二条　市、有关县（区）人民政府在古黄河、马陵河、西民便河水环境保护工作中履行下列职责：
（一）将水环境保护纳入国民经济和社会发展规划；
（二）根据依法批准的流域水生态环境保护规划和实际需要，组织编制本行政区域的水生态环境保护规划；
（三）建立和完善水环境保护财政投入机制，支持和鼓励社会资本参与水环境保护工作；
（四）统筹协调水环境保护中有关部门之间、区域之间的重大事务；
（五）督促下级人民政府和有关责任单位依法履行水环境保护职责；
（六）加强对水环境保护的宣传教育，引导公民、法人和非法人组织参与水环境保护的有关活动；
（七）其他依法应当履行的职责。
有关乡镇人民政府（街道办事处）应当做好本辖区内古黄河、马陵河、西民便河水环境保护工作。
有关村（居）民委员会应当协助乡镇人民政府（街道办事处）做好古黄河、马陵河、西民便河水环境保护工作。
分项义务 · 「市、有关县（区）人民政府在古黄河、马陵河、西民便河水环境保护工作中履行下列职责：」
-/
def check_5dc8c9ed18b2_22 := review .obligation 7
theorem rule_5dc8c9ed18b2_22 (xs : List Item) :
    check_5dc8c9ed18b2_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5dc8c9ed18b2_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5dc8c9ed18b2_22 (List.replicate 7 .yes) = .clear := by decide
example : check_5dc8c9ed18b2_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_5dc8c9ed18b2_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文
第二条　本市行政区域内城市快速路的规划建设、养护维修、路政管理和交通安全管理，适用本条例。
地域和事项 · 「本市行政区域内城市快速路的规划建设、养护维修、路政管理和交通安全管理，适用本条例。」
-/
def domain_e901fc46b3d8_2 : Domain := ⟨"江苏省", "宿迁市", "城市快速路的规划建设、养护维修、路政管理和交通安全管理", false⟩
def check_e901fc46b3d8_2 := route domain_e901fc46b3d8_2
theorem rule_e901fc46b3d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e901fc46b3d8_2 p c fact other = .included ↔ territory domain_e901fc46b3d8_2 p c ∧
    fact domain_e901fc46b3d8_2.subject = .yes ∧ (domain_e901fc46b3d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e901fc46b3d8_2 p c fact other
example : check_e901fc46b3d8_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_e901fc46b3d8_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e901fc46b3d8_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文
第十三条　机动车在城市快速路行驶时，不得有下列行为：
（一）停车（遇障碍、发生故障等必须停车的情况除外）、倒车、逆行或者掉头；
（二）在匝道、加速车道或者减速车道上超车；
（三）骑、轧车行道分界线；
（四）学习驾驶机动车；
（五）试车；
（六）上下人员、装卸货物；
（七）违反道路交通安全法律、法规和其他道路通行规定的行为。
车辆因遇故障需要停车检修的，应当提前开启右转向灯驶离城市快速路。确因故障不能行驶的，应当按照规定设置警告标志，做好安全防护措施。故障无法及时排除的，应当立即向公安机关交通管理部门报告。
分项禁止 · 「机动车在城市快速路行驶时，不得有下列行为：」
-/
def check_e901fc46b3d8_13 := review .prohibition 7
theorem rule_e901fc46b3d8_13 (xs : List Item) :
    check_e901fc46b3d8_13 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_e901fc46b3d8_13 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_e901fc46b3d8_13 (List.replicate 7 .no) = .clear := by decide
example : check_e901fc46b3d8_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_e901fc46b3d8_13 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第十六条　除超过10千伏的电力管线外，新建管线不得采用架空方式敷设。由于技术、安全等原因需要采用架空方式敷设管线的，由市、县自然资源和规划主管部门会同相关管线行业主管部门和管线产权单位、管理单位确定。
采用架空方式敷设的管线应当符合下列要求：
（一）符合国土空间规划要求和相关技术标准、规范；
（二）不得影响道路交通、居民安全以及其他建（构）筑物和设施安全；
（三）与城市景观相协调；
（四）与既有同一性质的架空管线合并架设；
（五）道路上同一性质的架空管线不超过两个廊道，影响安全的除外。
既有架空管线应当按照统筹规划、严格控制、节约用地原则，逐步进行入地改造；因技术、安全等原因无法入地的，应当符合前款要求。
分项义务 · 「采用架空方式敷设的管线应当符合下列要求：」
-/
def check_2321b96cf4fd_16 := review .obligation 5
theorem rule_2321b96cf4fd_16 (xs : List Item) :
    check_2321b96cf4fd_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2321b96cf4fd_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2321b96cf4fd_16 (List.replicate 5 .yes) = .clear := by decide
example : check_2321b96cf4fd_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_2321b96cf4fd_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第二十六条　管线工程建设单位应当履行下列职责：
（一）依法进行环境影响评价，施工前对施工区域管线进行调查，收集施工现场、毗邻区域管线完整的现状资料，并向勘察、设计、施工、监理等单位提供，要求相关单位在设计和施工中采取措施保护既有管线；
（二）与城市道路、轨道交通同步施工时，服从城市道路、轨道交通建设单位安排的合理工期；
（三）施工前编制施工地段既有管线保护方案，报送主体工程建设单位，并采取安全防护措施，确保相邻管线安全；
（四）施工前通知相关管线产权单位、管理单位做好施工现场既有管线交底和监护工作；
（五）地下管线工程覆土前，地上管线工程基础完工后，委托具有相应资质等级的测绘单位进行竣工测量；
（六）组织管线工程竣工验收，并办理备案手续；
（七）法律、法规规定的其他职责。
分项义务 · 「管线工程建设单位应当履行下列职责：」
-/
def check_2321b96cf4fd_26 := review .obligation 7
theorem rule_2321b96cf4fd_26 (xs : List Item) :
    check_2321b96cf4fd_26 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2321b96cf4fd_26 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2321b96cf4fd_26 (List.replicate 7 .yes) = .clear := by decide
example : check_2321b96cf4fd_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_2321b96cf4fd_26 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第二十八条　管线工程施工单位应当履行下列职责：
（一）在施工前制定施工管理规定，明确现场安全责任人，设置现场告示牌、警示标志和围挡，向社会公示施工信息；
（二）按照现场放线、工程设计文件、技术规范、操作规程要求施工；
（三）施工发现不明管线、管线未标注或者标注与现状资料不符的，立即停止施工，查清情况并采取安全防护措施；
（四）施工中损坏管线的，立即采取紧急措施，并通知管线工程建设单位和管线产权单位、管理单位；
（五）涉及桥梁的，按照桥梁安全保护设计方案和相应施工方案施工；
（六）法律、法规规定的其他职责。
分项义务 · 「管线工程施工单位应当履行下列职责：」
-/
def check_2321b96cf4fd_28 := review .obligation 6
theorem rule_2321b96cf4fd_28 (xs : List Item) :
    check_2321b96cf4fd_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2321b96cf4fd_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2321b96cf4fd_28 (List.replicate 6 .yes) = .clear := by decide
example : check_2321b96cf4fd_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_2321b96cf4fd_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第二十九条　管线工程监理单位应当对施工现场实行全程监理，并履行下列职责：
（一）发现管线工程设计不符合工程质量标准或者合同约定质量要求的，报告管线工程建设单位要求设计单位改正；
（二）按照工程建设强制性标准，对安全保护措施和专项施工方案进行审查；
（三）发现施工不符合工程设计要求、施工技术标准和合同约定的，及时制止并要求施工单位改正；
（四）发现存在管线事故隐患的，及时要求施工单位采取有效防范措施，并报告管线工程建设单位；
（五）法律、法规规定的其他职责。
分项义务 · 「管线工程监理单位应当对施工现场实行全程监理，并履行下列职责：」
-/
def check_2321b96cf4fd_29 := review .obligation 5
theorem rule_2321b96cf4fd_29 (xs : List Item) :
    check_2321b96cf4fd_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2321b96cf4fd_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2321b96cf4fd_29 (List.replicate 5 .yes) = .clear := by decide
example : check_2321b96cf4fd_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_2321b96cf4fd_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文
第三十五条　管线产权单位、管理单位应当建立管线巡查、维护和更新等管理制度，加强管线维护管理，并履行下列职责：
（一）按照有关规定和标准设置安全技术防范设施，执行安全技术规范，定期进行运行状态评估；
（二）开展日常巡查和定期维护，如实做好巡查和维护记录；
（三）对输送有毒有害、易燃易爆等物质以及可能存在其他安全隐患的管线进行重点监测，保证其安全运行；
（四）定期排查、及时消除管线存在的安全隐患；
（五）制定现场处置应急预案，定期开展应急演练；
（六）管线周边工程施工前，对既有管线敷设位置、功能井位等向建设单位进行现场和书面交底，可能影响管线安全的，指定专人对施工现场管线进行监护；
（七）配合相关单位开展老旧管线更新改造和管线普查、补测补绘；
（八）宣传管线安全与保护知识；
（九）法律、法规规定的其他职责。
分项义务 · 「管线产权单位、管理单位应当建立管线巡查、维护和更新等管理制度，加强管线维护管理，并履行下列职责：」
-/
def check_2321b96cf4fd_35 := review .obligation 9
theorem rule_2321b96cf4fd_35 (xs : List Item) :
    check_2321b96cf4fd_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2321b96cf4fd_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2321b96cf4fd_35 (List.replicate 9 .yes) = .clear := by decide
example : check_2321b96cf4fd_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_2321b96cf4fd_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文
第二条　本市行政区域内大运河文化遗产的保护、传承和利用及其监督保障活动，适用本条例。
本条例所称大运河文化遗产，是指列入本市大运河文化遗产保护名录的大运河遗存河道、水工遗存、各类伴生历史遗存等物质文化遗产，以及与大运河相关的非物质文化遗产。
地域和事项 · 「本市行政区域内大运河文化遗产的保护、传承和利用及其监督保障活动，适用本条例。」
-/
def domain_d5a0f0e57234_2 : Domain := ⟨"江苏省", "宿迁市", "大运河文化遗产的保护、传承和利用及其监督保障活动", false⟩
def check_d5a0f0e57234_2 := route domain_d5a0f0e57234_2
theorem rule_d5a0f0e57234_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d5a0f0e57234_2 p c fact other = .included ↔ territory domain_d5a0f0e57234_2 p c ∧
    fact domain_d5a0f0e57234_2.subject = .yes ∧ (domain_d5a0f0e57234_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d5a0f0e57234_2 p c fact other
example : check_d5a0f0e57234_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_d5a0f0e57234_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d5a0f0e57234_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文
第十五条　生产经营单位的主要负责人对本单位的安全生产工作全面负责，除履行法律、法规规定的安全生产职责外，还应当履行下列职责：
（一）明确本单位技术管理机构的安全生产技术保障职能并配备安全技术人员；
（二）每季度至少组织召开一次安全生产会议，研究解决安全生产问题；
（三）开展安全生产标准化建设和安全文化建设；
（四）配合做好生产安全事故调查处理，落实事故防范和整改措施。
分项义务 · 「生产经营单位的主要负责人对本单位的安全生产工作全面负责，除履行法律、法规规定的安全生产职责外，还应当履行下列职责：」
-/
def check_e7605cb52c4c_15 := review .obligation 4
theorem rule_e7605cb52c4c_15 (xs : List Item) :
    check_e7605cb52c4c_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e7605cb52c4c_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e7605cb52c4c_15 (List.replicate 4 .yes) = .clear := by decide
example : check_e7605cb52c4c_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_e7605cb52c4c_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文
第十二条　产生工业固体废物的单位应当遵守下列规定：
（一）依法申请领取排污许可证；
（二）建立健全工业固体废物管理台账，如实记录产生工业固体废物的种类、数量、流向、贮存、利用、处置等信息，实现工业固体废物可追溯、可查询；
（三）按照国家、行业、地方标准和程序识别工业固体废物和副产品，不得将工业固体废物按照副产品进行使用、流通；
（四）依法实施清洁生产审核，通过采取原料替代、提升生产工艺、优化过程管理等措施，减少工业固体废物的产生量，降低工业固体废物的危害性；
（五）法律、法规规定的其他要求。
分项义务 · 「产生工业固体废物的单位应当遵守下列规定：」
-/
def check_ba91a7143633_12 := review .obligation 5
theorem rule_ba91a7143633_12 (xs : List Item) :
    check_ba91a7143633_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ba91a7143633_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ba91a7143633_12 (List.replicate 5 .yes) = .clear := by decide
example : check_ba91a7143633_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_ba91a7143633_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文
第十三条　设置店招标牌，应当符合下列规定：
（一）不影响规划审批的建筑物、构筑物安全间距；
（二）不影响建筑物采光、通风和消防救援等正常功能；
（三）不得利用店招标牌推介产品或者发布经营服务信息；
（四）不得在设置方案之外利用建筑物楼顶；
（五）不得占用城市道路、公共绿地等市政公共设施；
（六）按照规定配置夜景光源。
分项义务 · 「设置店招标牌，应当符合下列规定：」
-/
def check_7efeecd3398a_13 := review .obligation 6
theorem rule_7efeecd3398a_13 (xs : List Item) :
    check_7efeecd3398a_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7efeecd3398a_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7efeecd3398a_13 (List.replicate 6 .yes) = .clear := by decide
example : check_7efeecd3398a_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_7efeecd3398a_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_b1c05b6a9296_2 : Domain := ⟨"江苏省", "宿迁市", "扬尘污染防治及其监督管理活动", false⟩
def check_b1c05b6a9296_2 := route domain_b1c05b6a9296_2
theorem rule_b1c05b6a9296_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1c05b6a9296_2 p c fact other = .included ↔ territory domain_b1c05b6a9296_2 p c ∧
    fact domain_b1c05b6a9296_2.subject = .yes ∧ (domain_b1c05b6a9296_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1c05b6a9296_2 p c fact other
example : check_b1c05b6a9296_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_b1c05b6a9296_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1c05b6a9296_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第十一条　房屋建筑及其附属设施工程施工除符合本条例第十条的规定外，还应当符合下列规定：
（一）施工工地的作业区、生活区进行混凝土硬化，道路强度、厚度、宽度满足安全通行、卫生保洁的需要；
（二）建筑施工脚手架外侧设置不低于2000目/100cm2的密目式防尘网，拆除脚手架时采取先清理残留灰渣或者喷雾加湿等防尘抑尘措施；
（三）楼层内、高空平台的建筑垃圾清理，采取洒水、喷淋等防尘抑尘措施，并密封清运，禁止高空抛撒。
分项义务 · 「房屋建筑及其附属设施工程施工除符合本条例第十条的规定外，还应当符合下列规定：」
-/
def check_b1c05b6a9296_11 := review .obligation 3
theorem rule_b1c05b6a9296_11 (xs : List Item) :
    check_b1c05b6a9296_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b1c05b6a9296_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b1c05b6a9296_11 (List.replicate 3 .yes) = .clear := by decide
example : check_b1c05b6a9296_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_b1c05b6a9296_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第十二条　城市道路、桥梁、广场及地下管线等市政工程施工除符合本条例第十条的规定外，还应当符合下列规定：
（一）实施路面切割、破碎等作业时，采取洒水、喷淋等防尘抑尘措施；
（二）采取分段开挖、分段回填方式施工的工程，回填后的沟槽采取覆盖、洒水等防尘抑尘措施；
（三）使用风钻挖掘地面和清扫施工现场时，进行洒水防尘。
市政工程属于应急抢修的，不适用本条例第十条的规定，但应当按照前款规定采取防尘、抑尘措施，并及时清理残留物料。
分项义务 · 「城市道路、桥梁、广场及地下管线等市政工程施工除符合本条例第十条的规定外，还应当符合下列规定：」
-/
def check_b1c05b6a9296_12 := review .obligation 3
theorem rule_b1c05b6a9296_12 (xs : List Item) :
    check_b1c05b6a9296_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b1c05b6a9296_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b1c05b6a9296_12 (List.replicate 3 .yes) = .clear := by decide
example : check_b1c05b6a9296_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_b1c05b6a9296_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第十七条　园林绿化和养护施工应当符合下列规定：
（一）对园林绿化土方施工场地进行硬质围挡；
（二）对四十八小时内不能栽植的行道树树穴、尚未清运的种植土、废弃物料，采取覆盖、洒水等防尘抑尘措施；
（三）道路中心隔离带、分车带以及路边绿化带，其回填土的边缘低于路沿石的深度不少于三厘米；
（四）对绿化带、行道树下的裸露土地进行覆盖或者绿化；
（五）及时清扫残留在路面的种植土、废弃物料。
分项义务 · 「园林绿化和养护施工应当符合下列规定：」
-/
def check_b1c05b6a9296_17 := review .obligation 5
theorem rule_b1c05b6a9296_17 (xs : List Item) :
    check_b1c05b6a9296_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b1c05b6a9296_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b1c05b6a9296_17 (List.replicate 5 .yes) = .clear := by decide
example : check_b1c05b6a9296_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_b1c05b6a9296_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文
第十九条　装饰装修施工应当符合下列规定：
（一）对装饰装修材料采取覆盖措施，粉状材料进行密封存放；
（二）机械剔凿作业时采取局部覆盖等防尘抑尘措施；
（三）密封清运高层或者多层建筑装饰装修垃圾，禁止高空抛撒。
分项义务 · 「装饰装修施工应当符合下列规定：」
-/
def check_b1c05b6a9296_19 := review .obligation 3
theorem rule_b1c05b6a9296_19 (xs : List Item) :
    check_b1c05b6a9296_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b1c05b6a9296_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b1c05b6a9296_19 (List.replicate 3 .yes) = .clear := by decide
example : check_b1c05b6a9296_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_b1c05b6a9296_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_8c9cd573149f_2 : Domain := ⟨"江苏省", "宿迁市", "的文明行为促进工作", false⟩
def check_8c9cd573149f_2 := route domain_8c9cd573149f_2
theorem rule_8c9cd573149f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8c9cd573149f_2 p c fact other = .included ↔ territory domain_8c9cd573149f_2 p c ∧
    fact domain_8c9cd573149f_2.subject = .yes ∧ (domain_8c9cd573149f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8c9cd573149f_2 p c fact other
example : check_8c9cd573149f_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_8c9cd573149f_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8c9cd573149f_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文
第二条　本市行政区域内有关促进旅游业发展的规划引导、产业扶持、服务保障、市场规范等活动，适用本条例。
地域和事项 · 「本市行政区域内有关促进旅游业发展的规划引导、产业扶持、服务保障、市场规范等活动，适用本条例。」
-/
def domain_7bd1d74e24e6_2 : Domain := ⟨"江苏省", "宿迁市", "有关促进旅游业发展的规划引导、产业扶持、服务保障、市场规范等活动", false⟩
def check_7bd1d74e24e6_2 := route domain_7bd1d74e24e6_2
theorem rule_7bd1d74e24e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7bd1d74e24e6_2 p c fact other = .included ↔ territory domain_7bd1d74e24e6_2 p c ∧
    fact domain_7bd1d74e24e6_2.subject = .yes ∧ (domain_7bd1d74e24e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7bd1d74e24e6_2 p c fact other
example : check_7bd1d74e24e6_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_7bd1d74e24e6_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7bd1d74e24e6_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文
第二十三条　海绵城市设施运行维护单位应当履行下列职责：
（一）按照设计要求、竣工资料、运行状况等制定维护计划、管理制度；
（二）配备相应的维护人员，做好人员培训；
（三）开展日常巡查维护，如实做好巡查维护记录，保障设施正常运行；
（四）制定应急处理制度；
（五）暴雨、台风等特殊天气来临前后对设施和警示标识进行专门巡查，及时进行针对性维护；
（六）法律、法规规定的其他职责。
分项义务 · 「海绵城市设施运行维护单位应当履行下列职责：」
-/
def check_2e2b94654fd9_23 := review .obligation 6
theorem rule_2e2b94654fd9_23 (xs : List Item) :
    check_2e2b94654fd9_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2e2b94654fd9_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2e2b94654fd9_23 (List.replicate 6 .yes) = .clear := by decide
example : check_2e2b94654fd9_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_2e2b94654fd9_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文
第四条　消防监管部门（综合性消防救援队）按照国家和省相关规定依法履行下列工作职责：
（一）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
（二）按照规定负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练，对单位专职消防队和志愿消防队进行业务指导；
（三）组织开展城乡综合性消防救援，按照规定参与森林、内河火灾扑救和抢险救援、特种灾害事故救援；
（四）承担消防监督管理职责，组织开展火灾预防、消防监督执法、消防宣传教育以及火灾事故调查处理相关工作；
（五）统筹协调、组织指导相关部门履行消防安全职责，推动落实消防安全责任制；
（六）法律、法规、规章规定的其他工作职责。
分项义务 · 「消防监管部门（综合性消防救援队）按照国家和省相关规定依法履行下列工作职责：」
-/
def check_f98c956b8467_4 := review .obligation 6
theorem rule_f98c956b8467_4 (xs : List Item) :
    check_f98c956b8467_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f98c956b8467_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f98c956b8467_4 (List.replicate 6 .yes) = .clear := by decide
example : check_f98c956b8467_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_f98c956b8467_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文
第三十八条　电动自行车使用者应当遵守消防安全相关法律、法规、规章等规定，不得有下列行为：
（一）在建筑物的公共门厅、楼梯间、疏散通道、安全出口等区域停放电动自行车或者为其蓄电池充电；
（二）在住宅、宿舍、办公楼等室内场所存放电动自行车蓄电池或者为其充电；
（三）私拉电线或者插座为电动自行车充电；
（四）损坏、挪用或者擅自拆除、停用电动自行车集中停放充电场所消防设施、器材；
（五）携带电动自行车或者其蓄电池进入乘客电梯、公共交通工具；
（六）在未与门厅、电梯厅、安全出口等公共区域设置有效防火分隔的架空层，停放电动自行车或者为其蓄电池充电；
（七）在人员密集场所非集中停放充电区域停放电动自行车或者为其蓄电池充电；
（八）其他违反消防安全规定的行为。
物业服务企业发现管理区域内存在前款规定的消防安全违法行为，应当采取劝阻、制止措施；劝阻、制止无效的，应当及时向乡镇人民政府、街道办事处或者消防监管部门报告，相关单位应当在接到报告后二十四小时内依法处理。
分项禁止 · 「电动自行车使用者应当遵守消防安全相关法律、法规、规章等规定，不得有下列行为：」
-/
def check_f98c956b8467_38 := review .prohibition 8
theorem rule_f98c956b8467_38 (xs : List Item) :
    check_f98c956b8467_38 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_f98c956b8467_38 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_f98c956b8467_38 (List.replicate 8 .no) = .clear := by decide
example : check_f98c956b8467_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_f98c956b8467_38 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第二条　本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处置以及相关监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾的源头减量，分类投放、收集、运输、处置以及相关监督管理等活动，适用本条例。」
-/
def domain_3d363891cc18_2 : Domain := ⟨"江苏省", "宿迁市", "生活垃圾的源头减量，分类投放、收集、运输、处置以及相关监督管理等活动", false⟩
def check_3d363891cc18_2 := route domain_3d363891cc18_2
theorem rule_3d363891cc18_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d363891cc18_2 p c fact other = .included ↔ territory domain_3d363891cc18_2 p c ∧
    fact domain_3d363891cc18_2.subject = .yes ∧ (domain_3d363891cc18_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d363891cc18_2 p c fact other
example : check_3d363891cc18_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_3d363891cc18_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d363891cc18_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第二十五条　管理责任人应当履行下列职责：
（一）按照生活垃圾分类收集设施设备配置规范配置和维护生活垃圾分类收集容器，但新建、改建、扩建项目的生活垃圾分类收集容器由建设单位负责配置；
（二）建立生活垃圾分类投放日常管理制度，公示生活垃圾的投放地点、方式；
（三）开展生活垃圾分类知识宣传，设立生活垃圾分类宣传督导员，动员、指导单位和个人分类投放生活垃圾；
（四）及时劝阻不符合分类投放要求的行为；对不听劝阻的，及时报告城市管理等有关部门或者乡镇人民政府并协助处理；
（五）及时劝阻翻拣生活垃圾污染环境的行为，及时制止将已分类的生活垃圾混合的行为；
（六）将已分类的生活垃圾交由符合要求的单位收集、运输，并协助做好生活垃圾来源、种类、数量的交接登记；
（七）法律、法规规定的其他义务。
管理责任人可以利用信息化手段，指导、监督生活垃圾分类投放、收集、运输活动。
分项义务 · 「管理责任人应当履行下列职责：」
-/
def check_3d363891cc18_25 := review .obligation 7
theorem rule_3d363891cc18_25 (xs : List Item) :
    check_3d363891cc18_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3d363891cc18_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3d363891cc18_25 (List.replicate 7 .yes) = .clear := by decide
example : check_3d363891cc18_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_3d363891cc18_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文
第二十九条　生活垃圾处置单位应当遵守下列规定：
（一）按照技术标准、行业规范和操作规程分类处置生活垃圾；
（二）按照规定配置处置设施设备以及管理、操作人员；
（三）配备环境污染防治设施并保持其正常运行，防止对周边环境造成污染；
（四）建立环境信息公开制度，定期向社会公开年度环境报告书、主要污染物排放数据、环境检测信息等；
（五）建立管理台账，记录接收、处置生活垃圾的来源、数量、类别等信息，并定期上传至生活垃圾分类管理信息系统；
（六）法律、法规的其他规定。
分项义务 · 「生活垃圾处置单位应当遵守下列规定：」
-/
def check_3d363891cc18_29 := review .obligation 6
theorem rule_3d363891cc18_29 (xs : List Item) :
    check_3d363891cc18_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3d363891cc18_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3d363891cc18_29 (List.replicate 6 .yes) = .clear := by decide
example : check_3d363891cc18_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_3d363891cc18_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文
第二条　本市行政区域内电子商务产业发展及其相关管理和服务活动，适用本条例。
本条例所称电子商务产业，是指与电子商务相关的商品销售、服务提供、物流运输和电子支付等核心产业，以及电子商务在农业、制造业和服务业等领域融合应用带动的相关产业。
地域和事项 · 「本市行政区域内电子商务产业发展及其相关管理和服务活动，适用本条例。」
-/
def domain_6b46de890ed9_2 : Domain := ⟨"江苏省", "宿迁市", "电子商务产业发展及其相关管理和服务活动", false⟩
def check_6b46de890ed9_2 := route domain_6b46de890ed9_2
theorem rule_6b46de890ed9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6b46de890ed9_2 p c fact other = .included ↔ territory domain_6b46de890ed9_2 p c ∧
    fact domain_6b46de890ed9_2.subject = .yes ∧ (domain_6b46de890ed9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6b46de890ed9_2 p c fact other
example : check_6b46de890ed9_2 "江苏省" "宿迁市" (fun _ => .yes) .no = .included := by decide
example : check_6b46de890ed9_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6b46de890ed9_2 "江苏省" "宿迁市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文
第十五条　窨井盖维护管理责任主体应当履行下列职责：
（一）建立巡查、维护管理制度，定期对窨井盖进行巡查、养护、维修；
（二）建立管理信息更新制度，将窨井盖信息及时、准确报送至数字化城市管理监督指挥机构，由数字化城市管理监督指挥机构上传至城市运行管理服务平台；
（三）建立隐患排查整改制度，公布窨井盖报修电话，及时消除安全隐患；
（四）制定应急处置预案，配备应急抢修人员和设备，库存一定数量的窨井盖备用物资，定期开展应急处置演练；
（五）对废旧、破损的窨井盖及时更换维修，对已停止使用的窨井采取拆除、封填等处置措施；
（六）法律、法规规定的其他职责。
窨井盖维护管理责任主体发现所属管理区域内其他维护管理责任主体负责的窨井盖存在安全隐患的，应当及时告知相关窨井盖维护管理责任主体。
分项义务 · 「窨井盖维护管理责任主体应当履行下列职责：」
-/
def check_80136d626bf8_15 := review .obligation 6
theorem rule_80136d626bf8_15 (xs : List Item) :
    check_80136d626bf8_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80136d626bf8_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80136d626bf8_15 (List.replicate 6 .yes) = .clear := by decide
example : check_80136d626bf8_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_80136d626bf8_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文
第十六条　骆马湖湖区内禁止下列行为：
（一）新设排污口；
（二）偷排、漏排水污染物；
（三）在水体清洗装贮过油类、有毒污染物的船舶或者容器；
（四）向水体倾倒船舶垃圾或者排放船舶的残油、废油；
（五）向水体倾倒或者在湖滩地、堤防、护堤地堆放、存贮、弃置工业废渣、城镇垃圾和其他废弃物；
（六）向水体排放或者倾倒含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣；
（七）设置住家船或者水上餐饮设施；
（八）圈圩养殖，未经批准从事网箱、围网养殖，或者违反规定投饵养殖；
（九）未依法取得捕捞许可证擅自进行捕捞，使用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞，或者在水产种质资源保护区等禁捕区内进行捕捞；
（十）围湖造地；
（十一）非法开采砂石；
（十二）未经批准采伐、移植水源涵养林、护岸林，或者破坏护坡护岸植被；
（十三）非法建设建筑物、构筑物；
（十四）乘船、筏、艇进入湖区水体垂钓，或者在禁钓区内垂钓；
（十五）法律、法规规定的其他危害水环境的行为。
市人民政府应当划定骆马湖湖区禁钓区，并向社会公布。
分项禁止 · 「骆马湖湖区内禁止下列行为：」
-/
def check_2c8c98e524ed_16 := review .prohibition 15
theorem rule_2c8c98e524ed_16 (xs : List Item) :
    check_2c8c98e524ed_16 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_2c8c98e524ed_16 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_2c8c98e524ed_16 (List.replicate 15 .no) = .clear := by decide
example : check_2c8c98e524ed_16 (List.replicate 15 .unknown) = .pending := by decide
example : check_2c8c98e524ed_16 (List.replicate 14 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
