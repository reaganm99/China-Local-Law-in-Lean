import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第七条（节选）　下列重大事项应当向省人大常委会报告，省人大常委会可以提出意见、建议：（一）省人民政府机构的设置、增加、减少或者合并；（二）县级以上行政区域的设立、撤销、合并或者变更；（三）全省性的乡镇行政区划调整；（四）民族乡的设立、撤销、合并或者变更；（五）省人民代表大会代表建议、批评和意见的办理情况；（六）省人民政府、省监察委员会、省高级人民法院、省人民检察院对省人民代表大会及其常务委员会决议、决定贯彻执行情况；（七）本行政区域的环境状况和环境保护目标完成情况以及发生的重大环境事件；（八）农业和农村、乡村振兴工作方面的重要情况；（九）与外国地区缔结友好关系；（十）法律、法规规定应当向省人大常委会报告和省人大常委会认为需要报告的其他重大事项。
列举事项的分项归属
-/
def check_89b11d5aa2ba_7 : Rule :=
  ⟨"下列重大事项应当向省人大常委会报告，省人大常委会可以提出意见、建议：", .candidate, ["省人民政府机构的设置、增加、减少或者合并", "县级以上行政区域的设立、撤销、合并或者变更", "全省性的乡镇行政区划调整", "民族乡的设立、撤销、合并或者变更", "省人民代表大会代表建议、批评和意见的办理情况", "省人民政府、省监察委员会、省高级人民法院、省人民检察院对省人民代表大会及其常务委员会决议、决定贯彻执行情况", "本行政区域的环境状况和环境保护目标完成情况以及发生的重大环境事件", "农业和农村、乡村振兴工作方面的重要情况", "与外国地区缔结友好关系", "法律、法规规定应当向省人大常委会报告和省人大常委会认为需要报告的其他重大事项"]⟩
theorem rule_89b11d5aa2ba_7 (e : Evidence) :
    confirmed check_89b11d5aa2ba_7 e = true ↔ e.sameCase = true ∧ e.common check_89b11d5aa2ba_7.head = .yes ∧
      (∃ s ∈ check_89b11d5aa2ba_7.items, matched check_89b11d5aa2ba_7 e s = true) ∧
      (requiresAll check_89b11d5aa2ba_7.mode = true → ∀ s ∈ check_89b11d5aa2ba_7.items, accounted check_89b11d5aa2ba_7 e s = true) :=
  confirmed_iff check_89b11d5aa2ba_7 e
set_option maxRecDepth 4096 in
example : tests check_89b11d5aa2ba_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第六条（节选）　人力资源和社会保障部门对用人单位招用人员的情况实施监察，重点监察下列行为：（一）提供虚假招聘信息；（二）招用无合法身份证件的人员；（三）招用按照国家规定应当取得职业资格证书而未取得职业资格证书的劳动者从事相应的技术工种工作；（四）向求职者收取招聘费用；（五）向被录用人员收取抵押金、抵押物、保证金或者以其他形式收取财物，或者强迫被录用人员集资入股；（六）扣押被录用人员身份证等证件；（七）违反国家规定，以性别为由拒绝录用妇女或者提高对妇女的录用标准；（八）残疾人可以从事的工种或者岗位，以残疾为由拒绝录用残疾人；（九）与劳动者建立劳动关系不依法订立劳动合同；（十）招用童工。
列举事项的分项归属
-/
def check_869b89dc5a13_6 : Rule :=
  ⟨"人力资源和社会保障部门对用人单位招用人员的情况实施监察，重点监察下列行为：", .candidate, ["提供虚假招聘信息", "招用无合法身份证件的人员", "招用按照国家规定应当取得职业资格证书而未取得职业资格证书的劳动者从事相应的技术工种工作", "向求职者收取招聘费用", "向被录用人员收取抵押金、抵押物、保证金或者以其他形式收取财物，或者强迫被录用人员集资入股", "扣押被录用人员身份证等证件", "违反国家规定，以性别为由拒绝录用妇女或者提高对妇女的录用标准", "残疾人可以从事的工种或者岗位，以残疾为由拒绝录用残疾人", "与劳动者建立劳动关系不依法订立劳动合同", "招用童工"]⟩
