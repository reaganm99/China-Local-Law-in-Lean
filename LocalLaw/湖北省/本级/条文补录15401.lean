import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第二十四条（节选）　省人民政府应当组织中医药、市场监督管理、农业农村、自然资源、商务等主管部门制定包含下列内容的本省中药材质量标准、技术规范：（一）种子、种苗质量标准；（二）种植养殖田间管理、投入品使用等规范；（三）采收、产地加工规范；（四）炮制规范；（五）农药或者兽药残留、重金属污染等有害物质控制标准；（六）等级标准；（七）包装及仓储规范；（八）其他中药材质量标准或者技术规范。
连续编号分项核对·列举事项的分项归属
-/
def check_b4d0975baf0a_24 : Rule :=
  ⟨"省人民政府应当组织中医药、市场监督管理、农业农村、自然资源、商务等主管部门制定包含下列内容的本省中药材质量标准、技术规范：", .candidate, ["种子、种苗质量标准", "种植养殖田间管理、投入品使用等规范", "采收、产地加工规范", "炮制规范", "农药或者兽药残留、重金属污染等有害物质控制标准", "等级标准", "包装及仓储规范", "其他中药材质量标准或者技术规范"]⟩
theorem rule_b4d0975baf0a_24 (e : Evidence) :
    confirmed check_b4d0975baf0a_24 e = true ↔ e.sameCase = true ∧ e.common check_b4d0975baf0a_24.head = .yes ∧
      (∃ s ∈ check_b4d0975baf0a_24.items, matched check_b4d0975baf0a_24 e s = true) ∧
      (requiresAll check_b4d0975baf0a_24.mode = true → ∀ s ∈ check_b4d0975baf0a_24.items, accounted check_b4d0975baf0a_24 e s = true) :=
  confirmed_iff check_b4d0975baf0a_24 e
set_option maxRecDepth 4096 in
example : tests check_b4d0975baf0a_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十九条（节选）　教育督导机构对下列事项进行督导：（一）有关法律、法规、规章和教育方针政策的执行情况；（二）义务教育普及和巩固提高情况；（三）学校、区域、城乡义务教育质量及师资配备、基础设施等均衡发展情况；（四）义务教育经费保障和使用情况；（五）教师的师德、业务水平、基本待遇、招聘录用、培养培训、编制配备等情况；（六）推进素质教育的情况；（七）教育教学质量的情况；（八）学校安全、生活管理的情况；（九）治理择校乱收费的情况；（十）其他需要督导的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_ff0a24b463c4_59 : Rule :=
  ⟨"教育督导机构对下列事项进行督导：", .candidate, ["有关法律、法规、规章和教育方针政策的执行情况", "义务教育普及和巩固提高情况", "学校、区域、城乡义务教育质量及师资配备、基础设施等均衡发展情况", "义务教育经费保障和使用情况", "教师的师德、业务水平、基本待遇、招聘录用、培养培训、编制配备等情况", "推进素质教育的情况", "教育教学质量的情况", "学校安全、生活管理的情况", "治理择校乱收费的情况", "其他需要督导的内容"]⟩
theorem rule_ff0a24b463c4_59 (e : Evidence) :
    confirmed check_ff0a24b463c4_59 e = true ↔ e.sameCase = true ∧ e.common check_ff0a24b463c4_59.head = .yes ∧
      (∃ s ∈ check_ff0a24b463c4_59.items, matched check_ff0a24b463c4_59 e s = true) ∧
      (requiresAll check_ff0a24b463c4_59.mode = true → ∀ s ∈ check_ff0a24b463c4_59.items, accounted check_ff0a24b463c4_59 e s = true) :=
  confirmed_iff check_ff0a24b463c4_59 e
set_option maxRecDepth 4096 in
example : tests check_ff0a24b463c4_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第四条（节选）　代表不宜对下列事项提出约见：（一）仅涉及代表本人及其所在单位或者亲属个人利益的；（二）按照法律规定应当由司法机关处理，或者已经进入司法程序的；（三）其他不属于代表履职范围的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_72a3a43f4e28_4 : Rule :=
  ⟨"代表不宜对下列事项提出约见：", .candidate, ["仅涉及代表本人及其所在单位或者亲属个人利益的", "按照法律规定应当由司法机关处理，或者已经进入司法程序的", "其他不属于代表履职范围的事项"]⟩
theorem rule_72a3a43f4e28_4 (e : Evidence) :
    confirmed check_72a3a43f4e28_4 e = true ↔ e.sameCase = true ∧ e.common check_72a3a43f4e28_4.head = .yes ∧
      (∃ s ∈ check_72a3a43f4e28_4.items, matched check_72a3a43f4e28_4 e s = true) ∧
      (requiresAll check_72a3a43f4e28_4.mode = true → ∀ s ∈ check_72a3a43f4e28_4.items, accounted check_72a3a43f4e28_4 e s = true) :=
  confirmed_iff check_72a3a43f4e28_4 e
set_option maxRecDepth 4096 in
example : tests check_72a3a43f4e28_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十二条（节选）　常委会举行会议时，下列人员列席会议：（一）省人民政府、省监察委员会、省高级人民法院、省人民检察院的主要负责人；（二）不是常委会组成人员的专门（工作）委员会组成人员；（三）常委会副秘书长，常委会有关工作机构和办事机构以及省人民政府有关部门的负责人；（四）设区的市、自治州、直管市和神农架林区人大常委会主任或者副主任；（五）县（自治县、不设区的市、区）人大常委会主任；（六）全国人民代表大会代表和省人民代表大会代表；（七）主任会议决定的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_38997af1f283_12 : Rule :=
  ⟨"常委会举行会议时，下列人员列席会议：", .candidate, ["省人民政府、省监察委员会、省高级人民法院、省人民检察院的主要负责人", "不是常委会组成人员的专门（工作）委员会组成人员", "常委会副秘书长，常委会有关工作机构和办事机构以及省人民政府有关部门的负责人", "设区的市、自治州、直管市和神农架林区人大常委会主任或者副主任", "县（自治县、不设区的市、区）人大常委会主任", "全国人民代表大会代表和省人民代表大会代表", "主任会议决定的其他人员"]⟩
theorem rule_38997af1f283_12 (e : Evidence) :
    confirmed check_38997af1f283_12 e = true ↔ e.sameCase = true ∧ e.common check_38997af1f283_12.head = .yes ∧
      (∃ s ∈ check_38997af1f283_12.items, matched check_38997af1f283_12 e s = true) ∧
      (requiresAll check_38997af1f283_12.mode = true → ∀ s ∈ check_38997af1f283_12.items, accounted check_38997af1f283_12 e s = true) :=
  confirmed_iff check_38997af1f283_12 e
set_option maxRecDepth 4096 in
example : tests check_38997af1f283_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第十八条（节选）　本行政区域的下列事项应当依法提请常委会会议审议和决定或者审查和批准：（一）宪法、法律、行政法规、地方性法规的贯彻执行情况；（二）全国人大及其常委会、省人大及其常委会的决议、决定的贯彻执行情况；（三）制定地方性法规的议案；（四）国民经济和社会发展计划的执行、调整情况；（五）本级财政预算的执行、调整及决算情况；（六）政治、经济工作中的重大事项；（七）教育、科学、文化、卫生、体育事业及人口问题的重大事项；（八）民族、宗教、民政、侨务外事工作的重大事项；（九）生态环境与资源保护的重大事项；（十）人民群众普遍关心的重大事项；（十一）人事任免和依法决定撤销职务的事项；（十二）人民代表大会代表换届选举工作中的重大事项；（十三）补选全国人民代表大会出缺的代表和罢免个别代表；（十四）是否许可逮捕或者刑事审判涉嫌犯罪的省人大代表，是否许可对涉嫌犯罪的省人大代表采取法律规定的其他限制人身自由的措施；（十五）撤销省人民政府不适当的决定、命令和规章，撤销下一级人大及其常委会不适当的决议、决定；（十六）授予地方荣誉称号；（十七）省人民代表大会授权审议、决定的事项；（十八）常委会认为需要审议、决定的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_38997af1f283_18 : Rule :=
  ⟨"本行政区域的下列事项应当依法提请常委会会议审议和决定或者审查和批准：", .candidate, ["宪法、法律、行政法规、地方性法规的贯彻执行情况", "全国人大及其常委会、省人大及其常委会的决议、决定的贯彻执行情况", "制定地方性法规的议案", "国民经济和社会发展计划的执行、调整情况", "本级财政预算的执行、调整及决算情况", "政治、经济工作中的重大事项", "教育、科学、文化、卫生、体育事业及人口问题的重大事项", "民族、宗教、民政、侨务外事工作的重大事项", "生态环境与资源保护的重大事项", "人民群众普遍关心的重大事项", "人事任免和依法决定撤销职务的事项", "人民代表大会代表换届选举工作中的重大事项", "补选全国人民代表大会出缺的代表和罢免个别代表", "是否许可逮捕或者刑事审判涉嫌犯罪的省人大代表，是否许可对涉嫌犯罪的省人大代表采取法律规定的其他限制人身自由的措施", "撤销省人民政府不适当的决定、命令和规章，撤销下一级人大及其常委会不适当的决议、决定", "授予地方荣誉称号", "省人民代表大会授权审议、决定的事项", "常委会认为需要审议、决定的其他重大事项"]⟩
theorem rule_38997af1f283_18 (e : Evidence) :
    confirmed check_38997af1f283_18 e = true ↔ e.sameCase = true ∧ e.common check_38997af1f283_18.head = .yes ∧
      (∃ s ∈ check_38997af1f283_18.items, matched check_38997af1f283_18 e s = true) ∧
      (requiresAll check_38997af1f283_18.mode = true → ∀ s ∈ check_38997af1f283_18.items, accounted check_38997af1f283_18 e s = true) :=
  confirmed_iff check_38997af1f283_18 e
set_option maxRecDepth 4096 in
example : tests check_38997af1f283_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十七条（节选）　禁止国家机关、组织、事业单位及其工作人员违反法律、法规实施下列增加企业负担的行为：（一）无偿占有、使用或者低价购买企业的产品、房产、汽车等财物和劳务，拖欠企业款项；（二）向企业索要财物或者要求报销各种费用、提供办案经费；（三）强制或者变相强制企业提供赞助、资助或者捐献财物；（四）强制企业刊登广告和参与有偿宣传报道或者订购和参编报刊、图书、音像资料等；（五）强制企业购买指定商品或者接受指定的检测、咨询、信息、商业保险等服务；（六）强制企业参加学会、协会、研究会以及培训、展览、考核、评比、达标并支付费用等活动；（七）要求企业为其他单位或者个人的债务提供担保；（八）违法增加企业负担的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_26ab622a738a_17 : Rule :=
  ⟨"禁止国家机关、组织、事业单位及其工作人员违反法律、法规实施下列增加企业负担的行为：", .prohibited, ["无偿占有、使用或者低价购买企业的产品、房产、汽车等财物和劳务，拖欠企业款项", "向企业索要财物或者要求报销各种费用、提供办案经费", "强制或者变相强制企业提供赞助、资助或者捐献财物", "强制企业刊登广告和参与有偿宣传报道或者订购和参编报刊、图书、音像资料等", "强制企业购买指定商品或者接受指定的检测、咨询、信息、商业保险等服务", "强制企业参加学会、协会、研究会以及培训、展览、考核、评比、达标并支付费用等活动", "要求企业为其他单位或者个人的债务提供担保", "违法增加企业负担的其他行为"]⟩
theorem rule_26ab622a738a_17 (e : Evidence) :
    confirmed check_26ab622a738a_17 e = true ↔ e.sameCase = true ∧ e.common check_26ab622a738a_17.head = .yes ∧
      (∃ s ∈ check_26ab622a738a_17.items, matched check_26ab622a738a_17 e s = true) ∧
      (requiresAll check_26ab622a738a_17.mode = true → ∀ s ∈ check_26ab622a738a_17.items, accounted check_26ab622a738a_17 e s = true) :=
  confirmed_iff check_26ab622a738a_17 e
