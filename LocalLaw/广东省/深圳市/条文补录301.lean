import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文
第九条　代表所提的建议、批评和意见不应当包括下列事项：
（一）涉及解决代表本人或者其亲属个人问题的；
（二）涉及事项尚处于司法、仲裁程序阶段的；
（三）属检举、申诉、控告的；
（四）属代转群众来信、来访意见的；
（五）属学术探讨、产品推介的；
（六）没有具体内容的；
（七）不属本行政区域事务或者本行政区域职权范围的；
（八）违反法律、法规规定的。
分项义务 · 「代表所提的建议、批评和意见不应当包括下列事项：」
-/
def check_abd9cb42a643_9 := review .obligation 8
theorem rule_abd9cb42a643_9 (xs : List Item) :
    check_abd9cb42a643_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_abd9cb42a643_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_abd9cb42a643_9 (List.replicate 8 .yes) = .clear := by decide
example : check_abd9cb42a643_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_abd9cb42a643_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文
第三十三条　监察机关对市人民代表大会及其常务委员会选举或者任命的国家机关工作人员给予处分的，应当履行下列程序：
（一）给予开除处分的，应当先由市人大常委会依法决定撤销相应职务；
（二）给予撤职处分的，应当先由市人大常委会依法决定撤销或者免去相应职务。
需要由市人民代表大会罢免的，应当先提请市人民代表大会依法处理，再由监察机关依法作出处分决定。
分项义务 · 「监察机关对市人民代表大会及其常务委员会选举或者任命的国家机关工作人员给予处分的，应当履行下列程序：」
-/
def check_35651e14deb9_33 := review .obligation 2
theorem rule_35651e14deb9_33 (xs : List Item) :
    check_35651e14deb9_33 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_35651e14deb9_33 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_35651e14deb9_33 (List.replicate 2 .yes) = .clear := by decide
example : check_35651e14deb9_33 (List.replicate 2 .unknown) = .pending := by decide
example : check_35651e14deb9_33 (List.replicate 1 .no) = .wrongCount := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第二十八条　住房保障申请应当载明下列内容：
（一）申请人、共同申请人；
（二）住房保障方式；
（三）保障性住房的处所；
（四）其他需要说明的事项。
分项义务 · 「住房保障申请应当载明下列内容：」
-/
def check_7257f4aa1490_28 := review .obligation 4
theorem rule_7257f4aa1490_28 (xs : List Item) :
    check_7257f4aa1490_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7257f4aa1490_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7257f4aa1490_28 (List.replicate 4 .yes) = .clear := by decide
example : check_7257f4aa1490_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_7257f4aa1490_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第三十五条　在道路临时停放路段停放车辆时，机动车驾驶员应当遵守下列规定：
（一）在划定的停车位内按照道路顺行方向停车；
（二）爱护和正确使用收费设备；
（三）按照停车实际占用的停车位数缴纳停车位使用费。
分项义务 · 「在道路临时停放路段停放车辆时，机动车驾驶员应当遵守下列规定：」
-/
def check_e77d893e5646_35 := review .obligation 3
theorem rule_e77d893e5646_35 (xs : List Item) :
    check_e77d893e5646_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e77d893e5646_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e77d893e5646_35 (List.replicate 3 .yes) = .clear := by decide
example : check_e77d893e5646_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_e77d893e5646_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文
第十六条　特许经营协议应当包括下列内容：
（一）项目名称；
（二）经营方式；
（三）经营者应当履行的义务；
（四）违约责任；
（五）双方认为应当约定的其他事项。
分项义务 · 「特许经营协议应当包括下列内容：」
-/
def check_0549520b35d8_16 := review .obligation 5
theorem rule_0549520b35d8_16 (xs : List Item) :
    check_0549520b35d8_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0549520b35d8_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0549520b35d8_16 (List.replicate 5 .yes) = .clear := by decide
