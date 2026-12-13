import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第三条（节选）　本行政区域内下列重大事项须经市人大常委会审议决定：（一）市本年度国民经济和社会发展计划的部分变更；（二）市本年度财政预算的调整方案；（三）市上年度本级财政决算；（四）撤销县、区人民代表大会及其常委会不适当的决议；（五）撤销市人民政府不适当的决定和命令；（六）市人民检察院检察长在重大问题上不同意检察委员会多数人的决定而提请决定的事项；（七）授予地方荣誉称号。
连续编号分项核对·列举事项的分项归属
-/
def check_3a216cf20964_3 : Rule :=
  ⟨"本行政区域内下列重大事项须经市人大常委会审议决定：", .candidate, ["市本年度国民经济和社会发展计划的部分变更", "市本年度财政预算的调整方案", "市上年度本级财政决算", "撤销县、区人民代表大会及其常委会不适当的决议", "撤销市人民政府不适当的决定和命令", "市人民检察院检察长在重大问题上不同意检察委员会多数人的决定而提请决定的事项", "授予地方荣誉称号"]⟩
theorem rule_3a216cf20964_3 (e : Evidence) :
    confirmed check_3a216cf20964_3 e = true ↔ e.sameCase = true ∧ e.common check_3a216cf20964_3.head = .yes ∧
      (∃ s ∈ check_3a216cf20964_3.items, matched check_3a216cf20964_3 e s = true) ∧
      (requiresAll check_3a216cf20964_3.mode = true → ∀ s ∈ check_3a216cf20964_3.items, accounted check_3a216cf20964_3 e s = true) :=
  confirmed_iff check_3a216cf20964_3 e
set_option maxRecDepth 4096 in
example : tests check_3a216cf20964_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十二条（节选）　常务委员会举行会议时，经主任会议决定，下列人员可以列席会议：（一）不是常务委员会组成人员的常务委员会副秘书长，专门委员会组成人员，常务委员会工作机构负责人；（二）不是常务委员会组成人员的各县（区）人民代表大会常务委员会负责人；（三）市人民政府、市监察委员会、市中级人民法院、市人民检察院有关部门负责人；（四）受邀请的省人民代表大会代表、市人民代表大会代表；（五）主任会议认为需要列席会议的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_37b178b023ed_12 : Rule :=
  ⟨"常务委员会举行会议时，经主任会议决定，下列人员可以列席会议：", .candidate, ["不是常务委员会组成人员的常务委员会副秘书长，专门委员会组成人员，常务委员会工作机构负责人", "不是常务委员会组成人员的各县（区）人民代表大会常务委员会负责人", "市人民政府、市监察委员会、市中级人民法院、市人民检察院有关部门负责人", "受邀请的省人民代表大会代表、市人民代表大会代表", "主任会议认为需要列席会议的其他人员"]⟩
theorem rule_37b178b023ed_12 (e : Evidence) :
    confirmed check_37b178b023ed_12 e = true ↔ e.sameCase = true ∧ e.common check_37b178b023ed_12.head = .yes ∧
      (∃ s ∈ check_37b178b023ed_12.items, matched check_37b178b023ed_12 e s = true) ∧
      (requiresAll check_37b178b023ed_12.mode = true → ∀ s ∈ check_37b178b023ed_12.items, accounted check_37b178b023ed_12 e s = true) :=
  confirmed_iff check_37b178b023ed_12 e
set_option maxRecDepth 4096 in
example : tests check_37b178b023ed_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第九条（节选）　下列事项不应当作为代表议案提出：（一）市人民政府行政管理职权范围内的事项；（二）应当由下一级或者上一级人民代表大会及其常务委员会和人民政府办理的地方性事务；（三）人民法院和人民检察院审判权、检察权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于市人民代表大会及其常务委员会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d7a4c312e6e7_9 : Rule :=
  ⟨"下列事项不应当作为代表议案提出：", .candidate, ["市人民政府行政管理职权范围内的事项", "应当由下一级或者上一级人民代表大会及其常务委员会和人民政府办理的地方性事务", "人民法院和人民检察院审判权、检察权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于市人民代表大会及其常务委员会职权范围内的事项"]⟩
