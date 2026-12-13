import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三条（节选）　下列不动产权利，依照国家和本条例规定办理登记：（一）集体土地所有权；（二）房屋等建筑物、构筑物所有权；（三）森林、林木所有权；（四）耕地、林地、草地、水域、滩涂等土地承包经营权；（五）建设用地使用权；（六）宅基地使用权；（七）海域使用权、无居民海岛使用权；（八）地役权；（九）抵押权；（十）法律规定需要登记的其他不动产权利。
连续编号分项核对·列举事项的分项归属
-/
def check_4b6702646b86_3 : Rule :=
  ⟨"下列不动产权利，依照国家和本条例规定办理登记：", .candidate, ["集体土地所有权", "房屋等建筑物、构筑物所有权", "森林、林木所有权", "耕地、林地、草地、水域、滩涂等土地承包经营权", "建设用地使用权", "宅基地使用权", "海域使用权、无居民海岛使用权", "地役权", "抵押权", "法律规定需要登记的其他不动产权利"]⟩
theorem rule_4b6702646b86_3 (e : Evidence) :
    confirmed check_4b6702646b86_3 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_3.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_3.items, matched check_4b6702646b86_3 e s = true) ∧
      (requiresAll check_4b6702646b86_3.mode = true → ∀ s ∈ check_4b6702646b86_3.items, accounted check_4b6702646b86_3 e s = true) :=
  confirmed_iff check_4b6702646b86_3 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十三条（节选）　不动产登记机构收到不动产登记申请材料，应当进行查验或者询问，并分别按照下列情况办理：（一）属于登记职责范围，申请材料齐全、符合法定形式，或者申请人按照要求提交全部补正申请材料的，应当受理并书面告知申请人；（二）申请材料存在可以当场更正的错误的，应当告知申请人当场更正，申请人当场更正后，应当受理并书面告知申请人；（三）申请材料不齐全或者不符合法定形式的，应当当场书面告知申请人不予受理并一次性告知需要补正的全部内容；（四）申请登记的不动产不属于本机构登记范围的，应当当场书面告知申请人不予受理并告知申请人向有登记权的机构申请。
连续编号分项核对·列举事项的分项归属
-/
def check_4b6702646b86_23 : Rule :=
  ⟨"不动产登记机构收到不动产登记申请材料，应当进行查验或者询问，并分别按照下列情况办理：", .candidate, ["属于登记职责范围，申请材料齐全、符合法定形式，或者申请人按照要求提交全部补正申请材料的，应当受理并书面告知申请人", "申请材料存在可以当场更正的错误的，应当告知申请人当场更正，申请人当场更正后，应当受理并书面告知申请人", "申请材料不齐全或者不符合法定形式的，应当当场书面告知申请人不予受理并一次性告知需要补正的全部内容", "申请登记的不动产不属于本机构登记范围的，应当当场书面告知申请人不予受理并告知申请人向有登记权的机构申请"]⟩
theorem rule_4b6702646b86_23 (e : Evidence) :
    confirmed check_4b6702646b86_23 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_23.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_23.items, matched check_4b6702646b86_23 e s = true) ∧
      (requiresAll check_4b6702646b86_23.mode = true → ∀ s ∈ check_4b6702646b86_23.items, accounted check_4b6702646b86_23 e s = true) :=
  confirmed_iff check_4b6702646b86_23 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十三条（节选）　集体土地所有权登记，依照下列规定提出申请：（一）土地属于村农民集体所有的，由村集体经济组织申请，没有集体经济组织的，由村民委员会代为申请；（二）土地分别属于村内两个以上农民集体所有的，由村内各集体经济组织申请，没有集体经济组织的，由村民小组代为申请；（三）土地属于乡（镇）农民集体所有的，由乡（镇）集体经济组织申请；没有乡（镇）集体经济组织的，由乡镇人民政府代为申请。
连续编号分项核对·列举事项的分项归属
-/
def check_4b6702646b86_33 : Rule :=
  ⟨"集体土地所有权登记，依照下列规定提出申请：", .candidate, ["土地属于村农民集体所有的，由村集体经济组织申请，没有集体经济组织的，由村民委员会代为申请", "土地分别属于村内两个以上农民集体所有的，由村内各集体经济组织申请，没有集体经济组织的，由村民小组代为申请", "土地属于乡（镇）农民集体所有的，由乡（镇）集体经济组织申请；没有乡（镇）集体经济组织的，由乡镇人民政府代为申请"]⟩
theorem rule_4b6702646b86_33 (e : Evidence) :
    confirmed check_4b6702646b86_33 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_33.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_33.items, matched check_4b6702646b86_33 e s = true) ∧
      (requiresAll check_4b6702646b86_33.mode = true → ∀ s ∈ check_4b6702646b86_33.items, accounted check_4b6702646b86_33 e s = true) :=
  confirmed_iff check_4b6702646b86_33 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十四条（节选）　申请集体土地所有权首次登记的，应当提交下列材料：（一）土地权属来源材料；（二）权籍调查表、宗地图以及宗地界址点坐标；（三）其他必要材料。
连续编号分项核对·列举事项的分项归属
-/
def check_4b6702646b86_34 : Rule :=
  ⟨"申请集体土地所有权首次登记的，应当提交下列材料：", .candidate, ["土地权属来源材料", "权籍调查表、宗地图以及宗地界址点坐标", "其他必要材料"]⟩
theorem rule_4b6702646b86_34 (e : Evidence) :
    confirmed check_4b6702646b86_34 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_34.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_34.items, matched check_4b6702646b86_34 e s = true) ∧
      (requiresAll check_4b6702646b86_34.mode = true → ∀ s ∈ check_4b6702646b86_34.items, accounted check_4b6702646b86_34 e s = true) :=
  confirmed_iff check_4b6702646b86_34 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十七条（节选）　以下列财产进行抵押的，可以申请办理不动产抵押权登记：（一）建设用地使用权；（二）建筑物和其他土地附着物；（三）海域使用权及海域上的建筑物、构筑物；（四）以家庭承包方式取得的土地经营权，通过承包地流转取得流转期限为五年以上的土地经营权，以及以招标、拍卖、公开协商等方式取得的不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地的土地经营权；（五）正在建造的建筑物；（六）法律、行政法规未禁止抵押的其他不动产。
连续编号分项核对·列举事项的分项归属
-/
def check_4b6702646b86_67 : Rule :=
  ⟨"以下列财产进行抵押的，可以申请办理不动产抵押权登记：", .candidate, ["建设用地使用权", "建筑物和其他土地附着物", "海域使用权及海域上的建筑物、构筑物", "以家庭承包方式取得的土地经营权，通过承包地流转取得流转期限为五年以上的土地经营权，以及以招标、拍卖、公开协商等方式取得的不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地的土地经营权", "正在建造的建筑物", "法律、行政法规未禁止抵押的其他不动产"]⟩
theorem rule_4b6702646b86_67 (e : Evidence) :
    confirmed check_4b6702646b86_67 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_67.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_67.items, matched check_4b6702646b86_67 e s = true) ∧
      (requiresAll check_4b6702646b86_67.mode = true → ∀ s ∈ check_4b6702646b86_67.items, accounted check_4b6702646b86_67 e s = true) :=
  confirmed_iff check_4b6702646b86_67 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_67 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第七十八条（节选）　债权人转让部分债权，当事人约定最高额抵押权随同部分债权的转让而转移的，应当分别申请下列登记：（一）当事人约定原抵押权人与受让人共同享有最高额抵押权的，应当申请最高额抵押权的转移登记；（二）当事人约定受让人享有一般抵押权、原抵押权人就扣减已转移的债权数额后继续享有最高额抵押权的，应当申请一般抵押权的首次登记以及最高额抵押权的变更登记；（三）当事人约定原抵押权人不再享有最高额抵押权的，应当一并申请最高额抵押权确定登记以及一般抵押权转移登记。
连续编号分项核对·列举事项的分项归属
-/
def check_4b6702646b86_78 : Rule :=
  ⟨"债权人转让部分债权，当事人约定最高额抵押权随同部分债权的转让而转移的，应当分别申请下列登记：", .candidate, ["当事人约定原抵押权人与受让人共同享有最高额抵押权的，应当申请最高额抵押权的转移登记", "当事人约定受让人享有一般抵押权、原抵押权人就扣减已转移的债权数额后继续享有最高额抵押权的，应当申请一般抵押权的首次登记以及最高额抵押权的变更登记", "当事人约定原抵押权人不再享有最高额抵押权的，应当一并申请最高额抵押权确定登记以及一般抵押权转移登记"]⟩
theorem rule_4b6702646b86_78 (e : Evidence) :
    confirmed check_4b6702646b86_78 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_78.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_78.items, matched check_4b6702646b86_78 e s = true) ∧
      (requiresAll check_4b6702646b86_78.mode = true → ∀ s ∈ check_4b6702646b86_78.items, accounted check_4b6702646b86_78 e s = true) :=
  confirmed_iff check_4b6702646b86_78 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_78 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十一条（节选）　人民法院要求不动产登记机构办理查封登记的，应当提交下列材料：（一）人民法院工作人员的工作证或者执行公务证；（二）裁定书和协助执行通知书；（三）其他必要材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_4b6702646b86_91 : Rule :=
  ⟨"人民法院要求不动产登记机构办理查封登记的，应当提交下列材料：", .duty, ["人民法院工作人员的工作证或者执行公务证", "裁定书和协助执行通知书", "其他必要材料"]⟩
theorem rule_4b6702646b86_91 (e : Evidence) :
    confirmed check_4b6702646b86_91 e = true ↔ e.sameCase = true ∧ e.common check_4b6702646b86_91.head = .yes ∧
      (∃ s ∈ check_4b6702646b86_91.items, matched check_4b6702646b86_91 e s = true) ∧
      (requiresAll check_4b6702646b86_91.mode = true → ∀ s ∈ check_4b6702646b86_91.items, accounted check_4b6702646b86_91 e s = true) :=
  confirmed_iff check_4b6702646b86_91 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_91 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第六十六条（节选）　开展法律、行政法规规定的与中医药有关的下列活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参与：（一）科研课题立项、评奖；（二）专业技术职称资格评审；（三）医疗事故技术鉴定，医疗损害鉴定；（四）属于评审、评估和鉴定的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_ce5961234a58_66 : Rule :=
  ⟨"开展法律、行政法规规定的与中医药有关的下列活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参与：", .candidate, ["科研课题立项、评奖", "专业技术职称资格评审", "医疗事故技术鉴定，医疗损害鉴定", "属于评审、评估和鉴定的其他活动"]⟩
theorem rule_ce5961234a58_66 (e : Evidence) :
    confirmed check_ce5961234a58_66 e = true ↔ e.sameCase = true ∧ e.common check_ce5961234a58_66.head = .yes ∧
      (∃ s ∈ check_ce5961234a58_66.items, matched check_ce5961234a58_66 e s = true) ∧
      (requiresAll check_ce5961234a58_66.mode = true → ∀ s ∈ check_ce5961234a58_66.items, accounted check_ce5961234a58_66 e s = true) :=
  confirmed_iff check_ce5961234a58_66 e
set_option maxRecDepth 4096 in
example : tests check_ce5961234a58_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十八条（节选）　本条例下列用语的含义为：（一）中小学生，是指在国家或者社会力量依法举办的全日制的小学、初级中学、高级中学、各类中等职业学校就读的受教育者和在其他学校全日制就读的中等教育阶段的受教育者；（二）教职员工，是指校长、教师以及学校的其他职工；（三）学校的举办者，是指举办学校的人民政府、行业主管部门和民办学校的出资人；（四）教育教学活动期间，是指在校内与教育教学相关的活动期间，寄宿制学生住宿期间，以及学校组织安排的校外活动期间；（五）人身伤害，是指死亡，肢体残疾，组织器官、精神功能障碍，以及其他影响人身健康的损伤；（六）重大学生伤害事故，是指发生学生死亡一人以上，或者重伤两人以上，以及三人以上集体性受伤害事件。
连续编号分项核对·列举事项的分项归属
-/
def check_14effadbe613_38 : Rule :=
  ⟨"本条例下列用语的含义为：", .candidate, ["中小学生，是指在国家或者社会力量依法举办的全日制的小学、初级中学、高级中学、各类中等职业学校就读的受教育者和在其他学校全日制就读的中等教育阶段的受教育者", "教职员工，是指校长、教师以及学校的其他职工", "学校的举办者，是指举办学校的人民政府、行业主管部门和民办学校的出资人", "教育教学活动期间，是指在校内与教育教学相关的活动期间，寄宿制学生住宿期间，以及学校组织安排的校外活动期间", "人身伤害，是指死亡，肢体残疾，组织器官、精神功能障碍，以及其他影响人身健康的损伤", "重大学生伤害事故，是指发生学生死亡一人以上，或者重伤两人以上，以及三人以上集体性受伤害事件"]⟩
theorem rule_14effadbe613_38 (e : Evidence) :
    confirmed check_14effadbe613_38 e = true ↔ e.sameCase = true ∧ e.common check_14effadbe613_38.head = .yes ∧
      (∃ s ∈ check_14effadbe613_38.items, matched check_14effadbe613_38 e s = true) ∧
      (requiresAll check_14effadbe613_38.mode = true → ∀ s ∈ check_14effadbe613_38.items, accounted check_14effadbe613_38 e s = true) :=
  confirmed_iff check_14effadbe613_38 e
set_option maxRecDepth 4096 in
example : tests check_14effadbe613_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十一条（节选）　年初召开的乡镇人民代表大会会议，主要安排下列议程：（一）听取和审议乡镇人民政府的工作报告；（二）审查和批准本级预算和本级预算执行情况的报告；（三）听取和审议乡镇人民政府年度民生实事项目完成情况的报告，讨论决定当年民生实事项目；（四）听取和审议乡镇人民代表大会主席团的工作报告；（五）讨论决定乡镇区域内的经济、文化事业和公共事业的建设计划和项目；（六）听取和审议代表建议、批评和意见办理情况的报告；（七）其他。
连续编号分项核对·列举事项的分项归属
-/
def check_b2708d2804de_11 : Rule :=
  ⟨"年初召开的乡镇人民代表大会会议，主要安排下列议程：", .candidate, ["听取和审议乡镇人民政府的工作报告", "审查和批准本级预算和本级预算执行情况的报告", "听取和审议乡镇人民政府年度民生实事项目完成情况的报告，讨论决定当年民生实事项目", "听取和审议乡镇人民代表大会主席团的工作报告", "讨论决定乡镇区域内的经济、文化事业和公共事业的建设计划和项目", "听取和审议代表建议、批评和意见办理情况的报告", "其他"]⟩
theorem rule_b2708d2804de_11 (e : Evidence) :
    confirmed check_b2708d2804de_11 e = true ↔ e.sameCase = true ∧ e.common check_b2708d2804de_11.head = .yes ∧
      (∃ s ∈ check_b2708d2804de_11.items, matched check_b2708d2804de_11 e s = true) ∧
      (requiresAll check_b2708d2804de_11.mode = true → ∀ s ∈ check_b2708d2804de_11.items, accounted check_b2708d2804de_11 e s = true) :=
  confirmed_iff check_b2708d2804de_11 e
set_option maxRecDepth 4096 in
example : tests check_b2708d2804de_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十二条（节选）　年中召开的乡镇人民代表大会会议，根据实际情况安排下列议程：（一）听取和审议乡镇人民政府上半年经济和社会发展情况的报告；（二）听取和审议乡镇人民政府关于年度环境状况和环境保护目标完成情况的报告；（三）听取和审议民生实事项目实施进展情况的报告；（四）审查和批准本级预算的调整方案；（五）审查和批准本级决算；（六）其他。
连续编号分项核对·列举事项的分项归属
-/
def check_b2708d2804de_12 : Rule :=
  ⟨"年中召开的乡镇人民代表大会会议，根据实际情况安排下列议程：", .candidate, ["听取和审议乡镇人民政府上半年经济和社会发展情况的报告", "听取和审议乡镇人民政府关于年度环境状况和环境保护目标完成情况的报告", "听取和审议民生实事项目实施进展情况的报告", "审查和批准本级预算的调整方案", "审查和批准本级决算", "其他"]⟩
