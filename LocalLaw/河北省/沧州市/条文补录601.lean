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

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第二十三条（节选）　未设置非机动车停放区（点）的，应当有序停放在不影响其他车辆、行人通行的地点。
分句条件义务
-/
def check_86ce3c6480e9_23 : Branch := ⟨.d, "未设置非机动车停放区（点）的", "", "有序停放在不影响其他车辆、行人通行的地点", ""⟩
theorem rule_86ce3c6480e9_23 (e) :
    evaluate check_86ce3c6480e9_23 e = .opposed ↔ Violated check_86ce3c6480e9_23 e :=
  conflict_iff _ _
example : tests check_86ce3c6480e9_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十条（节选）　对社会发展和群众生活有重大影响的重点建设项目确需取用地下水的，应当按照总量控制原则，进行合理配置。
分句条件义务
-/
def check_f5e44d2c5062_10 : Branch := ⟨.d, "对社会发展和群众生活有重大影响的重点建设项目确需取用地下水的", "", "按照总量控制原则，进行合理配置", ""⟩
theorem rule_f5e44d2c5062_10 (e) :
    evaluate check_f5e44d2c5062_10 e = .opposed ↔ Violated check_f5e44d2c5062_10 e :=
  conflict_iff _ _
example : tests check_f5e44d2c5062_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十四条（节选）　不能如期完成起草任务的，应当向主任会议书面说明原因和有关情况。
分句条件义务
-/
def check_97292c2c5e99_14 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议书面说明原因和有关情况", ""⟩
theorem rule_97292c2c5e99_14 (e) :
    evaluate check_97292c2c5e99_14 e = .opposed ↔ Violated check_97292c2c5e99_14 e :=
  conflict_iff _ _
example : tests check_97292c2c5e99_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十五条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_97292c2c5e99_35 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_97292c2c5e99_35 (e) :
    evaluate check_97292c2c5e99_35 e = .opposed ↔ Violated check_97292c2c5e99_35 e :=
  conflict_iff _ _
example : tests check_97292c2c5e99_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二十二条（节选）　因特殊原因需要迁移的，必须经市城市绿化行政主管部门审查同意，并报同级和上级人民政府批准。
条件下的两项义务
-/
def check_aa8f62a46f6d_22 : Branch := ⟨.dd, "因特殊原因需要迁移的", "", "经市城市绿化行政主管部门审查同意", "报同级和上级人民政府批准"⟩
theorem rule_aa8f62a46f6d_22 (e) :
    evaluate check_aa8f62a46f6d_22 e = .opposed ↔ Violated check_aa8f62a46f6d_22 e :=
  conflict_iff _ _
example : tests check_aa8f62a46f6d_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第七条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_c1b8c3268ce2_7 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_c1b8c3268ce2_7 (e) :
    evaluate check_c1b8c3268ce2_7 e = .opposed ↔ Violated check_c1b8c3268ce2_7 e :=
  conflict_iff _ _
example : tests check_c1b8c3268ce2_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第十一条（节选）　自动监测设备故障消除前，重点排污单位应当采用手工监测的方式对污染物排放状况进行监测，并向生态环境主管部门报送手工监测数据。
条件下的两项义务
-/
def check_c1b8c3268ce2_11 : Branch := ⟨.dd, "自动监测设备故障消除前", "重点排污单位", "采用手工监测的方式对污染物排放状况进行监测", "向生态环境主管部门报送手工监测数据"⟩
theorem rule_c1b8c3268ce2_11 (e) :
    evaluate check_c1b8c3268ce2_11 e = .opposed ↔ Violated check_c1b8c3268ce2_11 e :=
  conflict_iff _ _
example : tests check_c1b8c3268ce2_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文节选
第十三条（节选）　排放大气污染物造成环境污染或者生态破坏的，应当依法承担生态环境损害赔偿责任，并负担修复生态环境、修复期间服务功能的损失、生态环境功能永久性损害造成的损失以及生态环境损害赔偿调查、鉴定评估等费用。
条件下的两项义务
-/
def check_c1b8c3268ce2_13 : Branch := ⟨.dd, "排放大气污染物造成环境污染或者生态破坏的", "", "依法承担生态环境损害赔偿责任", "负担修复生态环境、修复期间服务功能的损失、生态环境功能永久性损害造成的损失以及生态环境损害赔偿调查、鉴定评估等费用"⟩
theorem rule_c1b8c3268ce2_13 (e) :
    evaluate check_c1b8c3268ce2_13 e = .opposed ↔ Violated check_c1b8c3268ce2_13 e :=
  conflict_iff _ _
