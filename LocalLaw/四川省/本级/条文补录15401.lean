import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十八条（节选）　发包方违反本实施办法，有下列行为之一的，应当承担停止侵害、排除妨碍、消除危险、返还财产、恢复原状、赔偿损失等民事责任：（一）剥夺、侵害妇女、退役军人、进城落户农户等主体应当享有的农村土地承包经营权；（二）未按规定发包、调整、收回承包地；（三）截留、拖欠、侵占承包土地征收、征用和占用补偿；（四）扣留承包合同，擅自变更或者解除农村土地承包合同、经营权流转合同；（五）擅自扣留、变更或者涂改土地承包经营权证或者林权证等证书；（六）其他侵害农村土地承包经营权的行为。
连续编号分项核对·择一事由的触发
-/
def check_80fe59cdfa5f_48 : Rule :=
  ⟨"发包方违反本实施办法，有下列行为之一的，应当承担停止侵害、排除妨碍、消除危险、返还财产、恢复原状、赔偿损失等民事责任：", .reason, ["剥夺、侵害妇女、退役军人、进城落户农户等主体应当享有的农村土地承包经营权", "未按规定发包、调整、收回承包地", "截留、拖欠、侵占承包土地征收、征用和占用补偿", "扣留承包合同，擅自变更或者解除农村土地承包合同、经营权流转合同", "擅自扣留、变更或者涂改土地承包经营权证或者林权证等证书", "其他侵害农村土地承包经营权的行为"]⟩
theorem rule_80fe59cdfa5f_48 (e : Evidence) :
    confirmed check_80fe59cdfa5f_48 e = true ↔ e.sameCase = true ∧ e.common check_80fe59cdfa5f_48.head = .yes ∧
      (∃ s ∈ check_80fe59cdfa5f_48.items, matched check_80fe59cdfa5f_48 e s = true) ∧
      (requiresAll check_80fe59cdfa5f_48.mode = true → ∀ s ∈ check_80fe59cdfa5f_48.items, accounted check_80fe59cdfa5f_48 e s = true) :=
  confirmed_iff check_80fe59cdfa5f_48 e
set_option maxRecDepth 4096 in
example : tests check_80fe59cdfa5f_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十七条（节选）　本实施办法所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）地方金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c8f68368cb0a_27 : Rule :=
  ⟨"本实施办法所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "地方金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_c8f68368cb0a_27 (e : Evidence) :
    confirmed check_c8f68368cb0a_27 e = true ↔ e.sameCase = true ∧ e.common check_c8f68368cb0a_27.head = .yes ∧
      (∃ s ∈ check_c8f68368cb0a_27.items, matched check_c8f68368cb0a_27 e s = true) ∧
      (requiresAll check_c8f68368cb0a_27.mode = true → ∀ s ∈ check_c8f68368cb0a_27.items, accounted check_c8f68368cb0a_27 e s = true) :=
  confirmed_iff check_c8f68368cb0a_27 e
set_option maxRecDepth 4096 in
example : tests check_c8f68368cb0a_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十六条（节选）　省、市（州）人民政府自然资源主管部门根据授权对下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地节约集约利用情况；（三）国土空间规划编制和实施情况；（四）有关土地管理重大决策落实情况；（五）土地管理法律法规执行情况；（六）其他土地利用和土地管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_151546df6503_66 : Rule :=
  ⟨"省、市（州）人民政府自然资源主管部门根据授权对下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地节约集约利用情况", "国土空间规划编制和实施情况", "有关土地管理重大决策落实情况", "土地管理法律法规执行情况", "其他土地利用和土地管理情况"]⟩
theorem rule_151546df6503_66 (e : Evidence) :
    confirmed check_151546df6503_66 e = true ↔ e.sameCase = true ∧ e.common check_151546df6503_66.head = .yes ∧
      (∃ s ∈ check_151546df6503_66.items, matched check_151546df6503_66 e s = true) ∧
      (requiresAll check_151546df6503_66.mode = true → ∀ s ∈ check_151546df6503_66.items, accounted check_151546df6503_66 e s = true) :=
  confirmed_iff check_151546df6503_66 e
set_option maxRecDepth 4096 in
example : tests check_151546df6503_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十三条（节选）　教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘：（一）故意不完成教育教学任务给教育教学工作造成损失的；（二）体罚和变相体罚学生，经教育不改的；（三）品行不良，侮辱学生，影响恶劣的；（四）向学生或者家长索取财物，经教育不改的；（五）其他严重不称职的。
连续编号分项核对·择一事由的触发
-/
def check_76e25cb8a3bc_43 : Rule :=
  ⟨"教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘：", .reason, ["故意不完成教育教学任务给教育教学工作造成损失的", "体罚和变相体罚学生，经教育不改的", "品行不良，侮辱学生，影响恶劣的", "向学生或者家长索取财物，经教育不改的", "其他严重不称职的"]⟩
theorem rule_76e25cb8a3bc_43 (e : Evidence) :
    confirmed check_76e25cb8a3bc_43 e = true ↔ e.sameCase = true ∧ e.common check_76e25cb8a3bc_43.head = .yes ∧
      (∃ s ∈ check_76e25cb8a3bc_43.items, matched check_76e25cb8a3bc_43 e s = true) ∧
      (requiresAll check_76e25cb8a3bc_43.mode = true → ∀ s ∈ check_76e25cb8a3bc_43.items, accounted check_76e25cb8a3bc_43 e s = true) :=
  confirmed_iff check_76e25cb8a3bc_43 e
set_option maxRecDepth 4096 in
example : tests check_76e25cb8a3bc_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第七条（节选）　下列情形属于重大文物安全事故：（一）全国重点文物保护单位和省级文物保护单位发生文物被盗、火灾，或者因人为破坏致使文物损坏的；（二）文物收藏单位发生珍贵文物或者多件一般文物被盗、损毁、流失的；（三）考古工地发生文物被盗、损毁、流失的；（四）建设工程施工单位在施工中发现文物后，不及时报告当地文物行政主管部门，致使文物遭到严重破坏，或者文物被哄抢、私分、藏匿，造成文物损失的；（五）擅自进行考古勘探、发掘，或者虽经批准却不按规定进行考古勘探、发掘，对古遗址、古墓葬造成破坏或者文物流失的。
连续编号分项核对·列举事项的分项归属
-/
def check_3c5f79f45f1b_7 : Rule :=
  ⟨"下列情形属于重大文物安全事故：", .candidate, ["全国重点文物保护单位和省级文物保护单位发生文物被盗、火灾，或者因人为破坏致使文物损坏的", "文物收藏单位发生珍贵文物或者多件一般文物被盗、损毁、流失的", "考古工地发生文物被盗、损毁、流失的", "建设工程施工单位在施工中发现文物后，不及时报告当地文物行政主管部门，致使文物遭到严重破坏，或者文物被哄抢、私分、藏匿，造成文物损失的", "擅自进行考古勘探、发掘，或者虽经批准却不按规定进行考古勘探、发掘，对古遗址、古墓葬造成破坏或者文物流失的"]⟩
theorem rule_3c5f79f45f1b_7 (e : Evidence) :
    confirmed check_3c5f79f45f1b_7 e = true ↔ e.sameCase = true ∧ e.common check_3c5f79f45f1b_7.head = .yes ∧
      (∃ s ∈ check_3c5f79f45f1b_7.items, matched check_3c5f79f45f1b_7 e s = true) ∧
      (requiresAll check_3c5f79f45f1b_7.mode = true → ∀ s ∈ check_3c5f79f45f1b_7.items, accounted check_3c5f79f45f1b_7 e s = true) :=
  confirmed_iff check_3c5f79f45f1b_7 e
set_option maxRecDepth 4096 in
example : tests check_3c5f79f45f1b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第八条（节选）　村民委员会的主要职责：（一）负责处理全村日常事务，召集主持村民会议、村民代表会议并报告工作；（二）执行和组织村民落实村民会议或者村民代表会议的决议、决定，向乡、民族乡、镇人民政府反映村民的意见和建议，接受村民的监督；（三）拟定并执行本村经济、社会发展规划、年度计划和村民自治章程、村规民约等管理制度；（四）支持、组织村民依法发展各种形式的合作经济和其他经济，尊重、支持集体经济组织经济活动自主权，并保障其各项合法财产和合法权益；（五）依法管理财务并每年定期向村民会议或者村民代表会议报告财务收支情况；（六）依法管理属于村集体所有的土地、草场、森林及其它财产，合理利用自然资源，保护和改善生态环境；（七）教育村民遵守宪法、法律、法规以及村民自治章程、村规民约，热爱集体，尊老爱幼，自觉履行服兵役、义务教育、计划生育等应尽的义务；（八）组织推广先进技术，普及科学文化知识，反对封建迷信和邪教活动，开展多种形式的社会主义精神文明建设活动；（九）促进邻里之间、村村之间和民族之间的团结友爱与互助共济，调解民间纠纷，协助维护社会治安，妥善处理与驻村其他单位的关系；（十）因地制宜办理本村的公共事务和公益事业，支持服务性、公益性、互助性社会组织开展活动，推动农村社区建设；（十一）法律规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_e485c6895669_8 : Rule :=
  ⟨"村民委员会的主要职责：", .role, ["负责处理全村日常事务，召集主持村民会议、村民代表会议并报告工作", "执行和组织村民落实村民会议或者村民代表会议的决议、决定，向乡、民族乡、镇人民政府反映村民的意见和建议，接受村民的监督", "拟定并执行本村经济、社会发展规划、年度计划和村民自治章程、村规民约等管理制度", "支持、组织村民依法发展各种形式的合作经济和其他经济，尊重、支持集体经济组织经济活动自主权，并保障其各项合法财产和合法权益", "依法管理财务并每年定期向村民会议或者村民代表会议报告财务收支情况", "依法管理属于村集体所有的土地、草场、森林及其它财产，合理利用自然资源，保护和改善生态环境", "教育村民遵守宪法、法律、法规以及村民自治章程、村规民约，热爱集体，尊老爱幼，自觉履行服兵役、义务教育、计划生育等应尽的义务", "组织推广先进技术，普及科学文化知识，反对封建迷信和邪教活动，开展多种形式的社会主义精神文明建设活动", "促进邻里之间、村村之间和民族之间的团结友爱与互助共济，调解民间纠纷，协助维护社会治安，妥善处理与驻村其他单位的关系", "因地制宜办理本村的公共事务和公益事业，支持服务性、公益性、互助性社会组织开展活动，推动农村社区建设", "法律规定的其他职责"]⟩
theorem rule_e485c6895669_8 (e : Evidence) :
    confirmed check_e485c6895669_8 e = true ↔ e.sameCase = true ∧ e.common check_e485c6895669_8.head = .yes ∧
      (∃ s ∈ check_e485c6895669_8.items, matched check_e485c6895669_8 e s = true) ∧
      (requiresAll check_e485c6895669_8.mode = true → ∀ s ∈ check_e485c6895669_8.items, accounted check_e485c6895669_8 e s = true) :=
  confirmed_iff check_e485c6895669_8 e
set_option maxRecDepth 4096 in
example : tests check_e485c6895669_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第十四条（节选）　涉及村民利益的下列事项，经村民会议讨论决定方可办理：（一）本村享受误工补贴的人员及补贴标准；（二）村集体收益的使用与分配；（三）村公益事业的兴办、筹资筹劳方案及其建设承包方案；（四）土地承包经营方案；（五）村集体经济项目的立项、承包方案；（六）宅基地的使用方案；（七）征地补偿费的使用、分配方案；（八）以借贷、租赁或者其他方式处分村集体财产；（九）村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e485c6895669_14 : Rule :=
  ⟨"涉及村民利益的下列事项，经村民会议讨论决定方可办理：", .candidate, ["本村享受误工补贴的人员及补贴标准", "村集体收益的使用与分配", "村公益事业的兴办、筹资筹劳方案及其建设承包方案", "土地承包经营方案", "村集体经济项目的立项、承包方案", "宅基地的使用方案", "征地补偿费的使用、分配方案", "以借贷、租赁或者其他方式处分村集体财产", "村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项"]⟩
theorem rule_e485c6895669_14 (e : Evidence) :
    confirmed check_e485c6895669_14 e = true ↔ e.sameCase = true ∧ e.common check_e485c6895669_14.head = .yes ∧
      (∃ s ∈ check_e485c6895669_14.items, matched check_e485c6895669_14 e s = true) ∧
      (requiresAll check_e485c6895669_14.mode = true → ∀ s ∈ check_e485c6895669_14.items, accounted check_e485c6895669_14 e s = true) :=
  confirmed_iff check_e485c6895669_14 e
set_option maxRecDepth 4096 in
example : tests check_e485c6895669_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十二条（节选）　涉及村民小组利益的下列事项，经村民小组会议讨论决定方可办理：（一）村民小组集体所有土地的承包、调整方案；（二）村民小组集体收益的管理、分配和使用；（三）村民小组集体所有土地征地补偿费的使用、分配方案；（四）属于村民小组的企业和其他财产的经营管理；（五）其他涉及本组村民利益的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e485c6895669_22 : Rule :=
  ⟨"涉及村民小组利益的下列事项，经村民小组会议讨论决定方可办理：", .candidate, ["村民小组集体所有土地的承包、调整方案", "村民小组集体收益的管理、分配和使用", "村民小组集体所有土地征地补偿费的使用、分配方案", "属于村民小组的企业和其他财产的经营管理", "其他涉及本组村民利益的事项"]⟩
theorem rule_e485c6895669_22 (e : Evidence) :
    confirmed check_e485c6895669_22 e = true ↔ e.sameCase = true ∧ e.common check_e485c6895669_22.head = .yes ∧
      (∃ s ∈ check_e485c6895669_22.items, matched check_e485c6895669_22 e s = true) ∧
      (requiresAll check_e485c6895669_22.mode = true → ∀ s ∈ check_e485c6895669_22.items, accounted check_e485c6895669_22 e s = true) :=
  confirmed_iff check_e485c6895669_22 e
set_option maxRecDepth 4096 in
example : tests check_e485c6895669_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十七条（节选）　下列行为由乡、民族乡、镇的人民政府予以批评教育、责令改正或者组织纠正：（一）村民委员会及其成员、村民小组组长违反相关规定召开会议的，或者有其他不履行或者违法履行法定职责的；（二）村民委员会及其成员、村民小组组长擅自做出、变更或者不执行村民会议、村民代表会议、村民小组会议决定的；（三）村民会议、村民代表会议、村民小组会议的决定或者村民自治章程、村规民约违反宪法、法律、法规和国家政策，或者侵害村民人身权利、民主权利和合法财产权利的；（四）拒不移交印章、办公场所、办公设施设备、固定资产和流动资金、财务账目、村务档案、债权债务以及其他事务的；（五）其他依法由乡、民族乡、镇的人民政府处理的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_e485c6895669_37 : Rule :=
  ⟨"下列行为由乡、民族乡、镇的人民政府予以批评教育、责令改正或者组织纠正：", .candidate, ["村民委员会及其成员、村民小组组长违反相关规定召开会议的，或者有其他不履行或者违法履行法定职责的", "村民委员会及其成员、村民小组组长擅自做出、变更或者不执行村民会议、村民代表会议、村民小组会议决定的", "村民会议、村民代表会议、村民小组会议的决定或者村民自治章程、村规民约违反宪法、法律、法规和国家政策，或者侵害村民人身权利、民主权利和合法财产权利的", "拒不移交印章、办公场所、办公设施设备、固定资产和流动资金、财务账目、村务档案、债权债务以及其他事务的", "其他依法由乡、民族乡、镇的人民政府处理的行为"]⟩