theorem rule_869b89dc5a13_6 (e : Evidence) :
    confirmed check_869b89dc5a13_6 e = true ↔ e.sameCase = true ∧ e.common check_869b89dc5a13_6.head = .yes ∧
      (∃ s ∈ check_869b89dc5a13_6.items, matched check_869b89dc5a13_6 e s = true) ∧
      (requiresAll check_869b89dc5a13_6.mode = true → ∀ s ∈ check_869b89dc5a13_6.items, accounted check_869b89dc5a13_6 e s = true) :=
  confirmed_iff check_869b89dc5a13_6 e
set_option maxRecDepth 4096 in
example : tests check_869b89dc5a13_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第八条（节选）　人力资源和社会保障部门对用人单位支付劳动者工资报酬及补偿的情况实施监察，重点监察下列行为：（一）克扣或者无故拖欠劳动者工资；（二）克扣或者无故拖欠劳动者延长工作时间工资报酬；（三）支付劳动者的工资低于当地最低工资标准；（四）解除劳动合同后，不依法给予劳动者经济补偿。
列举事项的分项归属
-/
def check_869b89dc5a13_8 : Rule :=
  ⟨"人力资源和社会保障部门对用人单位支付劳动者工资报酬及补偿的情况实施监察，重点监察下列行为：", .candidate, ["克扣或者无故拖欠劳动者工资", "克扣或者无故拖欠劳动者延长工作时间工资报酬", "支付劳动者的工资低于当地最低工资标准", "解除劳动合同后，不依法给予劳动者经济补偿"]⟩
theorem rule_869b89dc5a13_8 (e : Evidence) :
    confirmed check_869b89dc5a13_8 e = true ↔ e.sameCase = true ∧ e.common check_869b89dc5a13_8.head = .yes ∧
      (∃ s ∈ check_869b89dc5a13_8.items, matched check_869b89dc5a13_8 e s = true) ∧
      (requiresAll check_869b89dc5a13_8.mode = true → ∀ s ∈ check_869b89dc5a13_8.items, accounted check_869b89dc5a13_8 e s = true) :=
  confirmed_iff check_869b89dc5a13_8 e
set_option maxRecDepth 4096 in
example : tests check_869b89dc5a13_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第九条（节选）　人力资源和社会保障部门对用人单位办理社会保险事项的情况实施监察，重点监察下列行为：（一）不按国家规定办理社会保险登记、变更登记或者注销登记；（二）不按国家规定申报应当缴纳的社会保险费；（三）迟延缴纳社会保险费；（四）拒不缴纳社会保险费。
列举事项的分项归属
-/
def check_869b89dc5a13_9 : Rule :=
  ⟨"人力资源和社会保障部门对用人单位办理社会保险事项的情况实施监察，重点监察下列行为：", .candidate, ["不按国家规定办理社会保险登记、变更登记或者注销登记", "不按国家规定申报应当缴纳的社会保险费", "迟延缴纳社会保险费", "拒不缴纳社会保险费"]⟩
theorem rule_869b89dc5a13_9 (e : Evidence) :
    confirmed check_869b89dc5a13_9 e = true ↔ e.sameCase = true ∧ e.common check_869b89dc5a13_9.head = .yes ∧
      (∃ s ∈ check_869b89dc5a13_9.items, matched check_869b89dc5a13_9 e s = true) ∧
      (requiresAll check_869b89dc5a13_9.mode = true → ∀ s ∈ check_869b89dc5a13_9.items, accounted check_869b89dc5a13_9 e s = true) :=
  confirmed_iff check_869b89dc5a13_9 e
set_option maxRecDepth 4096 in
example : tests check_869b89dc5a13_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十条（节选）　人力资源和社会保障部门对职业介绍机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：（一）超出职业介绍许可证规定的业务范围从事职业介绍活动；（二）以提供虚假招聘信息等欺诈方式进行职业介绍活动；（三）介绍求职者从事法律法规禁止从事的职业；（四）为无合法证照的用人单位或者无合法身份证件的求职者进行职业介绍服务活动；（五）伪造、变造、买卖、出租、出借职业介绍许可证。
列举事项的分项归属
-/
def check_869b89dc5a13_10 : Rule :=
  ⟨"人力资源和社会保障部门对职业介绍机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：", .candidate, ["超出职业介绍许可证规定的业务范围从事职业介绍活动", "以提供虚假招聘信息等欺诈方式进行职业介绍活动", "介绍求职者从事法律法规禁止从事的职业", "为无合法证照的用人单位或者无合法身份证件的求职者进行职业介绍服务活动", "伪造、变造、买卖、出租、出借职业介绍许可证"]⟩