set_option maxRecDepth 4096 in
example : tests check_26ab622a738a_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十三条（节选）　公共法律服务中心主要提供以下法律服务：（一）法治宣传教育、法律咨询、法律援助、调解等服务；（二）公证、仲裁、司法鉴定、律师等法律服务指引；（三）接待、解答司法行政其他相关业务咨询，引导相关服务；（四）具备条件的，提供监所远程视频探视等服务；（五）其他法律服务。
连续编号分项核对·列举事项的分项归属
-/
def check_bd33d7233293_13 : Rule :=
  ⟨"公共法律服务中心主要提供以下法律服务：", .candidate, ["法治宣传教育、法律咨询、法律援助、调解等服务", "公证、仲裁、司法鉴定、律师等法律服务指引", "接待、解答司法行政其他相关业务咨询，引导相关服务", "具备条件的，提供监所远程视频探视等服务", "其他法律服务"]⟩
theorem rule_bd33d7233293_13 (e : Evidence) :
    confirmed check_bd33d7233293_13 e = true ↔ e.sameCase = true ∧ e.common check_bd33d7233293_13.head = .yes ∧
      (∃ s ∈ check_bd33d7233293_13.items, matched check_bd33d7233293_13 e s = true) ∧
      (requiresAll check_bd33d7233293_13.mode = true → ∀ s ∈ check_bd33d7233293_13.items, accounted check_bd33d7233293_13 e s = true) :=
  confirmed_iff check_bd33d7233293_13 e
set_option maxRecDepth 4096 in
example : tests check_bd33d7233293_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第十四条（节选）　公共法律服务工作站主要提供以下法律服务：（一）法律咨询服务；（二）引导法律援助、律师、公证、基层法律服务、司法鉴定等；（三）组织开展人民调解和法治宣传教育，引导告知社区矫正政策以及救助帮扶途径等；（四）组织协调村（居）公共法律服务工作室和村（居）法律顾问为村（居）民提供法律服务；（五）其他法律服务。
连续编号分项核对·列举事项的分项归属
-/
def check_bd33d7233293_14 : Rule :=
  ⟨"公共法律服务工作站主要提供以下法律服务：", .candidate, ["法律咨询服务", "引导法律援助、律师、公证、基层法律服务、司法鉴定等", "组织开展人民调解和法治宣传教育，引导告知社区矫正政策以及救助帮扶途径等", "组织协调村（居）公共法律服务工作室和村（居）法律顾问为村（居）民提供法律服务", "其他法律服务"]⟩
theorem rule_bd33d7233293_14 (e : Evidence) :
    confirmed check_bd33d7233293_14 e = true ↔ e.sameCase = true ∧ e.common check_bd33d7233293_14.head = .yes ∧
      (∃ s ∈ check_bd33d7233293_14.items, matched check_bd33d7233293_14 e s = true) ∧
      (requiresAll check_bd33d7233293_14.mode = true → ∀ s ∈ check_bd33d7233293_14.items, accounted check_bd33d7233293_14 e s = true) :=
  confirmed_iff check_bd33d7233293_14 e
set_option maxRecDepth 4096 in
example : tests check_bd33d7233293_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第五十四条（节选）　县级以上人民政府农业农村、林业、市场监督管理等部门应当按照法律法规规定和职责权限公布本行政区域的下列农产品质量安全信息，接受社会监督：（一）农产品质量安全风险监测信息；（二）农产品品质评价信息；（三）优质农产品名录；（四）农业投入品管理使用情况；（五）监督抽查情况和高风险生产经营者名单；（六）监督执法典型案例；（七）其他农产品质量安全监督管理信息。
连续编号分项核对·列举事项的分项归属
-/
def check_c543ab12af9d_54 : Rule :=
  ⟨"县级以上人民政府农业农村、林业、市场监督管理等部门应当按照法律法规规定和职责权限公布本行政区域的下列农产品质量安全信息，接受社会监督：", .candidate, ["农产品质量安全风险监测信息", "农产品品质评价信息", "优质农产品名录", "农业投入品管理使用情况", "监督抽查情况和高风险生产经营者名单", "监督执法典型案例", "其他农产品质量安全监督管理信息"]⟩
theorem rule_c543ab12af9d_54 (e : Evidence) :
    confirmed check_c543ab12af9d_54 e = true ↔ e.sameCase = true ∧ e.common check_c543ab12af9d_54.head = .yes ∧
      (∃ s ∈ check_c543ab12af9d_54.items, matched check_c543ab12af9d_54 e s = true) ∧
      (requiresAll check_c543ab12af9d_54.mode = true → ∀ s ∈ check_c543ab12af9d_54.items, accounted check_c543ab12af9d_54 e s = true) :=
  confirmed_iff check_c543ab12af9d_54 e
set_option maxRecDepth 4096 in
example : tests check_c543ab12af9d_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第二十六条（节选）　兴建下列农村可再生能源工程，应当由农业农村主管部门会同有关部门审核设计和施工方案：（一）单池容积100立方米以上的沼气工程和生活污水厌氧净化工程；（二）总装机容量在1千瓦以上50千瓦以下的风力或者太阳能发电工程；（三）日供气量300立方米以上的生物质气化工程（供气或者发电）；（四）集热面积100平方米以上5000平方米以下的太阳能集中供水供热工程。
连续编号分项核对·列举事项的分项归属
-/
def check_93db01053232_26 : Rule :=
  ⟨"兴建下列农村可再生能源工程，应当由农业农村主管部门会同有关部门审核设计和施工方案：", .candidate, ["单池容积100立方米以上的沼气工程和生活污水厌氧净化工程", "总装机容量在1千瓦以上50千瓦以下的风力或者太阳能发电工程", "日供气量300立方米以上的生物质气化工程（供气或者发电）", "集热面积100平方米以上5000平方米以下的太阳能集中供水供热工程"]⟩
theorem rule_93db01053232_26 (e : Evidence) :
    confirmed check_93db01053232_26 e = true ↔ e.sameCase = true ∧ e.common check_93db01053232_26.head = .yes ∧
      (∃ s ∈ check_93db01053232_26.items, matched check_93db01053232_26 e s = true) ∧
      (requiresAll check_93db01053232_26.mode = true → ∀ s ∈ check_93db01053232_26.items, accounted check_93db01053232_26 e s = true) :=
  confirmed_iff check_93db01053232_26 e
set_option maxRecDepth 4096 in
example : tests check_93db01053232_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二条（节选）　本条例对下列涉及农民负担事项实施监督管理：（一）村范围内集体公益事业筹资；（二）农民直接受益的小型基础设施建设投工投劳；（三）易涝地区规定范围内公益性排涝水费；（四）行政事业性和经营服务性收费；（五）对村级集体经济组织和农民专业合作经济组织的收费；（六）农民承担的其他费用和劳务。
连续编号分项核对·列举事项的分项归属
-/
def check_b9f8042eab38_2 : Rule :=
  ⟨"本条例对下列涉及农民负担事项实施监督管理：", .candidate, ["村范围内集体公益事业筹资", "农民直接受益的小型基础设施建设投工投劳", "易涝地区规定范围内公益性排涝水费", "行政事业性和经营服务性收费", "对村级集体经济组织和农民专业合作经济组织的收费", "农民承担的其他费用和劳务"]⟩
theorem rule_b9f8042eab38_2 (e : Evidence) :
    confirmed check_b9f8042eab38_2 e = true ↔ e.sameCase = true ∧ e.common check_b9f8042eab38_2.head = .yes ∧
      (∃ s ∈ check_b9f8042eab38_2.items, matched check_b9f8042eab38_2 e s = true) ∧
      (requiresAll check_b9f8042eab38_2.mode = true → ∀ s ∈ check_b9f8042eab38_2.items, accounted check_b9f8042eab38_2 e s = true) :=
  confirmed_iff check_b9f8042eab38_2 e
set_option maxRecDepth 4096 in
example : tests check_b9f8042eab38_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第十条（节选）　劳动和社会保障行政部门对下列事项实施监察：（一）制订和执行劳动管理制度情况；（二）招聘、使用劳动者情况；（三）订立、履行劳动合同和集体合同情况；（四）执行工作时间和休息、休假规定情况；（五）支付劳动者工资报酬和执行最低工资标准情况；（六）参加社会保险和缴纳社会保险费情况；（七）执行劳动保护有关规定和女职工、未成年工特殊劳动保护与禁止使用童工规定情况；（八）劳动和社会保障服务机构执行劳动和社会保障法律、法规情况；（九）法律、法规规定的其他监察内容。
连续编号分项核对·列举事项的分项归属
-/
def check_09dc49391441_10 : Rule :=
  ⟨"劳动和社会保障行政部门对下列事项实施监察：", .candidate, ["制订和执行劳动管理制度情况", "招聘、使用劳动者情况", "订立、履行劳动合同和集体合同情况", "执行工作时间和休息、休假规定情况", "支付劳动者工资报酬和执行最低工资标准情况", "参加社会保险和缴纳社会保险费情况", "执行劳动保护有关规定和女职工、未成年工特殊劳动保护与禁止使用童工规定情况", "劳动和社会保障服务机构执行劳动和社会保障法律、法规情况", "法律、法规规定的其他监察内容"]⟩
theorem rule_09dc49391441_10 (e : Evidence) :
    confirmed check_09dc49391441_10 e = true ↔ e.sameCase = true ∧ e.common check_09dc49391441_10.head = .yes ∧
      (∃ s ∈ check_09dc49391441_10.items, matched check_09dc49391441_10 e s = true) ∧
      (requiresAll check_09dc49391441_10.mode = true → ∀ s ∈ check_09dc49391441_10.items, accounted check_09dc49391441_10 e s = true) :=
  confirmed_iff check_09dc49391441_10 e
set_option maxRecDepth 4096 in
example : tests check_09dc49391441_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第二条（节选）　本省各级人民代表大会代表，由于下列情况出缺的，可以进行补选：（一）在任期内死亡；（二）在任期内迁出或调离本行政区域；（三）辞职被接受；（四）未经批准两次不出席本级人民代表大会会议；（五）被罢免；（六）丧失中华人民共和国国籍；（七）依照法律被剥夺政治权利；（八）丧失行为能力；（九）法律法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_c3099b1ff433_2 : Rule :=
  ⟨"本省各级人民代表大会代表，由于下列情况出缺的，可以进行补选：", .candidate, ["在任期内死亡", "在任期内迁出或调离本行政区域", "辞职被接受", "未经批准两次不出席本级人民代表大会会议", "被罢免", "丧失中华人民共和国国籍", "依照法律被剥夺政治权利", "丧失行为能力", "法律法规规定的其他情形"]⟩
theorem rule_c3099b1ff433_2 (e : Evidence) :
    confirmed check_c3099b1ff433_2 e = true ↔ e.sameCase = true ∧ e.common check_c3099b1ff433_2.head = .yes ∧
      (∃ s ∈ check_c3099b1ff433_2.items, matched check_c3099b1ff433_2 e s = true) ∧
      (requiresAll check_c3099b1ff433_2.mode = true → ∀ s ∈ check_c3099b1ff433_2.items, accounted check_c3099b1ff433_2 e s = true) :=
  confirmed_iff check_c3099b1ff433_2 e
