import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第九条（节选）　县级以上人民政府应当将中医医疗机构建设纳入医疗机构设置规划，根据国家和本省中医医疗机构设置标准，按照下列规定建立完善中医医疗服务体系：（一）县级以上行政区域应当举办规模适宜的中医医疗机构，不具备举办中医医疗机构条件的地区，应当加强综合医院中医药科室建设；（二）政府举办的综合医院、妇幼保健机构和有条件的专科医院，应当设置中医药科室；（三）乡镇卫生院和社区卫生服务中心，应当根据区域医疗服务需要和人员技术力量设置中医药综合服务区，提供中医药服务；（四）社区卫生服务站、村卫生室应当提供常用中成药等中医药服务。
连续编号分项核对·列举事项的分项归属
-/
def check_2856aecad94c_9 : Rule :=
  ⟨"县级以上人民政府应当将中医医疗机构建设纳入医疗机构设置规划，根据国家和本省中医医疗机构设置标准，按照下列规定建立完善中医医疗服务体系：", .candidate, ["县级以上行政区域应当举办规模适宜的中医医疗机构，不具备举办中医医疗机构条件的地区，应当加强综合医院中医药科室建设", "政府举办的综合医院、妇幼保健机构和有条件的专科医院，应当设置中医药科室", "乡镇卫生院和社区卫生服务中心，应当根据区域医疗服务需要和人员技术力量设置中医药综合服务区，提供中医药服务", "社区卫生服务站、村卫生室应当提供常用中成药等中医药服务"]⟩
theorem rule_2856aecad94c_9 (e : Evidence) :
    confirmed check_2856aecad94c_9 e = true ↔ e.sameCase = true ∧ e.common check_2856aecad94c_9.head = .yes ∧
      (∃ s ∈ check_2856aecad94c_9.items, matched check_2856aecad94c_9 e s = true) ∧
      (requiresAll check_2856aecad94c_9.mode = true → ∀ s ∈ check_2856aecad94c_9.items, accounted check_2856aecad94c_9 e s = true) :=
  confirmed_iff check_2856aecad94c_9 e
set_option maxRecDepth 4096 in
example : tests check_2856aecad94c_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第六条（节选）　常委会组成人员不能出席常委会会议需请假的，按下列程序办理请假手续：（一）常委会主任会议成员不能出席会议的，按照省委有关请销假制度办理请假手续；（二）常委会委员不能出席会议的，应当提前三日向常委会办公厅提出，报常委会主任或者主持日常工作的副主任批准；（三）会议期间，临时因特殊原因不能参加全体会议、联组会议、分组会议或者专题讲座需请假一天及一天以上的，应当提前一日向常委会办公厅提出，报常委会主持日常工作的副主任批准；分组会议需请假半天及半天以内的，向本组召集人提出。
连续编号分项核对·列举事项的分项归属
-/
def check_9617f1cc44be_6 : Rule :=
  ⟨"常委会组成人员不能出席常委会会议需请假的，按下列程序办理请假手续：", .candidate, ["常委会主任会议成员不能出席会议的，按照省委有关请销假制度办理请假手续", "常委会委员不能出席会议的，应当提前三日向常委会办公厅提出，报常委会主任或者主持日常工作的副主任批准", "会议期间，临时因特殊原因不能参加全体会议、联组会议、分组会议或者专题讲座需请假一天及一天以上的，应当提前一日向常委会办公厅提出，报常委会主持日常工作的副主任批准；分组会议需请假半天及半天以内的，向本组召集人提出"]⟩
theorem rule_9617f1cc44be_6 (e : Evidence) :
    confirmed check_9617f1cc44be_6 e = true ↔ e.sameCase = true ∧ e.common check_9617f1cc44be_6.head = .yes ∧
      (∃ s ∈ check_9617f1cc44be_6.items, matched check_9617f1cc44be_6 e s = true) ∧
      (requiresAll check_9617f1cc44be_6.mode = true → ∀ s ∈ check_9617f1cc44be_6.items, accounted check_9617f1cc44be_6 e s = true) :=
  confirmed_iff check_9617f1cc44be_6 e
set_option maxRecDepth 4096 in
example : tests check_9617f1cc44be_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十九条（节选）　省人大常委会在审议省人民政府关于国有资产管理情况报告时，应侧重以下方面：（一）贯彻落实中央和省委有关国有资产重大决策部署和方针政策情况；（二）有关法律法规的实施情况；（三）省人大常委会有关审议意见和决议落实情况；（四）完善国有资产管理体制，落实中央和省委有关国有资产和国有企业改革情况；（五）国有资本服务全省经济社会发展目标，提供公共服务、发展重要前瞻性战略性产业、支撑科技进步、保障国家安全等情况；（六）国有资本保值增值情况，防止国有资产流失制度的建立和完善，国有企业兼并重组、破产清算等国有资产处置以及国有资产收益分配情况；（七）保护和改善生态环境、推进绿色发展和生态文明建设情况；（八）有关审计查出问题整改情况；（九）有关国有资产的重要变化和主要原因;（十）社会普遍关注的有关国有资产热点难点问题的研究解决情况；（十一）其他与国有资产管理有关的重要情况。
连续编号分项核对·列举事项的分项归属
-/
def check_cf03917619ca_19 : Rule :=
  ⟨"省人大常委会在审议省人民政府关于国有资产管理情况报告时，应侧重以下方面：", .candidate, ["贯彻落实中央和省委有关国有资产重大决策部署和方针政策情况", "有关法律法规的实施情况", "省人大常委会有关审议意见和决议落实情况", "完善国有资产管理体制，落实中央和省委有关国有资产和国有企业改革情况", "国有资本服务全省经济社会发展目标，提供公共服务、发展重要前瞻性战略性产业、支撑科技进步、保障国家安全等情况", "国有资本保值增值情况，防止国有资产流失制度的建立和完善，国有企业兼并重组、破产清算等国有资产处置以及国有资产收益分配情况", "保护和改善生态环境、推进绿色发展和生态文明建设情况", "有关审计查出问题整改情况", "有关国有资产的重要变化和主要原因", "社会普遍关注的有关国有资产热点难点问题的研究解决情况", "其他与国有资产管理有关的重要情况"]⟩
theorem rule_cf03917619ca_19 (e : Evidence) :
    confirmed check_cf03917619ca_19 e = true ↔ e.sameCase = true ∧ e.common check_cf03917619ca_19.head = .yes ∧
      (∃ s ∈ check_cf03917619ca_19.items, matched check_cf03917619ca_19 e s = true) ∧
      (requiresAll check_cf03917619ca_19.mode = true → ∀ s ∈ check_cf03917619ca_19.items, accounted check_cf03917619ca_19 e s = true) :=
  confirmed_iff check_cf03917619ca_19 e
set_option maxRecDepth 4096 in
example : tests check_cf03917619ca_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十二条（节选）　乡、民族乡、镇、街道人民调解委员会委员由下列人员担任：（一）本乡、民族乡、镇、街道辖区内的村（牧）民委员会、居民委员会、企业、事业单位设立的人民调解委员会主任；（二）本乡、民族乡、镇、街道的司法助理员；（三）在本乡、民族乡、镇、街道辖区内居住的具有一定法律知识、热心人民调解工作的社会志愿人员。
连续编号分项核对·列举事项的分项归属
-/
def check_b40bb51e2733_12 : Rule :=
  ⟨"乡、民族乡、镇、街道人民调解委员会委员由下列人员担任：", .candidate, ["本乡、民族乡、镇、街道辖区内的村（牧）民委员会、居民委员会、企业、事业单位设立的人民调解委员会主任", "本乡、民族乡、镇、街道的司法助理员", "在本乡、民族乡、镇、街道辖区内居住的具有一定法律知识、热心人民调解工作的社会志愿人员"]⟩
theorem rule_b40bb51e2733_12 (e : Evidence) :
    confirmed check_b40bb51e2733_12 e = true ↔ e.sameCase = true ∧ e.common check_b40bb51e2733_12.head = .yes ∧
      (∃ s ∈ check_b40bb51e2733_12.items, matched check_b40bb51e2733_12 e s = true) ∧
      (requiresAll check_b40bb51e2733_12.mode = true → ∀ s ∈ check_b40bb51e2733_12.items, accounted check_b40bb51e2733_12 e s = true) :=
  confirmed_iff check_b40bb51e2733_12 e
set_option maxRecDepth 4096 in
example : tests check_b40bb51e2733_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十九条（节选）　人民调解委员会不得受理调解下列纠纷：（一）人民法院、公安机关或者其他有关行政机关已经受理或者解决的；（二）涉嫌犯罪或者应当给予治安处罚的；（三）经国家公证机构公证的法律事实和法律行为，因当事人要求变更、撤销等引起的纠纷；（四）法律、法规规定只能由专门机关管辖处理的，或者法律、法规禁止采用人民调解方式解决的。
连续编号分项核对·列举禁令的行为命中
-/
def check_b40bb51e2733_19 : Rule :=
  ⟨"人民调解委员会不得受理调解下列纠纷：", .prohibited, ["人民法院、公安机关或者其他有关行政机关已经受理或者解决的", "涉嫌犯罪或者应当给予治安处罚的", "经国家公证机构公证的法律事实和法律行为，因当事人要求变更、撤销等引起的纠纷", "法律、法规规定只能由专门机关管辖处理的，或者法律、法规禁止采用人民调解方式解决的"]⟩
