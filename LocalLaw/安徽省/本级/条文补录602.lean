import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第十四条（节选）　未经无线电管理机构批准，任何单位和个人不得转让无线电频率使用权，不得扩大频率使用范围或者改变使用用途。
条件下的两项禁止
-/
def check_679c8df46a00_14 : Branch := ⟨.bb, "未经无线电管理机构批准", "任何单位和个人", "转让无线电频率使用权", "扩大频率使用范围或者改变使用用途"⟩
theorem rule_679c8df46a00_14 (e) :
    evaluate check_679c8df46a00_14 e = .opposed ↔ Violated check_679c8df46a00_14 e :=
  conflict_iff _ _
example : tests check_679c8df46a00_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十二条（节选）　变更许可事项的，应当向作出许可决定的无线电管理机构办理变更手续。
分句条件义务
-/
def check_679c8df46a00_22 : Branch := ⟨.d, "变更许可事项的", "", "向作出许可决定的无线电管理机构办理变更手续", ""⟩
theorem rule_679c8df46a00_22 (e) :
    evaluate check_679c8df46a00_22 e = .opposed ↔ Violated check_679c8df46a00_22 e :=
  conflict_iff _ _
example : tests check_679c8df46a00_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十七条（节选）　干扰无法消除的，应当将干扰的相关信息提交无线电管理机构处理；
分句条件义务
-/
def check_679c8df46a00_37 : Branch := ⟨.d, "干扰无法消除的", "", "将干扰的相关信息提交无线电管理机构处理", ""⟩
theorem rule_679c8df46a00_37 (e) :
    evaluate check_679c8df46a00_37 e = .opposed ↔ Violated check_679c8df46a00_37 e :=
  conflict_iff _ _
example : tests check_679c8df46a00_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第四十三条（节选）　被检查单位或者个人应当予以配合，不得拒绝、阻挠。
义务与禁止
-/
def check_679c8df46a00_43 : Branch := ⟨.db, "", "被检查单位或者个人", "予以配合", "拒绝、阻挠"⟩
theorem rule_679c8df46a00_43 (e) :
    evaluate check_679c8df46a00_43 e = .opposed ↔ Violated check_679c8df46a00_43 e :=
  conflict_iff _ _
example : tests check_679c8df46a00_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十条（节选）　设置的场景不适宜未成年人的，应当在显著位置予以提示，不得允许未成年人进入。
条件下的义务与禁止
-/
def check_c64f875be52e_30 : Branch := ⟨.db, "设置的场景不适宜未成年人的", "", "在显著位置予以提示", "允许未成年人进入"⟩
theorem rule_c64f875be52e_30 (e) :
    evaluate check_c64f875be52e_30 e = .opposed ↔ Violated check_c64f875be52e_30 e :=
  conflict_iff _ _
example : tests check_c64f875be52e_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十七条（节选）　信息处理者通过网络处理未成年人个人信息的，应当遵循合法、正当和必要的原则，并采取必要措施保障所处理的个人信息的安全。
条件下的两项义务
-/
def check_c64f875be52e_37 : Branch := ⟨.dd, "信息处理者通过网络处理未成年人个人信息的", "", "遵循合法、正当和必要的原则", "采取必要措施保障所处理的个人信息的安全"⟩
theorem rule_c64f875be52e_37 (e) :
    evaluate check_c64f875be52e_37 e = .opposed ↔ Violated check_c64f875be52e_37 e :=
  conflict_iff _ _
example : tests check_c64f875be52e_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第六十一条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_c64f875be52e_61 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_c64f875be52e_61 (e) :
    evaluate check_c64f875be52e_61 e = .opposed ↔ Violated check_c64f875be52e_61 e :=
  conflict_iff _ _
example : tests check_c64f875be52e_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第十九条（节选）　投票前，村民选举委员会应当向登记参加选举的村民介绍选举办法，提出具体要求。
分句条件义务
-/
def check_c9e3feb27a86_19 : Branch := ⟨.d, "投票前", "村民选举委员会", "向登记参加选举的村民介绍选举办法，提出具体要求", ""⟩
theorem rule_c9e3feb27a86_19 (e) :
    evaluate check_c9e3feb27a86_19 e = .opposed ↔ Violated check_c9e3feb27a86_19 e :=
  conflict_iff _ _
example : tests check_c9e3feb27a86_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二十六条（节选）　施工结束后，施工单位应当及时回收或者销毁用毕的松木材料，不得随意弃置。
条件下的义务与禁止
-/
def check_60c97001bf12_26 : Branch := ⟨.db, "施工结束后", "施工单位", "及时回收或者销毁用毕的松木材料", "随意弃置"⟩
theorem rule_60c97001bf12_26 (e) :
    evaluate check_60c97001bf12_26 e = .opposed ↔ Violated check_60c97001bf12_26 e :=
  conflict_iff _ _
example : tests check_60c97001bf12_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第十条（节选）　县级以上人民政府不动产登记机构对林权登记申请不予受理的，应当说明理由，并书面通知申请人。
条件下的两项义务
-/
def check_bad1e7055965_10 : Branch := ⟨.dd, "县级以上人民政府不动产登记机构对林权登记申请不予受理的", "", "说明理由", "书面通知申请人"⟩
theorem rule_bad1e7055965_10 (e) :
    evaluate check_bad1e7055965_10 e = .opposed ↔ Violated check_bad1e7055965_10 e :=
  conflict_iff _ _
example : tests check_bad1e7055965_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第二十二条（节选）　家庭承包取得的林权采取转让方式流转的，应当经发包方同意；
分句条件义务
-/
def check_bad1e7055965_22 : Branch := ⟨.d, "家庭承包取得的林权采取转让方式流转的", "", "经发包方同意", ""⟩
theorem rule_bad1e7055965_22 (e) :
    evaluate check_bad1e7055965_22 e = .opposed ↔ Violated check_bad1e7055965_22 e :=
  conflict_iff _ _
example : tests check_bad1e7055965_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第三十二条（节选）　发现有害生物危害严重的，应当采取应急措施，并立即报告当地人民政府和林业行政主管部门。
条件下的两项义务
-/
def check_e7ee7db05ead_32 : Branch := ⟨.dd, "发现有害生物危害严重的", "", "采取应急措施", "立即报告当地人民政府和林业行政主管部门"⟩
theorem rule_e7ee7db05ead_32 (e) :
    evaluate check_e7ee7db05ead_32 e = .opposed ↔ Violated check_e7ee7db05ead_32 e :=
  conflict_iff _ _
example : tests check_e7ee7db05ead_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十三条（节选）　因公共利益需要迁移有特殊丧葬习俗的少数民族公墓的，建设单位应当征求当地县级人民政府民族工作部门和民政部门意见；
分句条件义务
-/
def check_0c2e78fc951c_33 : Branch := ⟨.d, "因公共利益需要迁移有特殊丧葬习俗的少数民族公墓的", "建设单位", "征求当地县级人民政府民族工作部门和民政部门意见", ""⟩
theorem rule_0c2e78fc951c_33 (e) :
    evaluate check_0c2e78fc951c_33 e = .opposed ↔ Violated check_0c2e78fc951c_33 e :=
  conflict_iff _ _
example : tests check_0c2e78fc951c_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第十五条（节选）　因安装太阳能利用系统发生纠纷的，县级以上人民政府住房和城乡建设部门应当予以协调处理。
分句条件义务
-/
def check_5c471251fbd6_15 : Branch := ⟨.d, "因安装太阳能利用系统发生纠纷的", "县级以上人民政府住房和城乡建设部门", "予以协调处理", ""⟩
theorem rule_5c471251fbd6_15 (e) :
    evaluate check_5c471251fbd6_15 e = .opposed ↔ Violated check_5c471251fbd6_15 e :=
  conflict_iff _ _
example : tests check_5c471251fbd6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第二十三条（节选）　各级广播、电视台站和省人民政府指定的报纸、网站收到气象主管机构所属的气象台站要求播发的灾害性天气预报、警报、气象灾害预警信号后，应当及时向公众传播；
分句条件义务
-/
def check_bbd810c42320_23 : Branch := ⟨.d, "各级广播、电视台站和省人民政府指定的报纸、网站收到气象主管机构所属的气象台站要求播发的灾害性天气预报、警报、气象灾害预警信号后", "", "及时向公众传播", ""⟩
theorem rule_bbd810c42320_23 (e) :
    evaluate check_bbd810c42320_23 e = .opposed ↔ Violated check_bbd810c42320_23 e :=
  conflict_iff _ _
example : tests check_bbd810c42320_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第二十五条（节选）　气象主管机构所属气象台站发布重大灾害性天气预报、警报和气象灾害预警信号后，当地县级以上人民政府应当根据气象灾害的严重和紧急程度，决定启动并组织实施重大气象灾害防御应急预案。
分句条件义务
-/
def check_bbd810c42320_25 : Branch := ⟨.d, "气象主管机构所属气象台站发布重大灾害性天气预报、警报和气象灾害预警信号后", "当地县级以上人民政府", "根据气象灾害的严重和紧急程度，决定启动并组织实施重大气象灾害防御应急预案", ""⟩
theorem rule_bbd810c42320_25 (e) :
    evaluate check_bbd810c42320_25 e = .opposed ↔ Violated check_bbd810c42320_25 e :=
  conflict_iff _ _
