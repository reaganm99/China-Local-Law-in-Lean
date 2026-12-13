import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第七条（节选）　市人大常委会任免或者批准任免本市国家检察机关下列人员：（一）任免市人民检察院副检察长、检察委员会委员、检察员；（二）批准任免各县（区）人民检察院检察长。
连续编号分项核对·列举事项的分项归属
-/
def check_bf5276af94bf_7 : Rule :=
  ⟨"市人大常委会任免或者批准任免本市国家检察机关下列人员：", .candidate, ["任免市人民检察院副检察长、检察委员会委员、检察员", "批准任免各县（区）人民检察院检察长"]⟩
theorem rule_bf5276af94bf_7 (e : Evidence) :
    confirmed check_bf5276af94bf_7 e = true ↔ e.sameCase = true ∧ e.common check_bf5276af94bf_7.head = .yes ∧
      (∃ s ∈ check_bf5276af94bf_7.items, matched check_bf5276af94bf_7 e s = true) ∧
      (requiresAll check_bf5276af94bf_7.mode = true → ∀ s ∈ check_bf5276af94bf_7.items, accounted check_bf5276af94bf_7 e s = true) :=
  confirmed_iff check_bf5276af94bf_7 e
set_option maxRecDepth 4096 in
example : tests check_bf5276af94bf_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第八条（节选）　在市人民代表大会闭会期间，市人大常委会推选和决定下列代理人选：（一）市人大常委会主任因健康情况不能工作或者缺位的时候，推选代理主任人选；（二）在市人民政府市长因故不能担任职务的时候，决定代理市长人选；（三）在市中级人民法院院长因故不能担任职务的时候，决定代理院长人选；（四）在市人民检察院检察长因故不能担任职务的时候，决定代理检察长人选。
连续编号分项核对·列举事项的分项归属
-/
def check_bf5276af94bf_8 : Rule :=
  ⟨"在市人民代表大会闭会期间，市人大常委会推选和决定下列代理人选：", .candidate, ["市人大常委会主任因健康情况不能工作或者缺位的时候，推选代理主任人选", "在市人民政府市长因故不能担任职务的时候，决定代理市长人选", "在市中级人民法院院长因故不能担任职务的时候，决定代理院长人选", "在市人民检察院检察长因故不能担任职务的时候，决定代理检察长人选"]⟩
theorem rule_bf5276af94bf_8 (e : Evidence) :
    confirmed check_bf5276af94bf_8 e = true ↔ e.sameCase = true ∧ e.common check_bf5276af94bf_8.head = .yes ∧
      (∃ s ∈ check_bf5276af94bf_8.items, matched check_bf5276af94bf_8 e s = true) ∧
      (requiresAll check_bf5276af94bf_8.mode = true → ∀ s ∈ check_bf5276af94bf_8.items, accounted check_bf5276af94bf_8 e s = true) :=
  confirmed_iff check_bf5276af94bf_8 e
set_option maxRecDepth 4096 in
example : tests check_bf5276af94bf_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十条（节选）　常务委员会举行会议时，下列人员列席会议：（一）市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人；（二）不是常务委员会组成人员的拉萨市人民代表大会专门委员会组成人员，常务委员会副秘书长，常务委员会工作机构负责人，各县（区）人民代表大会常务委员主任或者副主任；（三）常务委员会主任会议认为必要时，邀请的有关全国人民代表大会代表、自治区人民代表大会代表、市人民代表大会代表、县（区）人民代表大会代表、乡镇（街道）人大主席团主席（街道人大工委主任）、市人民政府所属工作部门负责人及其他有关人员。
连续编号分项核对·列举事项的分项归属
-/
def check_53f650789672_10 : Rule :=
  ⟨"常务委员会举行会议时，下列人员列席会议：", .candidate, ["市人民政府、市监察委员会、市中级人民法院、市人民检察院的负责人", "不是常务委员会组成人员的拉萨市人民代表大会专门委员会组成人员，常务委员会副秘书长，常务委员会工作机构负责人，各县（区）人民代表大会常务委员主任或者副主任", "常务委员会主任会议认为必要时，邀请的有关全国人民代表大会代表、自治区人民代表大会代表、市人民代表大会代表、县（区）人民代表大会代表、乡镇（街道）人大主席团主席（街道人大工委主任）、市人民政府所属工作部门负责人及其他有关人员"]⟩
theorem rule_53f650789672_10 (e : Evidence) :
    confirmed check_53f650789672_10 e = true ↔ e.sameCase = true ∧ e.common check_53f650789672_10.head = .yes ∧
      (∃ s ∈ check_53f650789672_10.items, matched check_53f650789672_10 e s = true) ∧
      (requiresAll check_53f650789672_10.mode = true → ∀ s ∈ check_53f650789672_10.items, accounted check_53f650789672_10 e s = true) :=
  confirmed_iff check_53f650789672_10 e