theorem rule_b40bb51e2733_19 (e : Evidence) :
    confirmed check_b40bb51e2733_19 e = true ↔ e.sameCase = true ∧ e.common check_b40bb51e2733_19.head = .yes ∧
      (∃ s ∈ check_b40bb51e2733_19.items, matched check_b40bb51e2733_19 e s = true) ∧
      (requiresAll check_b40bb51e2733_19.mode = true → ∀ s ∈ check_b40bb51e2733_19.items, accounted check_b40bb51e2733_19 e s = true) :=
  confirmed_iff check_b40bb51e2733_19 e
set_option maxRecDepth 4096 in
example : tests check_b40bb51e2733_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十二条（节选）　职工方和企业方协商确定工资等事项，应当以下列因素作为协商依据：（一）省人民政府有关部门发布的工资指导线及人力资源市场工资指导价位；（二）本地区城镇居民消费价格指数；（三）本地区同行业职工平均工资水平及增长幅度；（四）本企业上年度职工平均工资水平；（五）本企业劳动生产率和经济效益；（六）其他与工资集体协商有关的因素。
连续编号分项核对·列举事项的分项归属
-/
def check_2e4dd505878b_22 : Rule :=
  ⟨"职工方和企业方协商确定工资等事项，应当以下列因素作为协商依据：", .candidate, ["省人民政府有关部门发布的工资指导线及人力资源市场工资指导价位", "本地区城镇居民消费价格指数", "本地区同行业职工平均工资水平及增长幅度", "本企业上年度职工平均工资水平", "本企业劳动生产率和经济效益", "其他与工资集体协商有关的因素"]⟩
theorem rule_2e4dd505878b_22 (e : Evidence) :
    confirmed check_2e4dd505878b_22 e = true ↔ e.sameCase = true ∧ e.common check_2e4dd505878b_22.head = .yes ∧
      (∃ s ∈ check_2e4dd505878b_22.items, matched check_2e4dd505878b_22 e s = true) ∧
      (requiresAll check_2e4dd505878b_22.mode = true → ∀ s ∈ check_2e4dd505878b_22.items, accounted check_2e4dd505878b_22 e s = true) :=
  confirmed_iff check_2e4dd505878b_22 e
set_option maxRecDepth 4096 in
example : tests check_2e4dd505878b_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十条（节选）　企业应当向职工公开下列事项，接受职工的民主监督：（一）企业章程和有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项；（二）集体合同草案和履行、变更、终止集体合同的情况；（三）按照国家有关规定提取职工福利费、依法缴纳社会保险费、企业年金和住房公积金使用方案或者支付情况；（四）职业危害及劳动安全卫生防护措施、职业病防治情况以及安全事故处理结果；（五）职工教育经费提取使用和职工培训计划及其执行情况；（六）依据企业规章制度处罚处分职工、单方解除劳动合同情况以及裁员方案和结果；（七）选举职工代表、职工董事、职工监事，评选劳动模范和优秀职工的条件、程序、名额和结果；（八）法律、法规和企业章程规定的其他事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_33061315807e_30 : Rule :=
  ⟨"企业应当向职工公开下列事项，接受职工的民主监督：", .duty, ["企业章程和有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项", "集体合同草案和履行、变更、终止集体合同的情况", "按照国家有关规定提取职工福利费、依法缴纳社会保险费、企业年金和住房公积金使用方案或者支付情况", "职业危害及劳动安全卫生防护措施、职业病防治情况以及安全事故处理结果", "职工教育经费提取使用和职工培训计划及其执行情况", "依据企业规章制度处罚处分职工、单方解除劳动合同情况以及裁员方案和结果", "选举职工代表、职工董事、职工监事，评选劳动模范和优秀职工的条件、程序、名额和结果", "法律、法规和企业章程规定的其他事项"]⟩
theorem rule_33061315807e_30 (e : Evidence) :
    confirmed check_33061315807e_30 e = true ↔ e.sameCase = true ∧ e.common check_33061315807e_30.head = .yes ∧
      (∃ s ∈ check_33061315807e_30.items, matched check_33061315807e_30 e s = true) ∧
      (requiresAll check_33061315807e_30.mode = true → ∀ s ∈ check_33061315807e_30.items, accounted check_33061315807e_30 e s = true) :=
  confirmed_iff check_33061315807e_30 e
set_option maxRecDepth 4096 in
example : tests check_33061315807e_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第十一条（节选）　县级以上人民政府应当通过政府采购、财政后补助、发布产业技术指导目录、示范推广等方式，对下列科技项目的技术开发、成果引进和转化予以支持：（一）能够明显提高产业技术水平、经济效益或者形成推动高质量发展的新能源、新材料以及生物、节能环保、大数据等新产业的；（二）能够明显提高国家安全能力和公共安全水平的；（三）能够合理开发和利用资源、节约能源、降低消耗以及提高生态环境保护、污染防治、应对气候变化和防灾减灾能力的；（四）能够改善民生和提高公共健康水平的；（五）能够促进现代农牧业或者农村牧区经济发展的；（六）能够加快偏远地区、贫困地区经济社会发展的。
连续编号分项核对·列举事项的分项归属
-/
def check_ea0b539ec18d_11 : Rule :=
  ⟨"县级以上人民政府应当通过政府采购、财政后补助、发布产业技术指导目录、示范推广等方式，对下列科技项目的技术开发、成果引进和转化予以支持：", .candidate, ["能够明显提高产业技术水平、经济效益或者形成推动高质量发展的新能源、新材料以及生物、节能环保、大数据等新产业的", "能够明显提高国家安全能力和公共安全水平的", "能够合理开发和利用资源、节约能源、降低消耗以及提高生态环境保护、污染防治、应对气候变化和防灾减灾能力的", "能够改善民生和提高公共健康水平的", "能够促进现代农牧业或者农村牧区经济发展的", "能够加快偏远地区、贫困地区经济社会发展的"]⟩
theorem rule_ea0b539ec18d_11 (e : Evidence) :
    confirmed check_ea0b539ec18d_11 e = true ↔ e.sameCase = true ∧ e.common check_ea0b539ec18d_11.head = .yes ∧
      (∃ s ∈ check_ea0b539ec18d_11.items, matched check_ea0b539ec18d_11 e s = true) ∧
      (requiresAll check_ea0b539ec18d_11.mode = true → ∀ s ∈ check_ea0b539ec18d_11.items, accounted check_ea0b539ec18d_11 e s = true) :=
  confirmed_iff check_ea0b539ec18d_11 e
set_option maxRecDepth 4096 in
example : tests check_ea0b539ec18d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十五条（节选）　对信用状况良好的信息主体采取下列激励措施：（一）在行政管理和公共服务过程中，实施绿色通道、容缺受理等便利化措施；（二）在实施财政性资金和项目支持、招商引资配套优惠政策等各类扶持政策中，列为优先选择对象；（三）在公共资源交易中，提升信用等级；（四）在公共信用信息平台或者相关媒体上进行宣传推介；（五）在日常监管中减少检查频次；（六）优先推荐表彰、奖励；（七）在融资授信、利率费率、还款方式等方面给予优惠或者便利；（八）法律法规以及国家和本省有关规定确定的其他激励措施。
连续编号分项核对·列举事项的分项归属
-/
def check_5798ff94b3e4_25 : Rule :=
  ⟨"对信用状况良好的信息主体采取下列激励措施：", .candidate, ["在行政管理和公共服务过程中，实施绿色通道、容缺受理等便利化措施", "在实施财政性资金和项目支持、招商引资配套优惠政策等各类扶持政策中，列为优先选择对象", "在公共资源交易中，提升信用等级", "在公共信用信息平台或者相关媒体上进行宣传推介", "在日常监管中减少检查频次", "优先推荐表彰、奖励", "在融资授信、利率费率、还款方式等方面给予优惠或者便利", "法律法规以及国家和本省有关规定确定的其他激励措施"]⟩
theorem rule_5798ff94b3e4_25 (e : Evidence) :
    confirmed check_5798ff94b3e4_25 e = true ↔ e.sameCase = true ∧ e.common check_5798ff94b3e4_25.head = .yes ∧
      (∃ s ∈ check_5798ff94b3e4_25.items, matched check_5798ff94b3e4_25 e s = true) ∧
      (requiresAll check_5798ff94b3e4_25.mode = true → ∀ s ∈ check_5798ff94b3e4_25.items, accounted check_5798ff94b3e4_25 e s = true) :=
  confirmed_iff check_5798ff94b3e4_25 e
set_option maxRecDepth 4096 in
example : tests check_5798ff94b3e4_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第十四条（节选）　符合下列条件之一的人员应聘辅警时，同等条件下优先聘用：（一）烈士遗属和因公牺牲的军人、人民警察、辅警的遗属；（二）退役军人、退出国家综合性消防救援队伍的救援人员；（三）见义勇为人员；（四）国家和本省规定的其他优先聘用情形。
连续编号分项核对·择一事由的触发
-/
def check_8259e09b21f0_14 : Rule :=
  ⟨"符合下列条件之一的人员应聘辅警时，同等条件下优先聘用：", .reason, ["烈士遗属和因公牺牲的军人、人民警察、辅警的遗属", "退役军人、退出国家综合性消防救援队伍的救援人员", "见义勇为人员", "国家和本省规定的其他优先聘用情形"]⟩