example : tests check_bbd810c42320_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十八条（节选）　县级人民政府批准前，应当征求设区的市海事管理机构的意见，并听取当地居民意见；
条件下的两项义务
-/
def check_43af8a84b3e8_18 : Branch := ⟨.dd, "县级人民政府批准前", "", "征求设区的市海事管理机构的意见", "听取当地居民意见"⟩
theorem rule_43af8a84b3e8_18 (e) :
    evaluate check_43af8a84b3e8_18 e = .opposed ↔ Violated check_43af8a84b3e8_18 e :=
  conflict_iff _ _
example : tests check_43af8a84b3e8_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二十九条（节选）　海事管理机构对水上交通事故进行调查取证时，有关单位和人员应当如实陈述事故的有关情况和提供有关证据，不得谎报或者隐匿、毁灭证据。
条件下的义务与禁止
-/
def check_43af8a84b3e8_29 : Branch := ⟨.db, "海事管理机构对水上交通事故进行调查取证时", "有关单位和人员", "如实陈述事故的有关情况和提供有关证据", "谎报或者隐匿、毁灭证据"⟩
theorem rule_43af8a84b3e8_29 (e) :
    evaluate check_43af8a84b3e8_29 e = .opposed ↔ Violated check_43af8a84b3e8_29 e :=
  conflict_iff _ _
example : tests check_43af8a84b3e8_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第三十五条（节选）　涉及其他单位职责的，应当告知相关单位；
分句条件义务
-/
def check_43af8a84b3e8_35 : Branch := ⟨.d, "涉及其他单位职责的", "", "告知相关单位", ""⟩
theorem rule_43af8a84b3e8_35 (e) :
    evaluate check_43af8a84b3e8_35 e = .opposed ↔ Violated check_43af8a84b3e8_35 e :=
  conflict_iff _ _
example : tests check_43af8a84b3e8_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第三十六条（节选）　设立技术监控设施的，应当标识公示。
分句条件义务
-/
def check_43af8a84b3e8_36 : Branch := ⟨.d, "设立技术监控设施的", "", "标识公示", ""⟩
theorem rule_43af8a84b3e8_36 (e) :
    evaluate check_43af8a84b3e8_36 e = .opposed ↔ Violated check_43af8a84b3e8_36 e :=
  conflict_iff _ _
example : tests check_43af8a84b3e8_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第八条（节选）　没有制定管理方案的，不得立项。
分句条件禁止
-/
def check_8c4a1da34f05_8 : Branch := ⟨.b, "没有制定管理方案的", "", "立项", ""⟩
theorem rule_8c4a1da34f05_8 (e) :
    evaluate check_8c4a1da34f05_8 e = .opposed ↔ Violated check_8c4a1da34f05_8 e :=
  conflict_iff _ _
example : tests check_8c4a1da34f05_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十二条（节选）　发现水工程安全运行隐患的，应当及时采取处理措施，并报告有管辖权的水行政主管部门。
条件下的两项义务
-/
def check_8c4a1da34f05_12 : Branch := ⟨.dd, "发现水工程安全运行隐患的", "", "及时采取处理措施", "报告有管辖权的水行政主管部门"⟩
theorem rule_8c4a1da34f05_12 (e) :
    evaluate check_8c4a1da34f05_12 e = .opposed ↔ Violated check_8c4a1da34f05_12 e :=
  conflict_iff _ _
example : tests check_8c4a1da34f05_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十五条（节选）　改变工程原设计主要功能的，应当按照国家有关规定，报水行政主管部门批准。
分句条件义务
-/
def check_8c4a1da34f05_15 : Branch := ⟨.d, "改变工程原设计主要功能的", "", "按照国家有关规定，报水行政主管部门批准", ""⟩
theorem rule_8c4a1da34f05_15 (e) :
    evaluate check_8c4a1da34f05_15 e = .opposed ↔ Violated check_8c4a1da34f05_15 e :=
  conflict_iff _ _
example : tests check_8c4a1da34f05_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十六条（节选）　未经水文机构同意，使用单位不得将用于特定项目的水文监测资料转让、转借、出版或者用于其他经营性活动。
分句条件禁止
-/
def check_bca1ff00ceb9_26 : Branch := ⟨.b, "未经水文机构同意", "使用单位", "将用于特定项目的水文监测资料转让、转借、出版或者用于其他经营性活动", ""⟩
theorem rule_bca1ff00ceb9_26 (e) :
    evaluate check_bca1ff00ceb9_26 e = .opposed ↔ Violated check_bca1ff00ceb9_26 e :=
  conflict_iff _ _
example : tests check_bca1ff00ceb9_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第十三条（节选）　港口经营者应当为水路运输经营者以及托运人、收货人自行办理船舶或者货物进出港口手续提供便利，不得强行提供有偿服务。
义务与禁止
-/
def check_ecdabc431c35_13 : Branch := ⟨.db, "", "港口经营者", "为水路运输经营者以及托运人、收货人自行办理船舶或者货物进出港口手续提供便利", "强行提供有偿服务"⟩
theorem rule_ecdabc431c35_13 (e) :
    evaluate check_ecdabc431c35_13 e = .opposed ↔ Violated check_ecdabc431c35_13 e :=
  conflict_iff _ _
example : tests check_ecdabc431c35_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第十八条（节选）　需要强制提前报废的，应当对船舶所有人给予补偿。
分句条件义务
-/
def check_ecdabc431c35_18 : Branch := ⟨.d, "需要强制提前报废的", "", "对船舶所有人给予补偿", ""⟩
theorem rule_ecdabc431c35_18 (e) :
    evaluate check_ecdabc431c35_18 e = .opposed ↔ Violated check_ecdabc431c35_18 e :=
  conflict_iff _ _
example : tests check_ecdabc431c35_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第三十二条（节选）　水路旅客运输经营者应当为旅客提供文明、规范的服务，不得对船票价格内已包含的服务项目另行收费或者向旅客强制增加收费项目、提供收费服务。
义务与禁止
-/
def check_ecdabc431c35_32 : Branch := ⟨.db, "", "水路旅客运输经营者", "为旅客提供文明、规范的服务", "对船票价格内已包含的服务项目另行收费或者向旅客强制增加收费项目、提供收费服务"⟩
theorem rule_ecdabc431c35_32 (e) :
    evaluate check_ecdabc431c35_32 e = .opposed ↔ Violated check_ecdabc431c35_32 e :=
  conflict_iff _ _
example : tests check_ecdabc431c35_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第五条（节选）　对查证属实的，应当给予举报人奖励。
分句条件义务
-/
def check_63873c4e4175_5 : Branch := ⟨.d, "对查证属实的", "", "给予举报人奖励", ""⟩
theorem rule_63873c4e4175_5 (e) :
    evaluate check_63873c4e4175_5 e = .opposed ↔ Violated check_63873c4e4175_5 e :=
  conflict_iff _ _
example : tests check_63873c4e4175_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十三条（节选）　需要对原有站址作出调整的，应当经省人民政府交通运输行政主管部门同意；
分句条件义务
-/
def check_63873c4e4175_13 : Branch := ⟨.d, "需要对原有站址作出调整的", "", "经省人民政府交通运输行政主管部门同意", ""⟩
theorem rule_63873c4e4175_13 (e) :
    evaluate check_63873c4e4175_13 e = .opposed ↔ Violated check_63873c4e4175_13 e :=
  conflict_iff _ _
example : tests check_63873c4e4175_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十二条（节选）　属于基础测绘项目的，应当汇交测绘成果副本；
分句条件义务
-/
def check_90df118e1e40_22 : Branch := ⟨.d, "属于基础测绘项目的", "", "汇交测绘成果副本", ""⟩
theorem rule_90df118e1e40_22 (e) :
    evaluate check_90df118e1e40_22 e = .opposed ↔ Violated check_90df118e1e40_22 e :=
  conflict_iff _ _
example : tests check_90df118e1e40_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十六条（节选）　编制导航电子地图和公开发行的交通图、旅游图等专题地图的，应当根据地图载负量标载国家机关、医疗机构、学校、图书馆、体育馆、车站等公共地理信息，并不得收取标载费用。
条件下的义务与禁止
-/
def check_90df118e1e40_26 : Branch := ⟨.db, "编制导航电子地图和公开发行的交通图、旅游图等专题地图的", "", "根据地图载负量标载国家机关、医疗机构、学校、图书馆、体育馆、车站等公共地理信息", "收取标载费用"⟩
theorem rule_90df118e1e40_26 (e) :
    evaluate check_90df118e1e40_26 e = .opposed ↔ Violated check_90df118e1e40_26 e :=
  conflict_iff _ _