set_option maxRecDepth 4096 in
example : tests check_53f650789672_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当加强诚信政府建设，并遵守下列规定：（一）保持政策的连续和稳定，依法作出的规划、行政决定等不得擅自改变；（二）在法定权限内制定、实施招商引资优惠政策；（三）不得以行政区划调整、政府换届、机构或者职能调整、相关责任人更替等为由，不兑现依法作出的政策承诺，不履行、不完全履行或者迟延履行与市场主体依法订立的各类合同；（四）因国家利益、公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；给市场主体造成损失的，依法予以补偿。
连续编号分项核对·逐项要求的履行记录
-/
def check_d487ee24f5d7_18 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门应当加强诚信政府建设，并遵守下列规定：", .duty, ["保持政策的连续和稳定，依法作出的规划、行政决定等不得擅自改变", "在法定权限内制定、实施招商引资优惠政策", "不得以行政区划调整、政府换届、机构或者职能调整、相关责任人更替等为由，不兑现依法作出的政策承诺，不履行、不完全履行或者迟延履行与市场主体依法订立的各类合同", "因国家利益、公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；给市场主体造成损失的，依法予以补偿"]⟩
theorem rule_d487ee24f5d7_18 (e : Evidence) :
    confirmed check_d487ee24f5d7_18 e = true ↔ e.sameCase = true ∧ e.common check_d487ee24f5d7_18.head = .yes ∧
      (∃ s ∈ check_d487ee24f5d7_18.items, matched check_d487ee24f5d7_18 e s = true) ∧
      (requiresAll check_d487ee24f5d7_18.mode = true → ∀ s ∈ check_d487ee24f5d7_18.items, accounted check_d487ee24f5d7_18 e s = true) :=
  confirmed_iff check_d487ee24f5d7_18 e
set_option maxRecDepth 4096 in
example : tests check_d487ee24f5d7_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四十条（节选）　在历史城区保护范围内申请新建、扩建、改建、翻建房屋的，根据《历史文化名城名镇名村保护条例》规定，应当向自然资源行政主管部门提交下列材料，书面申请办理建设工程规划许可证：（一）改建、翻建房屋的房产权属证件；（二）新建、扩建房屋的土地使用权属证件及建设用地批准书；（三）建筑方案；（四）有关妥善处理邻里采光、消防、安全等问题的材料；（五）法律、法规规定和自然资源行政主管部门要求提交的其他材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_e7117aa80d4e_40 : Rule :=
  ⟨"在历史城区保护范围内申请新建、扩建、改建、翻建房屋的，根据《历史文化名城名镇名村保护条例》规定，应当向自然资源行政主管部门提交下列材料，书面申请办理建设工程规划许可证：", .duty, ["改建、翻建房屋的房产权属证件", "新建、扩建房屋的土地使用权属证件及建设用地批准书", "建筑方案", "有关妥善处理邻里采光、消防、安全等问题的材料", "法律、法规规定和自然资源行政主管部门要求提交的其他材料"]⟩
theorem rule_e7117aa80d4e_40 (e : Evidence) :
    confirmed check_e7117aa80d4e_40 e = true ↔ e.sameCase = true ∧ e.common check_e7117aa80d4e_40.head = .yes ∧
      (∃ s ∈ check_e7117aa80d4e_40.items, matched check_e7117aa80d4e_40 e s = true) ∧
      (requiresAll check_e7117aa80d4e_40.mode = true → ∀ s ∈ check_e7117aa80d4e_40.items, accounted check_e7117aa80d4e_40 e s = true) :=
  confirmed_iff check_e7117aa80d4e_40 e
set_option maxRecDepth 4096 in
example : tests check_e7117aa80d4e_40 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第十六条（节选）　在维护医疗文明方面，应当遵守下列文明行为规范:（一）医院及其医护工作者弘扬救死扶伤的医德医风；（二）患者及其家属配合诊疗活动，依法合理表达诉求；（三）其他维护医疗文明的行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_4f8c9b50beff_16 : Rule :=
  ⟨"在维护医疗文明方面，应当遵守下列文明行为规范:", .duty, ["医院及其医护工作者弘扬救死扶伤的医德医风", "患者及其家属配合诊疗活动，依法合理表达诉求", "其他维护医疗文明的行为规范"]⟩