theorem rule_869b89dc5a13_10 (e : Evidence) :
    confirmed check_869b89dc5a13_10 e = true ↔ e.sameCase = true ∧ e.common check_869b89dc5a13_10.head = .yes ∧
      (∃ s ∈ check_869b89dc5a13_10.items, matched check_869b89dc5a13_10 e s = true) ∧
      (requiresAll check_869b89dc5a13_10.mode = true → ∀ s ∈ check_869b89dc5a13_10.items, accounted check_869b89dc5a13_10 e s = true) :=
  confirmed_iff check_869b89dc5a13_10 e
set_option maxRecDepth 4096 in
example : tests check_869b89dc5a13_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十一条（节选）　人力资源和社会保障部门对职业技能培训机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：（一）发布虚假培训信息；（二）非法颁发或者伪造培训证书、结业证书、职业资格证书；（三）提交虚假证明文件或者采取其他欺诈手段骗取职业培训许可证；（四）伪造、变造、买卖、出租、出借职业培训许可证；（五）恶意终止培训、抽逃或者挪用职业培训经费。
列举事项的分项归属
-/
def check_869b89dc5a13_11 : Rule :=
  ⟨"人力资源和社会保障部门对职业技能培训机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：", .candidate, ["发布虚假培训信息", "非法颁发或者伪造培训证书、结业证书、职业资格证书", "提交虚假证明文件或者采取其他欺诈手段骗取职业培训许可证", "伪造、变造、买卖、出租、出借职业培训许可证", "恶意终止培训、抽逃或者挪用职业培训经费"]⟩
theorem rule_869b89dc5a13_11 (e : Evidence) :
    confirmed check_869b89dc5a13_11 e = true ↔ e.sameCase = true ∧ e.common check_869b89dc5a13_11.head = .yes ∧
      (∃ s ∈ check_869b89dc5a13_11.items, matched check_869b89dc5a13_11 e s = true) ∧
      (requiresAll check_869b89dc5a13_11.mode = true → ∀ s ∈ check_869b89dc5a13_11.items, accounted check_869b89dc5a13_11 e s = true) :=
  confirmed_iff check_869b89dc5a13_11 e
set_option maxRecDepth 4096 in
example : tests check_869b89dc5a13_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第十二条（节选）　人力资源和社会保障部门对职业技能考核鉴定机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：（一）超出职业技能鉴定许可证规定的业务范围从事职业技能考核鉴定活动；（二）严重违反职业技能鉴定程序或者降低职业技能考核鉴定标准；（三）伪造、变造、买卖职业资格证书。
列举事项的分项归属
-/
def check_869b89dc5a13_12 : Rule :=
  ⟨"人力资源和社会保障部门对职业技能考核鉴定机构遵守劳动保障法律法规的情况实施监察，重点监察下列行为：", .candidate, ["超出职业技能鉴定许可证规定的业务范围从事职业技能考核鉴定活动", "严重违反职业技能鉴定程序或者降低职业技能考核鉴定标准", "伪造、变造、买卖职业资格证书"]⟩
theorem rule_869b89dc5a13_12 (e : Evidence) :
    confirmed check_869b89dc5a13_12 e = true ↔ e.sameCase = true ∧ e.common check_869b89dc5a13_12.head = .yes ∧
      (∃ s ∈ check_869b89dc5a13_12.items, matched check_869b89dc5a13_12 e s = true) ∧
      (requiresAll check_869b89dc5a13_12.mode = true → ∀ s ∈ check_869b89dc5a13_12.items, accounted check_869b89dc5a13_12 e s = true) :=
  confirmed_iff check_869b89dc5a13_12 e
