import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三条（节选）　下列不动产权利，依法办理登记：（一）集体土地所有权；（二）房屋等建筑物、构筑物所有权；（三）森林、林木所有权；（四）耕地、林地、草地等土地承包经营权；（五）建设用地使用权；（六）宅基地使用权；（七）海域使用权；（八）居住权；（九）地役权；（十）抵押权；（十一）法律规定需要登记的其他不动产权利。
连续编号分项核对·列举事项的分项归属
-/
def check_bf55877ae53a_3 : Rule :=
  ⟨"下列不动产权利，依法办理登记：", .candidate, ["集体土地所有权", "房屋等建筑物、构筑物所有权", "森林、林木所有权", "耕地、林地、草地等土地承包经营权", "建设用地使用权", "宅基地使用权", "海域使用权", "居住权", "地役权", "抵押权", "法律规定需要登记的其他不动产权利"]⟩
theorem rule_bf55877ae53a_3 (e : Evidence) :
    confirmed check_bf55877ae53a_3 e = true ↔ e.sameCase = true ∧ e.common check_bf55877ae53a_3.head = .yes ∧
      (∃ s ∈ check_bf55877ae53a_3.items, matched check_bf55877ae53a_3 e s = true) ∧
      (requiresAll check_bf55877ae53a_3.mode = true → ∀ s ∈ check_bf55877ae53a_3.items, accounted check_bf55877ae53a_3 e s = true) :=
  confirmed_iff check_bf55877ae53a_3 e
set_option maxRecDepth 4096 in
example : tests check_bf55877ae53a_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十四条（节选）　当事人还可以就下列专利纠纷依法请求调解：（一）侵犯专利权的赔偿数额纠纷；（二）专利申请权和专利权归属纠纷；（三）发明人、设计人资格纠纷；（四）职务发明的发明人、设计人的奖励和报酬纠纷；（五）在发明专利申请公布后专利权授予前使用发明而未支付适当费用的纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_2bfa62861a85_24 : Rule :=
  ⟨"当事人还可以就下列专利纠纷依法请求调解：", .candidate, ["侵犯专利权的赔偿数额纠纷", "专利申请权和专利权归属纠纷", "发明人、设计人资格纠纷", "职务发明的发明人、设计人的奖励和报酬纠纷", "在发明专利申请公布后专利权授予前使用发明而未支付适当费用的纠纷"]⟩
theorem rule_2bfa62861a85_24 (e : Evidence) :
    confirmed check_2bfa62861a85_24 e = true ↔ e.sameCase = true ∧ e.common check_2bfa62861a85_24.head = .yes ∧
      (∃ s ∈ check_2bfa62861a85_24.items, matched check_2bfa62861a85_24 e s = true) ∧
      (requiresAll check_2bfa62861a85_24.mode = true → ∀ s ∈ check_2bfa62861a85_24.items, accounted check_2bfa62861a85_24 e s = true) :=
  confirmed_iff check_2bfa62861a85_24 e
set_option maxRecDepth 4096 in
example : tests check_2bfa62861a85_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第七条（节选）　下列事项不作为代表议案提出：（一）中央国家机关职权范围内的事项；（二）行政机关、监察机关、司法机关职权范围内的事项；（三）区和乡、镇人民代表大会职权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于市人民代表大会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8b14ba6289a5_7 : Rule :=
  ⟨"下列事项不作为代表议案提出：", .candidate, ["中央国家机关职权范围内的事项", "行政机关、监察机关、司法机关职权范围内的事项", "区和乡、镇人民代表大会职权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于市人民代表大会职权范围内的事项"]⟩
theorem rule_8b14ba6289a5_7 (e : Evidence) :
    confirmed check_8b14ba6289a5_7 e = true ↔ e.sameCase = true ∧ e.common check_8b14ba6289a5_7.head = .yes ∧
      (∃ s ∈ check_8b14ba6289a5_7.items, matched check_8b14ba6289a5_7 e s = true) ∧
      (requiresAll check_8b14ba6289a5_7.mode = true → ∀ s ∈ check_8b14ba6289a5_7.items, accounted check_8b14ba6289a5_7 e s = true) :=
  confirmed_iff check_8b14ba6289a5_7 e
set_option maxRecDepth 4096 in
example : tests check_8b14ba6289a5_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第十二条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议、业主小组会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、专项维修资金管理规约、业主大会议事规则的建议；（四）参加业主大会会议、业主小组会议，行使投票权；（五）选举业主委员会委员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业管理区域内物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_8951bc663b8b_12 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .candidate, ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议、业主小组会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、专项维修资金管理规约、业主大会议事规则的建议", "参加业主大会会议、业主小组会议，行使投票权", "选举业主委员会委员，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业管理区域内物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_8951bc663b8b_12 (e : Evidence) :
    confirmed check_8951bc663b8b_12 e = true ↔ e.sameCase = true ∧ e.common check_8951bc663b8b_12.head = .yes ∧
      (∃ s ∈ check_8951bc663b8b_12.items, matched check_8951bc663b8b_12 e s = true) ∧
      (requiresAll check_8951bc663b8b_12.mode = true → ∀ s ∈ check_8951bc663b8b_12.items, accounted check_8951bc663b8b_12 e s = true) :=
  confirmed_iff check_8951bc663b8b_12 e
set_option maxRecDepth 4096 in
example : tests check_8951bc663b8b_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第五条（节选）　区绿化行政管理部门主要职责：（一）编制所属公园的总体规划；（二）负责所属公园的建设、养护和管理；（三）负责有关法律、法规的贯彻实施。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_90f9289fdf52_5 : Rule :=
  ⟨"区绿化行政管理部门主要职责：", .role, ["编制所属公园的总体规划", "负责所属公园的建设、养护和管理", "负责有关法律、法规的贯彻实施"]⟩
theorem rule_90f9289fdf52_5 (e : Evidence) :
    confirmed check_90f9289fdf52_5 e = true ↔ e.sameCase = true ∧ e.common check_90f9289fdf52_5.head = .yes ∧
      (∃ s ∈ check_90f9289fdf52_5.items, matched check_90f9289fdf52_5 e s = true) ∧
      (requiresAll check_90f9289fdf52_5.mode = true → ∀ s ∈ check_90f9289fdf52_5.items, accounted check_90f9289fdf52_5 e s = true) :=
  confirmed_iff check_90f9289fdf52_5 e
set_option maxRecDepth 4096 in
example : tests check_90f9289fdf52_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第十八条（节选）　公路建设资金通过下列渠道和方式筹集：（一）财政拨款；（二）向国内外金融机构或者外国政府贷款；（三）国内外经济组织的投资；（四）依法出让公路收费权的收入；（五）开发、经营公路的公司依法发行股票、公司债券；（六）企业和个人自愿集资；（七）法律或者国务院规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_a738fb39af4d_18 : Rule :=
  ⟨"公路建设资金通过下列渠道和方式筹集：", .candidate, ["财政拨款", "向国内外金融机构或者外国政府贷款", "国内外经济组织的投资", "依法出让公路收费权的收入", "开发、经营公路的公司依法发行股票、公司债券", "企业和个人自愿集资", "法律或者国务院规定的其他方式"]⟩
theorem rule_a738fb39af4d_18 (e : Evidence) :
    confirmed check_a738fb39af4d_18 e = true ↔ e.sameCase = true ∧ e.common check_a738fb39af4d_18.head = .yes ∧
      (∃ s ∈ check_a738fb39af4d_18.items, matched check_a738fb39af4d_18 e s = true) ∧
      (requiresAll check_a738fb39af4d_18.mode = true → ∀ s ∈ check_a738fb39af4d_18.items, accounted check_a738fb39af4d_18 e s = true) :=
  confirmed_iff check_a738fb39af4d_18 e
set_option maxRecDepth 4096 in
example : tests check_a738fb39af4d_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第八条（节选）　下列资产依据法律规定纳入农村集体资产管理范围：（一）成员集体所有的土地等资源性资产；（二）成员集体所有的用于经营的建筑物、设施设备、无形资产、集体投资形成的投资权益等经营性资产；（三）成员集体所有的用于教育、科技、文化、卫生、体育等公共服务的建筑物、设施设备等非经营性资产；（四）政府拨款、减免税费以及接受捐赠、资助形成的资产；（五）依法属于成员集体所有的其他资产。
连续编号分项核对·列举事项的分项归属
-/
def check_9bb66f7a66d1_8 : Rule :=
  ⟨"下列资产依据法律规定纳入农村集体资产管理范围：", .candidate, ["成员集体所有的土地等资源性资产", "成员集体所有的用于经营的建筑物、设施设备、无形资产、集体投资形成的投资权益等经营性资产", "成员集体所有的用于教育、科技、文化、卫生、体育等公共服务的建筑物、设施设备等非经营性资产", "政府拨款、减免税费以及接受捐赠、资助形成的资产", "依法属于成员集体所有的其他资产"]⟩
theorem rule_9bb66f7a66d1_8 (e : Evidence) :
    confirmed check_9bb66f7a66d1_8 e = true ↔ e.sameCase = true ∧ e.common check_9bb66f7a66d1_8.head = .yes ∧
      (∃ s ∈ check_9bb66f7a66d1_8.items, matched check_9bb66f7a66d1_8 e s = true) ∧
      (requiresAll check_9bb66f7a66d1_8.mode = true → ∀ s ∈ check_9bb66f7a66d1_8.items, accounted check_9bb66f7a66d1_8 e s = true) :=
  confirmed_iff check_9bb66f7a66d1_8 e
set_option maxRecDepth 4096 in
example : tests check_9bb66f7a66d1_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十九条（节选）　医疗救助对象范围包括：（一）特困人员；（二）最低生活保障家庭成员；（三）最低生活保障边缘家庭成员；（四）刚性支出困难家庭成员；（五）社会散居孤儿、困境儿童基本生活保障对象、民政定期定量补助对象等国家和本市明确的其他特殊困难人员。
连续编号分项核对·列举事项的分项归属
-/
def check_ce5b2d44e722_19 : Rule :=
  ⟨"医疗救助对象范围包括：", .candidate, ["特困人员", "最低生活保障家庭成员", "最低生活保障边缘家庭成员", "刚性支出困难家庭成员", "社会散居孤儿、困境儿童基本生活保障对象、民政定期定量补助对象等国家和本市明确的其他特殊困难人员"]⟩
theorem rule_ce5b2d44e722_19 (e : Evidence) :
    confirmed check_ce5b2d44e722_19 e = true ↔ e.sameCase = true ∧ e.common check_ce5b2d44e722_19.head = .yes ∧
      (∃ s ∈ check_ce5b2d44e722_19.items, matched check_ce5b2d44e722_19 e s = true) ∧
      (requiresAll check_ce5b2d44e722_19.mode = true → ∀ s ∈ check_ce5b2d44e722_19.items, accounted check_ce5b2d44e722_19 e s = true) :=
  confirmed_iff check_ce5b2d44e722_19 e
set_option maxRecDepth 4096 in
example : tests check_ce5b2d44e722_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十九条（节选）　下列医疗费用不纳入基本医疗保险基金支付范围：（一）应当从工伤保险基金中支付的；（二）应当由第三人负担的；（三）应当由公共卫生负担的；（四）在境外就医的；（五）国家规定不予支付的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_ce5b2d44e722_29 : Rule :=
  ⟨"下列医疗费用不纳入基本医疗保险基金支付范围：", .candidate, ["应当从工伤保险基金中支付的", "应当由第三人负担的", "应当由公共卫生负担的", "在境外就医的", "国家规定不予支付的其他费用"]⟩