theorem rule_d7a4c312e6e7_9 (e : Evidence) :
    confirmed check_d7a4c312e6e7_9 e = true ↔ e.sameCase = true ∧ e.common check_d7a4c312e6e7_9.head = .yes ∧
      (∃ s ∈ check_d7a4c312e6e7_9.items, matched check_d7a4c312e6e7_9 e s = true) ∧
      (requiresAll check_d7a4c312e6e7_9.mode = true → ∀ s ∈ check_d7a4c312e6e7_9.items, accounted check_d7a4c312e6e7_9 e s = true) :=
  confirmed_iff check_d7a4c312e6e7_9 e
set_option maxRecDepth 4096 in
example : tests check_d7a4c312e6e7_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十六条（节选）　禁止携带犬只进入下列场所：（一）党政机关、事业单位等办公场所；（二）幼儿园、学校和医院等教育医疗场所；（三）博物馆、展览馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所；（四）青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所；（五）风景名胜区等旅游场所；（六）烈士陵园、革命教育基地等场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_5432534a8641_26 : Rule :=
  ⟨"禁止携带犬只进入下列场所：", .prohibited, ["党政机关、事业单位等办公场所", "幼儿园、学校和医院等教育医疗场所", "博物馆、展览馆、美术馆、图书馆、科技馆、影剧院和体育场馆等文化体育场所", "青少年宫、妇女儿童活动中心、老年活动中心、工人文化宫等活动场所", "风景名胜区等旅游场所", "烈士陵园、革命教育基地等场所"]⟩
theorem rule_5432534a8641_26 (e : Evidence) :
    confirmed check_5432534a8641_26 e = true ↔ e.sameCase = true ∧ e.common check_5432534a8641_26.head = .yes ∧
      (∃ s ∈ check_5432534a8641_26.items, matched check_5432534a8641_26 e s = true) ∧
      (requiresAll check_5432534a8641_26.mode = true → ∀ s ∈ check_5432534a8641_26.items, accounted check_5432534a8641_26 e s = true) :=
  confirmed_iff check_5432534a8641_26 e
set_option maxRecDepth 4096 in
example : tests check_5432534a8641_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第二十二条（节选）　树木花草所有权和收益按照以下规定确认：（一）由政府投资或者群众义务劳动在公园绿地、风景林地、防护林地、道路绿地范围内种植和管理的树木花草归国家所有；（二）单位在其用地范围内种植的树木花草归本单位所有；（三）居住区的树木花草归业主或者种植者所有；（四）居民庭院内树木花草归房屋所有人或者使用人所有。
连续编号分项核对·列举事项的分项归属
-/
def check_5b060620975d_22 : Rule :=
  ⟨"树木花草所有权和收益按照以下规定确认：", .candidate, ["由政府投资或者群众义务劳动在公园绿地、风景林地、防护林地、道路绿地范围内种植和管理的树木花草归国家所有", "单位在其用地范围内种植的树木花草归本单位所有", "居住区的树木花草归业主或者种植者所有", "居民庭院内树木花草归房屋所有人或者使用人所有"]⟩
theorem rule_5b060620975d_22 (e : Evidence) :
    confirmed check_5b060620975d_22 e = true ↔ e.sameCase = true ∧ e.common check_5b060620975d_22.head = .yes ∧
      (∃ s ∈ check_5b060620975d_22.items, matched check_5b060620975d_22 e s = true) ∧
      (requiresAll check_5b060620975d_22.mode = true → ∀ s ∈ check_5b060620975d_22.items, accounted check_5b060620975d_22 e s = true) :=
  confirmed_iff check_5b060620975d_22 e
set_option maxRecDepth 4096 in
example : tests check_5b060620975d_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三十一条（节选）　市城市节约用水行政主管部门的工作人员，依法履行监督检查职责时，有权采取以下措施：（一）要求被检查单位提供有关文件、证照、资料；（二）要求被检查单位就执行有关法律、法规、规章的有关问题作出说明；（三）进入被检查单位的生产场所进行调查；（四）责令被检查单位停止违法的行为，履行法定义务；（五）查抄用水单位的计量水表。
连续编号分项核对·列举事项的分项归属
-/
def check_f0669015943f_31 : Rule :=
  ⟨"市城市节约用水行政主管部门的工作人员，依法履行监督检查职责时，有权采取以下措施：", .candidate, ["要求被检查单位提供有关文件、证照、资料", "要求被检查单位就执行有关法律、法规、规章的有关问题作出说明", "进入被检查单位的生产场所进行调查", "责令被检查单位停止违法的行为，履行法定义务", "查抄用水单位的计量水表"]⟩