set_option maxRecDepth 4096 in
example : tests check_869b89dc5a13_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第七条（节选）　人大街道工委依法完成县级人大常委会交办的下列工作：（一）对街道办事处和有关单位推进经济和社会发展、生态环境保护、民生实事办理等方面的工作开展监督；（二）组织辖区内县级人民代表大会代表对法律、法规的实施情况开展执法检查；（三）组织辖区内县级人民代表大会代表向原选区选民报告履职情况，建立代表履职档案，记录代表履职情况；（四）辖区内县级人民代表大会代表选举、补选、罢免等有关工作；（五）人民代表大会代表联络站等代表履职服务平台的建设和管理运行服务；（六）人民代表大会代表向12345政务服务便民热线反映社情民意的有关工作；（七）辖区内县级人民代表大会代表参与街道民生实事的会商、确定、监督和测评等；（八）交办的其他工作。
列举事项的分项归属
-/
def check_40e638a27259_7 : Rule :=
  ⟨"人大街道工委依法完成县级人大常委会交办的下列工作：", .candidate, ["对街道办事处和有关单位推进经济和社会发展、生态环境保护、民生实事办理等方面的工作开展监督", "组织辖区内县级人民代表大会代表对法律、法规的实施情况开展执法检查", "组织辖区内县级人民代表大会代表向原选区选民报告履职情况，建立代表履职档案，记录代表履职情况", "辖区内县级人民代表大会代表选举、补选、罢免等有关工作", "人民代表大会代表联络站等代表履职服务平台的建设和管理运行服务", "人民代表大会代表向12345政务服务便民热线反映社情民意的有关工作", "辖区内县级人民代表大会代表参与街道民生实事的会商、确定、监督和测评等", "交办的其他工作"]⟩
theorem rule_40e638a27259_7 (e : Evidence) :
    confirmed check_40e638a27259_7 e = true ↔ e.sameCase = true ∧ e.common check_40e638a27259_7.head = .yes ∧
      (∃ s ∈ check_40e638a27259_7.items, matched check_40e638a27259_7 e s = true) ∧
      (requiresAll check_40e638a27259_7.mode = true → ∀ s ∈ check_40e638a27259_7.items, accounted check_40e638a27259_7 e s = true) :=
  confirmed_iff check_40e638a27259_7 e
set_option maxRecDepth 4096 in
example : tests check_40e638a27259_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第十三条（节选）　执行监事或者监事会对成员（代表）大会负责，其职责为：（一）对理事长或者理事会和管理人员履行职责的情况进行监督；（二）对本社的生产经营状况进行监督检查；（三）对本社财务进行审核监察；（四）开展内部审计工作并将审计结果向成员（代表）大会报告；（五）履行成员（代表）大会赋予的其他职责。
职责清单中适用项目的记录
-/
def check_f303f6afd141_13 : Rule :=
  ⟨"执行监事或者监事会对成员（代表）大会负责，其职责为：", .role, ["对理事长或者理事会和管理人员履行职责的情况进行监督", "对本社的生产经营状况进行监督检查", "对本社财务进行审核监察", "开展内部审计工作并将审计结果向成员（代表）大会报告", "履行成员（代表）大会赋予的其他职责"]⟩
theorem rule_f303f6afd141_13 (e : Evidence) :
    confirmed check_f303f6afd141_13 e = true ↔ e.sameCase = true ∧ e.common check_f303f6afd141_13.head = .yes ∧
      (∃ s ∈ check_f303f6afd141_13.items, matched check_f303f6afd141_13 e s = true) ∧
      (requiresAll check_f303f6afd141_13.mode = true → ∀ s ∈ check_f303f6afd141_13.items, accounted check_f303f6afd141_13 e s = true) :=
  confirmed_iff check_f303f6afd141_13 e
set_option maxRecDepth 4096 in
example : tests check_f303f6afd141_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第九条（节选）　居民委员会主任、副主任和委员候选人的条件：（一）模范遵守宪法、法律、法规和国家的政策。（二）廉洁奉公，办事公道，热心为居民服务。（三）工作能力和身体状况能胜任居民委员会的工作。
列举事项的分项归属
-/
def check_6751b24836d2_9 : Rule :=
  ⟨"居民委员会主任、副主任和委员候选人的条件：", .candidate, ["模范遵守宪法、法律、法规和国家的政策", "廉洁奉公，办事公道，热心为居民服务", "工作能力和身体状况能胜任居民委员会的工作"]⟩