theorem rule_8259e09b21f0_14 (e : Evidence) :
    confirmed check_8259e09b21f0_14 e = true ↔ e.sameCase = true ∧ e.common check_8259e09b21f0_14.head = .yes ∧
      (∃ s ∈ check_8259e09b21f0_14.items, matched check_8259e09b21f0_14 e s = true) ∧
      (requiresAll check_8259e09b21f0_14.mode = true → ∀ s ∈ check_8259e09b21f0_14.items, accounted check_8259e09b21f0_14 e s = true) :=
  confirmed_iff check_8259e09b21f0_14 e
set_option maxRecDepth 4096 in
example : tests check_8259e09b21f0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第二十一条（节选）　辅警享有下列权利：（一）获得履行职责必要的工作条件和劳动安全、卫生保护等职业保障；（二）依法获得薪酬，享受社会保障和福利待遇；（三）享受带薪年休假、产假、婚丧假等休息休假；（四）参加理论知识和业务技能培训；（五）对公安机关的工作提出意见建议；（六）依法对侵害自身合法权益的行为提出申诉和控告；（七）法律法规规定和劳动合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_8259e09b21f0_21 : Rule :=
  ⟨"辅警享有下列权利：", .candidate, ["获得履行职责必要的工作条件和劳动安全、卫生保护等职业保障", "依法获得薪酬，享受社会保障和福利待遇", "享受带薪年休假、产假、婚丧假等休息休假", "参加理论知识和业务技能培训", "对公安机关的工作提出意见建议", "依法对侵害自身合法权益的行为提出申诉和控告", "法律法规规定和劳动合同约定的其他权利"]⟩
theorem rule_8259e09b21f0_21 (e : Evidence) :
    confirmed check_8259e09b21f0_21 e = true ↔ e.sameCase = true ∧ e.common check_8259e09b21f0_21.head = .yes ∧
      (∃ s ∈ check_8259e09b21f0_21.items, matched check_8259e09b21f0_21 e s = true) ∧
      (requiresAll check_8259e09b21f0_21.mode = true → ∀ s ∈ check_8259e09b21f0_21.items, accounted check_8259e09b21f0_21 e s = true) :=
  confirmed_iff check_8259e09b21f0_21 e
set_option maxRecDepth 4096 in
example : tests check_8259e09b21f0_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十九条（节选）　交通运输主管部门及其所属的交通运输综合行政执法机构发现有下列影响公路通行情形的，应当设置明显警示标志，并通知公路养护单位处理：（一）公路坍塌、坑槽、隆起、桥涵断裂；（二）公路上有难以清除的障碍物或者污染物；（三）交通事故导致公路路产损毁；（四）其他影响公路通行的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_15f3f914075c_19 : Rule :=
  ⟨"交通运输主管部门及其所属的交通运输综合行政执法机构发现有下列影响公路通行情形的，应当设置明显警示标志，并通知公路养护单位处理：", .candidate, ["公路坍塌、坑槽、隆起、桥涵断裂", "公路上有难以清除的障碍物或者污染物", "交通事故导致公路路产损毁", "其他影响公路通行的情形"]⟩
theorem rule_15f3f914075c_19 (e : Evidence) :
    confirmed check_15f3f914075c_19 e = true ↔ e.sameCase = true ∧ e.common check_15f3f914075c_19.head = .yes ∧
      (∃ s ∈ check_15f3f914075c_19.items, matched check_15f3f914075c_19 e s = true) ∧
      (requiresAll check_15f3f914075c_19.mode = true → ∀ s ∈ check_15f3f914075c_19.items, accounted check_15f3f914075c_19 e s = true) :=
  confirmed_iff check_15f3f914075c_19 e
set_option maxRecDepth 4096 in
example : tests check_15f3f914075c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十八条（节选）　制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_b29b9a103b77_38 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_b29b9a103b77_38 (e : Evidence) :
    confirmed check_b29b9a103b77_38 e = true ↔ e.sameCase = true ∧ e.common check_b29b9a103b77_38.head = .yes ∧
      (∃ s ∈ check_b29b9a103b77_38.items, matched check_b29b9a103b77_38 e s = true) ∧
      (requiresAll check_b29b9a103b77_38.mode = true → ∀ s ∈ check_b29b9a103b77_38.items, accounted check_b29b9a103b77_38 e s = true) :=
  confirmed_iff check_b29b9a103b77_38 e
set_option maxRecDepth 4096 in
example : tests check_b29b9a103b77_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十四条（节选）　下列房地产不得转让：（一）未依法登记取得房地产权证书的；（二）共有房地产未经其他共有人书面同意的；（三）依法被查封或者以其他形式限制房地产权利的；（四）房地产权属有争议的；（五）依法收回国有土地使用权的；（六）依法列入拆迁范围的；（七）法律、法规规定禁止转让的其他房地产。
连续编号分项核对·列举禁令的行为命中
-/
def check_fbe7b8f32a14_14 : Rule :=
  ⟨"下列房地产不得转让：", .prohibited, ["未依法登记取得房地产权证书的", "共有房地产未经其他共有人书面同意的", "依法被查封或者以其他形式限制房地产权利的", "房地产权属有争议的", "依法收回国有土地使用权的", "依法列入拆迁范围的", "法律、法规规定禁止转让的其他房地产"]⟩
theorem rule_fbe7b8f32a14_14 (e : Evidence) :
    confirmed check_fbe7b8f32a14_14 e = true ↔ e.sameCase = true ∧ e.common check_fbe7b8f32a14_14.head = .yes ∧
      (∃ s ∈ check_fbe7b8f32a14_14.items, matched check_fbe7b8f32a14_14 e s = true) ∧
      (requiresAll check_fbe7b8f32a14_14.mode = true → ∀ s ∈ check_fbe7b8f32a14_14.items, accounted check_fbe7b8f32a14_14 e s = true) :=
  confirmed_iff check_fbe7b8f32a14_14 e
set_option maxRecDepth 4096 in
example : tests check_fbe7b8f32a14_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十四条（节选）　下列房屋不得出租：（一）未依法取得房屋、土地所有权证的；（二）房屋所有权、土地使用权不明或者有争议的；（三）依法查封或者以其他形式限制房地产权利的；（四）经鉴定不符合安全标准的；（五）属于违法建筑的；（六）共有房屋，未取得其他共有人同意的；（七）已抵押，但未经抵押权人同意的；（八）法律、法规规定禁止出租的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_fbe7b8f32a14_24 : Rule :=
  ⟨"下列房屋不得出租：", .prohibited, ["未依法取得房屋、土地所有权证的", "房屋所有权、土地使用权不明或者有争议的", "依法查封或者以其他形式限制房地产权利的", "经鉴定不符合安全标准的", "属于违法建筑的", "共有房屋，未取得其他共有人同意的", "已抵押，但未经抵押权人同意的", "法律、法规规定禁止出租的其他情形"]⟩
theorem rule_fbe7b8f32a14_24 (e : Evidence) :
    confirmed check_fbe7b8f32a14_24 e = true ↔ e.sameCase = true ∧ e.common check_fbe7b8f32a14_24.head = .yes ∧
      (∃ s ∈ check_fbe7b8f32a14_24.items, matched check_fbe7b8f32a14_24 e s = true) ∧
      (requiresAll check_fbe7b8f32a14_24.mode = true → ∀ s ∈ check_fbe7b8f32a14_24.items, accounted check_fbe7b8f32a14_24 e s = true) :=
  confirmed_iff check_fbe7b8f32a14_24 e
set_option maxRecDepth 4096 in
example : tests check_fbe7b8f32a14_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第三十条（节选）　宗教活动场所管理组织应当履行下列职责:（一）教育引导宗教教职人员和信教公民遵守法律、法规、规章和政策，维护国家统一、民族团结、宗教和睦，抵制非法传教；（二）依据有关法律、法规和规章制度，建立健全教务、人员、财务、资产、会计、治安、消防、公共卫生、食品安全、生态保护、文物及非物质文化遗产保护、防震减灾等管理制度并组织实施；（三）安排、处理本场所的宗教活动和日常事务；（四）定期公布财务账目;（五）维护本场所的合法权益和正常秩序。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f3c20823b84a_30 : Rule :=
  ⟨"宗教活动场所管理组织应当履行下列职责:", .role, ["教育引导宗教教职人员和信教公民遵守法律、法规、规章和政策，维护国家统一、民族团结、宗教和睦，抵制非法传教", "依据有关法律、法规和规章制度，建立健全教务、人员、财务、资产、会计、治安、消防、公共卫生、食品安全、生态保护、文物及非物质文化遗产保护、防震减灾等管理制度并组织实施", "安排、处理本场所的宗教活动和日常事务", "定期公布财务账目", "维护本场所的合法权益和正常秩序"]⟩
theorem rule_f3c20823b84a_30 (e : Evidence) :
    confirmed check_f3c20823b84a_30 e = true ↔ e.sameCase = true ∧ e.common check_f3c20823b84a_30.head = .yes ∧
      (∃ s ∈ check_f3c20823b84a_30.items, matched check_f3c20823b84a_30 e s = true) ∧
      (requiresAll check_f3c20823b84a_30.mode = true → ∀ s ∈ check_f3c20823b84a_30.items, accounted check_f3c20823b84a_30 e s = true) :=
  confirmed_iff check_f3c20823b84a_30 e