theorem rule_f0669015943f_31 (e : Evidence) :
    confirmed check_f0669015943f_31 e = true ↔ e.sameCase = true ∧ e.common check_f0669015943f_31.head = .yes ∧
      (∃ s ∈ check_f0669015943f_31.items, matched check_f0669015943f_31 e s = true) ∧
      (requiresAll check_f0669015943f_31.mode = true → ∀ s ∈ check_f0669015943f_31.items, accounted check_f0669015943f_31 e s = true) :=
  confirmed_iff check_f0669015943f_31 e
set_option maxRecDepth 4096 in
example : tests check_f0669015943f_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第十五条（节选）　从事机动车排气污染检验的单位，应当取得省生态环境主管部门的委托和市场监督管理部门的资质认定，并遵守下列规定：（一）按照有关法律、法规和技术规范，使用经法定计量检定机构检定合格的仪器设备、计量器具进行排气污染物检验，如实出具排气污染物检验报告；（二）建立检验数据传送网络和检验档案；（三）按照物价部门规定的标准收取检验费用；（四）实时向生态环境主管部门及公安机关交通管理部门传送相关检验数据，并接受监督；（五）不得从事机动车排气污染维修治理业务；（六）法律、法规规定的其他事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_cdff58aa8f4d_15 : Rule :=
  ⟨"从事机动车排气污染检验的单位，应当取得省生态环境主管部门的委托和市场监督管理部门的资质认定，并遵守下列规定：", .duty, ["按照有关法律、法规和技术规范，使用经法定计量检定机构检定合格的仪器设备、计量器具进行排气污染物检验，如实出具排气污染物检验报告", "建立检验数据传送网络和检验档案", "按照物价部门规定的标准收取检验费用", "实时向生态环境主管部门及公安机关交通管理部门传送相关检验数据，并接受监督", "不得从事机动车排气污染维修治理业务", "法律、法规规定的其他事项"]⟩
theorem rule_cdff58aa8f4d_15 (e : Evidence) :
    confirmed check_cdff58aa8f4d_15 e = true ↔ e.sameCase = true ∧ e.common check_cdff58aa8f4d_15.head = .yes ∧
      (∃ s ∈ check_cdff58aa8f4d_15.items, matched check_cdff58aa8f4d_15 e s = true) ∧
      (requiresAll check_cdff58aa8f4d_15.mode = true → ∀ s ∈ check_cdff58aa8f4d_15.items, accounted check_cdff58aa8f4d_15 e s = true) :=
  confirmed_iff check_cdff58aa8f4d_15 e
set_option maxRecDepth 4096 in
example : tests check_cdff58aa8f4d_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第八条（节选）　下列村务事项至少每半年公布一次：（一）村集体统一经营项目的收入和支出情况；（二）一事一议筹资筹劳及其使用情况；（三）村民委员会成员和其他村务人员的工资、奖金以及误工补贴的发放标准和支出情况；（四）上级拨入的各类项目建设款、财政转移支付的使用情况；（五）村公益福利和社会保险事业的支出情况。
连续编号分项核对·列举事项的分项归属
-/
def check_6b9f14cb7402_8 : Rule :=
  ⟨"下列村务事项至少每半年公布一次：", .candidate, ["村集体统一经营项目的收入和支出情况", "一事一议筹资筹劳及其使用情况", "村民委员会成员和其他村务人员的工资、奖金以及误工补贴的发放标准和支出情况", "上级拨入的各类项目建设款、财政转移支付的使用情况", "村公益福利和社会保险事业的支出情况"]⟩
theorem rule_6b9f14cb7402_8 (e : Evidence) :
    confirmed check_6b9f14cb7402_8 e = true ↔ e.sameCase = true ∧ e.common check_6b9f14cb7402_8.head = .yes ∧
      (∃ s ∈ check_6b9f14cb7402_8.items, matched check_6b9f14cb7402_8 e s = true) ∧
      (requiresAll check_6b9f14cb7402_8.mode = true → ∀ s ∈ check_6b9f14cb7402_8.items, accounted check_6b9f14cb7402_8 e s = true) :=
  confirmed_iff check_6b9f14cb7402_8 e