set_option maxRecDepth 4096 in
example : tests check_c3099b1ff433_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第五条（节选）　根据本级人大常委会主任会议（以下简称主任会议）提名，任免以下人员职务：（一）人大常委会代表资格审查委员会主任委员、副主任委员、委员；（二）人大常委会工作委员会主任、副主任、委员；（三）人大常委会特定问题调查委员会主任委员、副主任委员、委员；（四）人大常委会副秘书长；（五）其他应当由人大常委会任免的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_6d0701d9bc1f_5 : Rule :=
  ⟨"根据本级人大常委会主任会议（以下简称主任会议）提名，任免以下人员职务：", .candidate, ["人大常委会代表资格审查委员会主任委员、副主任委员、委员", "人大常委会工作委员会主任、副主任、委员", "人大常委会特定问题调查委员会主任委员、副主任委员、委员", "人大常委会副秘书长", "其他应当由人大常委会任免的人员"]⟩
theorem rule_6d0701d9bc1f_5 (e : Evidence) :
    confirmed check_6d0701d9bc1f_5 e = true ↔ e.sameCase = true ∧ e.common check_6d0701d9bc1f_5.head = .yes ∧
      (∃ s ∈ check_6d0701d9bc1f_5.items, matched check_6d0701d9bc1f_5 e s = true) ∧
      (requiresAll check_6d0701d9bc1f_5.mode = true → ∀ s ∈ check_6d0701d9bc1f_5.items, accounted check_6d0701d9bc1f_5 e s = true) :=
  confirmed_iff check_6d0701d9bc1f_5 e
set_option maxRecDepth 4096 in
example : tests check_6d0701d9bc1f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第四十一条（节选）　人大常委会对其任命的以下国家机关工作人员，颁发由人大常委会主任签署的任命书，主任缺位时加盖人大常委会公章：（一）人民政府副省长、副市（州）长、副县（市、区）长，秘书长、厅长、局长、委员会主任等组成人员；（二）监察委员会副主任、委员；（三）人民法院副院长、有关专门人民法院院长、省高级人民法院直属中级法院院长，以及其他审判人员；（四）人民检察院副检察长、省人民检察院分院检察长，以及其他检察人员；（五）其他由人大常委会任命的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_6d0701d9bc1f_41 : Rule :=
  ⟨"人大常委会对其任命的以下国家机关工作人员，颁发由人大常委会主任签署的任命书，主任缺位时加盖人大常委会公章：", .candidate, ["人民政府副省长、副市（州）长、副县（市、区）长，秘书长、厅长、局长、委员会主任等组成人员", "监察委员会副主任、委员", "人民法院副院长、有关专门人民法院院长、省高级人民法院直属中级法院院长，以及其他审判人员", "人民检察院副检察长、省人民检察院分院检察长，以及其他检察人员", "其他由人大常委会任命的人员"]⟩
theorem rule_6d0701d9bc1f_41 (e : Evidence) :
    confirmed check_6d0701d9bc1f_41 e = true ↔ e.sameCase = true ∧ e.common check_6d0701d9bc1f_41.head = .yes ∧
      (∃ s ∈ check_6d0701d9bc1f_41.items, matched check_6d0701d9bc1f_41 e s = true) ∧
      (requiresAll check_6d0701d9bc1f_41.mode = true → ∀ s ∈ check_6d0701d9bc1f_41.items, accounted check_6d0701d9bc1f_41 e s = true) :=
  confirmed_iff check_6d0701d9bc1f_41 e
set_option maxRecDepth 4096 in
example : tests check_6d0701d9bc1f_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十一条（节选）　格式条款不得含有免除提供者下列责任的内容：（一）造成消费者人身伤害的责任；（二）故意或者重大过失造成消费者重大财产损失的责任；（三）对提供的商品或者服务依法应当承担的保证责任；（四）因违约依法应当承担的违约责任；（五）依法应当承担的其他责任。
连续编号分项核对·列举事项的分项归属
-/
def check_9334f90994ee_11 : Rule :=
  ⟨"格式条款不得含有免除提供者下列责任的内容：", .candidate, ["造成消费者人身伤害的责任", "故意或者重大过失造成消费者重大财产损失的责任", "对提供的商品或者服务依法应当承担的保证责任", "因违约依法应当承担的违约责任", "依法应当承担的其他责任"]⟩
theorem rule_9334f90994ee_11 (e : Evidence) :
    confirmed check_9334f90994ee_11 e = true ↔ e.sameCase = true ∧ e.common check_9334f90994ee_11.head = .yes ∧
      (∃ s ∈ check_9334f90994ee_11.items, matched check_9334f90994ee_11 e s = true) ∧
      (requiresAll check_9334f90994ee_11.mode = true → ∀ s ∈ check_9334f90994ee_11.items, accounted check_9334f90994ee_11 e s = true) :=
  confirmed_iff check_9334f90994ee_11 e
set_option maxRecDepth 4096 in
example : tests check_9334f90994ee_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十二条（节选）　格式条款不得含有加重消费者下列责任的内容：（一）违约金或者损害赔偿金超过合理数额；（二）承担应当由提供方承担的经营风险责任；（三）违反法律、法规加重消费者责任的其他内容。
连续编号分项核对·列举禁令的行为命中
-/
def check_9334f90994ee_12 : Rule :=
  ⟨"格式条款不得含有加重消费者下列责任的内容：", .prohibited, ["违约金或者损害赔偿金超过合理数额", "承担应当由提供方承担的经营风险责任", "违反法律、法规加重消费者责任的其他内容"]⟩
theorem rule_9334f90994ee_12 (e : Evidence) :
    confirmed check_9334f90994ee_12 e = true ↔ e.sameCase = true ∧ e.common check_9334f90994ee_12.head = .yes ∧
      (∃ s ∈ check_9334f90994ee_12.items, matched check_9334f90994ee_12 e s = true) ∧
      (requiresAll check_9334f90994ee_12.mode = true → ∀ s ∈ check_9334f90994ee_12.items, accounted check_9334f90994ee_12 e s = true) :=
  confirmed_iff check_9334f90994ee_12 e
set_option maxRecDepth 4096 in
example : tests check_9334f90994ee_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十三条（节选）　格式条款不得含有排除消费者下列主要权利的内容：（一）依法变更或者解除合同；（二）请求支付违约金或者请求损害赔偿；（三）行使合同解释权；（四）就合同争议提起诉讼的权利；（五）消费者依法享有的其他主要权利。
连续编号分项核对·列举事项的分项归属
-/
def check_9334f90994ee_13 : Rule :=
  ⟨"格式条款不得含有排除消费者下列主要权利的内容：", .candidate, ["依法变更或者解除合同", "请求支付违约金或者请求损害赔偿", "行使合同解释权", "就合同争议提起诉讼的权利", "消费者依法享有的其他主要权利"]⟩
theorem rule_9334f90994ee_13 (e : Evidence) :
    confirmed check_9334f90994ee_13 e = true ↔ e.sameCase = true ∧ e.common check_9334f90994ee_13.head = .yes ∧
      (∃ s ∈ check_9334f90994ee_13.items, matched check_9334f90994ee_13 e s = true) ∧
      (requiresAll check_9334f90994ee_13.mode = true → ∀ s ∈ check_9334f90994ee_13.items, accounted check_9334f90994ee_13 e s = true) :=
  confirmed_iff check_9334f90994ee_13 e
set_option maxRecDepth 4096 in
example : tests check_9334f90994ee_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十四条（节选）　1999年1月1日前以划拨方式取得的土地使用权，除属法律、法规规定可以继续划拨使用外，应当采取出让、租赁、作价出资或者入股等方式按下列程序办理有偿使用手续：（一）土地使用者提出申请，选择有偿使用方式；（二）进行土地价格评估；（三）市、县土地行政主管部门与土地使用者签订有偿使用合同；（四）县以上人民政府审批；（五）登记发证。
连续编号分项核对·列举事项的分项归属
-/
def check_4631bcea6ac5_34 : Rule :=
  ⟨"1999年1月1日前以划拨方式取得的土地使用权，除属法律、法规规定可以继续划拨使用外，应当采取出让、租赁、作价出资或者入股等方式按下列程序办理有偿使用手续：", .candidate, ["土地使用者提出申请，选择有偿使用方式", "进行土地价格评估", "市、县土地行政主管部门与土地使用者签订有偿使用合同", "县以上人民政府审批", "登记发证"]⟩
theorem rule_4631bcea6ac5_34 (e : Evidence) :
    confirmed check_4631bcea6ac5_34 e = true ↔ e.sameCase = true ∧ e.common check_4631bcea6ac5_34.head = .yes ∧
      (∃ s ∈ check_4631bcea6ac5_34.items, matched check_4631bcea6ac5_34 e s = true) ∧
      (requiresAll check_4631bcea6ac5_34.mode = true → ∀ s ∈ check_4631bcea6ac5_34.items, accounted check_4631bcea6ac5_34 e s = true) :=
  confirmed_iff check_4631bcea6ac5_34 e
set_option maxRecDepth 4096 in
example : tests check_4631bcea6ac5_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十二条（节选）　县级以上人民政府根据地方金融风险类别、等级等情形，组织或者协调有关单位采取下列措施：（一）国务院金融管理部门分支机构、派出机构指导银行等金融机构或者非银行支付机构，依法采取风险处置措施；（二）公安机关负责查处涉嫌金融犯罪活动，依法及时采取冻结涉案资金、限制相关涉案人员出境等措施；（三）市场监督管理部门对涉嫌违法违规开展金融业务的企业，暂停或者不予办理登记、备案等相关事项；（四）网信、通信管理部门对涉嫌违法违规开展网上金融业务的企业，依法采取限制或者暂停相关业务、关闭网站等措施；（五）司法机关对涉嫌违法违规开展金融业务的企业和相关涉案人员可能转移财产的行为依法采取限制措施。
连续编号分项核对·列举事项的分项归属
-/
def check_4f44de9d7fdf_32 : Rule :=
  ⟨"县级以上人民政府根据地方金融风险类别、等级等情形，组织或者协调有关单位采取下列措施：", .candidate, ["国务院金融管理部门分支机构、派出机构指导银行等金融机构或者非银行支付机构，依法采取风险处置措施", "公安机关负责查处涉嫌金融犯罪活动，依法及时采取冻结涉案资金、限制相关涉案人员出境等措施", "市场监督管理部门对涉嫌违法违规开展金融业务的企业，暂停或者不予办理登记、备案等相关事项", "网信、通信管理部门对涉嫌违法违规开展网上金融业务的企业，依法采取限制或者暂停相关业务、关闭网站等措施", "司法机关对涉嫌违法违规开展金融业务的企业和相关涉案人员可能转移财产的行为依法采取限制措施"]⟩
theorem rule_4f44de9d7fdf_32 (e : Evidence) :
    confirmed check_4f44de9d7fdf_32 e = true ↔ e.sameCase = true ∧ e.common check_4f44de9d7fdf_32.head = .yes ∧
      (∃ s ∈ check_4f44de9d7fdf_32.items, matched check_4f44de9d7fdf_32 e s = true) ∧
      (requiresAll check_4f44de9d7fdf_32.mode = true → ∀ s ∈ check_4f44de9d7fdf_32.items, accounted check_4f44de9d7fdf_32 e s = true) :=
  confirmed_iff check_4f44de9d7fdf_32 e
set_option maxRecDepth 4096 in
example : tests check_4f44de9d7fdf_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十条（节选）　下列地质遗迹应当建立地质遗迹自然保护区，予以保护：（一）对追溯地质历史具有重大科学价值的各类地质剖面和构造形迹；（二）对地球演化和生物进化具有重要科学文化价值的各类化石产地以及重要古生物活动遗迹；（三）具有重大科学研究和观赏价值的岩溶、奇峰等奇特地质景观及其典型产地；（四）具有特殊学科研究价值的岩石、矿物及其典型产地；（五）法律、法规和规章规定应当建立保护区的其他地质遗迹。
连续编号分项核对·列举事项的分项归属
-/
def check_0c3a3bae48f9_20 : Rule :=
  ⟨"下列地质遗迹应当建立地质遗迹自然保护区，予以保护：", .candidate, ["对追溯地质历史具有重大科学价值的各类地质剖面和构造形迹", "对地球演化和生物进化具有重要科学文化价值的各类化石产地以及重要古生物活动遗迹", "具有重大科学研究和观赏价值的岩溶、奇峰等奇特地质景观及其典型产地", "具有特殊学科研究价值的岩石、矿物及其典型产地", "法律、法规和规章规定应当建立保护区的其他地质遗迹"]⟩
