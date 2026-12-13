import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十一条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入市人民代表大会会议议程的各项议案、报告的修改意见；（二）不属于本行政区域事务或者本行政区域职权范围的；（三）涉及解决代表本人及其亲属个人问题的；（四）代表本人或者代转人民群众的申诉、控告和检举类来信的；（五）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（六）属于学术探讨、产品推介的；（七）没有实际内容的；（八）其他不应当作为代表建议、批评和意见提出的。
连续编号分项核对·列举事项的分项归属
-/
def check_f8b6c7fc22d6_11 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入市人民代表大会会议议程的各项议案、报告的修改意见", "不属于本行政区域事务或者本行政区域职权范围的", "涉及解决代表本人及其亲属个人问题的", "代表本人或者代转人民群众的申诉、控告和检举类来信的", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见提出的"]⟩
theorem rule_f8b6c7fc22d6_11 (e : Evidence) :
    confirmed check_f8b6c7fc22d6_11 e = true ↔ e.sameCase = true ∧ e.common check_f8b6c7fc22d6_11.head = .yes ∧
      (∃ s ∈ check_f8b6c7fc22d6_11.items, matched check_f8b6c7fc22d6_11 e s = true) ∧
      (requiresAll check_f8b6c7fc22d6_11.mode = true → ∀ s ∈ check_f8b6c7fc22d6_11.items, accounted check_f8b6c7fc22d6_11 e s = true) :=
  confirmed_iff check_f8b6c7fc22d6_11 e
set_option maxRecDepth 4096 in
example : tests check_f8b6c7fc22d6_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第七条（节选）　对下列使用某一固定海域从事排他性开发利用活动三个月以上的，实行有期限的海域使用证制度和有偿使用制度：（一）海岸与海洋工程（含围海、填海、码头、港池、海底管线、排污项目等）；（二）工业（含造船、修船、拆船、采矿等）；（三）旅游（含海上运动场、游乐场、娱乐场、餐宿场所等）；（四）渔业；（五）其他用海项目。
连续编号分项核对·列举事项的分项归属
-/
def check_f2cb1e6fbf80_7 : Rule :=
  ⟨"对下列使用某一固定海域从事排他性开发利用活动三个月以上的，实行有期限的海域使用证制度和有偿使用制度：", .candidate, ["海岸与海洋工程（含围海、填海、码头、港池、海底管线、排污项目等）", "工业（含造船、修船、拆船、采矿等）", "旅游（含海上运动场、游乐场、娱乐场、餐宿场所等）", "渔业", "其他用海项目"]⟩
theorem rule_f2cb1e6fbf80_7 (e : Evidence) :
    confirmed check_f2cb1e6fbf80_7 e = true ↔ e.sameCase = true ∧ e.common check_f2cb1e6fbf80_7.head = .yes ∧
      (∃ s ∈ check_f2cb1e6fbf80_7.items, matched check_f2cb1e6fbf80_7 e s = true) ∧
      (requiresAll check_f2cb1e6fbf80_7.mode = true → ∀ s ∈ check_f2cb1e6fbf80_7.items, accounted check_f2cb1e6fbf80_7 e s = true) :=
  confirmed_iff check_f2cb1e6fbf80_7 e
set_option maxRecDepth 4096 in
example : tests check_f2cb1e6fbf80_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第四条（节选）　严禁在本市下列区域开采砂、石、土资源，任何单位无权审批：（一）鼓浪屿岛和其他邻近小岛；（二）厦门本岛海滩、海岸；（三）具有保护价值的山岭；（四）已列入基本农田保护区规划的耕地；（五）水库、堤坝、水渠保护区，河道禁采区；（六）自然保护区，风景名胜保护区，水土流失极强度地区，绿化规划地区，文物保护单位的保护范围，地质灾害危险区，地质遗迹保护区；（七）其他法律、法规禁止开采的区域和市人民政府规定禁止开采的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_ec0c86a69adf_4 : Rule :=
  ⟨"严禁在本市下列区域开采砂、石、土资源，任何单位无权审批：", .prohibited, ["鼓浪屿岛和其他邻近小岛", "厦门本岛海滩、海岸", "具有保护价值的山岭", "已列入基本农田保护区规划的耕地", "水库、堤坝、水渠保护区，河道禁采区", "自然保护区，风景名胜保护区，水土流失极强度地区，绿化规划地区，文物保护单位的保护范围，地质灾害危险区，地质遗迹保护区", "其他法律、法规禁止开采的区域和市人民政府规定禁止开采的区域"]⟩