set_option maxRecDepth 4096 in
example : tests check_f3c20823b84a_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十八条（节选）　具体规定如下：（一）机关、团体和企业事业组织的职工、在校学生在划定的选区登记，城镇居民在户口所在地选区登记，农、牧民在居住地所在选区登记；（二）临时来本地或者临时到外地劳动、学习、工作的人员，在原工作单位或者户籍所在地选区登记；（三）选民实际上已经迁居外地但是没有转出户口的，可以发给选民资格证明，经现居住地同意后在现居住地的选区登记；（四）从外地来本地长期居住，但是没有本地正式户口，又不能回原居住地参加选举的，取得选民资格证明后，在现居住地选区登记。
连续编号分项核对·列举事项的分项归属
-/
def check_3f133be2ef77_28 : Rule :=
  ⟨"具体规定如下：", .candidate, ["机关、团体和企业事业组织的职工、在校学生在划定的选区登记，城镇居民在户口所在地选区登记，农、牧民在居住地所在选区登记", "临时来本地或者临时到外地劳动、学习、工作的人员，在原工作单位或者户籍所在地选区登记", "选民实际上已经迁居外地但是没有转出户口的，可以发给选民资格证明，经现居住地同意后在现居住地的选区登记", "从外地来本地长期居住，但是没有本地正式户口，又不能回原居住地参加选举的，取得选民资格证明后，在现居住地选区登记"]⟩
theorem rule_3f133be2ef77_28 (e : Evidence) :
    confirmed check_3f133be2ef77_28 e = true ↔ e.sameCase = true ∧ e.common check_3f133be2ef77_28.head = .yes ∧
      (∃ s ∈ check_3f133be2ef77_28.items, matched check_3f133be2ef77_28 e s = true) ∧
      (requiresAll check_3f133be2ef77_28.mode = true → ∀ s ∈ check_3f133be2ef77_28.items, accounted check_3f133be2ef77_28 e s = true) :=
  confirmed_iff check_3f133be2ef77_28 e
set_option maxRecDepth 4096 in
example : tests check_3f133be2ef77_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十七条（节选）　常务委员会通过下列方式向本级人民代表大会代表通报本办法第五十六条规定的有关事项：（一）常务委员会公报；（二）专门信函或者电子邮件；（三）召开通报会；（四）委托下一级常务委员会通报；（五）其他适当方式。
连续编号分项核对·列举事项的分项归属
-/
def check_29cdf146ee94_57 : Rule :=
  ⟨"常务委员会通过下列方式向本级人民代表大会代表通报本办法第五十六条规定的有关事项：", .candidate, ["常务委员会公报", "专门信函或者电子邮件", "召开通报会", "委托下一级常务委员会通报", "其他适当方式"]⟩
theorem rule_29cdf146ee94_57 (e : Evidence) :
    confirmed check_29cdf146ee94_57 e = true ↔ e.sameCase = true ∧ e.common check_29cdf146ee94_57.head = .yes ∧
      (∃ s ∈ check_29cdf146ee94_57.items, matched check_29cdf146ee94_57 e s = true) ∧
      (requiresAll check_29cdf146ee94_57.mode = true → ∀ s ∈ check_29cdf146ee94_57.items, accounted check_29cdf146ee94_57 e s = true) :=
  confirmed_iff check_29cdf146ee94_57 e
set_option maxRecDepth 4096 in
example : tests check_29cdf146ee94_57 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十五条（节选）　城乡规划确定的下列公共服务、社会公益设施和生态环境保护用地，禁止擅自改变用途：（一）铁路、公路、机场、道路、广场；（二）管道设施、电站、输配电设施、输电线路走廊、通信设施、广播电视设施；（三）绿地、林地、湿地、河道、湖泊、水库、水源地、自然保护区、风景名胜区；（四）文物古迹；（五）消防、防汛、防震减灾通道；（六）垃圾填埋场及焚烧厂、污水处理厂、医疗废弃物处理厂、危险废弃物处理厂、危险品仓库；（七）学校、医院、福利院、博物馆、图书馆、体育馆（场）；（八）法律、法规规定其他不得擅自改变用途的用地。
连续编号分项核对·列举禁令的行为命中
-/
def check_06da40a84176_25 : Rule :=
  ⟨"城乡规划确定的下列公共服务、社会公益设施和生态环境保护用地，禁止擅自改变用途：", .prohibited, ["铁路、公路、机场、道路、广场", "管道设施、电站、输配电设施、输电线路走廊、通信设施、广播电视设施", "绿地、林地、湿地、河道、湖泊、水库、水源地、自然保护区、风景名胜区", "文物古迹", "消防、防汛、防震减灾通道", "垃圾填埋场及焚烧厂、污水处理厂、医疗废弃物处理厂、危险废弃物处理厂、危险品仓库", "学校、医院、福利院、博物馆、图书馆、体育馆（场）", "法律、法规规定其他不得擅自改变用途的用地"]⟩
theorem rule_06da40a84176_25 (e : Evidence) :
    confirmed check_06da40a84176_25 e = true ↔ e.sameCase = true ∧ e.common check_06da40a84176_25.head = .yes ∧
      (∃ s ∈ check_06da40a84176_25.items, matched check_06da40a84176_25 e s = true) ∧
      (requiresAll check_06da40a84176_25.mode = true → ∀ s ∈ check_06da40a84176_25.items, accounted check_06da40a84176_25 e s = true) :=
  confirmed_iff check_06da40a84176_25 e
set_option maxRecDepth 4096 in
example : tests check_06da40a84176_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第八条（节选）　居民委员会的主要职责是：（一）宣传宪法、法律、法规和国家政策，维护居民合法权益，教育和动员居民爱护公共财产，积极履行法定义务，完成人民政府依据法律、法规和国家政策下达的各项任务；（二）执行居民会议的决议；（三）兴办和管理本居住区的公共事务和公益事业；（四）开展社会主义精神文明活动，教育居民树立移风易俗、尊老爱幼、帮残助弱、团结互助的新风尚，引导居民建立健康、文明的生活方式，举办有益的文化活动；（五）调解民间纠纷，促进家庭和睦及邻里团结；（六）协助有关部门搞好社会治安综合治理，维护社会治安秩序，做好青少年教育和劳改释放、解除劳教人员的帮教工作；（七）协助人民政府或者街道办事处做好与居民有关的计划生育、公共卫生、优抚救济、暂住人口管理等项工作；（八）向人民政府或者街道办事处反映居民的意见、建议和要求。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2e3d8934cd13_8 : Rule :=
  ⟨"居民委员会的主要职责是：", .role, ["宣传宪法、法律、法规和国家政策，维护居民合法权益，教育和动员居民爱护公共财产，积极履行法定义务，完成人民政府依据法律、法规和国家政策下达的各项任务", "执行居民会议的决议", "兴办和管理本居住区的公共事务和公益事业", "开展社会主义精神文明活动，教育居民树立移风易俗、尊老爱幼、帮残助弱、团结互助的新风尚，引导居民建立健康、文明的生活方式，举办有益的文化活动", "调解民间纠纷，促进家庭和睦及邻里团结", "协助有关部门搞好社会治安综合治理，维护社会治安秩序，做好青少年教育和劳改释放、解除劳教人员的帮教工作", "协助人民政府或者街道办事处做好与居民有关的计划生育、公共卫生、优抚救济、暂住人口管理等项工作", "向人民政府或者街道办事处反映居民的意见、建议和要求"]⟩
theorem rule_2e3d8934cd13_8 (e : Evidence) :
    confirmed check_2e3d8934cd13_8 e = true ↔ e.sameCase = true ∧ e.common check_2e3d8934cd13_8.head = .yes ∧
      (∃ s ∈ check_2e3d8934cd13_8.items, matched check_2e3d8934cd13_8 e s = true) ∧
      (requiresAll check_2e3d8934cd13_8.mode = true → ∀ s ∈ check_2e3d8934cd13_8.items, accounted check_2e3d8934cd13_8 e s = true) :=
  confirmed_iff check_2e3d8934cd13_8 e
set_option maxRecDepth 4096 in
example : tests check_2e3d8934cd13_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十三条（节选）　归侨学生、归侨子女及华侨在省内的子女升学、就业，按照国家和本省有关规定给予以下照顾：（一）报考全日制大专院校、中等专业学校，总分低于录取分数线十分以内提交学校照顾录取；（二）报考电大、夜大和高中、职业中学、技工学校，总分低于录取分数线十分以内予以照顾录取；（三）高等院校毕业生分配时，在服从工作需要的前提下，如本人有合理要求，应当尽量予以照顾；（四）归侨、侨眷自费出国留学取得专科或者专科以上学历要求来本省工作的，劳动、人事、教育等部门应当向用人单位推荐，并可以享受同等学历公派留学人员的工资待遇。
连续编号分项核对·列举事项的分项归属
-/
def check_34be0b939556_13 : Rule :=
  ⟨"归侨学生、归侨子女及华侨在省内的子女升学、就业，按照国家和本省有关规定给予以下照顾：", .candidate, ["报考全日制大专院校、中等专业学校，总分低于录取分数线十分以内提交学校照顾录取", "报考电大、夜大和高中、职业中学、技工学校，总分低于录取分数线十分以内予以照顾录取", "高等院校毕业生分配时，在服从工作需要的前提下，如本人有合理要求，应当尽量予以照顾", "归侨、侨眷自费出国留学取得专科或者专科以上学历要求来本省工作的，劳动、人事、教育等部门应当向用人单位推荐，并可以享受同等学历公派留学人员的工资待遇"]⟩
