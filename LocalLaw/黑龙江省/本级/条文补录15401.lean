import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十三条（节选）　社会力量举办的中医馆应当符合下列基本要求：（一）主要负责人应当具有中医类别执业医师资格；（二）按照诊疗科目设立诊室，设有与服务功能相适应的中药房、煎药室等相应设施；（三）诊疗场所应当体现中医药文化特点。
连续编号分项核对·逐项要求的履行记录
-/
def check_ff926fcc50f5_13 : Rule :=
  ⟨"社会力量举办的中医馆应当符合下列基本要求：", .duty, ["主要负责人应当具有中医类别执业医师资格", "按照诊疗科目设立诊室，设有与服务功能相适应的中药房、煎药室等相应设施", "诊疗场所应当体现中医药文化特点"]⟩
theorem rule_ff926fcc50f5_13 (e : Evidence) :
    confirmed check_ff926fcc50f5_13 e = true ↔ e.sameCase = true ∧ e.common check_ff926fcc50f5_13.head = .yes ∧
      (∃ s ∈ check_ff926fcc50f5_13.items, matched check_ff926fcc50f5_13 e s = true) ∧
      (requiresAll check_ff926fcc50f5_13.mode = true → ∀ s ∈ check_ff926fcc50f5_13.items, accounted check_ff926fcc50f5_13 e s = true) :=
  confirmed_iff check_ff926fcc50f5_13 e
set_option maxRecDepth 4096 in
example : tests check_ff926fcc50f5_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第二十条（节选）　具备下列条件之一的，应当建立野生药材资源保护区：（一）濒临灭绝状态的稀有珍贵野生药材物种分布的地域；（二）国家和省重点保护的野生药材物种遭到破坏，经保护能够恢复自然生态的地域；（三）资源严重减少的主要常用野生药材物种分布集中的地域；（四）对人体防病、治病具有特殊作用的野生药材分布的地域。
连续编号分项核对·择一事由的触发
-/
def check_ff926fcc50f5_20 : Rule :=
  ⟨"具备下列条件之一的，应当建立野生药材资源保护区：", .reason, ["濒临灭绝状态的稀有珍贵野生药材物种分布的地域", "国家和省重点保护的野生药材物种遭到破坏，经保护能够恢复自然生态的地域", "资源严重减少的主要常用野生药材物种分布集中的地域", "对人体防病、治病具有特殊作用的野生药材分布的地域"]⟩
theorem rule_ff926fcc50f5_20 (e : Evidence) :
    confirmed check_ff926fcc50f5_20 e = true ↔ e.sameCase = true ∧ e.common check_ff926fcc50f5_20.head = .yes ∧
      (∃ s ∈ check_ff926fcc50f5_20.items, matched check_ff926fcc50f5_20 e s = true) ∧
      (requiresAll check_ff926fcc50f5_20.mode = true → ∀ s ∈ check_ff926fcc50f5_20.items, accounted check_ff926fcc50f5_20 e s = true) :=
  confirmed_iff check_ff926fcc50f5_20 e
set_option maxRecDepth 4096 in
example : tests check_ff926fcc50f5_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第五十四条（节选）　省人民政府应当组织制定下列中药材、中药饮片相关标准或者技术规范：（一）种植养殖过程标准；（二）采收标准；（三）炮制规范；（四）包装及仓储规范；（五）其他中药材质量标准或者技术规范。
连续编号分项核对·列举事项的分项归属
-/
def check_ff926fcc50f5_54 : Rule :=
  ⟨"省人民政府应当组织制定下列中药材、中药饮片相关标准或者技术规范：", .candidate, ["种植养殖过程标准", "采收标准", "炮制规范", "包装及仓储规范", "其他中药材质量标准或者技术规范"]⟩
theorem rule_ff926fcc50f5_54 (e : Evidence) :
    confirmed check_ff926fcc50f5_54 e = true ↔ e.sameCase = true ∧ e.common check_ff926fcc50f5_54.head = .yes ∧
      (∃ s ∈ check_ff926fcc50f5_54.items, matched check_ff926fcc50f5_54 e s = true) ∧
      (requiresAll check_ff926fcc50f5_54.mode = true → ∀ s ∈ check_ff926fcc50f5_54.items, accounted check_ff926fcc50f5_54 e s = true) :=
  confirmed_iff check_ff926fcc50f5_54 e
set_option maxRecDepth 4096 in
example : tests check_ff926fcc50f5_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第五条（节选）　下列情况不应当作为代表建议、批评和意见提出：（一）涉及解决代表及其亲属个人问题的；（二）代转人民群众来信的；（三）属于检举、控告或者申诉的；（四）属于学术探讨、产品推介的；（五）缺乏实际内容、无法操作的；（六）法律、法规规定不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_9ec88050963a_5 : Rule :=
  ⟨"下列情况不应当作为代表建议、批评和意见提出：", .candidate, ["涉及解决代表及其亲属个人问题的", "代转人民群众来信的", "属于检举、控告或者申诉的", "属于学术探讨、产品推介的", "缺乏实际内容、无法操作的", "法律、法规规定不应当作为代表建议、批评和意见的"]⟩
theorem rule_9ec88050963a_5 (e : Evidence) :
    confirmed check_9ec88050963a_5 e = true ↔ e.sameCase = true ∧ e.common check_9ec88050963a_5.head = .yes ∧
      (∃ s ∈ check_9ec88050963a_5.items, matched check_9ec88050963a_5 e s = true) ∧
      (requiresAll check_9ec88050963a_5.mode = true → ∀ s ∈ check_9ec88050963a_5.items, accounted check_9ec88050963a_5 e s = true) :=
  confirmed_iff check_9ec88050963a_5 e
set_option maxRecDepth 4096 in
example : tests check_9ec88050963a_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省企业事业单位职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba
原文节选
第十五条（节选）　企业、事业单位的工会委员会是职工代表大会的工作机构，负责检查、督促职工代表大会决议、决定的执行，并承担下列日常工作：（一）提出职工代表选举方案，组织选举职工代表，将职工代表名单在本选区内进行公示；（二）提出职工代表团或者代表组的设立方案，组织代表团或者代表组选举团长或者组长；（三）提出职工代表大会主席团组成方案和专门委员会或者专门小组的设立方案；（四）征集、整理职工代表的提案，提出职工代表大会议题的建议；（五）宣传职工代表大会制度，对职工代表进行培训；（六）推荐职工董事、职工监事的候选人；（七）职工代表大会召开15日前，将职工代表大会的筹备情况、会议议题等以书面形式报上一级工会组织征求意见，上一级工会组织应当在5日内给予答复；职工代表大会结束后5日内，将会议的有关情况以书面形式报上一级工会组织备案。
连续编号分项核对·列举事项的分项归属
-/
def check_6093593b1cdf_15 : Rule :=
  ⟨"企业、事业单位的工会委员会是职工代表大会的工作机构，负责检查、督促职工代表大会决议、决定的执行，并承担下列日常工作：", .candidate, ["提出职工代表选举方案，组织选举职工代表，将职工代表名单在本选区内进行公示", "提出职工代表团或者代表组的设立方案，组织代表团或者代表组选举团长或者组长", "提出职工代表大会主席团组成方案和专门委员会或者专门小组的设立方案", "征集、整理职工代表的提案，提出职工代表大会议题的建议", "宣传职工代表大会制度，对职工代表进行培训", "推荐职工董事、职工监事的候选人", "职工代表大会召开15日前，将职工代表大会的筹备情况、会议议题等以书面形式报上一级工会组织征求意见，上一级工会组织应当在5日内给予答复；职工代表大会结束后5日内，将会议的有关情况以书面形式报上一级工会组织备案"]⟩
theorem rule_6093593b1cdf_15 (e : Evidence) :
    confirmed check_6093593b1cdf_15 e = true ↔ e.sameCase = true ∧ e.common check_6093593b1cdf_15.head = .yes ∧
      (∃ s ∈ check_6093593b1cdf_15.items, matched check_6093593b1cdf_15 e s = true) ∧
      (requiresAll check_6093593b1cdf_15.mode = true → ∀ s ∈ check_6093593b1cdf_15.items, accounted check_6093593b1cdf_15 e s = true) :=
  confirmed_iff check_6093593b1cdf_15 e
set_option maxRecDepth 4096 in
example : tests check_6093593b1cdf_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第八十八条（节选）　县级以上营商环境主管部门可以通过下列方式开展营商环境监督工作，各级人民政府和有关部门及其工作人员应当配合：（一）组织督查、专项检查、明察暗访；（二）受理投诉举报，开展个案调查；（三）会同相关部门共同开展检查、调查；（四）约谈有关单位负责人或者相关工作人员；（五）向有关单位和人员了解情况，制作笔录；（六）封存、暂扣、调取有关案卷、票据、账簿、文件等资料；（七）网上政务服务监督；（八）通报并公开曝光损害营商环境典型案件；（九）法律、法规、规章规定的其他监督方式。
连续编号分项核对·列举事项的分项归属
-/
def check_d525f3e32ae3_88 : Rule :=
  ⟨"县级以上营商环境主管部门可以通过下列方式开展营商环境监督工作，各级人民政府和有关部门及其工作人员应当配合：", .candidate, ["组织督查、专项检查、明察暗访", "受理投诉举报，开展个案调查", "会同相关部门共同开展检查、调查", "约谈有关单位负责人或者相关工作人员", "向有关单位和人员了解情况，制作笔录", "封存、暂扣、调取有关案卷、票据、账簿、文件等资料", "网上政务服务监督", "通报并公开曝光损害营商环境典型案件", "法律、法规、规章规定的其他监督方式"]⟩
theorem rule_d525f3e32ae3_88 (e : Evidence) :
    confirmed check_d525f3e32ae3_88 e = true ↔ e.sameCase = true ∧ e.common check_d525f3e32ae3_88.head = .yes ∧
      (∃ s ∈ check_d525f3e32ae3_88.items, matched check_d525f3e32ae3_88 e s = true) ∧
      (requiresAll check_d525f3e32ae3_88.mode = true → ∀ s ∈ check_d525f3e32ae3_88.items, accounted check_d525f3e32ae3_88 e s = true) :=
  confirmed_iff check_d525f3e32ae3_88 e
set_option maxRecDepth 4096 in
example : tests check_d525f3e32ae3_88 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第九条（节选）　县级以上人民政府应当引导科技创新与产业创新深度融合，通过政府采购、研究开发资助、奖励、后补助、发布产业技术指导目录、示范推广等方式，支持下列科技成果转化项目：（一）能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的现代化产业的；（二）能够显著提高国家安全能力和公共安全水平的；（三）能够合理开发和利用资源、提高资源利用效率、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾救灾能力的；（四）能够改善民生和提高公共健康水平的；（五）能够促进现代农业或者农村经济发展的；（六）能够加快民族地区、边远地区、欠发达地区社会经济发展的；（七）能够促进资源型城市转型升级的；（八）能够促进区域协调发展的；（九）能够显著提高信息化、智能化水平和核心技术创新能力的；（十）其他有利于培育新质生产力、具有显著社会效益的。
连续编号分项核对·列举事项的分项归属
-/
def check_e2406d99cb28_9 : Rule :=
  ⟨"县级以上人民政府应当引导科技创新与产业创新深度融合，通过政府采购、研究开发资助、奖励、后补助、发布产业技术指导目录、示范推广等方式，支持下列科技成果转化项目：", .candidate, ["能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的现代化产业的", "能够显著提高国家安全能力和公共安全水平的", "能够合理开发和利用资源、提高资源利用效率、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾救灾能力的", "能够改善民生和提高公共健康水平的", "能够促进现代农业或者农村经济发展的", "能够加快民族地区、边远地区、欠发达地区社会经济发展的", "能够促进资源型城市转型升级的", "能够促进区域协调发展的", "能够显著提高信息化、智能化水平和核心技术创新能力的", "其他有利于培育新质生产力、具有显著社会效益的"]⟩
theorem rule_e2406d99cb28_9 (e : Evidence) :
    confirmed check_e2406d99cb28_9 e = true ↔ e.sameCase = true ∧ e.common check_e2406d99cb28_9.head = .yes ∧
      (∃ s ∈ check_e2406d99cb28_9.items, matched check_e2406d99cb28_9 e s = true) ∧
      (requiresAll check_e2406d99cb28_9.mode = true → ∀ s ∈ check_e2406d99cb28_9.items, accounted check_e2406d99cb28_9 e s = true) :=
  confirmed_iff check_e2406d99cb28_9 e
set_option maxRecDepth 4096 in
example : tests check_e2406d99cb28_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十条（节选）　下列单位应当设立内部审计机构：（一）实行省级垂直管理的机关；（二）年度行政事业性收费、罚没收入、预算外资金、专项资金数额较大的机关以及事业单位；（三）国有地方金融机构；（四）上市公司；（五）大中型国有企业和国有资产占控股地位的企业；（六）法律、法规规定的其他应当设立内部审计机构的单位。
连续编号分项核对·列举事项的分项归属
-/
def check_b8a8b0246b34_10 : Rule :=
  ⟨"下列单位应当设立内部审计机构：", .candidate, ["实行省级垂直管理的机关", "年度行政事业性收费、罚没收入、预算外资金、专项资金数额较大的机关以及事业单位", "国有地方金融机构", "上市公司", "大中型国有企业和国有资产占控股地位的企业", "法律、法规规定的其他应当设立内部审计机构的单位"]⟩
theorem rule_b8a8b0246b34_10 (e : Evidence) :
    confirmed check_b8a8b0246b34_10 e = true ↔ e.sameCase = true ∧ e.common check_b8a8b0246b34_10.head = .yes ∧
      (∃ s ∈ check_b8a8b0246b34_10.items, matched check_b8a8b0246b34_10 e s = true) ∧
      (requiresAll check_b8a8b0246b34_10.mode = true → ∀ s ∈ check_b8a8b0246b34_10.items, accounted check_b8a8b0246b34_10 e s = true) :=
  confirmed_iff check_b8a8b0246b34_10 e