theorem rule_4f8c9b50beff_16 (e : Evidence) :
    confirmed check_4f8c9b50beff_16 e = true ↔ e.sameCase = true ∧ e.common check_4f8c9b50beff_16.head = .yes ∧
      (∃ s ∈ check_4f8c9b50beff_16.items, matched check_4f8c9b50beff_16 e s = true) ∧
      (requiresAll check_4f8c9b50beff_16.mode = true → ∀ s ∈ check_4f8c9b50beff_16.items, accounted check_4f8c9b50beff_16 e s = true) :=
  confirmed_iff check_4f8c9b50beff_16 e
set_option maxRecDepth 4096 in
example : tests check_4f8c9b50beff_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第十七条（节选）　在维护生态文明方面，应当遵守下列文明行为规范:（一）保护山体、河流、森林资源和野生动植物；（二）不擅自引进、释放或者丢弃外来物种；（三）不非法食用、买卖野生动物及其制品；（四）其他维护生态文明的行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_4f8c9b50beff_17 : Rule :=
  ⟨"在维护生态文明方面，应当遵守下列文明行为规范:", .duty, ["保护山体、河流、森林资源和野生动植物", "不擅自引进、释放或者丢弃外来物种", "不非法食用、买卖野生动物及其制品", "其他维护生态文明的行为规范"]⟩
theorem rule_4f8c9b50beff_17 (e : Evidence) :
    confirmed check_4f8c9b50beff_17 e = true ↔ e.sameCase = true ∧ e.common check_4f8c9b50beff_17.head = .yes ∧
      (∃ s ∈ check_4f8c9b50beff_17.items, matched check_4f8c9b50beff_17 e s = true) ∧
      (requiresAll check_4f8c9b50beff_17.mode = true → ∀ s ∈ check_4f8c9b50beff_17.items, accounted check_4f8c9b50beff_17 e s = true) :=
  confirmed_iff check_4f8c9b50beff_17 e
set_option maxRecDepth 4096 in
example : tests check_4f8c9b50beff_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十七条（节选）　农牧民符合下列条件之一的，可以在村庄规划区内申请宅基地：（一）符合分户条件且无宅基地的；（二）现有住房用地明显低于规定标准，需要新建住房或者扩大宅基地面积的；（三）因自然灾害、政策性移民等，需要搬迁安置的;（四）退出原有宅基地向集镇或者村庄居民集中建房点集聚的;（五）因国家基本建设征用或者征收原有住宅用地的；（六）经县（区）以上人民政府批准到农村落户或者回原籍定居的离退休人员、退伍军人、归国藏胞等无房户，取得本集体经济组织户籍的；（七）法律法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_b75d8a82e50c_17 : Rule :=
  ⟨"农牧民符合下列条件之一的，可以在村庄规划区内申请宅基地：", .reason, ["符合分户条件且无宅基地的", "现有住房用地明显低于规定标准，需要新建住房或者扩大宅基地面积的", "因自然灾害、政策性移民等，需要搬迁安置的", "退出原有宅基地向集镇或者村庄居民集中建房点集聚的", "因国家基本建设征用或者征收原有住宅用地的", "经县（区）以上人民政府批准到农村落户或者回原籍定居的离退休人员、退伍军人、归国藏胞等无房户，取得本集体经济组织户籍的", "法律法规规定的其他情形"]⟩
theorem rule_b75d8a82e50c_17 (e : Evidence) :
    confirmed check_b75d8a82e50c_17 e = true ↔ e.sameCase = true ∧ e.common check_b75d8a82e50c_17.head = .yes ∧
      (∃ s ∈ check_b75d8a82e50c_17.items, matched check_b75d8a82e50c_17 e s = true) ∧
      (requiresAll check_b75d8a82e50c_17.mode = true → ∀ s ∈ check_b75d8a82e50c_17.items, accounted check_b75d8a82e50c_17 e s = true) :=
  confirmed_iff check_b75d8a82e50c_17 e