theorem rule_e485c6895669_37 (e : Evidence) :
    confirmed check_e485c6895669_37 e = true ↔ e.sameCase = true ∧ e.common check_e485c6895669_37.head = .yes ∧
      (∃ s ∈ check_e485c6895669_37.items, matched check_e485c6895669_37 e s = true) ∧
      (requiresAll check_e485c6895669_37.mode = true → ∀ s ∈ check_e485c6895669_37.items, accounted check_e485c6895669_37 e s = true) :=
  confirmed_iff check_e485c6895669_37 e
set_option maxRecDepth 4096 in
example : tests check_e485c6895669_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十三条（节选）　县级以上地方人民政府卫生行政部门负责本行政区域的母婴保健监督管理工作，行使下列监督管理职权：（一）对本实施办法的执行情况进行监督检查；（二）依据本实施办法的规定，制定相关的制度和管理办法；（三）对提供母婴保健技术服务的医疗保健机构和人员实行许可，并核发相应的许可证书；（四）对违反本实施办法的行为，依法给予行政处罚；（五）负责母婴保健工作监督管理的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_9d360930a176_33 : Rule :=
  ⟨"县级以上地方人民政府卫生行政部门负责本行政区域的母婴保健监督管理工作，行使下列监督管理职权：", .candidate, ["对本实施办法的执行情况进行监督检查", "依据本实施办法的规定，制定相关的制度和管理办法", "对提供母婴保健技术服务的医疗保健机构和人员实行许可，并核发相应的许可证书", "对违反本实施办法的行为，依法给予行政处罚", "负责母婴保健工作监督管理的其他事项"]⟩
theorem rule_9d360930a176_33 (e : Evidence) :
    confirmed check_9d360930a176_33 e = true ↔ e.sameCase = true ∧ e.common check_9d360930a176_33.head = .yes ∧
      (∃ s ∈ check_9d360930a176_33.items, matched check_9d360930a176_33 e s = true) ∧
      (requiresAll check_9d360930a176_33.mode = true → ∀ s ∈ check_9d360930a176_33.items, accounted check_9d360930a176_33 e s = true) :=
  confirmed_iff check_9d360930a176_33 e
set_option maxRecDepth 4096 in
example : tests check_9d360930a176_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十三条（节选）　以下渔业资源的增殖和保护措施由省渔业行政主管部门规定并向社会公布：（一）禁止使用或者限制使用的捕捞渔具和捕捞方法；（二）网具的最小网目尺寸等渔业资源保护措施；（三）天然水域中全省有重要经济价值的水生动物、水生植物名录及其采捕标准。
连续编号分项核对·列举事项的分项归属
-/
def check_9fa4ccb2e777_23 : Rule :=
  ⟨"以下渔业资源的增殖和保护措施由省渔业行政主管部门规定并向社会公布：", .candidate, ["禁止使用或者限制使用的捕捞渔具和捕捞方法", "网具的最小网目尺寸等渔业资源保护措施", "天然水域中全省有重要经济价值的水生动物、水生植物名录及其采捕标准"]⟩
theorem rule_9fa4ccb2e777_23 (e : Evidence) :
    confirmed check_9fa4ccb2e777_23 e = true ↔ e.sameCase = true ∧ e.common check_9fa4ccb2e777_23.head = .yes ∧
      (∃ s ∈ check_9fa4ccb2e777_23.items, matched check_9fa4ccb2e777_23 e s = true) ∧
      (requiresAll check_9fa4ccb2e777_23.mode = true → ∀ s ∈ check_9fa4ccb2e777_23.items, accounted check_9fa4ccb2e777_23 e s = true) :=
  confirmed_iff check_9fa4ccb2e777_23 e
set_option maxRecDepth 4096 in
example : tests check_9fa4ccb2e777_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十一条（节选）　矿山企业工会依法维护职工在安全生产中的合法权益，并依照下列规定对本企业的安全生产工作进行监督：（一）发现矿山企业违反矿山安全法律、法规时，有权要求企业行政方面认真处理；（二）矿山企业研究安全生产时，有权派员参加；（三）发现矿山企业违章指挥、强令工人冒险作业、出现明显重大事故隐患或职业危害时，有权要求企业行政方面及时处理；（四）发现矿山企业出现危及职工生命安全的紧急情况时，有权要求企业行政方面立即组织职工撤离危险现场；（五）参与企业伤亡事故的调查和处理；（六）督促企业行政方面依法加强职工安全教育、培训工作。
连续编号分项核对·列举事项的分项归属
-/
def check_c96271d04ce1_11 : Rule :=
  ⟨"矿山企业工会依法维护职工在安全生产中的合法权益，并依照下列规定对本企业的安全生产工作进行监督：", .candidate, ["发现矿山企业违反矿山安全法律、法规时，有权要求企业行政方面认真处理", "矿山企业研究安全生产时，有权派员参加", "发现矿山企业违章指挥、强令工人冒险作业、出现明显重大事故隐患或职业危害时，有权要求企业行政方面及时处理", "发现矿山企业出现危及职工生命安全的紧急情况时，有权要求企业行政方面立即组织职工撤离危险现场", "参与企业伤亡事故的调查和处理", "督促企业行政方面依法加强职工安全教育、培训工作"]⟩
theorem rule_c96271d04ce1_11 (e : Evidence) :
    confirmed check_c96271d04ce1_11 e = true ↔ e.sameCase = true ∧ e.common check_c96271d04ce1_11.head = .yes ∧
      (∃ s ∈ check_c96271d04ce1_11.items, matched check_c96271d04ce1_11 e s = true) ∧
      (requiresAll check_c96271d04ce1_11.mode = true → ∀ s ∈ check_c96271d04ce1_11.items, accounted check_c96271d04ce1_11 e s = true) :=
  confirmed_iff check_c96271d04ce1_11 e
set_option maxRecDepth 4096 in
example : tests check_c96271d04ce1_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第二十一条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依照《集会游行示威法》、《实施条例》和本办法规定申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的；（四）违反本办法第十九条规定的。
连续编号分项核对·择一事由的触发
-/
def check_0e2e798f30d7_21 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依照《集会游行示威法》、《实施条例》和本办法规定申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的", "违反本办法第十九条规定的"]⟩
theorem rule_0e2e798f30d7_21 (e : Evidence) :
    confirmed check_0e2e798f30d7_21 e = true ↔ e.sameCase = true ∧ e.common check_0e2e798f30d7_21.head = .yes ∧
      (∃ s ∈ check_0e2e798f30d7_21.items, matched check_0e2e798f30d7_21 e s = true) ∧
      (requiresAll check_0e2e798f30d7_21.mode = true → ∀ s ∈ check_0e2e798f30d7_21.items, accounted check_0e2e798f30d7_21 e s = true) :=
  confirmed_iff check_0e2e798f30d7_21 e
set_option maxRecDepth 4096 in
example : tests check_0e2e798f30d7_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三十二条（节选）　当事人对下列专利纠纷，可以请求管理专利工作的部门调解，也可以根据仲裁协议申请仲裁或者依法直接向人民法院提起诉讼:（一）侵犯专利权的赔偿数额纠纷;（二）在发明专利申请公布后、专利权授予前使用该发明而未支付适当费用的纠纷;（三）专利申请权和专利权归属纠纷;（四）职务发明的发明人、设计人的奖励和报酬纠纷;（五）专利发明人、设计人的资格纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_f1f6318e690d_32 : Rule :=
  ⟨"当事人对下列专利纠纷，可以请求管理专利工作的部门调解，也可以根据仲裁协议申请仲裁或者依法直接向人民法院提起诉讼:", .candidate, ["侵犯专利权的赔偿数额纠纷", "在发明专利申请公布后、专利权授予前使用该发明而未支付适当费用的纠纷", "专利申请权和专利权归属纠纷", "职务发明的发明人、设计人的奖励和报酬纠纷", "专利发明人、设计人的资格纠纷"]⟩
theorem rule_f1f6318e690d_32 (e : Evidence) :
    confirmed check_f1f6318e690d_32 e = true ↔ e.sameCase = true ∧ e.common check_f1f6318e690d_32.head = .yes ∧
      (∃ s ∈ check_f1f6318e690d_32.items, matched check_f1f6318e690d_32 e s = true) ∧
      (requiresAll check_f1f6318e690d_32.mode = true → ∀ s ∈ check_f1f6318e690d_32.items, accounted check_f1f6318e690d_32 e s = true) :=
  confirmed_iff check_f1f6318e690d_32 e
set_option maxRecDepth 4096 in
example : tests check_f1f6318e690d_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第四十三条（节选）　管理专利工作的部门对下列专利违法行为进行查处:（一）制造或者销售标有专利标记的非专利产品的;（二）在未被授予专利权的产品、产品包装或者宣传材料上标注专利标识，专利权被宣告无效后或者终止后，继续在制造或者销售的产品、产品包装或者宣传材料上标注专利标记的;（三）在广告等宣传材料或者合同中将非专利技术称为专利技术，非专利产品称为专利产品的;（四）伪造或者变造专利证书或者其它专利文件、专利申请文件的;（五）已经接受管理专利工作的部门作出的处理决定或者人民法院判决的专利侵权案件，侵权行为人又侵犯该项专利权的;（六）未经许可，在其制造、销售的产品或者该产品的包装上标注他人专利号的;（七）未经许可，在广告等宣传材料或者合同、投标书等资料中使用他人专利号的;（八）专利权人或者被许可人制造的专利产品投放市场后，他人制造并销售仿冒产品的;（九）其他使公众混淆，将未被授予专利权的技术或者设计误认为是专利技术或者专利设计，或者将所涉及的技术或者设计误认为是他人的专利技术或者专利设计的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_f1f6318e690d_43 : Rule :=
  ⟨"管理专利工作的部门对下列专利违法行为进行查处:", .candidate, ["制造或者销售标有专利标记的非专利产品的", "在未被授予专利权的产品、产品包装或者宣传材料上标注专利标识，专利权被宣告无效后或者终止后，继续在制造或者销售的产品、产品包装或者宣传材料上标注专利标记的", "在广告等宣传材料或者合同中将非专利技术称为专利技术，非专利产品称为专利产品的", "伪造或者变造专利证书或者其它专利文件、专利申请文件的", "已经接受管理专利工作的部门作出的处理决定或者人民法院判决的专利侵权案件，侵权行为人又侵犯该项专利权的", "未经许可，在其制造、销售的产品或者该产品的包装上标注他人专利号的", "未经许可，在广告等宣传材料或者合同、投标书等资料中使用他人专利号的", "专利权人或者被许可人制造的专利产品投放市场后，他人制造并销售仿冒产品的", "其他使公众混淆，将未被授予专利权的技术或者设计误认为是专利技术或者专利设计，或者将所涉及的技术或者设计误认为是他人的专利技术或者专利设计的行为"]⟩
theorem rule_f1f6318e690d_43 (e : Evidence) :
    confirmed check_f1f6318e690d_43 e = true ↔ e.sameCase = true ∧ e.common check_f1f6318e690d_43.head = .yes ∧
      (∃ s ∈ check_f1f6318e690d_43.items, matched check_f1f6318e690d_43 e s = true) ∧
      (requiresAll check_f1f6318e690d_43.mode = true → ∀ s ∈ check_f1f6318e690d_43.items, accounted check_f1f6318e690d_43 e s = true) :=
  confirmed_iff check_f1f6318e690d_43 e
set_option maxRecDepth 4096 in
example : tests check_f1f6318e690d_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第四十三条（节选）　县级以上地方人民政府应当加强中医药工作的组织领导和统筹协调，建立和完善中医药工作协调机制，主要解决以下重大事项：（一）研究制定中医药发展规划；（二）提出促进中医药发展政策措施，审议促进中医药发展重大决策；（三）协调解决中医药发展重大问题，指导、督促、检查中医药发展工作；（四）其他与发展中医药有关的重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_269e820c5cf3_43 : Rule :=
  ⟨"县级以上地方人民政府应当加强中医药工作的组织领导和统筹协调，建立和完善中医药工作协调机制，主要解决以下重大事项：", .candidate, ["研究制定中医药发展规划", "提出促进中医药发展政策措施，审议促进中医药发展重大决策", "协调解决中医药发展重大问题，指导、督促、检查中医药发展工作", "其他与发展中医药有关的重大事项"]⟩
theorem rule_269e820c5cf3_43 (e : Evidence) :
    confirmed check_269e820c5cf3_43 e = true ↔ e.sameCase = true ∧ e.common check_269e820c5cf3_43.head = .yes ∧
      (∃ s ∈ check_269e820c5cf3_43.items, matched check_269e820c5cf3_43 e s = true) ∧
      (requiresAll check_269e820c5cf3_43.mode = true → ∀ s ∈ check_269e820c5cf3_43.items, accounted check_269e820c5cf3_43 e s = true) :=
  confirmed_iff check_269e820c5cf3_43 e
set_option maxRecDepth 4096 in
example : tests check_269e820c5cf3_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入省人民代表大会会议议程的各项议案、报告的修改意见；（二）涉及解决代表本人及其亲属个人问题的；（三）代表本人的或者代转人民群众的申诉、控告和检举类来信；（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_fd90b509d8b8_10 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入省人民代表大会会议议程的各项议案、报告的修改意见", "涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_fd90b509d8b8_10 (e : Evidence) :
    confirmed check_fd90b509d8b8_10 e = true ↔ e.sameCase = true ∧ e.common check_fd90b509d8b8_10.head = .yes ∧
      (∃ s ∈ check_fd90b509d8b8_10.items, matched check_fd90b509d8b8_10 e s = true) ∧
      (requiresAll check_fd90b509d8b8_10.mode = true → ∀ s ∈ check_fd90b509d8b8_10.items, accounted check_fd90b509d8b8_10 e s = true) :=
  confirmed_iff check_fd90b509d8b8_10 e
set_option maxRecDepth 4096 in
example : tests check_fd90b509d8b8_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第三条（节选）　四川省行政区域内的下列事项，应当作为重大事项提请省人民代表大会常务委员会讨论、决定：（一）保证宪法、法律、法规、全国人民代表大会及其常务委员会决议和省人民代表大会决议的遵守和执行的重大措施；（二）保护公民、法人和其他组织合法权益的重大措施；（三）省国民经济和社会发展总体规划、年度计划调整方案；（四）省级预算的调整方案、省级决算草案；（五）省主体功能区规划、省区域发展总体规划、全省新型城镇化规划实施等有关全省国土空间开发和城镇建设的重大措施；（六）经济建设、政治建设、文化建设、社会建设、生态文明建设等方面的重大改革举措；（七）涉及就业促进、扶贫解困、教育助学、社会保障、医疗卫生、百姓安居、生态环境等重大民生工程；（八）重大基础设施建设、对环境和资源保护有重大影响的建设、由财政资金投入为主的大型建设等重大建设项目；（九）撤销市、州人民代表大会及其常务委员会不适当的决议；（十）撤销省人民政府不适当的决定和命令；（十一）授予或者撤销地方的荣誉称号；（十二）加强民主法治建设的重大决策部署；（十三）法律法规规定或者省人民代表大会授权的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_efa39aeb7dc5_3 : Rule :=
  ⟨"四川省行政区域内的下列事项，应当作为重大事项提请省人民代表大会常务委员会讨论、决定：", .candidate, ["保证宪法、法律、法规、全国人民代表大会及其常务委员会决议和省人民代表大会决议的遵守和执行的重大措施", "保护公民、法人和其他组织合法权益的重大措施", "省国民经济和社会发展总体规划、年度计划调整方案", "省级预算的调整方案、省级决算草案", "省主体功能区规划、省区域发展总体规划、全省新型城镇化规划实施等有关全省国土空间开发和城镇建设的重大措施", "经济建设、政治建设、文化建设、社会建设、生态文明建设等方面的重大改革举措", "涉及就业促进、扶贫解困、教育助学、社会保障、医疗卫生、百姓安居、生态环境等重大民生工程", "重大基础设施建设、对环境和资源保护有重大影响的建设、由财政资金投入为主的大型建设等重大建设项目", "撤销市、州人民代表大会及其常务委员会不适当的决议", "撤销省人民政府不适当的决定和命令", "授予或者撤销地方的荣誉称号", "加强民主法治建设的重大决策部署", "法律法规规定或者省人民代表大会授权的其他重大事项"]⟩