set_option maxRecDepth 4096 in
example : tests check_b8a8b0246b34_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十五条（节选）　在实施内部审计过程中，对于被审计单位或者人员的下列情形，应当作出审计决定：（一）应缴未缴、偷逃税款；（二）隐瞒、截留收入和利润，乱挤、乱摊成本和费用；（三）挤占、挪用专项资金；（四）不依法设置会计账簿或者私设会计账簿；（五）编制虚假财务会计报告；（六）虚报产量、产值和原材料消耗；（七）挥霍国家资产或者造成国家资产流失；（八）违反发票和现金管理规定；（九）违反财经法律、法规、规章的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_b8a8b0246b34_25 : Rule :=
  ⟨"在实施内部审计过程中，对于被审计单位或者人员的下列情形，应当作出审计决定：", .candidate, ["应缴未缴、偷逃税款", "隐瞒、截留收入和利润，乱挤、乱摊成本和费用", "挤占、挪用专项资金", "不依法设置会计账簿或者私设会计账簿", "编制虚假财务会计报告", "虚报产量、产值和原材料消耗", "挥霍国家资产或者造成国家资产流失", "违反发票和现金管理规定", "违反财经法律、法规、规章的其他情形"]⟩
theorem rule_b8a8b0246b34_25 (e : Evidence) :
    confirmed check_b8a8b0246b34_25 e = true ↔ e.sameCase = true ∧ e.common check_b8a8b0246b34_25.head = .yes ∧
      (∃ s ∈ check_b8a8b0246b34_25.items, matched check_b8a8b0246b34_25 e s = true) ∧
      (requiresAll check_b8a8b0246b34_25.mode = true → ∀ s ∈ check_b8a8b0246b34_25.items, accounted check_b8a8b0246b34_25 e s = true) :=
  confirmed_iff check_b8a8b0246b34_25 e
set_option maxRecDepth 4096 in
example : tests check_b8a8b0246b34_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十六条（节选）　符合下列条件的农业生产经营主体，可以从持有农产品气候品质评价证书的县级人民政府免费领取使用农产品气候品质评价标识：（一）农产品产自评价确认的地域范围；（二）农产品具有注册商标和独立包装；（三）提供能够正确、规范使用农产品气候品质评价标识，遵守农产品质量安全、食品安全相关法律、法规的书面承诺。
连续编号分项核对·列举事项的分项归属
-/
def check_d1fd2b37119a_26 : Rule :=
  ⟨"符合下列条件的农业生产经营主体，可以从持有农产品气候品质评价证书的县级人民政府免费领取使用农产品气候品质评价标识：", .candidate, ["农产品产自评价确认的地域范围", "农产品具有注册商标和独立包装", "提供能够正确、规范使用农产品气候品质评价标识，遵守农产品质量安全、食品安全相关法律、法规的书面承诺"]⟩
theorem rule_d1fd2b37119a_26 (e : Evidence) :
    confirmed check_d1fd2b37119a_26 e = true ↔ e.sameCase = true ∧ e.common check_d1fd2b37119a_26.head = .yes ∧
      (∃ s ∈ check_d1fd2b37119a_26.items, matched check_d1fd2b37119a_26 e s = true) ∧
      (requiresAll check_d1fd2b37119a_26.mode = true → ∀ s ∈ check_d1fd2b37119a_26.items, accounted check_d1fd2b37119a_26 e s = true) :=
  confirmed_iff check_d1fd2b37119a_26 e
set_option maxRecDepth 4096 in
example : tests check_d1fd2b37119a_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十条（节选）　各级农业行政主管部门应当组织推广下列技术：（一）农林废弃物生物质气化、固化、液化、炭化和发电技术；（二）利用非耕地种植能源植物和薪炭林营造技术；（三）利用太阳能取暖、热水、干燥、种植、养殖等技术；（四）小型风能、微水能和太阳能光伏发电技术；（五）农村生产生活污水沼气净化技术；（六）用于农村生产、生活的地热利用技术；（七）先进适用的农产品加工、太阳房、节能农宅、生物质高效炉灶等生产生活节能技术；（八）其他先进适用的农村可再生能源技术。
连续编号分项核对·列举事项的分项归属
-/
def check_fbffbd5cd8bd_10 : Rule :=
  ⟨"各级农业行政主管部门应当组织推广下列技术：", .candidate, ["农林废弃物生物质气化、固化、液化、炭化和发电技术", "利用非耕地种植能源植物和薪炭林营造技术", "利用太阳能取暖、热水、干燥、种植、养殖等技术", "小型风能、微水能和太阳能光伏发电技术", "农村生产生活污水沼气净化技术", "用于农村生产、生活的地热利用技术", "先进适用的农产品加工、太阳房、节能农宅、生物质高效炉灶等生产生活节能技术", "其他先进适用的农村可再生能源技术"]⟩
theorem rule_fbffbd5cd8bd_10 (e : Evidence) :
    confirmed check_fbffbd5cd8bd_10 e = true ↔ e.sameCase = true ∧ e.common check_fbffbd5cd8bd_10.head = .yes ∧
      (∃ s ∈ check_fbffbd5cd8bd_10.items, matched check_fbffbd5cd8bd_10 e s = true) ∧
      (requiresAll check_fbffbd5cd8bd_10.mode = true → ∀ s ∈ check_fbffbd5cd8bd_10.items, accounted check_fbffbd5cd8bd_10 e s = true) :=
  confirmed_iff check_fbffbd5cd8bd_10 e
set_option maxRecDepth 4096 in
example : tests check_fbffbd5cd8bd_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十一条（节选）　政府投资兴建的下列农村可再生能源开发利用工程项目，应当执行相关的行业管理规定和专业技术标准：（一）单池容积二百立方米以上的沼气工程；（二）日供气量四百立方米以上的秸秆气化工程；（三）年产五千吨以上的生物质固化工程；（四）一千瓦以上的太阳能光伏电站、五千瓦以上十千瓦以下的风力发电站；（五）集热面积三百平方米以上的太阳能供热系统；（六）其他大、中型农村可再生能源工程。
连续编号分项核对·列举事项的分项归属
-/
def check_fbffbd5cd8bd_31 : Rule :=
  ⟨"政府投资兴建的下列农村可再生能源开发利用工程项目，应当执行相关的行业管理规定和专业技术标准：", .candidate, ["单池容积二百立方米以上的沼气工程", "日供气量四百立方米以上的秸秆气化工程", "年产五千吨以上的生物质固化工程", "一千瓦以上的太阳能光伏电站、五千瓦以上十千瓦以下的风力发电站", "集热面积三百平方米以上的太阳能供热系统", "其他大、中型农村可再生能源工程"]⟩
theorem rule_fbffbd5cd8bd_31 (e : Evidence) :
    confirmed check_fbffbd5cd8bd_31 e = true ↔ e.sameCase = true ∧ e.common check_fbffbd5cd8bd_31.head = .yes ∧
      (∃ s ∈ check_fbffbd5cd8bd_31.items, matched check_fbffbd5cd8bd_31 e s = true) ∧
      (requiresAll check_fbffbd5cd8bd_31.mode = true → ∀ s ∈ check_fbffbd5cd8bd_31.items, accounted check_fbffbd5cd8bd_31 e s = true) :=
  confirmed_iff check_fbffbd5cd8bd_31 e
set_option maxRecDepth 4096 in
example : tests check_fbffbd5cd8bd_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十四条（节选）　农民专业合作社从事下列活动，有关部门应当给予支持和优惠：（一）从事种植业、养殖业，其种植、养殖环节用电，执行农业生产电价；（二）对农民专业合作社运输鲜活农产品的车辆按照国家和省的有关规定减免车辆通行费，开设鲜活农产品绿色通道。
连续编号分项核对·列举事项的分项归属
-/
def check_6d6745983cbc_24 : Rule :=
  ⟨"农民专业合作社从事下列活动，有关部门应当给予支持和优惠：", .candidate, ["从事种植业、养殖业，其种植、养殖环节用电，执行农业生产电价", "对农民专业合作社运输鲜活农产品的车辆按照国家和省的有关规定减免车辆通行费，开设鲜活农产品绿色通道"]⟩
theorem rule_6d6745983cbc_24 (e : Evidence) :
    confirmed check_6d6745983cbc_24 e = true ↔ e.sameCase = true ∧ e.common check_6d6745983cbc_24.head = .yes ∧
      (∃ s ∈ check_6d6745983cbc_24.items, matched check_6d6745983cbc_24 e s = true) ∧
      (requiresAll check_6d6745983cbc_24.mode = true → ∀ s ∈ check_6d6745983cbc_24.items, accounted check_6d6745983cbc_24 e s = true) :=
  confirmed_iff check_6d6745983cbc_24 e
set_option maxRecDepth 4096 in
example : tests check_6d6745983cbc_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第三十二条（节选）　职工基本医疗保险个人账户可以用于支付下列费用：（一）参保人员在定点医疗机构或者定点零售药店发生的政策范围内自付费用；（二）参保人员及其配偶、父母、子女在定点医疗机构就医发生的由个人负担的医疗费用，在定点零售药店购买药品、医疗器械、医用耗材发生的由个人负担的费用；（三）参保人员的配偶、父母、子女参加城乡居民基本医疗保险等个人缴费。
连续编号分项核对·列举事项的分项归属
-/
def check_afcbd31cdcbd_32 : Rule :=
  ⟨"职工基本医疗保险个人账户可以用于支付下列费用：", .candidate, ["参保人员在定点医疗机构或者定点零售药店发生的政策范围内自付费用", "参保人员及其配偶、父母、子女在定点医疗机构就医发生的由个人负担的医疗费用，在定点零售药店购买药品、医疗器械、医用耗材发生的由个人负担的费用", "参保人员的配偶、父母、子女参加城乡居民基本医疗保险等个人缴费"]⟩
theorem rule_afcbd31cdcbd_32 (e : Evidence) :
    confirmed check_afcbd31cdcbd_32 e = true ↔ e.sameCase = true ∧ e.common check_afcbd31cdcbd_32.head = .yes ∧
      (∃ s ∈ check_afcbd31cdcbd_32.items, matched check_afcbd31cdcbd_32 e s = true) ∧
      (requiresAll check_afcbd31cdcbd_32.mode = true → ∀ s ∈ check_afcbd31cdcbd_32.items, accounted check_afcbd31cdcbd_32 e s = true) :=
  confirmed_iff check_afcbd31cdcbd_32 e
set_option maxRecDepth 4096 in
example : tests check_afcbd31cdcbd_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第四十二条（节选）　定点医药机构违反服务协议使用医疗保障基金的，医疗保障经办机构可以督促其履行服务协议，并按照服务协议约定采取下列处理方式：（一）约谈法定代表人、主要负责人或者实际控制人；（二）暂停或者不予拨付费用；（三）不予支付或者追回已经支付的违规医保费用；（四）中止相关责任人员或者所在部门涉及医疗保障基金使用的医药服务；（五）要求支付违约金；（六）中止或者解除服务协议。
连续编号分项核对·列举事项的分项归属
-/
def check_afcbd31cdcbd_42 : Rule :=
  ⟨"定点医药机构违反服务协议使用医疗保障基金的，医疗保障经办机构可以督促其履行服务协议，并按照服务协议约定采取下列处理方式：", .candidate, ["约谈法定代表人、主要负责人或者实际控制人", "暂停或者不予拨付费用", "不予支付或者追回已经支付的违规医保费用", "中止相关责任人员或者所在部门涉及医疗保障基金使用的医药服务", "要求支付违约金", "中止或者解除服务协议"]⟩
theorem rule_afcbd31cdcbd_42 (e : Evidence) :
    confirmed check_afcbd31cdcbd_42 e = true ↔ e.sameCase = true ∧ e.common check_afcbd31cdcbd_42.head = .yes ∧
      (∃ s ∈ check_afcbd31cdcbd_42.items, matched check_afcbd31cdcbd_42 e s = true) ∧
      (requiresAll check_afcbd31cdcbd_42.mode = true → ∀ s ∈ check_afcbd31cdcbd_42.items, accounted check_afcbd31cdcbd_42 e s = true) :=
  confirmed_iff check_afcbd31cdcbd_42 e
set_option maxRecDepth 4096 in
example : tests check_afcbd31cdcbd_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十条（节选）　经营者不得在商品、包装、说明书、价格标签上作下列虚假的或者引人误解的表示:（一）伪造或者冒用认证标志、名优标志等质量标志，使用被取消的质量标志;（二）冒充专利产品，假冒他人专利，使用失效的专利号码;（三）伪造或者冒用质量检验合格证、许可证、准产证，伪造或者冒用研制、监制者的名称;（四）伪造或者冒用商品的产地、加工地，伪造或者冒用他人厂址，在国内销售的商品不用中文标明产品名称、厂名和厂址;（五）对商品的性能、用途、规格、等级、重量、数量、制作成分和含量等作虚假表达;（六）伪造商品生产日期、安全使用期和有效期限或者对其作模糊标注。
连续编号分项核对·列举禁令的行为命中
-/
def check_edfff2d48ad5_10 : Rule :=
  ⟨"经营者不得在商品、包装、说明书、价格标签上作下列虚假的或者引人误解的表示:", .prohibited, ["伪造或者冒用认证标志、名优标志等质量标志，使用被取消的质量标志", "冒充专利产品，假冒他人专利，使用失效的专利号码", "伪造或者冒用质量检验合格证、许可证、准产证，伪造或者冒用研制、监制者的名称", "伪造或者冒用商品的产地、加工地，伪造或者冒用他人厂址，在国内销售的商品不用中文标明产品名称、厂名和厂址", "对商品的性能、用途、规格、等级、重量、数量、制作成分和含量等作虚假表达", "伪造商品生产日期、安全使用期和有效期限或者对其作模糊标注"]⟩
theorem rule_edfff2d48ad5_10 (e : Evidence) :
    confirmed check_edfff2d48ad5_10 e = true ↔ e.sameCase = true ∧ e.common check_edfff2d48ad5_10.head = .yes ∧
      (∃ s ∈ check_edfff2d48ad5_10.items, matched check_edfff2d48ad5_10 e s = true) ∧
      (requiresAll check_edfff2d48ad5_10.mode = true → ∀ s ∈ check_edfff2d48ad5_10.items, accounted check_edfff2d48ad5_10 e s = true) :=
  confirmed_iff check_edfff2d48ad5_10 e