example : tests check_90df118e1e40_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十三条（节选）　没有强制性国家标准、行业标准和地方标准的，应当符合社会普遍公认的安全、卫生、环保等要求。
分句条件义务
-/
def check_eb3019d1c5c5_13 : Branch := ⟨.d, "没有强制性国家标准、行业标准和地方标准的", "", "符合社会普遍公认的安全、卫生、环保等要求", ""⟩
theorem rule_eb3019d1c5c5_13 (e) :
    evaluate check_eb3019d1c5c5_13 e = .opposed ↔ Violated check_eb3019d1c5c5_13 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十七条（节选）　价格变动时，应当及时调整。
分句条件义务
-/
def check_eb3019d1c5c5_17 : Branch := ⟨.d, "价格变动时", "", "及时调整", ""⟩
theorem rule_eb3019d1c5c5_17 (e) :
    evaluate check_eb3019d1c5c5_17 e = .opposed ↔ Violated check_eb3019d1c5c5_17 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十条（节选）　经营者不能履行承诺的，应当事先告知消费者，并协商解决；
条件下的两项义务
-/
def check_eb3019d1c5c5_20 : Branch := ⟨.dd, "经营者不能履行承诺的", "", "事先告知消费者", "协商解决"⟩
theorem rule_eb3019d1c5c5_20 (e) :
    evaluate check_eb3019d1c5c5_20 e = .opposed ↔ Violated check_eb3019d1c5c5_20 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十一条（节选）　未经消费者同意，不得向他人提供消费者个人信息。
分句条件禁止
-/
def check_eb3019d1c5c5_21 : Branch := ⟨.b, "未经消费者同意", "", "向他人提供消费者个人信息", ""⟩
theorem rule_eb3019d1c5c5_21 (e) :
    evaluate check_eb3019d1c5c5_21 e = .opposed ↔ Violated check_eb3019d1c5c5_21 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十四条（节选）　经营者承担更换责任的，应当免费调换同型号、同规格的商品，并向消费者出具更换凭证；
条件下的两项义务
-/
def check_eb3019d1c5c5_24 : Branch := ⟨.dd, "经营者承担更换责任的", "", "免费调换同型号、同规格的商品", "向消费者出具更换凭证"⟩
theorem rule_eb3019d1c5c5_24 (e) :
    evaluate check_eb3019d1c5c5_24 e = .opposed ↔ Violated check_eb3019d1c5c5_24 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十五条（节选）　经营者承担退货责任的，应当一次性退清货款，并不得违反国家规定收取折旧费。
条件下的义务与禁止
-/
def check_eb3019d1c5c5_25 : Branch := ⟨.db, "经营者承担退货责任的", "", "一次性退清货款", "违反国家规定收取折旧费"⟩
theorem rule_eb3019d1c5c5_25 (e) :
    evaluate check_eb3019d1c5c5_25 e = .opposed ↔ Violated check_eb3019d1c5c5_25 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第五十二条（节选）　消费者权益保护委员会和其他消费者组织不得从事商品经营和营利性服务，不得以收取费用或者其他牟取利益的方式向消费者推荐商品和服务。
两项禁止
-/
def check_eb3019d1c5c5_52 : Branch := ⟨.bb, "", "消费者权益保护委员会和其他消费者组织", "从事商品经营和营利性服务", "以收取费用或者其他牟取利益的方式向消费者推荐商品和服务"⟩
theorem rule_eb3019d1c5c5_52 (e) :
    evaluate check_eb3019d1c5c5_52 e = .opposed ↔ Violated check_eb3019d1c5c5_52 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_52 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第六十二条（节选）　造成严重精神损害的，应当依法给予精神损害赔偿。
分句条件义务
-/
def check_eb3019d1c5c5_62 : Branch := ⟨.d, "造成严重精神损害的", "", "依法给予精神损害赔偿", ""⟩
theorem rule_eb3019d1c5c5_62 (e) :
    evaluate check_eb3019d1c5c5_62 e = .opposed ↔ Violated check_eb3019d1c5c5_62 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第六十三条（节选）　经营者非法向他人提供消费者个人信息的，应当给予消费者经济赔偿；
分句条件义务
-/
def check_eb3019d1c5c5_63 : Branch := ⟨.d, "经营者非法向他人提供消费者个人信息的", "", "给予消费者经济赔偿", ""⟩
theorem rule_eb3019d1c5c5_63 (e) :
    evaluate check_eb3019d1c5c5_63 e = .opposed ↔ Violated check_eb3019d1c5c5_63 e :=
  conflict_iff _ _
example : tests check_eb3019d1c5c5_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第九条（节选）　符合条件的，应当依法评定为烈士。
分句条件义务
-/
def check_797aea3f5e44_9 : Branch := ⟨.d, "符合条件的", "", "依法评定为烈士", ""⟩
theorem rule_797aea3f5e44_9 (e) :
    evaluate check_797aea3f5e44_9 e = .opposed ↔ Violated check_797aea3f5e44_9 e :=
  conflict_iff _ _
example : tests check_797aea3f5e44_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十四条（节选）　确需修改的，建设单位应当向住房和城乡建设部门重新申请消防设计审查。
分句条件义务
-/
def check_797aea3f5e44_34 : Branch := ⟨.d, "确需修改的", "建设单位", "向住房和城乡建设部门重新申请消防设计审查", ""⟩
theorem rule_797aea3f5e44_34 (e) :
    evaluate check_797aea3f5e44_34 e = .opposed ↔ Violated check_797aea3f5e44_34 e :=
  conflict_iff _ _
example : tests check_797aea3f5e44_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十二条（节选）　火灾事故调查中发现火灾有关责任单位和个人严重违反消防法律、法规的，应当按照规定纳入信用记录，实施失信联合惩戒。
分句条件义务
-/
def check_797aea3f5e44_62 : Branch := ⟨.d, "火灾事故调查中发现火灾有关责任单位和个人严重违反消防法律、法规的", "", "按照规定纳入信用记录，实施失信联合惩戒", ""⟩
theorem rule_797aea3f5e44_62 (e) :
    evaluate check_797aea3f5e44_62 e = .opposed ↔ Violated check_797aea3f5e44_62 e :=
  conflict_iff _ _
example : tests check_797aea3f5e44_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十六条（节选）　涉及国家秘密和商业秘密的，消防监督检查人员应当保密。
分句条件义务
-/
def check_797aea3f5e44_66 : Branch := ⟨.d, "涉及国家秘密和商业秘密的", "消防监督检查人员", "保密", ""⟩
theorem rule_797aea3f5e44_66 (e) :
    evaluate check_797aea3f5e44_66 e = .opposed ↔ Violated check_797aea3f5e44_66 e :=
  conflict_iff _ _
example : tests check_797aea3f5e44_66 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十七条（节选）　有关部门接到报告后，应当及时处理。
分句条件义务
-/
def check_797aea3f5e44_67 : Branch := ⟨.d, "有关部门接到报告后", "", "及时处理", ""⟩
theorem rule_797aea3f5e44_67 (e) :
    evaluate check_797aea3f5e44_67 e = .opposed ↔ Violated check_797aea3f5e44_67 e :=
  conflict_iff _ _
example : tests check_797aea3f5e44_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第十三条（节选）　建设该类项目的，应当事前征得省人民政府生态环境行政主管部门的同意，并按照规定办理有关手续。
条件下的两项义务
-/
def check_4cf22a455649_13 : Branch := ⟨.dd, "建设该类项目的", "", "事前征得省人民政府生态环境行政主管部门的同意", "按照规定办理有关手续"⟩
theorem rule_4cf22a455649_13 (e) :
    evaluate check_4cf22a455649_13 e = .opposed ↔ Violated check_4cf22a455649_13 e :=
  conflict_iff _ _
example : tests check_4cf22a455649_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十六条（节选）　造成渔业污染事故的，应当向事故发生地的渔业部门报告，接受调查处理。
分句条件义务
-/
def check_4cf22a455649_26 : Branch := ⟨.d, "造成渔业污染事故的", "", "向事故发生地的渔业部门报告，接受调查处理", ""⟩
theorem rule_4cf22a455649_26 (e) :
    evaluate check_4cf22a455649_26 e = .opposed ↔ Violated check_4cf22a455649_26 e :=
  conflict_iff _ _
example : tests check_4cf22a455649_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十七条（节选）　生态环境行政主管部门和有关部门接到水污染事故报告后，应当及时向本级人民政府报告，并抄送有关部门。
条件下的两项义务
-/
def check_4cf22a455649_27 : Branch := ⟨.dd, "生态环境行政主管部门和有关部门接到水污染事故报告后", "", "及时向本级人民政府报告", "抄送有关部门"⟩
theorem rule_4cf22a455649_27 (e) :
    evaluate check_4cf22a455649_27 e = .opposed ↔ Violated check_4cf22a455649_27 e :=
  conflict_iff _ _