theorem rule_0c3a3bae48f9_20 (e : Evidence) :
    confirmed check_0c3a3bae48f9_20 e = true ↔ e.sameCase = true ∧ e.common check_0c3a3bae48f9_20.head = .yes ∧
      (∃ s ∈ check_0c3a3bae48f9_20.items, matched check_0c3a3bae48f9_20 e s = true) ∧
      (requiresAll check_0c3a3bae48f9_20.mode = true → ∀ s ∈ check_0c3a3bae48f9_20.items, accounted check_0c3a3bae48f9_20 e s = true) :=
  confirmed_iff check_0c3a3bae48f9_20 e
set_option maxRecDepth 4096 in
example : tests check_0c3a3bae48f9_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十五条（节选）　县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当通过便于公众知晓的方式，及时公开下列信息：（一）实时大气环境质量；（二）污染源监督监测情况；（三）重点大气污染物的种类、排放控制和削减情况；（四）大气环境行政许可、行政处罚等情况；（五）造成大气污染的突发环境事件及应对情况；（六）其他依法应当公开的大气环境信息。
连续编号分项核对·逐项要求的履行记录
-/
def check_5be3f7717b57_75 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当通过便于公众知晓的方式，及时公开下列信息：", .duty, ["实时大气环境质量", "污染源监督监测情况", "重点大气污染物的种类、排放控制和削减情况", "大气环境行政许可、行政处罚等情况", "造成大气污染的突发环境事件及应对情况", "其他依法应当公开的大气环境信息"]⟩
theorem rule_5be3f7717b57_75 (e : Evidence) :
    confirmed check_5be3f7717b57_75 e = true ↔ e.sameCase = true ∧ e.common check_5be3f7717b57_75.head = .yes ∧
      (∃ s ∈ check_5be3f7717b57_75.items, matched check_5be3f7717b57_75 e s = true) ∧
      (requiresAll check_5be3f7717b57_75.mode = true → ∀ s ∈ check_5be3f7717b57_75.items, accounted check_5be3f7717b57_75 e s = true) :=
  confirmed_iff check_5be3f7717b57_75 e
set_option maxRecDepth 4096 in
example : tests check_5be3f7717b57_75 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十二条（节选）　发生学校安全事故后，任何单位和个人不得有以下行为：（一）在学校设置障碍、贴报喷字、拉挂横幅、燃放鞭炮、播放哀乐、摆放花圈、停放尸体、泼洒污物、断电断水、堵塞大门、围堵办公场所和道路；（二）跟踪、纠缠学校相关负责人，侮辱、恐吓学生和教职工或者非法限制其人身自由；（三）侵占、损毁学校建（构）筑物、设施设备；（四）故意伤害他人或者故意损毁公私财物；（五）在校园及周边非法聚集、游行；（六）其他扰乱学校教育教学秩序或者阻挠、干涉学校安全事故调查处理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_baff3bd55a11_42 : Rule :=
  ⟨"发生学校安全事故后，任何单位和个人不得有以下行为：", .prohibited, ["在学校设置障碍、贴报喷字、拉挂横幅、燃放鞭炮、播放哀乐、摆放花圈、停放尸体、泼洒污物、断电断水、堵塞大门、围堵办公场所和道路", "跟踪、纠缠学校相关负责人，侮辱、恐吓学生和教职工或者非法限制其人身自由", "侵占、损毁学校建（构）筑物、设施设备", "故意伤害他人或者故意损毁公私财物", "在校园及周边非法聚集、游行", "其他扰乱学校教育教学秩序或者阻挠、干涉学校安全事故调查处理的行为"]⟩
theorem rule_baff3bd55a11_42 (e : Evidence) :
    confirmed check_baff3bd55a11_42 e = true ↔ e.sameCase = true ∧ e.common check_baff3bd55a11_42.head = .yes ∧
      (∃ s ∈ check_baff3bd55a11_42.items, matched check_baff3bd55a11_42 e s = true) ∧
      (requiresAll check_baff3bd55a11_42.mode = true → ∀ s ∈ check_baff3bd55a11_42.items, accounted check_baff3bd55a11_42 e s = true) :=
  confirmed_iff check_baff3bd55a11_42 e
set_option maxRecDepth 4096 in
example : tests check_baff3bd55a11_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第六十七条（节选）　非煤矿山存在下列情形的，负有安全生产监督管理职责的部门应当提请本级人民政府按照国务院规定的权限依法予以关闭：（一）以采代探或者超层越界开采拒不退回的；（二）不具备安全生产条件或者存在重大事故隐患，拒不执行负有安全生产监督管理职责的部门作出的停产停业整顿决定的；（三）经停产停业整顿，仍不具备安全生产条件的；（四）资源枯竭或者存在大面积采空区无安全保障的；（五）不具备安全生产条件，导致发生重大、特别重大生产安全事故的；（六）国家和省规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_aada10e7d458_67 : Rule :=
  ⟨"非煤矿山存在下列情形的，负有安全生产监督管理职责的部门应当提请本级人民政府按照国务院规定的权限依法予以关闭：", .candidate, ["以采代探或者超层越界开采拒不退回的", "不具备安全生产条件或者存在重大事故隐患，拒不执行负有安全生产监督管理职责的部门作出的停产停业整顿决定的", "经停产停业整顿，仍不具备安全生产条件的", "资源枯竭或者存在大面积采空区无安全保障的", "不具备安全生产条件，导致发生重大、特别重大生产安全事故的", "国家和省规定的其他情形"]⟩
theorem rule_aada10e7d458_67 (e : Evidence) :
    confirmed check_aada10e7d458_67 e = true ↔ e.sameCase = true ∧ e.common check_aada10e7d458_67.head = .yes ∧
      (∃ s ∈ check_aada10e7d458_67.items, matched check_aada10e7d458_67 e s = true) ∧
      (requiresAll check_aada10e7d458_67.mode = true → ∀ s ∈ check_aada10e7d458_67.items, accounted check_aada10e7d458_67 e s = true) :=
  confirmed_iff check_aada10e7d458_67 e
set_option maxRecDepth 4096 in
example : tests check_aada10e7d458_67 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第六条（节选）　居民委员会依法履行下列职责：（一）召集和主持居民会议，向居民会议负责并报告工作，执行居民会议的决定、决议，监督执行居民公约；（二）对居民进行爱国主义、集体主义、社会主义教育，宣传宪法、法律、法规、规章和政策，教育居民遵纪守法，爱护公共财物，履行法定义务；（三）采取多种形式加强本居住地区居民的社会主义精神文明建设，教育居民尊老爱幼、扶困助残、拥军优属、团结互助、移风易俗，养成文明、健康、高尚的生活方式；（四）办理本居住地区内居民的公共事务和公益事业，因地制宜地兴办生产、生活服务业，开展多种形式的社区服务活动；（五）管理本居民委员会的财产。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_8fce6ce59e44_6 : Rule :=
  ⟨"居民委员会依法履行下列职责：", .role, ["召集和主持居民会议，向居民会议负责并报告工作，执行居民会议的决定、决议，监督执行居民公约", "对居民进行爱国主义、集体主义、社会主义教育，宣传宪法、法律、法规、规章和政策，教育居民遵纪守法，爱护公共财物，履行法定义务", "采取多种形式加强本居住地区居民的社会主义精神文明建设，教育居民尊老爱幼、扶困助残、拥军优属、团结互助、移风易俗，养成文明、健康、高尚的生活方式", "办理本居住地区内居民的公共事务和公益事业，因地制宜地兴办生产、生活服务业，开展多种形式的社区服务活动", "管理本居民委员会的财产"]⟩
theorem rule_8fce6ce59e44_6 (e : Evidence) :
    confirmed check_8fce6ce59e44_6 e = true ↔ e.sameCase = true ∧ e.common check_8fce6ce59e44_6.head = .yes ∧
      (∃ s ∈ check_8fce6ce59e44_6.items, matched check_8fce6ce59e44_6 e s = true) ∧
      (requiresAll check_8fce6ce59e44_6.mode = true → ∀ s ∈ check_8fce6ce59e44_6.items, accounted check_8fce6ce59e44_6 e s = true) :=
  confirmed_iff check_8fce6ce59e44_6 e
set_option maxRecDepth 4096 in
example : tests check_8fce6ce59e44_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第二十一条（节选）　居民委员会的生产、经营收入除依照国家规定缴纳税费外，主要用于下列项目：（一）扩大生产、经营、补充流动资金；（二）兴办公益事业、社区服务设施和社会主义精神文明建设所需的活动经费；（三）改善生产、经营单位职工福利；（四）补助居民委员会办公经费和居民委员会成员生活补贴及缴纳养老保险费。
连续编号分项核对·列举事项的分项归属
-/
def check_8fce6ce59e44_21 : Rule :=
  ⟨"居民委员会的生产、经营收入除依照国家规定缴纳税费外，主要用于下列项目：", .candidate, ["扩大生产、经营、补充流动资金", "兴办公益事业、社区服务设施和社会主义精神文明建设所需的活动经费", "改善生产、经营单位职工福利", "补助居民委员会办公经费和居民委员会成员生活补贴及缴纳养老保险费"]⟩
theorem rule_8fce6ce59e44_21 (e : Evidence) :
    confirmed check_8fce6ce59e44_21 e = true ↔ e.sameCase = true ∧ e.common check_8fce6ce59e44_21.head = .yes ∧
      (∃ s ∈ check_8fce6ce59e44_21.items, matched check_8fce6ce59e44_21 e s = true) ∧
      (requiresAll check_8fce6ce59e44_21.mode = true → ∀ s ∈ check_8fce6ce59e44_21.items, accounted check_8fce6ce59e44_21 e s = true) :=
  confirmed_iff check_8fce6ce59e44_21 e
set_option maxRecDepth 4096 in
example : tests check_8fce6ce59e44_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第八条（节选）　下列广告除遵守法律、法规规定外，还应当清楚、明白、完整载明有关事项：（一）推销商品、提供服务实行优惠和让利的广告，应当标明实行优惠、让利的时限、幅度和数额；（二）推销商品、提供服务附带赠送礼品的广告，属限量、限时赠送的，应当标明赠送的礼品总量和期限；（三）推销设备有专用附件的广告，应当同时标明该种设备必须购买的附件及价格；（四）推销种子、种苗的广告，应当标明适宜种植和养殖的地域范围和条件；（五）推销技术的广告，应当标明技术鉴定部门的名称及鉴定时间；（六）邮购商品广告、信息广告、转让技术广告应当在显著的位置标明广告主的真实姓名或者名称、详细地址、联系时间。
连续编号分项核对·列举事项的分项归属
-/
def check_926344260f0c_8 : Rule :=
  ⟨"下列广告除遵守法律、法规规定外，还应当清楚、明白、完整载明有关事项：", .candidate, ["推销商品、提供服务实行优惠和让利的广告，应当标明实行优惠、让利的时限、幅度和数额", "推销商品、提供服务附带赠送礼品的广告，属限量、限时赠送的，应当标明赠送的礼品总量和期限", "推销设备有专用附件的广告，应当同时标明该种设备必须购买的附件及价格", "推销种子、种苗的广告，应当标明适宜种植和养殖的地域范围和条件", "推销技术的广告，应当标明技术鉴定部门的名称及鉴定时间", "邮购商品广告、信息广告、转让技术广告应当在显著的位置标明广告主的真实姓名或者名称、详细地址、联系时间"]⟩