set_option maxRecDepth 4096 in
example : tests check_edfff2d48ad5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第十一条（节选）　省司法鉴定工作委员会负责以下工作：（一）指导、协调全省司法鉴定工作；（二）协调省内疑难、复杂、有重大社会影响的相关司法鉴定问题；（三）建立、完善省司法鉴定工作委员会专家库并制定工作规范。
连续编号分项核对·列举事项的分项归属
-/
def check_a7757cac9279_11 : Rule :=
  ⟨"省司法鉴定工作委员会负责以下工作：", .candidate, ["指导、协调全省司法鉴定工作", "协调省内疑难、复杂、有重大社会影响的相关司法鉴定问题", "建立、完善省司法鉴定工作委员会专家库并制定工作规范"]⟩
theorem rule_a7757cac9279_11 (e : Evidence) :
    confirmed check_a7757cac9279_11 e = true ↔ e.sameCase = true ∧ e.common check_a7757cac9279_11.head = .yes ∧
      (∃ s ∈ check_a7757cac9279_11.items, matched check_a7757cac9279_11 e s = true) ∧
      (requiresAll check_a7757cac9279_11.mode = true → ∀ s ∈ check_a7757cac9279_11.items, accounted check_a7757cac9279_11 e s = true) :=
  confirmed_iff check_a7757cac9279_11 e
set_option maxRecDepth 4096 in
example : tests check_a7757cac9279_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第二十八条（节选）　有下列情形之一的，司法鉴定机构应当中止鉴定，并书面告知委托人：(一)鉴定材料处于不稳定状态的;(二)被鉴定人不能在规定的时间、地点接受检验的;(三)因特殊检验需预约时间或者等待检验结果的;(四)须补充鉴定材料的;（五）双方书面约定的其他中止鉴定的情形。
连续编号分项核对·择一事由的触发
-/
def check_a7757cac9279_28 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构应当中止鉴定，并书面告知委托人：", .reason, ["鉴定材料处于不稳定状态的", "被鉴定人不能在规定的时间、地点接受检验的", "因特殊检验需预约时间或者等待检验结果的", "须补充鉴定材料的", "双方书面约定的其他中止鉴定的情形"]⟩
theorem rule_a7757cac9279_28 (e : Evidence) :
    confirmed check_a7757cac9279_28 e = true ↔ e.sameCase = true ∧ e.common check_a7757cac9279_28.head = .yes ∧
      (∃ s ∈ check_a7757cac9279_28.items, matched check_a7757cac9279_28 e s = true) ∧
      (requiresAll check_a7757cac9279_28.mode = true → ∀ s ∈ check_a7757cac9279_28.items, accounted check_a7757cac9279_28 e s = true) :=
  confirmed_iff check_a7757cac9279_28 e
set_option maxRecDepth 4096 in
example : tests check_a7757cac9279_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十六条（节选）　制定机关未按照处理计划或者书面审查意见修改、废止规范性文件的，备案审查工作机构依法提出下列建议，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_f488c3c61add_36 : Rule :=
  ⟨"制定机关未按照处理计划或者书面审查意见修改、废止规范性文件的，备案审查工作机构依法提出下列建议，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销"]⟩
theorem rule_f488c3c61add_36 (e : Evidence) :
    confirmed check_f488c3c61add_36 e = true ↔ e.sameCase = true ∧ e.common check_f488c3c61add_36.head = .yes ∧
      (∃ s ∈ check_f488c3c61add_36.items, matched check_f488c3c61add_36 e s = true) ∧
      (requiresAll check_f488c3c61add_36.mode = true → ∀ s ∈ check_f488c3c61add_36.items, accounted check_f488c3c61add_36 e s = true) :=
  confirmed_iff check_f488c3c61add_36 e
set_option maxRecDepth 4096 in
example : tests check_f488c3c61add_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第九条（节选）　格式条款不准含有下列内容：(一)免除或者部分免除经营者造成消费者死亡或者人身伤害的法律责任；(二)免除或者部分免除经营者因为故意或者过失造成消费者财产损失而应当承担的赔偿责任；(三)免除经营者应当承担的合同基本义务；(四)免除或者部分免除经营者对其所提供的商品或者服务应当负有的保修、更换、退货责任；(五)限制消费者依法变更或者终止合同的权利；(六)限制消费者对合同争议提起诉讼或者申请仲裁的权利；(七)规定消费者支付的违约金或者损害赔偿金超过合理数额；(八)规定消费者承担应当由经营者承担的经营风险责任；(九)规定经营者提供非政府定价或者非政府指导价格的商品或者服务价格上涨，而消费者不得拒绝履行该合同；(十)规定消费者对于因经营者提供的商品或者服务受到的损害，不享有请求赔偿的权利；(十一)规定经营者单方享有对合同的解释权；(十二)违反法律、法规规定的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_89e90b813dbc_9 : Rule :=
  ⟨"格式条款不准含有下列内容：", .candidate, ["免除或者部分免除经营者造成消费者死亡或者人身伤害的法律责任", "免除或者部分免除经营者因为故意或者过失造成消费者财产损失而应当承担的赔偿责任", "免除经营者应当承担的合同基本义务", "免除或者部分免除经营者对其所提供的商品或者服务应当负有的保修、更换、退货责任", "限制消费者依法变更或者终止合同的权利", "限制消费者对合同争议提起诉讼或者申请仲裁的权利", "规定消费者支付的违约金或者损害赔偿金超过合理数额", "规定消费者承担应当由经营者承担的经营风险责任", "规定经营者提供非政府定价或者非政府指导价格的商品或者服务价格上涨，而消费者不得拒绝履行该合同", "规定消费者对于因经营者提供的商品或者服务受到的损害，不享有请求赔偿的权利", "规定经营者单方享有对合同的解释权", "违反法律、法规规定的其他内容"]⟩
theorem rule_89e90b813dbc_9 (e : Evidence) :
    confirmed check_89e90b813dbc_9 e = true ↔ e.sameCase = true ∧ e.common check_89e90b813dbc_9.head = .yes ∧
      (∃ s ∈ check_89e90b813dbc_9.items, matched check_89e90b813dbc_9 e s = true) ∧
      (requiresAll check_89e90b813dbc_9.mode = true → ∀ s ∈ check_89e90b813dbc_9.items, accounted check_89e90b813dbc_9 e s = true) :=
  confirmed_iff check_89e90b813dbc_9 e
set_option maxRecDepth 4096 in
example : tests check_89e90b813dbc_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第十七条（节选）　工商行政管理部门在对格式条款进行监督检查时，可以采取下列措施：(一)对经营者的经营场所实施现场检查；(二)查阅、复制与违法行为有关的资料；(三)法律、行政法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_89e90b813dbc_17 : Rule :=
  ⟨"工商行政管理部门在对格式条款进行监督检查时，可以采取下列措施：", .candidate, ["对经营者的经营场所实施现场检查", "查阅、复制与违法行为有关的资料", "法律、行政法规规定的其他措施"]⟩
theorem rule_89e90b813dbc_17 (e : Evidence) :
    confirmed check_89e90b813dbc_17 e = true ↔ e.sameCase = true ∧ e.common check_89e90b813dbc_17.head = .yes ∧
      (∃ s ∈ check_89e90b813dbc_17.items, matched check_89e90b813dbc_17 e s = true) ∧
      (requiresAll check_89e90b813dbc_17.mode = true → ∀ s ∈ check_89e90b813dbc_17.items, accounted check_89e90b813dbc_17 e s = true) :=
  confirmed_iff check_89e90b813dbc_17 e
set_option maxRecDepth 4096 in
example : tests check_89e90b813dbc_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第十条（节选）　县级以上宣传部门应当会同人民政府发展和改革、财政、教育、人力资源和社会保障、卫生健康、应急管理、文化和旅游、新闻出版、广播电视、司法行政、科学技术、民族宗教、民政、体育等主管部门和社会科学界联合会(以下简称社科联)、工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、作家协会、残疾人联合会等人民团体，建立哲学社会科学普及工作联席会议制度，履行下列职责：（一）研究拟定哲学社会科学普及规划和计划；（二）提出哲学社会科学普及事业发展的措施、意见和建议；（三）协调解决哲学社会科学普及工作中的重大问题；（四）研究部署哲学社会科学普及的其他重要工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_0f36afe8b8b3_10 : Rule :=
  ⟨"县级以上宣传部门应当会同人民政府发展和改革、财政、教育、人力资源和社会保障、卫生健康、应急管理、文化和旅游、新闻出版、广播电视、司法行政、科学技术、民族宗教、民政、体育等主管部门和社会科学界联合会(以下简称社科联)、工会、共产主义青年团、妇女联合会、科学技术协会、文学艺术界联合会、作家协会、残疾人联合会等人民团体，建立哲学社会科学普及工作联席会议制度，履行下列职责：", .duty, ["研究拟定哲学社会科学普及规划和计划", "提出哲学社会科学普及事业发展的措施、意见和建议", "协调解决哲学社会科学普及工作中的重大问题", "研究部署哲学社会科学普及的其他重要工作"]⟩
theorem rule_0f36afe8b8b3_10 (e : Evidence) :
    confirmed check_0f36afe8b8b3_10 e = true ↔ e.sameCase = true ∧ e.common check_0f36afe8b8b3_10.head = .yes ∧
      (∃ s ∈ check_0f36afe8b8b3_10.items, matched check_0f36afe8b8b3_10 e s = true) ∧
      (requiresAll check_0f36afe8b8b3_10.mode = true → ∀ s ∈ check_0f36afe8b8b3_10.items, accounted check_0f36afe8b8b3_10 e s = true) :=
  confirmed_iff check_0f36afe8b8b3_10 e
set_option maxRecDepth 4096 in
example : tests check_0f36afe8b8b3_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十九条（节选）　省人民政府授权的机构，依照有关法律、法规和本条例的规定，对市、县级人民政府下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地节约集约利用情况；（三）国土空间规划编制和实施情况；（四）国家有关土地管理重大政策落实情况；（五）土地管理法律、法规执行情况；（六）其他土地利用和土地管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_c35184502caf_49 : Rule :=
  ⟨"省人民政府授权的机构，依照有关法律、法规和本条例的规定，对市、县级人民政府下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地节约集约利用情况", "国土空间规划编制和实施情况", "国家有关土地管理重大政策落实情况", "土地管理法律、法规执行情况", "其他土地利用和土地管理情况"]⟩
theorem rule_c35184502caf_49 (e : Evidence) :
    confirmed check_c35184502caf_49 e = true ↔ e.sameCase = true ∧ e.common check_c35184502caf_49.head = .yes ∧
      (∃ s ∈ check_c35184502caf_49.items, matched check_c35184502caf_49 e s = true) ∧
      (requiresAll check_c35184502caf_49.mode = true → ∀ s ∈ check_c35184502caf_49.items, accounted check_c35184502caf_49 e s = true) :=
  confirmed_iff check_c35184502caf_49 e
set_option maxRecDepth 4096 in
example : tests check_c35184502caf_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第二十四条（节选）　单位和个人违反本条例规定，有下列情形之一的，由城市清除冰雪主管部门或者实行相对集中行政处罚权的部门按照下列规定予以行政处罚：（一）未按照规定和技术标准使用融雪剂的，处以每平方米500元罚款;（二）未按照要求堆放或者运送含有融雪剂冰雪的，处以每立方米500元罚款。
连续编号分项核对·择一事由的触发
-/
def check_b7c3712e1ee0_24 : Rule :=
  ⟨"单位和个人违反本条例规定，有下列情形之一的，由城市清除冰雪主管部门或者实行相对集中行政处罚权的部门按照下列规定予以行政处罚：", .reason, ["未按照规定和技术标准使用融雪剂的，处以每平方米500元罚款", "未按照要求堆放或者运送含有融雪剂冰雪的，处以每立方米500元罚款"]⟩
theorem rule_b7c3712e1ee0_24 (e : Evidence) :
    confirmed check_b7c3712e1ee0_24 e = true ↔ e.sameCase = true ∧ e.common check_b7c3712e1ee0_24.head = .yes ∧
      (∃ s ∈ check_b7c3712e1ee0_24.items, matched check_b7c3712e1ee0_24 e s = true) ∧
      (requiresAll check_b7c3712e1ee0_24.mode = true → ∀ s ∈ check_b7c3712e1ee0_24.items, accounted check_b7c3712e1ee0_24 e s = true) :=
  confirmed_iff check_b7c3712e1ee0_24 e
set_option maxRecDepth 4096 in
example : tests check_b7c3712e1ee0_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十六条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当依法公开下列信息，为公众参与和监督大气环境保护提供便利：（一）大气环境质量信息；（二）重点大气污染物排放控制和削减情况；（三）污染源监督性监测情况；（四）监督检查商品煤、车用成品油、高污染燃料禁燃区内高污染燃料的生产、加工、销售和使用等情况；（五）与大气环境保护相关的行政许可和行政处罚等信息；（六）突发大气污染环境事件以及应对情况；（七）其他依法应当公开的环境信息。
连续编号分项核对·逐项要求的履行记录
-/
def check_97badc8bd6e7_16 : Rule :=
  ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当依法公开下列信息，为公众参与和监督大气环境保护提供便利：", .duty, ["大气环境质量信息", "重点大气污染物排放控制和削减情况", "污染源监督性监测情况", "监督检查商品煤、车用成品油、高污染燃料禁燃区内高污染燃料的生产、加工、销售和使用等情况", "与大气环境保护相关的行政许可和行政处罚等信息", "突发大气污染环境事件以及应对情况", "其他依法应当公开的环境信息"]⟩
theorem rule_97badc8bd6e7_16 (e : Evidence) :
    confirmed check_97badc8bd6e7_16 e = true ↔ e.sameCase = true ∧ e.common check_97badc8bd6e7_16.head = .yes ∧
      (∃ s ∈ check_97badc8bd6e7_16.items, matched check_97badc8bd6e7_16 e s = true) ∧
      (requiresAll check_97badc8bd6e7_16.mode = true → ∀ s ∈ check_97badc8bd6e7_16.items, accounted check_97badc8bd6e7_16 e s = true) :=
  confirmed_iff check_97badc8bd6e7_16 e