example : tests check_4cf22a455649_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十八条（节选）　饮用水源受到污染可能威胁供水安全的，生态环境行政主管部门应当责令有关排污单位采取停止排放水污染物等措施，并通报饮用水供水单位和住房城乡建设、卫生健康、水行政等部门；
条件下的两项义务
-/
def check_4cf22a455649_28 : Branch := ⟨.dd, "饮用水源受到污染可能威胁供水安全的", "生态环境行政主管部门", "责令有关排污单位采取停止排放水污染物等措施", "通报饮用水供水单位和住房城乡建设、卫生健康、水行政等部门"⟩
theorem rule_4cf22a455649_28 (e) :
    evaluate check_4cf22a455649_28 e = .opposed ↔ Violated check_4cf22a455649_28 e :=
  conflict_iff _ _
example : tests check_4cf22a455649_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十九条（节选）　直接或者间接向水体排放污染物的，应当按照规定取得排污许可证；
分句条件义务
-/
def check_4cf22a455649_29 : Branch := ⟨.d, "直接或者间接向水体排放污染物的", "", "按照规定取得排污许可证", ""⟩
theorem rule_4cf22a455649_29 (e) :
    evaluate check_4cf22a455649_29 e = .opposed ↔ Violated check_4cf22a455649_29 e :=
  conflict_iff _ _
example : tests check_4cf22a455649_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第二十一条（节选）　已经围垦或者圈圩养殖的，有管辖权的人民政府应当按照湖泊保护规划、防洪规划和湖泊生态恢复的要求，制定实施退地还湖、退耕还湖、退圩还湖方案。
分句条件义务
-/
def check_859254ef0180_21 : Branch := ⟨.d, "已经围垦或者圈圩养殖的", "有管辖权的人民政府", "按照湖泊保护规划、防洪规划和湖泊生态恢复的要求，制定实施退地还湖、退耕还湖、退圩还湖方案", ""⟩
theorem rule_859254ef0180_21 (e) :
    evaluate check_859254ef0180_21 e = .opposed ↔ Violated check_859254ef0180_21 e :=
  conflict_iff _ _
example : tests check_859254ef0180_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第四十三条（节选）　有关部门接到检举和举报后，应当按规定核查、处理；
分句条件义务
-/
def check_859254ef0180_43 : Branch := ⟨.d, "有关部门接到检举和举报后", "", "按规定核查、处理", ""⟩
theorem rule_859254ef0180_43 (e) :
    evaluate check_859254ef0180_43 e = .opposed ↔ Violated check_859254ef0180_43 e :=
  conflict_iff _ _
example : tests check_859254ef0180_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十五条（节选）　发现吸烟的，应当即时劝阻。
分句条件义务
-/
def check_e5f7a5454c9e_35 : Branch := ⟨.d, "发现吸烟的", "", "即时劝阻", ""⟩
theorem rule_e5f7a5454c9e_35 (e) :
    evaluate check_e5f7a5454c9e_35 e = .opposed ↔ Violated check_e5f7a5454c9e_35 e :=
  conflict_iff _ _
example : tests check_e5f7a5454c9e_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十二条（节选）　采用书面征求意见形式的，应当将征求意见书送达每一位业主；
分句条件义务
-/
def check_4e5abe519af4_22 : Branch := ⟨.d, "采用书面征求意见形式的", "", "将征求意见书送达每一位业主", ""⟩
theorem rule_4e5abe519af4_22 (e) :
    evaluate check_4e5abe519af4_22 e = .opposed ↔ Violated check_4e5abe519af4_22 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第三十六条（节选）　发现问题的，应当要求业主委员会予以纠正。
分句条件义务
-/
def check_4e5abe519af4_36 : Branch := ⟨.d, "发现问题的", "", "要求业主委员会予以纠正", ""⟩
theorem rule_4e5abe519af4_36 (e) :
    evaluate check_4e5abe519af4_36 e = .opposed ↔ Violated check_4e5abe519af4_36 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十四条（节选）　建设单位销售物业时，应当在销售场所将经批准的规划设计方案、物业管理区域的划分、临时管理规约及物业服务用房和物业共用部位、共用设施设备、前期物业服务合同等相关材料予以公示，并向物业买受人提供书面公示材料。
条件下的两项义务
-/
def check_4e5abe519af4_44 : Branch := ⟨.dd, "建设单位销售物业时", "", "在销售场所将经批准的规划设计方案、物业管理区域的划分、临时管理规约及物业服务用房和物业共用部位、共用设施设备、前期物业服务合同等相关材料予以公示", "向物业买受人提供书面公示材料"⟩
theorem rule_4e5abe519af4_44 (e) :
    evaluate check_4e5abe519af4_44 e = .opposed ↔ Violated check_4e5abe519af4_44 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第五十四条（节选）　建设单位在组织竣工验收时，应当通知供水、供电、供气、供热、通信等专业经营单位参加；
分句条件义务
-/
def check_4e5abe519af4_54 : Branch := ⟨.d, "建设单位在组织竣工验收时", "", "通知供水、供电、供气、供热、通信等专业经营单位参加", ""⟩
theorem rule_4e5abe519af4_54 (e) :
    evaluate check_4e5abe519af4_54 e = .opposed ↔ Violated check_4e5abe519af4_54 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第五十八条（节选）　物业服务企业提供个性化服务的，应当将个性化服务的内容、收费标准等事项进行公示，按照自愿原则与业主另行约定。
分句条件义务
-/
def check_4e5abe519af4_58 : Branch := ⟨.d, "物业服务企业提供个性化服务的", "", "将个性化服务的内容、收费标准等事项进行公示，按照自愿原则与业主另行约定", ""⟩
theorem rule_4e5abe519af4_58 (e) :
    evaluate check_4e5abe519af4_58 e = .opposed ↔ Violated check_4e5abe519af4_58 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第六十六条（节选）　被解聘的物业服务企业不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务企业进场服务。
两项禁止
-/
def check_4e5abe519af4_66 : Branch := ⟨.bb, "", "被解聘的物业服务企业", "以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接", "以任何理由阻挠新物业服务企业进场服务"⟩
theorem rule_4e5abe519af4_66 (e) :
    evaluate check_4e5abe519af4_66 e = .opposed ↔ Violated check_4e5abe519af4_66 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_66 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十条（节选）　实行酬金制收费方式的，物业服务企业应当对物业服务各项资金的收支建立台账，并接受业主委员会的核查。
条件下的两项义务
-/
def check_4e5abe519af4_70 : Branch := ⟨.dd, "实行酬金制收费方式的", "物业服务企业", "对物业服务各项资金的收支建立台账", "接受业主委员会的核查"⟩
theorem rule_4e5abe519af4_70 (e) :
    evaluate check_4e5abe519af4_70 e = .opposed ↔ Violated check_4e5abe519af4_70 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十一条（节选）　物业管理区域内供水、供电、供燃气、供热等专业经营单位应当按照最终用户使用的计量器具显示的量值向其收取费用，不得转嫁户外管线或者其他设施的损耗和损失。
义务与禁止
-/
def check_4e5abe519af4_71 : Branch := ⟨.db, "", "物业管理区域内供水、供电、供燃气、供热等专业经营单位", "按照最终用户使用的计量器具显示的量值向其收取费用", "转嫁户外管线或者其他设施的损耗和损失"⟩
theorem rule_4e5abe519af4_71 (e) :
    evaluate check_4e5abe519af4_71 e = .opposed ↔ Violated check_4e5abe519af4_71 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_71 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十条（节选）　发现异常情况时，应当立即处置并及时告知用户和物业服务企业。
分句条件义务
-/
def check_4e5abe519af4_90 : Branch := ⟨.d, "发现异常情况时", "", "立即处置并及时告知用户和物业服务企业", ""⟩
theorem rule_4e5abe519af4_90 (e) :
    evaluate check_4e5abe519af4_90 e = .opposed ↔ Violated check_4e5abe519af4_90 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_90 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十七条（节选）　物业共有部分维修、更新和改造的，相邻业主、物业使用人应当予以配合；
分句条件义务
-/
def check_4e5abe519af4_97 : Branch := ⟨.d, "物业共有部分维修、更新和改造的", "相邻业主、物业使用人", "予以配合", ""⟩
theorem rule_4e5abe519af4_97 (e) :
    evaluate check_4e5abe519af4_97 e = .opposed ↔ Violated check_4e5abe519af4_97 e :=
  conflict_iff _ _
example : tests check_4e5abe519af4_97 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十条（节选）　经营旅馆业、公章刻制业的，应当向所在地县级人民政府公安机关提出申请，取得特种行业许可证。
分句条件义务
-/
def check_87282fd196db_10 : Branch := ⟨.d, "经营旅馆业、公章刻制业的", "", "向所在地县级人民政府公安机关提出申请，取得特种行业许可证", ""⟩
theorem rule_87282fd196db_10 (e) :
    evaluate check_87282fd196db_10 e = .opposed ↔ Violated check_87282fd196db_10 e :=
  conflict_iff _ _