theorem rule_ec0c86a69adf_4 (e : Evidence) :
    confirmed check_ec0c86a69adf_4 e = true ↔ e.sameCase = true ∧ e.common check_ec0c86a69adf_4.head = .yes ∧
      (∃ s ∈ check_ec0c86a69adf_4.items, matched check_ec0c86a69adf_4 e s = true) ∧
      (requiresAll check_ec0c86a69adf_4.mode = true → ∀ s ∈ check_ec0c86a69adf_4.items, accounted check_ec0c86a69adf_4 e s = true) :=
  confirmed_iff check_ec0c86a69adf_4 e
set_option maxRecDepth 4096 in
example : tests check_ec0c86a69adf_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十一条（节选）　社会保障性住房建设资金按下列渠道筹集：（一）年度公共财政预算安排的专项建设资金；（二）提取贷款风险准备金和管理费用后的住房公积金增值收益余额；（三）国有土地使用权出让收入中提取一定比例的资金；（四）中央和省级财政预算安排的社会保障性住房专项建设补助资金；（五）社会保障性住房建设融资款；（六）其他方式筹集的资金。
连续编号分项核对·列举事项的分项归属
-/
def check_8714938a5e45_11 : Rule :=
  ⟨"社会保障性住房建设资金按下列渠道筹集：", .candidate, ["年度公共财政预算安排的专项建设资金", "提取贷款风险准备金和管理费用后的住房公积金增值收益余额", "国有土地使用权出让收入中提取一定比例的资金", "中央和省级财政预算安排的社会保障性住房专项建设补助资金", "社会保障性住房建设融资款", "其他方式筹集的资金"]⟩
theorem rule_8714938a5e45_11 (e : Evidence) :
    confirmed check_8714938a5e45_11 e = true ↔ e.sameCase = true ∧ e.common check_8714938a5e45_11.head = .yes ∧
      (∃ s ∈ check_8714938a5e45_11.items, matched check_8714938a5e45_11 e s = true) ∧
      (requiresAll check_8714938a5e45_11.mode = true → ∀ s ∈ check_8714938a5e45_11.items, accounted check_8714938a5e45_11 e s = true) :=
  confirmed_iff check_8714938a5e45_11 e
set_option maxRecDepth 4096 in
example : tests check_8714938a5e45_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第三十二条（节选）　鼓励用能单位和个人实施下列节能措施：（一）推广热电联产、集中供热，发展热能梯级利用技术，热、电、冷联产技术，提高热能综合利用率；（二）采用高效节能电动机、风机、泵类设备，实施电机系统节能改造；（三）采用高效节电照明产品、照明系统和新型节电光源；（四）采用洁净煤燃烧技术及替代石油技术；（五）采用技术成熟、效益显著的先进节能技术、工艺、设备、材料、产品和先进管理方式；（六）使用太阳能、地源能、风能、海洋能、生物质能等新能源、清洁能源和可再生能源。
连续编号分项核对·列举事项的分项归属
-/
def check_ea9fad361c4a_32 : Rule :=
  ⟨"鼓励用能单位和个人实施下列节能措施：", .candidate, ["推广热电联产、集中供热，发展热能梯级利用技术，热、电、冷联产技术，提高热能综合利用率", "采用高效节能电动机、风机、泵类设备，实施电机系统节能改造", "采用高效节电照明产品、照明系统和新型节电光源", "采用洁净煤燃烧技术及替代石油技术", "采用技术成熟、效益显著的先进节能技术、工艺、设备、材料、产品和先进管理方式", "使用太阳能、地源能、风能、海洋能、生物质能等新能源、清洁能源和可再生能源"]⟩
theorem rule_ea9fad361c4a_32 (e : Evidence) :
    confirmed check_ea9fad361c4a_32 e = true ↔ e.sameCase = true ∧ e.common check_ea9fad361c4a_32.head = .yes ∧
      (∃ s ∈ check_ea9fad361c4a_32.items, matched check_ea9fad361c4a_32 e s = true) ∧
      (requiresAll check_ea9fad361c4a_32.mode = true → ∀ s ∈ check_ea9fad361c4a_32.items, accounted check_ea9fad361c4a_32 e s = true) :=
  confirmed_iff check_ea9fad361c4a_32 e
set_option maxRecDepth 4096 in
example : tests check_ea9fad361c4a_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