set_option maxRecDepth 4096 in
example : tests check_97badc8bd6e7_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第九条（节选）　基准气候站、基本气象站、一般气象站和自动气象站观测场周边探测环境的保护范围：（一）观测场边缘与周围建筑物、树木等其他遮挡物的距离，为该遮挡物高度的十倍以远；（二）观测场边缘距铁路路基200米以远，距水库等大型水体100米以远、并在水工程保护范围之外，距公路路基30米以远；（三）观测场边缘距对观测有影响的热源、电磁辐射、化工污染、烟尘等源体500米以远；禁止向观测场周围50米以内排放废水、废气、堆弃垃圾。
连续编号分项核对·列举事项的分项归属
-/
def check_7e0b5c96dda3_9 : Rule :=
  ⟨"基准气候站、基本气象站、一般气象站和自动气象站观测场周边探测环境的保护范围：", .candidate, ["观测场边缘与周围建筑物、树木等其他遮挡物的距离，为该遮挡物高度的十倍以远", "观测场边缘距铁路路基200米以远，距水库等大型水体100米以远、并在水工程保护范围之外，距公路路基30米以远", "观测场边缘距对观测有影响的热源、电磁辐射、化工污染、烟尘等源体500米以远；禁止向观测场周围50米以内排放废水、废气、堆弃垃圾"]⟩
theorem rule_7e0b5c96dda3_9 (e : Evidence) :
    confirmed check_7e0b5c96dda3_9 e = true ↔ e.sameCase = true ∧ e.common check_7e0b5c96dda3_9.head = .yes ∧
      (∃ s ∈ check_7e0b5c96dda3_9.items, matched check_7e0b5c96dda3_9 e s = true) ∧
      (requiresAll check_7e0b5c96dda3_9.mode = true → ∀ s ∈ check_7e0b5c96dda3_9.items, accounted check_7e0b5c96dda3_9 e s = true) :=
  confirmed_iff check_7e0b5c96dda3_9 e
set_option maxRecDepth 4096 in
example : tests check_7e0b5c96dda3_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十三条（节选）　下列种子为假种子：（一）以非种子冒充种子或者以此种品种种子冒充其他品种种子的；（二）种子种类、品种与标签标注的内容不符或者没有标签的。
连续编号分项核对·列举事项的分项归属
-/
def check_9c206fe880b5_13 : Rule :=
  ⟨"下列种子为假种子：", .candidate, ["以非种子冒充种子或者以此种品种种子冒充其他品种种子的", "种子种类、品种与标签标注的内容不符或者没有标签的"]⟩
theorem rule_9c206fe880b5_13 (e : Evidence) :
    confirmed check_9c206fe880b5_13 e = true ↔ e.sameCase = true ∧ e.common check_9c206fe880b5_13.head = .yes ∧
      (∃ s ∈ check_9c206fe880b5_13.items, matched check_9c206fe880b5_13 e s = true) ∧
      (requiresAll check_9c206fe880b5_13.mode = true → ∀ s ∈ check_9c206fe880b5_13.items, accounted check_9c206fe880b5_13 e s = true) :=
  confirmed_iff check_9c206fe880b5_13 e
set_option maxRecDepth 4096 in
example : tests check_9c206fe880b5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第三条（节选）　本条例所称政府非税收入，是指各级国家机关、事业单位、代行政府职能的社会团体以及其他组织（以下统称执收单位）依法取得的下列收入：（一）行政事业性收费收入;（二）政府性基金收入;（三）罚没收入;（四）国有资源、国有资产有偿使用收入；（五）国有资本收益；（六）彩票公益金收入；（七）特许经营收入；（八）以政府名义接受的捐赠收入；（九）主管部门集中收入；（十）政府收入的利息收入；（十一）其他政府非税收入。
连续编号分项核对·列举事项的分项归属
-/
def check_c6a58f4084db_3 : Rule :=
  ⟨"本条例所称政府非税收入，是指各级国家机关、事业单位、代行政府职能的社会团体以及其他组织（以下统称执收单位）依法取得的下列收入：", .candidate, ["行政事业性收费收入", "政府性基金收入", "罚没收入", "国有资源、国有资产有偿使用收入", "国有资本收益", "彩票公益金收入", "特许经营收入", "以政府名义接受的捐赠收入", "主管部门集中收入", "政府收入的利息收入", "其他政府非税收入"]⟩
theorem rule_c6a58f4084db_3 (e : Evidence) :
    confirmed check_c6a58f4084db_3 e = true ↔ e.sameCase = true ∧ e.common check_c6a58f4084db_3.head = .yes ∧
      (∃ s ∈ check_c6a58f4084db_3.items, matched check_c6a58f4084db_3 e s = true) ∧
      (requiresAll check_c6a58f4084db_3.mode = true → ∀ s ∈ check_c6a58f4084db_3.items, accounted check_c6a58f4084db_3 e s = true) :=
  confirmed_iff check_c6a58f4084db_3 e
set_option maxRecDepth 4096 in
example : tests check_c6a58f4084db_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五条（节选）　共产主义青年团、妇女联合会、工会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他有关社会团体，协助各级人民政府做好下列有关工作：（一）采取多种形式对未成年人进行爱国主义、革命传统、中华传统美德和民主法制等教育；（二）宣传维护未成年人合法权益的法律、法规和政策；（三）组织开展未成年人自我保护教育；（四）组织开展各种适合未成年人特点的文化娱乐活动；（五）做好预防未成年人违法犯罪和违法犯罪未成年人的帮教工作；（六）开展未成年人保护的理论研究工作；（七）做好有关未成年人保护的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_8e306630cda0_5 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他有关社会团体，协助各级人民政府做好下列有关工作：", .candidate, ["采取多种形式对未成年人进行爱国主义、革命传统、中华传统美德和民主法制等教育", "宣传维护未成年人合法权益的法律、法规和政策", "组织开展未成年人自我保护教育", "组织开展各种适合未成年人特点的文化娱乐活动", "做好预防未成年人违法犯罪和违法犯罪未成年人的帮教工作", "开展未成年人保护的理论研究工作", "做好有关未成年人保护的其他工作"]⟩
theorem rule_8e306630cda0_5 (e : Evidence) :
    confirmed check_8e306630cda0_5 e = true ↔ e.sameCase = true ∧ e.common check_8e306630cda0_5.head = .yes ∧
      (∃ s ∈ check_8e306630cda0_5.items, matched check_8e306630cda0_5 e s = true) ∧
      (requiresAll check_8e306630cda0_5.mode = true → ∀ s ∈ check_8e306630cda0_5.items, accounted check_8e306630cda0_5 e s = true) :=
  confirmed_iff check_8e306630cda0_5 e
set_option maxRecDepth 4096 in
example : tests check_8e306630cda0_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第八条（节选）　各级人民政府、县级以上人民政府未成年人保护委员会及其成员单位对下列在未成年人保护工作中有显著成绩的组织和个人，给予表彰和奖励：（一）教育、帮助未成年人，促进其健康成长的；（二）提供、兴建未成年人活动场所或者设施的；（三）创作出有利于未成年人健康成长的优秀作品的；（四）援救处于危险境地的未成年人的；（五）捐建、捐助未成年人福利机构等支持未成年人福利事业的；（六）预防未成年人违法犯罪的；（七）教育、感化、挽救违法犯罪未成年人的；（八）为残疾、刑满释放、解除劳动教养等未成年人提供就学、就业的；（九）资助家庭有经济困难的未成年学生完成学业的；（十）维护未成年人合法权益的；（十一）其他推动未成年人保护工作的。
连续编号分项核对·列举事项的分项归属
-/
def check_8e306630cda0_8 : Rule :=
  ⟨"各级人民政府、县级以上人民政府未成年人保护委员会及其成员单位对下列在未成年人保护工作中有显著成绩的组织和个人，给予表彰和奖励：", .candidate, ["教育、帮助未成年人，促进其健康成长的", "提供、兴建未成年人活动场所或者设施的", "创作出有利于未成年人健康成长的优秀作品的", "援救处于危险境地的未成年人的", "捐建、捐助未成年人福利机构等支持未成年人福利事业的", "预防未成年人违法犯罪的", "教育、感化、挽救违法犯罪未成年人的", "为残疾、刑满释放、解除劳动教养等未成年人提供就学、就业的", "资助家庭有经济困难的未成年学生完成学业的", "维护未成年人合法权益的", "其他推动未成年人保护工作的"]⟩
theorem rule_8e306630cda0_8 (e : Evidence) :
    confirmed check_8e306630cda0_8 e = true ↔ e.sameCase = true ∧ e.common check_8e306630cda0_8.head = .yes ∧
      (∃ s ∈ check_8e306630cda0_8.items, matched check_8e306630cda0_8 e s = true) ∧
      (requiresAll check_8e306630cda0_8.mode = true → ∀ s ∈ check_8e306630cda0_8.items, accounted check_8e306630cda0_8 e s = true) :=
  confirmed_iff check_8e306630cda0_8 e
set_option maxRecDepth 4096 in
example : tests check_8e306630cda0_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十四条（节选）　县级以上档案主管部门可以对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查：（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案安全风险管理情况；（六）档案信息化建设和信息安全保障情况；（七）对所属单位等的档案工作监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_ed81c7c294a7_54 : Rule :=
  ⟨"县级以上档案主管部门可以对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查：", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案安全风险管理情况", "档案信息化建设和信息安全保障情况", "对所属单位等的档案工作监督和指导情况"]⟩
theorem rule_ed81c7c294a7_54 (e : Evidence) :
    confirmed check_ed81c7c294a7_54 e = true ↔ e.sameCase = true ∧ e.common check_ed81c7c294a7_54.head = .yes ∧
      (∃ s ∈ check_ed81c7c294a7_54.items, matched check_ed81c7c294a7_54 e s = true) ∧
      (requiresAll check_ed81c7c294a7_54.mode = true → ∀ s ∈ check_ed81c7c294a7_54.items, accounted check_ed81c7c294a7_54 e s = true) :=
  confirmed_iff check_ed81c7c294a7_54 e
set_option maxRecDepth 4096 in
example : tests check_ed81c7c294a7_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十七条（节选）　水上搜救指挥中心工作人员接到水上险情报告，应当了解下列情况：（一）遇险人员的情况；（二）水上险情发生的时间、位置、原因、现状和已经采取的措施、救助请求以及联系方式；（三）船舶、浮动设施、民用航空器的所有人或者经营人的名称以及联系方式；（四）船舶、浮动设施、民用航空器的名称、种类、国籍以及载货情况；（五）险情发生水域的风力、风向、流向、流速、浪高、水温等气象、水文信息；（六）造成或者可能造成水域污染的情况；（七）其他相关情况。
连续编号分项核对·列举事项的分项归属
-/
def check_918676760e8d_17 : Rule :=
  ⟨"水上搜救指挥中心工作人员接到水上险情报告，应当了解下列情况：", .candidate, ["遇险人员的情况", "水上险情发生的时间、位置、原因、现状和已经采取的措施、救助请求以及联系方式", "船舶、浮动设施、民用航空器的所有人或者经营人的名称以及联系方式", "船舶、浮动设施、民用航空器的名称、种类、国籍以及载货情况", "险情发生水域的风力、风向、流向、流速、浪高、水温等气象、水文信息", "造成或者可能造成水域污染的情况", "其他相关情况"]⟩
theorem rule_918676760e8d_17 (e : Evidence) :
    confirmed check_918676760e8d_17 e = true ↔ e.sameCase = true ∧ e.common check_918676760e8d_17.head = .yes ∧
      (∃ s ∈ check_918676760e8d_17.items, matched check_918676760e8d_17 e s = true) ∧
      (requiresAll check_918676760e8d_17.mode = true → ∀ s ∈ check_918676760e8d_17.items, accounted check_918676760e8d_17 e s = true) :=
  confirmed_iff check_918676760e8d_17 e
set_option maxRecDepth 4096 in
example : tests check_918676760e8d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第十三条（节选）　下列区域应当划定为水土流失重点预防区：（一）饮用水水源保护区、水源涵养区、河流源头区；（二）水库库区、湖泊、湿地；（三）国家公园、自然保护区、风景名胜区、地质公园、森林公园；（四）水土流失潜在危险较大，对生态安全、区域防洪安全、水资源安全或者人居环境等有重大影响的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_6a7349b3b443_13 : Rule :=
  ⟨"下列区域应当划定为水土流失重点预防区：", .candidate, ["饮用水水源保护区、水源涵养区、河流源头区", "水库库区、湖泊、湿地", "国家公园、自然保护区、风景名胜区、地质公园、森林公园", "水土流失潜在危险较大，对生态安全、区域防洪安全、水资源安全或者人居环境等有重大影响的其他区域"]⟩
theorem rule_6a7349b3b443_13 (e : Evidence) :
    confirmed check_6a7349b3b443_13 e = true ↔ e.sameCase = true ∧ e.common check_6a7349b3b443_13.head = .yes ∧
      (∃ s ∈ check_6a7349b3b443_13.items, matched check_6a7349b3b443_13 e s = true) ∧
      (requiresAll check_6a7349b3b443_13.mode = true → ∀ s ∈ check_6a7349b3b443_13.items, accounted check_6a7349b3b443_13 e s = true) :=
  confirmed_iff check_6a7349b3b443_13 e
set_option maxRecDepth 4096 in
example : tests check_6a7349b3b443_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第十四条（节选）　下列区域应当划定为水土流失重点治理区：（一）水土流失严重的荒山、荒沟、荒丘、荒滩；（二）侵蚀沟道密集、森林植被严重退化、土地沙化严重的区域；（三）崩塌、滑坡危险区和泥石流易发区；（四）矿山开采、公路工程取土等人为活动造成严重水土流失的区域；（五）水土流失严重、对经济社会发展产生严重影响的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_6a7349b3b443_14 : Rule :=
  ⟨"下列区域应当划定为水土流失重点治理区：", .candidate, ["水土流失严重的荒山、荒沟、荒丘、荒滩", "侵蚀沟道密集、森林植被严重退化、土地沙化严重的区域", "崩塌、滑坡危险区和泥石流易发区", "矿山开采、公路工程取土等人为活动造成严重水土流失的区域", "水土流失严重、对经济社会发展产生严重影响的其他区域"]⟩
theorem rule_6a7349b3b443_14 (e : Evidence) :
    confirmed check_6a7349b3b443_14 e = true ↔ e.sameCase = true ∧ e.common check_6a7349b3b443_14.head = .yes ∧
      (∃ s ∈ check_6a7349b3b443_14.items, matched check_6a7349b3b443_14 e s = true) ∧
      (requiresAll check_6a7349b3b443_14.mode = true → ∀ s ∈ check_6a7349b3b443_14.items, accounted check_6a7349b3b443_14 e s = true) :=
  confirmed_iff check_6a7349b3b443_14 e