example : tests check_87282fd196db_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十二条（节选）　暂不具备实时传输条件的，应当按照公安机关的规定，定期报送相关信息。
分句条件义务
-/
def check_87282fd196db_12 : Branch := ⟨.d, "暂不具备实时传输条件的", "", "按照公安机关的规定，定期报送相关信息", ""⟩
theorem rule_87282fd196db_12 (e) :
    evaluate check_87282fd196db_12 e = .opposed ↔ Violated check_87282fd196db_12 e :=
  conflict_iff _ _
example : tests check_87282fd196db_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第十四条（节选）　技术机构应当对其提出的技术评估意见负责，不得向建设单位、从事环境影响评价工作的单位收取任何费用。
义务与禁止
-/
def check_9818ce7a0287_14 : Branch := ⟨.db, "", "技术机构", "对其提出的技术评估意见负责", "向建设单位、从事环境影响评价工作的单位收取任何费用"⟩
theorem rule_9818ce7a0287_14 (e) :
    evaluate check_9818ce7a0287_14 e = .opposed ↔ Violated check_9818ce7a0287_14 e :=
  conflict_iff _ _
example : tests check_9818ce7a0287_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第三十二条（节选）　因建设项目新增重点污染物排放量导致建设项目所在地重点污染物排放总量超过控制指标的，建设项目所在地市、县（区）人民政府应当通过削减已有排污单位的重点污染物排放量予以控制，并报上一级人民政府生态环境主管部门核准。
条件下的两项义务
-/
def check_9818ce7a0287_32 : Branch := ⟨.dd, "因建设项目新增重点污染物排放量导致建设项目所在地重点污染物排放总量超过控制指标的", "建设项目所在地市、县（区）人民政府", "通过削减已有排污单位的重点污染物排放量予以控制", "报上一级人民政府生态环境主管部门核准"⟩
theorem rule_9818ce7a0287_32 (e) :
    evaluate check_9818ce7a0287_32 e = .opposed ↔ Violated check_9818ce7a0287_32 e :=
  conflict_iff _ _
example : tests check_9818ce7a0287_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第四十条（节选）　环境监测设备和防治污染设施运营维护机构、建设项目竣工环境保护验收监测（调查）机构不得违反环境监测技术规范，不得弄虚作假和篡改、伪造监测数据。
两项禁止
-/
def check_9818ce7a0287_40 : Branch := ⟨.bb, "", "环境监测设备和防治污染设施运营维护机构、建设项目竣工环境保护验收监测（调查）机构", "违反环境监测技术规范", "弄虚作假和篡改、伪造监测数据"⟩
theorem rule_9818ce7a0287_40 (e) :
    evaluate check_9818ce7a0287_40 e = .opposed ↔ Violated check_9818ce7a0287_40 e :=
  conflict_iff _ _
example : tests check_9818ce7a0287_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第四十五条（节选）　本省境内跨行政区域的河流发生水污染纠纷后，其上下游县级以上人民政府应当及时协商解决；
分句条件义务
-/
def check_9818ce7a0287_45 : Branch := ⟨.d, "本省境内跨行政区域的河流发生水污染纠纷后", "其上下游县级以上人民政府", "及时协商解决", ""⟩
theorem rule_9818ce7a0287_45 (e) :
    evaluate check_9818ce7a0287_45 e = .opposed ↔ Violated check_9818ce7a0287_45 e :=
  conflict_iff _ _
example : tests check_9818ce7a0287_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十条（节选）　设区的市、县（市、区）人民政府在组织编制国土空间规划时，应当统筹规划生活垃圾分类投放、收集、转运、处理设施布局，并优先安排用地。
条件下的两项义务
-/
def check_10eb88f5813f_10 : Branch := ⟨.dd, "设区的市、县（市、区）人民政府在组织编制国土空间规划时", "", "统筹规划生活垃圾分类投放、收集、转运、处理设施布局", "优先安排用地"⟩
theorem rule_10eb88f5813f_10 (e) :
    evaluate check_10eb88f5813f_10 e = .opposed ↔ Violated check_10eb88f5813f_10 e :=
  conflict_iff _ _
example : tests check_10eb88f5813f_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第二十五条（节选）　任何单位和个人不得胁迫、指使、协助他人窃电或者向他人传授窃电方法，不得制造、销售窃电装置。
两项禁止
-/
def check_d623e5a040e0_25 : Branch := ⟨.bb, "", "任何单位和个人", "胁迫、指使、协助他人窃电或者向他人传授窃电方法", "制造、销售窃电装置"⟩
theorem rule_d623e5a040e0_25 (e) :
    evaluate check_d623e5a040e0_25 e = .opposed ↔ Violated check_d623e5a040e0_25 e :=
  conflict_iff _ _
example : tests check_d623e5a040e0_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十三条（节选）　电力行政主管部门的执法人员实施监督检查时，应当有两名以上人员参加，并主动出示省人民政府统一制发的行政执法证件。
条件下的两项义务
-/
def check_d623e5a040e0_33 : Branch := ⟨.dd, "电力行政主管部门的执法人员实施监督检查时", "", "有两名以上人员参加", "主动出示省人民政府统一制发的行政执法证件"⟩
theorem rule_d623e5a040e0_33 (e) :
    evaluate check_d623e5a040e0_33 e = .opposed ↔ Violated check_d623e5a040e0_33 e :=
  conflict_iff _ _
example : tests check_d623e5a040e0_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第四十一条（节选）　给用户造成经济损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_d623e5a040e0_41 : Branch := ⟨.d, "给用户造成经济损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_d623e5a040e0_41 (e) :
    evaluate check_d623e5a040e0_41 e = .opposed ↔ Violated check_d623e5a040e0_41 e :=
  conflict_iff _ _
example : tests check_d623e5a040e0_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十五条（节选）　对申请材料不齐全的，应当一次性书面告知申请人补正相关材料。
分句条件义务
-/
def check_8b0b2a698710_15 : Branch := ⟨.d, "对申请材料不齐全的", "", "一次性书面告知申请人补正相关材料", ""⟩
theorem rule_8b0b2a698710_15 (e) :
    evaluate check_8b0b2a698710_15 e = .opposed ↔ Violated check_8b0b2a698710_15 e :=
  conflict_iff _ _
example : tests check_8b0b2a698710_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十二条（节选）　遇有交通警察现场指挥时，应当按照交通警察的指挥通行；
分句条件义务
-/
def check_8b0b2a698710_22 : Branch := ⟨.d, "遇有交通警察现场指挥时", "", "按照交通警察的指挥通行", ""⟩
theorem rule_8b0b2a698710_22 (e) :
    evaluate check_8b0b2a698710_22 e = .opposed ↔ Violated check_8b0b2a698710_22 e :=
  conflict_iff _ _
example : tests check_8b0b2a698710_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十五条（节选）　沿街单位应当规范、有序停放电动自行车，不得随意停放。
义务与禁止
-/
def check_8b0b2a698710_25 : Branch := ⟨.db, "", "沿街单位", "规范、有序停放电动自行车", "随意停放"⟩
theorem rule_8b0b2a698710_25 (e) :
    evaluate check_8b0b2a698710_25 e = .opposed ↔ Violated check_8b0b2a698710_25 e :=
  conflict_iff _ _
example : tests check_8b0b2a698710_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十七条（节选）　已经建成的城市道路没有建设非机动车道的，应当采取措施逐步建设。
分句条件义务
-/
def check_8b0b2a698710_27 : Branch := ⟨.d, "已经建成的城市道路没有建设非机动车道的", "", "采取措施逐步建设", ""⟩
theorem rule_8b0b2a698710_27 (e) :
    evaluate check_8b0b2a698710_27 e = .opposed ↔ Violated check_8b0b2a698710_27 e :=
  conflict_iff _ _
example : tests check_8b0b2a698710_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十四条（节选）　调解不成的，应当依法作出行政裁决。
分句条件义务
-/
def check_ba9d82092c0d_24 : Branch := ⟨.d, "调解不成的", "", "依法作出行政裁决", ""⟩
theorem rule_ba9d82092c0d_24 (e) :
    evaluate check_ba9d82092c0d_24 e = .opposed ↔ Violated check_ba9d82092c0d_24 e :=
  conflict_iff _ _
example : tests check_ba9d82092c0d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十六条（节选）　需要排放污染物的，必须符合国家和地方规定的排污标准。
分句条件义务
-/
def check_a5e857bb1b65_36 : Branch := ⟨.d, "需要排放污染物的", "", "符合国家和地方规定的排污标准", ""⟩
theorem rule_a5e857bb1b65_36 (e) :
    evaluate check_a5e857bb1b65_36 e = .opposed ↔ Violated check_a5e857bb1b65_36 e :=
  conflict_iff _ _
example : tests check_a5e857bb1b65_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十条（节选）　破坏地表植被的，应当及时恢复。
分句条件义务
-/
def check_113bc7058f59_10 : Branch := ⟨.d, "破坏地表植被的", "", "及时恢复", ""⟩
theorem rule_113bc7058f59_10 (e) :
    evaluate check_113bc7058f59_10 e = .opposed ↔ Violated check_113bc7058f59_10 e :=
  conflict_iff _ _