example : check_0549520b35d8_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_0549520b35d8_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第三十五条　市人民代表大会专门委员会、常务委员会工作机构对法规案进行初审的，应当组织调研论证，并向常务委员会会议提出初审意见报告。
初审意见报告应当包括下列内容：
（一）立法必要性；
（二）法规草案采用深圳市法规或者深圳经济特区法规形式的理由；
（三）主要立法依据；
（四）法规草案主要制度的合法性、合理性和可执行性；
（五）法规草案征求意见情况及主要争议问题；
（六）主要修改建议；
（七）其他需要说明的问题。
分项义务 · 「初审意见报告应当包括下列内容：」
-/
def check_eed50226ea34_35 := review .obligation 7
theorem rule_eed50226ea34_35 (xs : List Item) :
    check_eed50226ea34_35 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eed50226ea34_35 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eed50226ea34_35 (List.replicate 7 .yes) = .clear := by decide
example : check_eed50226ea34_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_eed50226ea34_35 (List.replicate 6 .no) = .wrongCount := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第五条　深圳市教育行政管理部门（以下简称市教育部门）主管学校的安全管理工作，依法履行下列职责：
（一）贯彻执行学校安全法律、法规和规章；
（二）负责编制学校安全教育工作规划；
（三）负责编制教职员工学生安全行为指引；
（四）指导、协调和监督学校的安全工作；
（五）依法查处违反学校安全管理法律、法规和规章的行为。
各区教育行政管理部门（以下简称区教育部门）依管理权限主管辖区内学校的安全管理工作。
中等职业学校的主管部门负责所属学校的安全管理工作。
分项义务 · 「深圳市教育行政管理部门（以下简称市教育部门）主管学校的安全管理工作，依法履行下列职责：」
-/
def check_63f3a9233628_5 := review .obligation 5
theorem rule_63f3a9233628_5 (xs : List Item) :
    check_63f3a9233628_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_63f3a9233628_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_63f3a9233628_5 (List.replicate 5 .yes) = .clear := by decide
example : check_63f3a9233628_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_63f3a9233628_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第六条　公安机关对学校安全工作履行下列职责：
（一）负责治理学校及周边治安，维护学校治安安全；
（二）协助处理学校突发安全事件；
（三）对学校及周边消防安全工作实施监督管理；
（四）维护学校周边道路交通安全秩序。
分项义务 · 「公安机关对学校安全工作履行下列职责：」
-/
def check_63f3a9233628_6 := review .obligation 4
theorem rule_63f3a9233628_6 (xs : List Item) :
    check_63f3a9233628_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_63f3a9233628_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_63f3a9233628_6 (List.replicate 4 .yes) = .clear := by decide
example : check_63f3a9233628_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_63f3a9233628_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第七条　建设行政管理部门对学校安全工作履行下列职责：
（一）检查监督学校建筑及相关设施建造的工程质量安全；
（二）检查督促学校定期检验、维修和更新学校相关建筑设施、设备。
分项义务 · 「建设行政管理部门对学校安全工作履行下列职责：」
-/
def check_63f3a9233628_7 := review .obligation 2
theorem rule_63f3a9233628_7 (xs : List Item) :
    check_63f3a9233628_7 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_63f3a9233628_7 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_63f3a9233628_7 (List.replicate 2 .yes) = .clear := by decide
example : check_63f3a9233628_7 (List.replicate 2 .unknown) = .pending := by decide
example : check_63f3a9233628_7 (List.replicate 1 .no) = .wrongCount := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第八条　卫生行政管理部门对学校安全工作履行下列职责：
（一）对学校卫生防疫和保健工作进行检查、指导，监督学校落实疾病预防控制措施；
（二）定期对学校生活饮用水和游泳池的安全卫生进行检查监督。
分项义务 · 「卫生行政管理部门对学校安全工作履行下列职责：」
-/
def check_63f3a9233628_8 := review .obligation 2
theorem rule_63f3a9233628_8 (xs : List Item) :
    check_63f3a9233628_8 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_63f3a9233628_8 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_63f3a9233628_8 (List.replicate 2 .yes) = .clear := by decide