set_option maxRecDepth 4096 in
example : tests check_6a7349b3b443_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第五十三条（节选）　本条例下列用语的含义：（一）水土流失，是指在水力、风力、重力和冻融等自然营力和不合理的人为活动作用下，水土资源和土地生产能力的破坏和损失，包括土地表层侵蚀和水的损失；（二）水土保持设施，是指具有预防和治理水土流失功能的各类人工建筑物的总称；（三）地貌植被，是指人工植被和天然植被。
连续编号分项核对·列举事项的分项归属
-/
def check_6a7349b3b443_53 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["水土流失，是指在水力、风力、重力和冻融等自然营力和不合理的人为活动作用下，水土资源和土地生产能力的破坏和损失，包括土地表层侵蚀和水的损失", "水土保持设施，是指具有预防和治理水土流失功能的各类人工建筑物的总称", "地貌植被，是指人工植被和天然植被"]⟩
theorem rule_6a7349b3b443_53 (e : Evidence) :
    confirmed check_6a7349b3b443_53 e = true ↔ e.sameCase = true ∧ e.common check_6a7349b3b443_53.head = .yes ∧
      (∃ s ∈ check_6a7349b3b443_53.items, matched check_6a7349b3b443_53 e s = true) ∧
      (requiresAll check_6a7349b3b443_53.mode = true → ∀ s ∈ check_6a7349b3b443_53.items, accounted check_6a7349b3b443_53 e s = true) :=
  confirmed_iff check_6a7349b3b443_53 e
set_option maxRecDepth 4096 in
example : tests check_6a7349b3b443_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第二十条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费，变更赡养关系、抚养关系、扶养关系；（五）婚姻关系中一方重婚或者与他人同居，另一方主张解除婚姻关系、分割夫妻共同财产、确定子女抚养权归属；（六）因学生遭受校园欺凌请求人身损害赔偿；（七）请求确认劳动关系、支付劳动报酬或者因劳动争议请求给付经济补偿、赔偿金；（八）请求支付因提供劳务造成的人身损害赔偿；（九）请求认定公民无民事行为能力或者限制民事行为能力；（十）请求工伤事故、交通事故、食品药品安全事故、医疗事故、产品质量事故、生产安全事故、高空抛物坠物、火灾事故造成的人身损害赔偿或者补偿；（十一）请求环境污染、生态破坏损害赔偿；（十二）在农业生产中因使用假冒伪劣的种子、化肥、农药造成严重经济损失请求赔偿；（十三）农村土地承包经营过程中产生的土地承包经营权转让、互换、出租合同纠纷；（十四）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_f3f7af0b30d0_20 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费，变更赡养关系、抚养关系、扶养关系", "婚姻关系中一方重婚或者与他人同居，另一方主张解除婚姻关系、分割夫妻共同财产、确定子女抚养权归属", "因学生遭受校园欺凌请求人身损害赔偿", "请求确认劳动关系、支付劳动报酬或者因劳动争议请求给付经济补偿、赔偿金", "请求支付因提供劳务造成的人身损害赔偿", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、医疗事故、产品质量事故、生产安全事故、高空抛物坠物、火灾事故造成的人身损害赔偿或者补偿", "请求环境污染、生态破坏损害赔偿", "在农业生产中因使用假冒伪劣的种子、化肥、农药造成严重经济损失请求赔偿", "农村土地承包经营过程中产生的土地承包经营权转让、互换、出租合同纠纷", "法律、法规、规章规定的其他情形"]⟩
theorem rule_f3f7af0b30d0_20 (e : Evidence) :
    confirmed check_f3f7af0b30d0_20 e = true ↔ e.sameCase = true ∧ e.common check_f3f7af0b30d0_20.head = .yes ∧
      (∃ s ∈ check_f3f7af0b30d0_20.items, matched check_f3f7af0b30d0_20 e s = true) ∧
      (requiresAll check_f3f7af0b30d0_20.mode = true → ∀ s ∈ check_f3f7af0b30d0_20.items, accounted check_f3f7af0b30d0_20 e s = true) :=
  confirmed_iff check_f3f7af0b30d0_20 e
set_option maxRecDepth 4096 in
example : tests check_f3f7af0b30d0_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第十四条（节选）　省人民政府测绘地理信息主管部门负责组织实施下列基础测绘工作：（一）建立、维护与国家测绘系统相统一的大地控制网和高程控制网；（二）组织实施基础航空摄影和航空激光扫描数据获取、处理，统筹航空航天遥感数据获取、处理；（三）测制和更新1∶10000至1∶5000国家基本比例尺地图、影像图和数字化产品；（四）测制和更新省级地形级实景三维数据，建设实景三维数据库和服务系统；（五）建设和维护省级基础地理信息系统；（六）永久性测量标志、省级地理信息公共服务平台等基础测绘设施的建设和管理；（七）全省地理国情监测及其数据库的更新与维护；（八）编制和更新省级政府工作用图、标准地图；（九）国务院测绘地理信息主管部门和省人民政府确定的其他基础测绘工作。
连续编号分项核对·列举事项的分项归属
-/
def check_e6885318f8d5_14 : Rule :=
  ⟨"省人民政府测绘地理信息主管部门负责组织实施下列基础测绘工作：", .candidate, ["建立、维护与国家测绘系统相统一的大地控制网和高程控制网", "组织实施基础航空摄影和航空激光扫描数据获取、处理，统筹航空航天遥感数据获取、处理", "测制和更新1∶10000至1∶5000国家基本比例尺地图、影像图和数字化产品", "测制和更新省级地形级实景三维数据，建设实景三维数据库和服务系统", "建设和维护省级基础地理信息系统", "永久性测量标志、省级地理信息公共服务平台等基础测绘设施的建设和管理", "全省地理国情监测及其数据库的更新与维护", "编制和更新省级政府工作用图、标准地图", "国务院测绘地理信息主管部门和省人民政府确定的其他基础测绘工作"]⟩
theorem rule_e6885318f8d5_14 (e : Evidence) :
    confirmed check_e6885318f8d5_14 e = true ↔ e.sameCase = true ∧ e.common check_e6885318f8d5_14.head = .yes ∧
      (∃ s ∈ check_e6885318f8d5_14.items, matched check_e6885318f8d5_14 e s = true) ∧
      (requiresAll check_e6885318f8d5_14.mode = true → ∀ s ∈ check_e6885318f8d5_14.items, accounted check_e6885318f8d5_14 e s = true) :=
  confirmed_iff check_e6885318f8d5_14 e
set_option maxRecDepth 4096 in
example : tests check_e6885318f8d5_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第十五条（节选）　设区的市级、县级人民政府测绘地理信息主管部门依据职责负责组织实施本行政区域内下列基础测绘工作：（一）建立、维护与国家测绘系统相统一的平面控制网和高程控制网；（二）组织实施基础航空摄影和航空激光扫描数据获取、处理，统筹航空航天遥感数据获取、处理；（三）测制和更新1∶2000至1∶500比例尺地图、影像图和数字化产品；（四）测制和更新城市级实景三维数据，建设实景三维数据库和服务系统；（五）建设和维护基础地理信息系统；（六）永久性测量标志等基础测绘设施的建设和管理；（七）根据有关规定建设和管理市县级地理信息公共服务平台；（八）建立和维护城市地下、水下空间地理信息数据和服务系统；（九）地理国情监测及其数据库的更新与维护；（十）编制和更新政府工作用图、标准地图；（十一）法规、规章确定的其他基础测绘工作。
连续编号分项核对·列举事项的分项归属
-/
def check_e6885318f8d5_15 : Rule :=
  ⟨"设区的市级、县级人民政府测绘地理信息主管部门依据职责负责组织实施本行政区域内下列基础测绘工作：", .candidate, ["建立、维护与国家测绘系统相统一的平面控制网和高程控制网", "组织实施基础航空摄影和航空激光扫描数据获取、处理，统筹航空航天遥感数据获取、处理", "测制和更新1∶2000至1∶500比例尺地图、影像图和数字化产品", "测制和更新城市级实景三维数据，建设实景三维数据库和服务系统", "建设和维护基础地理信息系统", "永久性测量标志等基础测绘设施的建设和管理", "根据有关规定建设和管理市县级地理信息公共服务平台", "建立和维护城市地下、水下空间地理信息数据和服务系统", "地理国情监测及其数据库的更新与维护", "编制和更新政府工作用图、标准地图", "法规、规章确定的其他基础测绘工作"]⟩
theorem rule_e6885318f8d5_15 (e : Evidence) :
    confirmed check_e6885318f8d5_15 e = true ↔ e.sameCase = true ∧ e.common check_e6885318f8d5_15.head = .yes ∧
      (∃ s ∈ check_e6885318f8d5_15.items, matched check_e6885318f8d5_15 e s = true) ∧
      (requiresAll check_e6885318f8d5_15.mode = true → ∀ s ∈ check_e6885318f8d5_15.items, accounted check_e6885318f8d5_15 e s = true) :=
  confirmed_iff check_e6885318f8d5_15 e
set_option maxRecDepth 4096 in
example : tests check_e6885318f8d5_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第四十六条（节选）　工商行政管理、质量技术监督、食品药品监督管理、价格、卫生和计划生育、旅游等有关行政部门应当依法履行保护消费者合法权益的职责，加强市场监管，及时受理、处理投诉和举报，对涉嫌侵害消费者合法权益的行为进行监督检查时，行使下列职权：（一）对生产、经营场所实施现场检查；（二）向经营者以及相关人员调查、了解与侵害消费者合法权益有关的违法生产、经营活动的情况；（三）查阅、复制有关合同、发票、账簿以及其他有关资料。
连续编号分项核对·列举事项的分项归属
-/
def check_5f56872ff003_46 : Rule :=
  ⟨"工商行政管理、质量技术监督、食品药品监督管理、价格、卫生和计划生育、旅游等有关行政部门应当依法履行保护消费者合法权益的职责，加强市场监管，及时受理、处理投诉和举报，对涉嫌侵害消费者合法权益的行为进行监督检查时，行使下列职权：", .candidate, ["对生产、经营场所实施现场检查", "向经营者以及相关人员调查、了解与侵害消费者合法权益有关的违法生产、经营活动的情况", "查阅、复制有关合同、发票、账簿以及其他有关资料"]⟩
theorem rule_5f56872ff003_46 (e : Evidence) :
    confirmed check_5f56872ff003_46 e = true ↔ e.sameCase = true ∧ e.common check_5f56872ff003_46.head = .yes ∧
      (∃ s ∈ check_5f56872ff003_46.items, matched check_5f56872ff003_46 e s = true) ∧
      (requiresAll check_5f56872ff003_46.mode = true → ∀ s ∈ check_5f56872ff003_46.items, accounted check_5f56872ff003_46 e s = true) :=
  confirmed_iff check_5f56872ff003_46 e
set_option maxRecDepth 4096 in
example : tests check_5f56872ff003_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十二条（节选）　下列人员应当参加消防安全专门培训：（一）单位的消防安全责任人、消防安全管理人员和从事消防工作的专（兼）职人员；（二）自动消防系统的操作人员；（三）消防技术服务机构的负责人和执业人员；（四）依照规定应当接受消防安全专门培训的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_b3b514684164_32 : Rule :=
  ⟨"下列人员应当参加消防安全专门培训：", .candidate, ["单位的消防安全责任人、消防安全管理人员和从事消防工作的专（兼）职人员", "自动消防系统的操作人员", "消防技术服务机构的负责人和执业人员", "依照规定应当接受消防安全专门培训的其他人员"]⟩
theorem rule_b3b514684164_32 (e : Evidence) :
    confirmed check_b3b514684164_32 e = true ↔ e.sameCase = true ∧ e.common check_b3b514684164_32.head = .yes ∧
      (∃ s ∈ check_b3b514684164_32.items, matched check_b3b514684164_32 e s = true) ∧
      (requiresAll check_b3b514684164_32.mode = true → ∀ s ∈ check_b3b514684164_32.items, accounted check_b3b514684164_32 e s = true) :=
  confirmed_iff check_b3b514684164_32 e
set_option maxRecDepth 4096 in
example : tests check_b3b514684164_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十二条（节选）　使用电动车从事快递、外卖等经营活动的单位应当落实安全生产责任，并遵守下列规定：（一）建立健全车辆、驾驶人管理台账制度；（二）组织驾驶人参加道路交通安全、消防安全等知识培训；（三）督促驾驶人遵守道路交通安全通行规定，以及电动车停放、充电等规定；（四）法律、法规规定的其他安全生产义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_687c4032369b_22 : Rule :=
  ⟨"使用电动车从事快递、外卖等经营活动的单位应当落实安全生产责任，并遵守下列规定：", .duty, ["建立健全车辆、驾驶人管理台账制度", "组织驾驶人参加道路交通安全、消防安全等知识培训", "督促驾驶人遵守道路交通安全通行规定，以及电动车停放、充电等规定", "法律、法规规定的其他安全生产义务"]⟩
theorem rule_687c4032369b_22 (e : Evidence) :
    confirmed check_687c4032369b_22 e = true ↔ e.sameCase = true ∧ e.common check_687c4032369b_22.head = .yes ∧
      (∃ s ∈ check_687c4032369b_22.items, matched check_687c4032369b_22 e s = true) ∧
      (requiresAll check_687c4032369b_22.mode = true → ∀ s ∈ check_687c4032369b_22.items, accounted check_687c4032369b_22 e s = true) :=
  confirmed_iff check_687c4032369b_22 e
set_option maxRecDepth 4096 in
example : tests check_687c4032369b_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十三条（节选）　互联网租赁电动自行车经营企业应当遵守以下规定：（一）投放的电动自行车符合强制性国家标准；（二）随车配备安全头盔；（三）运用电子地图、电子围栏等现代技术手段进行运营维护和停放秩序管理；（四）加强日常调度，平衡区域供给，及时清理严重挤占人行道、车行道、绿化带的电动自行车；（五）建立车辆与驾驶人识别制度，配合公安机关交通管理部门依法管理。
连续编号分项核对·逐项要求的履行记录
-/
def check_687c4032369b_23 : Rule :=
  ⟨"互联网租赁电动自行车经营企业应当遵守以下规定：", .duty, ["投放的电动自行车符合强制性国家标准", "随车配备安全头盔", "运用电子地图、电子围栏等现代技术手段进行运营维护和停放秩序管理", "加强日常调度，平衡区域供给，及时清理严重挤占人行道、车行道、绿化带的电动自行车", "建立车辆与驾驶人识别制度，配合公安机关交通管理部门依法管理"]⟩