example : tests check_113bc7058f59_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十二条（节选）　采矿权人对矿区生态修复方案作出调整的，应当按照国家规定报原矿业权出让部门备案；
分句条件义务
-/
def check_113bc7058f59_12 : Branch := ⟨.d, "采矿权人对矿区生态修复方案作出调整的", "", "按照国家规定报原矿业权出让部门备案", ""⟩
theorem rule_113bc7058f59_12 (e) :
    evaluate check_113bc7058f59_12 e = .opposed ↔ Violated check_113bc7058f59_12 e :=
  conflict_iff _ _
example : tests check_113bc7058f59_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第二十条（节选）　在历史遗留的废弃矿区生态保护修复过程中，应当按照国家有关规定控制新采挖范围和新产生土石料数量，防止过度治理对地形地貌、植被水体等造成新的破坏。
分句条件义务
-/
def check_113bc7058f59_20 : Branch := ⟨.d, "在历史遗留的废弃矿区生态保护修复过程中", "", "按照国家有关规定控制新采挖范围和新产生土石料数量，防止过度治理对地形地貌、植被水体等造成新的破坏", ""⟩
theorem rule_113bc7058f59_20 (e) :
    evaluate check_113bc7058f59_20 e = .opposed ↔ Violated check_113bc7058f59_20 e :=
  conflict_iff _ _
example : tests check_113bc7058f59_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第二十一条（节选）　涉及土地利用现状地类、面积变化的，应当依法核定变更，并办理相关手续。
条件下的两项义务
-/
def check_113bc7058f59_21 : Branch := ⟨.dd, "涉及土地利用现状地类、面积变化的", "", "依法核定变更", "办理相关手续"⟩
theorem rule_113bc7058f59_21 (e) :
    evaluate check_113bc7058f59_21 e = .opposed ↔ Violated check_113bc7058f59_21 e :=
  conflict_iff _ _
example : tests check_113bc7058f59_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第二十九条（节选）　发现驾驶人员有吸毒行为的，应当责令其停止驾驶，并向公安机关报告。
条件下的两项义务
-/
def check_5438c35b5889_29 : Branch := ⟨.dd, "发现驾驶人员有吸毒行为的", "", "责令其停止驾驶", "向公安机关报告"⟩
theorem rule_5438c35b5889_29 (e) :
    evaluate check_5438c35b5889_29 e = .opposed ↔ Violated check_5438c35b5889_29 e :=
  conflict_iff _ _
example : tests check_5438c35b5889_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十条（节选）　县级以上人民政府有关部门接到突发事件信息报告后，应当按照应急预案等规定向本级人民政府和上一级主管部门报告；
分句条件义务
-/
def check_afac3910cb48_20 : Branch := ⟨.d, "县级以上人民政府有关部门接到突发事件信息报告后", "", "按照应急预案等规定向本级人民政府和上一级主管部门报告", ""⟩
theorem rule_afac3910cb48_20 (e) :
    evaluate check_afac3910cb48_20 e = .opposed ↔ Violated check_afac3910cb48_20 e :=
  conflict_iff _ _
example : tests check_afac3910cb48_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十三条（节选）　突发事件发生地受灾人员需要过渡性安置的，履行统一领导职责或者组织处置突发事件的人民政府应当根据突发事件发生地的实际情况，做好安置工作。
分句条件义务
-/
def check_afac3910cb48_33 : Branch := ⟨.d, "突发事件发生地受灾人员需要过渡性安置的", "履行统一领导职责或者组织处置突发事件的人民政府", "根据突发事件发生地的实际情况，做好安置工作", ""⟩
theorem rule_afac3910cb48_33 (e) :
    evaluate check_afac3910cb48_33 e = .opposed ↔ Violated check_afac3910cb48_33 e :=
  conflict_iff _ _
example : tests check_afac3910cb48_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十五条（节选）　开展恢复重建工作需要上一级人民政府支持的，上一级人民政府应当根据情况提供资金、物资支持和技术指导，组织其他地区提供必要的支援。
分句条件义务
-/
def check_afac3910cb48_35 : Branch := ⟨.d, "开展恢复重建工作需要上一级人民政府支持的", "上一级人民政府", "根据情况提供资金、物资支持和技术指导，组织其他地区提供必要的支援", ""⟩
theorem rule_afac3910cb48_35 (e) :
    evaluate check_afac3910cb48_35 e = .opposed ↔ Violated check_afac3910cb48_35 e :=
  conflict_iff _ _
example : tests check_afac3910cb48_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第十七条（节选）　不符合绿色建筑标准等级相关要求的，不得通过竣工验收。
分句条件禁止
-/
def check_f0a440e9a47d_17 : Branch := ⟨.b, "不符合绿色建筑标准等级相关要求的", "", "通过竣工验收", ""⟩
theorem rule_f0a440e9a47d_17 (e) :
    evaluate check_f0a440e9a47d_17 e = .opposed ↔ Violated check_f0a440e9a47d_17 e :=
  conflict_iff _ _
example : tests check_f0a440e9a47d_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第十二条（节选）　属于危险房屋的，不得出租，不得用于生产经营、公益事业及其他涉及公共安全的活动。
条件下的两项禁止
-/
def check_79468768a60d_12 : Branch := ⟨.bb, "属于危险房屋的", "", "出租", "用于生产经营、公益事业及其他涉及公共安全的活动"⟩
theorem rule_79468768a60d_12 (e) :
    evaluate check_79468768a60d_12 e = .opposed ↔ Violated check_79468768a60d_12 e :=
  conflict_iff _ _
example : tests check_79468768a60d_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第八条（节选）　接到举报后，应当及时处理，并向举报人反馈处理结果。
条件下的两项义务
-/
def check_bbd6fd231906_8 : Branch := ⟨.dd, "接到举报后", "", "及时处理", "向举报人反馈处理结果"⟩
theorem rule_bbd6fd231906_8 (e) :
    evaluate check_bbd6fd231906_8 e = .opposed ↔ Violated check_bbd6fd231906_8 e :=
  conflict_iff _ _
example : tests check_bbd6fd231906_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十二条（节选）　制定地方节能标准时，应当会同省人民政府节能主管部门和其他有关部门进行。
分句条件义务
-/
def check_2b082d3eb167_12 : Branch := ⟨.d, "制定地方节能标准时", "", "会同省人民政府节能主管部门和其他有关部门进行", ""⟩
theorem rule_2b082d3eb167_12 (e) :
    evaluate check_2b082d3eb167_12 e = .opposed ↔ Violated check_2b082d3eb167_12 e :=
  conflict_iff _ _
example : tests check_2b082d3eb167_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第三十六条（节选）　电、煤气、天然气、煤等能源生产、经营单位应当按照国家规定计量、收费，不得向本单位职工无偿提供能源。
义务与禁止
-/
def check_2b082d3eb167_36 : Branch := ⟨.db, "", "电、煤气、天然气、煤等能源生产、经营单位", "按照国家规定计量、收费", "向本单位职工无偿提供能源"⟩
theorem rule_2b082d3eb167_36 (e) :
    evaluate check_2b082d3eb167_36 e = .opposed ↔ Violated check_2b082d3eb167_36 e :=
  conflict_iff _ _
example : tests check_2b082d3eb167_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第九条（节选）　不属于本街道职权范围的，应当向常务委员会报告并按照有关规定办理。
分句条件义务
-/
def check_ec58fb61238f_9 : Branch := ⟨.d, "不属于本街道职权范围的", "", "向常务委员会报告并按照有关规定办理", ""⟩
theorem rule_ec58fb61238f_9 (e) :
    evaluate check_ec58fb61238f_9 e = .opposed ↔ Violated check_ec58fb61238f_9 e :=
  conflict_iff _ _
example : tests check_ec58fb61238f_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十二条（节选）　任何组织和个人不得歪曲、丑化、亵渎、否定见义勇为人员事迹和精神，不得侮辱、诽谤见义勇为人员。
两项禁止
-/
def check_24a5bc6495e9_22 : Branch := ⟨.bb, "", "任何组织和个人", "歪曲、丑化、亵渎、否定见义勇为人员事迹和精神", "侮辱、诽谤见义勇为人员"⟩
theorem rule_24a5bc6495e9_22 (e) :
    evaluate check_24a5bc6495e9_22 e = .opposed ↔ Violated check_24a5bc6495e9_22 e :=
  conflict_iff _ _
example : tests check_24a5bc6495e9_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十四条（节选）　医疗机构和医务人员应当及时组织抢救和治疗，不得拒绝、推诿或者拖延。
义务与禁止
-/
def check_24a5bc6495e9_24 : Branch := ⟨.db, "", "医疗机构和医务人员", "及时组织抢救和治疗", "拒绝、推诿或者拖延"⟩
theorem rule_24a5bc6495e9_24 (e) :
    evaluate check_24a5bc6495e9_24 e = .opposed ↔ Violated check_24a5bc6495e9_24 e :=
  conflict_iff _ _