theorem rule_ce5b2d44e722_29 (e : Evidence) :
    confirmed check_ce5b2d44e722_29 e = true ↔ e.sameCase = true ∧ e.common check_ce5b2d44e722_29.head = .yes ∧
      (∃ s ∈ check_ce5b2d44e722_29.items, matched check_ce5b2d44e722_29 e s = true) ∧
      (requiresAll check_ce5b2d44e722_29.mode = true → ∀ s ∈ check_ce5b2d44e722_29.items, accounted check_ce5b2d44e722_29 e s = true) :=
  confirmed_iff check_ce5b2d44e722_29 e
set_option maxRecDepth 4096 in
example : tests check_ce5b2d44e722_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第三十条（节选）　对单用途卡经营活动违法行为的行政处罚，由下列部门负责实施（以下统称行政处罚实施部门）：（一）商务、教育领域，由市场监管部门负责实施；（二）文化、旅游、体育领域，由文化旅游部门负责实施；（三）其他领域，由相关行业主管部门、行政执法部门按照市人民政府确定的职责分工负责实施。
连续编号分项核对·列举事项的分项归属
-/
def check_99fe222c87bb_30 : Rule :=
  ⟨"对单用途卡经营活动违法行为的行政处罚，由下列部门负责实施（以下统称行政处罚实施部门）：", .candidate, ["商务、教育领域，由市场监管部门负责实施", "文化、旅游、体育领域，由文化旅游部门负责实施", "其他领域，由相关行业主管部门、行政执法部门按照市人民政府确定的职责分工负责实施"]⟩
theorem rule_99fe222c87bb_30 (e : Evidence) :
    confirmed check_99fe222c87bb_30 e = true ↔ e.sameCase = true ∧ e.common check_99fe222c87bb_30.head = .yes ∧
      (∃ s ∈ check_99fe222c87bb_30.items, matched check_99fe222c87bb_30 e s = true) ∧
      (requiresAll check_99fe222c87bb_30.mode = true → ∀ s ∈ check_99fe222c87bb_30.items, accounted check_99fe222c87bb_30 e s = true) :=
  confirmed_iff check_99fe222c87bb_30 e
set_option maxRecDepth 4096 in
example : tests check_99fe222c87bb_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十条（节选）　经营者不得在商品或者包装上采用下列手段，作引人误解的虚假表示：（一）伪造或者冒用认证标志、名优标志等质量标志，使用被取消的质量标志；（二）伪造或者冒用专利标志，使用已经失效的专利号；（三）伪造或者冒用质量检验合格证明、许可证号、准产证号或者监制单位；（四）伪造或者冒用商品的生产地、制造地、加工地；（五）虚假表述商品的性能、用途、规格、等级、制作成份和含量；（六）伪造生产日期、安全使用期和失效日期或者对日期作模糊标注。
连续编号分项核对·列举禁令的行为命中
-/
def check_e8af45c92c0a_10 : Rule :=
  ⟨"经营者不得在商品或者包装上采用下列手段，作引人误解的虚假表示：", .prohibited, ["伪造或者冒用认证标志、名优标志等质量标志，使用被取消的质量标志", "伪造或者冒用专利标志，使用已经失效的专利号", "伪造或者冒用质量检验合格证明、许可证号、准产证号或者监制单位", "伪造或者冒用商品的生产地、制造地、加工地", "虚假表述商品的性能、用途、规格、等级、制作成份和含量", "伪造生产日期、安全使用期和失效日期或者对日期作模糊标注"]⟩
theorem rule_e8af45c92c0a_10 (e : Evidence) :
    confirmed check_e8af45c92c0a_10 e = true ↔ e.sameCase = true ∧ e.common check_e8af45c92c0a_10.head = .yes ∧
      (∃ s ∈ check_e8af45c92c0a_10.items, matched check_e8af45c92c0a_10 e s = true) ∧
      (requiresAll check_e8af45c92c0a_10.mode = true → ∀ s ∈ check_e8af45c92c0a_10.items, accounted check_e8af45c92c0a_10 e s = true) :=
  confirmed_iff check_e8af45c92c0a_10 e
set_option maxRecDepth 4096 in
example : tests check_e8af45c92c0a_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第二十条（节选）　投标者之间不得采用下列手段串通投标，以损害招标者的利益或者社会公共利益：（一）抬高或者压低投标标价；（二）轮流以高价位或者低价位中标；（三）其他损害招标者利益或者社会公共利益的手段。
连续编号分项核对·列举禁令的行为命中
-/
def check_e8af45c92c0a_20 : Rule :=
  ⟨"投标者之间不得采用下列手段串通投标，以损害招标者的利益或者社会公共利益：", .prohibited, ["抬高或者压低投标标价", "轮流以高价位或者低价位中标", "其他损害招标者利益或者社会公共利益的手段"]⟩
theorem rule_e8af45c92c0a_20 (e : Evidence) :
    confirmed check_e8af45c92c0a_20 e = true ↔ e.sameCase = true ∧ e.common check_e8af45c92c0a_20.head = .yes ∧
      (∃ s ∈ check_e8af45c92c0a_20.items, matched check_e8af45c92c0a_20 e s = true) ∧
      (requiresAll check_e8af45c92c0a_20.mode = true → ∀ s ∈ check_e8af45c92c0a_20.items, accounted check_e8af45c92c0a_20 e s = true) :=
  confirmed_iff check_e8af45c92c0a_20 e
set_option maxRecDepth 4096 in
example : tests check_e8af45c92c0a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第十七条（节选）　常务委员会听取和审议本级人民政府、监察委员会、人民法院和人民检察院的专项工作报告的议题，根据有关法律的规定和下列途径反映的问题确定：（一）本级人民代表大会常务委员会在执法检查中发现的突出问题；（二）本级人民代表大会代表对人民政府、监察委员会、人民法院和人民检察院工作提出的建议、批评和意见集中反映的问题；（三）本级人民代表大会常务委员会组成人员提出的比较集中的问题；（四）本级人民代表大会专门委员会、常务委员会工作机构在调查研究中发现的突出问题；（五）人民来信来访集中反映的问题；（六）社会普遍关注的其他问题。
连续编号分项核对·列举事项的分项归属
-/
def check_c63def2813fc_17 : Rule :=
  ⟨"常务委员会听取和审议本级人民政府、监察委员会、人民法院和人民检察院的专项工作报告的议题，根据有关法律的规定和下列途径反映的问题确定：", .candidate, ["本级人民代表大会常务委员会在执法检查中发现的突出问题", "本级人民代表大会代表对人民政府、监察委员会、人民法院和人民检察院工作提出的建议、批评和意见集中反映的问题", "本级人民代表大会常务委员会组成人员提出的比较集中的问题", "本级人民代表大会专门委员会、常务委员会工作机构在调查研究中发现的突出问题", "人民来信来访集中反映的问题", "社会普遍关注的其他问题"]⟩
theorem rule_c63def2813fc_17 (e : Evidence) :
    confirmed check_c63def2813fc_17 e = true ↔ e.sameCase = true ∧ e.common check_c63def2813fc_17.head = .yes ∧
      (∃ s ∈ check_c63def2813fc_17.items, matched check_c63def2813fc_17 e s = true) ∧
      (requiresAll check_c63def2813fc_17.mode = true → ∀ s ∈ check_c63def2813fc_17.items, accounted check_c63def2813fc_17 e s = true) :=
  confirmed_iff check_c63def2813fc_17 e
set_option maxRecDepth 4096 in
example : tests check_c63def2813fc_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第六条（节选）　格式条款不得含有免除或者减轻提供方下列责任的内容：（一）造成消费者人身伤害依法应当承担的责任；（二）因故意或者重大过失造成消费者财产损失依法应当承担的责任；（三）对提供的商品或者服务依法应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用等责任；（四）依法应当承担的违约责任；（五）不履行通知、协助、保密等合同附随义务应当承担的责任；（六）其他不合理免除或者减轻提供方自身责任的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_c6cf1b4271b6_6 : Rule :=
  ⟨"格式条款不得含有免除或者减轻提供方下列责任的内容：", .candidate, ["造成消费者人身伤害依法应当承担的责任", "因故意或者重大过失造成消费者财产损失依法应当承担的责任", "对提供的商品或者服务依法应当承担的修理、重作、更换、退货、补足商品数量、退还货款和服务费用等责任", "依法应当承担的违约责任", "不履行通知、协助、保密等合同附随义务应当承担的责任", "其他不合理免除或者减轻提供方自身责任的内容"]⟩
theorem rule_c6cf1b4271b6_6 (e : Evidence) :
    confirmed check_c6cf1b4271b6_6 e = true ↔ e.sameCase = true ∧ e.common check_c6cf1b4271b6_6.head = .yes ∧
      (∃ s ∈ check_c6cf1b4271b6_6.items, matched check_c6cf1b4271b6_6 e s = true) ∧
      (requiresAll check_c6cf1b4271b6_6.mode = true → ∀ s ∈ check_c6cf1b4271b6_6.items, accounted check_c6cf1b4271b6_6 e s = true) :=
  confirmed_iff check_c6cf1b4271b6_6 e
set_option maxRecDepth 4096 in
example : tests check_c6cf1b4271b6_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第七条（节选）　格式条款不得含有加重消费者下列责任的内容：（一）违约金或者损害赔偿金超过法定数额或者合理数额；（二）承担应当由提供方承担的经营风险责任；（三）其他加重消费者责任的其他内容。
连续编号分项核对·列举禁令的行为命中
-/
def check_c6cf1b4271b6_7 : Rule :=
  ⟨"格式条款不得含有加重消费者下列责任的内容：", .prohibited, ["违约金或者损害赔偿金超过法定数额或者合理数额", "承担应当由提供方承担的经营风险责任", "其他加重消费者责任的其他内容"]⟩
theorem rule_c6cf1b4271b6_7 (e : Evidence) :
    confirmed check_c6cf1b4271b6_7 e = true ↔ e.sameCase = true ∧ e.common check_c6cf1b4271b6_7.head = .yes ∧
      (∃ s ∈ check_c6cf1b4271b6_7.items, matched check_c6cf1b4271b6_7 e s = true) ∧
      (requiresAll check_c6cf1b4271b6_7.mode = true → ∀ s ∈ check_c6cf1b4271b6_7.items, accounted check_c6cf1b4271b6_7 e s = true) :=
  confirmed_iff check_c6cf1b4271b6_7 e
set_option maxRecDepth 4096 in
example : tests check_c6cf1b4271b6_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第八条（节选）　格式条款不得含有排除或者限制消费者下列权利的内容：（一）依法变更或者解除合同；（二）请求支付违约金或者请求损害赔偿金；（三）提供方单方享有解释权或者最终解释权；（四）就合同争议依法投诉、举报、请求调解、申请仲裁、提起诉讼的权利；（五）依法自主选择商品或者服务的权利；（六）其他排除或者限制消费者权利的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_c6cf1b4271b6_8 : Rule :=
  ⟨"格式条款不得含有排除或者限制消费者下列权利的内容：", .candidate, ["依法变更或者解除合同", "请求支付违约金或者请求损害赔偿金", "提供方单方享有解释权或者最终解释权", "就合同争议依法投诉、举报、请求调解、申请仲裁、提起诉讼的权利", "依法自主选择商品或者服务的权利", "其他排除或者限制消费者权利的内容"]⟩