example : check_63f3a9233628_8 (List.replicate 2 .unknown) = .pending := by decide
example : check_63f3a9233628_8 (List.replicate 1 .no) = .wrongCount := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第九条　市场监督行政管理部门对学校安全履行下列职责：
（一）对学校周边经营活动进行监督管理；
（二）定期对学校特种设备相关设施的安全状况进行检查监督。
分项义务 · 「市场监督行政管理部门对学校安全履行下列职责：」
-/
def check_63f3a9233628_9 := review .obligation 2
theorem rule_63f3a9233628_9 (xs : List Item) :
    check_63f3a9233628_9 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_63f3a9233628_9 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_63f3a9233628_9 (List.replicate 2 .yes) = .clear := by decide
example : check_63f3a9233628_9 (List.replicate 2 .unknown) = .pending := by decide
example : check_63f3a9233628_9 (List.replicate 1 .no) = .wrongCount := by decide

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文
第五条　市、区司法行政部门是人民调解工作的指导部门，履行下列职责：
（一）贯彻实施人民调解工作的法律、法规和政策；
（二）总结、推广人民调解工作经验；
（三）组织对人民调解员进行业务培训；
（四）在本部门门户网站定期公布人民调解委员会的设立或者撤销，以及人民调解员的聘请或者解除聘请等信息；
（五）建立、健全与人民法院的联系制度，定期通报人民调解工作情况、沟通信息；
（六）受理并研究处理关于人民调解工作的意见和建议；
（七）法律、法规规定的其他职责。
市司法行政部门应当根据工作需要，制定人民调解工作的相关制度和文书示范文本。
分项义务 · 「市、区司法行政部门是人民调解工作的指导部门，履行下列职责：」
-/
def check_121760d8b423_5 := review .obligation 7
theorem rule_121760d8b423_5 (xs : List Item) :
    check_121760d8b423_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_121760d8b423_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_121760d8b423_5 (List.replicate 7 .yes) = .clear := by decide