theorem rule_b2708d2804de_12 (e : Evidence) :
    confirmed check_b2708d2804de_12 e = true ↔ e.sameCase = true ∧ e.common check_b2708d2804de_12.head = .yes ∧
      (∃ s ∈ check_b2708d2804de_12.items, matched check_b2708d2804de_12 e s = true) ∧
      (requiresAll check_b2708d2804de_12.mode = true → ∀ s ∈ check_b2708d2804de_12.items, accounted check_b2708d2804de_12 e s = true) :=
  confirmed_iff check_b2708d2804de_12 e
set_option maxRecDepth 4096 in
example : tests check_b2708d2804de_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第四条（节选）　下列事项不应当作为代表议案提出：（一）中央国家机关职权范围内的事项；（二）地方行政机关、监察机关、审判机关和检察机关职权范围内的事项；（三）设区的市、县（市、区）人民代表大会及其常务委员会，乡镇人民代表大会职权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于省人民代表大会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c1245f747905_4 : Rule :=
  ⟨"下列事项不应当作为代表议案提出：", .candidate, ["中央国家机关职权范围内的事项", "地方行政机关、监察机关、审判机关和检察机关职权范围内的事项", "设区的市、县（市、区）人民代表大会及其常务委员会，乡镇人民代表大会职权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于省人民代表大会职权范围内的事项"]⟩
theorem rule_c1245f747905_4 (e : Evidence) :
    confirmed check_c1245f747905_4 e = true ↔ e.sameCase = true ∧ e.common check_c1245f747905_4.head = .yes ∧
      (∃ s ∈ check_c1245f747905_4.items, matched check_c1245f747905_4 e s = true) ∧
      (requiresAll check_c1245f747905_4.mode = true → ∀ s ∈ check_c1245f747905_4.items, accounted check_c1245f747905_4 e s = true) :=
  confirmed_iff check_c1245f747905_4 e
set_option maxRecDepth 4096 in
example : tests check_c1245f747905_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十二条（节选）　大会秘书处根据议案内容向主席团提出下列处理意见：（一）代表议案符合议案基本要求，且条件成熟的，建议列入本次大会会议议程；（二）代表议案符合议案基本要求，但必要性、可行性需要进一步研究的，建议交由省人民代表大会常务委员会或者专门委员会在大会闭会后审议；（三）代表议案不符合议案基本要求的，建议不作为代表议案处理。
连续编号分项核对·列举事项的分项归属
-/
def check_c1245f747905_12 : Rule :=
  ⟨"大会秘书处根据议案内容向主席团提出下列处理意见：", .candidate, ["代表议案符合议案基本要求，且条件成熟的，建议列入本次大会会议议程", "代表议案符合议案基本要求，但必要性、可行性需要进一步研究的，建议交由省人民代表大会常务委员会或者专门委员会在大会闭会后审议", "代表议案不符合议案基本要求的，建议不作为代表议案处理"]⟩
theorem rule_c1245f747905_12 (e : Evidence) :
    confirmed check_c1245f747905_12 e = true ↔ e.sameCase = true ∧ e.common check_c1245f747905_12.head = .yes ∧
      (∃ s ∈ check_c1245f747905_12.items, matched check_c1245f747905_12 e s = true) ∧
      (requiresAll check_c1245f747905_12.mode = true → ∀ s ∈ check_c1245f747905_12.items, accounted check_c1245f747905_12 e s = true) :=
  confirmed_iff check_c1245f747905_12 e
set_option maxRecDepth 4096 in
example : tests check_c1245f747905_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十二条（节选）　常务委员会举行会议时，下列人员应当列席会议：（一）省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人；（二）不是常务委员会委员的常务委员会副秘书长、各专门委员会和常务委员会工作机构负责人；（三）与会议议程相关的部门和单位负责人。
连续编号分项核对·列举事项的分项归属
-/
def check_4ed353778875_12 : Rule :=
  ⟨"常务委员会举行会议时，下列人员应当列席会议：", .candidate, ["省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人", "不是常务委员会委员的常务委员会副秘书长、各专门委员会和常务委员会工作机构负责人", "与会议议程相关的部门和单位负责人"]⟩
theorem rule_4ed353778875_12 (e : Evidence) :
    confirmed check_4ed353778875_12 e = true ↔ e.sameCase = true ∧ e.common check_4ed353778875_12.head = .yes ∧
      (∃ s ∈ check_4ed353778875_12.items, matched check_4ed353778875_12 e s = true) ∧
      (requiresAll check_4ed353778875_12.mode = true → ∀ s ∈ check_4ed353778875_12.items, accounted check_4ed353778875_12 e s = true) :=
  confirmed_iff check_4ed353778875_12 e
set_option maxRecDepth 4096 in
example : tests check_4ed353778875_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第七条（节选）　工业和信息化部门以及其他有关部门根据职责，对传统工艺美术品种和技艺采取下列保护措施：（一）搜集、整理有关资料，并建立档案；（二）征集、收藏优秀代表作品；（三）对其工艺技术秘密依法实施保密；（四）资助研究，培养人才；（五）对濒临失传的技艺进行发掘和抢救，对相关组织、个人按照规定给予扶持和帮助；（六）传统工艺美术品种和技艺自身特性所需的其他必要保护措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3a6dba065945_7 : Rule :=
  ⟨"工业和信息化部门以及其他有关部门根据职责，对传统工艺美术品种和技艺采取下列保护措施：", .candidate, ["搜集、整理有关资料，并建立档案", "征集、收藏优秀代表作品", "对其工艺技术秘密依法实施保密", "资助研究，培养人才", "对濒临失传的技艺进行发掘和抢救，对相关组织、个人按照规定给予扶持和帮助", "传统工艺美术品种和技艺自身特性所需的其他必要保护措施"]⟩
theorem rule_3a6dba065945_7 (e : Evidence) :
    confirmed check_3a6dba065945_7 e = true ↔ e.sameCase = true ∧ e.common check_3a6dba065945_7.head = .yes ∧
      (∃ s ∈ check_3a6dba065945_7.items, matched check_3a6dba065945_7 e s = true) ∧
      (requiresAll check_3a6dba065945_7.mode = true → ∀ s ∈ check_3a6dba065945_7.items, accounted check_3a6dba065945_7 e s = true) :=
  confirmed_iff check_3a6dba065945_7 e
set_option maxRecDepth 4096 in
example : tests check_3a6dba065945_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三十六条（节选）　下列相关事项实行一窗受理、集成办理：（一）商事主体设立登记、公章备案、发票申领等相关事项；（二）新生儿出生户口申报、医保参保、社保卡领取、生育保险待遇办理等相关事项；（三）婚姻登记、生育登记、常住户口迁移等相关事项；（四）房屋交易、不动产登记、住房公积金贷款、税费缴纳、常住户口迁移等相关事项；（五）其他能够实行一窗受理、集成办理的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7f9882335c0b_36 : Rule :=
  ⟨"下列相关事项实行一窗受理、集成办理：", .candidate, ["商事主体设立登记、公章备案、发票申领等相关事项", "新生儿出生户口申报、医保参保、社保卡领取、生育保险待遇办理等相关事项", "婚姻登记、生育登记、常住户口迁移等相关事项", "房屋交易、不动产登记、住房公积金贷款、税费缴纳、常住户口迁移等相关事项", "其他能够实行一窗受理、集成办理的事项"]⟩
theorem rule_7f9882335c0b_36 (e : Evidence) :
    confirmed check_7f9882335c0b_36 e = true ↔ e.sameCase = true ∧ e.common check_7f9882335c0b_36.head = .yes ∧
      (∃ s ∈ check_7f9882335c0b_36.items, matched check_7f9882335c0b_36 e s = true) ∧
      (requiresAll check_7f9882335c0b_36.mode = true → ∀ s ∈ check_7f9882335c0b_36.items, accounted check_7f9882335c0b_36 e s = true) :=
  confirmed_iff check_7f9882335c0b_36 e
set_option maxRecDepth 4096 in
example : tests check_7f9882335c0b_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第二条（节选）　本条例适用于本省行政区域内向公众开放、供公众聚集进行社会活动的下列公共场所：（一）歌舞、游艺等娱乐场所；（二）洗浴、按摩、美容美发和酒吧、茶座、棋牌、咖啡馆等服务场所；（三）影剧院、音乐厅等演出、放映场所和体育场馆；（四）游览、游乐场所；（五）大型集市贸易场所；（六）车站、码头、机场等旅客集散的公共交通场所；（七）法律、法规规定应当进行治安管理的其他公共场所。
连续编号分项核对·列举事项的分项归属
-/
def check_7932f6c1a851_2 : Rule :=
  ⟨"本条例适用于本省行政区域内向公众开放、供公众聚集进行社会活动的下列公共场所：", .candidate, ["歌舞、游艺等娱乐场所", "洗浴、按摩、美容美发和酒吧、茶座、棋牌、咖啡馆等服务场所", "影剧院、音乐厅等演出、放映场所和体育场馆", "游览、游乐场所", "大型集市贸易场所", "车站、码头、机场等旅客集散的公共交通场所", "法律、法规规定应当进行治安管理的其他公共场所"]⟩
theorem rule_7932f6c1a851_2 (e : Evidence) :
    confirmed check_7932f6c1a851_2 e = true ↔ e.sameCase = true ∧ e.common check_7932f6c1a851_2.head = .yes ∧
      (∃ s ∈ check_7932f6c1a851_2.items, matched check_7932f6c1a851_2 e s = true) ∧
      (requiresAll check_7932f6c1a851_2.mode = true → ∀ s ∈ check_7932f6c1a851_2.items, accounted check_7932f6c1a851_2 e s = true) :=
  confirmed_iff check_7932f6c1a851_2 e
set_option maxRecDepth 4096 in
example : tests check_7932f6c1a851_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第十二条（节选）　农业综合开发项目按照下列程序申报立项：（一）省或者设区的市农业综合开发主管部门发布项目申报指南；（二）申报主体向开发县农业综合开发主管部门提交申报材料，开发县农业综合开发主管部门向省或者设区的市农业综合开发主管部门上报申报材料；开发县人民政府作为申报主体的，直接向省农业综合开发主管部门提交申报材料；（三）设区的市、开发县农业综合开发主管部门按照管理权限对申报的项目开展实地考察；（四）省农业综合开发主管部门组织或者授权设区的市、开发县农业综合开发主管部门组织项目评审；（五）省、设区的市、开发县农业综合开发主管部门按规定对拟立项目进行公示；（六）省农业综合开发主管部门批复确定项目，或者授权设区的市、开发县农业综合开发主管部门批复确定项目；（七）国家农业综合开发项目报国家农业综合开发主管部门备案，设区的市、开发县农业综合开发主管部门批复确定的项目报省农业综合开发主管部门备案。
连续编号分项核对·列举事项的分项归属
-/
def check_10687ce7411d_12 : Rule :=
  ⟨"农业综合开发项目按照下列程序申报立项：", .candidate, ["省或者设区的市农业综合开发主管部门发布项目申报指南", "申报主体向开发县农业综合开发主管部门提交申报材料，开发县农业综合开发主管部门向省或者设区的市农业综合开发主管部门上报申报材料；开发县人民政府作为申报主体的，直接向省农业综合开发主管部门提交申报材料", "设区的市、开发县农业综合开发主管部门按照管理权限对申报的项目开展实地考察", "省农业综合开发主管部门组织或者授权设区的市、开发县农业综合开发主管部门组织项目评审", "省、设区的市、开发县农业综合开发主管部门按规定对拟立项目进行公示", "省农业综合开发主管部门批复确定项目，或者授权设区的市、开发县农业综合开发主管部门批复确定项目", "国家农业综合开发项目报国家农业综合开发主管部门备案，设区的市、开发县农业综合开发主管部门批复确定的项目报省农业综合开发主管部门备案"]⟩
theorem rule_10687ce7411d_12 (e : Evidence) :
    confirmed check_10687ce7411d_12 e = true ↔ e.sameCase = true ∧ e.common check_10687ce7411d_12.head = .yes ∧
      (∃ s ∈ check_10687ce7411d_12.items, matched check_10687ce7411d_12 e s = true) ∧
      (requiresAll check_10687ce7411d_12.mode = true → ∀ s ∈ check_10687ce7411d_12.items, accounted check_10687ce7411d_12 e s = true) :=
  confirmed_iff check_10687ce7411d_12 e
set_option maxRecDepth 4096 in
example : tests check_10687ce7411d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第九条（节选）　下列人员在集体经济组织按照国家和省人民政府的规定统一组织承包时，依法平等地行使承包土地的权利：（一）本集体经济组织内出生，且户口在本集体经济组织的人员；（二）因合法的婚姻、收养关系，户口迁入本集体经济组织的人员；（三）根据国家移民政策，户口迁入本集体经济组织的人员；（四）户口迁入本集体经济组织并实际居住，在原居住地未取得承包地，无稳定非农职业，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，接纳为本集体经济组织成员的人员；（五）原户口在本集体经济组织的现役义务兵、符合国家有关规定的士官以及高等院校、中等职业技术学校的在校学生；（六）原户口在本集体经济组织的服刑人员；（七）依照法律、法规和国家、省的规定，有权承包土地的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_39d80c234802_9 : Rule :=
  ⟨"下列人员在集体经济组织按照国家和省人民政府的规定统一组织承包时，依法平等地行使承包土地的权利：", .candidate, ["本集体经济组织内出生，且户口在本集体经济组织的人员", "因合法的婚姻、收养关系，户口迁入本集体经济组织的人员", "根据国家移民政策，户口迁入本集体经济组织的人员", "户口迁入本集体经济组织并实际居住，在原居住地未取得承包地，无稳定非农职业，经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意，接纳为本集体经济组织成员的人员", "原户口在本集体经济组织的现役义务兵、符合国家有关规定的士官以及高等院校、中等职业技术学校的在校学生", "原户口在本集体经济组织的服刑人员", "依照法律、法规和国家、省的规定，有权承包土地的其他人员"]⟩
theorem rule_39d80c234802_9 (e : Evidence) :
    confirmed check_39d80c234802_9 e = true ↔ e.sameCase = true ∧ e.common check_39d80c234802_9.head = .yes ∧
      (∃ s ∈ check_39d80c234802_9.items, matched check_39d80c234802_9 e s = true) ∧
      (requiresAll check_39d80c234802_9.mode = true → ∀ s ∈ check_39d80c234802_9.items, accounted check_39d80c234802_9 e s = true) :=
  confirmed_iff check_39d80c234802_9 e
set_option maxRecDepth 4096 in
example : tests check_39d80c234802_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十六条（节选）　已撤村建居且同时符合下列条件的农村集体经济组织，可以提交成员（代表）大会表决解散事宜：（一）本集体经济组织所有的土地全部被征收；（二）本集体经济组织成员全部纳入城镇居民社会保障体系；（三）农村社区全部划入城镇建成区，基本公共服务实现城乡一体化和均等化；（四）不能继续按照合作机制或者股份合作机制运行；（五）债权债务清理完毕；（六）有经成员（代表）大会通过的资产处置方案。
连续编号分项核对·列举事项的分项归属
-/
def check_59d375b99fa9_16 : Rule :=
  ⟨"已撤村建居且同时符合下列条件的农村集体经济组织，可以提交成员（代表）大会表决解散事宜：", .candidate, ["本集体经济组织所有的土地全部被征收", "本集体经济组织成员全部纳入城镇居民社会保障体系", "农村社区全部划入城镇建成区，基本公共服务实现城乡一体化和均等化", "不能继续按照合作机制或者股份合作机制运行", "债权债务清理完毕", "有经成员（代表）大会通过的资产处置方案"]⟩
