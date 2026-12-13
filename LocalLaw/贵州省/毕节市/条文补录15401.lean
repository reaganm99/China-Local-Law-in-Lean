import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第三十七条（节选）　国有土地使用权划拨或者出让后，确需变更用地性质、容积率、建筑限高等规划条件，但拟调整的规划条件不符合划拨或者出让地块控制性详细规划要求的，应当先修改控制性详细规划，符合地块控制性详细规划要求的，按照以下程序办理:（一）建设单位或者个人向县级以上人民政府管理城乡规划工作的部门提出书面申请报告，说明调整的理由并附拟调整方案，调整方案应当表明调整前后的用地总平面布局方案、主要经济技术指标、建筑空间环境、与周围用地和建筑的关系、交通影响评价等内容;（二）县级以上人民政府管理城乡规划工作的部门应当就是否需要收回国有土地使用权征求有关部门意见，并组织技术人员、相关部门、专家对修改规划条件的必要性进行专题论证;（三）县级以上人民政府管理城乡规划工作的部门应当在政府网站、本地主要媒体和项目现场进行公示，征求规划地段内利害关系人的意见;（四）县级以上人民政府管理城乡规划工作的部门依法提出修改或者不修改建议，并附有关部门意见、论证、公示等情况报县级以上人民政府批准;（五）经县级以上人民政府批准后，县级以上人民政府管理城乡规划工作的部门方可办理后续的规划审批，并及时将变更后的设计条件抄告土地管理部门。
连续编号分项核对·列举事项的分项归属
-/
def check_2022ca70e534_37 : Rule :=
  ⟨"国有土地使用权划拨或者出让后，确需变更用地性质、容积率、建筑限高等规划条件，但拟调整的规划条件不符合划拨或者出让地块控制性详细规划要求的，应当先修改控制性详细规划，符合地块控制性详细规划要求的，按照以下程序办理:", .candidate, ["建设单位或者个人向县级以上人民政府管理城乡规划工作的部门提出书面申请报告，说明调整的理由并附拟调整方案，调整方案应当表明调整前后的用地总平面布局方案、主要经济技术指标、建筑空间环境、与周围用地和建筑的关系、交通影响评价等内容", "县级以上人民政府管理城乡规划工作的部门应当就是否需要收回国有土地使用权征求有关部门意见，并组织技术人员、相关部门、专家对修改规划条件的必要性进行专题论证", "县级以上人民政府管理城乡规划工作的部门应当在政府网站、本地主要媒体和项目现场进行公示，征求规划地段内利害关系人的意见", "县级以上人民政府管理城乡规划工作的部门依法提出修改或者不修改建议，并附有关部门意见、论证、公示等情况报县级以上人民政府批准", "经县级以上人民政府批准后，县级以上人民政府管理城乡规划工作的部门方可办理后续的规划审批，并及时将变更后的设计条件抄告土地管理部门"]⟩
theorem rule_2022ca70e534_37 (e : Evidence) :
    confirmed check_2022ca70e534_37 e = true ↔ e.sameCase = true ∧ e.common check_2022ca70e534_37.head = .yes ∧
      (∃ s ∈ check_2022ca70e534_37.items, matched check_2022ca70e534_37 e s = true) ∧
      (requiresAll check_2022ca70e534_37.mode = true → ∀ s ∈ check_2022ca70e534_37.items, accounted check_2022ca70e534_37 e s = true) :=
  confirmed_iff check_2022ca70e534_37 e