theorem rule_6751b24836d2_9 (e : Evidence) :
    confirmed check_6751b24836d2_9 e = true ↔ e.sameCase = true ∧ e.common check_6751b24836d2_9.head = .yes ∧
      (∃ s ∈ check_6751b24836d2_9.items, matched check_6751b24836d2_9 e s = true) ∧
      (requiresAll check_6751b24836d2_9.mode = true → ∀ s ∈ check_6751b24836d2_9.items, accounted check_6751b24836d2_9 e s = true) :=
  confirmed_iff check_6751b24836d2_9 e
set_option maxRecDepth 4096 in
example : tests check_6751b24836d2_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十条（节选）　主要包括：(一)自主择业；(二)依法签订劳动合同；(三)同工同酬；(四)免费获得公共就业服务机构的职业指导和职业介绍等服务；(五)按照规定享受职业培训和职业技能鉴定补贴；(六)法律法规规定的其他权利。
列举事项的分项归属
-/
def check_af64e3cfc67c_20 : Rule :=
  ⟨"主要包括：", .candidate, ["自主择业", "依法签订劳动合同", "同工同酬", "免费获得公共就业服务机构的职业指导和职业介绍等服务", "按照规定享受职业培训和职业技能鉴定补贴", "法律法规规定的其他权利"]⟩
theorem rule_af64e3cfc67c_20 (e : Evidence) :
    confirmed check_af64e3cfc67c_20 e = true ↔ e.sameCase = true ∧ e.common check_af64e3cfc67c_20.head = .yes ∧
      (∃ s ∈ check_af64e3cfc67c_20.items, matched check_af64e3cfc67c_20 e s = true) ∧
      (requiresAll check_af64e3cfc67c_20.mode = true → ∀ s ∈ check_af64e3cfc67c_20.items, accounted check_af64e3cfc67c_20 e s = true) :=
  confirmed_iff check_af64e3cfc67c_20 e
set_option maxRecDepth 4096 in
example : tests check_af64e3cfc67c_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十六条（节选）　建设前期阶段可以委托监理单位参与的主要内容：（一）投资项目的决策研究；（二）建设项目的可行性研究。
列举事项的分项归属
-/
def check_abcd02e455d4_16 : Rule :=
  ⟨"建设前期阶段可以委托监理单位参与的主要内容：", .candidate, ["投资项目的决策研究", "建设项目的可行性研究"]⟩
theorem rule_abcd02e455d4_16 (e : Evidence) :
    confirmed check_abcd02e455d4_16 e = true ↔ e.sameCase = true ∧ e.common check_abcd02e455d4_16.head = .yes ∧
      (∃ s ∈ check_abcd02e455d4_16.items, matched check_abcd02e455d4_16 e s = true) ∧
      (requiresAll check_abcd02e455d4_16.mode = true → ∀ s ∈ check_abcd02e455d4_16.items, accounted check_abcd02e455d4_16 e s = true) :=
  confirmed_iff check_abcd02e455d4_16 e
set_option maxRecDepth 4096 in
example : tests check_abcd02e455d4_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十七条（节选）　设计阶段可以委托监理单位参与的主要内容：（一）设计方案的评选；（二）勘察、设计单位的确定；（三）协助项目法人签订勘察、设计合同并监督实施；（四）项目设计审核。
列举事项的分项归属
-/
def check_abcd02e455d4_17 : Rule :=
  ⟨"设计阶段可以委托监理单位参与的主要内容：", .candidate, ["设计方案的评选", "勘察、设计单位的确定", "协助项目法人签订勘察、设计合同并监督实施", "项目设计审核"]⟩
theorem rule_abcd02e455d4_17 (e : Evidence) :
    confirmed check_abcd02e455d4_17 e = true ↔ e.sameCase = true ∧ e.common check_abcd02e455d4_17.head = .yes ∧
      (∃ s ∈ check_abcd02e455d4_17.items, matched check_abcd02e455d4_17 e s = true) ∧
      (requiresAll check_abcd02e455d4_17.mode = true → ∀ s ∈ check_abcd02e455d4_17.items, accounted check_abcd02e455d4_17 e s = true) :=
  confirmed_iff check_abcd02e455d4_17 e