theorem rule_59d375b99fa9_16 (e : Evidence) :
    confirmed check_59d375b99fa9_16 e = true ↔ e.sameCase = true ∧ e.common check_59d375b99fa9_16.head = .yes ∧
      (∃ s ∈ check_59d375b99fa9_16.items, matched check_59d375b99fa9_16 e s = true) ∧
      (requiresAll check_59d375b99fa9_16.mode = true → ∀ s ∈ check_59d375b99fa9_16.items, accounted check_59d375b99fa9_16 e s = true) :=
  confirmed_iff check_59d375b99fa9_16 e
set_option maxRecDepth 4096 in
example : tests check_59d375b99fa9_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十七条（节选）　下列事项，除本条例第二十四条规定的以外，常务委员会可以制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）《中华人民共和国立法法》第十一条所列只能制定法律的事项以外，国家尚未制定法律、行政法规的；（四）法律规定由常务委员会制定地方性法规的。
连续编号分项核对·列举事项的分项归属
-/
def check_b6c8d2f959a6_37 : Rule :=
  ⟨"下列事项，除本条例第二十四条规定的以外，常务委员会可以制定地方性法规：", .candidate, ["为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的", "属于地方性事务需要制定地方性法规的", "《中华人民共和国立法法》第十一条所列只能制定法律的事项以外，国家尚未制定法律、行政法规的", "法律规定由常务委员会制定地方性法规的"]⟩
theorem rule_b6c8d2f959a6_37 (e : Evidence) :
    confirmed check_b6c8d2f959a6_37 e = true ↔ e.sameCase = true ∧ e.common check_b6c8d2f959a6_37.head = .yes ∧
      (∃ s ∈ check_b6c8d2f959a6_37.items, matched check_b6c8d2f959a6_37 e s = true) ∧
      (requiresAll check_b6c8d2f959a6_37.mode = true → ∀ s ∈ check_b6c8d2f959a6_37.items, accounted check_b6c8d2f959a6_37 e s = true) :=
  confirmed_iff check_b6c8d2f959a6_37 e
set_option maxRecDepth 4096 in
example : tests check_b6c8d2f959a6_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十二条（节选）　用人单位违反本条例规定，有下列情形之一的，应当立即与劳动者补订书面劳动合同，并向劳动者每月支付二倍的工资：（一）招用企业停产放长假人员、未达到法定退休年龄的离岗休养人员以及其他协商保留劳动关系的不在岗人员，自用工之日起超过一个月不满一年未订立书面劳动合同的；（二）劳动合同期满继续留用劳动者工作，但自期满之日起超过一个月不满一年未与劳动者续订书面劳动合同的。
连续编号分项核对·择一事由的触发
-/
def check_8878110c6bcf_52 : Rule :=
  ⟨"用人单位违反本条例规定，有下列情形之一的，应当立即与劳动者补订书面劳动合同，并向劳动者每月支付二倍的工资：", .reason, ["招用企业停产放长假人员、未达到法定退休年龄的离岗休养人员以及其他协商保留劳动关系的不在岗人员，自用工之日起超过一个月不满一年未订立书面劳动合同的", "劳动合同期满继续留用劳动者工作，但自期满之日起超过一个月不满一年未与劳动者续订书面劳动合同的"]⟩
theorem rule_8878110c6bcf_52 (e : Evidence) :
    confirmed check_8878110c6bcf_52 e = true ↔ e.sameCase = true ∧ e.common check_8878110c6bcf_52.head = .yes ∧
      (∃ s ∈ check_8878110c6bcf_52.items, matched check_8878110c6bcf_52 e s = true) ∧
      (requiresAll check_8878110c6bcf_52.mode = true → ∀ s ∈ check_8878110c6bcf_52.items, accounted check_8878110c6bcf_52 e s = true) :=
  confirmed_iff check_8878110c6bcf_52 e
set_option maxRecDepth 4096 in
example : tests check_8878110c6bcf_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第六十二条（节选）　医疗保障等行政部门实施监督检查可以采取下列措施：（一）进入现场检查；（二）询问有关人员；（三）要求被检查对象提供与检查事项相关的文件资料，并且作出解释和说明；（四）采取记录、录音、录像、照相或者复制等方式收集有关情况和资料；（五）对可能被转移、隐匿或者灭失的资料等予以封存；（六）聘请符合条件的会计师事务所等第三方机构和专业人员协助开展检查；（七）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_270edf5e71bd_62 : Rule :=
  ⟨"医疗保障等行政部门实施监督检查可以采取下列措施：", .candidate, ["进入现场检查", "询问有关人员", "要求被检查对象提供与检查事项相关的文件资料，并且作出解释和说明", "采取记录、录音、录像、照相或者复制等方式收集有关情况和资料", "对可能被转移、隐匿或者灭失的资料等予以封存", "聘请符合条件的会计师事务所等第三方机构和专业人员协助开展检查", "法律、法规规定的其他措施"]⟩
theorem rule_270edf5e71bd_62 (e : Evidence) :
    confirmed check_270edf5e71bd_62 e = true ↔ e.sameCase = true ∧ e.common check_270edf5e71bd_62.head = .yes ∧
      (∃ s ∈ check_270edf5e71bd_62.items, matched check_270edf5e71bd_62 e s = true) ∧
      (requiresAll check_270edf5e71bd_62.mode = true → ∀ s ∈ check_270edf5e71bd_62.items, accounted check_270edf5e71bd_62 e s = true) :=
  confirmed_iff check_270edf5e71bd_62 e
set_option maxRecDepth 4096 in
example : tests check_270edf5e71bd_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十四条（节选）　医疗纠纷发生后，医疗机构应当按照下列规定采取初步处置措施：（一）安排处理医疗纠纷的工作人员接待患方，听取意见；（二）告知患方处理医疗纠纷的途径；（三）根据需要组织专家讨论并及时将讨论意见告知患方；（四）按照规定与患方共同对疑似引起不良后果的现场实物及死亡病例讨论记录、疑难病例讨论记录、会诊意见、病程记录等病历资料进行封存和启封，妥善保管封存的实物及病历资料；（五）不能确定患者死因、责任或者医患双方对死因、责任有异议的，告知患方可以通过尸检、医疗损害鉴定、医疗事故技术鉴定明确死因、责任。
连续编号分项核对·列举事项的分项归属
-/
def check_140d761491b5_24 : Rule :=
  ⟨"医疗纠纷发生后，医疗机构应当按照下列规定采取初步处置措施：", .candidate, ["安排处理医疗纠纷的工作人员接待患方，听取意见", "告知患方处理医疗纠纷的途径", "根据需要组织专家讨论并及时将讨论意见告知患方", "按照规定与患方共同对疑似引起不良后果的现场实物及死亡病例讨论记录、疑难病例讨论记录、会诊意见、病程记录等病历资料进行封存和启封，妥善保管封存的实物及病历资料", "不能确定患者死因、责任或者医患双方对死因、责任有异议的，告知患方可以通过尸检、医疗损害鉴定、医疗事故技术鉴定明确死因、责任"]⟩
theorem rule_140d761491b5_24 (e : Evidence) :
    confirmed check_140d761491b5_24 e = true ↔ e.sameCase = true ∧ e.common check_140d761491b5_24.head = .yes ∧
      (∃ s ∈ check_140d761491b5_24.items, matched check_140d761491b5_24 e s = true) ∧
      (requiresAll check_140d761491b5_24.mode = true → ∀ s ∈ check_140d761491b5_24.items, accounted check_140d761491b5_24 e s = true) :=
  confirmed_iff check_140d761491b5_24 e
set_option maxRecDepth 4096 in
example : tests check_140d761491b5_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十八条（节选）　公安机关接到报警后应当按照下列规定处置：（一）立即组织警力赶赴现场；（二）开展教育疏导，制止过激行为，维护现场秩序；（三）对扰乱医疗秩序，经劝说、警告无效的，依法采取强制措施并将涉嫌违法犯罪的人员带离现场调查处理；（四）对故意伤害医务人员或者非法限制医务人员人身自由的，应当及时制止，依法予以治安管理处罚或者追究刑事责任；（五）依法查处其他违法犯罪行为。
连续编号分项核对·列举事项的分项归属
-/
def check_140d761491b5_28 : Rule :=
  ⟨"公安机关接到报警后应当按照下列规定处置：", .candidate, ["立即组织警力赶赴现场", "开展教育疏导，制止过激行为，维护现场秩序", "对扰乱医疗秩序，经劝说、警告无效的，依法采取强制措施并将涉嫌违法犯罪的人员带离现场调查处理", "对故意伤害医务人员或者非法限制医务人员人身自由的，应当及时制止，依法予以治安管理处罚或者追究刑事责任", "依法查处其他违法犯罪行为"]⟩
theorem rule_140d761491b5_28 (e : Evidence) :
    confirmed check_140d761491b5_28 e = true ↔ e.sameCase = true ∧ e.common check_140d761491b5_28.head = .yes ∧
      (∃ s ∈ check_140d761491b5_28.items, matched check_140d761491b5_28 e s = true) ∧
      (requiresAll check_140d761491b5_28.mode = true → ∀ s ∈ check_140d761491b5_28.items, accounted check_140d761491b5_28 e s = true) :=
  confirmed_iff check_140d761491b5_28 e
set_option maxRecDepth 4096 in
example : tests check_140d761491b5_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第三十四条（节选）　患者在诊疗活动中受到损害，患方认为医疗机构及其医务人员有过错，要求医疗机构承担赔偿责任的，可以选择下列途径解决：（一）与医疗机构自行协商；（二）申请医疗纠纷人民调解委员会调解；（三）向人民法院提起诉讼；（四）法律、行政法规规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_140d761491b5_34 : Rule :=
  ⟨"患者在诊疗活动中受到损害，患方认为医疗机构及其医务人员有过错，要求医疗机构承担赔偿责任的，可以选择下列途径解决：", .candidate, ["与医疗机构自行协商", "申请医疗纠纷人民调解委员会调解", "向人民法院提起诉讼", "法律、行政法规规定的其他途径"]⟩
theorem rule_140d761491b5_34 (e : Evidence) :
    confirmed check_140d761491b5_34 e = true ↔ e.sameCase = true ∧ e.common check_140d761491b5_34.head = .yes ∧
      (∃ s ∈ check_140d761491b5_34.items, matched check_140d761491b5_34 e s = true) ∧
      (requiresAll check_140d761491b5_34.mode = true → ∀ s ∈ check_140d761491b5_34.items, accounted check_140d761491b5_34 e s = true) :=
  confirmed_iff check_140d761491b5_34 e
set_option maxRecDepth 4096 in
example : tests check_140d761491b5_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第五十四条（节选）　推行医疗风险互助金制度的，按照下列规定执行：（一）卫生健康行政部门研究拟订医疗风险互助金制度方案和医疗风险互助金缴纳、使用和管理办法，征求有关部门和医疗机构意见，并经专家论证后，提请本级人民政府决定；（二）医疗风险互助金由人民政府指定的医院协会或者其他专业组织（以下统称互助金管理机构）管理；（三）医疗风险互助金按照以支定收、收支平衡、保障适度、属地管理的原则，实行专户储存、专款专用，不得挪作他用；（四）卫生健康行政部门对医疗风险互助金缴纳、使用和管理进行监督；（五）审计机关依法对医疗风险互助金的财务收支定期进行审计监督；（六）医疗机构应当按照医疗风险互助金缴纳、使用和管理办法，向互助金管理机构缴纳互助金，互助金按照规定计入成本。
连续编号分项核对·列举事项的分项归属
-/
def check_140d761491b5_54 : Rule :=
  ⟨"推行医疗风险互助金制度的，按照下列规定执行：", .candidate, ["卫生健康行政部门研究拟订医疗风险互助金制度方案和医疗风险互助金缴纳、使用和管理办法，征求有关部门和医疗机构意见，并经专家论证后，提请本级人民政府决定", "医疗风险互助金由人民政府指定的医院协会或者其他专业组织（以下统称互助金管理机构）管理", "医疗风险互助金按照以支定收、收支平衡、保障适度、属地管理的原则，实行专户储存、专款专用，不得挪作他用", "卫生健康行政部门对医疗风险互助金缴纳、使用和管理进行监督", "审计机关依法对医疗风险互助金的财务收支定期进行审计监督", "医疗机构应当按照医疗风险互助金缴纳、使用和管理办法，向互助金管理机构缴纳互助金，互助金按照规定计入成本"]⟩
theorem rule_140d761491b5_54 (e : Evidence) :
    confirmed check_140d761491b5_54 e = true ↔ e.sameCase = true ∧ e.common check_140d761491b5_54.head = .yes ∧
      (∃ s ∈ check_140d761491b5_54.items, matched check_140d761491b5_54 e s = true) ∧
      (requiresAll check_140d761491b5_54.mode = true → ∀ s ∈ check_140d761491b5_54.items, accounted check_140d761491b5_54 e s = true) :=
  confirmed_iff check_140d761491b5_54 e
set_option maxRecDepth 4096 in
example : tests check_140d761491b5_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第八条（节选）　下列领域可以编制专项规划：（一）农业、水利、能源、交通、信息等基础设施建设；（二）土地、矿产、海洋、森林、湿地、水、资本、人才、数据等重要要素资源的开发利用保护和优化配置；（三）污染防治、生态保护等生态文明建设；（四）安全生产、应急管理、防灾减灾；（五）科技、教育、文化和旅游、住房和城乡建设、体育、卫生、养老、托育、社会保障、重点群体发展等社会建设和公共服务；（六）新型城镇化发展、区域协调发展和乡村振兴；（七）人口发展；（八）产业发展和结构调整；（九）法治建设和社会治理；（十）体制改革和对外开放；（十一）法律、法规规定和县级以上地方人民政府确定的其他领域。
连续编号分项核对·列举事项的分项归属
-/
def check_e55bd150b552_8 : Rule :=
  ⟨"下列领域可以编制专项规划：", .candidate, ["农业、水利、能源、交通、信息等基础设施建设", "土地、矿产、海洋、森林、湿地、水、资本、人才、数据等重要要素资源的开发利用保护和优化配置", "污染防治、生态保护等生态文明建设", "安全生产、应急管理、防灾减灾", "科技、教育、文化和旅游、住房和城乡建设、体育、卫生、养老、托育、社会保障、重点群体发展等社会建设和公共服务", "新型城镇化发展、区域协调发展和乡村振兴", "人口发展", "产业发展和结构调整", "法治建设和社会治理", "体制改革和对外开放", "法律、法规规定和县级以上地方人民政府确定的其他领域"]⟩
theorem rule_e55bd150b552_8 (e : Evidence) :
    confirmed check_e55bd150b552_8 e = true ↔ e.sameCase = true ∧ e.common check_e55bd150b552_8.head = .yes ∧
      (∃ s ∈ check_e55bd150b552_8.items, matched check_e55bd150b552_8 e s = true) ∧
      (requiresAll check_e55bd150b552_8.mode = true → ∀ s ∈ check_e55bd150b552_8.items, accounted check_e55bd150b552_8 e s = true) :=
  confirmed_iff check_e55bd150b552_8 e