set_option maxRecDepth 4096 in
example : tests check_2022ca70e534_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第十六条（节选）　城市园林绿地建设责任按照下列规定确定：（一）公园绿地、广场绿地、防护绿地和道路绿地等城市公共绿地由城市园林绿化主管部门负责；（二）机关、团体、企事业单位附属绿地由本单位负责；（三）新建住宅小区绿地由开发建设单位负责；（四）生产绿地、商业服务业和物流仓储附属绿地由土地使用权人负责；（五）责任不明确的绿地由城市园林绿化主管部门负责；（六）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_5ffff0f50957_16 : Rule :=
  ⟨"城市园林绿地建设责任按照下列规定确定：", .candidate, ["公园绿地、广场绿地、防护绿地和道路绿地等城市公共绿地由城市园林绿化主管部门负责", "机关、团体、企事业单位附属绿地由本单位负责", "新建住宅小区绿地由开发建设单位负责", "生产绿地、商业服务业和物流仓储附属绿地由土地使用权人负责", "责任不明确的绿地由城市园林绿化主管部门负责", "法律、法规规定的其他情形"]⟩
theorem rule_5ffff0f50957_16 (e : Evidence) :
    confirmed check_5ffff0f50957_16 e = true ↔ e.sameCase = true ∧ e.common check_5ffff0f50957_16.head = .yes ∧
      (∃ s ∈ check_5ffff0f50957_16.items, matched check_5ffff0f50957_16 e s = true) ∧
      (requiresAll check_5ffff0f50957_16.mode = true → ∀ s ∈ check_5ffff0f50957_16.items, accounted check_5ffff0f50957_16 e s = true) :=
  confirmed_iff check_5ffff0f50957_16 e
set_option maxRecDepth 4096 in
example : tests check_5ffff0f50957_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第十条（节选）　公民自觉践行下列公共行为规范：（一）在公共场所着装整洁，举止得体，语言文明，不高声喧哗；（二）乘坐公共交通工具先下后上，维护驾驶人安全驾驶，主动为老、幼、病、残、孕和怀抱婴儿的乘客让座，不妨碍他人乘坐；（三）文明用餐，适量点餐，践行光盘行动；（四）农贸市场、便民网点和流动摊位商户保持摊位摆放有序、周边清洁；（五）在指定的地点分类投放生活垃圾；（六）遵循文明旅游规范，景区景点内遵守秩序、尊重宗教信仰、文化传统、风俗习惯；（七）其他公共行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_4000e221409e_10 : Rule :=
  ⟨"公民自觉践行下列公共行为规范：", .candidate, ["在公共场所着装整洁，举止得体，语言文明，不高声喧哗", "乘坐公共交通工具先下后上，维护驾驶人安全驾驶，主动为老、幼、病、残、孕和怀抱婴儿的乘客让座，不妨碍他人乘坐", "文明用餐，适量点餐，践行光盘行动", "农贸市场、便民网点和流动摊位商户保持摊位摆放有序、周边清洁", "在指定的地点分类投放生活垃圾", "遵循文明旅游规范，景区景点内遵守秩序、尊重宗教信仰、文化传统、风俗习惯", "其他公共行为规范"]⟩
theorem rule_4000e221409e_10 (e : Evidence) :
    confirmed check_4000e221409e_10 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_10.head = .yes ∧
      (∃ s ∈ check_4000e221409e_10.items, matched check_4000e221409e_10 e s = true) ∧
      (requiresAll check_4000e221409e_10.mode = true → ∀ s ∈ check_4000e221409e_10.items, accounted check_4000e221409e_10 e s = true) :=
  confirmed_iff check_4000e221409e_10 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十一条（节选）　重点治理下列不文明交通行为：（一）机动车随意变道、加塞，不礼让行人，行经积水路段未低速通行，向车外抛掷物品，违规停放；（二）非机动车闯红灯、逆向行驶、越线停车，不在规定地点停放；（三）行人闯红灯、乱穿马路、翻越交通护栏；（四）不主动让行消防车、救护车、工程救险车、警车和其他有紧急情况的车辆；（五）其他不文明交通行为。
连续编号分项核对·列举事项的分项归属
-/
def check_4000e221409e_21 : Rule :=
  ⟨"重点治理下列不文明交通行为：", .candidate, ["机动车随意变道、加塞，不礼让行人，行经积水路段未低速通行，向车外抛掷物品，违规停放", "非机动车闯红灯、逆向行驶、越线停车，不在规定地点停放", "行人闯红灯、乱穿马路、翻越交通护栏", "不主动让行消防车、救护车、工程救险车、警车和其他有紧急情况的车辆", "其他不文明交通行为"]⟩