theorem rule_c6cf1b4271b6_8 (e : Evidence) :
    confirmed check_c6cf1b4271b6_8 e = true ↔ e.sameCase = true ∧ e.common check_c6cf1b4271b6_8.head = .yes ∧
      (∃ s ∈ check_c6cf1b4271b6_8.items, matched check_c6cf1b4271b6_8 e s = true) ∧
      (requiresAll check_c6cf1b4271b6_8.mode = true → ∀ s ∈ check_c6cf1b4271b6_8.items, accounted check_c6cf1b4271b6_8 e s = true) :=
  confirmed_iff check_c6cf1b4271b6_8 e
set_option maxRecDepth 4096 in
example : tests check_c6cf1b4271b6_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二十四条（节选）　商品交易市场歇业或者终止营业的，市场经营管理者应当按照下列规定办理：（一）提前三个月通知场内经营者，但合同另有约定的从其约定；（二）以零售为主的商品交易市场，应当提前三个月在市场入口处张贴公示。
连续编号分项核对·列举事项的分项归属
-/
def check_4f1af66b8aff_24 : Rule :=
  ⟨"商品交易市场歇业或者终止营业的，市场经营管理者应当按照下列规定办理：", .candidate, ["提前三个月通知场内经营者，但合同另有约定的从其约定", "以零售为主的商品交易市场，应当提前三个月在市场入口处张贴公示"]⟩
theorem rule_4f1af66b8aff_24 (e : Evidence) :
    confirmed check_4f1af66b8aff_24 e = true ↔ e.sameCase = true ∧ e.common check_4f1af66b8aff_24.head = .yes ∧
      (∃ s ∈ check_4f1af66b8aff_24.items, matched check_4f1af66b8aff_24 e s = true) ∧
      (requiresAll check_4f1af66b8aff_24.mode = true → ∀ s ∈ check_4f1af66b8aff_24.items, accounted check_4f1af66b8aff_24 e s = true) :=
  confirmed_iff check_4f1af66b8aff_24 e
set_option maxRecDepth 4096 in
example : tests check_4f1af66b8aff_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十条（节选）　地方金融组织的下列事项，应当向市地方金融监管部门或者区金融工作部门（以下统称地方金融管理部门）备案：（一）在本市或者外省市设立分支机构；（二）变更组织名称、住所或者主要经营场所、注册资本、控股股东或者主要股东；（三）变更法定代表人、董事、监事或者高级管理人员；（四）市地方金融监管部门规定的其他应当备案的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_973b23b2ff80_10 : Rule :=
  ⟨"地方金融组织的下列事项，应当向市地方金融监管部门或者区金融工作部门（以下统称地方金融管理部门）备案：", .candidate, ["在本市或者外省市设立分支机构", "变更组织名称、住所或者主要经营场所、注册资本、控股股东或者主要股东", "变更法定代表人、董事、监事或者高级管理人员", "市地方金融监管部门规定的其他应当备案的事项"]⟩
theorem rule_973b23b2ff80_10 (e : Evidence) :
    confirmed check_973b23b2ff80_10 e = true ↔ e.sameCase = true ∧ e.common check_973b23b2ff80_10.head = .yes ∧
      (∃ s ∈ check_973b23b2ff80_10.items, matched check_973b23b2ff80_10 e s = true) ∧
      (requiresAll check_973b23b2ff80_10.mode = true → ∀ s ∈ check_973b23b2ff80_10.items, accounted check_973b23b2ff80_10 e s = true) :=
  confirmed_iff check_973b23b2ff80_10 e
set_option maxRecDepth 4096 in
example : tests check_973b23b2ff80_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第三十一条（节选）　在本市行政区域内发生重大风险事件，影响区域金融稳定或者社会秩序的，发挥国务院金融稳定发展委员会办公室地方协调机制和市金融工作议事协调机制作用，推动相关部门依法做好风险防范和处置工作：（一）中央金融监管部门在沪派出机构、地方金融管理部门按照各自职责分工开展各自领域非法金融机构和非法地方金融组织、非法金融业务活动的风险识别和预警，做好案件性质认定、移送、防范和处置工作；（二）公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施；（三）市场监管部门对涉嫌违法违规开展金融业务的一般登记注册企业加强名称、经营范围和股东的登记管理，依法开展失信行为的联合惩戒；（四）网信、通信管理等部门对涉嫌违法违规开展金融业务的企业，依法采取暂停相关业务、关闭网站等处置措施；（五）人民法院、人民检察院和其他相关行业主管部门按照各自职责做好风险防范和处置工作。
连续编号分项核对·列举事项的分项归属
-/
def check_973b23b2ff80_31 : Rule :=
  ⟨"在本市行政区域内发生重大风险事件，影响区域金融稳定或者社会秩序的，发挥国务院金融稳定发展委员会办公室地方协调机制和市金融工作议事协调机制作用，推动相关部门依法做好风险防范和处置工作：", .candidate, ["中央金融监管部门在沪派出机构、地方金融管理部门按照各自职责分工开展各自领域非法金融机构和非法地方金融组织、非法金融业务活动的风险识别和预警，做好案件性质认定、移送、防范和处置工作", "公安机关负责查处涉嫌金融犯罪活动，依法采取冻结涉案资金、限制相关涉案人员出境等措施", "市场监管部门对涉嫌违法违规开展金融业务的一般登记注册企业加强名称、经营范围和股东的登记管理，依法开展失信行为的联合惩戒", "网信、通信管理等部门对涉嫌违法违规开展金融业务的企业，依法采取暂停相关业务、关闭网站等处置措施", "人民法院、人民检察院和其他相关行业主管部门按照各自职责做好风险防范和处置工作"]⟩
theorem rule_973b23b2ff80_31 (e : Evidence) :
    confirmed check_973b23b2ff80_31 e = true ↔ e.sameCase = true ∧ e.common check_973b23b2ff80_31.head = .yes ∧
      (∃ s ∈ check_973b23b2ff80_31.items, matched check_973b23b2ff80_31 e s = true) ∧
      (requiresAll check_973b23b2ff80_31.mode = true → ∀ s ∈ check_973b23b2ff80_31.items, accounted check_973b23b2ff80_31 e s = true) :=
  confirmed_iff check_973b23b2ff80_31 e
set_option maxRecDepth 4096 in
example : tests check_973b23b2ff80_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第六十条（节选）　下列范围内裸露土地应当依本条规定进行覆盖、绿化或者铺装：（一）单位范围内的裸露土地，由所在单位进行绿化或者铺装；（二）暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；闲置三个月以上的建设用地，由建设单位进行绿化或者铺装；（三）市政道路、河道沿线、公共绿地以及其他公共用地的裸露土地，分别由交通、水务、绿化以及其他行政管理部门组织进行绿化或者铺装。
连续编号分项核对·列举事项的分项归属
-/
def check_8cf39f0bccc5_60 : Rule :=
  ⟨"下列范围内裸露土地应当依本条规定进行覆盖、绿化或者铺装：", .candidate, ["单位范围内的裸露土地，由所在单位进行绿化或者铺装", "暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；闲置三个月以上的建设用地，由建设单位进行绿化或者铺装", "市政道路、河道沿线、公共绿地以及其他公共用地的裸露土地，分别由交通、水务、绿化以及其他行政管理部门组织进行绿化或者铺装"]⟩
theorem rule_8cf39f0bccc5_60 (e : Evidence) :
    confirmed check_8cf39f0bccc5_60 e = true ↔ e.sameCase = true ∧ e.common check_8cf39f0bccc5_60.head = .yes ∧
      (∃ s ∈ check_8cf39f0bccc5_60.items, matched check_8cf39f0bccc5_60 e s = true) ∧
      (requiresAll check_8cf39f0bccc5_60.mode = true → ∀ s ∈ check_8cf39f0bccc5_60.items, accounted check_8cf39f0bccc5_60 e s = true) :=
  confirmed_iff check_8cf39f0bccc5_60 e
set_option maxRecDepth 4096 in
example : tests check_8cf39f0bccc5_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二十九条（节选）　负有安全生产监督管理职责的部门可以根据需要，从专家库中聘请专家组成专家组，为以下安全生产问题提供决策建议：（一）安全生产重大风险和相关趋势的评估和预测；（二）安全生产相关重要规划、政策、预案的拟订、演练和评估；（三）其他本市安全生产工作中带有长远性、全局性、战略性和疑难性的重大问题。
连续编号分项核对·列举事项的分项归属
-/
def check_52431c4bad2c_29 : Rule :=
  ⟨"负有安全生产监督管理职责的部门可以根据需要，从专家库中聘请专家组成专家组，为以下安全生产问题提供决策建议：", .candidate, ["安全生产重大风险和相关趋势的评估和预测", "安全生产相关重要规划、政策、预案的拟订、演练和评估", "其他本市安全生产工作中带有长远性、全局性、战略性和疑难性的重大问题"]⟩
theorem rule_52431c4bad2c_29 (e : Evidence) :
    confirmed check_52431c4bad2c_29 e = true ↔ e.sameCase = true ∧ e.common check_52431c4bad2c_29.head = .yes ∧
      (∃ s ∈ check_52431c4bad2c_29.items, matched check_52431c4bad2c_29 e s = true) ∧
      (requiresAll check_52431c4bad2c_29.mode = true → ∀ s ∈ check_52431c4bad2c_29.items, accounted check_52431c4bad2c_29 e s = true) :=
  confirmed_iff check_52431c4bad2c_29 e
set_option maxRecDepth 4096 in
example : tests check_52431c4bad2c_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十七条（节选）　生产经营活动中，从业人员享有下列权利：（一）在集体合同、劳动合同中，载明劳动安全、防止职业危害和工伤保险等事项；（二）了解其作业场所、工作岗位存在的危险因素以及防范、应急措施；（三）对本单位安全生产工作中存在的问题提出建议、批评、检举和控告；（四）拒绝违章指挥、强令冒险作业的要求；（五）发现直接危及人身安全的紧急情况时，停止作业或者在采取可能的应急措施后撤离作业场所；（六）因生产安全事故受到损害后提出赔偿要求；（七）接受安全生产教育和培训，掌握本职工作所必需的安全生产技能；（八）获得生产经营单位提供的符合国家和行业标准的劳动条件和劳动防护用品；（九）因接触职业危害因素接受符合国家有关规定的职业健康检查；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_52431c4bad2c_57 : Rule :=
  ⟨"生产经营活动中，从业人员享有下列权利：", .candidate, ["在集体合同、劳动合同中，载明劳动安全、防止职业危害和工伤保险等事项", "了解其作业场所、工作岗位存在的危险因素以及防范、应急措施", "对本单位安全生产工作中存在的问题提出建议、批评、检举和控告", "拒绝违章指挥、强令冒险作业的要求", "发现直接危及人身安全的紧急情况时，停止作业或者在采取可能的应急措施后撤离作业场所", "因生产安全事故受到损害后提出赔偿要求", "接受安全生产教育和培训，掌握本职工作所必需的安全生产技能", "获得生产经营单位提供的符合国家和行业标准的劳动条件和劳动防护用品", "因接触职业危害因素接受符合国家有关规定的职业健康检查", "法律、法规规定的其他权利"]⟩