theorem rule_687c4032369b_23 (e : Evidence) :
    confirmed check_687c4032369b_23 e = true ↔ e.sameCase = true ∧ e.common check_687c4032369b_23.head = .yes ∧
      (∃ s ∈ check_687c4032369b_23.items, matched check_687c4032369b_23 e s = true) ∧
      (requiresAll check_687c4032369b_23.mode = true → ∀ s ∈ check_687c4032369b_23.items, accounted check_687c4032369b_23 e s = true) :=
  confirmed_iff check_687c4032369b_23 e
set_option maxRecDepth 4096 in
example : tests check_687c4032369b_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十七条（节选）　居民住宅小区电梯存在事故隐患，需要修理、改造、更新的，所需资金按照下列方式筹集：（一）已建立住宅专项维修资金的，按照住宅专项维修资金相关规定从住宅专项维修资金中列支；（二）未建立住宅专项维修资金或者住宅专项维修资金不足的，相关业主对费用承担有约定的，按照约定执行；没有约定或者约定不明确的，由相关业主协商解决。
连续编号分项核对·列举事项的分项归属
-/
def check_d706d33accc0_27 : Rule :=
  ⟨"居民住宅小区电梯存在事故隐患，需要修理、改造、更新的，所需资金按照下列方式筹集：", .candidate, ["已建立住宅专项维修资金的，按照住宅专项维修资金相关规定从住宅专项维修资金中列支", "未建立住宅专项维修资金或者住宅专项维修资金不足的，相关业主对费用承担有约定的，按照约定执行；没有约定或者约定不明确的，由相关业主协商解决"]⟩
theorem rule_d706d33accc0_27 (e : Evidence) :
    confirmed check_d706d33accc0_27 e = true ↔ e.sameCase = true ∧ e.common check_d706d33accc0_27.head = .yes ∧
      (∃ s ∈ check_d706d33accc0_27.items, matched check_d706d33accc0_27 e s = true) ∧
      (requiresAll check_d706d33accc0_27.mode = true → ∀ s ∈ check_d706d33accc0_27.items, accounted check_d706d33accc0_27 e s = true) :=
  confirmed_iff check_d706d33accc0_27 e
set_option maxRecDepth 4096 in
example : tests check_d706d33accc0_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第三十六条（节选）　负责特种设备安全监督管理的部门应当依法对电梯生产、经营、使用、维护保养单位和特种设备检验机构实施监督检查，并对下列电梯重点监督检查:（一）位于学校、幼儿园、医院、机场、车站、客运码头、轨道交通站、商场、体育场馆、展览馆、公园、旅游景区等公众聚集场所的;（二）故障频率较高或者投诉较多的；（三）使用年限超过十五年的；（四）经过安全评估认定为需要修理、改造、更新的；（五）其他需要实施重点监督检查的。
连续编号分项核对·列举事项的分项归属
-/
def check_d706d33accc0_36 : Rule :=
  ⟨"负责特种设备安全监督管理的部门应当依法对电梯生产、经营、使用、维护保养单位和特种设备检验机构实施监督检查，并对下列电梯重点监督检查:", .candidate, ["位于学校、幼儿园、医院、机场、车站、客运码头、轨道交通站、商场、体育场馆、展览馆、公园、旅游景区等公众聚集场所的", "故障频率较高或者投诉较多的", "使用年限超过十五年的", "经过安全评估认定为需要修理、改造、更新的", "其他需要实施重点监督检查的"]⟩
theorem rule_d706d33accc0_36 (e : Evidence) :
    confirmed check_d706d33accc0_36 e = true ↔ e.sameCase = true ∧ e.common check_d706d33accc0_36.head = .yes ∧
      (∃ s ∈ check_d706d33accc0_36.items, matched check_d706d33accc0_36 e s = true) ∧
      (requiresAll check_d706d33accc0_36.mode = true → ∀ s ∈ check_d706d33accc0_36.items, accounted check_d706d33accc0_36 e s = true) :=
  confirmed_iff check_d706d33accc0_36 e
set_option maxRecDepth 4096 in
example : tests check_d706d33accc0_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第三条（节选）　本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：（一）作品；（二）发明、实用新型、外观设计；（三）商标；（四）地理标志；（五）商业秘密；（六）集成电路布图设计；（七）植物新品种；（八）法律规定的其他客体。
连续编号分项核对·列举事项的分项归属
-/
def check_7035628d2f11_3 : Rule :=
  ⟨"本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：", .candidate, ["作品", "发明、实用新型、外观设计", "商标", "地理标志", "商业秘密", "集成电路布图设计", "植物新品种", "法律规定的其他客体"]⟩
theorem rule_7035628d2f11_3 (e : Evidence) :
    confirmed check_7035628d2f11_3 e = true ↔ e.sameCase = true ∧ e.common check_7035628d2f11_3.head = .yes ∧
      (∃ s ∈ check_7035628d2f11_3.items, matched check_7035628d2f11_3 e s = true) ∧
      (requiresAll check_7035628d2f11_3.mode = true → ∀ s ∈ check_7035628d2f11_3.items, accounted check_7035628d2f11_3 e s = true) :=
  confirmed_iff check_7035628d2f11_3 e
set_option maxRecDepth 4096 in
example : tests check_7035628d2f11_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十八条（节选）　采矿权人在采矿许可证有效期内或者有效期届满，停办或者关闭矿山的，应当自决定停办或者关闭矿山之日起３０日内，持下列资料到原发证机关办理采矿登记注销手续：（一）矿产储量注销报告及储量管理部门的批准文件；（二）停办或者关闭矿山前采掘工程进行情况及不安全隐患的说明；（三）环境保护、土地复垦情况及尾矿处理措施。
连续编号分项核对·列举事项的分项归属
-/
def check_0ec45ceee83f_28 : Rule :=
  ⟨"采矿权人在采矿许可证有效期内或者有效期届满，停办或者关闭矿山的，应当自决定停办或者关闭矿山之日起３０日内，持下列资料到原发证机关办理采矿登记注销手续：", .candidate, ["矿产储量注销报告及储量管理部门的批准文件", "停办或者关闭矿山前采掘工程进行情况及不安全隐患的说明", "环境保护、土地复垦情况及尾矿处理措施"]⟩
theorem rule_0ec45ceee83f_28 (e : Evidence) :
    confirmed check_0ec45ceee83f_28 e = true ↔ e.sameCase = true ∧ e.common check_0ec45ceee83f_28.head = .yes ∧
      (∃ s ∈ check_0ec45ceee83f_28.items, matched check_0ec45ceee83f_28 e s = true) ∧
      (requiresAll check_0ec45ceee83f_28.mode = true → ∀ s ∈ check_0ec45ceee83f_28.items, accounted check_0ec45ceee83f_28 e s = true) :=
  confirmed_iff check_0ec45ceee83f_28 e
set_option maxRecDepth 4096 in
example : tests check_0ec45ceee83f_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三十一条（节选）　失信约束措施清单应当限制在下列范围：（一）在行政管理和公共服务中，不得适用便利化服务；（二）取消在行政管理和公共服务中已经适用的便利化服务；（三）法律、行政法规、省级地方性法规和国家规定的其他约束措施。
连续编号分项核对·列举事项的分项归属
-/
def check_2d20dc786b57_31 : Rule :=
  ⟨"失信约束措施清单应当限制在下列范围：", .candidate, ["在行政管理和公共服务中，不得适用便利化服务", "取消在行政管理和公共服务中已经适用的便利化服务", "法律、行政法规、省级地方性法规和国家规定的其他约束措施"]⟩
theorem rule_2d20dc786b57_31 (e : Evidence) :
    confirmed check_2d20dc786b57_31 e = true ↔ e.sameCase = true ∧ e.common check_2d20dc786b57_31.head = .yes ∧
      (∃ s ∈ check_2d20dc786b57_31.items, matched check_2d20dc786b57_31 e s = true) ∧
      (requiresAll check_2d20dc786b57_31.mode = true → ∀ s ∈ check_2d20dc786b57_31.items, accounted check_2d20dc786b57_31 e s = true) :=
  confirmed_iff check_2d20dc786b57_31 e
set_option maxRecDepth 4096 in
example : tests check_2d20dc786b57_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四十九条（节选）　符合下列条件的地区、单位，由县级以上民政府或者社会治安综合治理委员会给予表彰和奖励：（一）社会治安综合治理组织机构、制度机制健全，目标管理责任制和领导责任制落实到位；（二）全面落实社会治安综合治理措施，成绩突出；（三）社会治安持续稳定，人民群众安全感普遍增强；（四）积极探索社会治安综合治理工作新机制、新方法，在实践中取得良好效果；（五）在社会治安综合治理工作中做出其他突出贡献。
连续编号分项核对·列举事项的分项归属
-/
def check_ee201675896d_49 : Rule :=
  ⟨"符合下列条件的地区、单位，由县级以上民政府或者社会治安综合治理委员会给予表彰和奖励：", .candidate, ["社会治安综合治理组织机构、制度机制健全，目标管理责任制和领导责任制落实到位", "全面落实社会治安综合治理措施，成绩突出", "社会治安持续稳定，人民群众安全感普遍增强", "积极探索社会治安综合治理工作新机制、新方法，在实践中取得良好效果", "在社会治安综合治理工作中做出其他突出贡献"]⟩
theorem rule_ee201675896d_49 (e : Evidence) :
    confirmed check_ee201675896d_49 e = true ↔ e.sameCase = true ∧ e.common check_ee201675896d_49.head = .yes ∧
      (∃ s ∈ check_ee201675896d_49.items, matched check_ee201675896d_49 e s = true) ∧
      (requiresAll check_ee201675896d_49.mode = true → ∀ s ∈ check_ee201675896d_49.items, accounted check_ee201675896d_49 e s = true) :=
  confirmed_iff check_ee201675896d_49 e
set_option maxRecDepth 4096 in
example : tests check_ee201675896d_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第五十二条（节选）　违反本条例规定有下列情况之一的，由各级社会治安综合治理委员会视情节给予责任单位通报批评或者警告，提请相关部门取消第一责任人和主要责任人评先受奖、晋职晋级资格，或者建议依法给予行政处分：（一）未达到社会治安综合治理目标管理责任制要求；（二）社会治安综合治理组织机构不健全，造成本地区、本部门、本单位治安秩序严重混乱；（三）发生重大刑事案件、重大公共安全事故或者重大治安灾害事故，造成重大损失或者恶劣影响；（四）对不安定因素、矛盾纠纷排查调处不力，致使矛盾激化，造成严重后果；（五）在上级主管部门或者有关单位提出工作建议、司法建议、检察建议、整改建议后，拒不整改或者整改不力；（六）对社会治安综合治理重大问题有意隐瞒不报、作虚假报告或者有其他弄虚作假行为。
连续编号分项核对·择一事由的触发
-/
def check_ee201675896d_52 : Rule :=
  ⟨"违反本条例规定有下列情况之一的，由各级社会治安综合治理委员会视情节给予责任单位通报批评或者警告，提请相关部门取消第一责任人和主要责任人评先受奖、晋职晋级资格，或者建议依法给予行政处分：", .reason, ["未达到社会治安综合治理目标管理责任制要求", "社会治安综合治理组织机构不健全，造成本地区、本部门、本单位治安秩序严重混乱", "发生重大刑事案件、重大公共安全事故或者重大治安灾害事故，造成重大损失或者恶劣影响", "对不安定因素、矛盾纠纷排查调处不力，致使矛盾激化，造成严重后果", "在上级主管部门或者有关单位提出工作建议、司法建议、检察建议、整改建议后，拒不整改或者整改不力", "对社会治安综合治理重大问题有意隐瞒不报、作虚假报告或者有其他弄虚作假行为"]⟩
theorem rule_ee201675896d_52 (e : Evidence) :
    confirmed check_ee201675896d_52 e = true ↔ e.sameCase = true ∧ e.common check_ee201675896d_52.head = .yes ∧
      (∃ s ∈ check_ee201675896d_52.items, matched check_ee201675896d_52 e s = true) ∧
      (requiresAll check_ee201675896d_52.mode = true → ∀ s ∈ check_ee201675896d_52.items, accounted check_ee201675896d_52 e s = true) :=
  confirmed_iff check_ee201675896d_52 e
set_option maxRecDepth 4096 in
example : tests check_ee201675896d_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第二十七条（节选）　违反本条例规定，有下列情形之一的，由有权机关依法追究责任：（一）未按要求提供涉税信息的；（二）不履行税收协助义务的；（三）不履行保密义务的；（四）违规使用涉税信息的。
连续编号分项核对·择一事由的触发
-/
def check_edb296c1ed6e_27 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由有权机关依法追究责任：", .reason, ["未按要求提供涉税信息的", "不履行税收协助义务的", "不履行保密义务的", "违规使用涉税信息的"]⟩
theorem rule_edb296c1ed6e_27 (e : Evidence) :
    confirmed check_edb296c1ed6e_27 e = true ↔ e.sameCase = true ∧ e.common check_edb296c1ed6e_27.head = .yes ∧
      (∃ s ∈ check_edb296c1ed6e_27.items, matched check_edb296c1ed6e_27 e s = true) ∧
      (requiresAll check_edb296c1ed6e_27.mode = true → ∀ s ∈ check_edb296c1ed6e_27.items, accounted check_edb296c1ed6e_27 e s = true) :=
  confirmed_iff check_edb296c1ed6e_27 e