theorem rule_4000e221409e_21 (e : Evidence) :
    confirmed check_4000e221409e_21 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_21.head = .yes ∧
      (∃ s ∈ check_4000e221409e_21.items, matched check_4000e221409e_21 e s = true) ∧
      (requiresAll check_4000e221409e_21.mode = true → ∀ s ∈ check_4000e221409e_21.items, accounted check_4000e221409e_21 e s = true) :=
  confirmed_iff check_4000e221409e_21 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第二十二条（节选）　重点治理下列不文明养犬行为：（一）携工作犬、导盲犬之外的犬只乘坐公共交通工具，进入国家机关、学校、幼儿园、医院等设有犬类禁入标识的公共场所；（二）携犬出户时不束犬链，不由成年人牵领，不主动避让行人；（三）不及时清除或乱扔犬只排泄物；（四）驱使或者放任犬只伤害、恐吓他人；（五）乱扔犬只尸体；（六）其他不文明养犬行为。
连续编号分项核对·列举事项的分项归属
-/
def check_4000e221409e_22 : Rule :=
  ⟨"重点治理下列不文明养犬行为：", .candidate, ["携工作犬、导盲犬之外的犬只乘坐公共交通工具，进入国家机关、学校、幼儿园、医院等设有犬类禁入标识的公共场所", "携犬出户时不束犬链，不由成年人牵领，不主动避让行人", "不及时清除或乱扔犬只排泄物", "驱使或者放任犬只伤害、恐吓他人", "乱扔犬只尸体", "其他不文明养犬行为"]⟩
theorem rule_4000e221409e_22 (e : Evidence) :
    confirmed check_4000e221409e_22 e = true ↔ e.sameCase = true ∧ e.common check_4000e221409e_22.head = .yes ∧
      (∃ s ∈ check_4000e221409e_22.items, matched check_4000e221409e_22 e s = true) ∧
      (requiresAll check_4000e221409e_22.mode = true → ∀ s ∈ check_4000e221409e_22.items, accounted check_4000e221409e_22 e s = true) :=
  confirmed_iff check_4000e221409e_22 e
set_option maxRecDepth 4096 in
example : tests check_4000e221409e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第二十二条（节选）　景区经营管理者配合有关行业主管部门，做好下列工作：（一）保护景区生态系统的完整性和生物的多样性；（二）对民族特色建筑、动植物、石峰、石柱、石笋等景区资源进行调查、鉴定和登记，建立档案，设立标识，设置保护说明，落实保护措施；（三）防治地质灾害，开展石漠化治理，整治滑坡山体；（四）完善污水处理、垃圾清运等设施的建设及运行维护；（五）其他与景区保护相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_cf28c853c3ef_22 : Rule :=
  ⟨"景区经营管理者配合有关行业主管部门，做好下列工作：", .candidate, ["保护景区生态系统的完整性和生物的多样性", "对民族特色建筑、动植物、石峰、石柱、石笋等景区资源进行调查、鉴定和登记，建立档案，设立标识，设置保护说明，落实保护措施", "防治地质灾害，开展石漠化治理，整治滑坡山体", "完善污水处理、垃圾清运等设施的建设及运行维护", "其他与景区保护相关工作"]⟩
theorem rule_cf28c853c3ef_22 (e : Evidence) :
    confirmed check_cf28c853c3ef_22 e = true ↔ e.sameCase = true ∧ e.common check_cf28c853c3ef_22.head = .yes ∧
      (∃ s ∈ check_cf28c853c3ef_22.items, matched check_cf28c853c3ef_22 e s = true) ∧
      (requiresAll check_cf28c853c3ef_22.mode = true → ∀ s ∈ check_cf28c853c3ef_22.items, accounted check_cf28c853c3ef_22 e s = true) :=
  confirmed_iff check_cf28c853c3ef_22 e
set_option maxRecDepth 4096 in
example : tests check_cf28c853c3ef_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