theorem rule_52431c4bad2c_57 (e : Evidence) :
    confirmed check_52431c4bad2c_57 e = true ↔ e.sameCase = true ∧ e.common check_52431c4bad2c_57.head = .yes ∧
      (∃ s ∈ check_52431c4bad2c_57.items, matched check_52431c4bad2c_57 e s = true) ∧
      (requiresAll check_52431c4bad2c_57.mode = true → ∀ s ∈ check_52431c4bad2c_57.items, accounted check_52431c4bad2c_57 e s = true) :=
  confirmed_iff check_52431c4bad2c_57 e
set_option maxRecDepth 4096 in
example : tests check_52431c4bad2c_57 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十一条（节选）　本市相关部门应当根据信用信息，依照法律、行政法规的规定，对存在失信行为的生产经营单位及其有关从业人员实施以下联合惩戒措施：（一）增加监督检查的频次；（二）上调有关保险费率；（三）在政府采购、招标投标、资金和项目支持、国有土地使用权出让或者授予荣誉等方面予以限制；（四）对因出具虚假数据或者虚假报告受到处罚的中介服务机构，自处罚决定作出之日起三年内，不购买其服务。
连续编号分项核对·列举事项的分项归属
-/
def check_52431c4bad2c_71 : Rule :=
  ⟨"本市相关部门应当根据信用信息，依照法律、行政法规的规定，对存在失信行为的生产经营单位及其有关从业人员实施以下联合惩戒措施：", .candidate, ["增加监督检查的频次", "上调有关保险费率", "在政府采购、招标投标、资金和项目支持、国有土地使用权出让或者授予荣誉等方面予以限制", "对因出具虚假数据或者虚假报告受到处罚的中介服务机构，自处罚决定作出之日起三年内，不购买其服务"]⟩
theorem rule_52431c4bad2c_71 (e : Evidence) :
    confirmed check_52431c4bad2c_71 e = true ↔ e.sameCase = true ∧ e.common check_52431c4bad2c_71.head = .yes ∧
      (∃ s ∈ check_52431c4bad2c_71.items, matched check_52431c4bad2c_71 e s = true) ∧
      (requiresAll check_52431c4bad2c_71.mode = true → ∀ s ∈ check_52431c4bad2c_71.items, accounted check_52431c4bad2c_71 e s = true) :=
  confirmed_iff check_52431c4bad2c_71 e
set_option maxRecDepth 4096 in
example : tests check_52431c4bad2c_71 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十一条（节选）　下列情形，应当以规范汉字为基本用字：（一）国家机关的公务用字；（二）学校及其他教育机构的教育教学用字；（三）本市出版的汉语文出版物用字；（四）影视屏幕用字；（五）法人和其他组织的名称、招牌用字；（六）广告、公共场所的设施用字；（七）公共服务行业的服务用字；（八）本市设计、制作，在境内使用的中文信息技术产品的用字和在本市注册的网站的网页用字；（九）在本市销售的商品的包装、说明用字；（十）本市召开或者举办的各类会议、展览、大型活动的用字。
连续编号分项核对·列举事项的分项归属
-/
def check_073535fbf1cb_11 : Rule :=
  ⟨"下列情形，应当以规范汉字为基本用字：", .candidate, ["国家机关的公务用字", "学校及其他教育机构的教育教学用字", "本市出版的汉语文出版物用字", "影视屏幕用字", "法人和其他组织的名称、招牌用字", "广告、公共场所的设施用字", "公共服务行业的服务用字", "本市设计、制作，在境内使用的中文信息技术产品的用字和在本市注册的网站的网页用字", "在本市销售的商品的包装、说明用字", "本市召开或者举办的各类会议、展览、大型活动的用字"]⟩
theorem rule_073535fbf1cb_11 (e : Evidence) :
    confirmed check_073535fbf1cb_11 e = true ↔ e.sameCase = true ∧ e.common check_073535fbf1cb_11.head = .yes ∧
      (∃ s ∈ check_073535fbf1cb_11.items, matched check_073535fbf1cb_11 e s = true) ∧
      (requiresAll check_073535fbf1cb_11.mode = true → ∀ s ∈ check_073535fbf1cb_11.items, accounted check_073535fbf1cb_11 e s = true) :=
  confirmed_iff check_073535fbf1cb_11 e
set_option maxRecDepth 4096 in
example : tests check_073535fbf1cb_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第二十九条（节选）　审计机关在审计中发现的下列问题和事项，应当采用专题报告等方式向本级人民政府报告：（一）涉嫌重大违法犯罪的问题；（二）与财政收支、财务收支的有关政策及其执行中存在的重大问题；（三）关系经济安全的重大问题；（四）关系信息安全的重大问题；（五）影响社会公共利益的重大问题；（六）其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6bc15019d46f_29 : Rule :=
  ⟨"审计机关在审计中发现的下列问题和事项，应当采用专题报告等方式向本级人民政府报告：", .candidate, ["涉嫌重大违法犯罪的问题", "与财政收支、财务收支的有关政策及其执行中存在的重大问题", "关系经济安全的重大问题", "关系信息安全的重大问题", "影响社会公共利益的重大问题", "其他重大事项"]⟩
theorem rule_6bc15019d46f_29 (e : Evidence) :
    confirmed check_6bc15019d46f_29 e = true ↔ e.sameCase = true ∧ e.common check_6bc15019d46f_29.head = .yes ∧
      (∃ s ∈ check_6bc15019d46f_29.items, matched check_6bc15019d46f_29 e s = true) ∧
      (requiresAll check_6bc15019d46f_29.mode = true → ∀ s ∈ check_6bc15019d46f_29.items, accounted check_6bc15019d46f_29 e s = true) :=
  confirmed_iff check_6bc15019d46f_29 e
set_option maxRecDepth 4096 in
example : tests check_6bc15019d46f_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十六条（节选）　依法建立的街道、乡镇总工会，区产业工会和基层工会组织具备下列条件，并报区总工会或者市产业工会批准后，取得社会团体法人资格：（一）已经建立工会委员会；（二）有必要的财产或者经费；（三）有自己的名称和办公场所；（四）能够独立承担民事责任。
连续编号分项核对·列举事项的分项归属
-/
def check_104aa92e6ec7_16 : Rule :=
  ⟨"依法建立的街道、乡镇总工会，区产业工会和基层工会组织具备下列条件，并报区总工会或者市产业工会批准后，取得社会团体法人资格：", .candidate, ["已经建立工会委员会", "有必要的财产或者经费", "有自己的名称和办公场所", "能够独立承担民事责任"]⟩
theorem rule_104aa92e6ec7_16 (e : Evidence) :
    confirmed check_104aa92e6ec7_16 e = true ↔ e.sameCase = true ∧ e.common check_104aa92e6ec7_16.head = .yes ∧
      (∃ s ∈ check_104aa92e6ec7_16.items, matched check_104aa92e6ec7_16 e s = true) ∧
      (requiresAll check_104aa92e6ec7_16.mode = true → ∀ s ∈ check_104aa92e6ec7_16.items, accounted check_104aa92e6ec7_16 e s = true) :=
  confirmed_iff check_104aa92e6ec7_16 e
set_option maxRecDepth 4096 in
example : tests check_104aa92e6ec7_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第五十五条（节选）　建设行政管理部门和其他有关部门在履行建设工程质量和安全监督管理职责时，有权采取下列措施：（一）要求被检查单位提供有关建设工程质量和安全的资料；（二）进入被检查单位的施工现场进行检查，并将检查的时间、地点、内容、发现的问题及其处理情况，作出书面记录；（三）发现有影响建设工程质量的问题或者安全事故隐患时，责令改正或者立即排除；重大安全事故隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员或者暂停施工；（四）法律、法规规定采取的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_d7062fcb715b_55 : Rule :=
  ⟨"建设行政管理部门和其他有关部门在履行建设工程质量和安全监督管理职责时，有权采取下列措施：", .candidate, ["要求被检查单位提供有关建设工程质量和安全的资料", "进入被检查单位的施工现场进行检查，并将检查的时间、地点、内容、发现的问题及其处理情况，作出书面记录", "发现有影响建设工程质量的问题或者安全事故隐患时，责令改正或者立即排除；重大安全事故隐患排除前或者排除过程中无法保证安全的，责令从危险区域内撤出作业人员或者暂停施工", "法律、法规规定采取的其他措施"]⟩
theorem rule_d7062fcb715b_55 (e : Evidence) :
    confirmed check_d7062fcb715b_55 e = true ↔ e.sameCase = true ∧ e.common check_d7062fcb715b_55.head = .yes ∧
      (∃ s ∈ check_d7062fcb715b_55.items, matched check_d7062fcb715b_55 e s = true) ∧
      (requiresAll check_d7062fcb715b_55.mode = true → ∀ s ∈ check_d7062fcb715b_55.items, accounted check_d7062fcb715b_55 e s = true) :=
  confirmed_iff check_d7062fcb715b_55 e
set_option maxRecDepth 4096 in
example : tests check_d7062fcb715b_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十七条（节选）　兵役证按照下列规定保管和使用：（一）兵役证由适龄公民保管，遗失兵役证的，应当及时向发证单位申请补发；（二）经兵役登记的适龄公民变更户籍所在地或者就业单位，应当及时到发证单位办理兵役登记变更的手续；（三）十八至二十四周岁的男性公民，在就业（含临时就业）、就学、申请出境、办理工商营业执照或者其他专业证件时，应当向有关部门或者单位出示兵役证，有关部门或者单位必须予以查验。
连续编号分项核对·列举事项的分项归属
-/
def check_881baf7c18cf_17 : Rule :=
  ⟨"兵役证按照下列规定保管和使用：", .candidate, ["兵役证由适龄公民保管，遗失兵役证的，应当及时向发证单位申请补发", "经兵役登记的适龄公民变更户籍所在地或者就业单位，应当及时到发证单位办理兵役登记变更的手续", "十八至二十四周岁的男性公民，在就业（含临时就业）、就学、申请出境、办理工商营业执照或者其他专业证件时，应当向有关部门或者单位出示兵役证，有关部门或者单位必须予以查验"]⟩
theorem rule_881baf7c18cf_17 (e : Evidence) :
    confirmed check_881baf7c18cf_17 e = true ↔ e.sameCase = true ∧ e.common check_881baf7c18cf_17.head = .yes ∧
      (∃ s ∈ check_881baf7c18cf_17.items, matched check_881baf7c18cf_17 e s = true) ∧
      (requiresAll check_881baf7c18cf_17.mode = true → ∀ s ∈ check_881baf7c18cf_17.items, accounted check_881baf7c18cf_17 e s = true) :=
  confirmed_iff check_881baf7c18cf_17 e
set_option maxRecDepth 4096 in
example : tests check_881baf7c18cf_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二条（节选）　本条例所称的营业性文化娱乐场所是指以营利为目的的下列场所：（一）舞厅、卡拉OK厅；（二）游戏机房；（三）游艺机房；（四）国家或者本市确定的其他文化娱乐场所。
连续编号分项核对·列举事项的分项归属
-/
def check_108575d75441_2 : Rule :=
  ⟨"本条例所称的营业性文化娱乐场所是指以营利为目的的下列场所：", .candidate, ["舞厅、卡拉OK厅", "游戏机房", "游艺机房", "国家或者本市确定的其他文化娱乐场所"]⟩