set_option maxRecDepth 4096 in
example : tests check_e55bd150b552_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第三十九条（节选）　制定机关未按照书面审查意见或者处理计划对规范性文件予以修改、废止的，由备案审查工作机构向本级人民代表大会常务委员会主任会议报告，建议主任会议提出下列议案，提请常务委员会会议审议决定：（一）确认有关规范性文件不合法或者明显不适当，要求制定机关限期修改或者废止；（二）依法予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_9e5d8d8cfb92_39 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划对规范性文件予以修改、废止的，由备案审查工作机构向本级人民代表大会常务委员会主任会议报告，建议主任会议提出下列议案，提请常务委员会会议审议决定：", .candidate, ["确认有关规范性文件不合法或者明显不适当，要求制定机关限期修改或者废止", "依法予以撤销"]⟩
theorem rule_9e5d8d8cfb92_39 (e : Evidence) :
    confirmed check_9e5d8d8cfb92_39 e = true ↔ e.sameCase = true ∧ e.common check_9e5d8d8cfb92_39.head = .yes ∧
      (∃ s ∈ check_9e5d8d8cfb92_39.items, matched check_9e5d8d8cfb92_39 e s = true) ∧
      (requiresAll check_9e5d8d8cfb92_39.mode = true → ∀ s ∈ check_9e5d8d8cfb92_39.items, accounted check_9e5d8d8cfb92_39 e s = true) :=
  confirmed_iff check_9e5d8d8cfb92_39 e
set_option maxRecDepth 4096 in
example : tests check_9e5d8d8cfb92_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第三条（节选）　本条例所称地名包括：（一）丘陵山地、河流、湖泊、海湾、岛屿、礁石、沙洲、滩涂、湿地等自然地理实体名称；（二）行政区划名称；（三）村民委员会、居民委员会所在地名称，自然村等聚落名称；（四）城市公园、自然保护地名称；（五）街、路、巷（里、弄、坊）名称；（六）开发区、农场、林场、渔场、盐场、油田、矿区等经济区域名称；（七）具有重要地理方位意义的住宅区、楼宇名称；（八）具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施名称；（九）具有重要地理方位意义的其他地理实体名称。
连续编号分项核对·列举事项的分项归属
-/
def check_fb58d434371f_3 : Rule :=
  ⟨"本条例所称地名包括：", .candidate, ["丘陵山地、河流、湖泊、海湾、岛屿、礁石、沙洲、滩涂、湿地等自然地理实体名称", "行政区划名称", "村民委员会、居民委员会所在地名称，自然村等聚落名称", "城市公园、自然保护地名称", "街、路、巷（里、弄、坊）名称", "开发区、农场、林场、渔场、盐场、油田、矿区等经济区域名称", "具有重要地理方位意义的住宅区、楼宇名称", "具有重要地理方位意义的交通运输、水利、电力、通信、气象、市政、文化旅游等设施名称", "具有重要地理方位意义的其他地理实体名称"]⟩
theorem rule_fb58d434371f_3 (e : Evidence) :
    confirmed check_fb58d434371f_3 e = true ↔ e.sameCase = true ∧ e.common check_fb58d434371f_3.head = .yes ∧
      (∃ s ∈ check_fb58d434371f_3.items, matched check_fb58d434371f_3 e s = true) ∧
      (requiresAll check_fb58d434371f_3.mode = true → ∀ s ∈ check_fb58d434371f_3.items, accounted check_fb58d434371f_3 e s = true) :=
  confirmed_iff check_fb58d434371f_3 e
set_option maxRecDepth 4096 in
example : tests check_fb58d434371f_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第十八条（节选）　地方金融组织应当按照有关规定向地方金融监督管理部门报送下列材料，报送内容应当真实、完整、准确：（一）业务经营情况报告、统计报表以及相关资料；（二）经会计师事务所审计的财务会计报告；（三）涉及诉讼、仲裁、重大行政处罚等事项的说明材料；（四）国家和省规定应当报送的其他材料。
连续编号分项核对·列举事项的分项归属
-/
def check_76758f2bcbd7_18 : Rule :=
  ⟨"地方金融组织应当按照有关规定向地方金融监督管理部门报送下列材料，报送内容应当真实、完整、准确：", .candidate, ["业务经营情况报告、统计报表以及相关资料", "经会计师事务所审计的财务会计报告", "涉及诉讼、仲裁、重大行政处罚等事项的说明材料", "国家和省规定应当报送的其他材料"]⟩
theorem rule_76758f2bcbd7_18 (e : Evidence) :
    confirmed check_76758f2bcbd7_18 e = true ↔ e.sameCase = true ∧ e.common check_76758f2bcbd7_18.head = .yes ∧
      (∃ s ∈ check_76758f2bcbd7_18.items, matched check_76758f2bcbd7_18 e s = true) ∧
      (requiresAll check_76758f2bcbd7_18.mode = true → ∀ s ∈ check_76758f2bcbd7_18.items, accounted check_76758f2bcbd7_18 e s = true) :=
  confirmed_iff check_76758f2bcbd7_18 e
set_option maxRecDepth 4096 in
example : tests check_76758f2bcbd7_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第十九条（节选）　地方金融组织发生下列事件时，应当采取应对措施，并及时向地方金融监督管理部门报告：（一）影响本组织业务存续的重大经营风险；（二）重大待决诉讼或者仲裁；（三）重大行政调查或者刑事调查事项；（四）重大负面舆情或者群体性事件；（五）法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员发生严重影响本组织经营的事件；（六）发现个人或者其他组织利用本组织从事非法活动；（七）国家和省规定应当报告的其他重大事件。
连续编号分项核对·列举事项的分项归属
-/
def check_76758f2bcbd7_19 : Rule :=
  ⟨"地方金融组织发生下列事件时，应当采取应对措施，并及时向地方金融监督管理部门报告：", .candidate, ["影响本组织业务存续的重大经营风险", "重大待决诉讼或者仲裁", "重大行政调查或者刑事调查事项", "重大负面舆情或者群体性事件", "法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员发生严重影响本组织经营的事件", "发现个人或者其他组织利用本组织从事非法活动", "国家和省规定应当报告的其他重大事件"]⟩
theorem rule_76758f2bcbd7_19 (e : Evidence) :
    confirmed check_76758f2bcbd7_19 e = true ↔ e.sameCase = true ∧ e.common check_76758f2bcbd7_19.head = .yes ∧
      (∃ s ∈ check_76758f2bcbd7_19.items, matched check_76758f2bcbd7_19 e s = true) ∧
      (requiresAll check_76758f2bcbd7_19.mode = true → ∀ s ∈ check_76758f2bcbd7_19.items, accounted check_76758f2bcbd7_19 e s = true) :=
  confirmed_iff check_76758f2bcbd7_19 e
set_option maxRecDepth 4096 in
example : tests check_76758f2bcbd7_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十五条（节选）　下列地质遗迹应当予以保护：（一）具有重要科学研究价值的各类典型地质剖面、地质构造剖面、构造形迹、古生物化石及其分布区；（二）具有重要科学研究和观赏价值的地质地貌景观；（三）具有特殊学科研究和观赏价值的岩石、矿物、宝玉石及其典型产地；（四）具有科学研究价值的典型地质灾害遗迹；（五）法律、法规规定需要保护的其他地质遗迹。
连续编号分项核对·列举事项的分项归属
-/
def check_e47db444bd04_25 : Rule :=
  ⟨"下列地质遗迹应当予以保护：", .candidate, ["具有重要科学研究价值的各类典型地质剖面、地质构造剖面、构造形迹、古生物化石及其分布区", "具有重要科学研究和观赏价值的地质地貌景观", "具有特殊学科研究和观赏价值的岩石、矿物、宝玉石及其典型产地", "具有科学研究价值的典型地质灾害遗迹", "法律、法规规定需要保护的其他地质遗迹"]⟩
theorem rule_e47db444bd04_25 (e : Evidence) :
    confirmed check_e47db444bd04_25 e = true ↔ e.sameCase = true ∧ e.common check_e47db444bd04_25.head = .yes ∧
      (∃ s ∈ check_e47db444bd04_25.items, matched check_e47db444bd04_25 e s = true) ∧
      (requiresAll check_e47db444bd04_25.mode = true → ∀ s ∈ check_e47db444bd04_25.items, accounted check_e47db444bd04_25 e s = true) :=
  confirmed_iff check_e47db444bd04_25 e
set_option maxRecDepth 4096 in
example : tests check_e47db444bd04_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十三条（节选）　禁止任何单位或者个人有下列行为：（一）未经供水单位同意，擅自在城乡公共供水管网系统上直接取水；（二）除消防需要外，擅自开启消火栓和消防防险装置取水；（三）绕过结算水表接管取水；（四）拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印；（五）私装、改装、毁坏结算水表或者干扰结算水表正常计量；（六）其他影响正常计量的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_447d787a3cf1_43 : Rule :=
  ⟨"禁止任何单位或者个人有下列行为：", .prohibited, ["未经供水单位同意，擅自在城乡公共供水管网系统上直接取水", "除消防需要外，擅自开启消火栓和消防防险装置取水", "绕过结算水表接管取水", "拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印", "私装、改装、毁坏结算水表或者干扰结算水表正常计量", "其他影响正常计量的行为"]⟩
theorem rule_447d787a3cf1_43 (e : Evidence) :
    confirmed check_447d787a3cf1_43 e = true ↔ e.sameCase = true ∧ e.common check_447d787a3cf1_43.head = .yes ∧
      (∃ s ∈ check_447d787a3cf1_43.items, matched check_447d787a3cf1_43 e s = true) ∧
      (requiresAll check_447d787a3cf1_43.mode = true → ∀ s ∈ check_447d787a3cf1_43.items, accounted check_447d787a3cf1_43 e s = true) :=
  confirmed_iff check_447d787a3cf1_43 e
set_option maxRecDepth 4096 in
example : tests check_447d787a3cf1_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十四条（节选）　生活垃圾按照下列规定分类处置：（一）可回收物由再生资源回收利用单位进行处置；（二）有害垃圾属于危险废物的，由依法取得危险废物经营许可证的单位处置；（三）厨余垃圾采用产沼、堆肥等资源化利用或者其他无害化方式处置，其中，家庭厨余垃圾和餐厨垃圾以集中式处置为主，农贸市场、果品批发市场等产生的其他厨余垃圾可以通过自行建设符合标准的处理设施处置；（四）其他垃圾采用焚烧处置。
连续编号分项核对·列举事项的分项归属
-/
def check_1761c1f1f33c_44 : Rule :=
  ⟨"生活垃圾按照下列规定分类处置：", .candidate, ["可回收物由再生资源回收利用单位进行处置", "有害垃圾属于危险废物的，由依法取得危险废物经营许可证的单位处置", "厨余垃圾采用产沼、堆肥等资源化利用或者其他无害化方式处置，其中，家庭厨余垃圾和餐厨垃圾以集中式处置为主，农贸市场、果品批发市场等产生的其他厨余垃圾可以通过自行建设符合标准的处理设施处置", "其他垃圾采用焚烧处置"]⟩
theorem rule_1761c1f1f33c_44 (e : Evidence) :
    confirmed check_1761c1f1f33c_44 e = true ↔ e.sameCase = true ∧ e.common check_1761c1f1f33c_44.head = .yes ∧
      (∃ s ∈ check_1761c1f1f33c_44.items, matched check_1761c1f1f33c_44 e s = true) ∧
      (requiresAll check_1761c1f1f33c_44.mode = true → ∀ s ∈ check_1761c1f1f33c_44.items, accounted check_1761c1f1f33c_44 e s = true) :=
  confirmed_iff check_1761c1f1f33c_44 e
set_option maxRecDepth 4096 in
example : tests check_1761c1f1f33c_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第二十一条（节选）　下列房地产不得抵押：（一）学校、幼儿园、医疗机构等为公益目的成立的非营利法人的教育设施、医疗卫生设施和其他公益设施；（二）权属不明或者有争议的；（三）依法被查封、扣押、监管的；（四）法律、行政法规规定不得抵押的其他房地产。
连续编号分项核对·列举禁令的行为命中
-/
def check_6f9de4c4238f_21 : Rule :=
  ⟨"下列房地产不得抵押：", .prohibited, ["学校、幼儿园、医疗机构等为公益目的成立的非营利法人的教育设施、医疗卫生设施和其他公益设施", "权属不明或者有争议的", "依法被查封、扣押、监管的", "法律、行政法规规定不得抵押的其他房地产"]⟩
theorem rule_6f9de4c4238f_21 (e : Evidence) :
    confirmed check_6f9de4c4238f_21 e = true ↔ e.sameCase = true ∧ e.common check_6f9de4c4238f_21.head = .yes ∧
      (∃ s ∈ check_6f9de4c4238f_21.items, matched check_6f9de4c4238f_21 e s = true) ∧
      (requiresAll check_6f9de4c4238f_21.mode = true → ∀ s ∈ check_6f9de4c4238f_21.items, accounted check_6f9de4c4238f_21 e s = true) :=
  confirmed_iff check_6f9de4c4238f_21 e
set_option maxRecDepth 4096 in
example : tests check_6f9de4c4238f_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第六条（节选）　依法成立的见义勇为基金会，在公安机关的业务指导下，依据章程开展下列工作：（一）协助做好见义勇为人员表彰奖励；（二）协助落实见义勇为人员相关权益保护事宜；（三）慰问见义勇为伤残人员和牺牲人员遗属等；（四）帮扶生活困难的见义勇为人员家庭；（五）宣传见义勇为人员事迹；（六）基金会章程规定的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_2e4bcff4c1f2_6 : Rule :=
  ⟨"依法成立的见义勇为基金会，在公安机关的业务指导下，依据章程开展下列工作：", .candidate, ["协助做好见义勇为人员表彰奖励", "协助落实见义勇为人员相关权益保护事宜", "慰问见义勇为伤残人员和牺牲人员遗属等", "帮扶生活困难的见义勇为人员家庭", "宣传见义勇为人员事迹", "基金会章程规定的其他工作"]⟩
theorem rule_2e4bcff4c1f2_6 (e : Evidence) :
    confirmed check_2e4bcff4c1f2_6 e = true ↔ e.sameCase = true ∧ e.common check_2e4bcff4c1f2_6.head = .yes ∧
      (∃ s ∈ check_2e4bcff4c1f2_6.items, matched check_2e4bcff4c1f2_6 e s = true) ∧
      (requiresAll check_2e4bcff4c1f2_6.mode = true → ∀ s ∈ check_2e4bcff4c1f2_6.items, accounted check_2e4bcff4c1f2_6 e s = true) :=
  confirmed_iff check_2e4bcff4c1f2_6 e
set_option maxRecDepth 4096 in
example : tests check_2e4bcff4c1f2_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第十三条（节选）　涉及村民利益的下列事项，经村民会议讨论决定方可办理：（一）涉及村庄规划、建设等乡村建设重要事项；（二）本村享受误工补贴的人员以及补贴标准；（三）从村集体经济所得资金和物资的使用方案；（四）本村公益事业的兴办和筹资筹劳方案以及建设承包方案；（五）本村重点帮扶人员、帮扶方案；（六）法律、法规规定或者村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_390bd60ff713_13 : Rule :=
  ⟨"涉及村民利益的下列事项，经村民会议讨论决定方可办理：", .candidate, ["涉及村庄规划、建设等乡村建设重要事项", "本村享受误工补贴的人员以及补贴标准", "从村集体经济所得资金和物资的使用方案", "本村公益事业的兴办和筹资筹劳方案以及建设承包方案", "本村重点帮扶人员、帮扶方案", "法律、法规规定或者村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项"]⟩
theorem rule_390bd60ff713_13 (e : Evidence) :
    confirmed check_390bd60ff713_13 e = true ↔ e.sameCase = true ∧ e.common check_390bd60ff713_13.head = .yes ∧
      (∃ s ∈ check_390bd60ff713_13.items, matched check_390bd60ff713_13 e s = true) ∧
      (requiresAll check_390bd60ff713_13.mode = true → ∀ s ∈ check_390bd60ff713_13.items, accounted check_390bd60ff713_13 e s = true) :=
  confirmed_iff check_390bd60ff713_13 e