set_option maxRecDepth 4096 in
example : tests check_abcd02e455d4_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十八条（节选）　施工准备阶段可以委托监理单位参与的主要内容：（一）协助项目法人组织招标；（二）施工图预算的审核；（三）协助项目法人签订施工合同。
列举事项的分项归属
-/
def check_abcd02e455d4_18 : Rule :=
  ⟨"施工准备阶段可以委托监理单位参与的主要内容：", .candidate, ["协助项目法人组织招标", "施工图预算的审核", "协助项目法人签订施工合同"]⟩
theorem rule_abcd02e455d4_18 (e : Evidence) :
    confirmed check_abcd02e455d4_18 e = true ↔ e.sameCase = true ∧ e.common check_abcd02e455d4_18.head = .yes ∧
      (∃ s ∈ check_abcd02e455d4_18.items, matched check_abcd02e455d4_18 e s = true) ∧
      (requiresAll check_abcd02e455d4_18.mode = true → ∀ s ∈ check_abcd02e455d4_18.items, accounted check_abcd02e455d4_18 e s = true) :=
  confirmed_iff check_abcd02e455d4_18 e
set_option maxRecDepth 4096 in
example : tests check_abcd02e455d4_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十九条（节选）　施工阶段可以委托监理单位参与的主要内容：（一）协助项目法人办理开工手续；（二）分包单位的确认；（三）施工图纸的会审；（四）施工单位提出的施工组织设计的审核；（五）施工单位执行工程承包合同和工程技术规范、标准的检查；（六）工程材料、构配件和设备的数量及质量的审核；（七）工程进度、质量和投资的控制；施工单位安全和文明施工保证措施的检查；（八）设计变更的审核、施工现场的签证、工程的检查，工程付款的签证，协助项目法人进行工程结算。
列举事项的分项归属
-/
def check_abcd02e455d4_19 : Rule :=
  ⟨"施工阶段可以委托监理单位参与的主要内容：", .candidate, ["协助项目法人办理开工手续", "分包单位的确认", "施工图纸的会审", "施工单位提出的施工组织设计的审核", "施工单位执行工程承包合同和工程技术规范、标准的检查", "工程材料、构配件和设备的数量及质量的审核", "工程进度、质量和投资的控制；施工单位安全和文明施工保证措施的检查", "设计变更的审核、施工现场的签证、工程的检查，工程付款的签证，协助项目法人进行工程结算"]⟩
theorem rule_abcd02e455d4_19 (e : Evidence) :
    confirmed check_abcd02e455d4_19 e = true ↔ e.sameCase = true ∧ e.common check_abcd02e455d4_19.head = .yes ∧
      (∃ s ∈ check_abcd02e455d4_19.items, matched check_abcd02e455d4_19 e s = true) ∧
      (requiresAll check_abcd02e455d4_19.mode = true → ∀ s ∈ check_abcd02e455d4_19.items, accounted check_abcd02e455d4_19 e s = true) :=
  confirmed_iff check_abcd02e455d4_19 e
set_option maxRecDepth 4096 in
example : tests check_abcd02e455d4_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第十一条（节选）　具备下列条件之一的，应当召开首次业主大会会议：（一）交付使用的物业专有部分建筑面积达到建筑物总面积百分之五十以上的；（二）交付使用的物业专有部分建筑面积达到建筑物总面积百分之三十以上，且首期交付的物业专有部分交付使用时间满两年的；（三）交付使用的户数达到总户数百分之五十以上的。
择一事由的触发
-/
def check_f6cb45b649f8_11 : Rule :=
  ⟨"具备下列条件之一的，应当召开首次业主大会会议：", .reason, ["交付使用的物业专有部分建筑面积达到建筑物总面积百分之五十以上的", "交付使用的物业专有部分建筑面积达到建筑物总面积百分之三十以上，且首期交付的物业专有部分交付使用时间满两年的", "交付使用的户数达到总户数百分之五十以上的"]⟩