theorem rule_108575d75441_2 (e : Evidence) :
    confirmed check_108575d75441_2 e = true ↔ e.sameCase = true ∧ e.common check_108575d75441_2.head = .yes ∧
      (∃ s ∈ check_108575d75441_2.items, matched check_108575d75441_2 e s = true) ∧
      (requiresAll check_108575d75441_2.mode = true → ∀ s ∈ check_108575d75441_2.items, accounted check_108575d75441_2 e s = true) :=
  confirmed_iff check_108575d75441_2 e
set_option maxRecDepth 4096 in
example : tests check_108575d75441_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五十条（节选）　市、区档案主管部门依法对档案馆以及机关、团体、企业事业单位和其他组织的下列情况，进行监督检查：（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案信息化建设和信息安全保障情况；（六）对所属单位档案工作的监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_d5645e67f5b6_50 : Rule :=
  ⟨"市、区档案主管部门依法对档案馆以及机关、团体、企业事业单位和其他组织的下列情况，进行监督检查：", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案信息化建设和信息安全保障情况", "对所属单位档案工作的监督和指导情况"]⟩
theorem rule_d5645e67f5b6_50 (e : Evidence) :
    confirmed check_d5645e67f5b6_50 e = true ↔ e.sameCase = true ∧ e.common check_d5645e67f5b6_50.head = .yes ∧
      (∃ s ∈ check_d5645e67f5b6_50.items, matched check_d5645e67f5b6_50 e s = true) ∧
      (requiresAll check_d5645e67f5b6_50.mode = true → ∀ s ∈ check_d5645e67f5b6_50.items, accounted check_d5645e67f5b6_50 e s = true) :=
  confirmed_iff check_d5645e67f5b6_50 e
set_option maxRecDepth 4096 in
example : tests check_d5645e67f5b6_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五十一条（节选）　市、区档案主管部门应当对下列档案，进行重点监督管理：（一）具有永久保存价值的档案；（二）重要会议、重要工作、重大活动和重大突发事件应对的档案；（三）发生机构变动或者撤销、合并等情形的机关、人民团体、国有企业事业单位的档案；（四）其他需要重点监管的档案。
连续编号分项核对·列举事项的分项归属
-/
def check_d5645e67f5b6_51 : Rule :=
  ⟨"市、区档案主管部门应当对下列档案，进行重点监督管理：", .candidate, ["具有永久保存价值的档案", "重要会议、重要工作、重大活动和重大突发事件应对的档案", "发生机构变动或者撤销、合并等情形的机关、人民团体、国有企业事业单位的档案", "其他需要重点监管的档案"]⟩
theorem rule_d5645e67f5b6_51 (e : Evidence) :
    confirmed check_d5645e67f5b6_51 e = true ↔ e.sameCase = true ∧ e.common check_d5645e67f5b6_51.head = .yes ∧
      (∃ s ∈ check_d5645e67f5b6_51.items, matched check_d5645e67f5b6_51 e s = true) ∧
      (requiresAll check_d5645e67f5b6_51.mode = true → ∀ s ∈ check_d5645e67f5b6_51.items, accounted check_d5645e67f5b6_51 e s = true) :=
  confirmed_iff check_d5645e67f5b6_51 e
set_option maxRecDepth 4096 in
example : tests check_d5645e67f5b6_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十六条（节选）　准备结婚的男女双方，应当持下列证件到一方户口所在地的婚前医学检查单位接受婚前医学检查：（一）居民身份证或者其他有效身份证明和户籍证明；（二）工作单位或者户口所在地的居（村）民委员会出具的《婚姻状况证明》。
连续编号分项核对·列举事项的分项归属
-/
def check_014077948906_16 : Rule :=
  ⟨"准备结婚的男女双方，应当持下列证件到一方户口所在地的婚前医学检查单位接受婚前医学检查：", .candidate, ["居民身份证或者其他有效身份证明和户籍证明", "工作单位或者户口所在地的居（村）民委员会出具的《婚姻状况证明》"]⟩
theorem rule_014077948906_16 (e : Evidence) :
    confirmed check_014077948906_16 e = true ↔ e.sameCase = true ∧ e.common check_014077948906_16.head = .yes ∧
      (∃ s ∈ check_014077948906_16.items, matched check_014077948906_16 e s = true) ∧
      (requiresAll check_014077948906_16.mode = true → ∀ s ∈ check_014077948906_16.items, accounted check_014077948906_16 e s = true) :=
  confirmed_iff check_014077948906_16 e
set_option maxRecDepth 4096 in
example : tests check_014077948906_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十二条（节选）　凡违反本规定有关条款的，由渔政监督管理机构按下列规定处理：（一）违反本规定第九条第一款的，应即纠正；造成损失的，应予赔偿；（二）违反本规定第九条第二款的，应赔偿损失，并处罚款；（三）违反本规定第十条，领取养殖使用证后无正当理由不适时放养水产苗种或者不按市渔业行政管理部门规定的数量放养水产苗种的，注销其养殖使用证；（四）违反本规定第十二条的，责令撤除其设施；拒不撤除的，予以没收；（五）违反本规定第十三条的，应责令其恢复原状，赔偿损失；（六）违反本规定第十四条第二款的，应赔偿损失，没收其渔获物及捕捞工具，已出售的，追缴非法所得，并处罚款；（七）违反本规定第十一条、第十五条的，按照《中华人民共和国渔业法》第四十一条的相关规定进行处罚；（八）违反本规定第十七条，使用破坏水产资源的方法进行捕捞的，按照《中华人民共和国渔业法》第三十八条的相关规定进行处罚；（九）违反本规定第十八条造成水产资源损失的，应予赔偿，并责令其限期治理，处以罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_9902f1bb7bab_22 : Rule :=
  ⟨"凡违反本规定有关条款的，由渔政监督管理机构按下列规定处理：", .candidate, ["违反本规定第九条第一款的，应即纠正；造成损失的，应予赔偿", "违反本规定第九条第二款的，应赔偿损失，并处罚款", "违反本规定第十条，领取养殖使用证后无正当理由不适时放养水产苗种或者不按市渔业行政管理部门规定的数量放养水产苗种的，注销其养殖使用证", "违反本规定第十二条的，责令撤除其设施；拒不撤除的，予以没收", "违反本规定第十三条的，应责令其恢复原状，赔偿损失", "违反本规定第十四条第二款的，应赔偿损失，没收其渔获物及捕捞工具，已出售的，追缴非法所得，并处罚款", "违反本规定第十一条、第十五条的，按照《中华人民共和国渔业法》第四十一条的相关规定进行处罚", "违反本规定第十七条，使用破坏水产资源的方法进行捕捞的，按照《中华人民共和国渔业法》第三十八条的相关规定进行处罚", "违反本规定第十八条造成水产资源损失的，应予赔偿，并责令其限期治理，处以罚款"]⟩
theorem rule_9902f1bb7bab_22 (e : Evidence) :
    confirmed check_9902f1bb7bab_22 e = true ↔ e.sameCase = true ∧ e.common check_9902f1bb7bab_22.head = .yes ∧
      (∃ s ∈ check_9902f1bb7bab_22.items, matched check_9902f1bb7bab_22 e s = true) ∧
      (requiresAll check_9902f1bb7bab_22.mode = true → ∀ s ∈ check_9902f1bb7bab_22.items, accounted check_9902f1bb7bab_22 e s = true) :=
  confirmed_iff check_9902f1bb7bab_22 e
set_option maxRecDepth 4096 in
example : tests check_9902f1bb7bab_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第十条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系或者支付劳动报酬、劳务报酬；（六）在签订、履行、变更、解除和终止劳动合同过程中受到损害，主张权利的；（七）请求认定公民无民事行为能力或者限制民事行为能力；（八）请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿；（九）因突发事件受到人身损害，请求赔偿的；（十）因遗赠扶养协议纠纷主张相关民事权益的；（十一）婚姻关系中一方构成重婚罪，另一方要求离婚或者主张相关民事权益的；（十二）请求环境污染、生态破坏损害赔偿；（十三）在农业生产中使用假劣种子、农业投入品等造成经济损失请求赔偿的；（十四）因依法经不动产登记的居住权受到侵害主张相关权益的；（十五）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3d46e120560d_10 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系或者支付劳动报酬、劳务报酬", "在签订、履行、变更、解除和终止劳动合同过程中受到损害，主张权利的", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿", "因突发事件受到人身损害，请求赔偿的", "因遗赠扶养协议纠纷主张相关民事权益的", "婚姻关系中一方构成重婚罪，另一方要求离婚或者主张相关民事权益的", "请求环境污染、生态破坏损害赔偿", "在农业生产中使用假劣种子、农业投入品等造成经济损失请求赔偿的", "因依法经不动产登记的居住权受到侵害主张相关权益的", "法律、法规、规章规定的其他情形"]⟩
theorem rule_3d46e120560d_10 (e : Evidence) :
    confirmed check_3d46e120560d_10 e = true ↔ e.sameCase = true ∧ e.common check_3d46e120560d_10.head = .yes ∧
      (∃ s ∈ check_3d46e120560d_10.items, matched check_3d46e120560d_10 e s = true) ∧
      (requiresAll check_3d46e120560d_10.mode = true → ∀ s ∈ check_3d46e120560d_10.items, accounted check_3d46e120560d_10 e s = true) :=
  confirmed_iff check_3d46e120560d_10 e
set_option maxRecDepth 4096 in
example : tests check_3d46e120560d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十五条（节选）　公安派出所应当履行下列消防工作职责：（一）对辖区内住宅物业消防安全管理和居、村民委员会履行消防安全责任的情况以及上级公安机关确定的单位实施日常消防监督检查；（二）依职责对监督检查发现或者群众举报、投诉的火灾隐患进行核查，并监督整改；（三）开展消防宣传教育培训；（四）保护火灾现场，协助调查火灾事故原因，依法控制火灾肇事嫌疑人。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_7fa2c991aff9_15 : Rule :=
  ⟨"公安派出所应当履行下列消防工作职责：", .role, ["对辖区内住宅物业消防安全管理和居、村民委员会履行消防安全责任的情况以及上级公安机关确定的单位实施日常消防监督检查", "依职责对监督检查发现或者群众举报、投诉的火灾隐患进行核查，并监督整改", "开展消防宣传教育培训", "保护火灾现场，协助调查火灾事故原因，依法控制火灾肇事嫌疑人"]⟩
theorem rule_7fa2c991aff9_15 (e : Evidence) :
    confirmed check_7fa2c991aff9_15 e = true ↔ e.sameCase = true ∧ e.common check_7fa2c991aff9_15.head = .yes ∧
      (∃ s ∈ check_7fa2c991aff9_15.items, matched check_7fa2c991aff9_15 e s = true) ∧
      (requiresAll check_7fa2c991aff9_15.mode = true → ∀ s ∈ check_7fa2c991aff9_15.items, accounted check_7fa2c991aff9_15 e s = true) :=
  confirmed_iff check_7fa2c991aff9_15 e