theorem rule_926344260f0c_8 (e : Evidence) :
    confirmed check_926344260f0c_8 e = true ↔ e.sameCase = true ∧ e.common check_926344260f0c_8.head = .yes ∧
      (∃ s ∈ check_926344260f0c_8.items, matched check_926344260f0c_8 e s = true) ∧
      (requiresAll check_926344260f0c_8.mode = true → ∀ s ∈ check_926344260f0c_8.items, accounted check_926344260f0c_8 e s = true) :=
  confirmed_iff check_926344260f0c_8 e
set_option maxRecDepth 4096 in
example : tests check_926344260f0c_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十九条（节选）　归侨、华侨子女、归侨子女报考各类学校，享受以下照顾：（一）报考普通高等学校的，在所报录取学校投档分数线下降低10分投档；（二）报考成人高等学校的，在所报录取学校投档分数线下降低20分投档；（三）报考普通高中的，在其考试总分基础上加5分。
连续编号分项核对·列举事项的分项归属
-/
def check_51376753f2ce_19 : Rule :=
  ⟨"归侨、华侨子女、归侨子女报考各类学校，享受以下照顾：", .candidate, ["报考普通高等学校的，在所报录取学校投档分数线下降低10分投档", "报考成人高等学校的，在所报录取学校投档分数线下降低20分投档", "报考普通高中的，在其考试总分基础上加5分"]⟩
theorem rule_51376753f2ce_19 (e : Evidence) :
    confirmed check_51376753f2ce_19 e = true ↔ e.sameCase = true ∧ e.common check_51376753f2ce_19.head = .yes ∧
      (∃ s ∈ check_51376753f2ce_19.items, matched check_51376753f2ce_19 e s = true) ∧
      (requiresAll check_51376753f2ce_19.mode = true → ∀ s ∈ check_51376753f2ce_19.items, accounted check_51376753f2ce_19 e s = true) :=
  confirmed_iff check_51376753f2ce_19 e
set_option maxRecDepth 4096 in
example : tests check_51376753f2ce_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十一条（节选）　各级人民政府和有关部门应当根据残疾人的特殊困难和需求，采取下列措施，保障残疾人基本生活：（一）对符合城乡最低生活保障条件的残疾人家庭，及时纳入最低生活保障范围，应保尽保；（二）对最低生活保障家庭中的重度残疾人或者低收入家庭中的重度残疾人，单独纳入最低生活保障范围，全额发放最低生活保障金；（三）对纳入最低生活保障范围的重度残疾人，一户多残或者老残一体等特殊困难家庭的残疾人，在享有最低生活保障的基础上，定期给予生活补助；（四）对低收入残疾人家庭，优先纳入城乡困难群众临时救助范围；（五）对因重大疾病、灾害、就学等造成生活困难的残疾人家庭，优先给予特别救助；（六）对符合条件的农村贫困残疾人家庭，纳入农村困难群众住房救助范围，优先实施危房改造；（七）对符合条件的城市低收入残疾人家庭，优先纳入城市住房保障范围；（八）其他救助措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_b335d74bc9ca_11 : Rule :=
  ⟨"各级人民政府和有关部门应当根据残疾人的特殊困难和需求，采取下列措施，保障残疾人基本生活：", .duty, ["对符合城乡最低生活保障条件的残疾人家庭，及时纳入最低生活保障范围，应保尽保", "对最低生活保障家庭中的重度残疾人或者低收入家庭中的重度残疾人，单独纳入最低生活保障范围，全额发放最低生活保障金", "对纳入最低生活保障范围的重度残疾人，一户多残或者老残一体等特殊困难家庭的残疾人，在享有最低生活保障的基础上，定期给予生活补助", "对低收入残疾人家庭，优先纳入城乡困难群众临时救助范围", "对因重大疾病、灾害、就学等造成生活困难的残疾人家庭，优先给予特别救助", "对符合条件的农村贫困残疾人家庭，纳入农村困难群众住房救助范围，优先实施危房改造", "对符合条件的城市低收入残疾人家庭，优先纳入城市住房保障范围", "其他救助措施"]⟩
theorem rule_b335d74bc9ca_11 (e : Evidence) :
    confirmed check_b335d74bc9ca_11 e = true ↔ e.sameCase = true ∧ e.common check_b335d74bc9ca_11.head = .yes ∧
      (∃ s ∈ check_b335d74bc9ca_11.items, matched check_b335d74bc9ca_11 e s = true) ∧
      (requiresAll check_b335d74bc9ca_11.mode = true → ∀ s ∈ check_b335d74bc9ca_11.items, accounted check_b335d74bc9ca_11 e s = true) :=
  confirmed_iff check_b335d74bc9ca_11 e
set_option maxRecDepth 4096 in
example : tests check_b335d74bc9ca_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第十七条（节选）　矿山企业工会依法维护职工的合法权益，组织职工对矿山安全工作进行检查监督，其职责是：（一）矿山企业违反有关矿山安全的法律、法规及规章，工会有权要求企业行政方面或者有关部门认真处理；（二）矿山企业召开有关安全生产的会议及组织建设项目的安全保障审查时，工会应当派代表参加；（三）工会发现企业行政方面违章指挥、强令工人冒险作业或存在明显重大事故隐患和职业危害，有权提出解决的建议；发现危及职工生命安全的情况时，有权建议企业行政方面组织职工撤离危险现场，企业行政方面必须及时作出处理决定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_1b9e4bea41df_17 : Rule :=
  ⟨"矿山企业工会依法维护职工的合法权益，组织职工对矿山安全工作进行检查监督，其职责是：", .role, ["矿山企业违反有关矿山安全的法律、法规及规章，工会有权要求企业行政方面或者有关部门认真处理", "矿山企业召开有关安全生产的会议及组织建设项目的安全保障审查时，工会应当派代表参加", "工会发现企业行政方面违章指挥、强令工人冒险作业或存在明显重大事故隐患和职业危害，有权提出解决的建议；发现危及职工生命安全的情况时，有权建议企业行政方面组织职工撤离危险现场，企业行政方面必须及时作出处理决定"]⟩
theorem rule_1b9e4bea41df_17 (e : Evidence) :
    confirmed check_1b9e4bea41df_17 e = true ↔ e.sameCase = true ∧ e.common check_1b9e4bea41df_17.head = .yes ∧
      (∃ s ∈ check_1b9e4bea41df_17.items, matched check_1b9e4bea41df_17 e s = true) ∧
      (requiresAll check_1b9e4bea41df_17.mode = true → ∀ s ∈ check_1b9e4bea41df_17.items, accounted check_1b9e4bea41df_17 e s = true) :=
  confirmed_iff check_1b9e4bea41df_17 e
set_option maxRecDepth 4096 in
example : tests check_1b9e4bea41df_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第三十九条（节选）　省人民政府通过财政补贴、价格调控、落实税收优惠政策、政府优先采购等方式，鼓励和支持以下节能措施：（一）推广、使用节能照明器具等节能产品和新能源、节能环保交通运输工具；（二）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺；（三）采用热电联产、利用余热余压、洁净煤以及先进的用能监测和控制技术；（四）开发利用生物质能、风能、太阳能、水能、地热能等可再生资源；（五）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、技术和产品；（六）对生产、生活中产生的废弃物进行综合利用；（七）节能服务机构按照市场机制参与企业节能技术改造和用能管理；（八）国家和省确定的其他节能措施。
连续编号分项核对·列举事项的分项归属
-/
def check_60eb3371f326_39 : Rule :=
  ⟨"省人民政府通过财政补贴、价格调控、落实税收优惠政策、政府优先采购等方式，鼓励和支持以下节能措施：", .candidate, ["推广、使用节能照明器具等节能产品和新能源、节能环保交通运输工具", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺", "采用热电联产、利用余热余压、洁净煤以及先进的用能监测和控制技术", "开发利用生物质能、风能、太阳能、水能、地热能等可再生资源", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、技术和产品", "对生产、生活中产生的废弃物进行综合利用", "节能服务机构按照市场机制参与企业节能技术改造和用能管理", "国家和省确定的其他节能措施"]⟩
theorem rule_60eb3371f326_39 (e : Evidence) :
    confirmed check_60eb3371f326_39 e = true ↔ e.sameCase = true ∧ e.common check_60eb3371f326_39.head = .yes ∧
      (∃ s ∈ check_60eb3371f326_39.items, matched check_60eb3371f326_39 e s = true) ∧
      (requiresAll check_60eb3371f326_39.mode = true → ∀ s ∈ check_60eb3371f326_39.items, accounted check_60eb3371f326_39 e s = true) :=
  confirmed_iff check_60eb3371f326_39 e
set_option maxRecDepth 4096 in
example : tests check_60eb3371f326_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十三条（节选）　机动车在道路上行驶，违反限速规定，按以下规定处罚：（一）超过限定时速不足20%的，给予警告；（二）超过限定时速20%以上不足50%的，处100元罚款，在高速公路上处200元罚款；（三）超过限定时速50%以上不足70%的，处500元罚款，在高速公路上处1千元罚款；（四）超过限定时速70%以上不足100%的，处1千元罚款，在高速公路上处2千元罚款；（五）超过限定时速100%以上的，处2千元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_c95c89e21102_73 : Rule :=
  ⟨"机动车在道路上行驶，违反限速规定，按以下规定处罚：", .candidate, ["超过限定时速不足20%的，给予警告", "超过限定时速20%以上不足50%的，处100元罚款，在高速公路上处200元罚款", "超过限定时速50%以上不足70%的，处500元罚款，在高速公路上处1千元罚款", "超过限定时速70%以上不足100%的，处1千元罚款，在高速公路上处2千元罚款", "超过限定时速100%以上的，处2千元罚款"]⟩
theorem rule_c95c89e21102_73 (e : Evidence) :
    confirmed check_c95c89e21102_73 e = true ↔ e.sameCase = true ∧ e.common check_c95c89e21102_73.head = .yes ∧
      (∃ s ∈ check_c95c89e21102_73.items, matched check_c95c89e21102_73 e s = true) ∧
      (requiresAll check_c95c89e21102_73.mode = true → ∀ s ∈ check_c95c89e21102_73.items, accounted check_c95c89e21102_73 e s = true) :=
  confirmed_iff check_c95c89e21102_73 e
set_option maxRecDepth 4096 in
example : tests check_c95c89e21102_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第三条（节选）　本条例中下列用语的含义：（一）数据，指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据；（二）公共数据，指本省国家机关、法律法规授权的具有管理公共事务职能的组织和供水、供电、供气、供热、交通运输、教育、医疗、文化旅游、体育、环境保护等公共企业事业单位（以下统称公共管理和服务机构）在依法履行职责或者提供公共服务过程中收集、产生的数据，以及中央国家机关派驻本省的机关或者派出机构根据本省应用需求提供的数据；（三）非公共数据，指公共管理和服务机构以外的自然人、法人和非法人组织依法开展活动所产生、获取或者加工处理的各类数据；（四）数据处理，包括数据的收集、存储、使用、加工、传输、提供、公开、删除、销毁等。
连续编号分项核对·列举事项的分项归属
-/
def check_20f8718c0a5b_3 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["数据，指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据", "公共数据，指本省国家机关、法律法规授权的具有管理公共事务职能的组织和供水、供电、供气、供热、交通运输、教育、医疗、文化旅游、体育、环境保护等公共企业事业单位（以下统称公共管理和服务机构）在依法履行职责或者提供公共服务过程中收集、产生的数据，以及中央国家机关派驻本省的机关或者派出机构根据本省应用需求提供的数据", "非公共数据，指公共管理和服务机构以外的自然人、法人和非法人组织依法开展活动所产生、获取或者加工处理的各类数据", "数据处理，包括数据的收集、存储、使用、加工、传输、提供、公开、删除、销毁等"]⟩
theorem rule_20f8718c0a5b_3 (e : Evidence) :
    confirmed check_20f8718c0a5b_3 e = true ↔ e.sameCase = true ∧ e.common check_20f8718c0a5b_3.head = .yes ∧
      (∃ s ∈ check_20f8718c0a5b_3.items, matched check_20f8718c0a5b_3 e s = true) ∧
      (requiresAll check_20f8718c0a5b_3.mode = true → ∀ s ∈ check_20f8718c0a5b_3.items, accounted check_20f8718c0a5b_3 e s = true) :=
  confirmed_iff check_20f8718c0a5b_3 e