example : tests check_24a5bc6495e9_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十二条（节选）　见义勇为人员申请从事个体经营的，市场监督管理、税务等有关部门应当优先依法办理证照，并依法减免有关费用。
条件下的两项义务
-/
def check_24a5bc6495e9_32 : Branch := ⟨.dd, "见义勇为人员申请从事个体经营的", "市场监督管理、税务等有关部门", "优先依法办理证照", "依法减免有关费用"⟩
theorem rule_24a5bc6495e9_32 (e) :
    evaluate check_24a5bc6495e9_32 e = .opposed ↔ Violated check_24a5bc6495e9_32 e :=
  conflict_iff _ _
example : tests check_24a5bc6495e9_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十三条（节选）　因见义勇为致使本人或者其亲属人身、财产安全受到威胁的，公安机关应当采取有效措施予以保护；
分句条件义务
-/
def check_24a5bc6495e9_33 : Branch := ⟨.d, "因见义勇为致使本人或者其亲属人身、财产安全受到威胁的", "公安机关", "采取有效措施予以保护", ""⟩
theorem rule_24a5bc6495e9_33 (e) :
    evaluate check_24a5bc6495e9_33 e = .opposed ↔ Violated check_24a5bc6495e9_33 e :=
  conflict_iff _ _
example : tests check_24a5bc6495e9_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十五条（节选）　新增制造、修理项目时，应当重新办证。
分句条件义务
-/
def check_e8ba5ef856ed_25 : Branch := ⟨.d, "新增制造、修理项目时", "", "重新办证", ""⟩
theorem rule_e8ba5ef856ed_25 (e) :
    evaluate check_e8ba5ef856ed_25 e = .opposed ↔ Violated check_e8ba5ef856ed_25 e :=
  conflict_iff _ _
example : tests check_e8ba5ef856ed_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十七条（节选）　未经检定或者检定不合格的，不得销售和使用。
分句条件禁止
-/
def check_e8ba5ef856ed_27 : Branch := ⟨.b, "未经检定或者检定不合格的", "", "销售和使用", ""⟩
theorem rule_e8ba5ef856ed_27 (e) :
    evaluate check_e8ba5ef856ed_27 e = .opposed ↔ Violated check_e8ba5ef856ed_27 e :=
  conflict_iff _ _
example : tests check_e8ba5ef856ed_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十四条（节选）　经营者经营以量值结算的商品的，应当配备符合国家规定的计量器具；
分句条件义务
-/
def check_e8ba5ef856ed_34 : Branch := ⟨.d, "经营者经营以量值结算的商品的", "", "配备符合国家规定的计量器具", ""⟩
theorem rule_e8ba5ef856ed_34 (e) :
    evaluate check_e8ba5ef856ed_34 e = .opposed ↔ Violated check_e8ba5ef856ed_34 e :=
  conflict_iff _ _
example : tests check_e8ba5ef856ed_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第二十二条（节选）　财政部门在作出处理决定之前，应当告知监督对象作出处理决定的事实、理由及依据，并告知监督对象依法享有的权利。
条件下的两项义务
-/
def check_76ddd516d4d6_22 : Branch := ⟨.dd, "财政部门在作出处理决定之前", "", "告知监督对象作出处理决定的事实、理由及依据", "告知监督对象依法享有的权利"⟩
theorem rule_76ddd516d4d6_22 (e) :
    evaluate check_76ddd516d4d6_22 e = .opposed ↔ Violated check_76ddd516d4d6_22 e :=
  conflict_iff _ _
example : tests check_76ddd516d4d6_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第十四条（节选）　当运输过程中发生侵害旅客人身、财产安全的治安违法行为时，客运经营者应当及时向公安机关报告，并配合公安机关依法处理。
条件下的两项义务
-/
def check_36842c2a0965_14 : Branch := ⟨.dd, "当运输过程中发生侵害旅客人身、财产安全的治安违法行为时", "客运经营者", "及时向公安机关报告", "配合公安机关依法处理"⟩
theorem rule_36842c2a0965_14 (e) :
    evaluate check_36842c2a0965_14 e = .opposed ↔ Violated check_36842c2a0965_14 e :=
  conflict_iff _ _
example : tests check_36842c2a0965_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第四十条（节选）　经整改仍不符合经营许可条件的，应当依法撤销其快递业务经营许可。
分句条件义务
-/
def check_38ca8aab94c8_40 : Branch := ⟨.d, "经整改仍不符合经营许可条件的", "", "依法撤销其快递业务经营许可", ""⟩
theorem rule_38ca8aab94c8_40 (e) :
    evaluate check_38ca8aab94c8_40 e = .opposed ↔ Violated check_38ca8aab94c8_40 e :=
  conflict_iff _ _
example : tests check_38ca8aab94c8_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十二条（节选）　确需新建、改建、扩建建筑物、构筑物的，应当依法报经自然资源主管部门批准；
分句条件义务
-/
def check_312269b9ddcc_12 : Branch := ⟨.d, "确需新建、改建、扩建建筑物、构筑物的", "", "依法报经自然资源主管部门批准", ""⟩
theorem rule_312269b9ddcc_12 (e) :
    evaluate check_312269b9ddcc_12 e = .opposed ↔ Violated check_312269b9ddcc_12 e :=
  conflict_iff _ _
example : tests check_312269b9ddcc_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十五条（节选）　因安全保卫、应急救援、现场勘察、施工作业、气象探测等确需在上述区域开展飞行活动的，应当提前通知铁路运输企业，并按照规定采取必要的安全防护措施。
条件下的两项义务
-/
def check_312269b9ddcc_25 : Branch := ⟨.dd, "因安全保卫、应急救援、现场勘察、施工作业、气象探测等确需在上述区域开展飞行活动的", "", "提前通知铁路运输企业", "按照规定采取必要的安全防护措施"⟩
theorem rule_312269b9ddcc_25 (e) :
    evaluate check_312269b9ddcc_25 e = .opposed ↔ Violated check_312269b9ddcc_25 e :=
  conflict_iff _ _
example : tests check_312269b9ddcc_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第三十一条（节选）　新建、改建、扩建经过噪声敏感建筑物集中区域的铁路的，建设单位应当在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求。
分句条件义务
-/
def check_312269b9ddcc_31 : Branch := ⟨.d, "新建、改建、扩建经过噪声敏感建筑物集中区域的铁路的", "建设单位", "在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求", ""⟩
theorem rule_312269b9ddcc_31 (e) :
    evaluate check_312269b9ddcc_31 e = .opposed ↔ Violated check_312269b9ddcc_31 e :=
  conflict_iff _ _
example : tests check_312269b9ddcc_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四十二条（节选）　铁路运营指挥调度无线电频率受到干扰的，铁路运输企业应当立即采取排查措施并报告无线电管理机构、铁路监管部门；
分句条件义务
-/
def check_312269b9ddcc_42 : Branch := ⟨.d, "铁路运营指挥调度无线电频率受到干扰的", "铁路运输企业", "立即采取排查措施并报告无线电管理机构、铁路监管部门", ""⟩
theorem rule_312269b9ddcc_42 (e) :
    evaluate check_312269b9ddcc_42 e = .opposed ↔ Violated check_312269b9ddcc_42 e :=
  conflict_iff _ _
example : tests check_312269b9ddcc_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四十八条（节选）　不属于职责范围内的，应当及时通报铁路运输企业或者铁路监管部门依法处理。
分句条件义务
-/
def check_312269b9ddcc_48 : Branch := ⟨.d, "不属于职责范围内的", "", "及时通报铁路运输企业或者铁路监管部门依法处理", ""⟩
theorem rule_312269b9ddcc_48 (e) :
    evaluate check_312269b9ddcc_48 e = .opposed ↔ Violated check_312269b9ddcc_48 e :=
  conflict_iff _ _
example : tests check_312269b9ddcc_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十八条（节选）　船舶航行时，应当按照规定使用声响装置，并符合环境噪声污染防治有关要求。
条件下的两项义务
-/
def check_a0207cd7bf41_18 : Branch := ⟨.dd, "船舶航行时", "", "按照规定使用声响装置", "符合环境噪声污染防治有关要求"⟩
theorem rule_a0207cd7bf41_18 (e) :
    evaluate check_a0207cd7bf41_18 e = .opposed ↔ Violated check_a0207cd7bf41_18 e :=
  conflict_iff _ _
example : tests check_a0207cd7bf41_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十一条（节选）　地震工作主管部门接到报告后，应当立即登记、组织调查核实，并予以回复。
条件下的两项义务
-/
def check_ef08af2fbc0a_11 : Branch := ⟨.dd, "地震工作主管部门接到报告后", "", "立即登记、组织调查核实", "予以回复"⟩
theorem rule_ef08af2fbc0a_11 (e) :
    evaluate check_ef08af2fbc0a_11 e = .opposed ↔ Violated check_ef08af2fbc0a_11 e :=
  conflict_iff _ _