set_option maxRecDepth 4096 in
example : tests check_7fa2c991aff9_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第四条（节选）　本条例所称的新兴技术及其产品的范围包括：（一）微电子与信息技术及其产品；（二）光纤与现代电子通讯技术及其产品；（三）激光技术及其产品；（四）光、机、电一体化技术及其产品；（五）生物工程技术及其产品；（六）新材料技术及其产品；（七）新能源技术、节能新技术及其产品；（八）航天技术及其产品；（九）其他新兴技术及其产品。
连续编号分项核对·列举事项的分项归属
-/
def check_572b20767c6d_4 : Rule :=
  ⟨"本条例所称的新兴技术及其产品的范围包括：", .candidate, ["微电子与信息技术及其产品", "光纤与现代电子通讯技术及其产品", "激光技术及其产品", "光、机、电一体化技术及其产品", "生物工程技术及其产品", "新材料技术及其产品", "新能源技术、节能新技术及其产品", "航天技术及其产品", "其他新兴技术及其产品"]⟩
theorem rule_572b20767c6d_4 (e : Evidence) :
    confirmed check_572b20767c6d_4 e = true ↔ e.sameCase = true ∧ e.common check_572b20767c6d_4.head = .yes ∧
      (∃ s ∈ check_572b20767c6d_4.items, matched check_572b20767c6d_4 e s = true) ∧
      (requiresAll check_572b20767c6d_4.mode = true → ∀ s ∈ check_572b20767c6d_4.items, accounted check_572b20767c6d_4 e s = true) :=
  confirmed_iff check_572b20767c6d_4 e
set_option maxRecDepth 4096 in
example : tests check_572b20767c6d_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第四十六条（节选）　有以下情形之一的，市或者区生态环境部门和其他负有环境保护监督管理职责的行政管理部门，可以对有关设施、设备、物品采取查封、扣押等行政强制措施：（一）违法转移、处置放射源、危险废物的；（二）有关证据可能灭失或者被隐匿的；（三）其他违反法律、法规规定排放污染物造成或者可能造成严重污染的。
连续编号分项核对·择一事由的触发
-/
def check_5065a928fc91_46 : Rule :=
  ⟨"有以下情形之一的，市或者区生态环境部门和其他负有环境保护监督管理职责的行政管理部门，可以对有关设施、设备、物品采取查封、扣押等行政强制措施：", .reason, ["违法转移、处置放射源、危险废物的", "有关证据可能灭失或者被隐匿的", "其他违反法律、法规规定排放污染物造成或者可能造成严重污染的"]⟩
theorem rule_5065a928fc91_46 (e : Evidence) :
    confirmed check_5065a928fc91_46 e = true ↔ e.sameCase = true ∧ e.common check_5065a928fc91_46.head = .yes ∧
      (∃ s ∈ check_5065a928fc91_46.items, matched check_5065a928fc91_46 e s = true) ∧
      (requiresAll check_5065a928fc91_46.mode = true → ∀ s ∈ check_5065a928fc91_46.items, accounted check_5065a928fc91_46 e s = true) :=
  confirmed_iff check_5065a928fc91_46 e
set_option maxRecDepth 4096 in
example : tests check_5065a928fc91_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十九条（节选）　行政机关、市公共信用信息服务中心和其他企业事业单位等应当履行以下信息安全管理职责：（一）建立信息安全管理机制，确定责任人员；（二）建立信息查询制度规范,明确本单位工作人员的查询权限和查询程序；（三）建立信息管理保密审查制度；（四）遵守国家和本市有关信息安全的其他规定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a75a1106ebe2_19 : Rule :=
  ⟨"行政机关、市公共信用信息服务中心和其他企业事业单位等应当履行以下信息安全管理职责：", .role, ["建立信息安全管理机制，确定责任人员", "建立信息查询制度规范,明确本单位工作人员的查询权限和查询程序", "建立信息管理保密审查制度", "遵守国家和本市有关信息安全的其他规定"]⟩
theorem rule_a75a1106ebe2_19 (e : Evidence) :
    confirmed check_a75a1106ebe2_19 e = true ↔ e.sameCase = true ∧ e.common check_a75a1106ebe2_19.head = .yes ∧
      (∃ s ∈ check_a75a1106ebe2_19.items, matched check_a75a1106ebe2_19 e s = true) ∧
      (requiresAll check_a75a1106ebe2_19.mode = true → ∀ s ∈ check_a75a1106ebe2_19.items, accounted check_a75a1106ebe2_19 e s = true) :=
  confirmed_iff check_a75a1106ebe2_19 e
set_option maxRecDepth 4096 in
example : tests check_a75a1106ebe2_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第二十八条（节选）　各级行政机关根据履行职责的需要，在以下工作中查询信用信息和购买信用服务：（一）实施行政许可、行政检查、监督抽验和大额行政处罚裁量；（二）政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理等；（三）居住证管理、落户管理和居民身份证异地受理；（四）国家工作人员招录、职务任用、职务晋升；（五）表彰奖励；（六）其他日常管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_a75a1106ebe2_28 : Rule :=
  ⟨"各级行政机关根据履行职责的需要，在以下工作中查询信用信息和购买信用服务：", .candidate, ["实施行政许可、行政检查、监督抽验和大额行政处罚裁量", "政府采购、招标投标、资金和项目支持、国有土地使用权出让、科研管理等", "居住证管理、落户管理和居民身份证异地受理", "国家工作人员招录、职务任用、职务晋升", "表彰奖励", "其他日常管理工作"]⟩
theorem rule_a75a1106ebe2_28 (e : Evidence) :
    confirmed check_a75a1106ebe2_28 e = true ↔ e.sameCase = true ∧ e.common check_a75a1106ebe2_28.head = .yes ∧
      (∃ s ∈ check_a75a1106ebe2_28.items, matched check_a75a1106ebe2_28 e s = true) ∧
      (requiresAll check_a75a1106ebe2_28.mode = true → ∀ s ∈ check_a75a1106ebe2_28.items, accounted check_a75a1106ebe2_28 e s = true) :=
  confirmed_iff check_a75a1106ebe2_28 e
set_option maxRecDepth 4096 in
example : tests check_a75a1106ebe2_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十一条（节选）　救助对象在本市医疗保险定点医疗机构发生的基本医疗保险目录范围内并经基本医疗保险、城乡居民大病保险及补充医疗保障计划、商业保险支付后的基本医疗自负费用，按照下列规定，给予医疗救助：（一）对最低生活保障家庭成员和最低生活保障边缘家庭成员，按照规定比例给予相应的门（急）诊和住院医疗费用救助；（二）对刚性支出困难家庭成员，按照规定比例给予相应的住院医疗费用救助。
连续编号分项核对·列举事项的分项归属
-/
def check_f63336d1b683_21 : Rule :=
  ⟨"救助对象在本市医疗保险定点医疗机构发生的基本医疗保险目录范围内并经基本医疗保险、城乡居民大病保险及补充医疗保障计划、商业保险支付后的基本医疗自负费用，按照下列规定，给予医疗救助：", .candidate, ["对最低生活保障家庭成员和最低生活保障边缘家庭成员，按照规定比例给予相应的门（急）诊和住院医疗费用救助", "对刚性支出困难家庭成员，按照规定比例给予相应的住院医疗费用救助"]⟩
theorem rule_f63336d1b683_21 (e : Evidence) :
    confirmed check_f63336d1b683_21 e = true ↔ e.sameCase = true ∧ e.common check_f63336d1b683_21.head = .yes ∧
      (∃ s ∈ check_f63336d1b683_21.items, matched check_f63336d1b683_21 e s = true) ∧
      (requiresAll check_f63336d1b683_21.mode = true → ∀ s ∈ check_f63336d1b683_21.items, accounted check_f63336d1b683_21 e s = true) :=
  confirmed_iff check_f63336d1b683_21 e
set_option maxRecDepth 4096 in
example : tests check_f63336d1b683_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第十二条（节选）　心理咨询机构为社会公众提供下列心理咨询服务：（一）一般心理状态与功能的评估；（二）心理发展异常的咨询与干预；（三）认知、情绪或者行为问题的咨询与干预；（四）社会适应不良的咨询与干预；（五）国家有关部门规定的其他心理咨询服务。
连续编号分项核对·列举事项的分项归属
-/
def check_fa1fa3a5574d_12 : Rule :=
  ⟨"心理咨询机构为社会公众提供下列心理咨询服务：", .candidate, ["一般心理状态与功能的评估", "心理发展异常的咨询与干预", "认知、情绪或者行为问题的咨询与干预", "社会适应不良的咨询与干预", "国家有关部门规定的其他心理咨询服务"]⟩
theorem rule_fa1fa3a5574d_12 (e : Evidence) :
    confirmed check_fa1fa3a5574d_12 e = true ↔ e.sameCase = true ∧ e.common check_fa1fa3a5574d_12.head = .yes ∧
      (∃ s ∈ check_fa1fa3a5574d_12.items, matched check_fa1fa3a5574d_12 e s = true) ∧
      (requiresAll check_fa1fa3a5574d_12.mode = true → ∀ s ∈ check_fa1fa3a5574d_12.items, accounted check_fa1fa3a5574d_12 e s = true) :=
  confirmed_iff check_fa1fa3a5574d_12 e
set_option maxRecDepth 4096 in
example : tests check_fa1fa3a5574d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第二十六条（节选）　心理咨询机构及其从业人员应当按照法律、法规、规章和执业规范提供心理咨询服务，并遵守下列规定：（一）向接受咨询者告知心理咨询服务的性质以及相关的权利和义务；（二）未经接受咨询者同意，不得对咨询过程进行录音、录像，确实需要进行案例讨论或者采用案例进行教学、科研的，应当隐去可能据以辨认接受咨询者身份的有关信息；（三）发现接受咨询者有伤害自身或者危害他人安全倾向的，应当采取必要的安全措施，防止意外事件发生，并及时通知其近亲属；（四）发现接受咨询者可能患有精神障碍的，应当建议其到精神卫生医疗机构就诊。
连续编号分项核对·列举事项的分项归属
-/
def check_fa1fa3a5574d_26 : Rule :=
  ⟨"心理咨询机构及其从业人员应当按照法律、法规、规章和执业规范提供心理咨询服务，并遵守下列规定：", .candidate, ["向接受咨询者告知心理咨询服务的性质以及相关的权利和义务", "未经接受咨询者同意，不得对咨询过程进行录音、录像，确实需要进行案例讨论或者采用案例进行教学、科研的，应当隐去可能据以辨认接受咨询者身份的有关信息", "发现接受咨询者有伤害自身或者危害他人安全倾向的，应当采取必要的安全措施，防止意外事件发生，并及时通知其近亲属", "发现接受咨询者可能患有精神障碍的，应当建议其到精神卫生医疗机构就诊"]⟩
theorem rule_fa1fa3a5574d_26 (e : Evidence) :
    confirmed check_fa1fa3a5574d_26 e = true ↔ e.sameCase = true ∧ e.common check_fa1fa3a5574d_26.head = .yes ∧
      (∃ s ∈ check_fa1fa3a5574d_26.items, matched check_fa1fa3a5574d_26 e s = true) ∧
      (requiresAll check_fa1fa3a5574d_26.mode = true → ∀ s ∈ check_fa1fa3a5574d_26.items, accounted check_fa1fa3a5574d_26 e s = true) :=
  confirmed_iff check_fa1fa3a5574d_26 e