theorem rule_34be0b939556_13 (e : Evidence) :
    confirmed check_34be0b939556_13 e = true ↔ e.sameCase = true ∧ e.common check_34be0b939556_13.head = .yes ∧
      (∃ s ∈ check_34be0b939556_13.items, matched check_34be0b939556_13 e s = true) ∧
      (requiresAll check_34be0b939556_13.mode = true → ∀ s ∈ check_34be0b939556_13.items, accounted check_34be0b939556_13 e s = true) :=
  confirmed_iff check_34be0b939556_13 e
set_option maxRecDepth 4096 in
example : tests check_34be0b939556_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第八条（节选）　依法必须进行招标的项目，招标人具备下列条件的，可以自行招标：（一）具有项目法人资格(或者法人资格)；（二）具有编制招标文件和组织评标的能力；（三）具有与招标项目规模和复杂程度相适应的工程技术、概预算、财务和工程管理等方面的专业技术力量；（四）有从事同类工程建设项目招标的经验；（五）设有专门的招标机构或者拥有三名以上专职招标业务人员；（六）拟使用的评标专家符合有关规定。
连续编号分项核对·列举事项的分项归属
-/
def check_d9776e78a871_8 : Rule :=
  ⟨"依法必须进行招标的项目，招标人具备下列条件的，可以自行招标：", .candidate, ["具有项目法人资格(或者法人资格)", "具有编制招标文件和组织评标的能力", "具有与招标项目规模和复杂程度相适应的工程技术、概预算、财务和工程管理等方面的专业技术力量", "有从事同类工程建设项目招标的经验", "设有专门的招标机构或者拥有三名以上专职招标业务人员", "拟使用的评标专家符合有关规定"]⟩
theorem rule_d9776e78a871_8 (e : Evidence) :
    confirmed check_d9776e78a871_8 e = true ↔ e.sameCase = true ∧ e.common check_d9776e78a871_8.head = .yes ∧
      (∃ s ∈ check_d9776e78a871_8.items, matched check_d9776e78a871_8 e s = true) ∧
      (requiresAll check_d9776e78a871_8.mode = true → ∀ s ∈ check_d9776e78a871_8.items, accounted check_d9776e78a871_8 e s = true) :=
  confirmed_iff check_d9776e78a871_8 e
set_option maxRecDepth 4096 in
example : tests check_d9776e78a871_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第十九条（节选）　下列地区的水土流失，应当分类治理：（一）在冻融侵蚀区，主要采取预防保护措施，控制生产建设活动，减少人为扰动；（二）在江河、湖泊和水库周边区域，主要采取保护原生植被、营造水土保持林、水源涵养林等措施；（三）在草原退化区，主要采取禁牧休牧轮牧、封禁抚育、舍饲圈养、设置人工沙障、网格林带等措施；（四）在崩塌、滑坡危险区和泥石流易发区，主要采取修建拦沙坝、排导槽、挡土墙、抗滑桩等水土保持工程措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c2d07e3a94ca_19 : Rule :=
  ⟨"下列地区的水土流失，应当分类治理：", .candidate, ["在冻融侵蚀区，主要采取预防保护措施，控制生产建设活动，减少人为扰动", "在江河、湖泊和水库周边区域，主要采取保护原生植被、营造水土保持林、水源涵养林等措施", "在草原退化区，主要采取禁牧休牧轮牧、封禁抚育、舍饲圈养、设置人工沙障、网格林带等措施", "在崩塌、滑坡危险区和泥石流易发区，主要采取修建拦沙坝、排导槽、挡土墙、抗滑桩等水土保持工程措施"]⟩
theorem rule_c2d07e3a94ca_19 (e : Evidence) :
    confirmed check_c2d07e3a94ca_19 e = true ↔ e.sameCase = true ∧ e.common check_c2d07e3a94ca_19.head = .yes ∧
      (∃ s ∈ check_c2d07e3a94ca_19.items, matched check_c2d07e3a94ca_19 e s = true) ∧
      (requiresAll check_c2d07e3a94ca_19.mode = true → ∀ s ∈ check_c2d07e3a94ca_19.items, accounted check_c2d07e3a94ca_19 e s = true) :=
  confirmed_iff check_c2d07e3a94ca_19 e
set_option maxRecDepth 4096 in
example : tests check_c2d07e3a94ca_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第六条（节选）　各级渔政监督管理机构的职能是：（一）监督检查渔业法律、法规和本办法的执行，查处违法行为；（二）负责渔业资源及渔业水域环境的保护工作，协同环保部门调查处理渔业水域污染事故；（三）办理捕捞许可证和有关渔业生产、收购、运输等事宜，按国家规定征收渔业费用；（四）维护渔业生产秩序、调处渔业纠纷，保护渔业生产者的合法权益；（五）负责渔业船舶的登记、检查和船员考核的发证工作，调查处理渔业船舶交通事故；（六）负责渔港及其他有关渔政管理事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a0f29f0a6fec_6 : Rule :=
  ⟨"各级渔政监督管理机构的职能是：", .role, ["监督检查渔业法律、法规和本办法的执行，查处违法行为", "负责渔业资源及渔业水域环境的保护工作，协同环保部门调查处理渔业水域污染事故", "办理捕捞许可证和有关渔业生产、收购、运输等事宜，按国家规定征收渔业费用", "维护渔业生产秩序、调处渔业纠纷，保护渔业生产者的合法权益", "负责渔业船舶的登记、检查和船员考核的发证工作，调查处理渔业船舶交通事故", "负责渔港及其他有关渔政管理事项"]⟩
theorem rule_a0f29f0a6fec_6 (e : Evidence) :
    confirmed check_a0f29f0a6fec_6 e = true ↔ e.sameCase = true ∧ e.common check_a0f29f0a6fec_6.head = .yes ∧
      (∃ s ∈ check_a0f29f0a6fec_6.items, matched check_a0f29f0a6fec_6 e s = true) ∧
      (requiresAll check_a0f29f0a6fec_6.mode = true → ∀ s ∈ check_a0f29f0a6fec_6.items, accounted check_a0f29f0a6fec_6 e s = true) :=
  confirmed_iff check_a0f29f0a6fec_6 e
set_option maxRecDepth 4096 in
example : tests check_a0f29f0a6fec_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十四条（节选）　对下列名贵鱼类和水生经济动物实行重点保护：（一）青海湖裸鲤（亦称青海湟鱼）；（二）花斑裸鲤（亦称大嘴湟鱼）；（三）极边扁咽齿鱼（亦称小嘴湟鱼）；（四）黄河裸裂尻；（五）拟鲶高原鳅；（六）骨唇黄河鱼（亦称山弓鱼）；（七）卤虫、林蛙；（八）其他高原土著经济鱼类和引进的名特优养殖鱼类。
连续编号分项核对·列举事项的分项归属
-/
def check_a0f29f0a6fec_24 : Rule :=
  ⟨"对下列名贵鱼类和水生经济动物实行重点保护：", .candidate, ["青海湖裸鲤（亦称青海湟鱼）", "花斑裸鲤（亦称大嘴湟鱼）", "极边扁咽齿鱼（亦称小嘴湟鱼）", "黄河裸裂尻", "拟鲶高原鳅", "骨唇黄河鱼（亦称山弓鱼）", "卤虫、林蛙", "其他高原土著经济鱼类和引进的名特优养殖鱼类"]⟩
theorem rule_a0f29f0a6fec_24 (e : Evidence) :
    confirmed check_a0f29f0a6fec_24 e = true ↔ e.sameCase = true ∧ e.common check_a0f29f0a6fec_24.head = .yes ∧
      (∃ s ∈ check_a0f29f0a6fec_24.items, matched check_a0f29f0a6fec_24 e s = true) ∧
      (requiresAll check_a0f29f0a6fec_24.mode = true → ∀ s ∈ check_a0f29f0a6fec_24.items, accounted check_a0f29f0a6fec_24 e s = true) :=
  confirmed_iff check_a0f29f0a6fec_24 e
set_option maxRecDepth 4096 in
example : tests check_a0f29f0a6fec_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十七条（节选）　对下列重要渔业水域、水系实行重点保护：（一）青海湖及其附属水域；（二）鄂陵湖、扎陵湖及其附属水系；（三）可鲁克湖；（四）托索湖及其附属水系；（五）玛柯河及其支流。
连续编号分项核对·列举事项的分项归属
-/
def check_a0f29f0a6fec_27 : Rule :=
  ⟨"对下列重要渔业水域、水系实行重点保护：", .candidate, ["青海湖及其附属水域", "鄂陵湖、扎陵湖及其附属水系", "可鲁克湖", "托索湖及其附属水系", "玛柯河及其支流"]⟩