theorem rule_efa39aeb7dc5_3 (e : Evidence) :
    confirmed check_efa39aeb7dc5_3 e = true ↔ e.sameCase = true ∧ e.common check_efa39aeb7dc5_3.head = .yes ∧
      (∃ s ∈ check_efa39aeb7dc5_3.items, matched check_efa39aeb7dc5_3 e s = true) ∧
      (requiresAll check_efa39aeb7dc5_3.mode = true → ∀ s ∈ check_efa39aeb7dc5_3.items, accounted check_efa39aeb7dc5_3 e s = true) :=
  confirmed_iff check_efa39aeb7dc5_3 e
set_option maxRecDepth 4096 in
example : tests check_efa39aeb7dc5_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第十一条（节选）　禁止使用下列不正当价格手段牟取利润：（一）谎称降价；（二）谎称优惠价、折扣价、处理价、最低价以及其他虚假价格信息，蒙骗消费者；（三）在明码标示的价格之外另行加价；（四）采取以次充好、短尺少秤、混充等级规格、掺杂使假、降低质量等手段变相提价；（五）经营者之间或者行业组织串通垄断价格；（六）违反公平、自愿原则，强迫交易对方接受高价；（七）其他不正当价格手段。
连续编号分项核对·列举禁令的行为命中
-/
def check_b18bf3acba7a_11 : Rule :=
  ⟨"禁止使用下列不正当价格手段牟取利润：", .prohibited, ["谎称降价", "谎称优惠价、折扣价、处理价、最低价以及其他虚假价格信息，蒙骗消费者", "在明码标示的价格之外另行加价", "采取以次充好、短尺少秤、混充等级规格、掺杂使假、降低质量等手段变相提价", "经营者之间或者行业组织串通垄断价格", "违反公平、自愿原则，强迫交易对方接受高价", "其他不正当价格手段"]⟩
theorem rule_b18bf3acba7a_11 (e : Evidence) :
    confirmed check_b18bf3acba7a_11 e = true ↔ e.sameCase = true ∧ e.common check_b18bf3acba7a_11.head = .yes ∧
      (∃ s ∈ check_b18bf3acba7a_11.items, matched check_b18bf3acba7a_11 e s = true) ∧
      (requiresAll check_b18bf3acba7a_11.mode = true → ∀ s ∈ check_b18bf3acba7a_11.items, accounted check_b18bf3acba7a_11 e s = true) :=
  confirmed_iff check_b18bf3acba7a_11 e
set_option maxRecDepth 4096 in
example : tests check_b18bf3acba7a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十六条（节选）　县级以上人民政府应根据国民经济、社会发展的需要和财政状况，以及经营者、消费者的承受能力，确定市场价格总水平控制目标，列入国民经济和社会发展计划，综合运用经济的、法律的和必要的行政手段，并采取以下措施予以实现：（一）实行价格总水平调控目标责任制度；（二）建立价格监测报告制度；（三）建立价格调节基金和风险基金；（四）建立重要商品的储备；（五）建设和发展副食品生产基地；（六）加强商品批发市场的建设和管理,完善市场网络，发挥国有、集体企业平抑物价稳定市场的作用；（七）其它措施。
连续编号分项核对·列举事项的分项归属
-/
def check_b18bf3acba7a_26 : Rule :=
  ⟨"县级以上人民政府应根据国民经济、社会发展的需要和财政状况，以及经营者、消费者的承受能力，确定市场价格总水平控制目标，列入国民经济和社会发展计划，综合运用经济的、法律的和必要的行政手段，并采取以下措施予以实现：", .candidate, ["实行价格总水平调控目标责任制度", "建立价格监测报告制度", "建立价格调节基金和风险基金", "建立重要商品的储备", "建设和发展副食品生产基地", "加强商品批发市场的建设和管理,完善市场网络，发挥国有、集体企业平抑物价稳定市场的作用", "其它措施"]⟩
theorem rule_b18bf3acba7a_26 (e : Evidence) :
    confirmed check_b18bf3acba7a_26 e = true ↔ e.sameCase = true ∧ e.common check_b18bf3acba7a_26.head = .yes ∧
      (∃ s ∈ check_b18bf3acba7a_26.items, matched check_b18bf3acba7a_26 e s = true) ∧
      (requiresAll check_b18bf3acba7a_26.mode = true → ∀ s ∈ check_b18bf3acba7a_26.items, accounted check_b18bf3acba7a_26 e s = true) :=
  confirmed_iff check_b18bf3acba7a_26 e
set_option maxRecDepth 4096 in
example : tests check_b18bf3acba7a_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十五条（节选）　各级国家机关及其派出机构违反本条例规定，制发增加企业负担的规定、决议、决定、命令和其他规范性文件，按照下列规定处理：（一）县级以上人民政府所属的部门制发的，由同级人民政府或本条例第十二条规定的上级查处机关撤销；（二）省以下各级人民政府制发的，由同级人民代表大会或其常务委员会或者上一级人民政府撤销；（三）省人民政府制发的，由省人民代表大会或其常务委员会撤销；（四）各级人民法院、人民检察院制发的，由同级人民代表大会或其常务委员会撤销；（五）省以下各级人民代表大会及其常务委员会制发的，由上一级人民代表大会常务委员会或本级人民代表大会撤销；（六）省人民代表大会及其常务委员会制发的，由本级人民代表大会撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_7cfa0f38d60f_15 : Rule :=
  ⟨"各级国家机关及其派出机构违反本条例规定，制发增加企业负担的规定、决议、决定、命令和其他规范性文件，按照下列规定处理：", .candidate, ["县级以上人民政府所属的部门制发的，由同级人民政府或本条例第十二条规定的上级查处机关撤销", "省以下各级人民政府制发的，由同级人民代表大会或其常务委员会或者上一级人民政府撤销", "省人民政府制发的，由省人民代表大会或其常务委员会撤销", "各级人民法院、人民检察院制发的，由同级人民代表大会或其常务委员会撤销", "省以下各级人民代表大会及其常务委员会制发的，由上一级人民代表大会常务委员会或本级人民代表大会撤销", "省人民代表大会及其常务委员会制发的，由本级人民代表大会撤销"]⟩
theorem rule_7cfa0f38d60f_15 (e : Evidence) :
    confirmed check_7cfa0f38d60f_15 e = true ↔ e.sameCase = true ∧ e.common check_7cfa0f38d60f_15.head = .yes ∧
      (∃ s ∈ check_7cfa0f38d60f_15.items, matched check_7cfa0f38d60f_15 e s = true) ∧
      (requiresAll check_7cfa0f38d60f_15.mode = true → ∀ s ∈ check_7cfa0f38d60f_15.items, accounted check_7cfa0f38d60f_15 e s = true) :=
  confirmed_iff check_7cfa0f38d60f_15 e
set_option maxRecDepth 4096 in
example : tests check_7cfa0f38d60f_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十条（节选）　科技成果转化服务机构，为科技成果转化提供下列服务：（一）科技成果信息的搜集、筛选、分析、加工；（二）科技成果的交易代理；（三）科技成果的价值评估；（四）科技成果转化人才培训；（五）科技创业孵化服务；（六）知识产权等科技成果转化法律服务；（七）科技成果转化的其他服务。
连续编号分项核对·列举事项的分项归属
-/
def check_f0cd6d75015f_40 : Rule :=
  ⟨"科技成果转化服务机构，为科技成果转化提供下列服务：", .candidate, ["科技成果信息的搜集、筛选、分析、加工", "科技成果的交易代理", "科技成果的价值评估", "科技成果转化人才培训", "科技创业孵化服务", "知识产权等科技成果转化法律服务", "科技成果转化的其他服务"]⟩
theorem rule_f0cd6d75015f_40 (e : Evidence) :
    confirmed check_f0cd6d75015f_40 e = true ↔ e.sameCase = true ∧ e.common check_f0cd6d75015f_40.head = .yes ∧
      (∃ s ∈ check_f0cd6d75015f_40.items, matched check_f0cd6d75015f_40 e s = true) ∧
      (requiresAll check_f0cd6d75015f_40.mode = true → ∀ s ∈ check_f0cd6d75015f_40.items, accounted check_f0cd6d75015f_40 e s = true) :=
  confirmed_iff check_f0cd6d75015f_40 e
set_option maxRecDepth 4096 in
example : tests check_f0cd6d75015f_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十三条（节选）　见义勇为伤残人员的医疗、误工及伤残后的生活补助等法定费用或见义勇为牺牲人员的丧葬费、生前抚养（扶养）人的必要生活费等法定费用，按下列顺序解决：（一）致害人及其监护人承担；（二）见义勇为人员所在单位承担或保险机构按规定支付；（三）从保护奖励见义勇为基金中支付；（四）当地县级以上人民政府财政解决。
连续编号分项核对·列举事项的分项归属
-/
def check_4596a561c399_13 : Rule :=
  ⟨"见义勇为伤残人员的医疗、误工及伤残后的生活补助等法定费用或见义勇为牺牲人员的丧葬费、生前抚养（扶养）人的必要生活费等法定费用，按下列顺序解决：", .candidate, ["致害人及其监护人承担", "见义勇为人员所在单位承担或保险机构按规定支付", "从保护奖励见义勇为基金中支付", "当地县级以上人民政府财政解决"]⟩
theorem rule_4596a561c399_13 (e : Evidence) :
    confirmed check_4596a561c399_13 e = true ↔ e.sameCase = true ∧ e.common check_4596a561c399_13.head = .yes ∧
      (∃ s ∈ check_4596a561c399_13.items, matched check_4596a561c399_13 e s = true) ∧
      (requiresAll check_4596a561c399_13.mode = true → ∀ s ∈ check_4596a561c399_13.items, accounted check_4596a561c399_13 e s = true) :=
  confirmed_iff check_4596a561c399_13 e
set_option maxRecDepth 4096 in
example : tests check_4596a561c399_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十七条（节选）　见义勇为牺牲人员有关抚恤优待按下列规定办理：（一）符合烈士评定条件的，依照《烈士褒扬条例》的有关规定办理；（二）不符合烈士条件，属于因公牺牲情形的，按照国家有关规定予以抚恤；（三）属于视同工伤情形的，按照工伤保险有关规定享受一次性工亡补助金等待遇，并按照国家有关规定发放遗属特别补助金；（四）同时符合因公牺牲情形和视同工伤情形的，按照就高原则予以抚恤或者补助；（五）不属于本条第一项、第二项、第三项所列情形的，由见义勇为死亡人员生前所在单位按照国家有关规定发放一次性补助金；无工作单位或者工作单位确实无力支付的，所需资金从见义勇为专项基金中支付，见义勇为专项基金不足的，按照国家有关规定发放。
连续编号分项核对·列举事项的分项归属
-/
def check_4596a561c399_17 : Rule :=
  ⟨"见义勇为牺牲人员有关抚恤优待按下列规定办理：", .candidate, ["符合烈士评定条件的，依照《烈士褒扬条例》的有关规定办理", "不符合烈士条件，属于因公牺牲情形的，按照国家有关规定予以抚恤", "属于视同工伤情形的，按照工伤保险有关规定享受一次性工亡补助金等待遇，并按照国家有关规定发放遗属特别补助金", "同时符合因公牺牲情形和视同工伤情形的，按照就高原则予以抚恤或者补助", "不属于本条第一项、第二项、第三项所列情形的，由见义勇为死亡人员生前所在单位按照国家有关规定发放一次性补助金；无工作单位或者工作单位确实无力支付的，所需资金从见义勇为专项基金中支付，见义勇为专项基金不足的，按照国家有关规定发放"]⟩
theorem rule_4596a561c399_17 (e : Evidence) :
    confirmed check_4596a561c399_17 e = true ↔ e.sameCase = true ∧ e.common check_4596a561c399_17.head = .yes ∧
      (∃ s ∈ check_4596a561c399_17.items, matched check_4596a561c399_17 e s = true) ∧
      (requiresAll check_4596a561c399_17.mode = true → ∀ s ∈ check_4596a561c399_17.items, accounted check_4596a561c399_17 e s = true) :=
  confirmed_iff check_4596a561c399_17 e
set_option maxRecDepth 4096 in
example : tests check_4596a561c399_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十二条（节选）　对见义勇为人员，经确认后由人民政府给予下列表彰和奖励：（一）嘉奖；（二）记功；（三）授予称号；（四）颁发奖金。
连续编号分项核对·列举事项的分项归属
-/
def check_4596a561c399_22 : Rule :=
  ⟨"对见义勇为人员，经确认后由人民政府给予下列表彰和奖励：", .candidate, ["嘉奖", "记功", "授予称号", "颁发奖金"]⟩
theorem rule_4596a561c399_22 (e : Evidence) :
    confirmed check_4596a561c399_22 e = true ↔ e.sameCase = true ∧ e.common check_4596a561c399_22.head = .yes ∧
      (∃ s ∈ check_4596a561c399_22.items, matched check_4596a561c399_22 e s = true) ∧
      (requiresAll check_4596a561c399_22.mode = true → ∀ s ∈ check_4596a561c399_22.items, accounted check_4596a561c399_22 e s = true) :=
  confirmed_iff check_4596a561c399_22 e
set_option maxRecDepth 4096 in
example : tests check_4596a561c399_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十二条（节选）　乡镇（街道）公共法律服务工作站提供以下基本公共法律服务：（一）法治宣传教育、法律咨询、人民调解等法律服务；（二）引导律师、公证、司法鉴定、仲裁、法律援助等法律服务；（三）引导告知刑满释放人员安置帮教政策、救助帮扶途径等；（四）协助监所提供远程视频探视服务；（五）引导告知社区矫正法律、法规；（六）组织协调村（社区）法律顾问提供公共法律服务；（七）其他基本公共法律服务。
连续编号分项核对·列举事项的分项归属
-/
def check_711c07427cd1_32 : Rule :=
  ⟨"乡镇（街道）公共法律服务工作站提供以下基本公共法律服务：", .candidate, ["法治宣传教育、法律咨询、人民调解等法律服务", "引导律师、公证、司法鉴定、仲裁、法律援助等法律服务", "引导告知刑满释放人员安置帮教政策、救助帮扶途径等", "协助监所提供远程视频探视服务", "引导告知社区矫正法律、法规", "组织协调村（社区）法律顾问提供公共法律服务", "其他基本公共法律服务"]⟩
theorem rule_711c07427cd1_32 (e : Evidence) :
    confirmed check_711c07427cd1_32 e = true ↔ e.sameCase = true ∧ e.common check_711c07427cd1_32.head = .yes ∧
      (∃ s ∈ check_711c07427cd1_32.items, matched check_711c07427cd1_32 e s = true) ∧
      (requiresAll check_711c07427cd1_32.mode = true → ∀ s ∈ check_711c07427cd1_32.items, accounted check_711c07427cd1_32 e s = true) :=
  confirmed_iff check_711c07427cd1_32 e