set_option maxRecDepth 4096 in
example : tests check_6b9f14cb7402_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市村民讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827
原文节选
第四条（节选）　村民会议讨论决定的重大事项有：（一）制定、修改本村的精神文明建设方案、《村民自治章程》和《村规民约》；（二）本村的经济发展计划、产业结构调整和促进农民增收的方案及其主要措施；（三）土地承包经营、转让、租赁和宅基地的使用方案及土地被征收或者征用所得补偿的使用分配方案；（四）村集体经济所得收益的使用；（五）学校、村建道路等事项的“一事一议”筹资筹劳方案；（六）计划生育和社会治安综合治理的方案；（七）集体资产的管理、处置和债权、债务的清理；（八）农田、水利等基础设施建设和生态环境保护方案；（九）村集体经济项目的立项、承包方案及村公益事业建设承包方案；（十）享受误工补贴的人数及补贴标准；（十一）救灾、救济、扶贫和救助款物的发放方案；（十二）村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_4fa1d4f2493f_4 : Rule :=
  ⟨"村民会议讨论决定的重大事项有：", .candidate, ["制定、修改本村的精神文明建设方案、《村民自治章程》和《村规民约》", "本村的经济发展计划、产业结构调整和促进农民增收的方案及其主要措施", "土地承包经营、转让、租赁和宅基地的使用方案及土地被征收或者征用所得补偿的使用分配方案", "村集体经济所得收益的使用", "学校、村建道路等事项的“一事一议”筹资筹劳方案", "计划生育和社会治安综合治理的方案", "集体资产的管理、处置和债权、债务的清理", "农田、水利等基础设施建设和生态环境保护方案", "村集体经济项目的立项、承包方案及村公益事业建设承包方案", "享受误工补贴的人数及补贴标准", "救灾、救济、扶贫和救助款物的发放方案", "村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项"]⟩
theorem rule_4fa1d4f2493f_4 (e : Evidence) :
    confirmed check_4fa1d4f2493f_4 e = true ↔ e.sameCase = true ∧ e.common check_4fa1d4f2493f_4.head = .yes ∧
      (∃ s ∈ check_4fa1d4f2493f_4.items, matched check_4fa1d4f2493f_4 e s = true) ∧
      (requiresAll check_4fa1d4f2493f_4.mode = true → ∀ s ∈ check_4fa1d4f2493f_4.items, accounted check_4fa1d4f2493f_4 e s = true) :=
  confirmed_iff check_4fa1d4f2493f_4 e
set_option maxRecDepth 4096 in
example : tests check_4fa1d4f2493f_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第七条（节选）　物业管理区域按照下列规定进行具体划分：（一）按照物业项目的建设用地规划许可证确定的红线图范围划定；（二）物业主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域，但其主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业管理区域；（三）已经实施物业管理的区域，其主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域；其主要配套设施设备和相关场地能够分割并独立使用的，经业主大会同意后可以划分为不同的物业管理区域；（四）不同物业管理区域地理上自然相连的，经各自的业主大会同意后，可以合并为一个物业管理区域。
连续编号分项核对·列举事项的分项归属
-/
def check_e3545483c009_7 : Rule :=
  ⟨"物业管理区域按照下列规定进行具体划分：", .candidate, ["按照物业项目的建设用地规划许可证确定的红线图范围划定", "物业主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域，但其主要配套设施设备和相关场地能够分割并独立使用的，可以划分为不同的物业管理区域", "已经实施物业管理的区域，其主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域；其主要配套设施设备和相关场地能够分割并独立使用的，经业主大会同意后可以划分为不同的物业管理区域", "不同物业管理区域地理上自然相连的，经各自的业主大会同意后，可以合并为一个物业管理区域"]⟩
theorem rule_e3545483c009_7 (e : Evidence) :
    confirmed check_e3545483c009_7 e = true ↔ e.sameCase = true ∧ e.common check_e3545483c009_7.head = .yes ∧
      (∃ s ∈ check_e3545483c009_7.items, matched check_e3545483c009_7 e s = true) ∧
      (requiresAll check_e3545483c009_7.mode = true → ∀ s ∈ check_e3545483c009_7.items, accounted check_e3545483c009_7 e s = true) :=
  confirmed_iff check_e3545483c009_7 e
set_option maxRecDepth 4096 in
example : tests check_e3545483c009_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五十三条（节选）　房屋灭失的，按照下列规定返还结余的专项维修资金：（一）业主交存的返还业主；（二）公有住房售房单位交存的部分返还售房单位；售房单位不存在的，按照售房单位财务隶属关系收缴同级国库。
连续编号分项核对·列举事项的分项归属
-/
def check_e3545483c009_53 : Rule :=
  ⟨"房屋灭失的，按照下列规定返还结余的专项维修资金：", .candidate, ["业主交存的返还业主", "公有住房售房单位交存的部分返还售房单位；售房单位不存在的，按照售房单位财务隶属关系收缴同级国库"]⟩