theorem rule_a0f29f0a6fec_27 (e : Evidence) :
    confirmed check_a0f29f0a6fec_27 e = true ↔ e.sameCase = true ∧ e.common check_a0f29f0a6fec_27.head = .yes ∧
      (∃ s ∈ check_a0f29f0a6fec_27.items, matched check_a0f29f0a6fec_27 e s = true) ∧
      (requiresAll check_a0f29f0a6fec_27.mode = true → ∀ s ∈ check_a0f29f0a6fec_27.items, accounted check_a0f29f0a6fec_27 e s = true) :=
  confirmed_iff check_a0f29f0a6fec_27 e
set_option maxRecDepth 4096 in
example : tests check_a0f29f0a6fec_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十二条（节选）　矿山企业在下列情况下开采，必须按照国家安全规定编制专门设计：（一）有煤（岩）与瓦斯突出危险的；（二）有冲击地压的；（三）在需要保护的建筑物、交通设施下开采的；（四）水体下开采的；（五）有地温异常或者热水涌出的；（六）通过地质破碎带或其它顶邦破碎地点的。
连续编号分项核对·列举事项的分项归属
-/
def check_92ee84967417_12 : Rule :=
  ⟨"矿山企业在下列情况下开采，必须按照国家安全规定编制专门设计：", .candidate, ["有煤（岩）与瓦斯突出危险的", "有冲击地压的", "在需要保护的建筑物、交通设施下开采的", "水体下开采的", "有地温异常或者热水涌出的", "通过地质破碎带或其它顶邦破碎地点的"]⟩
theorem rule_92ee84967417_12 (e : Evidence) :
    confirmed check_92ee84967417_12 e = true ↔ e.sameCase = true ∧ e.common check_92ee84967417_12.head = .yes ∧
      (∃ s ∈ check_92ee84967417_12.items, matched check_92ee84967417_12 e s = true) ∧
      (requiresAll check_92ee84967417_12.mode = true → ∀ s ∈ check_92ee84967417_12.items, accounted check_92ee84967417_12 e s = true) :=
  confirmed_iff check_92ee84967417_12 e
set_option maxRecDepth 4096 in
example : tests check_92ee84967417_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第十二条（节选）　省节能监察机构负责下列节能监督和检查工作：（一）监督检查能源生产、经营单位和用能单位、设计单位执行节能法律、法规、规章和节能标准、节能设计规范情况，依法查处和纠正能源利用违法行为；（二）监督检查重点用能单位的能源利用状况；（三）监督检查能源检验、测试、设计、评估等中介机构开展节能服务的情况；（四）受理公民、法人和其他组织对违反节能法律、法规行为的举报、投诉；（五）法律、法规、规章规定的其他监督和检查工作。
连续编号分项核对·列举事项的分项归属
-/
def check_c7cf16e358ea_12 : Rule :=
  ⟨"省节能监察机构负责下列节能监督和检查工作：", .candidate, ["监督检查能源生产、经营单位和用能单位、设计单位执行节能法律、法规、规章和节能标准、节能设计规范情况，依法查处和纠正能源利用违法行为", "监督检查重点用能单位的能源利用状况", "监督检查能源检验、测试、设计、评估等中介机构开展节能服务的情况", "受理公民、法人和其他组织对违反节能法律、法规行为的举报、投诉", "法律、法规、规章规定的其他监督和检查工作"]⟩
theorem rule_c7cf16e358ea_12 (e : Evidence) :
    confirmed check_c7cf16e358ea_12 e = true ↔ e.sameCase = true ∧ e.common check_c7cf16e358ea_12.head = .yes ∧
      (∃ s ∈ check_c7cf16e358ea_12.items, matched check_c7cf16e358ea_12 e s = true) ∧
      (requiresAll check_c7cf16e358ea_12.mode = true → ∀ s ∈ check_c7cf16e358ea_12.items, accounted check_c7cf16e358ea_12 e s = true) :=
  confirmed_iff check_c7cf16e358ea_12 e
set_option maxRecDepth 4096 in
example : tests check_c7cf16e358ea_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第四十四条（节选）　县级以上人民政府应当通过财政补贴、税收优惠政策等方式，重点鼓励和支持下列节能活动：（一）推广、使用节能照明器具等节能产品和新能源车辆；（二）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺；（三）采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术；（四）开发利用生物质能、风能、太阳能、水能、地热能等可再生能源；（五）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、节能技术和产品；（六）对生产、生活中产生的废弃物进行综合利用；（七）节能服务机构按照市场机制参与企业节能技术改造和用能管理；（八）国家和本省确定的其他节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_c7cf16e358ea_44 : Rule :=
  ⟨"县级以上人民政府应当通过财政补贴、税收优惠政策等方式，重点鼓励和支持下列节能活动：", .candidate, ["推广、使用节能照明器具等节能产品和新能源车辆", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺", "采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术", "开发利用生物质能、风能、太阳能、水能、地热能等可再生能源", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、节能技术和产品", "对生产、生活中产生的废弃物进行综合利用", "节能服务机构按照市场机制参与企业节能技术改造和用能管理", "国家和本省确定的其他节能活动"]⟩
theorem rule_c7cf16e358ea_44 (e : Evidence) :
    confirmed check_c7cf16e358ea_44 e = true ↔ e.sameCase = true ∧ e.common check_c7cf16e358ea_44.head = .yes ∧
      (∃ s ∈ check_c7cf16e358ea_44.items, matched check_c7cf16e358ea_44 e s = true) ∧
      (requiresAll check_c7cf16e358ea_44.mode = true → ∀ s ∈ check_c7cf16e358ea_44.items, accounted check_c7cf16e358ea_44 e s = true) :=
  confirmed_iff check_c7cf16e358ea_44 e
set_option maxRecDepth 4096 in
example : tests check_c7cf16e358ea_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第二十九条（节选）　档案主管部门可以依法对档案馆和机关、团体、企业事业单位以及其他组织的下列档案进行重点监督检查，有关单位和个人应当予以配合：（一）具有永久保存价值的档案；（二）重要、珍贵的红色档案；（三）重要会议、重点领域、重大项目、重大活动和突发事件应对工作中形成的档案；（四）建设生态文明高地和产业“四地”的档案；（五）铸牢中华民族共同体意识，促进宗教和顺、社会和谐、民族和睦的档案；（六）发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案；（七）其他需要重点监督检查的档案。
连续编号分项核对·列举事项的分项归属
-/
def check_fe9300b3a859_29 : Rule :=
  ⟨"档案主管部门可以依法对档案馆和机关、团体、企业事业单位以及其他组织的下列档案进行重点监督检查，有关单位和个人应当予以配合：", .candidate, ["具有永久保存价值的档案", "重要、珍贵的红色档案", "重要会议、重点领域、重大项目、重大活动和突发事件应对工作中形成的档案", "建设生态文明高地和产业“四地”的档案", "铸牢中华民族共同体意识，促进宗教和顺、社会和谐、民族和睦的档案", "发生机构变动或者撤销、合并等情形的机关、群团组织、国有企业事业单位的档案", "其他需要重点监督检查的档案"]⟩
theorem rule_fe9300b3a859_29 (e : Evidence) :
    confirmed check_fe9300b3a859_29 e = true ↔ e.sameCase = true ∧ e.common check_fe9300b3a859_29.head = .yes ∧
      (∃ s ∈ check_fe9300b3a859_29.items, matched check_fe9300b3a859_29 e s = true) ∧
      (requiresAll check_fe9300b3a859_29.mode = true → ∀ s ∈ check_fe9300b3a859_29.items, accounted check_fe9300b3a859_29 e s = true) :=
  confirmed_iff check_fe9300b3a859_29 e
set_option maxRecDepth 4096 in
example : tests check_fe9300b3a859_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第六条（节选）　水利工程按照下列规定实行分级管理：（一）省管水利工程由省人民政府水行政主管部门负责；（二）除省管水利工程外，受益范围在同一县级行政区域内的水利工程，由县级人民政府水行政主管部门负责，规模较大、功能较为重要的水利工程也可以由市（州）级人民政府水行政主管部门负责；受益范围跨县级以上行政区域的水利工程，由共同的上一级人民政府水行政主管部门负责，或者由主要受益地的县级人民政府水行政主管部门负责。
连续编号分项核对·列举事项的分项归属
-/
def check_a5ccae2ed23d_6 : Rule :=
  ⟨"水利工程按照下列规定实行分级管理：", .candidate, ["省管水利工程由省人民政府水行政主管部门负责", "除省管水利工程外，受益范围在同一县级行政区域内的水利工程，由县级人民政府水行政主管部门负责，规模较大、功能较为重要的水利工程也可以由市（州）级人民政府水行政主管部门负责；受益范围跨县级以上行政区域的水利工程，由共同的上一级人民政府水行政主管部门负责，或者由主要受益地的县级人民政府水行政主管部门负责"]⟩
theorem rule_a5ccae2ed23d_6 (e : Evidence) :
    confirmed check_a5ccae2ed23d_6 e = true ↔ e.sameCase = true ∧ e.common check_a5ccae2ed23d_6.head = .yes ∧
      (∃ s ∈ check_a5ccae2ed23d_6.items, matched check_a5ccae2ed23d_6 e s = true) ∧
      (requiresAll check_a5ccae2ed23d_6.mode = true → ∀ s ∈ check_a5ccae2ed23d_6.items, accounted check_a5ccae2ed23d_6 e s = true) :=
  confirmed_iff check_a5ccae2ed23d_6 e