set_option maxRecDepth 4096 in
example : tests check_711c07427cd1_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十六条（节选）　农村公路建设、管理、养护和运营资金可采取以下方式筹措：（一）地方各级人民政府安排的财政资金，包括整合乡村振兴、产业发展等涉农项目中按照规定可用于交通运输发展的资金；（二）中央财政转移支付的资金；（三）企业投资或者利用农村公路冠名、路域资源开发等方式筹措的资金；（四）社会捐助等方式筹措的资金；（五）村民委员会通过“一事一议”等方式筹措的资金；（六）通过其他合法方式筹措的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_a98e25c936a4_56 : Rule :=
  ⟨"农村公路建设、管理、养护和运营资金可采取以下方式筹措：", .candidate, ["地方各级人民政府安排的财政资金，包括整合乡村振兴、产业发展等涉农项目中按照规定可用于交通运输发展的资金", "中央财政转移支付的资金", "企业投资或者利用农村公路冠名、路域资源开发等方式筹措的资金", "社会捐助等方式筹措的资金", "村民委员会通过“一事一议”等方式筹措的资金", "通过其他合法方式筹措的资金"]⟩
theorem rule_a98e25c936a4_56 (e : Evidence) :
    confirmed check_a98e25c936a4_56 e = true ↔ e.sameCase = true ∧ e.common check_a98e25c936a4_56.head = .yes ∧
      (∃ s ∈ check_a98e25c936a4_56.items, matched check_a98e25c936a4_56 e s = true) ∧
      (requiresAll check_a98e25c936a4_56.mode = true → ∀ s ∈ check_a98e25c936a4_56.items, accounted check_a98e25c936a4_56 e s = true) :=
  confirmed_iff check_a98e25c936a4_56 e
set_option maxRecDepth 4096 in
example : tests check_a98e25c936a4_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十条（节选）　省农业农村主管部门对申请人提交的申请资料，应当根据下列情况分别作出处理：（一）不需要农药登记的，即时告知申请者不予受理；（二）申请资料存在错误的，允许申请者当场更正；（三）申请资料不齐全或者不符合法定形式的，应当当场或者在五个工作日内一次性告知申请者需要补正的全部内容，逾期不告知的，自收到申请资料之日起即为受理；（四）申请资料齐全、符合法定形式，或者申请者按照要求提交全部补正资料的，予以受理。
连续编号分项核对·列举事项的分项归属
-/
def check_feb8921bf9fd_10 : Rule :=
  ⟨"省农业农村主管部门对申请人提交的申请资料，应当根据下列情况分别作出处理：", .candidate, ["不需要农药登记的，即时告知申请者不予受理", "申请资料存在错误的，允许申请者当场更正", "申请资料不齐全或者不符合法定形式的，应当当场或者在五个工作日内一次性告知申请者需要补正的全部内容，逾期不告知的，自收到申请资料之日起即为受理", "申请资料齐全、符合法定形式，或者申请者按照要求提交全部补正资料的，予以受理"]⟩
theorem rule_feb8921bf9fd_10 (e : Evidence) :
    confirmed check_feb8921bf9fd_10 e = true ↔ e.sameCase = true ∧ e.common check_feb8921bf9fd_10.head = .yes ∧
      (∃ s ∈ check_feb8921bf9fd_10.items, matched check_feb8921bf9fd_10 e s = true) ∧
      (requiresAll check_feb8921bf9fd_10.mode = true → ∀ s ∈ check_feb8921bf9fd_10.items, accounted check_feb8921bf9fd_10 e s = true) :=
  confirmed_iff check_feb8921bf9fd_10 e
set_option maxRecDepth 4096 in
example : tests check_feb8921bf9fd_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第三十四条（节选）　县级以上地方人民政府农业农村主管部门在履行农药监督管理职责时，可以依法采取下列措施：（一）进入农药生产、经营、使用场所以及与之相关的储存、物流等场所实施现场检查；（二）对生产、经营、使用的农药实施抽查检测；（三）向有关人员调查了解有关情况；（四）查阅、复制合同、票据、账簿以及其他有关资料；（五）查封、扣押违法生产、经营、使用的农药，以及用于违法生产、经营、使用农药的工具、设备、原材料等；（六）查封违法生产、经营、使用农药的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_feb8921bf9fd_34 : Rule :=
  ⟨"县级以上地方人民政府农业农村主管部门在履行农药监督管理职责时，可以依法采取下列措施：", .candidate, ["进入农药生产、经营、使用场所以及与之相关的储存、物流等场所实施现场检查", "对生产、经营、使用的农药实施抽查检测", "向有关人员调查了解有关情况", "查阅、复制合同、票据、账簿以及其他有关资料", "查封、扣押违法生产、经营、使用的农药，以及用于违法生产、经营、使用农药的工具、设备、原材料等", "查封违法生产、经营、使用农药的场所"]⟩
theorem rule_feb8921bf9fd_34 (e : Evidence) :
    confirmed check_feb8921bf9fd_34 e = true ↔ e.sameCase = true ∧ e.common check_feb8921bf9fd_34.head = .yes ∧
      (∃ s ∈ check_feb8921bf9fd_34.items, matched check_feb8921bf9fd_34 e s = true) ∧
      (requiresAll check_feb8921bf9fd_34.mode = true → ∀ s ∈ check_feb8921bf9fd_34.items, accounted check_feb8921bf9fd_34 e s = true) :=
  confirmed_iff check_feb8921bf9fd_34 e
set_option maxRecDepth 4096 in
example : tests check_feb8921bf9fd_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第十二条（节选）　劳动和社会保障行政部门对用人单位和就业中介服务机构的下列情况实施监察：（一）建立劳动和社会保障内部管理制度情况；（二）招用职工情况；（三）订立、履行劳动合同和集体合同情况；（四）遵守工作时间和休息休假规定情况；（五）遵守工资支付和最低工资保障规定情况；（六）遵守社会保险规定情况；（七）遵守女职工、未成年工和残疾职工的特殊劳动权益保障规定情况；（八）遵守职业培训、职业介绍、职业技能鉴定规定情况；（九）遵守劳动和社会保障法律、法规规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_30f10677ce82_12 : Rule :=
  ⟨"劳动和社会保障行政部门对用人单位和就业中介服务机构的下列情况实施监察：", .candidate, ["建立劳动和社会保障内部管理制度情况", "招用职工情况", "订立、履行劳动合同和集体合同情况", "遵守工作时间和休息休假规定情况", "遵守工资支付和最低工资保障规定情况", "遵守社会保险规定情况", "遵守女职工、未成年工和残疾职工的特殊劳动权益保障规定情况", "遵守职业培训、职业介绍、职业技能鉴定规定情况", "遵守劳动和社会保障法律、法规规定的其他情况"]⟩
theorem rule_30f10677ce82_12 (e : Evidence) :
    confirmed check_30f10677ce82_12 e = true ↔ e.sameCase = true ∧ e.common check_30f10677ce82_12.head = .yes ∧
      (∃ s ∈ check_30f10677ce82_12.items, matched check_30f10677ce82_12 e s = true) ∧
      (requiresAll check_30f10677ce82_12.mode = true → ∀ s ∈ check_30f10677ce82_12.items, accounted check_30f10677ce82_12 e s = true) :=
  confirmed_iff check_30f10677ce82_12 e