theorem rule_e3545483c009_53 (e : Evidence) :
    confirmed check_e3545483c009_53 e = true ↔ e.sameCase = true ∧ e.common check_e3545483c009_53.head = .yes ∧
      (∃ s ∈ check_e3545483c009_53.items, matched check_e3545483c009_53 e s = true) ∧
      (requiresAll check_e3545483c009_53.mode = true → ∀ s ∈ check_e3545483c009_53.items, accounted check_e3545483c009_53 e s = true) :=
  confirmed_iff check_e3545483c009_53 e
set_option maxRecDepth 4096 in
example : tests check_e3545483c009_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十四条（节选）　电梯使用单位应当按照下列规定确定：（一）新安装电梯未移交业主的，项目建设单位为电梯使用单位；（二）委托物业服务企业或者其他单位管理的，受委托的物业服务企业或者其他单位为电梯使用单位；（三）未委托物业服务企业或者其他单位管理的，电梯属于单一所有权人的，该所有权人为电梯使用单位，共有产权的，所有权人应当通过书面协议确定电梯使用单位；（四）出租配有电梯的场所，租赁合同中应当约定电梯使用单位；未约定的，电梯所有权人为电梯使用单位；（五）电梯使用单位无法确定的，由项目建设单位承担电梯使用安全管理责任。
连续编号分项核对·列举事项的分项归属
-/
def check_939d1fcd30ea_14 : Rule :=
  ⟨"电梯使用单位应当按照下列规定确定：", .candidate, ["新安装电梯未移交业主的，项目建设单位为电梯使用单位", "委托物业服务企业或者其他单位管理的，受委托的物业服务企业或者其他单位为电梯使用单位", "未委托物业服务企业或者其他单位管理的，电梯属于单一所有权人的，该所有权人为电梯使用单位，共有产权的，所有权人应当通过书面协议确定电梯使用单位", "出租配有电梯的场所，租赁合同中应当约定电梯使用单位；未约定的，电梯所有权人为电梯使用单位", "电梯使用单位无法确定的，由项目建设单位承担电梯使用安全管理责任"]⟩
theorem rule_939d1fcd30ea_14 (e : Evidence) :
    confirmed check_939d1fcd30ea_14 e = true ↔ e.sameCase = true ∧ e.common check_939d1fcd30ea_14.head = .yes ∧
      (∃ s ∈ check_939d1fcd30ea_14.items, matched check_939d1fcd30ea_14 e s = true) ∧
      (requiresAll check_939d1fcd30ea_14.mode = true → ∀ s ∈ check_939d1fcd30ea_14.items, accounted check_939d1fcd30ea_14 e s = true) :=
  confirmed_iff check_939d1fcd30ea_14 e
set_option maxRecDepth 4096 in
example : tests check_939d1fcd30ea_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第二十四条（节选）　行政执法人员在执法过程中不得有下列弄虚作假、徇私枉法的行为：（一）涂改、隐匿、伪造、毁灭、虚报浮夸、瞒报有关记录或者证据；（二）出具虚假鉴定、勘验、评估结论；（三）妨碍作证或者指使、支持他人作伪证；（四）在治安管理处罚案件中，故意遗漏相对人或者主要违法事实；（五）向案件当事人及其亲友或者有关人员通风报信、泄露秘密；（六）为牟取私利，应当依法移交司法机关追究刑事责任的不移交，以行政处罚代替刑罚；（七）其他弄虚作假、徇私枉法。
连续编号分项核对·列举禁令的行为命中
-/
def check_5fe93e8bc769_24 : Rule :=
  ⟨"行政执法人员在执法过程中不得有下列弄虚作假、徇私枉法的行为：", .prohibited, ["涂改、隐匿、伪造、毁灭、虚报浮夸、瞒报有关记录或者证据", "出具虚假鉴定、勘验、评估结论", "妨碍作证或者指使、支持他人作伪证", "在治安管理处罚案件中，故意遗漏相对人或者主要违法事实", "向案件当事人及其亲友或者有关人员通风报信、泄露秘密", "为牟取私利，应当依法移交司法机关追究刑事责任的不移交，以行政处罚代替刑罚", "其他弄虚作假、徇私枉法"]⟩