set_option maxRecDepth 4096 in
example : tests check_390bd60ff713_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十四条（节选）　药品、医疗、医疗器械、特殊医学用途配方食品广告不得含有下列内容：（一）表示功效、安全性的断言或者保证的；（二）宣传治愈率、有效率的；（三）与其他药品、医疗器械的功效和安全性或者其他医疗机构比较的；（四）利用患者、医务人员和有关专业人员，或者医药科研单位、学术机构、医疗机构以及其他广告代言人的名义、形象作推荐、证明的；（五）法律、行政法规禁止发布的其他内容。
连续编号分项核对·列举禁令的行为命中
-/
def check_48cf6f57df5d_14 : Rule :=
  ⟨"药品、医疗、医疗器械、特殊医学用途配方食品广告不得含有下列内容：", .prohibited, ["表示功效、安全性的断言或者保证的", "宣传治愈率、有效率的", "与其他药品、医疗器械的功效和安全性或者其他医疗机构比较的", "利用患者、医务人员和有关专业人员，或者医药科研单位、学术机构、医疗机构以及其他广告代言人的名义、形象作推荐、证明的", "法律、行政法规禁止发布的其他内容"]⟩
theorem rule_48cf6f57df5d_14 (e : Evidence) :
    confirmed check_48cf6f57df5d_14 e = true ↔ e.sameCase = true ∧ e.common check_48cf6f57df5d_14.head = .yes ∧
      (∃ s ∈ check_48cf6f57df5d_14.items, matched check_48cf6f57df5d_14 e s = true) ∧
      (requiresAll check_48cf6f57df5d_14.mode = true → ∀ s ∈ check_48cf6f57df5d_14.items, accounted check_48cf6f57df5d_14 e s = true) :=
  confirmed_iff check_48cf6f57df5d_14 e
set_option maxRecDepth 4096 in
example : tests check_48cf6f57df5d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第十条（节选）　县级以上市场监督管理和其他有关行政执法部门应当互相配合，对下列商品实施重点检查：（一）食品、食盐、烟草、化妆品、药品、医疗器械、家电等可能危及人体健康和人身、财产安全的商品；（二）农业生产资料、建筑材料、石油化工制品等影响国计民生的重要商品；（三）进出口商品；（四）涉嫌假冒驰名商标、著名商标或者假冒名牌的商品；（五）消费者、有关组织反映质量问题严重的商品。
连续编号分项核对·列举事项的分项归属
-/
def check_afb0a8326d07_10 : Rule :=
  ⟨"县级以上市场监督管理和其他有关行政执法部门应当互相配合，对下列商品实施重点检查：", .candidate, ["食品、食盐、烟草、化妆品、药品、医疗器械、家电等可能危及人体健康和人身、财产安全的商品", "农业生产资料、建筑材料、石油化工制品等影响国计民生的重要商品", "进出口商品", "涉嫌假冒驰名商标、著名商标或者假冒名牌的商品", "消费者、有关组织反映质量问题严重的商品"]⟩
theorem rule_afb0a8326d07_10 (e : Evidence) :
    confirmed check_afb0a8326d07_10 e = true ↔ e.sameCase = true ∧ e.common check_afb0a8326d07_10.head = .yes ∧
      (∃ s ∈ check_afb0a8326d07_10.items, matched check_afb0a8326d07_10 e s = true) ∧
      (requiresAll check_afb0a8326d07_10.mode = true → ∀ s ∈ check_afb0a8326d07_10.items, accounted check_afb0a8326d07_10 e s = true) :=
  confirmed_iff check_afb0a8326d07_10 e
set_option maxRecDepth 4096 in
example : tests check_afb0a8326d07_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第十一条（节选）　县级以上市场监督管理部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例的行为进行查处时，可以行使下列职权：（一）对当事人涉嫌从事违反本条例的经营活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌从事违反本条例的经营活动有关的情况；（三）查阅、复制当事人有关的合同、票据、账簿以及其他有关资料；（四）对有根据认为不符合保障人体健康和人身、财产安全的国家标准、行业标准的商品或者有其他严重质量问题的商品，以及直接用于生产、销售该项商品的原辅材料、包装物、生产工具，予以查封或者扣押。
连续编号分项核对·列举事项的分项归属
-/
def check_afb0a8326d07_11 : Rule :=
  ⟨"县级以上市场监督管理部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反本条例的行为进行查处时，可以行使下列职权：", .candidate, ["对当事人涉嫌从事违反本条例的经营活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌从事违反本条例的经营活动有关的情况", "查阅、复制当事人有关的合同、票据、账簿以及其他有关资料", "对有根据认为不符合保障人体健康和人身、财产安全的国家标准、行业标准的商品或者有其他严重质量问题的商品，以及直接用于生产、销售该项商品的原辅材料、包装物、生产工具，予以查封或者扣押"]⟩
theorem rule_afb0a8326d07_11 (e : Evidence) :
    confirmed check_afb0a8326d07_11 e = true ↔ e.sameCase = true ∧ e.common check_afb0a8326d07_11.head = .yes ∧
      (∃ s ∈ check_afb0a8326d07_11.items, matched check_afb0a8326d07_11 e s = true) ∧
      (requiresAll check_afb0a8326d07_11.mode = true → ∀ s ∈ check_afb0a8326d07_11.items, accounted check_afb0a8326d07_11 e s = true) :=
  confirmed_iff check_afb0a8326d07_11 e
set_option maxRecDepth 4096 in
example : tests check_afb0a8326d07_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第十七条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府的下列事项实施督导：（一）贯彻执行党和国家的教育方针政策、法律法规和重大决策部署，落实教育优先发展、依法治理情况；（二）制定和实施教育发展规划，统筹推进教育公平、教育质量提升、教育现代化和各级各类教育协调发展情况；（三）树立正确的教育政绩观，推行学校评价工作，纠正片面追求升学率倾向的情况；（四）促进幼儿园、中小学完成现代化学校建设，发展现代职业教育，促进高等学校履行办学职能，深化产教融合发展情况；（五）重视学校思想政治教育，加强共青团和少先队工作，坚持教育与生产劳动、社会实践相结合的情况；（六）教育经费的投入、管理与使用以及保障、改善办学条件情况；（七）校长队伍建设，教师配备、待遇保障等教师队伍建设，减轻中小学教师负担的情况；（八）解决社会普遍关心的教育突出问题，妥善处置教育群体性事件，建设风险防控体系的情况；（九）推进学校教育、社会教育、家庭教育协调发展情况；（十）推进义务教育优质均衡发展，规范民办义务教育，缩小城乡、区域、学校间教育水平差距情况；（十一）强化义务教育阶段学校主阵地作用，深化校外培训机构治理，落实减轻义务教育阶段学生作业负担和校外培训负担的情况；（十二）法律、法规和国家教育政策规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_762e8b9b192b_17 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府的下列事项实施督导：", .candidate, ["贯彻执行党和国家的教育方针政策、法律法规和重大决策部署，落实教育优先发展、依法治理情况", "制定和实施教育发展规划，统筹推进教育公平、教育质量提升、教育现代化和各级各类教育协调发展情况", "树立正确的教育政绩观，推行学校评价工作，纠正片面追求升学率倾向的情况", "促进幼儿园、中小学完成现代化学校建设，发展现代职业教育，促进高等学校履行办学职能，深化产教融合发展情况", "重视学校思想政治教育，加强共青团和少先队工作，坚持教育与生产劳动、社会实践相结合的情况", "教育经费的投入、管理与使用以及保障、改善办学条件情况", "校长队伍建设，教师配备、待遇保障等教师队伍建设，减轻中小学教师负担的情况", "解决社会普遍关心的教育突出问题，妥善处置教育群体性事件，建设风险防控体系的情况", "推进学校教育、社会教育、家庭教育协调发展情况", "推进义务教育优质均衡发展，规范民办义务教育，缩小城乡、区域、学校间教育水平差距情况", "强化义务教育阶段学校主阵地作用，深化校外培训机构治理，落实减轻义务教育阶段学生作业负担和校外培训负担的情况", "法律、法规和国家教育政策规定的其他事项"]⟩
theorem rule_762e8b9b192b_17 (e : Evidence) :
    confirmed check_762e8b9b192b_17 e = true ↔ e.sameCase = true ∧ e.common check_762e8b9b192b_17.head = .yes ∧
      (∃ s ∈ check_762e8b9b192b_17.items, matched check_762e8b9b192b_17 e s = true) ∧
      (requiresAll check_762e8b9b192b_17.mode = true → ∀ s ∈ check_762e8b9b192b_17.items, accounted check_762e8b9b192b_17 e s = true) :=
  confirmed_iff check_762e8b9b192b_17 e
set_option maxRecDepth 4096 in
example : tests check_762e8b9b192b_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三十二条（节选）　检验检测监督管理部门进行监督检查时，可以行使下列职权：（一）进入检验检测机构进行现场检查；（二）向检验检测机构、委托人等有关单位和人员询问、调查有关情况；（三）查阅、复制有关检验检测记录、发票、账簿、电子数据以及其他相关资料；（四）依法实施查封、扣押；（五）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_b8e7e3acf88d_32 : Rule :=
  ⟨"检验检测监督管理部门进行监督检查时，可以行使下列职权：", .candidate, ["进入检验检测机构进行现场检查", "向检验检测机构、委托人等有关单位和人员询问、调查有关情况", "查阅、复制有关检验检测记录、发票、账簿、电子数据以及其他相关资料", "依法实施查封、扣押", "法律、法规规定的其他职权"]⟩
theorem rule_b8e7e3acf88d_32 (e : Evidence) :
    confirmed check_b8e7e3acf88d_32 e = true ↔ e.sameCase = true ∧ e.common check_b8e7e3acf88d_32.head = .yes ∧
      (∃ s ∈ check_b8e7e3acf88d_32.items, matched check_b8e7e3acf88d_32 e s = true) ∧
      (requiresAll check_b8e7e3acf88d_32.mode = true → ∀ s ∈ check_b8e7e3acf88d_32.items, accounted check_b8e7e3acf88d_32 e s = true) :=
  confirmed_iff check_b8e7e3acf88d_32 e
set_option maxRecDepth 4096 in
example : tests check_b8e7e3acf88d_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第四十九条（节选）　县级以上地方人民政府和有关部门以及残疾人联合会应当按照有关规定对残疾人给予下列救助、补贴和优惠：（一）对符合条件的家庭困难残疾人实施生活、医疗、教育和住房等救助；（二）对符合条件的残疾人发放困难残疾人生活补贴和重度残疾人护理补贴；（三）对特殊困难重度残疾人和流浪乞讨残疾人实施特别救助；（四）对无法查明父母或者其他监护人等符合条件的残疾儿童，及时送社会福利机构实施集中供养；（五）对符合条件的独生子女伤残家庭的父母发放护理补贴、特别扶助金和优先安排机构养老；（六）对符合保障条件的残疾人家庭优先给予住房保障，对重度残疾人家庭予以优惠。
连续编号分项核对·列举事项的分项归属
-/
def check_fa87354493a0_49 : Rule :=
  ⟨"县级以上地方人民政府和有关部门以及残疾人联合会应当按照有关规定对残疾人给予下列救助、补贴和优惠：", .candidate, ["对符合条件的家庭困难残疾人实施生活、医疗、教育和住房等救助", "对符合条件的残疾人发放困难残疾人生活补贴和重度残疾人护理补贴", "对特殊困难重度残疾人和流浪乞讨残疾人实施特别救助", "对无法查明父母或者其他监护人等符合条件的残疾儿童，及时送社会福利机构实施集中供养", "对符合条件的独生子女伤残家庭的父母发放护理补贴、特别扶助金和优先安排机构养老", "对符合保障条件的残疾人家庭优先给予住房保障，对重度残疾人家庭予以优惠"]⟩
theorem rule_fa87354493a0_49 (e : Evidence) :
    confirmed check_fa87354493a0_49 e = true ↔ e.sameCase = true ∧ e.common check_fa87354493a0_49.head = .yes ∧
      (∃ s ∈ check_fa87354493a0_49.items, matched check_fa87354493a0_49 e s = true) ∧
      (requiresAll check_fa87354493a0_49.mode = true → ∀ s ∈ check_fa87354493a0_49.items, accounted check_fa87354493a0_49 e s = true) :=
  confirmed_iff check_fa87354493a0_49 e
set_option maxRecDepth 4096 in
example : tests check_fa87354493a0_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第四十八条（节选）　商务、发展改革、外事、司法行政等部门应当加强与税务、海关、金融监督管理、外汇管理等中央国家机关派驻本省的机关或者派出机构的协作，按照各自职责为民营经济组织提供下列服务：（一）完善涉外法律服务工作机制，提供相关政策法规以及国际惯例信息；（二）组织对外贸易、知识产权保护等方面的培训；（三）监测进出口异动情况，跟踪进出口涉案产业，提示风险，指导和服务民营经济组织运用贸易救济措施保护产业安全；（四）与对外贸易相关的其他服务。
连续编号分项核对·列举事项的分项归属
-/
def check_4db926376db4_48 : Rule :=
  ⟨"商务、发展改革、外事、司法行政等部门应当加强与税务、海关、金融监督管理、外汇管理等中央国家机关派驻本省的机关或者派出机构的协作，按照各自职责为民营经济组织提供下列服务：", .candidate, ["完善涉外法律服务工作机制，提供相关政策法规以及国际惯例信息", "组织对外贸易、知识产权保护等方面的培训", "监测进出口异动情况，跟踪进出口涉案产业，提示风险，指导和服务民营经济组织运用贸易救济措施保护产业安全", "与对外贸易相关的其他服务"]⟩
theorem rule_4db926376db4_48 (e : Evidence) :
    confirmed check_4db926376db4_48 e = true ↔ e.sameCase = true ∧ e.common check_4db926376db4_48.head = .yes ∧
      (∃ s ∈ check_4db926376db4_48.items, matched check_4db926376db4_48 e s = true) ∧
      (requiresAll check_4db926376db4_48.mode = true → ∀ s ∈ check_4db926376db4_48.items, accounted check_4db926376db4_48 e s = true) :=
  confirmed_iff check_4db926376db4_48 e
set_option maxRecDepth 4096 in
example : tests check_4db926376db4_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十二条（节选）　水上搜救中心或者海事管理机构工作人员接到水上险情报告，应当了解下列情况：（一）水上险情发生的时间、位置、原因、现状和已经采取的措施、救助请求及联系方式；（二）遇险人数及伤亡情况；（三）船舶、设施、航空器的所有人或者经营人的名称及联系方式；（四）船舶、设施、航空器名称、种类、国籍及载货情况；（五）险情发生水域的风力、风向、流向、流速、浪高、潮汐、水温等气象、海况、水情信息；（六）污染物泄漏、水域污染情况；（七）其他相关情况。
连续编号分项核对·列举事项的分项归属
-/
def check_87c1b1e47fd8_22 : Rule :=
  ⟨"水上搜救中心或者海事管理机构工作人员接到水上险情报告，应当了解下列情况：", .candidate, ["水上险情发生的时间、位置、原因、现状和已经采取的措施、救助请求及联系方式", "遇险人数及伤亡情况", "船舶、设施、航空器的所有人或者经营人的名称及联系方式", "船舶、设施、航空器名称、种类、国籍及载货情况", "险情发生水域的风力、风向、流向、流速、浪高、潮汐、水温等气象、海况、水情信息", "污染物泄漏、水域污染情况", "其他相关情况"]⟩