set_option maxRecDepth 4096 in
example : tests check_20f8718c0a5b_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第二十九条（节选）　旅游者与旅游经营者发生争议或者认为其合法权益受到侵害时，可以通过下列途径解决：（一）与旅游经营者协商；（二）向消费者协会、旅游投诉受理机构申请调解；（三）向公安、旅游、市场监督管理和物价等主管部门投诉；（四）旅游合同中约定有仲裁条款或者有书面仲裁协议的，提请仲裁机构仲裁；（五）向人民法院提起诉讼。
连续编号分项核对·列举事项的分项归属
-/
def check_f1ee77ccddae_29 : Rule :=
  ⟨"旅游者与旅游经营者发生争议或者认为其合法权益受到侵害时，可以通过下列途径解决：", .candidate, ["与旅游经营者协商", "向消费者协会、旅游投诉受理机构申请调解", "向公安、旅游、市场监督管理和物价等主管部门投诉", "旅游合同中约定有仲裁条款或者有书面仲裁协议的，提请仲裁机构仲裁", "向人民法院提起诉讼"]⟩
theorem rule_f1ee77ccddae_29 (e : Evidence) :
    confirmed check_f1ee77ccddae_29 e = true ↔ e.sameCase = true ∧ e.common check_f1ee77ccddae_29.head = .yes ∧
      (∃ s ∈ check_f1ee77ccddae_29.items, matched check_f1ee77ccddae_29 e s = true) ∧
      (requiresAll check_f1ee77ccddae_29.mode = true → ∀ s ∈ check_f1ee77ccddae_29.items, accounted check_f1ee77ccddae_29 e s = true) :=
  confirmed_iff check_f1ee77ccddae_29 e
set_option maxRecDepth 4096 in
example : tests check_f1ee77ccddae_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第三条（节选）　各级人民政府应采取以下措施发展林业：（一）稳定、完善林业生产责任制和木材经营管理体制；（二）组织全社会兴办林业和开展全民义务植树；（三）在财政预算中适当安排造林绿化专项经费，根据国家的有关规定，制定林业基金的具体管理办法；（四）组织、督促有关部门，安排造林绿化资金，专门用于建设用材林、原料林基地和营造防护林、风景林、特种用途林；（五）对森林资源采伐消耗实行全额管理，推行木材综合利用、节约代用和改能、改灶节材措施；（六）组织制定林业科技与教育发展规划，实行科技兴林。
连续编号分项核对·列举事项的分项归属
-/
def check_f689939c800a_3 : Rule :=
  ⟨"各级人民政府应采取以下措施发展林业：", .candidate, ["稳定、完善林业生产责任制和木材经营管理体制", "组织全社会兴办林业和开展全民义务植树", "在财政预算中适当安排造林绿化专项经费，根据国家的有关规定，制定林业基金的具体管理办法", "组织、督促有关部门，安排造林绿化资金，专门用于建设用材林、原料林基地和营造防护林、风景林、特种用途林", "对森林资源采伐消耗实行全额管理，推行木材综合利用、节约代用和改能、改灶节材措施", "组织制定林业科技与教育发展规划，实行科技兴林"]⟩
theorem rule_f689939c800a_3 (e : Evidence) :
    confirmed check_f689939c800a_3 e = true ↔ e.sameCase = true ∧ e.common check_f689939c800a_3.head = .yes ∧
      (∃ s ∈ check_f689939c800a_3.items, matched check_f689939c800a_3 e s = true) ∧
      (requiresAll check_f689939c800a_3.mode = true → ∀ s ∈ check_f689939c800a_3.items, accounted check_f689939c800a_3 e s = true) :=
  confirmed_iff check_f689939c800a_3 e
set_option maxRecDepth 4096 in
example : tests check_f689939c800a_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第二十六条（节选）　法律援助一般采取下列方式：（一）法律咨询、代拟法律文书；（二）刑事辩护、刑事代理；（三）民事、行政诉讼代理；（四）行政复议代理，劳动、人事争议仲裁代理和其他非诉讼法律事务代理；（五）公证援助和司法鉴定援助；（六）法律、法规规定的其他法律援助形式。
连续编号分项核对·列举事项的分项归属
-/
def check_09bf010a5a0e_26 : Rule :=
  ⟨"法律援助一般采取下列方式：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护、刑事代理", "民事、行政诉讼代理", "行政复议代理，劳动、人事争议仲裁代理和其他非诉讼法律事务代理", "公证援助和司法鉴定援助", "法律、法规规定的其他法律援助形式"]⟩
theorem rule_09bf010a5a0e_26 (e : Evidence) :
    confirmed check_09bf010a5a0e_26 e = true ↔ e.sameCase = true ∧ e.common check_09bf010a5a0e_26.head = .yes ∧
      (∃ s ∈ check_09bf010a5a0e_26.items, matched check_09bf010a5a0e_26 e s = true) ∧
      (requiresAll check_09bf010a5a0e_26.mode = true → ∀ s ∈ check_09bf010a5a0e_26.items, accounted check_09bf010a5a0e_26 e s = true) :=
  confirmed_iff check_09bf010a5a0e_26 e
set_option maxRecDepth 4096 in
example : tests check_09bf010a5a0e_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十四条（节选）　下列流动人口，按照以下规定办理居住登记：（一）在宾馆、酒店、旅店、招待所以及可供住宿的其他经营性服务场所居住的人员，由经营单位办理住宿登记，并通过安装的治安管理信息系统及时传输登记的信息；（二）在医疗卫生机构住院就医的人员，由医疗卫生机构负责登记；（三）在学校、培训机构寄宿就学或者培训的人员，由学校、培训机构负责登记；（四）在民政部门救助站接受救助的人员，由救助站负责登记。
连续编号分项核对·列举事项的分项归属
-/
def check_176346ce7c47_44 : Rule :=
  ⟨"下列流动人口，按照以下规定办理居住登记：", .candidate, ["在宾馆、酒店、旅店、招待所以及可供住宿的其他经营性服务场所居住的人员，由经营单位办理住宿登记，并通过安装的治安管理信息系统及时传输登记的信息", "在医疗卫生机构住院就医的人员，由医疗卫生机构负责登记", "在学校、培训机构寄宿就学或者培训的人员，由学校、培训机构负责登记", "在民政部门救助站接受救助的人员，由救助站负责登记"]⟩
theorem rule_176346ce7c47_44 (e : Evidence) :
    confirmed check_176346ce7c47_44 e = true ↔ e.sameCase = true ∧ e.common check_176346ce7c47_44.head = .yes ∧
      (∃ s ∈ check_176346ce7c47_44.items, matched check_176346ce7c47_44 e s = true) ∧
      (requiresAll check_176346ce7c47_44.mode = true → ∀ s ∈ check_176346ce7c47_44.items, accounted check_176346ce7c47_44 e s = true) :=
  confirmed_iff check_176346ce7c47_44 e
set_option maxRecDepth 4096 in
example : tests check_176346ce7c47_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十九条（节选）　县级以上人民政府市场监督管理部门和其他有关部门在查处经营者涉嫌侵害消费者权益的违法行为时，可以依法行使下列职权：（一）对涉嫌从事侵害消费者合法权益的生产、销售或者服务场所实施现场检查；（二）调查、了解与涉嫌从事侵害消费者合法权益行为有关的情况；（三）查阅、复制有关的合同、发票、账簿以及其他有关资料；（四）对有根据认为危害消费者人身财产安全的商品依法予以查封或者扣押；（五）法律法规规定的其他行政措施。
连续编号分项核对·列举事项的分项归属
-/
def check_95bd2cc527c3_39 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门和其他有关部门在查处经营者涉嫌侵害消费者权益的违法行为时，可以依法行使下列职权：", .candidate, ["对涉嫌从事侵害消费者合法权益的生产、销售或者服务场所实施现场检查", "调查、了解与涉嫌从事侵害消费者合法权益行为有关的情况", "查阅、复制有关的合同、发票、账簿以及其他有关资料", "对有根据认为危害消费者人身财产安全的商品依法予以查封或者扣押", "法律法规规定的其他行政措施"]⟩
theorem rule_95bd2cc527c3_39 (e : Evidence) :
    confirmed check_95bd2cc527c3_39 e = true ↔ e.sameCase = true ∧ e.common check_95bd2cc527c3_39.head = .yes ∧
      (∃ s ∈ check_95bd2cc527c3_39.items, matched check_95bd2cc527c3_39 e s = true) ∧
      (requiresAll check_95bd2cc527c3_39.mode = true → ∀ s ∈ check_95bd2cc527c3_39.items, accounted check_95bd2cc527c3_39 e s = true) :=
  confirmed_iff check_95bd2cc527c3_39 e
set_option maxRecDepth 4096 in
example : tests check_95bd2cc527c3_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十三条（节选）　电力设施突发事件发生后，电力设施所有人、管理人应当立即启动本单位的电力设施突发事件应急预案，并采取下列措施：（一）消除危险源，控制事故扩大，确保群众人身安全；（二）对遭受破坏的电力设施进行抢修、排除障碍；（三）其他应急措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_1bdfdbe77caf_43 : Rule :=
  ⟨"电力设施突发事件发生后，电力设施所有人、管理人应当立即启动本单位的电力设施突发事件应急预案，并采取下列措施：", .duty, ["消除危险源，控制事故扩大，确保群众人身安全", "对遭受破坏的电力设施进行抢修、排除障碍", "其他应急措施"]⟩
theorem rule_1bdfdbe77caf_43 (e : Evidence) :
    confirmed check_1bdfdbe77caf_43 e = true ↔ e.sameCase = true ∧ e.common check_1bdfdbe77caf_43.head = .yes ∧
      (∃ s ∈ check_1bdfdbe77caf_43.items, matched check_1bdfdbe77caf_43 e s = true) ∧
      (requiresAll check_1bdfdbe77caf_43.mode = true → ∀ s ∈ check_1bdfdbe77caf_43.items, accounted check_1bdfdbe77caf_43 e s = true) :=
  confirmed_iff check_1bdfdbe77caf_43 e
set_option maxRecDepth 4096 in
example : tests check_1bdfdbe77caf_43 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第八条（节选）　采矿权申请人应持下列资料，到地质矿产管理部门办理采矿登记手续：（一）申请登记书和经地质矿产管理部门划定的矿区范围图；（二）与其申请开采的矿种和开采规模相适应的资金、技术、设备的证明文件；（三）经储量审批机构审批的矿产勘查报告；（四）矿山设计或者矿山建设项目可行性研究报告及立项等有关批准文件；（五）省地质矿产部门规定的其他资料。
连续编号分项核对·列举事项的分项归属
-/
def check_5816917c217b_8 : Rule :=
  ⟨"采矿权申请人应持下列资料，到地质矿产管理部门办理采矿登记手续：", .candidate, ["申请登记书和经地质矿产管理部门划定的矿区范围图", "与其申请开采的矿种和开采规模相适应的资金、技术、设备的证明文件", "经储量审批机构审批的矿产勘查报告", "矿山设计或者矿山建设项目可行性研究报告及立项等有关批准文件", "省地质矿产部门规定的其他资料"]⟩
