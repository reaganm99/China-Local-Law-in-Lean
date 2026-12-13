import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第五十三条（节选）　对未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市管理综合执法部门按照下列规定予以处理：（一）责令停止建设，拒不停止建设的，依法查封施工现场；（二）尚可采取改正措施消除对规划实施影响的，责令限期改正，对按期改正的处建设工程造价百分之五的罚款；对逾期不改正的，依法强制拆除，并处建设工程造价百分之五以上百分之十以下的罚款；（三）无法采取改正措施消除对规划实施影响的，责令限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_8f1c9dab5d9a_53 : Rule :=
  ⟨"对未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市管理综合执法部门按照下列规定予以处理：", .candidate, ["责令停止建设，拒不停止建设的，依法查封施工现场", "尚可采取改正措施消除对规划实施影响的，责令限期改正，对按期改正的处建设工程造价百分之五的罚款；对逾期不改正的，依法强制拆除，并处建设工程造价百分之五以上百分之十以下的罚款", "无法采取改正措施消除对规划实施影响的，责令限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款"]⟩
theorem rule_8f1c9dab5d9a_53 (e : Evidence) :
    confirmed check_8f1c9dab5d9a_53 e = true ↔ e.sameCase = true ∧ e.common check_8f1c9dab5d9a_53.head = .yes ∧
      (∃ s ∈ check_8f1c9dab5d9a_53.items, matched check_8f1c9dab5d9a_53 e s = true) ∧
      (requiresAll check_8f1c9dab5d9a_53.mode = true → ∀ s ∈ check_8f1c9dab5d9a_53.items, accounted check_8f1c9dab5d9a_53 e s = true) :=
  confirmed_iff check_8f1c9dab5d9a_53 e
set_option maxRecDepth 4096 in
example : tests check_8f1c9dab5d9a_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第七条（节选）　公民应当爱国、敬业、诚信、友善，遵纪守法、明礼尚德，并遵守下列基本文明行为规范：（一）家庭成员之间互相关爱，互相扶持，平等相待，履行家庭义务，培育良好家风；（二）尊老爱幼，关爱残疾人，友善对待外来人员；（三）邻里之间互相尊重，守望相助，和睦相处；（四）遵守社区（小区）物业管理规约；（五）遵守市民公约、居民公约、村规民约，树立文明新风；（六）文明上网，不编造、散布虚假信息，不传播低级媚俗信息，自觉维护网络秩序，净化网络环境；（七）崇尚科学，反对封建迷信，自觉抵制非法宗教活动；（八）遵守道路交通秩序，安全文明出行；（九）遵守劳动纪律和工作制度，恪守职业道德；（十）尊师重教，尊重认知规律和教育教学规律；（十一）尊重医务人员，遵守医疗机构管理制度，通过合法途径解决医疗纠纷；（十二）遵守公共秩序，注重公共礼仪，维护公共卫生，爱护公共设施；（十三）遵守旅游文明行为规范，尊重当地风俗习惯、文化传统和宗教信仰，服从景区管理，听从文明劝导；（十四）诚信经营，明码标价，不作虚假宣传，不欺骗、误导、强制交易；（十五）保护生态环境，分类投放垃圾，自觉参加植树造林、护林防火、养绿护绿，不非法猎捕、交易、运输、食用野生动物；（十六）培育餐饮新风，厉行适量点餐、节俭就餐、餐后打包，杜绝餐饮浪费；（十七）法律、法规和文明公约确定的其他文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_b46706248e9c_7 : Rule :=
  ⟨"公民应当爱国、敬业、诚信、友善，遵纪守法、明礼尚德，并遵守下列基本文明行为规范：", .duty, ["家庭成员之间互相关爱，互相扶持，平等相待，履行家庭义务，培育良好家风", "尊老爱幼，关爱残疾人，友善对待外来人员", "邻里之间互相尊重，守望相助，和睦相处", "遵守社区（小区）物业管理规约", "遵守市民公约、居民公约、村规民约，树立文明新风", "文明上网，不编造、散布虚假信息，不传播低级媚俗信息，自觉维护网络秩序，净化网络环境", "崇尚科学，反对封建迷信，自觉抵制非法宗教活动", "遵守道路交通秩序，安全文明出行", "遵守劳动纪律和工作制度，恪守职业道德", "尊师重教，尊重认知规律和教育教学规律", "尊重医务人员，遵守医疗机构管理制度，通过合法途径解决医疗纠纷", "遵守公共秩序，注重公共礼仪，维护公共卫生，爱护公共设施", "遵守旅游文明行为规范，尊重当地风俗习惯、文化传统和宗教信仰，服从景区管理，听从文明劝导", "诚信经营，明码标价，不作虚假宣传，不欺骗、误导、强制交易", "保护生态环境，分类投放垃圾，自觉参加植树造林、护林防火、养绿护绿，不非法猎捕、交易、运输、食用野生动物", "培育餐饮新风，厉行适量点餐、节俭就餐、餐后打包，杜绝餐饮浪费", "法律、法规和文明公约确定的其他文明行为规范"]⟩
theorem rule_b46706248e9c_7 (e : Evidence) :
    confirmed check_b46706248e9c_7 e = true ↔ e.sameCase = true ∧ e.common check_b46706248e9c_7.head = .yes ∧
      (∃ s ∈ check_b46706248e9c_7.items, matched check_b46706248e9c_7 e s = true) ∧
      (requiresAll check_b46706248e9c_7.mode = true → ∀ s ∈ check_b46706248e9c_7.items, accounted check_b46706248e9c_7 e s = true) :=
  confirmed_iff check_b46706248e9c_7 e
set_option maxRecDepth 4096 in
example : tests check_b46706248e9c_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第三十五条（节选）　电梯检验检测机构不得对存在以下情形的电梯实施定期检验：（一）未进行使用登记的；（二）未与维护保养单位签订维护保养合同的；（三）维护保养单位未按照电梯维护保养技术的规定，对所维护保养的电梯提供维护保养记录及定期自检记录报告的。
连续编号分项核对·列举禁令的行为命中
-/
def check_daae9d32e122_35 : Rule :=
  ⟨"电梯检验检测机构不得对存在以下情形的电梯实施定期检验：", .prohibited, ["未进行使用登记的", "未与维护保养单位签订维护保养合同的", "维护保养单位未按照电梯维护保养技术的规定，对所维护保养的电梯提供维护保养记录及定期自检记录报告的"]⟩
theorem rule_daae9d32e122_35 (e : Evidence) :
    confirmed check_daae9d32e122_35 e = true ↔ e.sameCase = true ∧ e.common check_daae9d32e122_35.head = .yes ∧
      (∃ s ∈ check_daae9d32e122_35.items, matched check_daae9d32e122_35 e s = true) ∧
      (requiresAll check_daae9d32e122_35.mode = true → ∀ s ∈ check_daae9d32e122_35.items, accounted check_daae9d32e122_35 e s = true) :=
  confirmed_iff check_daae9d32e122_35 e
set_option maxRecDepth 4096 in
example : tests check_daae9d32e122_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