set_option maxRecDepth 4096 in
example : tests check_b75d8a82e50c_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十五条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就绿化、卫生、治安等物业管理的有关事项提出意见建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会委员，并享有被选举权；（六）监督业主委员会的工作，对业主委员会的工作提出意见建议；（七）监督物业服务人履行物业服务合同，对物业服务人未履行的服务事项，要求其全面履行；（八）对物业共有部分、共用设施设备和相关场地使用情况享有知情权和监督权；（九）依法使用物业共有部分、共用设施设备；（十）监督物业共有部分、共用设施设备专项维修资金的管理和使用；（十一）要求其他业主、物业使用人停止侵害共同利益的行为；（十二）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_6ce3c5d2fad8_15 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .candidate, ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就绿化、卫生、治安等物业管理的有关事项提出意见建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主委员会的工作，对业主委员会的工作提出意见建议", "监督物业服务人履行物业服务合同，对物业服务人未履行的服务事项，要求其全面履行", "对物业共有部分、共用设施设备和相关场地使用情况享有知情权和监督权", "依法使用物业共有部分、共用设施设备", "监督物业共有部分、共用设施设备专项维修资金的管理和使用", "要求其他业主、物业使用人停止侵害共同利益的行为", "法律、法规规定的其他权利"]⟩
theorem rule_6ce3c5d2fad8_15 (e : Evidence) :
    confirmed check_6ce3c5d2fad8_15 e = true ↔ e.sameCase = true ∧ e.common check_6ce3c5d2fad8_15.head = .yes ∧
      (∃ s ∈ check_6ce3c5d2fad8_15.items, matched check_6ce3c5d2fad8_15 e s = true) ∧
      (requiresAll check_6ce3c5d2fad8_15.mode = true → ∀ s ∈ check_6ce3c5d2fad8_15.items, accounted check_6ce3c5d2fad8_15 e s = true) :=
  confirmed_iff check_6ce3c5d2fad8_15 e
set_option maxRecDepth 4096 in
example : tests check_6ce3c5d2fad8_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第二十六条（节选）　管理规约应当对下列主要事项作出规定：（一）物业的使用、维护、管理；（二）专项维修资金的筹集、管理和使用；（三）物业共有部分的经营与收益分配；（四）业主共同利益的维护；（五）业主共同管理权的行使；（六）业主应当履行的义务；（七）违反管理规约应当承担的责任。
连续编号分项核对·列举事项的分项归属
-/
def check_6ce3c5d2fad8_26 : Rule :=
  ⟨"管理规约应当对下列主要事项作出规定：", .candidate, ["物业的使用、维护、管理", "专项维修资金的筹集、管理和使用", "物业共有部分的经营与收益分配", "业主共同利益的维护", "业主共同管理权的行使", "业主应当履行的义务", "违反管理规约应当承担的责任"]⟩
theorem rule_6ce3c5d2fad8_26 (e : Evidence) :
    confirmed check_6ce3c5d2fad8_26 e = true ↔ e.sameCase = true ∧ e.common check_6ce3c5d2fad8_26.head = .yes ∧
      (∃ s ∈ check_6ce3c5d2fad8_26.items, matched check_6ce3c5d2fad8_26 e s = true) ∧
      (requiresAll check_6ce3c5d2fad8_26.mode = true → ∀ s ∈ check_6ce3c5d2fad8_26.items, accounted check_6ce3c5d2fad8_26 e s = true) :=
  confirmed_iff check_6ce3c5d2fad8_26 e
set_option maxRecDepth 4096 in
example : tests check_6ce3c5d2fad8_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第二十七条（节选）　业主大会议事规则应当对下列主要事项作出规定：（一）业主大会名称；（二）业主委员会的职责；（三）业主委员会议事规则；（四）业主大会会议召开的形式、时间和议事方式;（五）业主投票权数的确定方法；（六）业主代表的产生方式；（七）业主大会会议的表决程序；（八）业主委员会委员、候补委员的资格、人数、任期和职务终止等；（九）业主委员会换届程序、业主委员会委员补选规则等；（十）业主大会、业主委员会工作经费的筹集、使用和管理；（十一）业主大会、业主委员会印章的使用和管理。
连续编号分项核对·列举事项的分项归属
-/
def check_6ce3c5d2fad8_27 : Rule :=
  ⟨"业主大会议事规则应当对下列主要事项作出规定：", .candidate, ["业主大会名称", "业主委员会的职责", "业主委员会议事规则", "业主大会会议召开的形式、时间和议事方式", "业主投票权数的确定方法", "业主代表的产生方式", "业主大会会议的表决程序", "业主委员会委员、候补委员的资格、人数、任期和职务终止等", "业主委员会换届程序、业主委员会委员补选规则等", "业主大会、业主委员会工作经费的筹集、使用和管理", "业主大会、业主委员会印章的使用和管理"]⟩
theorem rule_6ce3c5d2fad8_27 (e : Evidence) :
    confirmed check_6ce3c5d2fad8_27 e = true ↔ e.sameCase = true ∧ e.common check_6ce3c5d2fad8_27.head = .yes ∧
      (∃ s ∈ check_6ce3c5d2fad8_27.items, matched check_6ce3c5d2fad8_27 e s = true) ∧
      (requiresAll check_6ce3c5d2fad8_27.mode = true → ∀ s ∈ check_6ce3c5d2fad8_27.items, accounted check_6ce3c5d2fad8_27 e s = true) :=
  confirmed_iff check_6ce3c5d2fad8_27 e
set_option maxRecDepth 4096 in
example : tests check_6ce3c5d2fad8_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