example : tests check_c1b8c3268ce2_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十三条（节选）　不属于职责范围的，应当书面告知维护管理单位或者有管辖权的部门。
分句条件义务
-/
def check_123e0dc55969_23 : Branch := ⟨.d, "不属于职责范围的", "", "书面告知维护管理单位或者有管辖权的部门", ""⟩
theorem rule_123e0dc55969_23 (e) :
    evaluate check_123e0dc55969_23 e = .opposed ↔ Violated check_123e0dc55969_23 e :=
  conflict_iff _ _
example : tests check_123e0dc55969_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第三十三条（节选）　被监督检查单位和个人应当予以配合，不得拒绝、妨碍或者阻挠监督检查活动。
义务与禁止
-/
def check_f9432a4443f3_33 : Branch := ⟨.db, "", "被监督检查单位和个人", "予以配合", "拒绝、妨碍或者阻挠监督检查活动"⟩
theorem rule_f9432a4443f3_33 (e) :
    evaluate check_f9432a4443f3_33 e = .opposed ↔ Violated check_f9432a4443f3_33 e :=
  conflict_iff _ _
example : tests check_f9432a4443f3_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第二十二条（节选）　举报、投诉内容明确具体的，受理举报的行政主管部门应当依法及时处理以及告知举报、投诉人处理结果，并对举报、投诉人身份信息等予以保密。
条件下的两项义务
-/
def check_70fe7d2fcdf7_22 : Branch := ⟨.dd, "举报、投诉内容明确具体的", "受理举报的行政主管部门", "依法及时处理以及告知举报、投诉人处理结果", "对举报、投诉人身份信息等予以保密"⟩
theorem rule_70fe7d2fcdf7_22 (e) :
    evaluate check_70fe7d2fcdf7_22 e = .opposed ↔ Violated check_70fe7d2fcdf7_22 e :=
  conflict_iff _ _
example : tests check_70fe7d2fcdf7_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十八条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_bb1eab8ac1fa_18 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_bb1eab8ac1fa_18 (e) :
    evaluate check_bb1eab8ac1fa_18 e = .opposed ↔ Violated check_bb1eab8ac1fa_18 e :=
  conflict_iff _ _
example : tests check_bb1eab8ac1fa_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十二条（节选）　举办各类展览、文体演出等重大临时性户外活动时，应当在活动现场设置移动环保公共厕所，满足公众用厕需求。
分句条件义务
-/
def check_bb1eab8ac1fa_22 : Branch := ⟨.d, "举办各类展览、文体演出等重大临时性户外活动时", "", "在活动现场设置移动环保公共厕所，满足公众用厕需求", ""⟩
theorem rule_bb1eab8ac1fa_22 (e) :
    evaluate check_bb1eab8ac1fa_22 e = .opposed ↔ Violated check_bb1eab8ac1fa_22 e :=
  conflict_iff _ _
example : tests check_bb1eab8ac1fa_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第十一条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，应当对其安装、改造、修理进行安全指导和监控，并按照安全技术规范的要求进行校验和调试。
条件下的两项义务
-/
def check_729e86370a9c_11 : Branch := ⟨.dd, "电梯制造单位委托其他单位进行电梯安装、改造、修理的", "", "对其安装、改造、修理进行安全指导和监控", "按照安全技术规范的要求进行校验和调试"⟩
theorem rule_729e86370a9c_11 (e) :
    evaluate check_729e86370a9c_11 e = .opposed ↔ Violated check_729e86370a9c_11 e :=
  conflict_iff _ _
example : tests check_729e86370a9c_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第二十六条（节选）　电梯检验、检测机构及其检验、检测人员在实施检验、检测中发现电梯存在安全隐患的，应当及时告知相关单位采取相应措施，并立即向负责特种设备安全监督管理的部门报告。
条件下的两项义务
-/
def check_729e86370a9c_26 : Branch := ⟨.dd, "电梯检验、检测机构及其检验、检测人员在实施检验、检测中发现电梯存在安全隐患的", "", "及时告知相关单位采取相应措施", "立即向负责特种设备安全监督管理的部门报告"⟩
theorem rule_729e86370a9c_26 (e) :
    evaluate check_729e86370a9c_26 e = .opposed ↔ Violated check_729e86370a9c_26 e :=
  conflict_iff _ _
example : tests check_729e86370a9c_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第十条（节选）　对不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_5e5745a157e6_10 : Branch := ⟨.d, "对不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_5e5745a157e6_10 (e) :
    evaluate check_5e5745a157e6_10 e = .opposed ↔ Violated check_5e5745a157e6_10 e :=
  conflict_iff _ _
example : tests check_5e5745a157e6_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