theorem rule_87c1b1e47fd8_22 (e : Evidence) :
    confirmed check_87c1b1e47fd8_22 e = true ↔ e.sameCase = true ∧ e.common check_87c1b1e47fd8_22.head = .yes ∧
      (∃ s ∈ check_87c1b1e47fd8_22.items, matched check_87c1b1e47fd8_22 e s = true) ∧
      (requiresAll check_87c1b1e47fd8_22.mode = true → ∀ s ∈ check_87c1b1e47fd8_22.items, accounted check_87c1b1e47fd8_22 e s = true) :=
  confirmed_iff check_87c1b1e47fd8_22 e
set_option maxRecDepth 4096 in
example : tests check_87c1b1e47fd8_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二十三条（节选）　生产建设项目的水土保持设施符合以下条件的，方能确定为验收合格：（一）生产建设项目水土保持方案审批手续完备，水土保持工程设计、施工、监理、监测报告等资料齐全；（二）水土保持设施按照批准的水土保持方案建设；（三）水土流失防治目标达到批准的水土保持方案要求以及国家和地方的有关技术标准；（四）水土保持设施具备正常运行条件，符合交付使用要求；（五）水土保持设施的管理、维护措施落实到位。
连续编号分项核对·列举事项的分项归属
-/
def check_b711265250c9_23 : Rule :=
  ⟨"生产建设项目的水土保持设施符合以下条件的，方能确定为验收合格：", .candidate, ["生产建设项目水土保持方案审批手续完备，水土保持工程设计、施工、监理、监测报告等资料齐全", "水土保持设施按照批准的水土保持方案建设", "水土流失防治目标达到批准的水土保持方案要求以及国家和地方的有关技术标准", "水土保持设施具备正常运行条件，符合交付使用要求", "水土保持设施的管理、维护措施落实到位"]⟩
theorem rule_b711265250c9_23 (e : Evidence) :
    confirmed check_b711265250c9_23 e = true ↔ e.sameCase = true ∧ e.common check_b711265250c9_23.head = .yes ∧
      (∃ s ∈ check_b711265250c9_23.items, matched check_b711265250c9_23 e s = true) ∧
      (requiresAll check_b711265250c9_23.mode = true → ∀ s ∈ check_b711265250c9_23.items, accounted check_b711265250c9_23 e s = true) :=
  confirmed_iff check_b711265250c9_23 e
set_option maxRecDepth 4096 in
example : tests check_b711265250c9_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第二十八条（节选）　在航船舶有下列情形之一的，公安机关可以进行检查：（一）有被盗抢嫌疑或者用作违法犯罪工具嫌疑的；（二）船上发生案件需要勘验检查或者船上物品有可能是赃物的；（三）阻碍有关部门依法执行职务的；（四）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_0ff3dfd51d73_28 : Rule :=
  ⟨"在航船舶有下列情形之一的，公安机关可以进行检查：", .reason, ["有被盗抢嫌疑或者用作违法犯罪工具嫌疑的", "船上发生案件需要勘验检查或者船上物品有可能是赃物的", "阻碍有关部门依法执行职务的", "法律、法规规定的其他情形"]⟩
theorem rule_0ff3dfd51d73_28 (e : Evidence) :
    confirmed check_0ff3dfd51d73_28 e = true ↔ e.sameCase = true ∧ e.common check_0ff3dfd51d73_28.head = .yes ∧
      (∃ s ∈ check_0ff3dfd51d73_28.items, matched check_0ff3dfd51d73_28 e s = true) ∧
      (requiresAll check_0ff3dfd51d73_28.mode = true → ∀ s ∈ check_0ff3dfd51d73_28.items, accounted check_0ff3dfd51d73_28 e s = true) :=
  confirmed_iff check_0ff3dfd51d73_28 e
set_option maxRecDepth 4096 in
example : tests check_0ff3dfd51d73_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十八条（节选）　下列事项的当事人因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系或者支付劳动报酬、经济补偿金、赔偿金；（六）请求认定公民无民事行为能力或者限制民事行为能力；（七）请求工伤事故、交通事故、食品药品安全事故、产品质量事故以及医疗损害、建筑物（构筑物）和物件损害等人身损害赔偿；（八）请求环境污染、生态破坏损害赔偿；（九）主张享受义务教育权利；（十）遭受校园欺凌的未成年受害人主张相关权益；（十一）婚姻关系中一方重婚或者与他人同居，另一方要求离婚或者主张相关权益；（十二）因继承权受到侵害、遗赠扶养协议纠纷主张相关权益；（十三）因农作物、养殖产品等受到损害，或者使用伪劣农药、化肥、种子等农资产品造成严重经济损失请求赔偿；（十四）因征地、拆迁而使权益受到严重侵害并在民事诉讼中请求赔偿或者补偿；（十五）因土地承包经营权、集体经济组织成员权益受到侵害主张相关权益；（十六）因居住权受到严重侵害主张相关权益；（十七）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_32614bfcebe5_18 : Rule :=
  ⟨"下列事项的当事人因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系或者支付劳动报酬、经济补偿金、赔偿金", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、产品质量事故以及医疗损害、建筑物（构筑物）和物件损害等人身损害赔偿", "请求环境污染、生态破坏损害赔偿", "主张享受义务教育权利", "遭受校园欺凌的未成年受害人主张相关权益", "婚姻关系中一方重婚或者与他人同居，另一方要求离婚或者主张相关权益", "因继承权受到侵害、遗赠扶养协议纠纷主张相关权益", "因农作物、养殖产品等受到损害，或者使用伪劣农药、化肥、种子等农资产品造成严重经济损失请求赔偿", "因征地、拆迁而使权益受到严重侵害并在民事诉讼中请求赔偿或者补偿", "因土地承包经营权、集体经济组织成员权益受到侵害主张相关权益", "因居住权受到严重侵害主张相关权益", "法律、法规、规章规定的其他情形"]⟩
theorem rule_32614bfcebe5_18 (e : Evidence) :
    confirmed check_32614bfcebe5_18 e = true ↔ e.sameCase = true ∧ e.common check_32614bfcebe5_18.head = .yes ∧
      (∃ s ∈ check_32614bfcebe5_18.items, matched check_32614bfcebe5_18 e s = true) ∧
      (requiresAll check_32614bfcebe5_18.mode = true → ∀ s ∈ check_32614bfcebe5_18.items, accounted check_32614bfcebe5_18 e s = true) :=
  confirmed_iff check_32614bfcebe5_18 e
set_option maxRecDepth 4096 in
example : tests check_32614bfcebe5_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十八条（节选）　省人民政府应当根据保护海洋生态的需要，在下列区域，按照法定程序选划、建立海洋自然保护区或者海洋特别保护区：（一）海洋生物多样性区域或者珍稀、濒危海洋生物物种集中分布区域；（二）具有重大科学文化价值的海洋自然遗迹所在区域；（三）具有特殊保护价值的海域、海岸、岛屿、湿地等典型海洋生态系统所在区域。
连续编号分项核对·列举事项的分项归属
-/
def check_4a1e892b9c1c_28 : Rule :=
  ⟨"省人民政府应当根据保护海洋生态的需要，在下列区域，按照法定程序选划、建立海洋自然保护区或者海洋特别保护区：", .candidate, ["海洋生物多样性区域或者珍稀、濒危海洋生物物种集中分布区域", "具有重大科学文化价值的海洋自然遗迹所在区域", "具有特殊保护价值的海域、海岸、岛屿、湿地等典型海洋生态系统所在区域"]⟩
theorem rule_4a1e892b9c1c_28 (e : Evidence) :
    confirmed check_4a1e892b9c1c_28 e = true ↔ e.sameCase = true ∧ e.common check_4a1e892b9c1c_28.head = .yes ∧
      (∃ s ∈ check_4a1e892b9c1c_28.items, matched check_4a1e892b9c1c_28 e s = true) ∧
      (requiresAll check_4a1e892b9c1c_28.mode = true → ∀ s ∈ check_4a1e892b9c1c_28.items, accounted check_4a1e892b9c1c_28 e s = true) :=
  confirmed_iff check_4a1e892b9c1c_28 e
set_option maxRecDepth 4096 in
example : tests check_4a1e892b9c1c_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四十九条（节选）　县级以上地方人民政府市场监督管理部门和其他有关行政部门在查处涉嫌侵害消费者合法权益的行为时，可以行使下列职权：（一）对当事人涉嫌违法生产、销售活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌违法生产、销售活动有关的情况；（三）查阅、复制与当事人有关的合同、发票、账簿以及其他有关资料；（四）依法对可能危害消费者人身、财产安全的商品予以查封或者扣押；（五）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_5105daa0642a_49 : Rule :=
  ⟨"县级以上地方人民政府市场监督管理部门和其他有关行政部门在查处涉嫌侵害消费者合法权益的行为时，可以行使下列职权：", .candidate, ["对当事人涉嫌违法生产、销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌违法生产、销售活动有关的情况", "查阅、复制与当事人有关的合同、发票、账簿以及其他有关资料", "依法对可能危害消费者人身、财产安全的商品予以查封或者扣押", "法律、法规规定的其他职权"]⟩
theorem rule_5105daa0642a_49 (e : Evidence) :
    confirmed check_5105daa0642a_49 e = true ↔ e.sameCase = true ∧ e.common check_5105daa0642a_49.head = .yes ∧
      (∃ s ∈ check_5105daa0642a_49.items, matched check_5105daa0642a_49 e s = true) ∧
      (requiresAll check_5105daa0642a_49.mode = true → ∀ s ∈ check_5105daa0642a_49.items, accounted check_5105daa0642a_49 e s = true) :=
  confirmed_iff check_5105daa0642a_49 e