set_option maxRecDepth 4096 in
example : tests check_30f10677ce82_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第五十七条（节选）　发生医疗纠纷，医患双方可以通过下列途径解决：（一）双方自愿协商；（二）申请人民调解；（三）申请行政调解；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_c250768a7f1e_57 : Rule :=
  ⟨"发生医疗纠纷，医患双方可以通过下列途径解决：", .candidate, ["双方自愿协商", "申请人民调解", "申请行政调解", "向人民法院提起诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_c250768a7f1e_57 (e : Evidence) :
    confirmed check_c250768a7f1e_57 e = true ↔ e.sameCase = true ∧ e.common check_c250768a7f1e_57.head = .yes ∧
      (∃ s ∈ check_c250768a7f1e_57.items, matched check_c250768a7f1e_57 e s = true) ∧
      (requiresAll check_c250768a7f1e_57.mode = true → ∀ s ∈ check_c250768a7f1e_57.items, accounted check_c250768a7f1e_57 e s = true) :=
  confirmed_iff check_c250768a7f1e_57 e
set_option maxRecDepth 4096 in
example : tests check_c250768a7f1e_57 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十二条（节选）　县级以上地方人民政府卫生健康主管部门行使下列监督管理职权：（一）负责医疗机构的设置审批、执业登记和校验；（二）对医疗机构执业活动进行检查指导；（三）负责组织对医疗机构评审、考核；（四）按照职责对违法行为进行查处。
连续编号分项核对·列举事项的分项归属
-/
def check_c250768a7f1e_62 : Rule :=
  ⟨"县级以上地方人民政府卫生健康主管部门行使下列监督管理职权：", .candidate, ["负责医疗机构的设置审批、执业登记和校验", "对医疗机构执业活动进行检查指导", "负责组织对医疗机构评审、考核", "按照职责对违法行为进行查处"]⟩
theorem rule_c250768a7f1e_62 (e : Evidence) :
    confirmed check_c250768a7f1e_62 e = true ↔ e.sameCase = true ∧ e.common check_c250768a7f1e_62.head = .yes ∧
      (∃ s ∈ check_c250768a7f1e_62.items, matched check_c250768a7f1e_62 e s = true) ∧
      (requiresAll check_c250768a7f1e_62.mode = true → ∀ s ∈ check_c250768a7f1e_62.items, accounted check_c250768a7f1e_62 e s = true) :=
  confirmed_iff check_c250768a7f1e_62 e
set_option maxRecDepth 4096 in
example : tests check_c250768a7f1e_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第三条（节选）　本省按照国家有关规定，对从事下列司法鉴定业务的鉴定机构和鉴定人实行登记管理制度：（一）法医类鉴定；（二）物证类鉴定；（三）声像资料鉴定；（四）环境损害鉴定；（五）国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7268988f6dfc_3 : Rule :=
  ⟨"本省按照国家有关规定，对从事下列司法鉴定业务的鉴定机构和鉴定人实行登记管理制度：", .candidate, ["法医类鉴定", "物证类鉴定", "声像资料鉴定", "环境损害鉴定", "国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项"]⟩
theorem rule_7268988f6dfc_3 (e : Evidence) :
    confirmed check_7268988f6dfc_3 e = true ↔ e.sameCase = true ∧ e.common check_7268988f6dfc_3.head = .yes ∧
      (∃ s ∈ check_7268988f6dfc_3.items, matched check_7268988f6dfc_3 e s = true) ∧
      (requiresAll check_7268988f6dfc_3.mode = true → ∀ s ∈ check_7268988f6dfc_3.items, accounted check_7268988f6dfc_3 e s = true) :=
  confirmed_iff check_7268988f6dfc_3 e
set_option maxRecDepth 4096 in
example : tests check_7268988f6dfc_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第一百零六条（节选）　本条例下列用语的含义：（一）本条例所称嘉陵江干流，是指广元市朝天区大滩镇至川渝交界广安市武胜县清平镇，流经广元市、南充市、广安市的嘉陵江主河段；（二）本条例所称嘉陵江支流，是指直接或者间接流入嘉陵江干流的河流，支流可以分为一级支流、二级支流等。
连续编号分项核对·列举事项的分项归属
-/
def check_2776517efd7d_106 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["本条例所称嘉陵江干流，是指广元市朝天区大滩镇至川渝交界广安市武胜县清平镇，流经广元市、南充市、广安市的嘉陵江主河段", "本条例所称嘉陵江支流，是指直接或者间接流入嘉陵江干流的河流，支流可以分为一级支流、二级支流等"]⟩
theorem rule_2776517efd7d_106 (e : Evidence) :
    confirmed check_2776517efd7d_106 e = true ↔ e.sameCase = true ∧ e.common check_2776517efd7d_106.head = .yes ∧
      (∃ s ∈ check_2776517efd7d_106.items, matched check_2776517efd7d_106 e s = true) ∧
      (requiresAll check_2776517efd7d_106.mode = true → ∀ s ∈ check_2776517efd7d_106.items, accounted check_2776517efd7d_106 e s = true) :=
  confirmed_iff check_2776517efd7d_106 e
set_option maxRecDepth 4096 in
example : tests check_2776517efd7d_106 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第五条（节选）　国土资源行政主管部门的土地监察职责是：（一）依法对辖区内的土地使用情况进行检查；（二）对下级人民政府及其国土资源行政主管部门履行土地管理职责的情况进行监督检查；（三）受理对土地违法行为的检举、控告，并依法为检举、控告人保密；（四）制止土地违法行为，调查处理土地违法案件；（五）对土地利用总体规划和年度计划的编制、审批、执行情况，基本农田保护，农用地转用，土地征占用、安置补偿，土地使用权确权登记发证，国有土地使用权划拨、出让、租赁、作价出资、入股、转让、抵押、终止，土地价格评估，土地资产管理，建设用地使用、闲置，土地整理，耕地开垦，有偿使用费收缴、使用等行为进行监督检查；（六）对农民集体所有的土地用于非农业建设和企业因破产、兼并致使农民集体所有的建设用地使用权转移等行为进行监督检查；（七）对土地违法行为的认定；（八）向司法机关移送涉嫌土地犯罪案件；（九）依法对违反土地管理法律、法规、规章的国家工作人员提出行政处分的建议或者直接作出行政处分的决定；（十）协助有关部门调查处理土地监察人员依法履行职责遭受打击报复的案件；（十一）协助有关部门调查处理涉及土地问题的其他案件；（十二）法律、法规、规章规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_adafe324f6f5_5 : Rule :=
  ⟨"国土资源行政主管部门的土地监察职责是：", .role, ["依法对辖区内的土地使用情况进行检查", "对下级人民政府及其国土资源行政主管部门履行土地管理职责的情况进行监督检查", "受理对土地违法行为的检举、控告，并依法为检举、控告人保密", "制止土地违法行为，调查处理土地违法案件", "对土地利用总体规划和年度计划的编制、审批、执行情况，基本农田保护，农用地转用，土地征占用、安置补偿，土地使用权确权登记发证，国有土地使用权划拨、出让、租赁、作价出资、入股、转让、抵押、终止，土地价格评估，土地资产管理，建设用地使用、闲置，土地整理，耕地开垦，有偿使用费收缴、使用等行为进行监督检查", "对农民集体所有的土地用于非农业建设和企业因破产、兼并致使农民集体所有的建设用地使用权转移等行为进行监督检查", "对土地违法行为的认定", "向司法机关移送涉嫌土地犯罪案件", "依法对违反土地管理法律、法规、规章的国家工作人员提出行政处分的建议或者直接作出行政处分的决定", "协助有关部门调查处理土地监察人员依法履行职责遭受打击报复的案件", "协助有关部门调查处理涉及土地问题的其他案件", "法律、法规、规章规定的其他职责"]⟩
theorem rule_adafe324f6f5_5 (e : Evidence) :
    confirmed check_adafe324f6f5_5 e = true ↔ e.sameCase = true ∧ e.common check_adafe324f6f5_5.head = .yes ∧
      (∃ s ∈ check_adafe324f6f5_5.items, matched check_adafe324f6f5_5 e s = true) ∧
      (requiresAll check_adafe324f6f5_5.mode = true → ∀ s ∈ check_adafe324f6f5_5.items, accounted check_adafe324f6f5_5 e s = true) :=
  confirmed_iff check_adafe324f6f5_5 e
set_option maxRecDepth 4096 in
example : tests check_adafe324f6f5_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第九条（节选）　国土资源行政主管部门履行土地监察职责时，依法采取以下措施：（一）对受监督检查的单位或者个人进行调查；（二）进入土地现场进行监督检查；（三）责令当事人停止正在进行的土地违法行为；（四）对涉嫌土地违法的单位和个人，通知有关行政主管部门停止办理相关手续；（五）对与土地违法行为有关的文件、资料、财物等证据依法采取先行登记保存措施；（六）责令涉嫌土地违法案件的当事人在调查处理期间不得转让、转移、毁损与案件有关的土地使用权及其附着物和其他财物；（七）法律、法规、规章规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_adafe324f6f5_9 : Rule :=
  ⟨"国土资源行政主管部门履行土地监察职责时，依法采取以下措施：", .candidate, ["对受监督检查的单位或者个人进行调查", "进入土地现场进行监督检查", "责令当事人停止正在进行的土地违法行为", "对涉嫌土地违法的单位和个人，通知有关行政主管部门停止办理相关手续", "对与土地违法行为有关的文件、资料、财物等证据依法采取先行登记保存措施", "责令涉嫌土地违法案件的当事人在调查处理期间不得转让、转移、毁损与案件有关的土地使用权及其附着物和其他财物", "法律、法规、规章规定的其他措施"]⟩
theorem rule_adafe324f6f5_9 (e : Evidence) :
    confirmed check_adafe324f6f5_9 e = true ↔ e.sameCase = true ∧ e.common check_adafe324f6f5_9.head = .yes ∧
      (∃ s ∈ check_adafe324f6f5_9.items, matched check_adafe324f6f5_9 e s = true) ∧
      (requiresAll check_adafe324f6f5_9.mode = true → ∀ s ∈ check_adafe324f6f5_9.items, accounted check_adafe324f6f5_9 e s = true) :=
  confirmed_iff check_adafe324f6f5_9 e
set_option maxRecDepth 4096 in
example : tests check_adafe324f6f5_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十条（节选）　省和市、州国土资源行政主管部门分别管辖本行政区域内的下列土地违法案件：（一）下一级人民政府及其国土资源行政主管部门违反土地管理法律、法规、规章的案件；（二）在本行政区域内有重大影响的土地违法案件；（三）上一级国土资源行政主管部门直接交办的土地违法案件；（四）认为有必要直接查处的土地违法案件。
连续编号分项核对·列举事项的分项归属
-/
def check_adafe324f6f5_10 : Rule :=
  ⟨"省和市、州国土资源行政主管部门分别管辖本行政区域内的下列土地违法案件：", .candidate, ["下一级人民政府及其国土资源行政主管部门违反土地管理法律、法规、规章的案件", "在本行政区域内有重大影响的土地违法案件", "上一级国土资源行政主管部门直接交办的土地违法案件", "认为有必要直接查处的土地违法案件"]⟩
theorem rule_adafe324f6f5_10 (e : Evidence) :
    confirmed check_adafe324f6f5_10 e = true ↔ e.sameCase = true ∧ e.common check_adafe324f6f5_10.head = .yes ∧
      (∃ s ∈ check_adafe324f6f5_10.items, matched check_adafe324f6f5_10 e s = true) ∧
      (requiresAll check_adafe324f6f5_10.mode = true → ∀ s ∈ check_adafe324f6f5_10.items, accounted check_adafe324f6f5_10 e s = true) :=
  confirmed_iff check_adafe324f6f5_10 e
set_option maxRecDepth 4096 in
example : tests check_adafe324f6f5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十四条（节选）　建设单位或者个人在城乡规划区内进行以下城乡建设活动，应当依法履行规划审批手续：（一）建（构）筑物工程；（二）道路、桥梁、管线、管沟等各类市政设施工程；（三）广场、停车场、公共绿地建设；（四）地下空间开发和利用工程；（五）城市雕塑、占用城乡用地和空间的大型户外广告设施；（六）法律法规规定的其他需要履行规划审批手续的建设工程项目。
连续编号分项核对·列举事项的分项归属
-/
def check_8797dac80494_34 : Rule :=
  ⟨"建设单位或者个人在城乡规划区内进行以下城乡建设活动，应当依法履行规划审批手续：", .candidate, ["建（构）筑物工程", "道路、桥梁、管线、管沟等各类市政设施工程", "广场、停车场、公共绿地建设", "地下空间开发和利用工程", "城市雕塑、占用城乡用地和空间的大型户外广告设施", "法律法规规定的其他需要履行规划审批手续的建设工程项目"]⟩
theorem rule_8797dac80494_34 (e : Evidence) :
    confirmed check_8797dac80494_34 e = true ↔ e.sameCase = true ∧ e.common check_8797dac80494_34.head = .yes ∧
      (∃ s ∈ check_8797dac80494_34.items, matched check_8797dac80494_34 e s = true) ∧
      (requiresAll check_8797dac80494_34.mode = true → ∀ s ∈ check_8797dac80494_34.items, accounted check_8797dac80494_34 e s = true) :=
  confirmed_iff check_8797dac80494_34 e
set_option maxRecDepth 4096 in
example : tests check_8797dac80494_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十条（节选）　由国家和省有关部门批准、核准的建设项目的选址、选线方案，建设单位持下列资料向省人民政府城乡规划主管部门申请核发选址意见书：（一）选址申请书；（二）可行性研究报告或者项目建议书；（三）选址意向方案；（四）有关市（州）、县城乡规划主管部门的审查意见；（五）国家和省批准的重大建设项目，应当提交具有相应资质单位编制的选址论证报告；（六）法律、法规规定的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_8797dac80494_40 : Rule :=
  ⟨"由国家和省有关部门批准、核准的建设项目的选址、选线方案，建设单位持下列资料向省人民政府城乡规划主管部门申请核发选址意见书：", .candidate, ["选址申请书", "可行性研究报告或者项目建议书", "选址意向方案", "有关市（州）、县城乡规划主管部门的审查意见", "国家和省批准的重大建设项目，应当提交具有相应资质单位编制的选址论证报告", "法律、法规规定的其他材料"]⟩
theorem rule_8797dac80494_40 (e : Evidence) :
    confirmed check_8797dac80494_40 e = true ↔ e.sameCase = true ∧ e.common check_8797dac80494_40.head = .yes ∧
      (∃ s ∈ check_8797dac80494_40.items, matched check_8797dac80494_40 e s = true) ∧
      (requiresAll check_8797dac80494_40.mode = true → ∀ s ∈ check_8797dac80494_40.items, accounted check_8797dac80494_40 e s = true) :=
  confirmed_iff check_8797dac80494_40 e
set_option maxRecDepth 4096 in
example : tests check_8797dac80494_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十八条（节选）　城市园林绿地管理实行以下分工：（一）公共绿地、防护绿地、风景林地由城市人民政府园林绿化行政主管部门或其主管部门负责；（二）单位附属绿地由该单位负责；（三）居住区、居住小区绿地，由所在地人民政府城市园林绿化行政主管部门根据实际情况确定的单位或者居民负责；（四）苗圃、草圃、花圃等生产绿地由其经营单位负责；（五）临街的单位和居民住户负责管理维护其门前责任地段的绿化；（六）开发区的绿地由开发单位或开发区内的土地使用权单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_69c6da57150c_28 : Rule :=
  ⟨"城市园林绿地管理实行以下分工：", .candidate, ["公共绿地、防护绿地、风景林地由城市人民政府园林绿化行政主管部门或其主管部门负责", "单位附属绿地由该单位负责", "居住区、居住小区绿地，由所在地人民政府城市园林绿化行政主管部门根据实际情况确定的单位或者居民负责", "苗圃、草圃、花圃等生产绿地由其经营单位负责", "临街的单位和居民住户负责管理维护其门前责任地段的绿化", "开发区的绿地由开发单位或开发区内的土地使用权单位负责"]⟩
theorem rule_69c6da57150c_28 (e : Evidence) :
    confirmed check_69c6da57150c_28 e = true ↔ e.sameCase = true ∧ e.common check_69c6da57150c_28.head = .yes ∧
      (∃ s ∈ check_69c6da57150c_28.items, matched check_69c6da57150c_28 e s = true) ∧
      (requiresAll check_69c6da57150c_28.mode = true → ∀ s ∈ check_69c6da57150c_28.items, accounted check_69c6da57150c_28 e s = true) :=
  confirmed_iff check_69c6da57150c_28 e
set_option maxRecDepth 4096 in
example : tests check_69c6da57150c_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十二条（节选）　执法部门根据省人民政府的决定，依照有关法律、法规、规章的规定，对下列需要给予行政处罚的违法行为实施处罚：（一）违反城市规划管理规定的行为；（二）违反城市市容和环境卫生管理规定的行为；（三）违反市政管理规定的行为；（四）违反城市绿化管理规定的行为；（五）违反环境保护管理规定的行为；（六）未经允许在城市道路、广场等公共场所流动经营且拒不接受执法部门教育劝阻的行为；（七）侵占城市道路的行为；（八）省人民政府确定的由执法部门实施行政处罚的其他有关违法行为。
连续编号分项核对·列举事项的分项归属
-/
def check_4e3d0b87b23a_12 : Rule :=
  ⟨"执法部门根据省人民政府的决定，依照有关法律、法规、规章的规定，对下列需要给予行政处罚的违法行为实施处罚：", .candidate, ["违反城市规划管理规定的行为", "违反城市市容和环境卫生管理规定的行为", "违反市政管理规定的行为", "违反城市绿化管理规定的行为", "违反环境保护管理规定的行为", "未经允许在城市道路、广场等公共场所流动经营且拒不接受执法部门教育劝阻的行为", "侵占城市道路的行为", "省人民政府确定的由执法部门实施行政处罚的其他有关违法行为"]⟩
theorem rule_4e3d0b87b23a_12 (e : Evidence) :
    confirmed check_4e3d0b87b23a_12 e = true ↔ e.sameCase = true ∧ e.common check_4e3d0b87b23a_12.head = .yes ∧
      (∃ s ∈ check_4e3d0b87b23a_12.items, matched check_4e3d0b87b23a_12 e s = true) ∧
      (requiresAll check_4e3d0b87b23a_12.mode = true → ∀ s ∈ check_4e3d0b87b23a_12.items, accounted check_4e3d0b87b23a_12 e s = true) :=
  confirmed_iff check_4e3d0b87b23a_12 e
set_option maxRecDepth 4096 in
example : tests check_4e3d0b87b23a_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十二条（节选）　禁止对下列天然林进行采伐和从事可能导致天然林毁坏的活动:(一)面积在100公顷以上集中连片的原始林;(二)天然林保护规划确定禁止采伐的原始林;(三)位于江河两岸及水库库周的天然林;(四)位于山地灾害多发地带的天然林;(五)省人民政府确定的其他禁止采伐的天然林。
连续编号分项核对·列举禁令的行为命中
-/
def check_0b15e21c1158_12 : Rule :=
  ⟨"禁止对下列天然林进行采伐和从事可能导致天然林毁坏的活动:", .prohibited, ["面积在100公顷以上集中连片的原始林", "天然林保护规划确定禁止采伐的原始林", "位于江河两岸及水库库周的天然林", "位于山地灾害多发地带的天然林", "省人民政府确定的其他禁止采伐的天然林"]⟩
theorem rule_0b15e21c1158_12 (e : Evidence) :
    confirmed check_0b15e21c1158_12 e = true ↔ e.sameCase = true ∧ e.common check_0b15e21c1158_12.head = .yes ∧
      (∃ s ∈ check_0b15e21c1158_12.items, matched check_0b15e21c1158_12 e s = true) ∧
      (requiresAll check_0b15e21c1158_12.mode = true → ∀ s ∈ check_0b15e21c1158_12.items, accounted check_0b15e21c1158_12 e s = true) :=
  confirmed_iff check_0b15e21c1158_12 e
set_option maxRecDepth 4096 in
example : tests check_0b15e21c1158_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第十四条（节选）　失业保险基金用于下列支出：（一）失业保险金；（二）失业人员享受失业保险待遇期间的医疗补助金、妇女生育补助金；（三）失业人员享受失业保险待遇期间死亡的一次性丧葬补助金和其供养的配偶、直系亲属的一次性抚恤金；（四）失业人员享受失业保险待遇期间接受职业培训、职业介绍的补贴；（五）农民合同制工人合同期满未续订或者提前解除劳动合同的一次性生活补助金；（六）银行代收失业保险费和代发失业保险金的手续费及申请人民法院强制执行所需的费用；（七）国务院规定或批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_de1a15ab58c6_14 : Rule :=
  ⟨"失业保险基金用于下列支出：", .candidate, ["失业保险金", "失业人员享受失业保险待遇期间的医疗补助金、妇女生育补助金", "失业人员享受失业保险待遇期间死亡的一次性丧葬补助金和其供养的配偶、直系亲属的一次性抚恤金", "失业人员享受失业保险待遇期间接受职业培训、职业介绍的补贴", "农民合同制工人合同期满未续订或者提前解除劳动合同的一次性生活补助金", "银行代收失业保险费和代发失业保险金的手续费及申请人民法院强制执行所需的费用", "国务院规定或批准的与失业保险有关的其他费用"]⟩
theorem rule_de1a15ab58c6_14 (e : Evidence) :
    confirmed check_de1a15ab58c6_14 e = true ↔ e.sameCase = true ∧ e.common check_de1a15ab58c6_14.head = .yes ∧
      (∃ s ∈ check_de1a15ab58c6_14.items, matched check_de1a15ab58c6_14 e s = true) ∧
      (requiresAll check_de1a15ab58c6_14.mode = true → ∀ s ∈ check_de1a15ab58c6_14.items, accounted check_de1a15ab58c6_14 e s = true) :=
  confirmed_iff check_de1a15ab58c6_14 e
set_option maxRecDepth 4096 in
example : tests check_de1a15ab58c6_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第十七条（节选）　具备下列条件的失业人员，可以享受失业保险待遇：（一）已参加失业保险，所在单位和本人已按照规定履行缴费义务满1年的；（二）非本人意愿中断就业的；（三）已按规定办理失业登记，并有求职要求的。
连续编号分项核对·列举事项的分项归属
-/
def check_de1a15ab58c6_17 : Rule :=
  ⟨"具备下列条件的失业人员，可以享受失业保险待遇：", .candidate, ["已参加失业保险，所在单位和本人已按照规定履行缴费义务满1年的", "非本人意愿中断就业的", "已按规定办理失业登记，并有求职要求的"]⟩
theorem rule_de1a15ab58c6_17 (e : Evidence) :
    confirmed check_de1a15ab58c6_17 e = true ↔ e.sameCase = true ∧ e.common check_de1a15ab58c6_17.head = .yes ∧
      (∃ s ∈ check_de1a15ab58c6_17.items, matched check_de1a15ab58c6_17 e s = true) ∧
      (requiresAll check_de1a15ab58c6_17.mode = true → ∀ s ∈ check_de1a15ab58c6_17.items, accounted check_de1a15ab58c6_17 e s = true) :=
  confirmed_iff check_de1a15ab58c6_17 e
set_option maxRecDepth 4096 in
example : tests check_de1a15ab58c6_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十四条（节选）　县级以上地方人民政府安全生产监督管理部门进行安全生产监督检查时，依法行使以下职权：（一）调阅被检查单位安全生产有关资料和向有关人员了解情况；（二）对有关部门履行安全生产管理职责进行指导和监督，了解具体工作情况和提出意见；（三）对检查中发现的安全生产违法行为，当场予以纠正；对依法应当给予行政处罚的行为，依照有关法律、法规和本条例的规定作出行政处罚决定；（四）对检查中发现的事故隐患，责令立即排除；重大事故隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员，责令暂时停产停业或者停止使用；（五）对有根据认为不符合安全生产的国家标准或者行业标准的设施、设备、器材予以查封或者扣押；（六）法律法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_57de30009e03_54 : Rule :=
  ⟨"县级以上地方人民政府安全生产监督管理部门进行安全生产监督检查时，依法行使以下职权：", .candidate, ["调阅被检查单位安全生产有关资料和向有关人员了解情况", "对有关部门履行安全生产管理职责进行指导和监督，了解具体工作情况和提出意见", "对检查中发现的安全生产违法行为，当场予以纠正；对依法应当给予行政处罚的行为，依照有关法律、法规和本条例的规定作出行政处罚决定", "对检查中发现的事故隐患，责令立即排除；重大事故隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员，责令暂时停产停业或者停止使用", "对有根据认为不符合安全生产的国家标准或者行业标准的设施、设备、器材予以查封或者扣押", "法律法规规定的其他职权"]⟩
theorem rule_57de30009e03_54 (e : Evidence) :
    confirmed check_57de30009e03_54 e = true ↔ e.sameCase = true ∧ e.common check_57de30009e03_54.head = .yes ∧
      (∃ s ∈ check_57de30009e03_54.items, matched check_57de30009e03_54 e s = true) ∧
      (requiresAll check_57de30009e03_54.mode = true → ∀ s ∈ check_57de30009e03_54.items, accounted check_57de30009e03_54 e s = true) :=
  confirmed_iff check_57de30009e03_54 e
set_option maxRecDepth 4096 in
example : tests check_57de30009e03_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十五条（节选）　县级以上地方人民政府安全生产监督管理部门对查封、扣押的设施、设备、器材依法在15日内作出下列处理决定：（一）能够修理、更换的设备、器材，责令修理更换；不能修理、更换的设备、器材，责令强制报废；（二）能够整改的设施，责令整改；不能整改的设施，责令停产停业；（三）依法需要给予行政处罚的，依法作出处罚决定。
连续编号分项核对·列举事项的分项归属
-/
def check_57de30009e03_55 : Rule :=
  ⟨"县级以上地方人民政府安全生产监督管理部门对查封、扣押的设施、设备、器材依法在15日内作出下列处理决定：", .candidate, ["能够修理、更换的设备、器材，责令修理更换；不能修理、更换的设备、器材，责令强制报废", "能够整改的设施，责令整改；不能整改的设施，责令停产停业", "依法需要给予行政处罚的，依法作出处罚决定"]⟩
theorem rule_57de30009e03_55 (e : Evidence) :
    confirmed check_57de30009e03_55 e = true ↔ e.sameCase = true ∧ e.common check_57de30009e03_55.head = .yes ∧
      (∃ s ∈ check_57de30009e03_55.items, matched check_57de30009e03_55 e s = true) ∧
      (requiresAll check_57de30009e03_55.mode = true → ∀ s ∈ check_57de30009e03_55.items, accounted check_57de30009e03_55 e s = true) :=
  confirmed_iff check_57de30009e03_55 e
set_option maxRecDepth 4096 in
example : tests check_57de30009e03_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第六条（节选）　兵役机关和有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好下列工作：（一）兵役机关应当会同宣传部门，协调组织网信、教育、人力资源社会保障、文化和旅游、经济和信息化等部门开展征兵宣传工作，依法做好征兵准备、实施和送兵等工作；（二）教育部门负责核查应征公民的文化程度信息，按照规定落实国家教育资助、退役后入学或者复学等大学生入伍优惠政策；（三）公安机关负责征兵政治考核，配合征兵办公室做好因政治原因退回人员的核查工作，协助兵役机关依法做好兵役登记；（四）卫生健康部门负责征兵体格检查、抽查复查，配合征兵办公室做好因身体原因退回人员的协调处置工作；（五）人力资源社会保障部门负责核查应征公民的专业技能信息；（六）退役军人事务部门负责落实义务兵家庭优待政策，协助做好退役士兵再次入伍时原服役期间信息的核查以及为入伍新兵提供食宿等服务保障；（七）交通运输部门负责配合征兵办公室做好新兵运输的组织、协调工作，并协助做好新兵运输中的安全工作；（八）其他有关部门按照各自职责配合做好征兵工作。
连续编号分项核对·列举事项的分项归属
-/
def check_426e0aff018a_6 : Rule :=
  ⟨"兵役机关和有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好下列工作：", .candidate, ["兵役机关应当会同宣传部门，协调组织网信、教育、人力资源社会保障、文化和旅游、经济和信息化等部门开展征兵宣传工作，依法做好征兵准备、实施和送兵等工作", "教育部门负责核查应征公民的文化程度信息，按照规定落实国家教育资助、退役后入学或者复学等大学生入伍优惠政策", "公安机关负责征兵政治考核，配合征兵办公室做好因政治原因退回人员的核查工作，协助兵役机关依法做好兵役登记", "卫生健康部门负责征兵体格检查、抽查复查，配合征兵办公室做好因身体原因退回人员的协调处置工作", "人力资源社会保障部门负责核查应征公民的专业技能信息", "退役军人事务部门负责落实义务兵家庭优待政策，协助做好退役士兵再次入伍时原服役期间信息的核查以及为入伍新兵提供食宿等服务保障", "交通运输部门负责配合征兵办公室做好新兵运输的组织、协调工作，并协助做好新兵运输中的安全工作", "其他有关部门按照各自职责配合做好征兵工作"]⟩
theorem rule_426e0aff018a_6 (e : Evidence) :
    confirmed check_426e0aff018a_6 e = true ↔ e.sameCase = true ∧ e.common check_426e0aff018a_6.head = .yes ∧
      (∃ s ∈ check_426e0aff018a_6.items, matched check_426e0aff018a_6 e s = true) ∧
      (requiresAll check_426e0aff018a_6.mode = true → ∀ s ∈ check_426e0aff018a_6.items, accounted check_426e0aff018a_6 e s = true) :=
  confirmed_iff check_426e0aff018a_6 e
set_option maxRecDepth 4096 in
example : tests check_426e0aff018a_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十条（节选）　省数据管理机构会同有关部门建立健全以下公共数据治理工作机制：（一）建立公共数据资源普查制度，编制公共数据资源清单，实现公共数据资源统一管理；（二）建立公共数据质量管控制度，实现问题数据可追溯、可定责，保证数据及时、准确、完整；（三）建立公共数据校核制度，自然人、法人和非法人组织发现涉及自身的公共数据不准确、不完整的，可以向政务部门或者公共服务组织提出校核申请，相关政务部门、公共服务组织应当及时依法处理并反馈；（四）建立公共数据使用情况统计反馈制度，由省数据管理机构统计并定期向数据来源部门反馈公共数据的归集、使用、交易等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_183c35c39f87_20 : Rule :=
  ⟨"省数据管理机构会同有关部门建立健全以下公共数据治理工作机制：", .candidate, ["建立公共数据资源普查制度，编制公共数据资源清单，实现公共数据资源统一管理", "建立公共数据质量管控制度，实现问题数据可追溯、可定责，保证数据及时、准确、完整", "建立公共数据校核制度，自然人、法人和非法人组织发现涉及自身的公共数据不准确、不完整的，可以向政务部门或者公共服务组织提出校核申请，相关政务部门、公共服务组织应当及时依法处理并反馈", "建立公共数据使用情况统计反馈制度，由省数据管理机构统计并定期向数据来源部门反馈公共数据的归集、使用、交易等情况"]⟩
theorem rule_183c35c39f87_20 (e : Evidence) :
    confirmed check_183c35c39f87_20 e = true ↔ e.sameCase = true ∧ e.common check_183c35c39f87_20.head = .yes ∧
      (∃ s ∈ check_183c35c39f87_20.items, matched check_183c35c39f87_20 e s = true) ∧
      (requiresAll check_183c35c39f87_20.mode = true → ∀ s ∈ check_183c35c39f87_20.items, accounted check_183c35c39f87_20 e s = true) :=
  confirmed_iff check_183c35c39f87_20 e
set_option maxRecDepth 4096 in
example : tests check_183c35c39f87_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十一条（节选）　禁止在以下范围内从事下列活动：（一）在民用机场跑道中心线及其两端各1公里延长线两侧各1公里的范围内修建露天垃圾堆放场或者填埋场；（二）在民用机场跑道中心线及其两端3公里延长线两侧各2公里范围内施放系留气球和风筝；（三）在民用机场围界内放养牲畜。
连续编号分项核对·列举事项的分项归属
-/
def check_1547c0c6a78f_11 : Rule :=
  ⟨"禁止在以下范围内从事下列活动：", .candidate, ["在民用机场跑道中心线及其两端各1公里延长线两侧各1公里的范围内修建露天垃圾堆放场或者填埋场", "在民用机场跑道中心线及其两端3公里延长线两侧各2公里范围内施放系留气球和风筝", "在民用机场围界内放养牲畜"]⟩
theorem rule_1547c0c6a78f_11 (e : Evidence) :
    confirmed check_1547c0c6a78f_11 e = true ↔ e.sameCase = true ∧ e.common check_1547c0c6a78f_11.head = .yes ∧
      (∃ s ∈ check_1547c0c6a78f_11.items, matched check_1547c0c6a78f_11 e s = true) ∧
      (requiresAll check_1547c0c6a78f_11.mode = true → ∀ s ∈ check_1547c0c6a78f_11.items, accounted check_1547c0c6a78f_11 e s = true) :=
  confirmed_iff check_1547c0c6a78f_11 e
set_option maxRecDepth 4096 in
example : tests check_1547c0c6a78f_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十三条（节选）　经批准在民用机场净空保护区域内施放系留气球或者风筝时，必须采取以下措施，并将施放情况报告当地机场管理机构：（一）有可靠的固定设施并有专人负责；（二）在系留气球上加装气球挣脱系留时使气球快速放气的装置；（三）加装明显的识别标志；（四）系留索应当采用或者附有彩色飘带，使其在至少2千米以外能见；在夜间使用时，应在系留气球或者风筝及系留索上装置障碍物标志及照明设备，使气球及系留索被照明。
连续编号分项核对·列举事项的分项归属
-/
def check_1547c0c6a78f_13 : Rule :=
  ⟨"经批准在民用机场净空保护区域内施放系留气球或者风筝时，必须采取以下措施，并将施放情况报告当地机场管理机构：", .candidate, ["有可靠的固定设施并有专人负责", "在系留气球上加装气球挣脱系留时使气球快速放气的装置", "加装明显的识别标志", "系留索应当采用或者附有彩色飘带，使其在至少2千米以外能见；在夜间使用时，应在系留气球或者风筝及系留索上装置障碍物标志及照明设备，使气球及系留索被照明"]⟩
theorem rule_1547c0c6a78f_13 (e : Evidence) :
    confirmed check_1547c0c6a78f_13 e = true ↔ e.sameCase = true ∧ e.common check_1547c0c6a78f_13.head = .yes ∧
      (∃ s ∈ check_1547c0c6a78f_13.items, matched check_1547c0c6a78f_13 e s = true) ∧
      (requiresAll check_1547c0c6a78f_13.mode = true → ∀ s ∈ check_1547c0c6a78f_13.items, accounted check_1547c0c6a78f_13 e s = true) :=
  confirmed_iff check_1547c0c6a78f_13 e
set_option maxRecDepth 4096 in
example : tests check_1547c0c6a78f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十九条（节选）　禁止在以民用航空无线电台（站）天线为中心的下列范围内从事以下活动：（一）半径6000米以内设置1kw以上的调频广播电台；（二）半径1000米以内设置调频广播电台；（三）半径800米以内设置能产生有源干扰的电子、电器设施；（四）半径450米以内设置金属建筑物、密集居民楼、架空高压输电线等高大障碍物；（五）半径360米内架设架空金属线缆，360米外架设超过天线顶部为准0.5度垂直张角高度的金属线缆；（六）半径300米内修建二级以上公路；（七）半径150米内修建铁路、电力排灌站、金属栅栏和存放金属堆积物；（八）半径100米以内设置建筑物、构筑物或者其他设施。
连续编号分项核对·列举事项的分项归属
-/
def check_1547c0c6a78f_19 : Rule :=
  ⟨"禁止在以民用航空无线电台（站）天线为中心的下列范围内从事以下活动：", .candidate, ["半径6000米以内设置1kw以上的调频广播电台", "半径1000米以内设置调频广播电台", "半径800米以内设置能产生有源干扰的电子、电器设施", "半径450米以内设置金属建筑物、密集居民楼、架空高压输电线等高大障碍物", "半径360米内架设架空金属线缆，360米外架设超过天线顶部为准0.5度垂直张角高度的金属线缆", "半径300米内修建二级以上公路", "半径150米内修建铁路、电力排灌站、金属栅栏和存放金属堆积物", "半径100米以内设置建筑物、构筑物或者其他设施"]⟩
theorem rule_1547c0c6a78f_19 (e : Evidence) :
    confirmed check_1547c0c6a78f_19 e = true ↔ e.sameCase = true ∧ e.common check_1547c0c6a78f_19.head = .yes ∧
      (∃ s ∈ check_1547c0c6a78f_19.items, matched check_1547c0c6a78f_19 e s = true) ∧
      (requiresAll check_1547c0c6a78f_19.mode = true → ∀ s ∈ check_1547c0c6a78f_19.items, accounted check_1547c0c6a78f_19 e s = true) :=
  confirmed_iff check_1547c0c6a78f_19 e
set_option maxRecDepth 4096 in
example : tests check_1547c0c6a78f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第九条（节选）　县级以上交通行政主管部门及其航务海事管理机构、航道管理机构以及渔政管理机构各自依法履行以下水上交通安全管理职责：（一）负责宣传、实施国家和省有关水上交通安全管理的法律、法规、规章和方针、政策、标准、规范；（二）负责实施水上交通安全目标管理制度、安全责任制度和安全责任追究制度；（三）指导、督促有关单位建立健全和落实水上交通安全生产和安全管理责任制度；（四）组织指导水上交通安全隐患的排查及督促整治工作；（五）负责职责范围内通航水域的水上交通安全监督管理工作；（六）负责管理和保护航道、港口及其设施，依法制止、处理各种侵占、破坏航道、港口及其设施的行为；（七）法律、法规、规章规定的其他水上交通安全监督管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_034771c40f9d_9 : Rule :=
  ⟨"县级以上交通行政主管部门及其航务海事管理机构、航道管理机构以及渔政管理机构各自依法履行以下水上交通安全管理职责：", .role, ["负责宣传、实施国家和省有关水上交通安全管理的法律、法规、规章和方针、政策、标准、规范", "负责实施水上交通安全目标管理制度、安全责任制度和安全责任追究制度", "指导、督促有关单位建立健全和落实水上交通安全生产和安全管理责任制度", "组织指导水上交通安全隐患的排查及督促整治工作", "负责职责范围内通航水域的水上交通安全监督管理工作", "负责管理和保护航道、港口及其设施，依法制止、处理各种侵占、破坏航道、港口及其设施的行为", "法律、法规、规章规定的其他水上交通安全监督管理职责"]⟩
theorem rule_034771c40f9d_9 (e : Evidence) :
    confirmed check_034771c40f9d_9 e = true ↔ e.sameCase = true ∧ e.common check_034771c40f9d_9.head = .yes ∧
      (∃ s ∈ check_034771c40f9d_9.items, matched check_034771c40f9d_9 e s = true) ∧
      (requiresAll check_034771c40f9d_9.mode = true → ∀ s ∈ check_034771c40f9d_9.items, accounted check_034771c40f9d_9 e s = true) :=
  confirmed_iff check_034771c40f9d_9 e
set_option maxRecDepth 4096 in
example : tests check_034771c40f9d_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第四十二条（节选）　本条例中下列特定词语的含义：（一）一河（湖）一策是指针对不同地区不同河湖实行差异化治理的方略；（二）一河（湖）一档是指针对河湖建立档案，包含相应河湖的名称、所在水系、上下游关系、河流（段）长度、湖泊水域面积、所涉行政区、水文、河湖长信息等基础信息，以及取用水、水质、水生态、岸线开发利用、河道利用、涉水工程和设施等动态信息；（三）一河（湖）一策管理保护方案是指包含相应河湖主要问题、解决方案、工作计划、责任主体和治理措施等内容的指导性文件，用以指导流域地方各级人民政府和河湖长制责任单位加强河湖的管理保护和治理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_f73a5d331b4b_42 : Rule :=
  ⟨"本条例中下列特定词语的含义：", .candidate, ["一河（湖）一策是指针对不同地区不同河湖实行差异化治理的方略", "一河（湖）一档是指针对河湖建立档案，包含相应河湖的名称、所在水系、上下游关系、河流（段）长度、湖泊水域面积、所涉行政区、水文、河湖长信息等基础信息，以及取用水、水质、水生态、岸线开发利用、河道利用、涉水工程和设施等动态信息", "一河（湖）一策管理保护方案是指包含相应河湖主要问题、解决方案、工作计划、责任主体和治理措施等内容的指导性文件，用以指导流域地方各级人民政府和河湖长制责任单位加强河湖的管理保护和治理工作"]⟩
theorem rule_f73a5d331b4b_42 (e : Evidence) :
    confirmed check_f73a5d331b4b_42 e = true ↔ e.sameCase = true ∧ e.common check_f73a5d331b4b_42.head = .yes ∧
      (∃ s ∈ check_f73a5d331b4b_42.items, matched check_f73a5d331b4b_42 e s = true) ∧
      (requiresAll check_f73a5d331b4b_42.mode = true → ∀ s ∈ check_f73a5d331b4b_42.items, accounted check_f73a5d331b4b_42 e s = true) :=
  confirmed_iff check_f73a5d331b4b_42 e
set_option maxRecDepth 4096 in
example : tests check_f73a5d331b4b_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第十一条（节选）　下列区域为禁采区：（一）河道防洪工程、河道整治工程、水库枢纽、水文观测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围；（二）河道顶冲段、险工、险段；（三）桥梁、码头、浮桥、渡口、航道、过河电缆、管道、隧道等工程及其附属设施安全保护范围；（四）饮用水源保护区；（五）自然保护区、风景名胜区和湿地公园；（六）依法禁止采砂的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_eed328498255_11 : Rule :=
  ⟨"下列区域为禁采区：", .candidate, ["河道防洪工程、河道整治工程、水库枢纽、水文观测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围", "河道顶冲段、险工、险段", "桥梁、码头、浮桥、渡口、航道、过河电缆、管道、隧道等工程及其附属设施安全保护范围", "饮用水源保护区", "自然保护区、风景名胜区和湿地公园", "依法禁止采砂的其他区域"]⟩
theorem rule_eed328498255_11 (e : Evidence) :
    confirmed check_eed328498255_11 e = true ↔ e.sameCase = true ∧ e.common check_eed328498255_11.head = .yes ∧
      (∃ s ∈ check_eed328498255_11.items, matched check_eed328498255_11 e s = true) ∧
      (requiresAll check_eed328498255_11.mode = true → ∀ s ∈ check_eed328498255_11.items, accounted check_eed328498255_11 e s = true) :=
  confirmed_iff check_eed328498255_11 e
set_option maxRecDepth 4096 in
example : tests check_eed328498255_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第三十三条（节选）　房地产经营者与房屋买受人订立商品房买卖合同，有下列欺诈行为，导致合同无效或者被撤销、解除的，房地产经营者应当退还已收购房款及支付利息，并承担已收购房款一倍的赔偿责任：（一）隐瞒没有取得商品房预售许可证明的事实或者提供虚假商品房预售许可证明；（二）隐瞒所售房屋、土地已经抵押的事实；（三）商品房买卖合同订立生效后，又将该已销售的商品房出卖的。
连续编号分项核对·列举事项的分项归属
-/
def check_4ba3cd5029e6_33 : Rule :=
  ⟨"房地产经营者与房屋买受人订立商品房买卖合同，有下列欺诈行为，导致合同无效或者被撤销、解除的，房地产经营者应当退还已收购房款及支付利息，并承担已收购房款一倍的赔偿责任：", .candidate, ["隐瞒没有取得商品房预售许可证明的事实或者提供虚假商品房预售许可证明", "隐瞒所售房屋、土地已经抵押的事实", "商品房买卖合同订立生效后，又将该已销售的商品房出卖的"]⟩
theorem rule_4ba3cd5029e6_33 (e : Evidence) :
    confirmed check_4ba3cd5029e6_33 e = true ↔ e.sameCase = true ∧ e.common check_4ba3cd5029e6_33.head = .yes ∧
      (∃ s ∈ check_4ba3cd5029e6_33.items, matched check_4ba3cd5029e6_33 e s = true) ∧
      (requiresAll check_4ba3cd5029e6_33.mode = true → ∀ s ∈ check_4ba3cd5029e6_33.items, accounted check_4ba3cd5029e6_33 e s = true) :=
  confirmed_iff check_4ba3cd5029e6_33 e
set_option maxRecDepth 4096 in
example : tests check_4ba3cd5029e6_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十七条（节选）　各级工商行政管理部门在查处涉嫌侵害消费者权益的违法行为时，可以行使下列职权：（一）对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况；（三）查阅、复制当事人有关的合同、发票、账簿以及其他有关资料，但不得泄露经营者的商业秘密；（四）对有根据认为危害消费者人身、财产安全的有缺陷的商品予以查封或者扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_4ba3cd5029e6_47 : Rule :=
  ⟨"各级工商行政管理部门在查处涉嫌侵害消费者权益的违法行为时，可以行使下列职权：", .candidate, ["对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况", "查阅、复制当事人有关的合同、发票、账簿以及其他有关资料，但不得泄露经营者的商业秘密", "对有根据认为危害消费者人身、财产安全的有缺陷的商品予以查封或者扣押"]⟩
theorem rule_4ba3cd5029e6_47 (e : Evidence) :
    confirmed check_4ba3cd5029e6_47 e = true ↔ e.sameCase = true ∧ e.common check_4ba3cd5029e6_47.head = .yes ∧
      (∃ s ∈ check_4ba3cd5029e6_47.items, matched check_4ba3cd5029e6_47 e s = true) ∧
      (requiresAll check_4ba3cd5029e6_47.mode = true → ∀ s ∈ check_4ba3cd5029e6_47.items, accounted check_4ba3cd5029e6_47 e s = true) :=
  confirmed_iff check_4ba3cd5029e6_47 e
set_option maxRecDepth 4096 in
example : tests check_4ba3cd5029e6_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十四条（节选）　县级以上地方人民政府公安机关应当履行下列消防工作职责：（一）查处职权范围内的消防安全违法行为；（二）协助维护消防救援现场秩序；（三）按照规定参与火灾事故调查处理；（四）法律、法规、规章规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f0d06874fe7c_14 : Rule :=
  ⟨"县级以上地方人民政府公安机关应当履行下列消防工作职责：", .role, ["查处职权范围内的消防安全违法行为", "协助维护消防救援现场秩序", "按照规定参与火灾事故调查处理", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_f0d06874fe7c_14 (e : Evidence) :
    confirmed check_f0d06874fe7c_14 e = true ↔ e.sameCase = true ∧ e.common check_f0d06874fe7c_14.head = .yes ∧
      (∃ s ∈ check_f0d06874fe7c_14.items, matched check_f0d06874fe7c_14 e s = true) ∧
      (requiresAll check_f0d06874fe7c_14.mode = true → ∀ s ∈ check_f0d06874fe7c_14.items, accounted check_f0d06874fe7c_14 e s = true) :=
  confirmed_iff check_f0d06874fe7c_14 e
set_option maxRecDepth 4096 in
example : tests check_f0d06874fe7c_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第十二条（节选）　涉案财物价格鉴证应当按下列程序进行：（一）办案机关提出；（二）价格鉴证机构受理；（三）价格鉴证机构进行勘测、检验、确认、鉴定；（四）价格鉴证机构出具价格鉴证结论书。
连续编号分项核对·分项程序中的适用步骤记录
-/
def check_c5d6f5f885ee_12 : Rule :=
  ⟨"涉案财物价格鉴证应当按下列程序进行：", .procedure, ["办案机关提出", "价格鉴证机构受理", "价格鉴证机构进行勘测、检验、确认、鉴定", "价格鉴证机构出具价格鉴证结论书"]⟩
theorem rule_c5d6f5f885ee_12 (e : Evidence) :
    confirmed check_c5d6f5f885ee_12 e = true ↔ e.sameCase = true ∧ e.common check_c5d6f5f885ee_12.head = .yes ∧
      (∃ s ∈ check_c5d6f5f885ee_12.items, matched check_c5d6f5f885ee_12 e s = true) ∧
      (requiresAll check_c5d6f5f885ee_12.mode = true → ∀ s ∈ check_c5d6f5f885ee_12.items, accounted check_c5d6f5f885ee_12 e s = true) :=
  confirmed_iff check_c5d6f5f885ee_12 e
set_option maxRecDepth 4096 in
example : tests check_c5d6f5f885ee_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十四条（节选）　窃电的时间能够查明的，窃电的数量按照下列方法确定：（一）绕越用电人用电计量装置用电的，窃电的数量按绕越接入的用电设备额定容量乘以实际窃电时间计算；（二）以其他方式窃电的，窃电的数量按计费电能表额定电流值所指的容量乘以实际窃电时间计算。
连续编号分项核对·列举事项的分项归属
-/
def check_3d0f2a230e2c_34 : Rule :=
  ⟨"窃电的时间能够查明的，窃电的数量按照下列方法确定：", .candidate, ["绕越用电人用电计量装置用电的，窃电的数量按绕越接入的用电设备额定容量乘以实际窃电时间计算", "以其他方式窃电的，窃电的数量按计费电能表额定电流值所指的容量乘以实际窃电时间计算"]⟩
theorem rule_3d0f2a230e2c_34 (e : Evidence) :
    confirmed check_3d0f2a230e2c_34 e = true ↔ e.sameCase = true ∧ e.common check_3d0f2a230e2c_34.head = .yes ∧
      (∃ s ∈ check_3d0f2a230e2c_34.items, matched check_3d0f2a230e2c_34 e s = true) ∧
      (requiresAll check_3d0f2a230e2c_34.mode = true → ∀ s ∈ check_3d0f2a230e2c_34.items, accounted check_3d0f2a230e2c_34 e s = true) :=
  confirmed_iff check_3d0f2a230e2c_34 e
set_option maxRecDepth 4096 in
example : tests check_3d0f2a230e2c_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十七条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织认定失信行为应当以下列具有法律效力的文书为依据：（一）生效的司法裁判文书、仲裁文书；（二）生效的行政处罚文书、行政裁决文书等；（三）法律、法规或者国家规定可以作为失信行为认定依据的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_cce8bf4aba01_37 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织认定失信行为应当以下列具有法律效力的文书为依据：", .candidate, ["生效的司法裁判文书、仲裁文书", "生效的行政处罚文书、行政裁决文书等", "法律、法规或者国家规定可以作为失信行为认定依据的其他文书"]⟩
theorem rule_cce8bf4aba01_37 (e : Evidence) :
    confirmed check_cce8bf4aba01_37 e = true ↔ e.sameCase = true ∧ e.common check_cce8bf4aba01_37.head = .yes ∧
      (∃ s ∈ check_cce8bf4aba01_37.items, matched check_cce8bf4aba01_37 e s = true) ∧
      (requiresAll check_cce8bf4aba01_37.mode = true → ∀ s ∈ check_cce8bf4aba01_37.items, accounted check_cce8bf4aba01_37 e s = true) :=
  confirmed_iff check_cce8bf4aba01_37 e
set_option maxRecDepth 4096 in
example : tests check_cce8bf4aba01_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十五条（节选）　县级以上地方人民政府重点监督下列内容：（一）本行政区域行政执法规范化建设组织实施情况；（二）本行政区域行政执法监督机关开展行政执法监督情况；（三）本行政区域行政执法普遍性、重点性问题的解决情况；（四）行政执法监督人员、行政执法人员资格审核管理和培训考试情况；（五）相对集中行政许可权、行政处罚权等综合执法情况；（六）依法承接行政处罚权的乡镇人民政府、街道办事处执法能力建设以及实施行政处罚情况；（七）其他应当重点监督的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1f564556526d_15 : Rule :=
  ⟨"县级以上地方人民政府重点监督下列内容：", .candidate, ["本行政区域行政执法规范化建设组织实施情况", "本行政区域行政执法监督机关开展行政执法监督情况", "本行政区域行政执法普遍性、重点性问题的解决情况", "行政执法监督人员、行政执法人员资格审核管理和培训考试情况", "相对集中行政许可权、行政处罚权等综合执法情况", "依法承接行政处罚权的乡镇人民政府、街道办事处执法能力建设以及实施行政处罚情况", "其他应当重点监督的事项"]⟩
theorem rule_1f564556526d_15 (e : Evidence) :
    confirmed check_1f564556526d_15 e = true ↔ e.sameCase = true ∧ e.common check_1f564556526d_15.head = .yes ∧
      (∃ s ∈ check_1f564556526d_15.items, matched check_1f564556526d_15 e s = true) ∧
      (requiresAll check_1f564556526d_15.mode = true → ∀ s ∈ check_1f564556526d_15.items, accounted check_1f564556526d_15 e s = true) :=
  confirmed_iff check_1f564556526d_15 e
set_option maxRecDepth 4096 in
example : tests check_1f564556526d_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十七条（节选）　对行政规范性文件的合法性进行监督，重点审查以下内容：（一）制定主体是否合法；（二）是否符合制定机关法定职权；（三）内容是否符合宪法、法律、法规、规章和国家政策规定；（四）是否违法设立行政许可、行政处罚、行政强制、行政征收、行政收费等事项；（五）是否存在没有法律、法规依据减损公民、法人和其他组织合法权益或者增加其义务的情形；（六）是否存在没有法律、法规依据增加本单位权力或者减少本单位法定职责的情形；（七）是否存在排除或者限制公平竞争的情形；（八）是否违反行政规范性文件制定程序。
连续编号分项核对·列举事项的分项归属
-/
def check_1f564556526d_17 : Rule :=
  ⟨"对行政规范性文件的合法性进行监督，重点审查以下内容：", .candidate, ["制定主体是否合法", "是否符合制定机关法定职权", "内容是否符合宪法、法律、法规、规章和国家政策规定", "是否违法设立行政许可、行政处罚、行政强制、行政征收、行政收费等事项", "是否存在没有法律、法规依据减损公民、法人和其他组织合法权益或者增加其义务的情形", "是否存在没有法律、法规依据增加本单位权力或者减少本单位法定职责的情形", "是否存在排除或者限制公平竞争的情形", "是否违反行政规范性文件制定程序"]⟩
theorem rule_1f564556526d_17 (e : Evidence) :
    confirmed check_1f564556526d_17 e = true ↔ e.sameCase = true ∧ e.common check_1f564556526d_17.head = .yes ∧
      (∃ s ∈ check_1f564556526d_17.items, matched check_1f564556526d_17 e s = true) ∧
      (requiresAll check_1f564556526d_17.mode = true → ∀ s ∈ check_1f564556526d_17.items, accounted check_1f564556526d_17 e s = true) :=
  confirmed_iff check_1f564556526d_17 e
set_option maxRecDepth 4096 in
example : tests check_1f564556526d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第六条（节选）　从事下列活动必须使用国家法定计量单位：(一)制发公文、公报、统计报表；(二)制作、播放广播、电视节目；(三)发表报告、学术论文；(四)制作发布广告；(五)出版发行图书、报刊及音像制品；(六)印制票据、票证、账册；(七)制定标准、检定规程、技术规范、产品使用说明书；(八)出具检测、检验数据；(九)生产、经营商品，标注商品标识；(十)其它面向社会标明计量单位的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_1cb93e0d50bb_6 : Rule :=
  ⟨"从事下列活动必须使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "制作、播放广播、电视节目", "发表报告、学术论文", "制作发布广告", "出版发行图书、报刊及音像制品", "印制票据、票证、账册", "制定标准、检定规程、技术规范、产品使用说明书", "出具检测、检验数据", "生产、经营商品，标注商品标识", "其它面向社会标明计量单位的活动"]⟩
theorem rule_1cb93e0d50bb_6 (e : Evidence) :
    confirmed check_1cb93e0d50bb_6 e = true ↔ e.sameCase = true ∧ e.common check_1cb93e0d50bb_6.head = .yes ∧
      (∃ s ∈ check_1cb93e0d50bb_6.items, matched check_1cb93e0d50bb_6 e s = true) ∧
      (requiresAll check_1cb93e0d50bb_6.mode = true → ∀ s ∈ check_1cb93e0d50bb_6.items, accounted check_1cb93e0d50bb_6 e s = true) :=
  confirmed_iff check_1cb93e0d50bb_6 e
set_option maxRecDepth 4096 in
example : tests check_1cb93e0d50bb_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十八条（节选）　县级以上地方人民政府财政部门和有关部门应当按照法定职权和程序开展财会监督工作，可以单独或者综合运用检查、调查、督促等方法，采取下列措施：（一）要求监督对象提供财政、财务、会计相关资料，包括电子数据和有关文档；（二）核查监督对象的现金、有价证券、实物等资产，核实生产经营、业务活动和会计核算等情况；（三）向与监督对象有经济业务往来的单位查询有关情况，向金融机构查询监督对象的存款情况；（四）对可能灭失、毁损或者以后难以取得的有关证据，按照法定程序先行登记保存，并及时作出处理；（五）法律法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_5fe52c96f18d_18 : Rule :=
  ⟨"县级以上地方人民政府财政部门和有关部门应当按照法定职权和程序开展财会监督工作，可以单独或者综合运用检查、调查、督促等方法，采取下列措施：", .candidate, ["要求监督对象提供财政、财务、会计相关资料，包括电子数据和有关文档", "核查监督对象的现金、有价证券、实物等资产，核实生产经营、业务活动和会计核算等情况", "向与监督对象有经济业务往来的单位查询有关情况，向金融机构查询监督对象的存款情况", "对可能灭失、毁损或者以后难以取得的有关证据，按照法定程序先行登记保存，并及时作出处理", "法律法规规定的其他措施"]⟩
theorem rule_5fe52c96f18d_18 (e : Evidence) :
    confirmed check_5fe52c96f18d_18 e = true ↔ e.sameCase = true ∧ e.common check_5fe52c96f18d_18.head = .yes ∧
      (∃ s ∈ check_5fe52c96f18d_18.items, matched check_5fe52c96f18d_18 e s = true) ∧
      (requiresAll check_5fe52c96f18d_18.mode = true → ∀ s ∈ check_5fe52c96f18d_18.items, accounted check_5fe52c96f18d_18 e s = true) :=
  confirmed_iff check_5fe52c96f18d_18 e
set_option maxRecDepth 4096 in
example : tests check_5fe52c96f18d_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十一条（节选）　审计机关在财政收支审计中发现下列事项，应当向本级人民政府和上一级审计机关报告：（一）涉嫌重大违法违纪的问题；（二）涉及国家财政收支政策及其执行中存在的重大问题；（三）关系国家和地方经济安全和社会稳定的重大问题；（四）影响人民群众经济利益的重大问题；（五）关系国家和地方信息安全的重大问题；（六）其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1efee7485f97_11 : Rule :=
  ⟨"审计机关在财政收支审计中发现下列事项，应当向本级人民政府和上一级审计机关报告：", .candidate, ["涉嫌重大违法违纪的问题", "涉及国家财政收支政策及其执行中存在的重大问题", "关系国家和地方经济安全和社会稳定的重大问题", "影响人民群众经济利益的重大问题", "关系国家和地方信息安全的重大问题", "其他重大事项"]⟩
theorem rule_1efee7485f97_11 (e : Evidence) :
    confirmed check_1efee7485f97_11 e = true ↔ e.sameCase = true ∧ e.common check_1efee7485f97_11.head = .yes ∧
      (∃ s ∈ check_1efee7485f97_11.items, matched check_1efee7485f97_11 e s = true) ∧
      (requiresAll check_1efee7485f97_11.mode = true → ∀ s ∈ check_1efee7485f97_11.items, accounted check_1efee7485f97_11 e s = true) :=
  confirmed_iff check_1efee7485f97_11 e
set_option maxRecDepth 4096 in
example : tests check_1efee7485f97_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十二条（节选）　县级以上地方人民政府防震减灾工作主管部门或者机构，应当采取下列措施，提高地震监测能力和预测水平：（一）制定、实施地震监测预测方案；（二）强化短期与临震跟踪监测措施；（三）编制地震监测台网规划，优化台网布局；（四）建立大中城市地下深井观测网，建立完善空间观测系统；（五）加强地面强震动监测台网建设；（六）完善流动式地震监测手段；（七）建立短期与临震震情跟踪会商制度，建立地震预测判定指标体系。
连续编号分项核对·列举事项的分项归属
-/
def check_e6dde9287e30_12 : Rule :=
  ⟨"县级以上地方人民政府防震减灾工作主管部门或者机构，应当采取下列措施，提高地震监测能力和预测水平：", .candidate, ["制定、实施地震监测预测方案", "强化短期与临震跟踪监测措施", "编制地震监测台网规划，优化台网布局", "建立大中城市地下深井观测网，建立完善空间观测系统", "加强地面强震动监测台网建设", "完善流动式地震监测手段", "建立短期与临震震情跟踪会商制度，建立地震预测判定指标体系"]⟩
theorem rule_e6dde9287e30_12 (e : Evidence) :
    confirmed check_e6dde9287e30_12 e = true ↔ e.sameCase = true ∧ e.common check_e6dde9287e30_12.head = .yes ∧
      (∃ s ∈ check_e6dde9287e30_12.items, matched check_e6dde9287e30_12 e s = true) ∧
      (requiresAll check_e6dde9287e30_12.mode = true → ∀ s ∈ check_e6dde9287e30_12.items, accounted check_e6dde9287e30_12 e s = true) :=
  confirmed_iff check_e6dde9287e30_12 e
set_option maxRecDepth 4096 in
example : tests check_e6dde9287e30_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十三条（节选）　下列工程应当建设专用地震监测台网并保持运行：（一）油气田、矿山、石油、化工等重大建设工程；（二）坝高100米以上，库容5亿立方米以上的水库；（三）库容1亿立方米以上，水库正常蓄水区及其外延5千米范围内有活动断层通过的水库；（四）库容1亿立方米以上，受地震破坏后可能对重要城镇、重要基础设施造成严重次生灾害的水库。
连续编号分项核对·列举事项的分项归属
-/
def check_e6dde9287e30_13 : Rule :=
  ⟨"下列工程应当建设专用地震监测台网并保持运行：", .candidate, ["油气田、矿山、石油、化工等重大建设工程", "坝高100米以上，库容5亿立方米以上的水库", "库容1亿立方米以上，水库正常蓄水区及其外延5千米范围内有活动断层通过的水库", "库容1亿立方米以上，受地震破坏后可能对重要城镇、重要基础设施造成严重次生灾害的水库"]⟩
theorem rule_e6dde9287e30_13 (e : Evidence) :
    confirmed check_e6dde9287e30_13 e = true ↔ e.sameCase = true ∧ e.common check_e6dde9287e30_13.head = .yes ∧
      (∃ s ∈ check_e6dde9287e30_13.items, matched check_e6dde9287e30_13 e s = true) ∧
      (requiresAll check_e6dde9287e30_13.mode = true → ∀ s ∈ check_e6dde9287e30_13.items, accounted check_e6dde9287e30_13 e s = true) :=
  confirmed_iff check_e6dde9287e30_13 e
set_option maxRecDepth 4096 in
example : tests check_e6dde9287e30_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十六条（节选）　建立省、市、县三级非物质文化遗产代表性项目（以下简称代表性项目）名录，将符合下列条件的非物质文化遗产项目列入名录予以保护：（一）具有历史、文学、艺术、科学价值；（二）具有中华民族优秀传统文化的典型性、代表性；（三）具有在一定群体内世代传承传播的特点；（四）具有地域或者民族特色，在一定区域内有较大影响力。
连续编号分项核对·列举事项的分项归属
-/
def check_250e377c926c_16 : Rule :=
  ⟨"建立省、市、县三级非物质文化遗产代表性项目（以下简称代表性项目）名录，将符合下列条件的非物质文化遗产项目列入名录予以保护：", .candidate, ["具有历史、文学、艺术、科学价值", "具有中华民族优秀传统文化的典型性、代表性", "具有在一定群体内世代传承传播的特点", "具有地域或者民族特色，在一定区域内有较大影响力"]⟩
theorem rule_250e377c926c_16 (e : Evidence) :
    confirmed check_250e377c926c_16 e = true ↔ e.sameCase = true ∧ e.common check_250e377c926c_16.head = .yes ∧
      (∃ s ∈ check_250e377c926c_16.items, matched check_250e377c926c_16 e s = true) ∧
      (requiresAll check_250e377c926c_16.mode = true → ∀ s ∈ check_250e377c926c_16.items, accounted check_250e377c926c_16 e s = true) :=
  confirmed_iff check_250e377c926c_16 e
set_option maxRecDepth 4096 in
example : tests check_250e377c926c_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三条（节选）　本条例所称非税收入，是指除税收收入以外，由各级国家机关、事业单位、代行政府职能的社会团体以及其他组织依法收取、罚没或者募集、受赠等方式取得的资金，具体包括：（一）行政事业性收费；（二）政府性基金；（三）国有资源（资产）有偿使用收入；（四）国有资本经营收入；（五）罚没收入；（六）以政府名义接受的非定向捐赠货币收入；（七）其他应当纳入非税收入管理的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_9285a0a8458d_3 : Rule :=
  ⟨"本条例所称非税收入，是指除税收收入以外，由各级国家机关、事业单位、代行政府职能的社会团体以及其他组织依法收取、罚没或者募集、受赠等方式取得的资金，具体包括：", .candidate, ["行政事业性收费", "政府性基金", "国有资源（资产）有偿使用收入", "国有资本经营收入", "罚没收入", "以政府名义接受的非定向捐赠货币收入", "其他应当纳入非税收入管理的资金"]⟩
theorem rule_9285a0a8458d_3 (e : Evidence) :
    confirmed check_9285a0a8458d_3 e = true ↔ e.sameCase = true ∧ e.common check_9285a0a8458d_3.head = .yes ∧
      (∃ s ∈ check_9285a0a8458d_3.items, matched check_9285a0a8458d_3 e s = true) ∧
      (requiresAll check_9285a0a8458d_3.mode = true → ∀ s ∈ check_9285a0a8458d_3.items, accounted check_9285a0a8458d_3 e s = true) :=
  confirmed_iff check_9285a0a8458d_3 e
set_option maxRecDepth 4096 in
example : tests check_9285a0a8458d_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二十六条（节选）　在风景名胜区内禁止进行下列活动：（一）超过风景名胜区总体规划确定的容量接待游客；（二）从事开山、采石、采砂、开矿、围湖造田、开荒、修坟立碑等改变地貌和破坏环境、景观的活动；（三）损害古树名木；（四）在景物或者设施上刻划、涂污；（五）在禁火区域内吸烟、生火；（六）非法猎捕国家或者地方重点保护野生动物，采集国家或者地方重点保护野生植物；（七）建设畜禽和水产养殖场、养殖小区；（八）其他破坏景观、生态和环境卫生等行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_176ca4b79cef_26 : Rule :=
  ⟨"在风景名胜区内禁止进行下列活动：", .prohibited, ["超过风景名胜区总体规划确定的容量接待游客", "从事开山、采石、采砂、开矿、围湖造田、开荒、修坟立碑等改变地貌和破坏环境、景观的活动", "损害古树名木", "在景物或者设施上刻划、涂污", "在禁火区域内吸烟、生火", "非法猎捕国家或者地方重点保护野生动物，采集国家或者地方重点保护野生植物", "建设畜禽和水产养殖场、养殖小区", "其他破坏景观、生态和环境卫生等行为"]⟩
theorem rule_176ca4b79cef_26 (e : Evidence) :
    confirmed check_176ca4b79cef_26 e = true ↔ e.sameCase = true ∧ e.common check_176ca4b79cef_26.head = .yes ∧
      (∃ s ∈ check_176ca4b79cef_26.items, matched check_176ca4b79cef_26 e s = true) ∧
      (requiresAll check_176ca4b79cef_26.mode = true → ∀ s ∈ check_176ca4b79cef_26.items, accounted check_176ca4b79cef_26 e s = true) :=
  confirmed_iff check_176ca4b79cef_26 e
set_option maxRecDepth 4096 in
example : tests check_176ca4b79cef_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十七条（节选）　风景名胜区管理机构的职责：（一）宣传贯彻有关风景名胜保护的法律法规；（二）保护风景名胜资源和生态环境，维护风景名胜区的自然风貌和人文景观，合理利用风景名胜资源；（三）协助编制风景名胜区总体规划和详细规划并组织实施。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_176ca4b79cef_37 : Rule :=
  ⟨"风景名胜区管理机构的职责：", .role, ["宣传贯彻有关风景名胜保护的法律法规", "保护风景名胜资源和生态环境，维护风景名胜区的自然风貌和人文景观，合理利用风景名胜资源", "协助编制风景名胜区总体规划和详细规划并组织实施"]⟩
theorem rule_176ca4b79cef_37 (e : Evidence) :
    confirmed check_176ca4b79cef_37 e = true ↔ e.sameCase = true ∧ e.common check_176ca4b79cef_37.head = .yes ∧
      (∃ s ∈ check_176ca4b79cef_37.items, matched check_176ca4b79cef_37 e s = true) ∧
      (requiresAll check_176ca4b79cef_37.mode = true → ∀ s ∈ check_176ca4b79cef_37.items, accounted check_176ca4b79cef_37 e s = true) :=
  confirmed_iff check_176ca4b79cef_37 e
set_option maxRecDepth 4096 in
example : tests check_176ca4b79cef_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