theorem rule_5816917c217b_8 (e : Evidence) :
    confirmed check_5816917c217b_8 e = true ↔ e.sameCase = true ∧ e.common check_5816917c217b_8.head = .yes ∧
      (∃ s ∈ check_5816917c217b_8.items, matched check_5816917c217b_8 e s = true) ∧
      (requiresAll check_5816917c217b_8.mode = true → ∀ s ∈ check_5816917c217b_8.items, accounted check_5816917c217b_8 e s = true) :=
  confirmed_iff check_5816917c217b_8 e
set_option maxRecDepth 4096 in
example : tests check_5816917c217b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十条（节选）　信用主体的下列信息应当纳入公共信用信息目录：（一）公共管理和服务中反映信用主体基本情况的登记类信息；（二）行政许可、行政处罚、行政强制、行政确认、行政检查、行政征收、行政奖励、行政给付等行政行为中反映信用主体信用状况的信息；（三）拒不履行生效法律文书的信息；（四）群团组织在履行职责过程中产生或者掌握的信用主体受表彰奖励以及参加社会公益、志愿服务等信息；（五）其他依法应当纳入目录管理的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_6b9207781be9_10 : Rule :=
  ⟨"信用主体的下列信息应当纳入公共信用信息目录：", .candidate, ["公共管理和服务中反映信用主体基本情况的登记类信息", "行政许可、行政处罚、行政强制、行政确认、行政检查、行政征收、行政奖励、行政给付等行政行为中反映信用主体信用状况的信息", "拒不履行生效法律文书的信息", "群团组织在履行职责过程中产生或者掌握的信用主体受表彰奖励以及参加社会公益、志愿服务等信息", "其他依法应当纳入目录管理的信息"]⟩
theorem rule_6b9207781be9_10 (e : Evidence) :
    confirmed check_6b9207781be9_10 e = true ↔ e.sameCase = true ∧ e.common check_6b9207781be9_10.head = .yes ∧
      (∃ s ∈ check_6b9207781be9_10.items, matched check_6b9207781be9_10 e s = true) ∧
      (requiresAll check_6b9207781be9_10.mode = true → ∀ s ∈ check_6b9207781be9_10.items, accounted check_6b9207781be9_10 e s = true) :=
  confirmed_iff check_6b9207781be9_10 e
set_option maxRecDepth 4096 in
example : tests check_6b9207781be9_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三十三条（节选）　县级以上人民政府应当结合本地绿色建筑发展实际，将促进绿色建筑发展的资金纳入本级财政预算，重点用于鼓励和扶持下列活动：（一）绿色建筑集中示范、星级绿色建筑项目示范和超低能耗建筑示范，以及既有建筑绿色化改造示范；（二）可再生能源应用、绿色建材应用以及建筑垃圾资源化利用；（三）绿色建筑相关的新技术、新工艺、新材料、新设备的研究开发、推广应用和标准制定；（四）绿色建筑标识认定与管理、绿色建材标识认证；（五）绿色建筑政策法规、技术标准等宣传培训、人才培养和公共信息服务；（六）其他促进绿色建筑发展工作。
连续编号分项核对·列举事项的分项归属
-/
def check_eae75f59858a_33 : Rule :=
  ⟨"县级以上人民政府应当结合本地绿色建筑发展实际，将促进绿色建筑发展的资金纳入本级财政预算，重点用于鼓励和扶持下列活动：", .candidate, ["绿色建筑集中示范、星级绿色建筑项目示范和超低能耗建筑示范，以及既有建筑绿色化改造示范", "可再生能源应用、绿色建材应用以及建筑垃圾资源化利用", "绿色建筑相关的新技术、新工艺、新材料、新设备的研究开发、推广应用和标准制定", "绿色建筑标识认定与管理、绿色建材标识认证", "绿色建筑政策法规、技术标准等宣传培训、人才培养和公共信息服务", "其他促进绿色建筑发展工作"]⟩
theorem rule_eae75f59858a_33 (e : Evidence) :
    confirmed check_eae75f59858a_33 e = true ↔ e.sameCase = true ∧ e.common check_eae75f59858a_33.head = .yes ∧
      (∃ s ∈ check_eae75f59858a_33.items, matched check_eae75f59858a_33 e s = true) ∧
      (requiresAll check_eae75f59858a_33.mode = true → ∀ s ∈ check_eae75f59858a_33.items, accounted check_eae75f59858a_33 e s = true) :=
  confirmed_iff check_eae75f59858a_33 e
set_option maxRecDepth 4096 in
example : tests check_eae75f59858a_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十二条（节选）　对未在烈士陵园或者烈士集中安葬墓区安葬的零散烈士墓，县级以上人民政府退役军人工作主管部门征得英雄烈士遗属同意，就近迁移至烈士陵园或者烈士集中安葬墓区予以保护管理，但有下列情形之一的，可以实施就地保护：（一）属于不可移动文物；（二）已有保护单位或者管理单位，并发挥独特纪念教育功能；（三）英雄烈士遗属要求自行保护管理，且具备保护能力、履行保护管理责任；（四）其他不宜集中迁移保护的情形。
连续编号分项核对·择一事由的触发
-/
def check_ebb28f10c8a3_22 : Rule :=
  ⟨"对未在烈士陵园或者烈士集中安葬墓区安葬的零散烈士墓，县级以上人民政府退役军人工作主管部门征得英雄烈士遗属同意，就近迁移至烈士陵园或者烈士集中安葬墓区予以保护管理，但有下列情形之一的，可以实施就地保护：", .reason, ["属于不可移动文物", "已有保护单位或者管理单位，并发挥独特纪念教育功能", "英雄烈士遗属要求自行保护管理，且具备保护能力、履行保护管理责任", "其他不宜集中迁移保护的情形"]⟩
theorem rule_ebb28f10c8a3_22 (e : Evidence) :
    confirmed check_ebb28f10c8a3_22 e = true ↔ e.sameCase = true ∧ e.common check_ebb28f10c8a3_22.head = .yes ∧
      (∃ s ∈ check_ebb28f10c8a3_22.items, matched check_ebb28f10c8a3_22 e s = true) ∧
      (requiresAll check_ebb28f10c8a3_22.mode = true → ∀ s ∈ check_ebb28f10c8a3_22.items, accounted check_ebb28f10c8a3_22 e s = true) :=
  confirmed_iff check_ebb28f10c8a3_22 e
set_option maxRecDepth 4096 in
example : tests check_ebb28f10c8a3_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第三条（节选）　本条例所称行政事业性国有资产，是指行政单位、事业单位通过以下方式取得或者形成的资产：（一）使用财政资金形成的资产；（二）接受调拨或者划转、置换形成的资产；（三）接受捐赠并确认为国有的资产；（四）其他国有资产。
连续编号分项核对·列举事项的分项归属
-/
def check_c95021a4b8fc_3 : Rule :=
  ⟨"本条例所称行政事业性国有资产，是指行政单位、事业单位通过以下方式取得或者形成的资产：", .candidate, ["使用财政资金形成的资产", "接受调拨或者划转、置换形成的资产", "接受捐赠并确认为国有的资产", "其他国有资产"]⟩
theorem rule_c95021a4b8fc_3 (e : Evidence) :
    confirmed check_c95021a4b8fc_3 e = true ↔ e.sameCase = true ∧ e.common check_c95021a4b8fc_3.head = .yes ∧
      (∃ s ∈ check_c95021a4b8fc_3.items, matched check_c95021a4b8fc_3 e s = true) ∧
      (requiresAll check_c95021a4b8fc_3.mode = true → ∀ s ∈ check_c95021a4b8fc_3.items, accounted check_c95021a4b8fc_3 e s = true) :=
  confirmed_iff check_c95021a4b8fc_3 e
set_option maxRecDepth 4096 in
example : tests check_c95021a4b8fc_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十三条（节选）　各部门及其所属单位应当对下列国有资产及时予以报废、报损：（一）因技术原因确需淘汰或者无法维修、无维修价值的资产；（二）涉及盘亏、坏账以及非正常损失的资产；（三）已超过使用年限且无法满足现有工作需要的资产；（四）因自然灾害等不可抗力造成毁损、灭失的资产。
连续编号分项核对·列举事项的分项归属
-/
def check_c95021a4b8fc_23 : Rule :=
  ⟨"各部门及其所属单位应当对下列国有资产及时予以报废、报损：", .candidate, ["因技术原因确需淘汰或者无法维修、无维修价值的资产", "涉及盘亏、坏账以及非正常损失的资产", "已超过使用年限且无法满足现有工作需要的资产", "因自然灾害等不可抗力造成毁损、灭失的资产"]⟩
theorem rule_c95021a4b8fc_23 (e : Evidence) :
    confirmed check_c95021a4b8fc_23 e = true ↔ e.sameCase = true ∧ e.common check_c95021a4b8fc_23.head = .yes ∧
      (∃ s ∈ check_c95021a4b8fc_23.items, matched check_c95021a4b8fc_23 e s = true) ∧
      (requiresAll check_c95021a4b8fc_23.mode = true → ∀ s ∈ check_c95021a4b8fc_23.items, accounted check_c95021a4b8fc_23 e s = true) :=
  confirmed_iff check_c95021a4b8fc_23 e
set_option maxRecDepth 4096 in
example : tests check_c95021a4b8fc_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第九条（节选）　不得销售下列计量器具：（一）国家明令禁止使用或者淘汰的；（二）无检定合格印证、制造企业名称和地址的；（三）伪造或者冒用检定合格印证及制造企业名称和地址的；（四）以旧计量器具冒充新计量器具的；（五）可能危及人身、财产安全又无警示标志或者中文警示说明的。
连续编号分项核对·列举禁令的行为命中
-/
def check_419863ec2cee_9 : Rule :=
  ⟨"不得销售下列计量器具：", .prohibited, ["国家明令禁止使用或者淘汰的", "无检定合格印证、制造企业名称和地址的", "伪造或者冒用检定合格印证及制造企业名称和地址的", "以旧计量器具冒充新计量器具的", "可能危及人身、财产安全又无警示标志或者中文警示说明的"]⟩
theorem rule_419863ec2cee_9 (e : Evidence) :
    confirmed check_419863ec2cee_9 e = true ↔ e.sameCase = true ∧ e.common check_419863ec2cee_9.head = .yes ∧
      (∃ s ∈ check_419863ec2cee_9.items, matched check_419863ec2cee_9 e s = true) ∧
      (requiresAll check_419863ec2cee_9.mode = true → ∀ s ∈ check_419863ec2cee_9.items, accounted check_419863ec2cee_9 e s = true) :=
  confirmed_iff check_419863ec2cee_9 e
set_option maxRecDepth 4096 in
example : tests check_419863ec2cee_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十七条（节选）　铁路线路安全保护区的范围，从铁路线路路堤坡脚、路堑坡顶或者铁路桥梁（含铁路、道路两用桥，下同）外侧起向外的距离分别为：（一）城市市区高速铁路为10米，其他铁路为8米；（二）城市郊区居民居住区高速铁路为12米，其他铁路为10米；（三）村镇居民居住区高速铁路为15米，其他铁路为12米；（四）其他地区高速铁路为20米，其他铁路为15米。
连续编号分项核对·列举事项的分项归属
-/
def check_de1fa597a792_17 : Rule :=
  ⟨"铁路线路安全保护区的范围，从铁路线路路堤坡脚、路堑坡顶或者铁路桥梁（含铁路、道路两用桥，下同）外侧起向外的距离分别为：", .candidate, ["城市市区高速铁路为10米，其他铁路为8米", "城市郊区居民居住区高速铁路为12米，其他铁路为10米", "村镇居民居住区高速铁路为15米，其他铁路为12米", "其他地区高速铁路为20米，其他铁路为15米"]⟩