set_option maxRecDepth 4096 in
example : tests check_edb296c1ed6e_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十七条（节选）　违反本条例，县级以上有关行政主管部门及其工作人员有下列行为之一的，对其主要负责人、直接责任人给予处分:（一）未建立耕地质量数据库、数量数据库、测土配方施肥数据库、耕地等级评价与监测数据库的；（二）在耕地基础设施建设项目可行性论证、监督、检查、验收中弄虚作假的；（三）未对耕作层土壤剥离、利用进行监督管理的；（四）未对农药销售以及农药废弃包装物回收台账情况进行监督管理的；（五）挤占、截留、挪用耕地质量保护、建设以及农业技术推广资金的；（六）其他在耕地保护工作中滥用职权、玩忽职守、徇私舞弊等行为。
连续编号分项核对·择一事由的触发
-/
def check_cb770fcd9e39_57 : Rule :=
  ⟨"违反本条例，县级以上有关行政主管部门及其工作人员有下列行为之一的，对其主要负责人、直接责任人给予处分:", .reason, ["未建立耕地质量数据库、数量数据库、测土配方施肥数据库、耕地等级评价与监测数据库的", "在耕地基础设施建设项目可行性论证、监督、检查、验收中弄虚作假的", "未对耕作层土壤剥离、利用进行监督管理的", "未对农药销售以及农药废弃包装物回收台账情况进行监督管理的", "挤占、截留、挪用耕地质量保护、建设以及农业技术推广资金的", "其他在耕地保护工作中滥用职权、玩忽职守、徇私舞弊等行为"]⟩
theorem rule_cb770fcd9e39_57 (e : Evidence) :
    confirmed check_cb770fcd9e39_57 e = true ↔ e.sameCase = true ∧ e.common check_cb770fcd9e39_57.head = .yes ∧
      (∃ s ∈ check_cb770fcd9e39_57.items, matched check_cb770fcd9e39_57 e s = true) ∧
      (requiresAll check_cb770fcd9e39_57.mode = true → ∀ s ∈ check_cb770fcd9e39_57.items, accounted check_cb770fcd9e39_57 e s = true) :=
  confirmed_iff check_cb770fcd9e39_57 e
set_option maxRecDepth 4096 in
example : tests check_cb770fcd9e39_57 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第四十九条（节选）　本条例下列用语的含义：（一）节水设施，包括节水器具、设备、计量设施、再生水回用和雨水收集利用系统；（二）再生水，是指污水经处理后，达到一定的水质指标，满足某种用途要求，可以重复使用的水。
连续编号分项核对·列举事项的分项归属
-/
def check_98188cfec13d_49 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["节水设施，包括节水器具、设备、计量设施、再生水回用和雨水收集利用系统", "再生水，是指污水经处理后，达到一定的水质指标，满足某种用途要求，可以重复使用的水"]⟩
theorem rule_98188cfec13d_49 (e : Evidence) :
    confirmed check_98188cfec13d_49 e = true ↔ e.sameCase = true ∧ e.common check_98188cfec13d_49.head = .yes ∧
      (∃ s ∈ check_98188cfec13d_49.items, matched check_98188cfec13d_49 e s = true) ∧
      (requiresAll check_98188cfec13d_49.mode = true → ∀ s ∈ check_98188cfec13d_49.items, accounted check_98188cfec13d_49 e s = true) :=
  confirmed_iff check_98188cfec13d_49 e
set_option maxRecDepth 4096 in
example : tests check_98188cfec13d_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十二条（节选）　实施行政许可监督，可以采取下列方式，有关单位和个人应当协助、配合：（一）组织开展行政许可实施情况的全面检查、重点抽查或者专项调查；（二）调阅有关案卷、文件等资料；（三）向被监督机关及其工作人员调查、核实有关情况；（四）对行政许可实施活动进行现场监督；（五）向有关单位和个人征求意见，了解情况，收集证据；（六）对实行网上办理的行政许可进行网上监督；（七）法律、法规或者规章规定的其他监督方式。
连续编号分项核对·列举事项的分项归属
-/
def check_5c0b07f7e66c_52 : Rule :=
  ⟨"实施行政许可监督，可以采取下列方式，有关单位和个人应当协助、配合：", .candidate, ["组织开展行政许可实施情况的全面检查、重点抽查或者专项调查", "调阅有关案卷、文件等资料", "向被监督机关及其工作人员调查、核实有关情况", "对行政许可实施活动进行现场监督", "向有关单位和个人征求意见，了解情况，收集证据", "对实行网上办理的行政许可进行网上监督", "法律、法规或者规章规定的其他监督方式"]⟩
theorem rule_5c0b07f7e66c_52 (e : Evidence) :
    confirmed check_5c0b07f7e66c_52 e = true ↔ e.sameCase = true ∧ e.common check_5c0b07f7e66c_52.head = .yes ∧
      (∃ s ∈ check_5c0b07f7e66c_52.items, matched check_5c0b07f7e66c_52 e s = true) ∧
      (requiresAll check_5c0b07f7e66c_52.mode = true → ∀ s ∈ check_5c0b07f7e66c_52.items, accounted check_5c0b07f7e66c_52 e s = true) :=
  confirmed_iff check_5c0b07f7e66c_52 e
set_option maxRecDepth 4096 in
example : tests check_5c0b07f7e66c_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十四条（节选）　自走式农业机械跨区转场作业上道路行驶的，应当遵守下列规定:（一）按照规定悬挂农业机械号牌，并保持技术状况良好，安全设备齐全有效；（二）驾驶人应当携带农业机械驾驶证、操作证、行驶证；（三）夜间上道路行驶的，应当设置示廓灯，粘贴反光标识。
连续编号分项核对·逐项要求的履行记录
-/
def check_d3f68cd1e21b_94 : Rule :=
  ⟨"自走式农业机械跨区转场作业上道路行驶的，应当遵守下列规定:", .duty, ["按照规定悬挂农业机械号牌，并保持技术状况良好，安全设备齐全有效", "驾驶人应当携带农业机械驾驶证、操作证、行驶证", "夜间上道路行驶的，应当设置示廓灯，粘贴反光标识"]⟩
theorem rule_d3f68cd1e21b_94 (e : Evidence) :
    confirmed check_d3f68cd1e21b_94 e = true ↔ e.sameCase = true ∧ e.common check_d3f68cd1e21b_94.head = .yes ∧
      (∃ s ∈ check_d3f68cd1e21b_94.items, matched check_d3f68cd1e21b_94 e s = true) ∧
      (requiresAll check_d3f68cd1e21b_94.mode = true → ∀ s ∈ check_d3f68cd1e21b_94.items, accounted check_d3f68cd1e21b_94 e s = true) :=
  confirmed_iff check_d3f68cd1e21b_94 e
set_option maxRecDepth 4096 in
example : tests check_d3f68cd1e21b_94 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十一条（节选）　机动车驾驶人驾驶机动车超过规定时速的，按照下列规定处罚：（一）超过规定时速不足百分之十的，给予警告；（二）超过规定时速百分之十以上不足百分之二十的，处以五十元罚款；（三）超过规定时速百分之二十以上不足百分之五十的，处以一百元罚款；（四）超过规定时速百分之五十以上，处以五百元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_d3f68cd1e21b_141 : Rule :=
  ⟨"机动车驾驶人驾驶机动车超过规定时速的，按照下列规定处罚：", .candidate, ["超过规定时速不足百分之十的，给予警告", "超过规定时速百分之十以上不足百分之二十的，处以五十元罚款", "超过规定时速百分之二十以上不足百分之五十的，处以一百元罚款", "超过规定时速百分之五十以上，处以五百元罚款"]⟩
theorem rule_d3f68cd1e21b_141 (e : Evidence) :
    confirmed check_d3f68cd1e21b_141 e = true ↔ e.sameCase = true ∧ e.common check_d3f68cd1e21b_141.head = .yes ∧
      (∃ s ∈ check_d3f68cd1e21b_141.items, matched check_d3f68cd1e21b_141 e s = true) ∧
      (requiresAll check_d3f68cd1e21b_141.mode = true → ∀ s ∈ check_d3f68cd1e21b_141.items, accounted check_d3f68cd1e21b_141 e s = true) :=
  confirmed_iff check_d3f68cd1e21b_141 e
set_option maxRecDepth 4096 in
example : tests check_d3f68cd1e21b_141 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十二条（节选）　公路客运车辆超过额定乘员的，按照下列规定处罚：（一）超过额定乘员不足百分之二十的，处以二百元罚款；（二）超过额定乘员百分之二十以上不足百分之五十的，处以五百元罚款；（三）超过额定乘员百分之五十以上不足百分之一百的，处以一千元罚款；（四）超过额定乘员百分之一百以上的，处以二千元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_d3f68cd1e21b_142 : Rule :=
  ⟨"公路客运车辆超过额定乘员的，按照下列规定处罚：", .candidate, ["超过额定乘员不足百分之二十的，处以二百元罚款", "超过额定乘员百分之二十以上不足百分之五十的，处以五百元罚款", "超过额定乘员百分之五十以上不足百分之一百的，处以一千元罚款", "超过额定乘员百分之一百以上的，处以二千元罚款"]⟩
theorem rule_d3f68cd1e21b_142 (e : Evidence) :
    confirmed check_d3f68cd1e21b_142 e = true ↔ e.sameCase = true ∧ e.common check_d3f68cd1e21b_142.head = .yes ∧
      (∃ s ∈ check_d3f68cd1e21b_142.items, matched check_d3f68cd1e21b_142 e s = true) ∧
      (requiresAll check_d3f68cd1e21b_142.mode = true → ∀ s ∈ check_d3f68cd1e21b_142.items, accounted check_d3f68cd1e21b_142 e s = true) :=
  confirmed_iff check_d3f68cd1e21b_142 e
set_option maxRecDepth 4096 in
example : tests check_d3f68cd1e21b_142 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第四十五条（节选）　邮政管理机构依法履行监督管理职责，可以采取下列监督检查措施：（一）进入邮政企业、快递企业、集邮市场、生产和销售邮政业生产监制范围的邮政用品用具的企业或者涉嫌发生违反邮政法律、法规规定活动的其他场所实施现场检查；（二）向有关单位和个人了解有关情况；（三）查阅、复制有关文件、资料、凭证；（四）经邮政管理机构负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
连续编号分项核对·列举事项的分项归属
-/
def check_1189bf0ba1b8_45 : Rule :=
  ⟨"邮政管理机构依法履行监督管理职责，可以采取下列监督检查措施：", .candidate, ["进入邮政企业、快递企业、集邮市场、生产和销售邮政业生产监制范围的邮政用品用具的企业或者涉嫌发生违反邮政法律、法规规定活动的其他场所实施现场检查", "向有关单位和个人了解有关情况", "查阅、复制有关文件、资料、凭证", "经邮政管理机构负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查"]⟩
theorem rule_1189bf0ba1b8_45 (e : Evidence) :
    confirmed check_1189bf0ba1b8_45 e = true ↔ e.sameCase = true ∧ e.common check_1189bf0ba1b8_45.head = .yes ∧
      (∃ s ∈ check_1189bf0ba1b8_45.items, matched check_1189bf0ba1b8_45 e s = true) ∧
      (requiresAll check_1189bf0ba1b8_45.mode = true → ∀ s ∈ check_1189bf0ba1b8_45.items, accounted check_1189bf0ba1b8_45 e s = true) :=
  confirmed_iff check_1189bf0ba1b8_45 e
set_option maxRecDepth 4096 in
example : tests check_1189bf0ba1b8_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十条（节选）　国家和省重点保护野生药材物种的采集、猎捕期及采集、猎捕禁止事项，按照下列规定执行：（一）林蛙的捕捉期为九月至次年四月，禁止捕捞幼蛙、蝌蚪和蛙卵；（二）人参的采挖期为八月至十月，禁止采挖幼苗；（三）关黄柏应当从黄檗原木、采伐剩余物上剥取，禁止剥活立木；（四）刺五加的采挖期为八月至十一月，禁止采挖幼株；（五）五味子的采果期为九月至十一月，禁止割藤和采摘不成熟的果实；（六）防风的采挖期为五月至十月，禁止采挖幼苗和抽苔打籽植株；（七）甘草、龙胆草、黄芩、远志、细辛、桔梗、知母、柴胡、黄芪、升麻、赤芍、苍术、穿山龙的采挖期为六月至十月，禁止采挖幼苗；（八）满山红的采摘期为七月至九月，禁止用割折枝条的方法采集；（九）芡实的采收期为九月至十月；（十）红景天的采挖期为七月至九月，禁止采挖幼苗。
连续编号分项核对·列举禁令的行为命中
-/
def check_37a3203e9b91_10 : Rule :=
  ⟨"国家和省重点保护野生药材物种的采集、猎捕期及采集、猎捕禁止事项，按照下列规定执行：", .prohibited, ["林蛙的捕捉期为九月至次年四月，禁止捕捞幼蛙、蝌蚪和蛙卵", "人参的采挖期为八月至十月，禁止采挖幼苗", "关黄柏应当从黄檗原木、采伐剩余物上剥取，禁止剥活立木", "刺五加的采挖期为八月至十一月，禁止采挖幼株", "五味子的采果期为九月至十一月，禁止割藤和采摘不成熟的果实", "防风的采挖期为五月至十月，禁止采挖幼苗和抽苔打籽植株", "甘草、龙胆草、黄芩、远志、细辛、桔梗、知母、柴胡、黄芪、升麻、赤芍、苍术、穿山龙的采挖期为六月至十月，禁止采挖幼苗", "满山红的采摘期为七月至九月，禁止用割折枝条的方法采集", "芡实的采收期为九月至十月", "红景天的采挖期为七月至九月，禁止采挖幼苗"]⟩
theorem rule_37a3203e9b91_10 (e : Evidence) :
    confirmed check_37a3203e9b91_10 e = true ↔ e.sameCase = true ∧ e.common check_37a3203e9b91_10.head = .yes ∧
      (∃ s ∈ check_37a3203e9b91_10.items, matched check_37a3203e9b91_10 e s = true) ∧
      (requiresAll check_37a3203e9b91_10.mode = true → ∀ s ∈ check_37a3203e9b91_10.items, accounted check_37a3203e9b91_10 e s = true) :=
  confirmed_iff check_37a3203e9b91_10 e