set_option maxRecDepth 4096 in
example : tests check_5105daa0642a_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十四条（节选）　县级以上地方人民政府公安机关应当履行下列消防工作职责：（一）查处职责范围内涉及消防安全的违法犯罪行为；（二）组织指导公安派出所依法开展日常消防监督检查和消防宣传教育活动；（三）协助维护火灾现场秩序，保护现场，参与火灾事故调查处理；（四）法律、法规、规章规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_01a9c73ee46d_14 : Rule :=
  ⟨"县级以上地方人民政府公安机关应当履行下列消防工作职责：", .role, ["查处职责范围内涉及消防安全的违法犯罪行为", "组织指导公安派出所依法开展日常消防监督检查和消防宣传教育活动", "协助维护火灾现场秩序，保护现场，参与火灾事故调查处理", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_01a9c73ee46d_14 (e : Evidence) :
    confirmed check_01a9c73ee46d_14 e = true ↔ e.sameCase = true ∧ e.common check_01a9c73ee46d_14.head = .yes ∧
      (∃ s ∈ check_01a9c73ee46d_14.items, matched check_01a9c73ee46d_14 e s = true) ∧
      (requiresAll check_01a9c73ee46d_14.mode = true → ∀ s ∈ check_01a9c73ee46d_14.items, accounted check_01a9c73ee46d_14 e s = true) :=
  confirmed_iff check_01a9c73ee46d_14 e
set_option maxRecDepth 4096 in
example : tests check_01a9c73ee46d_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第八条（节选）　爱卫会履行下列主要职责：（一）贯彻实施爱国卫生相关法律、法规和方针政策；（二）制定爱国卫生工作规划、计划、规范和标准；（三）动员、指导、协调爱国卫生工作；（四）开展爱国卫生监督、考核工作；（五）组织爱国卫生科学研究和交流合作；（六）组织开展其他爱国卫生工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2229c3ad0e74_8 : Rule :=
  ⟨"爱卫会履行下列主要职责：", .role, ["贯彻实施爱国卫生相关法律、法规和方针政策", "制定爱国卫生工作规划、计划、规范和标准", "动员、指导、协调爱国卫生工作", "开展爱国卫生监督、考核工作", "组织爱国卫生科学研究和交流合作", "组织开展其他爱国卫生工作"]⟩
theorem rule_2229c3ad0e74_8 (e : Evidence) :
    confirmed check_2229c3ad0e74_8 e = true ↔ e.sameCase = true ∧ e.common check_2229c3ad0e74_8.head = .yes ∧
      (∃ s ∈ check_2229c3ad0e74_8.items, matched check_2229c3ad0e74_8 e s = true) ∧
      (requiresAll check_2229c3ad0e74_8.mode = true → ∀ s ∈ check_2229c3ad0e74_8.items, accounted check_2229c3ad0e74_8 e s = true) :=
  confirmed_iff check_2229c3ad0e74_8 e
set_option maxRecDepth 4096 in
example : tests check_2229c3ad0e74_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十三条（节选）　下列场所禁止吸烟：（一）托儿所、幼儿园、小学的室内外区域，其他各类学校的教学场所、图书馆、学生宿舍等室内区域；（二）儿童福利院、少年宫、少年儿童活动中心的室内外区域；（三）妇幼保健院、儿童医院的室内外区域和其他各类医疗卫生机构的室内区域；（四）影剧院、音乐厅、图书馆、展览馆、博物馆、美术馆、等各类公共文化场馆的室内区域；（五）体育场馆的竞赛区、运动员区、观众区；（六）国家机关、事业单位的室内会议室和提供公共服务的室内区域；（七）公用事业、金融机构的室内营业区域；（八）公共汽车、出租车、长途客运汽车、城市轨道交通列车、客渡轮、飞机、火车等公共交通工具内部及售票室和设置在室内的站台；（九）电梯内部及其室内等候区域；（十）法律、法规和县级以上地方人民政府确定的其他禁止吸烟场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_2229c3ad0e74_33 : Rule :=
  ⟨"下列场所禁止吸烟：", .prohibited, ["托儿所、幼儿园、小学的室内外区域，其他各类学校的教学场所、图书馆、学生宿舍等室内区域", "儿童福利院、少年宫、少年儿童活动中心的室内外区域", "妇幼保健院、儿童医院的室内外区域和其他各类医疗卫生机构的室内区域", "影剧院、音乐厅、图书馆、展览馆、博物馆、美术馆、等各类公共文化场馆的室内区域", "体育场馆的竞赛区、运动员区、观众区", "国家机关、事业单位的室内会议室和提供公共服务的室内区域", "公用事业、金融机构的室内营业区域", "公共汽车、出租车、长途客运汽车、城市轨道交通列车、客渡轮、飞机、火车等公共交通工具内部及售票室和设置在室内的站台", "电梯内部及其室内等候区域", "法律、法规和县级以上地方人民政府确定的其他禁止吸烟场所"]⟩
theorem rule_2229c3ad0e74_33 (e : Evidence) :
    confirmed check_2229c3ad0e74_33 e = true ↔ e.sameCase = true ∧ e.common check_2229c3ad0e74_33.head = .yes ∧
      (∃ s ∈ check_2229c3ad0e74_33.items, matched check_2229c3ad0e74_33 e s = true) ∧
      (requiresAll check_2229c3ad0e74_33.mode = true → ∀ s ∈ check_2229c3ad0e74_33.items, accounted check_2229c3ad0e74_33 e s = true) :=
  confirmed_iff check_2229c3ad0e74_33 e
set_option maxRecDepth 4096 in
example : tests check_2229c3ad0e74_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十二条（节选）　检查内容可以包括：（一）受（送）电装置中电气设备安全运行状况；（二）保安电源和非电保安措施；（三）事故预防方案和措施；（四）用电计量装置、用电信息采集装置、继电保护和自动控制装置、调度通信装置等安全运行状况；（五）并网电源、自备电源安全运行状况；（六）其他需要检查的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_f19cabe5c762_52 : Rule :=
  ⟨"检查内容可以包括：", .candidate, ["受（送）电装置中电气设备安全运行状况", "保安电源和非电保安措施", "事故预防方案和措施", "用电计量装置、用电信息采集装置、继电保护和自动控制装置、调度通信装置等安全运行状况", "并网电源、自备电源安全运行状况", "其他需要检查的内容"]⟩
theorem rule_f19cabe5c762_52 (e : Evidence) :
    confirmed check_f19cabe5c762_52 e = true ↔ e.sameCase = true ∧ e.common check_f19cabe5c762_52.head = .yes ∧
      (∃ s ∈ check_f19cabe5c762_52.items, matched check_f19cabe5c762_52 e s = true) ∧
      (requiresAll check_f19cabe5c762_52.mode = true → ∀ s ∈ check_f19cabe5c762_52.items, accounted check_f19cabe5c762_52 e s = true) :=
  confirmed_iff check_f19cabe5c762_52 e
set_option maxRecDepth 4096 in
example : tests check_f19cabe5c762_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第十七条（节选）　审计机关对下列事项进行审计监督：（一）社会保险制度建设和执行情况；（二）社会保险基金的收支、管理和投资运营情况。
连续编号分项核对·列举事项的分项归属
-/
def check_c4ffbea6240c_17 : Rule :=
  ⟨"审计机关对下列事项进行审计监督：", .candidate, ["社会保险制度建设和执行情况", "社会保险基金的收支、管理和投资运营情况"]⟩
theorem rule_c4ffbea6240c_17 (e : Evidence) :
    confirmed check_c4ffbea6240c_17 e = true ↔ e.sameCase = true ∧ e.common check_c4ffbea6240c_17.head = .yes ∧
      (∃ s ∈ check_c4ffbea6240c_17.items, matched check_c4ffbea6240c_17 e s = true) ∧
      (requiresAll check_c4ffbea6240c_17.mode = true → ∀ s ∈ check_c4ffbea6240c_17.items, accounted check_c4ffbea6240c_17 e s = true) :=
  confirmed_iff check_c4ffbea6240c_17 e
set_option maxRecDepth 4096 in
example : tests check_c4ffbea6240c_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十三条（节选）　社会保险行政部门应当定期对社会保险经办机构的下列事项进行现场监督检查：（一）按时足额支付社会保险待遇情况；（二）社会保险基金支付项目、标准、范围情况；（三）支付给医疗机构、药品经营单位、工伤康复机构、工伤伤残辅助器具配置机构等社会保险服务机构以及就业服务机构社会保险基金情况；（四）社会保险基金支付的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c4ffbea6240c_23 : Rule :=
  ⟨"社会保险行政部门应当定期对社会保险经办机构的下列事项进行现场监督检查：", .candidate, ["按时足额支付社会保险待遇情况", "社会保险基金支付项目、标准、范围情况", "支付给医疗机构、药品经营单位、工伤康复机构、工伤伤残辅助器具配置机构等社会保险服务机构以及就业服务机构社会保险基金情况", "社会保险基金支付的其他事项"]⟩
theorem rule_c4ffbea6240c_23 (e : Evidence) :
    confirmed check_c4ffbea6240c_23 e = true ↔ e.sameCase = true ∧ e.common check_c4ffbea6240c_23.head = .yes ∧
      (∃ s ∈ check_c4ffbea6240c_23.items, matched check_c4ffbea6240c_23 e s = true) ∧
      (requiresAll check_c4ffbea6240c_23.mode = true → ∀ s ∈ check_c4ffbea6240c_23.items, accounted check_c4ffbea6240c_23 e s = true) :=
  confirmed_iff check_c4ffbea6240c_23 e
set_option maxRecDepth 4096 in
example : tests check_c4ffbea6240c_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第四十条（节选）　社会保险经办机构应当执行社会保险稽核制度，制定年度稽核计划，对下列事项进行日常稽核或者重点稽核，发现存在问题的，应当查明原因，并及时纠正：（一）参保单位、参保人员社会保险费申报、缴纳情况；（二）社会保险待遇领取情况；（三）医疗机构、药品经营单位、工伤康复机构、工伤伤残辅助器具配置机构等社会保险服务机构以及就业服务机构履行服务协议、执行费用结算项目和标准情况。
连续编号分项核对·列举事项的分项归属
-/
def check_c4ffbea6240c_40 : Rule :=
  ⟨"社会保险经办机构应当执行社会保险稽核制度，制定年度稽核计划，对下列事项进行日常稽核或者重点稽核，发现存在问题的，应当查明原因，并及时纠正：", .candidate, ["参保单位、参保人员社会保险费申报、缴纳情况", "社会保险待遇领取情况", "医疗机构、药品经营单位、工伤康复机构、工伤伤残辅助器具配置机构等社会保险服务机构以及就业服务机构履行服务协议、执行费用结算项目和标准情况"]⟩
theorem rule_c4ffbea6240c_40 (e : Evidence) :
    confirmed check_c4ffbea6240c_40 e = true ↔ e.sameCase = true ∧ e.common check_c4ffbea6240c_40.head = .yes ∧
      (∃ s ∈ check_c4ffbea6240c_40.items, matched check_c4ffbea6240c_40 e s = true) ∧
      (requiresAll check_c4ffbea6240c_40.mode = true → ∀ s ∈ check_c4ffbea6240c_40.items, accounted check_c4ffbea6240c_40 e s = true) :=
  confirmed_iff check_c4ffbea6240c_40 e
set_option maxRecDepth 4096 in
example : tests check_c4ffbea6240c_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第七条（节选）　社会治安综合治理委员会和社会治安综合治理领导小组的主要职责是：（一）依照国家关于社会治安综合治理的法律、政策，结合实际，统一部署本地区的社会治安综合治理工作，并督促实施；（二）调查、分析本地区的社会治安状况和社会治安综合治理工作情况，提出相应措施；（三）指导、协调所辖各地区、各部门、各单位对社会治安综合治理实行齐抓共管；（四）检查社会治安综合治理措施的执行情况，总结推广典型经验，决定奖惩事项或者向人民政府提出奖惩建议；（五）办理同级人民政府和上级社会治安综合治理委员会交办的有关事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_04dab6aed38c_7 : Rule :=
  ⟨"社会治安综合治理委员会和社会治安综合治理领导小组的主要职责是：", .role, ["依照国家关于社会治安综合治理的法律、政策，结合实际，统一部署本地区的社会治安综合治理工作，并督促实施", "调查、分析本地区的社会治安状况和社会治安综合治理工作情况，提出相应措施", "指导、协调所辖各地区、各部门、各单位对社会治安综合治理实行齐抓共管", "检查社会治安综合治理措施的执行情况，总结推广典型经验，决定奖惩事项或者向人民政府提出奖惩建议", "办理同级人民政府和上级社会治安综合治理委员会交办的有关事项"]⟩
theorem rule_04dab6aed38c_7 (e : Evidence) :
    confirmed check_04dab6aed38c_7 e = true ↔ e.sameCase = true ∧ e.common check_04dab6aed38c_7.head = .yes ∧
      (∃ s ∈ check_04dab6aed38c_7.items, matched check_04dab6aed38c_7 e s = true) ∧
      (requiresAll check_04dab6aed38c_7.mode = true → ∀ s ∈ check_04dab6aed38c_7.items, accounted check_04dab6aed38c_7 e s = true) :=
  confirmed_iff check_04dab6aed38c_7 e
set_option maxRecDepth 4096 in
example : tests check_04dab6aed38c_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第三十二条（节选）　全面落实社会治安综合治理各项措施，并具备下列条件之一的单位或者具备下列条件之一的个人，由人民政府或者社会治安综合治理委员会给予表彰和奖励：（一）预防和制止刑事案件或者治安灾害事故成绩突出的；（二）检举、揭发违法犯罪人员，见义勇为，保护、抢救国家、集体财产和人民生命财产有功的；（三）疏导、调解民间纠纷，避免重大恶性事件有功的；（四）教育、改造违法犯罪人员或者安置、帮助教育刑满释放和解除劳动教养人员成绩突出的；（五）为社会治安综合治理工作提出建议，被采纳后社会效果显著的；（六）其他为社会治安综合治理工作作出突出贡献的。
连续编号分项核对·择一事由的触发
-/
def check_04dab6aed38c_32 : Rule :=
  ⟨"全面落实社会治安综合治理各项措施，并具备下列条件之一的单位或者具备下列条件之一的个人，由人民政府或者社会治安综合治理委员会给予表彰和奖励：", .reason, ["预防和制止刑事案件或者治安灾害事故成绩突出的", "检举、揭发违法犯罪人员，见义勇为，保护、抢救国家、集体财产和人民生命财产有功的", "疏导、调解民间纠纷，避免重大恶性事件有功的", "教育、改造违法犯罪人员或者安置、帮助教育刑满释放和解除劳动教养人员成绩突出的", "为社会治安综合治理工作提出建议，被采纳后社会效果显著的", "其他为社会治安综合治理工作作出突出贡献的"]⟩
theorem rule_04dab6aed38c_32 (e : Evidence) :
    confirmed check_04dab6aed38c_32 e = true ↔ e.sameCase = true ∧ e.common check_04dab6aed38c_32.head = .yes ∧
      (∃ s ∈ check_04dab6aed38c_32.items, matched check_04dab6aed38c_32 e s = true) ∧
      (requiresAll check_04dab6aed38c_32.mode = true → ∀ s ∈ check_04dab6aed38c_32.items, accounted check_04dab6aed38c_32 e s = true) :=
  confirmed_iff check_04dab6aed38c_32 e
set_option maxRecDepth 4096 in
example : tests check_04dab6aed38c_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第四十八条（节选）　超标粮食应当按照下列规定处理：（一）经检验符合饲料用粮标准的，按照饲料用粮使用；（二）经检验符合工业用粮标准的，按照非食用工业用粮使用；（三）经检验无使用价值的，进行无害化处置。
连续编号分项核对·列举事项的分项归属
-/
def check_41ab8e815aa6_48 : Rule :=
  ⟨"超标粮食应当按照下列规定处理：", .candidate, ["经检验符合饲料用粮标准的，按照饲料用粮使用", "经检验符合工业用粮标准的，按照非食用工业用粮使用", "经检验无使用价值的，进行无害化处置"]⟩
theorem rule_41ab8e815aa6_48 (e : Evidence) :
    confirmed check_41ab8e815aa6_48 e = true ↔ e.sameCase = true ∧ e.common check_41ab8e815aa6_48.head = .yes ∧
      (∃ s ∈ check_41ab8e815aa6_48.items, matched check_41ab8e815aa6_48 e s = true) ∧
      (requiresAll check_41ab8e815aa6_48.mode = true → ∀ s ∈ check_41ab8e815aa6_48.items, accounted check_41ab8e815aa6_48 e s = true) :=
  confirmed_iff check_41ab8e815aa6_48 e
set_option maxRecDepth 4096 in
example : tests check_41ab8e815aa6_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十二条（节选）　县级以上地方人民政府应当给予财政支持，重点用于下列领域：（一）绿色建筑技术、产品的研发与推广；（二）绿色建筑区域示范；（三）绿色建筑评价标识、合同能源管理、分布式能源建筑应用、可再生能源建筑应用、既有建筑节能改造等项目示范；（四）绿色建筑宣传培训和公共信息服务。
连续编号分项核对·列举事项的分项归属
-/
def check_8714c60de370_42 : Rule :=
  ⟨"县级以上地方人民政府应当给予财政支持，重点用于下列领域：", .candidate, ["绿色建筑技术、产品的研发与推广", "绿色建筑区域示范", "绿色建筑评价标识、合同能源管理、分布式能源建筑应用、可再生能源建筑应用、既有建筑节能改造等项目示范", "绿色建筑宣传培训和公共信息服务"]⟩
theorem rule_8714c60de370_42 (e : Evidence) :
    confirmed check_8714c60de370_42 e = true ↔ e.sameCase = true ∧ e.common check_8714c60de370_42.head = .yes ∧
      (∃ s ∈ check_8714c60de370_42.items, matched check_8714c60de370_42 e s = true) ∧
      (requiresAll check_8714c60de370_42.mode = true → ∀ s ∈ check_8714c60de370_42.items, accounted check_8714c60de370_42 e s = true) :=
  confirmed_iff check_8714c60de370_42 e
set_option maxRecDepth 4096 in
example : tests check_8714c60de370_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第四十三条（节选）　建设、购买、运营绿色建筑实行下列扶持政策：（一）外墙保温层的建筑面积不计入建筑容积率；（二）居住建筑利用浅层地温能供暖制冷的，执行居民峰谷分时电价；（三）公共建筑高于基本级绿色建筑标准的，执行峰谷分时电价；（四）采用浅层地温能供暖制冷的企业参照清洁能源锅炉采暖价格收取采暖费；（五）地源热泵系统应用项目按照规定减征或者免征水资源费；（六）使用住房公积金贷款购买高于基本级的绿色建筑的，贷款额度可以上浮百分之二十，具体比例由住房公积金管理委员会确定。
连续编号分项核对·列举事项的分项归属
-/
def check_8714c60de370_43 : Rule :=
  ⟨"建设、购买、运营绿色建筑实行下列扶持政策：", .candidate, ["外墙保温层的建筑面积不计入建筑容积率", "居住建筑利用浅层地温能供暖制冷的，执行居民峰谷分时电价", "公共建筑高于基本级绿色建筑标准的，执行峰谷分时电价", "采用浅层地温能供暖制冷的企业参照清洁能源锅炉采暖价格收取采暖费", "地源热泵系统应用项目按照规定减征或者免征水资源费", "使用住房公积金贷款购买高于基本级的绿色建筑的，贷款额度可以上浮百分之二十，具体比例由住房公积金管理委员会确定"]⟩
theorem rule_8714c60de370_43 (e : Evidence) :
    confirmed check_8714c60de370_43 e = true ↔ e.sameCase = true ∧ e.common check_8714c60de370_43.head = .yes ∧
      (∃ s ∈ check_8714c60de370_43.items, matched check_8714c60de370_43 e s = true) ∧
      (requiresAll check_8714c60de370_43.mode = true → ∀ s ∈ check_8714c60de370_43.items, accounted check_8714c60de370_43 e s = true) :=
  confirmed_iff check_8714c60de370_43 e
set_option maxRecDepth 4096 in
example : tests check_8714c60de370_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十六条（节选）　鼓励和支持老年人在力所能及的情况下参与下列活动：（一）兴办公益事业，从事志愿服务等社会公益活动；（二）参与科学研究和技术应用，传播科学文化知识，提供咨询服务；（三）关心教育下一代；（四）参与维护社区治安秩序，协助调解民间纠纷；（五）其他社会活动。
连续编号分项核对·列举事项的分项归属
-/
def check_a0eebf2a4b94_46 : Rule :=
  ⟨"鼓励和支持老年人在力所能及的情况下参与下列活动：", .candidate, ["兴办公益事业，从事志愿服务等社会公益活动", "参与科学研究和技术应用，传播科学文化知识，提供咨询服务", "关心教育下一代", "参与维护社区治安秩序，协助调解民间纠纷", "其他社会活动"]⟩
theorem rule_a0eebf2a4b94_46 (e : Evidence) :
    confirmed check_a0eebf2a4b94_46 e = true ↔ e.sameCase = true ∧ e.common check_a0eebf2a4b94_46.head = .yes ∧
      (∃ s ∈ check_a0eebf2a4b94_46.items, matched check_a0eebf2a4b94_46 e s = true) ∧
      (requiresAll check_a0eebf2a4b94_46.mode = true → ∀ s ∈ check_a0eebf2a4b94_46.items, accounted check_a0eebf2a4b94_46 e s = true) :=
  confirmed_iff check_a0eebf2a4b94_46 e
set_option maxRecDepth 4096 in
example : tests check_a0eebf2a4b94_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第十七条（节选）　行业协会应当发挥提供服务、规范行为、反映诉求的职能，可以在章程规定的业务范围内根据需要从事下列活动：（一）组织市场开拓，发布国内外行业信息，编辑专业刊物，开展境内外经济技术交流与合作，开展行业调查、行业统计、评估论证、咨询、交流、培训、展览展销等服务；（二）协调会员之间、会员与非会员之间、会员与消费者之间涉及经营活动的争议；（三）代表本行业提出反倾销、反补贴、保障措施等调查申请，协助政府及其部门开展工作，组织企业参加应诉；（四）代表行业和会员向有关行政主管部门反映涉及会员和行业利益的意见和建议，维护会员和行业的合法权益；（五）参与制定并推动实施有关行业标准和行业发展规划，参与产业政策的课题研究和政策效果评估，对行业准入条件及与本行业发展有关的决策提供咨询论证，提出相关意见和建议；（六）加强行业自律，制定行规行约、业内争议处理规则，建立规范行业和会员行为的机制，督促会员单位依法经营和管理；对违反协会章程和行规行约的行为，依据章程规定进行处理；（七）法律、法规规定可以开展的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_13a0435d95ff_17 : Rule :=
  ⟨"行业协会应当发挥提供服务、规范行为、反映诉求的职能，可以在章程规定的业务范围内根据需要从事下列活动：", .candidate, ["组织市场开拓，发布国内外行业信息，编辑专业刊物，开展境内外经济技术交流与合作，开展行业调查、行业统计、评估论证、咨询、交流、培训、展览展销等服务", "协调会员之间、会员与非会员之间、会员与消费者之间涉及经营活动的争议", "代表本行业提出反倾销、反补贴、保障措施等调查申请，协助政府及其部门开展工作，组织企业参加应诉", "代表行业和会员向有关行政主管部门反映涉及会员和行业利益的意见和建议，维护会员和行业的合法权益", "参与制定并推动实施有关行业标准和行业发展规划，参与产业政策的课题研究和政策效果评估，对行业准入条件及与本行业发展有关的决策提供咨询论证，提出相关意见和建议", "加强行业自律，制定行规行约、业内争议处理规则，建立规范行业和会员行为的机制，督促会员单位依法经营和管理；对违反协会章程和行规行约的行为，依据章程规定进行处理", "法律、法规规定可以开展的其他活动"]⟩
theorem rule_13a0435d95ff_17 (e : Evidence) :
    confirmed check_13a0435d95ff_17 e = true ↔ e.sameCase = true ∧ e.common check_13a0435d95ff_17.head = .yes ∧
      (∃ s ∈ check_13a0435d95ff_17.items, matched check_13a0435d95ff_17 e s = true) ∧
      (requiresAll check_13a0435d95ff_17.mode = true → ∀ s ∈ check_13a0435d95ff_17.items, accounted check_13a0435d95ff_17 e s = true) :=
  confirmed_iff check_13a0435d95ff_17 e
set_option maxRecDepth 4096 in
example : tests check_13a0435d95ff_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十六条（节选）　下列非机动车应当经所有人居住地设区的市、县（市）公安机关交通管理部门注册登记，领取牌证后，方可上道路行驶：（一）电动自行车；（二）残疾人机动（道路型电动）轮椅车；（三）省人民政府规定应当登记的其他种类的非机动车。
连续编号分项核对·列举事项的分项归属
-/
def check_ea992f929534_26 : Rule :=
  ⟨"下列非机动车应当经所有人居住地设区的市、县（市）公安机关交通管理部门注册登记，领取牌证后，方可上道路行驶：", .candidate, ["电动自行车", "残疾人机动（道路型电动）轮椅车", "省人民政府规定应当登记的其他种类的非机动车"]⟩
theorem rule_ea992f929534_26 (e : Evidence) :
    confirmed check_ea992f929534_26 e = true ↔ e.sameCase = true ∧ e.common check_ea992f929534_26.head = .yes ∧
      (∃ s ∈ check_ea992f929534_26.items, matched check_ea992f929534_26 e s = true) ∧
      (requiresAll check_ea992f929534_26.mode = true → ∀ s ∈ check_ea992f929534_26.items, accounted check_ea992f929534_26 e s = true) :=
  confirmed_iff check_ea992f929534_26 e
set_option maxRecDepth 4096 in
example : tests check_ea992f929534_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十一条（节选）　违反道路交通安全法律、法规关于道路通行规定，有下列行为之一的，由公安机关交通管理部门处警告或者二十元罚款：（一）行人不按照交通信号灯指示通行，或者在机动车道内行走、停留；（二）行人通过路口、横过道路时，没有按照规定走人行横道或者行人过街设施；（三）乘车人向车外抛洒物品。
连续编号分项核对·择一事由的触发
-/
def check_ea992f929534_81 : Rule :=
  ⟨"违反道路交通安全法律、法规关于道路通行规定，有下列行为之一的，由公安机关交通管理部门处警告或者二十元罚款：", .reason, ["行人不按照交通信号灯指示通行，或者在机动车道内行走、停留", "行人通过路口、横过道路时，没有按照规定走人行横道或者行人过街设施", "乘车人向车外抛洒物品"]⟩
theorem rule_ea992f929534_81 (e : Evidence) :
    confirmed check_ea992f929534_81 e = true ↔ e.sameCase = true ∧ e.common check_ea992f929534_81.head = .yes ∧
      (∃ s ∈ check_ea992f929534_81.items, matched check_ea992f929534_81 e s = true) ∧
      (requiresAll check_ea992f929534_81.mode = true → ∀ s ∈ check_ea992f929534_81.items, accounted check_ea992f929534_81 e s = true) :=
  confirmed_iff check_ea992f929534_81 e
set_option maxRecDepth 4096 in
example : tests check_ea992f929534_81 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十二条（节选）　非机动车驾驶人违反道路交通安全法律、法规关于道路通行规定，有下列行为之一的，由公安机关交通管理部门处五十元罚款：（一）未按照规定悬挂号牌，故意遮挡、污损号牌；（二）醉酒驾驶；（三）不按照交通信号灯指示通行，在机动车道内行驶，或者转弯时未减速慢行、伸手示意，突然猛拐；（四）驾驶应当登记但未登记的非机动车，或者加装动力装置的自行车、三轮车；（五）非下肢残疾人驾驶残疾人机动（道路型电动）轮椅车上道路行驶，驾驶人未按照规定配合查验相关证件信息，或者搭载人员。
连续编号分项核对·择一事由的触发
-/
def check_ea992f929534_82 : Rule :=
  ⟨"非机动车驾驶人违反道路交通安全法律、法规关于道路通行规定，有下列行为之一的，由公安机关交通管理部门处五十元罚款：", .reason, ["未按照规定悬挂号牌，故意遮挡、污损号牌", "醉酒驾驶", "不按照交通信号灯指示通行，在机动车道内行驶，或者转弯时未减速慢行、伸手示意，突然猛拐", "驾驶应当登记但未登记的非机动车，或者加装动力装置的自行车、三轮车", "非下肢残疾人驾驶残疾人机动（道路型电动）轮椅车上道路行驶，驾驶人未按照规定配合查验相关证件信息，或者搭载人员"]⟩
theorem rule_ea992f929534_82 (e : Evidence) :
    confirmed check_ea992f929534_82 e = true ↔ e.sameCase = true ∧ e.common check_ea992f929534_82.head = .yes ∧
      (∃ s ∈ check_ea992f929534_82.items, matched check_ea992f929534_82 e s = true) ∧
      (requiresAll check_ea992f929534_82.mode = true → ∀ s ∈ check_ea992f929534_82.items, accounted check_ea992f929534_82 e s = true) :=
  confirmed_iff check_ea992f929534_82 e
set_option maxRecDepth 4096 in
example : tests check_ea992f929534_82 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十三条（节选）　机动车驾驶人违反道路交通安全法律、法规关于道路通行规定，有下列行为之一的，由公安机关交通管理部门处一百元罚款：（一）违反禁令标志、警告标志、禁止标线、警告标线指示；（二）不按照规定车道行驶，违反规定使用专用车道，不按照规定会车、超车，掉头、转弯时妨碍正常行驶的车辆和行人通行，或者在高速公路上不按照规定保持行车间距；（三）载物长度、宽度、高度超过规定；（四）不按照规定使用灯光，或者道路养护施工作业车辆、机械作业时未开启示警灯和危险报警闪光灯；（五）遇有交通警察检查时，未按照规定出示本人有效机动车驾驶证。
连续编号分项核对·择一事由的触发
-/
def check_ea992f929534_83 : Rule :=
  ⟨"机动车驾驶人违反道路交通安全法律、法规关于道路通行规定，有下列行为之一的，由公安机关交通管理部门处一百元罚款：", .reason, ["违反禁令标志、警告标志、禁止标线、警告标线指示", "不按照规定车道行驶，违反规定使用专用车道，不按照规定会车、超车，掉头、转弯时妨碍正常行驶的车辆和行人通行，或者在高速公路上不按照规定保持行车间距", "载物长度、宽度、高度超过规定", "不按照规定使用灯光，或者道路养护施工作业车辆、机械作业时未开启示警灯和危险报警闪光灯", "遇有交通警察检查时，未按照规定出示本人有效机动车驾驶证"]⟩
theorem rule_ea992f929534_83 (e : Evidence) :
    confirmed check_ea992f929534_83 e = true ↔ e.sameCase = true ∧ e.common check_ea992f929534_83.head = .yes ∧
      (∃ s ∈ check_ea992f929534_83.items, matched check_ea992f929534_83 e s = true) ∧
      (requiresAll check_ea992f929534_83.mode = true → ∀ s ∈ check_ea992f929534_83.items, accounted check_ea992f929534_83 e s = true) :=
  confirmed_iff check_ea992f929534_83 e
set_option maxRecDepth 4096 in
example : tests check_ea992f929534_83 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第二十三条（节选）　用人单位不得有下列影响集体协商的行为：（一）妨碍、阻挠协商代表履行职责；（二）妨碍、阻挠工会帮助、指导职工开展集体协商；（三）法律、法规规定的其他禁止性行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_7456336c1af2_23 : Rule :=
  ⟨"用人单位不得有下列影响集体协商的行为：", .prohibited, ["妨碍、阻挠协商代表履行职责", "妨碍、阻挠工会帮助、指导职工开展集体协商", "法律、法规规定的其他禁止性行为"]⟩
theorem rule_7456336c1af2_23 (e : Evidence) :
    confirmed check_7456336c1af2_23 e = true ↔ e.sameCase = true ∧ e.common check_7456336c1af2_23.head = .yes ∧
      (∃ s ∈ check_7456336c1af2_23.items, matched check_7456336c1af2_23 e s = true) ∧
      (requiresAll check_7456336c1af2_23.mode = true → ∀ s ∈ check_7456336c1af2_23.items, accounted check_7456336c1af2_23 e s = true) :=
  confirmed_iff check_7456336c1af2_23 e
set_option maxRecDepth 4096 in
example : tests check_7456336c1af2_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第二十九条（节选）　非物质文化遗产代表性项目的保护单位履行下列义务：（一）制定并实施项目保护与传承计划；（二）全面收集项目的资料、实物，并登记、整理、建档；（三）推荐项目代表性传承人，并为其开展传承提供必要条件；（四）保护项目相关的资料、实物、建（构）筑物和场所等；（五）开展项目的宣传推介活动；（六）定期向文化主管部门报告项目保护及专项资金使用情况，并接受监督；（七）配合文化主管部门和其他有关部门进行非物质文化遗产调查；（八）其他与非物质文化遗产保护相关的义务。
连续编号分项核对·列举事项的分项归属
-/
def check_3790a84de09f_29 : Rule :=
  ⟨"非物质文化遗产代表性项目的保护单位履行下列义务：", .candidate, ["制定并实施项目保护与传承计划", "全面收集项目的资料、实物，并登记、整理、建档", "推荐项目代表性传承人，并为其开展传承提供必要条件", "保护项目相关的资料、实物、建（构）筑物和场所等", "开展项目的宣传推介活动", "定期向文化主管部门报告项目保护及专项资金使用情况，并接受监督", "配合文化主管部门和其他有关部门进行非物质文化遗产调查", "其他与非物质文化遗产保护相关的义务"]⟩
theorem rule_3790a84de09f_29 (e : Evidence) :
    confirmed check_3790a84de09f_29 e = true ↔ e.sameCase = true ∧ e.common check_3790a84de09f_29.head = .yes ∧
      (∃ s ∈ check_3790a84de09f_29.items, matched check_3790a84de09f_29 e s = true) ∧
      (requiresAll check_3790a84de09f_29.mode = true → ∀ s ∈ check_3790a84de09f_29.items, accounted check_3790a84de09f_29 e s = true) :=
  confirmed_iff check_3790a84de09f_29 e
set_option maxRecDepth 4096 in
example : tests check_3790a84de09f_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十四条（节选）　县级以上地方人民政府及其有关部门应当采取下列措施，支持非物质文化遗产代表性项目的传承、传播活动：（一）记录、整理、出版有关知识、技艺资料；（二）提供必要的传承、传播活动场所；（三）提供必要的经费资助；（四）组织开展研讨、展示、表演、宣传、推介等活动；（五）促进相关的交流与合作；（六）其他有利于项目传承、传播的措施。
连续编号分项核对·列举事项的分项归属
-/
def check_3790a84de09f_34 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门应当采取下列措施，支持非物质文化遗产代表性项目的传承、传播活动：", .candidate, ["记录、整理、出版有关知识、技艺资料", "提供必要的传承、传播活动场所", "提供必要的经费资助", "组织开展研讨、展示、表演、宣传、推介等活动", "促进相关的交流与合作", "其他有利于项目传承、传播的措施"]⟩
theorem rule_3790a84de09f_34 (e : Evidence) :
    confirmed check_3790a84de09f_34 e = true ↔ e.sameCase = true ∧ e.common check_3790a84de09f_34.head = .yes ∧
      (∃ s ∈ check_3790a84de09f_34.items, matched check_3790a84de09f_34 e s = true) ∧
      (requiresAll check_3790a84de09f_34.mode = true → ∀ s ∈ check_3790a84de09f_34.items, accounted check_3790a84de09f_34 e s = true) :=
  confirmed_iff check_3790a84de09f_34 e
set_option maxRecDepth 4096 in
example : tests check_3790a84de09f_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第三十一条（节选）　市场监督管理部门在履行食品小作坊和食品摊贩食品安全监督管理职责中，有权采取下列措施，对食品小作坊和食品摊贩遵守本条例的情况进行监督检查：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品，使用的食品添加剂、食品相关产品进行抽样检验；（三）查阅、复制有关合同、票据、账簿、凭证、记录以及其他有关资料；（四）查封、扣押有证据证明不符合食品安全标准或者存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_2a254412145f_31 : Rule :=
  ⟨"市场监督管理部门在履行食品小作坊和食品摊贩食品安全监督管理职责中，有权采取下列措施，对食品小作坊和食品摊贩遵守本条例的情况进行监督检查：", .candidate, ["进入生产经营场所实施现场检查", "对生产经营的食品，使用的食品添加剂、食品相关产品进行抽样检验", "查阅、复制有关合同、票据、账簿、凭证、记录以及其他有关资料", "查封、扣押有证据证明不符合食品安全标准或者存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_2a254412145f_31 (e : Evidence) :
    confirmed check_2a254412145f_31 e = true ↔ e.sameCase = true ∧ e.common check_2a254412145f_31.head = .yes ∧
      (∃ s ∈ check_2a254412145f_31.items, matched check_2a254412145f_31 e s = true) ∧
      (requiresAll check_2a254412145f_31.mode = true → ∀ s ∈ check_2a254412145f_31.items, accounted check_2a254412145f_31 e s = true) :=
  confirmed_iff check_2a254412145f_31 e
set_option maxRecDepth 4096 in
example : tests check_2a254412145f_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