theorem rule_f6cb45b649f8_11 (e : Evidence) :
    confirmed check_f6cb45b649f8_11 e = true ↔ e.sameCase = true ∧ e.common check_f6cb45b649f8_11.head = .yes ∧
      (∃ s ∈ check_f6cb45b649f8_11.items, matched check_f6cb45b649f8_11 e s = true) ∧
      (requiresAll check_f6cb45b649f8_11.mode = true → ∀ s ∈ check_f6cb45b649f8_11.items, accounted check_f6cb45b649f8_11 e s = true) :=
  confirmed_iff check_f6cb45b649f8_11 e
set_option maxRecDepth 4096 in
example : tests check_f6cb45b649f8_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十一条（节选）　县级以上人民政府财政部门对下列事项履行监管职责：（一）社会保险基金纳入财政专户、实行收支两条线管理以及社会保险基金的收支、管理和投资运营情况；（二）社会保险年度基金预决算草案和预算调整方案审核编制情况；（三）社会保险基金预算执行、基金运行情况；（四）社会保险基金财政专户的规范设立、使用和记账情况；（五）安排社会保险基金财政补助并纳入财政年度预算，以及按照规定及时足额拨付补助资金情况；（六）社会保险经办机构按照规定提交社会保险基金支付用款计划情况；（七）其他依法应当履行监管职责的事项。
职责清单中适用项目的记录
-/
def check_6201debd981a_21 : Rule :=
  ⟨"县级以上人民政府财政部门对下列事项履行监管职责：", .role, ["社会保险基金纳入财政专户、实行收支两条线管理以及社会保险基金的收支、管理和投资运营情况", "社会保险年度基金预决算草案和预算调整方案审核编制情况", "社会保险基金预算执行、基金运行情况", "社会保险基金财政专户的规范设立、使用和记账情况", "安排社会保险基金财政补助并纳入财政年度预算，以及按照规定及时足额拨付补助资金情况", "社会保险经办机构按照规定提交社会保险基金支付用款计划情况", "其他依法应当履行监管职责的事项"]⟩
theorem rule_6201debd981a_21 (e : Evidence) :
    confirmed check_6201debd981a_21 e = true ↔ e.sameCase = true ∧ e.common check_6201debd981a_21.head = .yes ∧
      (∃ s ∈ check_6201debd981a_21.items, matched check_6201debd981a_21 e s = true) ∧
      (requiresAll check_6201debd981a_21.mode = true → ∀ s ∈ check_6201debd981a_21.items, accounted check_6201debd981a_21 e s = true) :=
  confirmed_iff check_6201debd981a_21 e
set_option maxRecDepth 4096 in
example : tests check_6201debd981a_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十二条（节选）　税务机关对下列事项履行监管职责：（一）用人单位申报、缴纳社会保险费情况；（二）社会保险费征收执法行为规范以及内控管理制度建立和执行情况；（三）协同有关部门查处社会保险费征缴环节挪用、骗取社会保险费等行为情况；（四）其他依法应当履行监管职责的事项。
职责清单中适用项目的记录
-/
def check_6201debd981a_22 : Rule :=
  ⟨"税务机关对下列事项履行监管职责：", .role, ["用人单位申报、缴纳社会保险费情况", "社会保险费征收执法行为规范以及内控管理制度建立和执行情况", "协同有关部门查处社会保险费征缴环节挪用、骗取社会保险费等行为情况", "其他依法应当履行监管职责的事项"]⟩
theorem rule_6201debd981a_22 (e : Evidence) :
    confirmed check_6201debd981a_22 e = true ↔ e.sameCase = true ∧ e.common check_6201debd981a_22.head = .yes ∧
      (∃ s ∈ check_6201debd981a_22.items, matched check_6201debd981a_22 e s = true) ∧
      (requiresAll check_6201debd981a_22.mode = true → ∀ s ∈ check_6201debd981a_22.items, accounted check_6201debd981a_22 e s = true) :=
  confirmed_iff check_6201debd981a_22 e