example : check_121760d8b423_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_121760d8b423_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文
第二条　本办法适用于本市行政区域内人民防空工作。
地域和事项 · 「本办法适用于本市行政区域内人民防空工作。」
-/
def domain_e0607738a13c_2 : Domain := ⟨"广东省", "深圳市", "人民防空工作", false⟩
def check_e0607738a13c_2 := route domain_e0607738a13c_2
theorem rule_e0607738a13c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0607738a13c_2 p c fact other = .included ↔ territory domain_e0607738a13c_2 p c ∧
    fact domain_e0607738a13c_2.subject = .yes ∧ (domain_e0607738a13c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0607738a13c_2 p c fact other
example : check_e0607738a13c_2 "广东省" "深圳市" (fun _ => .yes) .no = .included := by decide
example : check_e0607738a13c_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0607738a13c_2 "广东省" "深圳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文
第十八条　基层工会委员会、工会联合会、工会工作委员会履行下列工作职责：
（一）执行工会会员大会或者会员代表大会通过的决议和上级工会的决定；
（二）组织召开职工大会或者职工代表大会，并监督职工大会或者职工代表大会决议的实施；
（三）代表会员和职工与用人单位进行集体谈判，签订集体合同，并监督集体合同履行；
（四）帮助或者指导会员和职工与用人单位签订书面劳动合同；
（五）代表会员和职工就用人单位制定的涉及职工利益的规章制度和其他重大事项与用人单位进行协商，参与调解、处理劳动争议；
（六）依法监督用人单位在安全生产、劳动保护、工资支付、社会保险等方面执行法律、法规和标准的情况；
（七）支持会员和职工依法行使各项民主权利；
（八）代表会员和职工积极争取提高劳动报酬、改善劳动条件等正当利益；
（九）维护女职工、残疾人职工、高危行业职工和未成年人的特殊利益；
（十）向用人单位和有关国家机关、社会团体等反映会员和职工的意见和要求；
（十一）组织会员和职工开展健康的文体活动，丰富会员和职工的文化生活；
（十二）向会员和职工宣传国家维护职工合法权益的法律、法规和方针政策，教育、引导会员和职工依法维权，遵守公共秩序；
（十三）依照规定收缴、使用工会经费；
（十四）法律、法规和工会章程规定的其他职责。
分项义务 · 「基层工会委员会、工会联合会、工会工作委员会履行下列工作职责：」
-/
def check_9e380eab44db_18 := review .obligation 14
theorem rule_9e380eab44db_18 (xs : List Item) :
    check_9e380eab44db_18 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_9e380eab44db_18 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_9e380eab44db_18 (List.replicate 14 .yes) = .clear := by decide
example : check_9e380eab44db_18 (List.replicate 14 .unknown) = .pending := by decide
example : check_9e380eab44db_18 (List.replicate 13 .no) = .wrongCount := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文
第十九条　各级总工会、产业工会履行下列工作职责：
（一）参与涉及职工切身利益的法律、法规和政策措施的研究制定；
（二）依法建立、健全工会组织；
（三）支持、指导、监督下级工会履行职责；
（四）指导、帮助用人单位建立、健全职工大会或者职工代表大会制度；
（五）对下级工会和工会干部进行工作考核；
（六）为下级工会、会员和职工提供法律帮助；
（七）开展职工培训工作；
（八）协调工会与其他国家机关、社会组织等的关系；
（九）法律、法规以及工会章程规定的其他职责。
分项义务 · 「各级总工会、产业工会履行下列工作职责：」
-/
def check_9e380eab44db_19 := review .obligation 9
theorem rule_9e380eab44db_19 (xs : List Item) :
    check_9e380eab44db_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_9e380eab44db_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_9e380eab44db_19 (List.replicate 9 .yes) = .clear := by decide
example : check_9e380eab44db_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_9e380eab44db_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第十四条　执法检查工作方案应当包括下列内容：
（一）执法检查的时间、内容和要求；
（二）执法检查的方法和步骤；
（三）执法检查组成员名单；
（四）其他事项。
执法检查组可以对执法检查工作方案进行适当调整。
分项义务 · 「执法检查工作方案应当包括下列内容：」
-/
def check_8fc50242d53c_14 := review .obligation 4
theorem rule_8fc50242d53c_14 (xs : List Item) :
    check_8fc50242d53c_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8fc50242d53c_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8fc50242d53c_14 (List.replicate 4 .yes) = .clear := by decide
example : check_8fc50242d53c_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_8fc50242d53c_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第十八条　执法检查组应当听取负责法律、法规实施的人民政府、人民法院或者人民检察院的执法情况汇报。执法情况汇报应当包括下列内容：
（一）法律、法规的实施情况；
（二）法律、法规实施中存在的问题；
（三）改进执法工作的措施和建议；
（四）完善本市有关立法的建议。
人民政府可以委托具体负责法律、法规实施的有关部门、机构（以下简称实施部门、机构）汇报执法情况。
分项义务 · 「执法情况汇报应当包括下列内容：」
-/
def check_8fc50242d53c_18 := review .obligation 4
theorem rule_8fc50242d53c_18 (xs : List Item) :
    check_8fc50242d53c_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8fc50242d53c_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8fc50242d53c_18 (List.replicate 4 .yes) = .clear := by decide
example : check_8fc50242d53c_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_8fc50242d53c_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第二十条　执法检查组应当按照执法检查工作方案的要求提出执法检查报告，由主任会议决定提请本级人大常委会审议。
执法检查报告应当包括下列内容：
（一）执法检查的基本情况；
（二）法律、法规实施情况的基本评价；
（三）法律、法规实施中存在的主要问题及原因分析；
（四）改进执法工作的主要建议；
（五）完善本市有关立法的建议；
（六）其他重要的意见和建议。
分项义务 · 「执法检查报告应当包括下列内容：」
-/
def check_8fc50242d53c_20 := review .obligation 6
theorem rule_8fc50242d53c_20 (xs : List Item) :
    check_8fc50242d53c_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8fc50242d53c_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8fc50242d53c_20 (List.replicate 6 .yes) = .clear := by decide
example : check_8fc50242d53c_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_8fc50242d53c_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第二十九条　市人民政府向市人民代表大会报告工作时，其工作报告的内容包括本年度特区法规、设区的市法规的实施情况。
市中级人民法院、市人民检察院、市人民政府有关部门、机构应当在每年一月份向市人大常委会提交上一年度特区法规、设区的市法规实施情况的书面报告。报告应当包括下列内容：
（一）负责实施的法规名称；
（二）实施情况以及实施中存在的问题；
（三）相关法律、行政法规和广东省地方性法规制定、修改和废止情况及其对本市的影响；
（四）完善本市有关立法的建议。
分项义务 · 「报告应当包括下列内容：」
-/
def check_8fc50242d53c_29 := review .obligation 4
theorem rule_8fc50242d53c_29 (xs : List Item) :
    check_8fc50242d53c_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8fc50242d53c_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8fc50242d53c_29 (List.replicate 4 .yes) = .clear := by decide
example : check_8fc50242d53c_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_8fc50242d53c_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第二十二条　勘察、设计文件应当符合下列要求：
（一）符合有关法律、法规和规章的规定；
（二）符合工程勘察、设计技术标准和合同的约定；
（三）提供的地质、测量、水文等勘察资料应当真实、准确；
（四）勘察、设计的深度满足设计阶段的技术要求，施工图配套，细部节点清楚，说明清晰完整。
分项义务 · 「勘察、设计文件应当符合下列要求：」
-/
def check_0fff5969e256_22 := review .obligation 4
theorem rule_0fff5969e256_22 (xs : List Item) :
    check_0fff5969e256_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0fff5969e256_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0fff5969e256_22 (List.replicate 4 .yes) = .clear := by decide
example : check_0fff5969e256_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_0fff5969e256_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二条　本条例适用于本市行政区域内的法律援助活动。
地域和事项 · 「本条例适用于本市行政区域内的法律援助活动。」
-/
def domain_f5ff2b8418a7_2 : Domain := ⟨"广东省", "深圳市", "的法律援助活动", false⟩
def check_f5ff2b8418a7_2 := route domain_f5ff2b8418a7_2
theorem rule_f5ff2b8418a7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f5ff2b8418a7_2 p c fact other = .included ↔ territory domain_f5ff2b8418a7_2 p c ∧
    fact domain_f5ff2b8418a7_2.subject = .yes ∧ (domain_f5ff2b8418a7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f5ff2b8418a7_2 p c fact other
example : check_f5ff2b8418a7_2 "广东省" "深圳市" (fun _ => .yes) .no = .included := by decide
example : check_f5ff2b8418a7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f5ff2b8418a7_2 "广东省" "深圳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第十八条　有下列情形之一的，区级法律援助机构可以将法律援助事项转请市级法律援助机构受理：
（一）因短时间内案件较多，区级法律援助机构不能及时办理的；
（二）因案件情况疑难、复杂，区级法律援助机构难以独立完成的。
当事人直接向市级法律援助机构提出申请，且符合前款规定情形的，市级法律援助机构可以予以受理。
列举情形之一 · 「有下列情形之一的，区级法律援助机构可以将法律援助事项转请市级法律援助机构受理：」
-/
def check_f5ff2b8418a7_18 := review .alternative 2
theorem rule_f5ff2b8418a7_18 (xs : List Item) :
    check_f5ff2b8418a7_18 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_f5ff2b8418a7_18 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_f5ff2b8418a7_18 (List.replicate 2 .no) = .clear := by decide
example : check_f5ff2b8418a7_18 (List.replicate 2 .unknown) = .pending := by decide
example : check_f5ff2b8418a7_18 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第三十条　受援人有权了解为其提供法律援助活动的进展情况。有事实证明法律援助人员不依法履行职责的，有权要求法律援助机构更换法律援助人员。
受援人应当履行下列义务：
（一）向法律援助人员如实陈述案件事实与相关情况；
（二）提供真实的有关证明和证据材料；
（三）配合法律援助人员工作；
（四）经济状况和案件情况发生变化时，及时告知法律援助机构。
分项义务 · 「受援人应当履行下列义务：」
-/
def check_f5ff2b8418a7_30 := review .obligation 4
theorem rule_f5ff2b8418a7_30 (xs : List Item) :
    check_f5ff2b8418a7_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f5ff2b8418a7_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f5ff2b8418a7_30 (List.replicate 4 .yes) = .clear := by decide
example : check_f5ff2b8418a7_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_f5ff2b8418a7_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第三十二条　法律援助人员发现有下列情形之一的，应当及时向法律援助机构报告：
（一）受援人以欺骗手段获得法律援助；
（二）受援人隐瞒与案件有关重要的事实；
（三）受援人无正当理由拒绝法律援助人员为其提供法律援助；
（四）受援人的经济收入状况发生变化，可能不再符合法律援助条件；
（五）受援人另行委托代理人或者辩护人；
（六）受援人失去联系导致无法继续为其提供法律援助；
（七）受援人不符合法律援助的条件；
（八）其他影响法律援助工作办理的情形。
发生前款规定情形或者受援人要求更换法律援助人员未获批准、无正当理由和事实证明仍坚持更换的，法律援助机构可以决定终止提供法律援助，并书面通知受援人、法律援助人员和案件审理机关。但法律、法规另有规定的除外。
列举情形之一 · 「法律援助人员发现有下列情形之一的，应当及时向法律援助机构报告：」
-/
def check_f5ff2b8418a7_32 := review .alternative 8
theorem rule_f5ff2b8418a7_32 (xs : List Item) :
    check_f5ff2b8418a7_32 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_f5ff2b8418a7_32 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_f5ff2b8418a7_32 (List.replicate 8 .no) = .clear := by decide
example : check_f5ff2b8418a7_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_f5ff2b8418a7_32 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第二十一条　有下列情形之一的，船舶应当向海事部门申请护航：
（一）在港口水域载运核燃料、核废料；
（二）法律、法规规定需要护航的其他情形。
其他船舶需要护航的，可以向海事部门申请护航。
列举情形之一 · 「有下列情形之一的，船舶应当向海事部门申请护航：」
-/
def check_160e86615b3c_21 := review .alternative 2
theorem rule_160e86615b3c_21 (xs : List Item) :
    check_160e86615b3c_21 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_160e86615b3c_21 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_160e86615b3c_21 (List.replicate 2 .no) = .clear := by decide
example : check_160e86615b3c_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_160e86615b3c_21 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第十条　市生活垃圾分类管理事务中心是政府设立从事生活垃圾分类管理服务工作的专门机构，履行下列职责：
（一）参与拟订全市生活垃圾分类发展规划、工作计划，研究拟订生活垃圾分类目录、相关标准和技术规范；
（二）参与全市生活垃圾分类指导、监督、考核、评价相关工作；
（三）组织开展生活垃圾分类管理相关业务培训；
（四）编制生活垃圾分类管理宣传教育资料，开展宣传推广活动，普及生活垃圾分类相关知识；
（五）推动生活垃圾分类收集、运输、处理技术研究和应用工作，探索生活垃圾使用专用垃圾袋投放；
（六）组织、指导生活垃圾减量分类试点、示范点建设、达标创建和推广实施工作；
（七）承办市主管部门交办的其他相关工作。
分项义务 · 「市生活垃圾分类管理事务中心是政府设立从事生活垃圾分类管理服务工作的专门机构，履行下列职责：」
-/
def check_c9757f2a337c_10 := review .obligation 7
theorem rule_c9757f2a337c_10 (xs : List Item) :
    check_c9757f2a337c_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c9757f2a337c_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c9757f2a337c_10 (List.replicate 7 .yes) = .clear := by decide
example : check_c9757f2a337c_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_c9757f2a337c_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第二十条　生活垃圾分类投放管理人应当履行下列职责：
（一）按照生活垃圾分类设施设备设置规范设置分类投放点，配置分类收集容器，并保持投放点和收集容器完好、整洁；
（二）对不符合分类投放要求的投放行为予以劝阻，投放人拒不改正的，应当及时报告区主管部门或者街道办事处依法处理；
（三）配合市、区主管部门和街道办事处开展生活垃圾分类宣传、引导；
（四）及时将生活垃圾分类移交给相应的收集、运输单位；
（五）建立生活垃圾分类管理台账，记录生活垃圾种类、数量、去向等情况，并按照有关要求报送街道办事处。
生活垃圾分类投放管理人按照规定履行职责的，有关单位和个人应当予以配合。
分项义务 · 「生活垃圾分类投放管理人应当履行下列职责：」
-/
def check_c9757f2a337c_20 := review .obligation 5
theorem rule_c9757f2a337c_20 (xs : List Item) :
    check_c9757f2a337c_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c9757f2a337c_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c9757f2a337c_20 (List.replicate 5 .yes) = .clear := by decide
example : check_c9757f2a337c_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_c9757f2a337c_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第三十一条　可回收物处理应当遵守下列规定：
（一）废弃的玻璃、金属、塑料、纸类交由再生资源回收单位进行资源化利用；
（二）废旧织物交由再生资源回收单位或者实施回收利用的织物生产者、销售者进行再使用或者资源化利用；
（三）废旧家具拆解后按照拆解物的成分、属性分类进行资源化利用；
（四）废弃电器电子产品交由具备处理资质的单位进行资源化利用或者无害化处理。
分项义务 · 「可回收物处理应当遵守下列规定：」
-/
def check_c9757f2a337c_31 := review .obligation 4
theorem rule_c9757f2a337c_31 (xs : List Item) :
    check_c9757f2a337c_31 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c9757f2a337c_31 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c9757f2a337c_31 (List.replicate 4 .yes) = .clear := by decide
example : check_c9757f2a337c_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_c9757f2a337c_31 (List.replicate 3 .no) = .wrongCount := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第十一条　畜屠宰应当符合下列要求：
（一）畜放血前后应当冲洗体表，清除血块污垢；
（二）保持屠宰用水清洁卫生，烫毛池应当定时更换用水，冷水池应当保持长流水；
（三）屠宰操作过程中禁止畜着地，宰后胴体应当悬挂于通风、阴凉、清洁的场所，不得被有毒、有害、有异味的物品污染；
（四）胴体及脏器不得带有血、毛、粪、污、伤斑、病灶及有害腺体；
（五）运载、装卸、包装畜产品的车辆、工具和包装袋应当符合国家规定的卫生标准。
分项义务 · 「畜屠宰应当符合下列要求：」
-/
def check_202d958cc967_11 := review .obligation 5
theorem rule_202d958cc967_11 (xs : List Item) :
    check_202d958cc967_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_202d958cc967_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_202d958cc967_11 (List.replicate 5 .yes) = .clear := by decide
example : check_202d958cc967_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_202d958cc967_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文
第五条　市水务主管部门负责全市的节约用水管理工作，依法履行下列职责：
（一）会同有关部门编制节约用水规划和各类用水定额，报市人民政府批准后组织实施；
（二）指导和管理用水单位的水量平衡测试工作；
（三）组织开展建设项目用水节水评估报告节约用水设施的竣工验收结果的备案工作；
（四）污水、中水、海水和雨水利用的规划、管理工作；
（五）节约用水的其他管理工作。
市水务主管部门可以委托市节约用水管理机构承担节约用水的具体管理工作。
分项义务 · 「市水务主管部门负责全市的节约用水管理工作，依法履行下列职责：」
-/
def check_cbe905faf8ac_5 := review .obligation 5
theorem rule_cbe905faf8ac_5 (xs : List Item) :
    check_cbe905faf8ac_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cbe905faf8ac_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cbe905faf8ac_5 (List.replicate 5 .yes) = .clear := by decide
example : check_cbe905faf8ac_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_cbe905faf8ac_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文
第二条　本条例适用于本市行政区域内的资源综合利用活动。
地域和事项 · 「本条例适用于本市行政区域内的资源综合利用活动。」
-/
def domain_b8df6aa54308_2 : Domain := ⟨"广东省", "深圳市", "的资源综合利用活动", false⟩
def check_b8df6aa54308_2 := route domain_b8df6aa54308_2
theorem rule_b8df6aa54308_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b8df6aa54308_2 p c fact other = .included ↔ territory domain_b8df6aa54308_2 p c ∧
    fact domain_b8df6aa54308_2.subject = .yes ∧ (domain_b8df6aa54308_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b8df6aa54308_2 p c fact other
example : check_b8df6aa54308_2 "广东省" "深圳市" (fun _ => .yes) .no = .included := by decide
example : check_b8df6aa54308_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b8df6aa54308_2 "广东省" "深圳市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