set_option maxRecDepth 4096 in
example : tests check_37a3203e9b91_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十六条（节选）　凡具备下列条件之一的，可以建立野生药材资源保护区：（一）濒临灭绝状态的稀有珍贵野生药材物种分布的地域；（二）国家和省重点保护的野生药材物种已经遭到破坏，经保护能够恢复自然生态的地域；（三）资源严重减少的主要常用野生药材物种分布集中的地域；（四）对人体防病、治病具有特殊作用的野生药材分布的地域。
连续编号分项核对·择一事由的触发
-/
def check_37a3203e9b91_16 : Rule :=
  ⟨"凡具备下列条件之一的，可以建立野生药材资源保护区：", .reason, ["濒临灭绝状态的稀有珍贵野生药材物种分布的地域", "国家和省重点保护的野生药材物种已经遭到破坏，经保护能够恢复自然生态的地域", "资源严重减少的主要常用野生药材物种分布集中的地域", "对人体防病、治病具有特殊作用的野生药材分布的地域"]⟩
theorem rule_37a3203e9b91_16 (e : Evidence) :
    confirmed check_37a3203e9b91_16 e = true ↔ e.sameCase = true ∧ e.common check_37a3203e9b91_16.head = .yes ∧
      (∃ s ∈ check_37a3203e9b91_16.items, matched check_37a3203e9b91_16 e s = true) ∧
      (requiresAll check_37a3203e9b91_16.mode = true → ∀ s ∈ check_37a3203e9b91_16.items, accounted check_37a3203e9b91_16 e s = true) :=
  confirmed_iff check_37a3203e9b91_16 e
set_option maxRecDepth 4096 in
example : tests check_37a3203e9b91_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十一条（节选）　县级以上负责野生药材资源保护工作的部门及其工作人员有下列情形之一的，由上级行政机关或者行政监察机关对直接负责的主管人员和其他直接责任人员，给予行政处分：（一）未履行法定职责致使本行政区域内的野生药材资源遭到严重破坏的;（二）违法发放《采药证》的;（三）对举报案件不及时立案查处的;（四）私分、截留以及违法处置罚没的钱款或者野生药材的。
连续编号分项核对·择一事由的触发
-/
def check_37a3203e9b91_31 : Rule :=
  ⟨"县级以上负责野生药材资源保护工作的部门及其工作人员有下列情形之一的，由上级行政机关或者行政监察机关对直接负责的主管人员和其他直接责任人员，给予行政处分：", .reason, ["未履行法定职责致使本行政区域内的野生药材资源遭到严重破坏的", "违法发放《采药证》的", "对举报案件不及时立案查处的", "私分、截留以及违法处置罚没的钱款或者野生药材的"]⟩
theorem rule_37a3203e9b91_31 (e : Evidence) :
    confirmed check_37a3203e9b91_31 e = true ↔ e.sameCase = true ∧ e.common check_37a3203e9b91_31.head = .yes ∧
      (∃ s ∈ check_37a3203e9b91_31.items, matched check_37a3203e9b91_31 e s = true) ∧
      (requiresAll check_37a3203e9b91_31.mode = true → ∀ s ∈ check_37a3203e9b91_31.items, accounted check_37a3203e9b91_31 e s = true) :=
  confirmed_iff check_37a3203e9b91_31 e
set_option maxRecDepth 4096 in
example : tests check_37a3203e9b91_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第九条（节选）　县级以上人民政府应当做好下列防震减灾工作，进行监督检查，并推动落实：（一）防震减灾工作体制的健全和完善；（二）防震减灾规划的编制与实施；（三）防震减灾工作经费的落实；（四）地震监测设施和地震观测环境的保护；（五）建设工程抗震设防要求的执行；（六）防震减灾知识的宣传教育；（七）抗震救灾物资的储备以及质量安全；（八）地震应急预案的落实和演练；（九）其他防震减灾工作的落实。
连续编号分项核对·列举事项的分项归属
-/
def check_8120980145dc_9 : Rule :=
  ⟨"县级以上人民政府应当做好下列防震减灾工作，进行监督检查，并推动落实：", .candidate, ["防震减灾工作体制的健全和完善", "防震减灾规划的编制与实施", "防震减灾工作经费的落实", "地震监测设施和地震观测环境的保护", "建设工程抗震设防要求的执行", "防震减灾知识的宣传教育", "抗震救灾物资的储备以及质量安全", "地震应急预案的落实和演练", "其他防震减灾工作的落实"]⟩
theorem rule_8120980145dc_9 (e : Evidence) :
    confirmed check_8120980145dc_9 e = true ↔ e.sameCase = true ∧ e.common check_8120980145dc_9.head = .yes ∧
      (∃ s ∈ check_8120980145dc_9.items, matched check_8120980145dc_9 e s = true) ∧
      (requiresAll check_8120980145dc_9.mode = true → ∀ s ∈ check_8120980145dc_9.items, accounted check_8120980145dc_9 e s = true) :=
  confirmed_iff check_8120980145dc_9 e
set_option maxRecDepth 4096 in
example : tests check_8120980145dc_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第十七条（节选）　职工一方和用人单位在下列事项范围内进行平等协商：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）劳动安全与卫生；（五）补充保险和福利；（六）女职工和未成年工特殊保护；（七）职业技能培训；（八）劳动合同管理；（九）劳动定额；（十）奖惩；（十一）裁员；（十二）集体合同期限；（十三）违反集体合同的责任；（十四）需要协商的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_13379cd1c1cf_17 : Rule :=
  ⟨"职工一方和用人单位在下列事项范围内进行平等协商：", .candidate, ["劳动报酬", "工作时间", "休息休假", "劳动安全与卫生", "补充保险和福利", "女职工和未成年工特殊保护", "职业技能培训", "劳动合同管理", "劳动定额", "奖惩", "裁员", "集体合同期限", "违反集体合同的责任", "需要协商的其他内容"]⟩
theorem rule_13379cd1c1cf_17 (e : Evidence) :
    confirmed check_13379cd1c1cf_17 e = true ↔ e.sameCase = true ∧ e.common check_13379cd1c1cf_17.head = .yes ∧
      (∃ s ∈ check_13379cd1c1cf_17.items, matched check_13379cd1c1cf_17 e s = true) ∧
      (requiresAll check_13379cd1c1cf_17.mode = true → ∀ s ∈ check_13379cd1c1cf_17.items, accounted check_13379cd1c1cf_17 e s = true) :=
  confirmed_iff check_13379cd1c1cf_17 e
set_option maxRecDepth 4096 in
example : tests check_13379cd1c1cf_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十一条（节选）　县级以上人民政府文化主管部门应当根据需要，采取下列措施，支持代表性传承人开展传承、传播活动：（一）提供必要的传承、传播场所；（二）提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动和对外文化交流活动；（四）支持其开展传承、传播活动的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_6ca64c738f2d_21 : Rule :=
  ⟨"县级以上人民政府文化主管部门应当根据需要，采取下列措施，支持代表性传承人开展传承、传播活动：", .duty, ["提供必要的传承、传播场所", "提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动和对外文化交流活动", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_6ca64c738f2d_21 (e : Evidence) :
    confirmed check_6ca64c738f2d_21 e = true ↔ e.sameCase = true ∧ e.common check_6ca64c738f2d_21.head = .yes ∧
      (∃ s ∈ check_6ca64c738f2d_21.items, matched check_6ca64c738f2d_21 e s = true) ∧
      (requiresAll check_6ca64c738f2d_21.mode = true → ∀ s ∈ check_6ca64c738f2d_21.items, accounted check_6ca64c738f2d_21 e s = true) :=
  confirmed_iff check_6ca64c738f2d_21 e
set_option maxRecDepth 4096 in
example : tests check_6ca64c738f2d_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十六条（节选）　对上一年预算执行情况、本年度预算草案及报告，应当重点审查下列内容:（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合有关法律、法规的规定；（三）预算安排是否符合年度经济社会发展目标、国家宏观调控总体要求、国民经济和社会发展相关规划；支出预算和政策是否体现国家和地方各重要领域的重大方针政策和决策部署要求；（四）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的统筹、衔接情况；（五）支出政策实施情况和重点支出、重大投资项目的预算安排情况；（六）预算编制完整、细化情况；（七）政府债务限额和新增债务规模的合理性、一般债务项目合规性、专项债务项目科学性；（八）税收返还和转移支付安排情况；（九）预算安排的重点支出绩效目标设置情况；（十）预备费的规模、预算稳定调节基金的安排情况；（十一）其他与预算有关的重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8cc466d56f62_16 : Rule :=
  ⟨"对上一年预算执行情况、本年度预算草案及报告，应当重点审查下列内容:", .candidate, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合有关法律、法规的规定", "预算安排是否符合年度经济社会发展目标、国家宏观调控总体要求、国民经济和社会发展相关规划；支出预算和政策是否体现国家和地方各重要领域的重大方针政策和决策部署要求", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的统筹、衔接情况", "支出政策实施情况和重点支出、重大投资项目的预算安排情况", "预算编制完整、细化情况", "政府债务限额和新增债务规模的合理性、一般债务项目合规性、专项债务项目科学性", "税收返还和转移支付安排情况", "预算安排的重点支出绩效目标设置情况", "预备费的规模、预算稳定调节基金的安排情况", "其他与预算有关的重要事项"]⟩
theorem rule_8cc466d56f62_16 (e : Evidence) :
    confirmed check_8cc466d56f62_16 e = true ↔ e.sameCase = true ∧ e.common check_8cc466d56f62_16.head = .yes ∧
      (∃ s ∈ check_8cc466d56f62_16.items, matched check_8cc466d56f62_16 e s = true) ∧
      (requiresAll check_8cc466d56f62_16.mode = true → ∀ s ∈ check_8cc466d56f62_16.items, accounted check_8cc466d56f62_16 e s = true) :=
  confirmed_iff check_8cc466d56f62_16 e
set_option maxRecDepth 4096 in
example : tests check_8cc466d56f62_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第七十六条（节选）　禁止食品生产加工小作坊生产加工下列食品：（一）保健食品、特殊医学用途配方食品和婴幼儿配方食品；（二）婴幼儿辅助食品、运动营养食品等具有相应国家标准的特殊膳食用食品；（三）乳制品、饮料、罐头制品、果冻食品；（四）采用传统酿制工艺以外的其他方法生产酒类、酱油和醋，食用油、油脂及其制品（不含压榨植物油）；（五）接受委托生产加工或者采取分装形式生产食品；（六）国家和省、设区的市级人民政府禁止生产加工的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_0060519ef94d_76 : Rule :=
  ⟨"禁止食品生产加工小作坊生产加工下列食品：", .prohibited, ["保健食品、特殊医学用途配方食品和婴幼儿配方食品", "婴幼儿辅助食品、运动营养食品等具有相应国家标准的特殊膳食用食品", "乳制品、饮料、罐头制品、果冻食品", "采用传统酿制工艺以外的其他方法生产酒类、酱油和醋，食用油、油脂及其制品（不含压榨植物油）", "接受委托生产加工或者采取分装形式生产食品", "国家和省、设区的市级人民政府禁止生产加工的其他食品"]⟩
theorem rule_0060519ef94d_76 (e : Evidence) :
    confirmed check_0060519ef94d_76 e = true ↔ e.sameCase = true ∧ e.common check_0060519ef94d_76.head = .yes ∧
      (∃ s ∈ check_0060519ef94d_76.items, matched check_0060519ef94d_76 e s = true) ∧
      (requiresAll check_0060519ef94d_76.mode = true → ∀ s ∈ check_0060519ef94d_76.items, accounted check_0060519ef94d_76 e s = true) :=
  confirmed_iff check_0060519ef94d_76 e
set_option maxRecDepth 4096 in
example : tests check_0060519ef94d_76 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第八十条（节选）　禁止食品小经营从事下列经营行为：（一）制售保健食品、特殊医学用途配方食品和婴幼儿配方食品；（二）制售婴幼儿辅助食品、运动营养食品等具有相应国家标准的特殊膳食用食品；（三）以生鲜乳为原料制售乳制品；（四）制售生食类食品和冷加工糕点；（五）食品批发；（六）国家和省、设区的市级人民政府禁止食品小经营从事的其他经营行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_0060519ef94d_80 : Rule :=
  ⟨"禁止食品小经营从事下列经营行为：", .prohibited, ["制售保健食品、特殊医学用途配方食品和婴幼儿配方食品", "制售婴幼儿辅助食品、运动营养食品等具有相应国家标准的特殊膳食用食品", "以生鲜乳为原料制售乳制品", "制售生食类食品和冷加工糕点", "食品批发", "国家和省、设区的市级人民政府禁止食品小经营从事的其他经营行为"]⟩
theorem rule_0060519ef94d_80 (e : Evidence) :
    confirmed check_0060519ef94d_80 e = true ↔ e.sameCase = true ∧ e.common check_0060519ef94d_80.head = .yes ∧
      (∃ s ∈ check_0060519ef94d_80.items, matched check_0060519ef94d_80 e s = true) ∧
      (requiresAll check_0060519ef94d_80.mode = true → ∀ s ∈ check_0060519ef94d_80.items, accounted check_0060519ef94d_80 e s = true) :=
  confirmed_iff check_0060519ef94d_80 e
set_option maxRecDepth 4096 in
example : tests check_0060519ef94d_80 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十九条（节选）　高速公路经营企业有下列行为之一的，由高速公路管理机构责令限期改正，逾期未改正的给予下列处罚:（一）未按照规定开通或者擅自关闭服务区的，处以一万元罚款；（二）高速公路服务区提供的服务设施不符合经营管理规范的，处以五千元罚款。
连续编号分项核对·择一事由的触发
-/
def check_41a05fc83c29_49 : Rule :=
  ⟨"高速公路经营企业有下列行为之一的，由高速公路管理机构责令限期改正，逾期未改正的给予下列处罚:", .reason, ["未按照规定开通或者擅自关闭服务区的，处以一万元罚款", "高速公路服务区提供的服务设施不符合经营管理规范的，处以五千元罚款"]⟩
theorem rule_41a05fc83c29_49 (e : Evidence) :
    confirmed check_41a05fc83c29_49 e = true ↔ e.sameCase = true ∧ e.common check_41a05fc83c29_49.head = .yes ∧
      (∃ s ∈ check_41a05fc83c29_49.items, matched check_41a05fc83c29_49 e s = true) ∧
      (requiresAll check_41a05fc83c29_49.mode = true → ∀ s ∈ check_41a05fc83c29_49.items, accounted check_41a05fc83c29_49 e s = true) :=
  confirmed_iff check_41a05fc83c29_49 e
set_option maxRecDepth 4096 in
example : tests check_41a05fc83c29_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