theorem rule_de1fa597a792_17 (e : Evidence) :
    confirmed check_de1fa597a792_17 e = true ↔ e.sameCase = true ∧ e.common check_de1fa597a792_17.head = .yes ∧
      (∃ s ∈ check_de1fa597a792_17.items, matched check_de1fa597a792_17 e s = true) ∧
      (requiresAll check_de1fa597a792_17.mode = true → ∀ s ∈ check_de1fa597a792_17.items, accounted check_de1fa597a792_17 e s = true) :=
  confirmed_iff check_de1fa597a792_17 e
set_option maxRecDepth 4096 in
example : tests check_de1fa597a792_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第五十二条（节选）　船舶污染防治主管部门和生态环境、住房和城乡建设、水行政、应急管理等部门应当加强与长江流域相关省（市）有关部门协商，共享以下信息：（一）船舶污染监测预警信息；（二）船舶污染物跨区域接收、转运、处置信息；（三）船舶污染事故处置信息；（四）船舶污染防治信用信息；（五）其他需要共享的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_5dcb054b2bcb_52 : Rule :=
  ⟨"船舶污染防治主管部门和生态环境、住房和城乡建设、水行政、应急管理等部门应当加强与长江流域相关省（市）有关部门协商，共享以下信息：", .candidate, ["船舶污染监测预警信息", "船舶污染物跨区域接收、转运、处置信息", "船舶污染事故处置信息", "船舶污染防治信用信息", "其他需要共享的信息"]⟩
theorem rule_5dcb054b2bcb_52 (e : Evidence) :
    confirmed check_5dcb054b2bcb_52 e = true ↔ e.sameCase = true ∧ e.common check_5dcb054b2bcb_52.head = .yes ∧
      (∃ s ∈ check_5dcb054b2bcb_52.items, matched check_5dcb054b2bcb_52 e s = true) ∧
      (requiresAll check_5dcb054b2bcb_52.mode = true → ∀ s ∈ check_5dcb054b2bcb_52.items, accounted check_5dcb054b2bcb_52 e s = true) :=
  confirmed_iff check_5dcb054b2bcb_52 e
set_option maxRecDepth 4096 in
example : tests check_5dcb054b2bcb_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十条（节选）　集体协商双方就下列多项或者某项内容进行平等协商，签订集体合同或者专项集体合同：（一）劳动报酬；（二）工作时间和休息休假；（三）社会保险、补充保险、住房公积金和福利；（四）劳动安全卫生；（五）女职工、未成年工特殊劳动保护以及残疾职工的保护、劳务派遣人员权益保护；（六）职业技能培训和职工文化生活；（七）劳动合同管理；（八）劳动纪律和职工奖惩、考核制度；（九）裁减人员的条件、程序和补偿标准；（十）集体合同期限；（十一）变更、解除与终止集体合同的条件和程序；（十二）集体合同争议的处理；（十三）违反集体合同的责任；（十四）双方需要协商的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a22c73038ed0_10 : Rule :=
  ⟨"集体协商双方就下列多项或者某项内容进行平等协商，签订集体合同或者专项集体合同：", .candidate, ["劳动报酬", "工作时间和休息休假", "社会保险、补充保险、住房公积金和福利", "劳动安全卫生", "女职工、未成年工特殊劳动保护以及残疾职工的保护、劳务派遣人员权益保护", "职业技能培训和职工文化生活", "劳动合同管理", "劳动纪律和职工奖惩、考核制度", "裁减人员的条件、程序和补偿标准", "集体合同期限", "变更、解除与终止集体合同的条件和程序", "集体合同争议的处理", "违反集体合同的责任", "双方需要协商的其他事项"]⟩
theorem rule_a22c73038ed0_10 (e : Evidence) :
    confirmed check_a22c73038ed0_10 e = true ↔ e.sameCase = true ∧ e.common check_a22c73038ed0_10.head = .yes ∧
      (∃ s ∈ check_a22c73038ed0_10.items, matched check_a22c73038ed0_10 e s = true) ∧
      (requiresAll check_a22c73038ed0_10.mode = true → ∀ s ∈ check_a22c73038ed0_10.items, accounted check_a22c73038ed0_10 e s = true) :=
  confirmed_iff check_a22c73038ed0_10 e
set_option maxRecDepth 4096 in
example : tests check_a22c73038ed0_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十三条（节选）　违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令其限期改正：（一）拒绝或者拖延另一方集体协商要求的；（二）不按规定程序进行集体协商、签订集体合同的；（三）不提供或者不按时、不如实提供集体协商和签订集体合同所需资料的；（四）集体协商中止期满，未恢复协商，签订集体合同；（五）用人单位对上级工会指导、帮助下级工会和职工进行集体协商和签订集体合同进行阻挠的；（六）不按规定报送集体合同文本及相关审查资料的；（七）不履行集体合同的；（八）用人单位无正当理由调整协商代表的工作岗位、免除其职务、降低其职级或者变更、解除其劳动合同，打击报复协商代表的。
连续编号分项核对·择一事由的触发
-/
def check_a22c73038ed0_43 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源和社会保障行政部门责令其限期改正：", .reason, ["拒绝或者拖延另一方集体协商要求的", "不按规定程序进行集体协商、签订集体合同的", "不提供或者不按时、不如实提供集体协商和签订集体合同所需资料的", "集体协商中止期满，未恢复协商，签订集体合同", "用人单位对上级工会指导、帮助下级工会和职工进行集体协商和签订集体合同进行阻挠的", "不按规定报送集体合同文本及相关审查资料的", "不履行集体合同的", "用人单位无正当理由调整协商代表的工作岗位、免除其职务、降低其职级或者变更、解除其劳动合同，打击报复协商代表的"]⟩
theorem rule_a22c73038ed0_43 (e : Evidence) :
    confirmed check_a22c73038ed0_43 e = true ↔ e.sameCase = true ∧ e.common check_a22c73038ed0_43.head = .yes ∧
      (∃ s ∈ check_a22c73038ed0_43.items, matched check_a22c73038ed0_43 e s = true) ∧
      (requiresAll check_a22c73038ed0_43.mode = true → ∀ s ∈ check_a22c73038ed0_43.items, accounted check_a22c73038ed0_43 e s = true) :=
  confirmed_iff check_a22c73038ed0_43 e
set_option maxRecDepth 4096 in
example : tests check_a22c73038ed0_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二条（节选）　本条例所称窃电行为，是指以非法占用电能为目的，故意采用下列方法不计量、少计量或者少计价的用电行为：（一）在电力企业或者其他单位、个人供用电的设施上擅自接线的；（二）绕越或者损坏用电计量装置的；（三）伪造或者非法开启用电计量装置的法定封印的；（四）致使用电计量装置不准或者失效的；（五）使用窃电装置的；（六）使用非法用电充值卡或者非法使用用电充值卡占用电能的；（七）实行两部制电价用户私自增加电力容量的；（八）非法改变用电计量装置的计量方法、标准的；（九）采用其他方法非法占用电能的。
连续编号分项核对·列举事项的分项归属
-/
def check_a86c08691218_2 : Rule :=
  ⟨"本条例所称窃电行为，是指以非法占用电能为目的，故意采用下列方法不计量、少计量或者少计价的用电行为：", .candidate, ["在电力企业或者其他单位、个人供用电的设施上擅自接线的", "绕越或者损坏用电计量装置的", "伪造或者非法开启用电计量装置的法定封印的", "致使用电计量装置不准或者失效的", "使用窃电装置的", "使用非法用电充值卡或者非法使用用电充值卡占用电能的", "实行两部制电价用户私自增加电力容量的", "非法改变用电计量装置的计量方法、标准的", "采用其他方法非法占用电能的"]⟩
theorem rule_a86c08691218_2 (e : Evidence) :
    confirmed check_a86c08691218_2 e = true ↔ e.sameCase = true ∧ e.common check_a86c08691218_2.head = .yes ∧
      (∃ s ∈ check_a86c08691218_2.items, matched check_a86c08691218_2 e s = true) ∧
      (requiresAll check_a86c08691218_2.mode = true → ∀ s ∈ check_a86c08691218_2.items, accounted check_a86c08691218_2 e s = true) :=
  confirmed_iff check_a86c08691218_2 e
set_option maxRecDepth 4096 in
example : tests check_a86c08691218_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第十八条（节选）　电力行政主管部门对涉嫌窃电行为的调查结束后，应当根据不同情况，分别依法作出下列处理：（一）窃电事实不能成立的，予以撤销；（二）对窃电事实清楚、证据确凿的，作出行政处罚决定，并向当事人送达行政处罚决定通知书；（三）窃电行为轻微，及时改正和承担供用电合同约定的责任或者依法可以不予行政处罚的，不予行政处罚；（四）涉及治安、刑事案件的，移送公安、司法机关处理；（五）发现生产、销售窃电装置的，分别移送质量技术监督部门、工商行政管理部门处理。
连续编号分项核对·列举事项的分项归属
-/
def check_a86c08691218_18 : Rule :=
  ⟨"电力行政主管部门对涉嫌窃电行为的调查结束后，应当根据不同情况，分别依法作出下列处理：", .candidate, ["窃电事实不能成立的，予以撤销", "对窃电事实清楚、证据确凿的，作出行政处罚决定，并向当事人送达行政处罚决定通知书", "窃电行为轻微，及时改正和承担供用电合同约定的责任或者依法可以不予行政处罚的，不予行政处罚", "涉及治安、刑事案件的，移送公安、司法机关处理", "发现生产、销售窃电装置的，分别移送质量技术监督部门、工商行政管理部门处理"]⟩
theorem rule_a86c08691218_18 (e : Evidence) :
    confirmed check_a86c08691218_18 e = true ↔ e.sameCase = true ∧ e.common check_a86c08691218_18.head = .yes ∧
      (∃ s ∈ check_a86c08691218_18.items, matched check_a86c08691218_18 e s = true) ∧
      (requiresAll check_a86c08691218_18.mode = true → ∀ s ∈ check_a86c08691218_18.items, accounted check_a86c08691218_18 e s = true) :=
  confirmed_iff check_a86c08691218_18 e
set_option maxRecDepth 4096 in
example : tests check_a86c08691218_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第二十条（节选）　神农架国家公园资源保护对象为：（一）自然资源，包括地质地貌奇观、北亚热带原始森林、常绿落叶阔叶混交林生态系统、泥炭藓湿地生态系统、北亚热带古老孓遗、以金丝猴和冷杉、珙桐为代表的珍稀濒危特有物种及其关键栖息地等核心资源；（二）人文资源，包括神农炎帝文化、川鄂古盐道、南方哺乳动物群化石、远古人类旧石器遗址以及汉民族神话史诗等；（三）其他需要保护的资源。
连续编号分项核对·列举事项的分项归属
-/
def check_c51764d30e3d_20 : Rule :=
  ⟨"神农架国家公园资源保护对象为：", .candidate, ["自然资源，包括地质地貌奇观、北亚热带原始森林、常绿落叶阔叶混交林生态系统、泥炭藓湿地生态系统、北亚热带古老孓遗、以金丝猴和冷杉、珙桐为代表的珍稀濒危特有物种及其关键栖息地等核心资源", "人文资源，包括神农炎帝文化、川鄂古盐道、南方哺乳动物群化石、远古人类旧石器遗址以及汉民族神话史诗等", "其他需要保护的资源"]⟩
theorem rule_c51764d30e3d_20 (e : Evidence) :
    confirmed check_c51764d30e3d_20 e = true ↔ e.sameCase = true ∧ e.common check_c51764d30e3d_20.head = .yes ∧
      (∃ s ∈ check_c51764d30e3d_20.items, matched check_c51764d30e3d_20 e s = true) ∧
      (requiresAll check_c51764d30e3d_20.mode = true → ∀ s ∈ check_c51764d30e3d_20.items, accounted check_c51764d30e3d_20 e s = true) :=
  confirmed_iff check_c51764d30e3d_20 e
set_option maxRecDepth 4096 in
example : tests check_c51764d30e3d_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