set_option maxRecDepth 4096 in
example : tests check_fa1fa3a5574d_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十三条（节选）　对在统计工作中获得的下列资料，应当予以保密，不得对外提供、泄露，不得用于统计以外的目的：（一）涉及国家秘密的资料；（二）涉及商业秘密的资料；（三）涉及个人信息的资料；（四）能够识别或者推断单个统计调查对象身份的资料；（五）通过统计调查收集的有关统计调查表。
连续编号分项核对·列举事项的分项归属
-/
def check_09241ef1afe9_33 : Rule :=
  ⟨"对在统计工作中获得的下列资料，应当予以保密，不得对外提供、泄露，不得用于统计以外的目的：", .candidate, ["涉及国家秘密的资料", "涉及商业秘密的资料", "涉及个人信息的资料", "能够识别或者推断单个统计调查对象身份的资料", "通过统计调查收集的有关统计调查表"]⟩
theorem rule_09241ef1afe9_33 (e : Evidence) :
    confirmed check_09241ef1afe9_33 e = true ↔ e.sameCase = true ∧ e.common check_09241ef1afe9_33.head = .yes ∧
      (∃ s ∈ check_09241ef1afe9_33.items, matched check_09241ef1afe9_33 e s = true) ∧
      (requiresAll check_09241ef1afe9_33.mode = true → ∀ s ∈ check_09241ef1afe9_33.items, accounted check_09241ef1afe9_33 e s = true) :=
  confirmed_iff check_09241ef1afe9_33 e
set_option maxRecDepth 4096 in
example : tests check_09241ef1afe9_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十四条（节选）　本市绿地建设按照下列规定分工负责：（一）公共绿地，由市或者区绿化管理部门负责建设或者组织建设，其中，道路绿地由市政管理部门负责建设；（二）新建居住区绿地，由建设单位负责建设；（三）单位附属绿地，由所在单位负责建设；（四）铁路、河道管理范围内的防护绿地，分别由铁路、水务管理部门负责建设。
连续编号分项核对·列举事项的分项归属
-/
def check_56ed3d6c96c9_14 : Rule :=
  ⟨"本市绿地建设按照下列规定分工负责：", .candidate, ["公共绿地，由市或者区绿化管理部门负责建设或者组织建设，其中，道路绿地由市政管理部门负责建设", "新建居住区绿地，由建设单位负责建设", "单位附属绿地，由所在单位负责建设", "铁路、河道管理范围内的防护绿地，分别由铁路、水务管理部门负责建设"]⟩
theorem rule_56ed3d6c96c9_14 (e : Evidence) :
    confirmed check_56ed3d6c96c9_14 e = true ↔ e.sameCase = true ∧ e.common check_56ed3d6c96c9_14.head = .yes ∧
      (∃ s ∈ check_56ed3d6c96c9_14.items, matched check_56ed3d6c96c9_14 e s = true) ∧
      (requiresAll check_56ed3d6c96c9_14.mode = true → ∀ s ∈ check_56ed3d6c96c9_14.items, accounted check_56ed3d6c96c9_14 e s = true) :=
  confirmed_iff check_56ed3d6c96c9_14 e
set_option maxRecDepth 4096 in
example : tests check_56ed3d6c96c9_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十三条（节选）　对建设、改造、购买、运行绿色建筑的单位和个人，可以按照本市有关规定，采取下列措施予以激励：（一）对纳入城市更新项目，且高于现行标准并达到相应技术要求的绿色建筑，因采用绿色建筑技术而增加建筑面积的，经相关部门按照规定程序认定后，可以给予容积率奖励；（二）个人使用住房公积金贷款购买二星级以上绿色建筑住房的，公积金贷款额度可以在规定的比例范围内上浮；（三）对绿色建筑示范项目给予资金支持；（四）在各类建筑工程奖项评审中，对二星级以上绿色建筑项目在同等条件下优先推荐。
连续编号分项核对·列举事项的分项归属
-/
def check_83b95ecc25f1_33 : Rule :=
  ⟨"对建设、改造、购买、运行绿色建筑的单位和个人，可以按照本市有关规定，采取下列措施予以激励：", .candidate, ["对纳入城市更新项目，且高于现行标准并达到相应技术要求的绿色建筑，因采用绿色建筑技术而增加建筑面积的，经相关部门按照规定程序认定后，可以给予容积率奖励", "个人使用住房公积金贷款购买二星级以上绿色建筑住房的，公积金贷款额度可以在规定的比例范围内上浮", "对绿色建筑示范项目给予资金支持", "在各类建筑工程奖项评审中，对二星级以上绿色建筑项目在同等条件下优先推荐"]⟩
theorem rule_83b95ecc25f1_33 (e : Evidence) :
    confirmed check_83b95ecc25f1_33 e = true ↔ e.sameCase = true ∧ e.common check_83b95ecc25f1_33.head = .yes ∧
      (∃ s ∈ check_83b95ecc25f1_33.items, matched check_83b95ecc25f1_33 e s = true) ∧
      (requiresAll check_83b95ecc25f1_33.mode = true → ∀ s ∈ check_83b95ecc25f1_33.items, accounted check_83b95ecc25f1_33 e s = true) :=
  confirmed_iff check_83b95ecc25f1_33 e
set_option maxRecDepth 4096 in
example : tests check_83b95ecc25f1_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十三条（节选）　下列人员应当由职工代表大会民主选举产生：（一）民主管理专门小组（委员会）成员；（二）董事会和监事会中的职工代表；（三）法律法规规定或者企事业单位与工会协商确定应当由职工代表大会民主选举产生的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_2e3e8cbd58a1_13 : Rule :=
  ⟨"下列人员应当由职工代表大会民主选举产生：", .candidate, ["民主管理专门小组（委员会）成员", "董事会和监事会中的职工代表", "法律法规规定或者企事业单位与工会协商确定应当由职工代表大会民主选举产生的其他人员"]⟩
theorem rule_2e3e8cbd58a1_13 (e : Evidence) :
    confirmed check_2e3e8cbd58a1_13 e = true ↔ e.sameCase = true ∧ e.common check_2e3e8cbd58a1_13.head = .yes ∧
      (∃ s ∈ check_2e3e8cbd58a1_13.items, matched check_2e3e8cbd58a1_13 e s = true) ∧
      (requiresAll check_2e3e8cbd58a1_13.mode = true → ∀ s ∈ check_2e3e8cbd58a1_13.items, accounted check_2e3e8cbd58a1_13 e s = true) :=
  confirmed_iff check_2e3e8cbd58a1_13 e
set_option maxRecDepth 4096 in
example : tests check_2e3e8cbd58a1_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第十四条（节选）　下列人员应当接受职工代表大会的民主评议：（一）董事会和监事会中的职工代表；（二）国有、集体及其控股企业的高级管理人员，事业单位负责人，以及按照本市有关规定应当接受职工代表大会民主评议的其他人员；（三）法律法规规定或者企事业单位与工会协商确定应当接受职工代表大会民主评议的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_2e3e8cbd58a1_14 : Rule :=
  ⟨"下列人员应当接受职工代表大会的民主评议：", .candidate, ["董事会和监事会中的职工代表", "国有、集体及其控股企业的高级管理人员，事业单位负责人，以及按照本市有关规定应当接受职工代表大会民主评议的其他人员", "法律法规规定或者企事业单位与工会协商确定应当接受职工代表大会民主评议的其他人员"]⟩
theorem rule_2e3e8cbd58a1_14 (e : Evidence) :
    confirmed check_2e3e8cbd58a1_14 e = true ↔ e.sameCase = true ∧ e.common check_2e3e8cbd58a1_14.head = .yes ∧
      (∃ s ∈ check_2e3e8cbd58a1_14.items, matched check_2e3e8cbd58a1_14 e s = true) ∧
      (requiresAll check_2e3e8cbd58a1_14.mode = true → ∀ s ∈ check_2e3e8cbd58a1_14.items, accounted check_2e3e8cbd58a1_14 e s = true) :=
  confirmed_iff check_2e3e8cbd58a1_14 e
set_option maxRecDepth 4096 in
example : tests check_2e3e8cbd58a1_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第八十条（节选）　机动车一年内在本市有下列道路交通违法行为记录累积达到十起后再发生交通违法行为的，公安机关依据法律规定给予有关证照的处罚：（一）在未设置禁止停车或者禁止长时停车标志、标线的路段违反停放、临时停车规定；（二）违反规定驶入公交专用道；（三）在高速公路路肩上行驶；（四）在本市外环线以内以及公安机关规定的其他区域和路段鸣喇叭。
连续编号分项核对·列举事项的分项归属
-/
def check_6554fedcb342_80 : Rule :=
  ⟨"机动车一年内在本市有下列道路交通违法行为记录累积达到十起后再发生交通违法行为的，公安机关依据法律规定给予有关证照的处罚：", .candidate, ["在未设置禁止停车或者禁止长时停车标志、标线的路段违反停放、临时停车规定", "违反规定驶入公交专用道", "在高速公路路肩上行驶", "在本市外环线以内以及公安机关规定的其他区域和路段鸣喇叭"]⟩
theorem rule_6554fedcb342_80 (e : Evidence) :
    confirmed check_6554fedcb342_80 e = true ↔ e.sameCase = true ∧ e.common check_6554fedcb342_80.head = .yes ∧
      (∃ s ∈ check_6554fedcb342_80.items, matched check_6554fedcb342_80 e s = true) ∧
      (requiresAll check_6554fedcb342_80.mode = true → ∀ s ∈ check_6554fedcb342_80.items, accounted check_6554fedcb342_80 e s = true) :=
  confirmed_iff check_6554fedcb342_80 e
set_option maxRecDepth 4096 in
example : tests check_6554fedcb342_80 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十二条（节选）　使用电动自行车从事快递、外卖等网约配送活动的快递企业、电子商务平台企业和其他相关企业（以下统称“企业”），应当履行下列交通安全管理义务：（一）建立健全内部交通安全管理制度，明确安全责任人；（二）做好驾驶人、专用号牌电动自行车的信息核查，并在与驾驶人签订的网约配送协议中明示驾驶人的交通安全义务及违约责任，定期对驾驶人开展道路交通安全法律、法规培训和考核；（三）监督驾驶人使用悬挂专用号牌的车辆，做好车辆管理、维护等工作，确保车辆安全性能良好；（四）督促驾驶人上道路行驶时佩戴安全头盔，遵守道路交通安全法律、法规；（五）根据交通状况等因素，合理确定配送时间、路线等标准和要求，避免引发道路交通违法行为或者交通事故；（六）将车辆、驾驶人信息和违法车辆配送时间、路线等与交通安全管理相关的信息接入公安机关非机动车道路交通管理信息系统；（七）实施驾驶人惩戒机制，引导驾驶人依法、安全、文明驾驶，督促驾驶人及时处理道路交通违法行为；（八）法律、法规规定的其他交通安全管理义务。
连续编号分项核对·列举事项的分项归属
-/
def check_6ce655c35f24_32 : Rule :=
  ⟨"使用电动自行车从事快递、外卖等网约配送活动的快递企业、电子商务平台企业和其他相关企业（以下统称“企业”），应当履行下列交通安全管理义务：", .candidate, ["建立健全内部交通安全管理制度，明确安全责任人", "做好驾驶人、专用号牌电动自行车的信息核查，并在与驾驶人签订的网约配送协议中明示驾驶人的交通安全义务及违约责任，定期对驾驶人开展道路交通安全法律、法规培训和考核", "监督驾驶人使用悬挂专用号牌的车辆，做好车辆管理、维护等工作，确保车辆安全性能良好", "督促驾驶人上道路行驶时佩戴安全头盔，遵守道路交通安全法律、法规", "根据交通状况等因素，合理确定配送时间、路线等标准和要求，避免引发道路交通违法行为或者交通事故", "将车辆、驾驶人信息和违法车辆配送时间、路线等与交通安全管理相关的信息接入公安机关非机动车道路交通管理信息系统", "实施驾驶人惩戒机制，引导驾驶人依法、安全、文明驾驶，督促驾驶人及时处理道路交通违法行为", "法律、法规规定的其他交通安全管理义务"]⟩