set_option maxRecDepth 4096 in
example : tests check_a5ccae2ed23d_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第四十六条（节选）　建设单位应当在现场查验二十日前向物业服务企业移交下列资料：（一）物业管理区域划分资料；（二）建设用地规划许可证和建设工程规划许可证复印件、附图；（三）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、消防验收等竣工验收资料；（四）共用设施设备清单及其安装、使用和维护保养等技术资料；（五）供水、供电、供气、供热、信息通信、有线电视等准许使用文件；（六）物业质量保修文件和物业使用说明文件；（七）业主名册；（八）物业管理必需的其他资料。
连续编号分项核对·列举事项的分项归属
-/
def check_e5747f0801cf_46 : Rule :=
  ⟨"建设单位应当在现场查验二十日前向物业服务企业移交下列资料：", .candidate, ["物业管理区域划分资料", "建设用地规划许可证和建设工程规划许可证复印件、附图", "竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、消防验收等竣工验收资料", "共用设施设备清单及其安装、使用和维护保养等技术资料", "供水、供电、供气、供热、信息通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "业主名册", "物业管理必需的其他资料"]⟩
theorem rule_e5747f0801cf_46 (e : Evidence) :
    confirmed check_e5747f0801cf_46 e = true ↔ e.sameCase = true ∧ e.common check_e5747f0801cf_46.head = .yes ∧
      (∃ s ∈ check_e5747f0801cf_46.items, matched check_e5747f0801cf_46 e s = true) ∧
      (requiresAll check_e5747f0801cf_46.mode = true → ∀ s ∈ check_e5747f0801cf_46.items, accounted check_e5747f0801cf_46 e s = true) :=
  confirmed_iff check_e5747f0801cf_46 e
set_option maxRecDepth 4096 in
example : tests check_e5747f0801cf_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十八条（节选）　省人民政府设立以下科学技术发展专项基金：（一）省自然科学基金，资助基础研究和应用基础研究，培养科学技术人才；（二）专利成果转化基金，支持本省支柱产业和重点领域重大发明专利的产业化；（三）中小企业技术创新基金，用于中小企业自主创新发展；（四）农牧业科技创新基金，支持农牧业基础性、前沿性、公益性科学技术研究和农牧业科技创新成果的应用和推广；（五）根据需要设立促进科学技术进步的其他专项基金。
连续编号分项核对·列举事项的分项归属
-/
def check_522700cae99f_48 : Rule :=
  ⟨"省人民政府设立以下科学技术发展专项基金：", .candidate, ["省自然科学基金，资助基础研究和应用基础研究，培养科学技术人才", "专利成果转化基金，支持本省支柱产业和重点领域重大发明专利的产业化", "中小企业技术创新基金，用于中小企业自主创新发展", "农牧业科技创新基金，支持农牧业基础性、前沿性、公益性科学技术研究和农牧业科技创新成果的应用和推广", "根据需要设立促进科学技术进步的其他专项基金"]⟩
theorem rule_522700cae99f_48 (e : Evidence) :
    confirmed check_522700cae99f_48 e = true ↔ e.sameCase = true ∧ e.common check_522700cae99f_48.head = .yes ∧
      (∃ s ∈ check_522700cae99f_48.items, matched check_522700cae99f_48 e s = true) ∧
      (requiresAll check_522700cae99f_48.mode = true → ∀ s ∈ check_522700cae99f_48.items, accounted check_522700cae99f_48 e s = true) :=
  confirmed_iff check_522700cae99f_48 e
set_option maxRecDepth 4096 in
example : tests check_522700cae99f_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第四十六条（节选）　老年人可以享受以下文体休闲优待：（一）免费进入博物馆、公共图书馆、文化馆、美术馆、科技馆、纪念馆等公共文化设施；（二）实施政府定价或者政府指导价管理的旅游景区、景点，老年人凭有效证件免费进入；其他旅游景区、景点应当对老年人免费或者优惠开放；（三）影剧院、体育场馆等场所应当对老年人免费或者优惠开放，为老年文艺体育团体提供场地优惠。
连续编号分项核对·列举事项的分项归属
-/
def check_c62b7ada4f1a_46 : Rule :=
  ⟨"老年人可以享受以下文体休闲优待：", .candidate, ["免费进入博物馆、公共图书馆、文化馆、美术馆、科技馆、纪念馆等公共文化设施", "实施政府定价或者政府指导价管理的旅游景区、景点，老年人凭有效证件免费进入；其他旅游景区、景点应当对老年人免费或者优惠开放", "影剧院、体育场馆等场所应当对老年人免费或者优惠开放，为老年文艺体育团体提供场地优惠"]⟩
theorem rule_c62b7ada4f1a_46 (e : Evidence) :
    confirmed check_c62b7ada4f1a_46 e = true ↔ e.sameCase = true ∧ e.common check_c62b7ada4f1a_46.head = .yes ∧
      (∃ s ∈ check_c62b7ada4f1a_46.items, matched check_c62b7ada4f1a_46 e s = true) ∧
      (requiresAll check_c62b7ada4f1a_46.mode = true → ∀ s ∈ check_c62b7ada4f1a_46.items, accounted check_c62b7ada4f1a_46 e s = true) :=
  confirmed_iff check_c62b7ada4f1a_46 e
set_option maxRecDepth 4096 in
example : tests check_c62b7ada4f1a_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十五条（节选）　行政机构在职能分解的基础上，根据工作需要，依照下列规格设立内设机构：（一）省人民政府的工作部门可以设立处级内设机构；（二）自治州、西宁市人民政府、海东地区行政公署的工作部门可以设立科级内设机构；县（市）、自治县、市辖区人民政府的工作部门一般不设内设机构。
连续编号分项核对·列举事项的分项归属
-/
def check_889904a46535_15 : Rule :=
  ⟨"行政机构在职能分解的基础上，根据工作需要，依照下列规格设立内设机构：", .candidate, ["省人民政府的工作部门可以设立处级内设机构", "自治州、西宁市人民政府、海东地区行政公署的工作部门可以设立科级内设机构；县（市）、自治县、市辖区人民政府的工作部门一般不设内设机构"]⟩
theorem rule_889904a46535_15 (e : Evidence) :
    confirmed check_889904a46535_15 e = true ↔ e.sameCase = true ∧ e.common check_889904a46535_15.head = .yes ∧
      (∃ s ∈ check_889904a46535_15.items, matched check_889904a46535_15 e s = true) ∧
      (requiresAll check_889904a46535_15.mode = true → ∀ s ∈ check_889904a46535_15.items, accounted check_889904a46535_15 e s = true) :=
  confirmed_iff check_889904a46535_15 e
set_option maxRecDepth 4096 in
example : tests check_889904a46535_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二十二条（节选）　对实施行政许可的监督检查主要包括下列事项：（一）行政许可事项设定依据、实施主体、实施程序、收费是否合法；（二）行政许可事项清单和服务指南的建立、更新情况；（三）行政许可标准化制度建立、落实情况；（四）行政许可事项服务指南在行政许可事项受理场所和政府门户网站、部门网站公布情况；（五）是否存在变相实施行政许可的情况；（六）是否存在擅自变更法定行政许可条件或者将同一行政许可事项、环节、步骤拆分实施的情况；（七）是否存在要求申请人提交服务指南公布的申请材料之外的其他材料或者要求申请人重复提供申请材料的情况；（八）行政许可服务平台运行情况；（九）是否存在要求申请人购买指定商品或者指定中介机构服务等情况；（十）相关档案材料的完整性、规范性等情况；（十一）实施行政许可工作情况报告制度的建立、落实情况；（十二）行政许可内部监管制度建立、落实情况；（十三）法律、法规、规章规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3b67ee5ada2f_22 : Rule :=
  ⟨"对实施行政许可的监督检查主要包括下列事项：", .candidate, ["行政许可事项设定依据、实施主体、实施程序、收费是否合法", "行政许可事项清单和服务指南的建立、更新情况", "行政许可标准化制度建立、落实情况", "行政许可事项服务指南在行政许可事项受理场所和政府门户网站、部门网站公布情况", "是否存在变相实施行政许可的情况", "是否存在擅自变更法定行政许可条件或者将同一行政许可事项、环节、步骤拆分实施的情况", "是否存在要求申请人提交服务指南公布的申请材料之外的其他材料或者要求申请人重复提供申请材料的情况", "行政许可服务平台运行情况", "是否存在要求申请人购买指定商品或者指定中介机构服务等情况", "相关档案材料的完整性、规范性等情况", "实施行政许可工作情况报告制度的建立、落实情况", "行政许可内部监管制度建立、落实情况", "法律、法规、规章规定的其他事项"]⟩
theorem rule_3b67ee5ada2f_22 (e : Evidence) :
    confirmed check_3b67ee5ada2f_22 e = true ↔ e.sameCase = true ∧ e.common check_3b67ee5ada2f_22.head = .yes ∧
      (∃ s ∈ check_3b67ee5ada2f_22.items, matched check_3b67ee5ada2f_22 e s = true) ∧
      (requiresAll check_3b67ee5ada2f_22.mode = true → ∀ s ∈ check_3b67ee5ada2f_22.items, accounted check_3b67ee5ada2f_22 e s = true) :=
  confirmed_iff check_3b67ee5ada2f_22 e
set_option maxRecDepth 4096 in
example : tests check_3b67ee5ada2f_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二十三条（节选）　对实施行政许可的监督检查，可以采取下列方式，有关单位和个人应当予以协助:（一）组织开展行政许可实施情况的全面检查、重点抽查或者专项检查；（二）调阅有关案卷、文书、档案等资料；（三）向行政许可实施机关及其工作人员调查、核实有关情况；（四）对行政许可实施活动进行现场监督检查、电子监察；（五）向有关单位和行政许可申请人、利害关系人和其他相关人员调查情况，调阅有关材料；（六）法律、法规、规章规定的其他监督检查方式。
连续编号分项核对·列举事项的分项归属
-/
def check_3b67ee5ada2f_23 : Rule :=
  ⟨"对实施行政许可的监督检查，可以采取下列方式，有关单位和个人应当予以协助:", .candidate, ["组织开展行政许可实施情况的全面检查、重点抽查或者专项检查", "调阅有关案卷、文书、档案等资料", "向行政许可实施机关及其工作人员调查、核实有关情况", "对行政许可实施活动进行现场监督检查、电子监察", "向有关单位和行政许可申请人、利害关系人和其他相关人员调查情况，调阅有关材料", "法律、法规、规章规定的其他监督检查方式"]⟩
theorem rule_3b67ee5ada2f_23 (e : Evidence) :
    confirmed check_3b67ee5ada2f_23 e = true ↔ e.sameCase = true ∧ e.common check_3b67ee5ada2f_23.head = .yes ∧
      (∃ s ∈ check_3b67ee5ada2f_23.items, matched check_3b67ee5ada2f_23 e s = true) ∧
      (requiresAll check_3b67ee5ada2f_23.mode = true → ∀ s ∈ check_3b67ee5ada2f_23.items, accounted check_3b67ee5ada2f_23 e s = true) :=
  confirmed_iff check_3b67ee5ada2f_23 e
set_option maxRecDepth 4096 in
example : tests check_3b67ee5ada2f_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第三条（节选）　非税收入包括：（一）行政事业性收费收入；（二）政府性基金收入；（三）罚没收入；（四）国有资源（资产）有偿使用收入；（五）国有资本收益；（六）彩票公益金收入；（七）特许经营收入；（八）以政府名义接受的捐赠收入；（九）政府收入的利息收入；（十）其他非税收入。
连续编号分项核对·列举事项的分项归属
-/
def check_a90a90ede142_3 : Rule :=
  ⟨"非税收入包括：", .candidate, ["行政事业性收费收入", "政府性基金收入", "罚没收入", "国有资源（资产）有偿使用收入", "国有资本收益", "彩票公益金收入", "特许经营收入", "以政府名义接受的捐赠收入", "政府收入的利息收入", "其他非税收入"]⟩
theorem rule_a90a90ede142_3 (e : Evidence) :
    confirmed check_a90a90ede142_3 e = true ↔ e.sameCase = true ∧ e.common check_a90a90ede142_3.head = .yes ∧
      (∃ s ∈ check_a90a90ede142_3.items, matched check_a90a90ede142_3 e s = true) ∧
      (requiresAll check_a90a90ede142_3.mode = true → ∀ s ∈ check_a90a90ede142_3.items, accounted check_a90a90ede142_3 e s = true) :=
  confirmed_iff check_a90a90ede142_3 e
set_option maxRecDepth 4096 in
example : tests check_a90a90ede142_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第六十一条（节选）　县级以上人民政府及其有关部门违反本条例规定，有下列行为之一的，由本级人民代表大会常务委员会给予通报，并责令限期改正：（一）未按照规定编制预算绩效目标、实施预算绩效管理以及预算绩效管理中隐瞒情况、弄虚作假的；（二）未按照规定对本级人民代表大会常务委员会就决算、预算执行、审计工作报告、审计查出问题整改情况报告提出的审议意见进行研究处理的；（三）未按照规定对审计工作报告中提出问题进行整改的；（四）未按照规定对预算联网监督中发现问题进行整改的；（五）其他违反预算审查监督规定的行为。
连续编号分项核对·择一事由的触发
-/
def check_0da8de37db15_61 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本条例规定，有下列行为之一的，由本级人民代表大会常务委员会给予通报，并责令限期改正：", .reason, ["未按照规定编制预算绩效目标、实施预算绩效管理以及预算绩效管理中隐瞒情况、弄虚作假的", "未按照规定对本级人民代表大会常务委员会就决算、预算执行、审计工作报告、审计查出问题整改情况报告提出的审议意见进行研究处理的", "未按照规定对审计工作报告中提出问题进行整改的", "未按照规定对预算联网监督中发现问题进行整改的", "其他违反预算审查监督规定的行为"]⟩
theorem rule_0da8de37db15_61 (e : Evidence) :
    confirmed check_0da8de37db15_61 e = true ↔ e.sameCase = true ∧ e.common check_0da8de37db15_61.head = .yes ∧
      (∃ s ∈ check_0da8de37db15_61.items, matched check_0da8de37db15_61 e s = true) ∧
      (requiresAll check_0da8de37db15_61.mode = true → ∀ s ∈ check_0da8de37db15_61.items, accounted check_0da8de37db15_61 e s = true) :=
  confirmed_iff check_0da8de37db15_61 e
set_option maxRecDepth 4096 in
example : tests check_0da8de37db15_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第十七条（节选）　食品小作坊从事生产经营活动应当遵守下列规定：（一）生产经营食品小作坊许可证载明的品种范围以内的食品；（二）生产加工场所与生活区域分离，待加工食品与直接入口食品、原料与成品分开存放；（三）食品原料、食品添加剂符合有关食品安全标准。
连续编号分项核对·逐项要求的履行记录
-/
def check_356f829d330f_17 : Rule :=
  ⟨"食品小作坊从事生产经营活动应当遵守下列规定：", .duty, ["生产经营食品小作坊许可证载明的品种范围以内的食品", "生产加工场所与生活区域分离，待加工食品与直接入口食品、原料与成品分开存放", "食品原料、食品添加剂符合有关食品安全标准"]⟩
theorem rule_356f829d330f_17 (e : Evidence) :
    confirmed check_356f829d330f_17 e = true ↔ e.sameCase = true ∧ e.common check_356f829d330f_17.head = .yes ∧
      (∃ s ∈ check_356f829d330f_17.items, matched check_356f829d330f_17 e s = true) ∧
      (requiresAll check_356f829d330f_17.mode = true → ∀ s ∈ check_356f829d330f_17.items, accounted check_356f829d330f_17 e s = true) :=
  confirmed_iff check_356f829d330f_17 e
set_option maxRecDepth 4096 in
example : tests check_356f829d330f_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第三十条（节选）　食品安全监管部门对食品小作坊和食品摊贩履行监管职责时，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验检测；（三）查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员调查了解相关情况；（四）查封、扣押不符合食品安全标准或者存在安全隐患的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的器具、设施、设备；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_356f829d330f_30 : Rule :=
  ⟨"食品安全监管部门对食品小作坊和食品摊贩履行监管职责时，有权采取下列措施：", .candidate, ["进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验检测", "查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员调查了解相关情况", "查封、扣押不符合食品安全标准或者存在安全隐患的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营或者被污染的器具、设施、设备", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_356f829d330f_30 (e : Evidence) :
    confirmed check_356f829d330f_30 e = true ↔ e.sameCase = true ∧ e.common check_356f829d330f_30.head = .yes ∧
      (∃ s ∈ check_356f829d330f_30.items, matched check_356f829d330f_30 e s = true) ∧
      (requiresAll check_356f829d330f_30.mode = true → ∀ s ∈ check_356f829d330f_30.items, accounted check_356f829d330f_30 e s = true) :=
  confirmed_iff check_356f829d330f_30 e
set_option maxRecDepth 4096 in
example : tests check_356f829d330f_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三十条（节选）　县级以上人民政府生态环境主管部门，应当按照职责对饮用水水源保护区、准保护区的下列事项进行监督管理：（一）水环境质量监测；（二）开发利用活动对水体的污染情况；（三）污染物排放情况；（四）其他需要监督管理的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_138ffd036f79_30 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门，应当按照职责对饮用水水源保护区、准保护区的下列事项进行监督管理：", .candidate, ["水环境质量监测", "开发利用活动对水体的污染情况", "污染物排放情况", "其他需要监督管理的事项"]⟩
theorem rule_138ffd036f79_30 (e : Evidence) :
    confirmed check_138ffd036f79_30 e = true ↔ e.sameCase = true ∧ e.common check_138ffd036f79_30.head = .yes ∧
      (∃ s ∈ check_138ffd036f79_30.items, matched check_138ffd036f79_30 e s = true) ∧
      (requiresAll check_138ffd036f79_30.mode = true → ∀ s ∈ check_138ffd036f79_30.items, accounted check_138ffd036f79_30 e s = true) :=
  confirmed_iff check_138ffd036f79_30 e
set_option maxRecDepth 4096 in
example : tests check_138ffd036f79_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