example : tests check_ef08af2fbc0a_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第二十七条（节选）　造成毁损或者灭失的，应当给予补偿。
分句条件义务
-/
def check_ef08af2fbc0a_27 : Branch := ⟨.d, "造成毁损或者灭失的", "", "给予补偿", ""⟩
theorem rule_ef08af2fbc0a_27 (e) :
    evaluate check_ef08af2fbc0a_27 e = .opposed ↔ Violated check_ef08af2fbc0a_27 e :=
  conflict_iff _ _
example : tests check_ef08af2fbc0a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第十八条（节选）　在集体协商期间，用人单位和劳动者应当维护正常的生产、经营活动，不得影响生产、工作秩序。
条件下的义务与禁止
-/
def check_cd8f31594cfb_18 : Branch := ⟨.db, "在集体协商期间", "用人单位和劳动者", "维护正常的生产、经营活动", "影响生产、工作秩序"⟩
theorem rule_cd8f31594cfb_18 (e) :
    evaluate check_cd8f31594cfb_18 e = .opposed ↔ Violated check_cd8f31594cfb_18 e :=
  conflict_iff _ _
example : tests check_cd8f31594cfb_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第十四条（节选）　非煤矿山项目投产前，建设单位应当负责组织建设工程竣工验收；
分句条件义务
-/
def check_9a6a6185dab3_14 : Branch := ⟨.d, "非煤矿山项目投产前", "建设单位", "负责组织建设工程竣工验收", ""⟩
theorem rule_9a6a6185dab3_14 (e) :
    evaluate check_9a6a6185dab3_14 e = .opposed ↔ Violated check_9a6a6185dab3_14 e :=
  conflict_iff _ _
example : tests check_9a6a6185dab3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第三十四条（节选）　非物质文化遗产项目涉及国家秘密的，应当依法予以保护；
分句条件义务
-/
def check_68013b865e6c_34 : Branch := ⟨.d, "非物质文化遗产项目涉及国家秘密的", "", "依法予以保护", ""⟩
theorem rule_68013b865e6c_34 (e) :
    evaluate check_68013b865e6c_34 e = .opposed ↔ Violated check_68013b865e6c_34 e :=
  conflict_iff _ _
example : tests check_68013b865e6c_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第三十九条（节选）　发现保护措施未能有效实施的，应当及时处理。
分句条件义务
-/
def check_68013b865e6c_39 : Branch := ⟨.d, "发现保护措施未能有效实施的", "", "及时处理", ""⟩
theorem rule_68013b865e6c_39 (e) :
    evaluate check_68013b865e6c_39 e = .opposed ↔ Violated check_68013b865e6c_39 e :=
  conflict_iff _ _
example : tests check_68013b865e6c_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十五条（节选）　执收单位根据法律、法规、规章的规定委托其他单位收取的，应当报本级人民政府财政部门备案；
分句条件义务
-/
def check_375558b297a5_15 : Branch := ⟨.d, "执收单位根据法律、法规、规章的规定委托其他单位收取的", "", "报本级人民政府财政部门备案", ""⟩
theorem rule_375558b297a5_15 (e) :
    evaluate check_375558b297a5_15 e = .opposed ↔ Violated check_375558b297a5_15 e :=
  conflict_iff _ _
example : tests check_375558b297a5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十六条（节选）　执收单位应当依照规定的范围、对象、标准、期限征收非税收入，不得多征、提前征收或者擅自减征、免征、缓征。
义务与禁止
-/
def check_375558b297a5_16 : Branch := ⟨.db, "", "执收单位", "依照规定的范围、对象、标准、期限征收非税收入", "多征、提前征收或者擅自减征、免征、缓征"⟩
theorem rule_375558b297a5_16 (e) :
    evaluate check_375558b297a5_16 e = .opposed ↔ Violated check_375558b297a5_16 e :=
  conflict_iff _ _
example : tests check_375558b297a5_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第二十五条（节选）　各级人民政府不得向执收单位下达非税收入指标，不得通过违规调库、乱收费、乱罚款等手段虚增财政收入。
两项禁止
-/
def check_375558b297a5_25 : Branch := ⟨.bb, "", "各级人民政府", "向执收单位下达非税收入指标", "通过违规调库、乱收费、乱罚款等手段虚增财政收入"⟩
theorem rule_375558b297a5_25 (e) :
    evaluate check_375558b297a5_25 e = .opposed ↔ Violated check_375558b297a5_25 e :=
  conflict_iff _ _
example : tests check_375558b297a5_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第四十七条（节选）　常务委员会听取和审议审计工作报告时，被审计部门主要负责人应当根据常务委员会的安排到会听取意见，并接受常务委员会组成人员的询问。
条件下的两项义务
-/
def check_b59635758246_47 : Branch := ⟨.dd, "常务委员会听取和审议审计工作报告时", "被审计部门主要负责人", "根据常务委员会的安排到会听取意见", "接受常务委员会组成人员的询问"⟩
theorem rule_b59635758246_47 (e) :
    evaluate check_b59635758246_47 e = .opposed ↔ Violated check_b59635758246_47 e :=
  conflict_iff _ _
example : tests check_b59635758246_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第十一条（节选）　接种单位对儿童实施接种时，应当查验预防接种证，并作好记录。
条件下的两项义务
-/
def check_03ed492b3fcc_11 : Branch := ⟨.dd, "接种单位对儿童实施接种时", "", "查验预防接种证", "作好记录"⟩
theorem rule_03ed492b3fcc_11 (e) :
    evaluate check_03ed492b3fcc_11 e = .opposed ↔ Violated check_03ed492b3fcc_11 e :=
  conflict_iff _ _
example : tests check_03ed492b3fcc_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第十八条（节选）　销售散装食品的，应当在摆放食品的位置、容器、外包装上，标注食品的名称、生产日期或者生产批号、保质期以及食品生产经营者的名称、地址、联系方式。
分句条件义务
-/
def check_fc44524b33ec_18 : Branch := ⟨.d, "销售散装食品的", "", "在摆放食品的位置、容器、外包装上，标注食品的名称、生产日期或者生产批号、保质期以及食品生产经营者的名称、地址、联系方式", ""⟩
theorem rule_fc44524b33ec_18 (e) :
    evaluate check_fc44524b33ec_18 e = .opposed ↔ Violated check_fc44524b33ec_18 e :=
  conflict_iff _ _
example : tests check_fc44524b33ec_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第二十九条（节选）　从供餐单位订餐的，应当从取得食品生产经营许可的企业订购，并与其签订食品安全责任书。
条件下的两项义务
-/
def check_fc44524b33ec_29 : Branch := ⟨.dd, "从供餐单位订餐的", "", "从取得食品生产经营许可的企业订购", "与其签订食品安全责任书"⟩
theorem rule_fc44524b33ec_29 (e) :
    evaluate check_fc44524b33ec_29 e = .opposed ↔ Violated check_fc44524b33ec_29 e :=
  conflict_iff _ _
example : tests check_fc44524b33ec_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十一条（节选）　食品生产企业需要委托食品检验机构对生产的食品进行检验的，应当委托符合法律规定的食品检验机构，并对送检样品和样品所代表批量的真实性负责。
条件下的两项义务
-/
def check_fc44524b33ec_61 : Branch := ⟨.dd, "食品生产企业需要委托食品检验机构对生产的食品进行检验的", "", "委托符合法律规定的食品检验机构", "对送检样品和样品所代表批量的真实性负责"⟩
theorem rule_fc44524b33ec_61 (e) :
    evaluate check_fc44524b33ec_61 e = .opposed ↔ Violated check_fc44524b33ec_61 e :=
  conflict_iff _ _
example : tests check_fc44524b33ec_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十八条（节选）　县级以上人民政府及其有关部门发现涉嫌食品安全犯罪的，应当按照有关规定，及时将案件移送公安机关。
分句条件义务
-/
def check_fc44524b33ec_68 : Branch := ⟨.d, "县级以上人民政府及其有关部门发现涉嫌食品安全犯罪的", "", "按照有关规定，及时将案件移送公安机关", ""⟩
theorem rule_fc44524b33ec_68 (e) :
    evaluate check_fc44524b33ec_68 e = .opposed ↔ Violated check_fc44524b33ec_68 e :=
  conflict_iff _ _
example : tests check_fc44524b33ec_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入生产或者使用。
分句条件禁止
-/
def check_f2a9deaf6849_13 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入生产或者使用", ""⟩
theorem rule_f2a9deaf6849_13 (e) :
    evaluate check_f2a9deaf6849_13 e = .opposed ↔ Violated check_f2a9deaf6849_13 e :=
  conflict_iff _ _
example : tests check_f2a9deaf6849_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四十七条（节选）　占用重要湿地的，省人民政府自然资源部门应当征求同级林业部门的意见。
分句条件义务
-/
def check_f2a9deaf6849_47 : Branch := ⟨.d, "占用重要湿地的", "省人民政府自然资源部门", "征求同级林业部门的意见", ""⟩
theorem rule_f2a9deaf6849_47 (e) :
    evaluate check_f2a9deaf6849_47 e = .opposed ↔ Violated check_f2a9deaf6849_47 e :=
  conflict_iff _ _
example : tests check_f2a9deaf6849_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