theorem rule_6ce655c35f24_32 (e : Evidence) :
    confirmed check_6ce655c35f24_32 e = true ↔ e.sameCase = true ∧ e.common check_6ce655c35f24_32.head = .yes ∧
      (∃ s ∈ check_6ce655c35f24_32.items, matched check_6ce655c35f24_32 e s = true) ∧
      (requiresAll check_6ce655c35f24_32.mode = true → ∀ s ∈ check_6ce655c35f24_32.items, accounted check_6ce655c35f24_32 e s = true) :=
  confirmed_iff check_6ce655c35f24_32 e
set_option maxRecDepth 4096 in
example : tests check_6ce655c35f24_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十三条（节选）　使用电动自行车从事快递、外卖等网约配送活动的企业，应当履行消防法律、法规关于企业消防安全责任的规定和下列规定：（一）对驾驶人进行消防安全教育和培训；（二）督促驾驶人使用符合国家标准的电动自行车以及蓄电池、充电器等产品；（三）督促驾驶人规范停放电动自行车和进行安全充电。
连续编号分项核对·列举事项的分项归属
-/
def check_6ce655c35f24_33 : Rule :=
  ⟨"使用电动自行车从事快递、外卖等网约配送活动的企业，应当履行消防法律、法规关于企业消防安全责任的规定和下列规定：", .candidate, ["对驾驶人进行消防安全教育和培训", "督促驾驶人使用符合国家标准的电动自行车以及蓄电池、充电器等产品", "督促驾驶人规范停放电动自行车和进行安全充电"]⟩
theorem rule_6ce655c35f24_33 (e : Evidence) :
    confirmed check_6ce655c35f24_33 e = true ↔ e.sameCase = true ∧ e.common check_6ce655c35f24_33.head = .yes ∧
      (∃ s ∈ check_6ce655c35f24_33.items, matched check_6ce655c35f24_33 e s = true) ∧
      (requiresAll check_6ce655c35f24_33.mode = true → ∀ s ∈ check_6ce655c35f24_33.items, accounted check_6ce655c35f24_33 e s = true) :=
  confirmed_iff check_6ce655c35f24_33 e
set_option maxRecDepth 4096 in
example : tests check_6ce655c35f24_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十六条（节选）　提交预算草案的初步方案，同时依法提交下列相关材料及有关说明：（一）一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支表；（二）部门预算表；（三）对下级转移支付明细表；（四）预算草案中政府确定的重点支出的类别表和重大投资项目的项目表；（五）政府债务余额和限额情况表、政府债券发行及还本付息情况表；（六）一般公共预算的专项资金支出表；（七）政府采购预算情况；（八）国有资产管理情况；（九）预算编制的有关说明；（十）其他材料及有关说明。
连续编号分项核对·列举事项的分项归属
-/
def check_9b22b1f1488f_26 : Rule :=
  ⟨"提交预算草案的初步方案，同时依法提交下列相关材料及有关说明：", .candidate, ["一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支表", "部门预算表", "对下级转移支付明细表", "预算草案中政府确定的重点支出的类别表和重大投资项目的项目表", "政府债务余额和限额情况表、政府债券发行及还本付息情况表", "一般公共预算的专项资金支出表", "政府采购预算情况", "国有资产管理情况", "预算编制的有关说明", "其他材料及有关说明"]⟩
theorem rule_9b22b1f1488f_26 (e : Evidence) :
    confirmed check_9b22b1f1488f_26 e = true ↔ e.sameCase = true ∧ e.common check_9b22b1f1488f_26.head = .yes ∧
      (∃ s ∈ check_9b22b1f1488f_26.items, matched check_9b22b1f1488f_26 e s = true) ∧
      (requiresAll check_9b22b1f1488f_26.mode = true → ∀ s ∈ check_9b22b1f1488f_26.items, accounted check_9b22b1f1488f_26 e s = true) :=
  confirmed_iff check_9b22b1f1488f_26 e
set_option maxRecDepth 4096 in
example : tests check_9b22b1f1488f_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十二条（节选）　公安机关发现未成年人实施严重不良行为的，应当及时制止，依法调查处理，并根据具体情况采取以下矫治教育措施：（一）予以训诫；（二）责令赔礼道歉、赔偿损失；（三）责令具结悔过；（四）责令定期报告活动情况；（五）责令遵守特定的行为规范，不得实施特定行为、接触特定人员或者进入特定场所；（六）责令接受心理辅导、行为矫治；（七）责令参加社会服务活动；（八）责令接受社会观护，由社会组织、有关机构在适当场所对未成年人进行教育、监督和管束；（九）其他适当的矫治教育措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_861079669184_42 : Rule :=
  ⟨"公安机关发现未成年人实施严重不良行为的，应当及时制止，依法调查处理，并根据具体情况采取以下矫治教育措施：", .duty, ["予以训诫", "责令赔礼道歉、赔偿损失", "责令具结悔过", "责令定期报告活动情况", "责令遵守特定的行为规范，不得实施特定行为、接触特定人员或者进入特定场所", "责令接受心理辅导、行为矫治", "责令参加社会服务活动", "责令接受社会观护，由社会组织、有关机构在适当场所对未成年人进行教育、监督和管束", "其他适当的矫治教育措施"]⟩
theorem rule_861079669184_42 (e : Evidence) :
    confirmed check_861079669184_42 e = true ↔ e.sameCase = true ∧ e.common check_861079669184_42.head = .yes ∧
      (∃ s ∈ check_861079669184_42.items, matched check_861079669184_42 e s = true) ∧
      (requiresAll check_861079669184_42.mode = true → ∀ s ∈ check_861079669184_42.items, accounted check_861079669184_42 e s = true) :=
  confirmed_iff check_861079669184_42 e
set_option maxRecDepth 4096 in
example : tests check_861079669184_42 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第六条（节选）　市、区人民政府设立食品药品安全委员会，在食品安全方面承担下列职责：（一）研究部署、统筹指导食品安全工作；（二）制定食品安全中长期规划和年度工作计划；（三）组织开展食品安全重大问题的调查研究，制定食品安全监督管理的政策措施；（四）督促落实食品安全监督管理责任，组织开展食品安全监督管理工作的督查考评；（五）组织开展重大食品安全事故的责任调查处理工作；（六）研究、协调、决定有关部门监督管理职责问题；（七）市、区人民政府授予的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_aabc3adf7d85_6 : Rule :=
  ⟨"市、区人民政府设立食品药品安全委员会，在食品安全方面承担下列职责：", .role, ["研究部署、统筹指导食品安全工作", "制定食品安全中长期规划和年度工作计划", "组织开展食品安全重大问题的调查研究，制定食品安全监督管理的政策措施", "督促落实食品安全监督管理责任，组织开展食品安全监督管理工作的督查考评", "组织开展重大食品安全事故的责任调查处理工作", "研究、协调、决定有关部门监督管理职责问题", "市、区人民政府授予的其他职责"]⟩
theorem rule_aabc3adf7d85_6 (e : Evidence) :
    confirmed check_aabc3adf7d85_6 e = true ↔ e.sameCase = true ∧ e.common check_aabc3adf7d85_6.head = .yes ∧
      (∃ s ∈ check_aabc3adf7d85_6.items, matched check_aabc3adf7d85_6 e s = true) ∧
      (requiresAll check_aabc3adf7d85_6.mode = true → ∀ s ∈ check_aabc3adf7d85_6.items, accounted check_aabc3adf7d85_6 e s = true) :=
  confirmed_iff check_aabc3adf7d85_6 e
set_option maxRecDepth 4096 in
example : tests check_aabc3adf7d85_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第六条（节选）　市住房城乡建设管理部门负责滨水公共空间的综合管理工作，主要履行以下职责：（一）编制滨水公共空间专项规划；（二）组织编制滨水公共空间建设标准；（三）组织制定滨水公共空间管理规范和政策；（四）统筹推进和督促落实滨水公共空间相关建设、管理活动；（五）市人民政府确定的一江一河沿岸地区其他综合管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_4eb9d9312d05_6 : Rule :=
  ⟨"市住房城乡建设管理部门负责滨水公共空间的综合管理工作，主要履行以下职责：", .role, ["编制滨水公共空间专项规划", "组织编制滨水公共空间建设标准", "组织制定滨水公共空间管理规范和政策", "统筹推进和督促落实滨水公共空间相关建设、管理活动", "市人民政府确定的一江一河沿岸地区其他综合管理职责"]⟩
theorem rule_4eb9d9312d05_6 (e : Evidence) :
    confirmed check_4eb9d9312d05_6 e = true ↔ e.sameCase = true ∧ e.common check_4eb9d9312d05_6.head = .yes ∧
      (∃ s ∈ check_4eb9d9312d05_6.items, matched check_4eb9d9312d05_6 e s = true) ∧
      (requiresAll check_4eb9d9312d05_6.mode = true → ∀ s ∈ check_4eb9d9312d05_6.items, accounted check_4eb9d9312d05_6 e s = true) :=
  confirmed_iff check_4eb9d9312d05_6 e
set_option maxRecDepth 4096 in
example : tests check_4eb9d9312d05_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第八条（节选）　根据国家规定，在临港新片区建设以下金融要素平台：（一）国际金融资产交易平台，便利境内外投资者参与配置全球资源；（二）场内全国性大宗商品仓单注册登记中心，为企业进行仓单交易和仓单质押融资等提供便利；（三）国际油气交易中心，支持推出更多交易品种。
连续编号分项核对·列举事项的分项归属
-/
def check_cfdad18b2283_8 : Rule :=
  ⟨"根据国家规定，在临港新片区建设以下金融要素平台：", .candidate, ["国际金融资产交易平台，便利境内外投资者参与配置全球资源", "场内全国性大宗商品仓单注册登记中心，为企业进行仓单交易和仓单质押融资等提供便利", "国际油气交易中心，支持推出更多交易品种"]⟩
theorem rule_cfdad18b2283_8 (e : Evidence) :
    confirmed check_cfdad18b2283_8 e = true ↔ e.sameCase = true ∧ e.common check_cfdad18b2283_8.head = .yes ∧
      (∃ s ∈ check_cfdad18b2283_8.items, matched check_cfdad18b2283_8 e s = true) ∧
      (requiresAll check_cfdad18b2283_8.mode = true → ∀ s ∈ check_cfdad18b2283_8.items, accounted check_cfdad18b2283_8 e s = true) :=
  confirmed_iff check_cfdad18b2283_8 e
set_option maxRecDepth 4096 in
example : tests check_cfdad18b2283_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