set_option maxRecDepth 4096 in
example : tests check_6201debd981a_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十六条（节选）　职工代表的权利：（一）对本单位涉及职工权益的事项有知情权、参与权、表达权、监督权；出席职工代表大会期间，有选举权、被选举权和表决权；（二）有权参加职工代表大会及其工会委员会组织对本单位执行职工代表大会决议、决定和办理职工代表提案情况的监督检查及其他活动；（三）参加职工代表大会或者本单位同意的活动，工资福利以及其他待遇不受影响。
列举事项的分项归属
-/
def check_ea90f1dccf19_16 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["对本单位涉及职工权益的事项有知情权、参与权、表达权、监督权；出席职工代表大会期间，有选举权、被选举权和表决权", "有权参加职工代表大会及其工会委员会组织对本单位执行职工代表大会决议、决定和办理职工代表提案情况的监督检查及其他活动", "参加职工代表大会或者本单位同意的活动，工资福利以及其他待遇不受影响"]⟩
theorem rule_ea90f1dccf19_16 (e : Evidence) :
    confirmed check_ea90f1dccf19_16 e = true ↔ e.sameCase = true ∧ e.common check_ea90f1dccf19_16.head = .yes ∧
      (∃ s ∈ check_ea90f1dccf19_16.items, matched check_ea90f1dccf19_16 e s = true) ∧
      (requiresAll check_ea90f1dccf19_16.mode = true → ∀ s ∈ check_ea90f1dccf19_16.items, accounted check_ea90f1dccf19_16 e s = true) :=
  confirmed_iff check_ea90f1dccf19_16 e
set_option maxRecDepth 4096 in
example : tests check_ea90f1dccf19_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第六条（节选）　省长株潭城市群资源节约型和环境友好型社会建设改革试验区领导协调工作机构（以下简称两型社会建设试验区领导协调工作机构）负责长株潭城市群区域规划编制、实施和监督管理组织、协调的具体工作：（一）拟订长株潭城市群区域规划草案和长株潭城市群区域规划局部调整草案；（二）对长株潭城市群区域内相关专项规划草案提出论证和审查意见；（三）对长株潭城市群区域内各市的市域规划中不符合长株潭城市群区域规划的内容提出修改建议；（四）协调确定长株潭城市群核心区具有区域性重大影响的建设项目，并对用地规划许可和建设项目的实施情况进行监督；（五）统筹、协调长株潭城市群核心区空间开发与布局；（六）指导、协调、监督长株潭城市群区域资源开发利用和生态环境保护；（七）与长株潭城市群区域规划编制、实施和监督管理相关的其他组织、协调事项。
列举事项的分项归属
-/
def check_e14b7212c4f1_6 : Rule :=
  ⟨"省长株潭城市群资源节约型和环境友好型社会建设改革试验区领导协调工作机构（以下简称两型社会建设试验区领导协调工作机构）负责长株潭城市群区域规划编制、实施和监督管理组织、协调的具体工作：", .candidate, ["拟订长株潭城市群区域规划草案和长株潭城市群区域规划局部调整草案", "对长株潭城市群区域内相关专项规划草案提出论证和审查意见", "对长株潭城市群区域内各市的市域规划中不符合长株潭城市群区域规划的内容提出修改建议", "协调确定长株潭城市群核心区具有区域性重大影响的建设项目，并对用地规划许可和建设项目的实施情况进行监督", "统筹、协调长株潭城市群核心区空间开发与布局", "指导、协调、监督长株潭城市群区域资源开发利用和生态环境保护", "与长株潭城市群区域规划编制、实施和监督管理相关的其他组织、协调事项"]⟩
theorem rule_e14b7212c4f1_6 (e : Evidence) :
    confirmed check_e14b7212c4f1_6 e = true ↔ e.sameCase = true ∧ e.common check_e14b7212c4f1_6.head = .yes ∧
      (∃ s ∈ check_e14b7212c4f1_6.items, matched check_e14b7212c4f1_6 e s = true) ∧
      (requiresAll check_e14b7212c4f1_6.mode = true → ∀ s ∈ check_e14b7212c4f1_6.items, accounted check_e14b7212c4f1_6 e s = true) :=
  confirmed_iff check_e14b7212c4f1_6 e
set_option maxRecDepth 4096 in
example : tests check_e14b7212c4f1_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