theorem rule_5fe93e8bc769_24 (e : Evidence) :
    confirmed check_5fe93e8bc769_24 e = true ↔ e.sameCase = true ∧ e.common check_5fe93e8bc769_24.head = .yes ∧
      (∃ s ∈ check_5fe93e8bc769_24.items, matched check_5fe93e8bc769_24 e s = true) ∧
      (requiresAll check_5fe93e8bc769_24.mode = true → ∀ s ∈ check_5fe93e8bc769_24.items, accounted check_5fe93e8bc769_24 e s = true) :=
  confirmed_iff check_5fe93e8bc769_24 e
set_option maxRecDepth 4096 in
example : tests check_5fe93e8bc769_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第二十六条（节选）　在行政执法活动中，执法人员故意违法执法或者因过失违法执法造成严重后果或者损失的，按照下列规定确定责任人：（一）承办人、勘验人违法执法的，由承办人、勘验人承担责任；（二）因审核人、复核人、复议人、批准人更改或者授意更改事实、记录、证据、定性和承办人的意见而造成的违法执法的，由审核人、复核人、复议人、批准人承担责任；（三）审核人、批准人或者批准机关未纠正承办人或者承办机关的违法执法行为，造成批准错误的，由承办人或者承办机关审核人、批准人或者批准机关的主要负责人承担相应责任；（四）行政执法机关的负责人指使、授意或者暗示承办人违法执法的，由该负责人承担主要责任，承办人承担相应责任；承办人能够提出事前曾经提出过正确的意见等免责证据或者事实证明的，免除承办人的责任；（五）对应当提请行政执法机关的负责人集体讨论决定的重大案件而不提请讨论，造成违法执法的，由主要负责人或者相关负责人承担责任；（六）经行政执法机关的负责人集体讨论作出的行政决定造成违法执法的，由行政机关主要负责人承担主要责任，其他负责人承担相应责任；（七）上级行政执法机关维持下级行政执法机关的错误决定的，由该上下两级行政执法机关的有关人员分别承担责任；上级行政执法机关改变下级行政执法机关的决定造成违法执法的，由上级行政执法机关的有关人员承担责任。
连续编号分项核对·列举事项的分项归属
-/
def check_5fe93e8bc769_26 : Rule :=
  ⟨"在行政执法活动中，执法人员故意违法执法或者因过失违法执法造成严重后果或者损失的，按照下列规定确定责任人：", .candidate, ["承办人、勘验人违法执法的，由承办人、勘验人承担责任", "因审核人、复核人、复议人、批准人更改或者授意更改事实、记录、证据、定性和承办人的意见而造成的违法执法的，由审核人、复核人、复议人、批准人承担责任", "审核人、批准人或者批准机关未纠正承办人或者承办机关的违法执法行为，造成批准错误的，由承办人或者承办机关审核人、批准人或者批准机关的主要负责人承担相应责任", "行政执法机关的负责人指使、授意或者暗示承办人违法执法的，由该负责人承担主要责任，承办人承担相应责任；承办人能够提出事前曾经提出过正确的意见等免责证据或者事实证明的，免除承办人的责任", "对应当提请行政执法机关的负责人集体讨论决定的重大案件而不提请讨论，造成违法执法的，由主要负责人或者相关负责人承担责任", "经行政执法机关的负责人集体讨论作出的行政决定造成违法执法的，由行政机关主要负责人承担主要责任，其他负责人承担相应责任", "上级行政执法机关维持下级行政执法机关的错误决定的，由该上下两级行政执法机关的有关人员分别承担责任；上级行政执法机关改变下级行政执法机关的决定造成违法执法的，由上级行政执法机关的有关人员承担责任"]⟩
theorem rule_5fe93e8bc769_26 (e : Evidence) :
    confirmed check_5fe93e8bc769_26 e = true ↔ e.sameCase = true ∧ e.common check_5fe93e8bc769_26.head = .yes ∧
      (∃ s ∈ check_5fe93e8bc769_26.items, matched check_5fe93e8bc769_26 e s = true) ∧
      (requiresAll check_5fe93e8bc769_26.mode = true → ∀ s ∈ check_5fe93e8bc769_26.items, accounted check_5fe93e8bc769_26 e s = true) :=
  confirmed_iff check_5fe93e8bc769_26 e
set_option maxRecDepth 4096 in
example : tests check_5fe93e8bc769_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
