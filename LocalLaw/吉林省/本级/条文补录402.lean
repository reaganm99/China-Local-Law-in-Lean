import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第二十六条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_788e56ce49a4_26 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_788e56ce49a4_26 (f : Key → Fact) :
    evaluate check_788e56ce49a4_26 f = .opposed ↔ Opposed check_788e56ce49a4_26 f :=
  opposed_iff _ _
example : probes check_788e56ce49a4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十九条（节选）　单位和个人的物资、运输工具以及相关设施设备被征集使用的，有关人民政府应当及时归还并给予合理补偿。
条件义务
-/
def check_788e56ce49a4_69 : Clause := .duty "单位和个人的物资、运输工具以及相关设施设备被征集使用的" "有关人民政府" "及时归还并给予合理补偿"
theorem rule_788e56ce49a4_69 (f : Key → Fact) :
    evaluate check_788e56ce49a4_69 f = .opposed ↔ Opposed check_788e56ce49a4_69 f :=
  opposed_iff _ _
example : probes check_788e56ce49a4_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第四十条（节选）　有关国家机关为办案需要或者有关单位根据国家规定依法进行查询的，应当对被封存的记录情况予以保密。
条件义务
-/
def check_b606c4ec4455_40 : Clause := .duty "有关国家机关为办案需要或者有关单位根据国家规定依法进行查询的" "" "对被封存的记录情况予以保密"
theorem rule_b606c4ec4455_40 (f : Key → Fact) :
    evaluate check_b606c4ec4455_40 f = .opposed ↔ Opposed check_b606c4ec4455_40 f :=
  opposed_iff _ _
example : probes check_b606c4ec4455_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十六条（节选）　采取上述交通管制措施的，应当在实施三十日之前向社会公告。
条件义务
-/
def check_d42be48565b9_16 : Clause := .duty "采取上述交通管制措施的" "" "在实施三十日之前向社会公告"
theorem rule_d42be48565b9_16 (f : Key → Fact) :
    evaluate check_d42be48565b9_16 f = .opposed ↔ Opposed check_d42be48565b9_16 f :=
  opposed_iff _ _
example : probes check_d42be48565b9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第十一条（节选）　村民选举委员会成员被确定为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_7844bf58a150_11 : Clause := .duty "村民选举委员会成员被确定为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_7844bf58a150_11 (f : Key → Fact) :
    evaluate check_7844bf58a150_11 f = .opposed ↔ Opposed check_7844bf58a150_11 f :=
  opposed_iff _ _
example : probes check_7844bf58a150_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第十五条（节选）　未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
条件禁止
-/
def check_d30df981da4e_15 : Clause := .ban "未经论证或者经论证不符合水资源强制性约束控制指标的" "规划审批机关" "批准该规划"
theorem rule_d30df981da4e_15 (f : Key → Fact) :
    evaluate check_d30df981da4e_15 f = .opposed ↔ Opposed check_d30df981da4e_15 f :=
  opposed_iff _ _
example : probes check_d30df981da4e_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十四条（节选）　从境外引进林木种子、苗木和其他繁殖材料的，应当向省森防检疫机构申请办理检疫审批手续。
条件义务
-/
def check_49e360636412_24 : Clause := .duty "从境外引进林木种子、苗木和其他繁殖材料的" "" "向省森防检疫机构申请办理检疫审批手续"
theorem rule_49e360636412_24 (f : Key → Fact) :
    evaluate check_49e360636412_24 f = .opposed ↔ Opposed check_49e360636412_24 f :=
  opposed_iff _ _
example : probes check_49e360636412_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十九条（节选）　对造成周边林地植被破坏、滑坡、塌陷和水土流失的，应当负责治理。
条件义务
-/
def check_ab302f4a14e9_29 : Clause := .duty "对造成周边林地植被破坏、滑坡、塌陷和水土流失的" "" "负责治理"
theorem rule_ab302f4a14e9_29 (f : Key → Fact) :
    evaluate check_ab302f4a14e9_29 f = .opposed ↔ Opposed check_ab302f4a14e9_29 f :=
  opposed_iff _ _
example : probes check_ab302f4a14e9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第十三条（节选）　需要保护的林木种质资源受到威胁的，县级以上人民政府林业和草原主管部门应当组织抢救性收集、保护。
条件义务
-/
def check_5ef15016643f_13 : Clause := .duty "需要保护的林木种质资源受到威胁的" "县级以上人民政府林业和草原主管部门" "组织抢救性收集、保护"
theorem rule_5ef15016643f_13 (f : Key → Fact) :
    evaluate check_5ef15016643f_13 f = .opposed ↔ Opposed check_5ef15016643f_13 f :=
  opposed_iff _ _
example : probes check_5ef15016643f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第三十二条（节选）　互联网领域销售林木种子的，应当在销售网页明显位置显示林木种子生产经营许可证、质量检验证书、检疫证明、标签和使用说明。
条件义务
-/
def check_5ef15016643f_32 : Clause := .duty "互联网领域销售林木种子的" "" "在销售网页明显位置显示林木种子生产经营许可证、质量检验证书、检疫证明、标签和使用说明"
theorem rule_5ef15016643f_32 (f : Key → Fact) :
    evaluate check_5ef15016643f_32 f = .opposed ↔ Opposed check_5ef15016643f_32 f :=
  opposed_iff _ _
example : probes check_5ef15016643f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十四条（节选）　未组成标准化技术委员会的，应当成立专家组承担相关标准的起草、技术审查工作。
条件义务
-/
def check_ba6f621dd53e_14 : Clause := .duty "未组成标准化技术委员会的" "" "成立专家组承担相关标准的起草、技术审查工作"
theorem rule_ba6f621dd53e_14 (f : Key → Fact) :
    evaluate check_ba6f621dd53e_14 f = .opposed ↔ Opposed check_ba6f621dd53e_14 f :=
  opposed_iff _ _
example : probes check_ba6f621dd53e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第十七条（节选）　调整森林防火期的，应当报省人民政府森林防火指挥机构备案。
条件义务
-/
def check_016e878c4211_17 : Clause := .duty "调整森林防火期的" "" "报省人民政府森林防火指挥机构备案"
theorem rule_016e878c4211_17 (f : Key → Fact) :
    evaluate check_016e878c4211_17 f = .opposed ↔ Opposed check_016e878c4211_17 f :=
  opposed_iff _ _
example : probes check_016e878c4211_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第九条（节选）　未出具有关证明的，婚姻登记机关不得为其办理结婚登记。
条件禁止
-/
def check_ef929c25537b_9 : Clause := .ban "未出具有关证明的" "婚姻登记机关" "为其办理结婚登记"
theorem rule_ef929c25537b_9 (f : Key → Fact) :
    evaluate check_ef929c25537b_9 f = .opposed ↔ Opposed check_ef929c25537b_9 f :=
  opposed_iff _ _
example : probes check_ef929c25537b_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二十一条（节选）　依照有关法律规定需要使用少数民族语言文字发布文书的，应当同时提供国家通用语言文字版本和少数民族语言文字版本。
条件义务
-/
def check_a981f432ac65_21 : Clause := .duty "依照有关法律规定需要使用少数民族语言文字发布文书的" "" "同时提供国家通用语言文字版本和少数民族语言文字版本"
theorem rule_a981f432ac65_21 (f : Key → Fact) :
    evaluate check_a981f432ac65_21 f = .opposed ↔ Opposed check_a981f432ac65_21 f :=
  opposed_iff _ _
example : probes check_a981f432ac65_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十三条（节选）　对不符合民用建筑节能强制性标准的，不得颁发建设工程规划许可证。
条件禁止
-/
def check_c31abd5f85ef_13 : Clause := .ban "对不符合民用建筑节能强制性标准的" "" "颁发建设工程规划许可证"
theorem rule_c31abd5f85ef_13 (f : Key → Fact) :
    evaluate check_c31abd5f85ef_13 f = .opposed ↔ Opposed check_c31abd5f85ef_13 f :=
  opposed_iff _ _
example : probes check_c31abd5f85ef_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二十六条（节选）　不符合民用建筑节能强制性标准的，应当进行整改。
条件义务
-/
def check_c31abd5f85ef_26 : Clause := .duty "不符合民用建筑节能强制性标准的" "" "进行整改"
theorem rule_c31abd5f85ef_26 (f : Key → Fact) :
    evaluate check_c31abd5f85ef_26 f = .opposed ↔ Opposed check_c31abd5f85ef_26 f :=
  opposed_iff _ _
example : probes check_c31abd5f85ef_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十二条（节选）　广播电视台站改变公众气象预报节目播发时间安排的，应当事先征得当地气象主管机构所属气象台站的同意。
条件义务
-/
def check_948b9a0cbd3d_12 : Clause := .duty "广播电视台站改变公众气象预报节目播发时间安排的" "" "事先征得当地气象主管机构所属气象台站的同意"
theorem rule_948b9a0cbd3d_12 (f : Key → Fact) :
    evaluate check_948b9a0cbd3d_12 f = .opposed ↔ Opposed check_948b9a0cbd3d_12 f :=
  opposed_iff _ _
example : probes check_948b9a0cbd3d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第九条（节选）　因重点工程建设、城市规划需要迁移气象台站或者其设施的，必须依法办理。
条件义务
-/
def check_9f629c603d43_9 : Clause := .duty "因重点工程建设、城市规划需要迁移气象台站或者其设施的" "" "依法办理"
theorem rule_9f629c603d43_9 (f : Key → Fact) :
    evaluate check_9f629c603d43_9 f = .opposed ↔ Opposed check_9f629c603d43_9 f :=
  opposed_iff _ _
example : probes check_9f629c603d43_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第十三条（节选）　经批准的规划根据本区域经济社会发展和水土流失治理情况需要修改的，应当按照规划编制程序报原批准机关批准。
条件义务
-/
def check_090c60e210c8_13 : Clause := .duty "经批准的规划根据本区域经济社会发展和水土流失治理情况需要修改的" "" "按照规划编制程序报原批准机关批准"
theorem rule_090c60e210c8_13 (f : Key → Fact) :
    evaluate check_090c60e210c8_13 f = .opposed ↔ Opposed check_090c60e210c8_13 f :=
  opposed_iff _ _
example : probes check_090c60e210c8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十一条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_090c60e210c8_41 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_090c60e210c8_41 (f : Key → Fact) :
    evaluate check_090c60e210c8_41 f = .opposed ↔ Opposed check_090c60e210c8_41 f :=
  opposed_iff _ _
example : probes check_090c60e210c8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十六条（节选）　不具备监测条件和能力的，应当委托具备相应水土保持监测资质的机构进行监测。
条件义务
-/
def check_090c60e210c8_46 : Clause := .duty "不具备监测条件和能力的" "" "委托具备相应水土保持监测资质的机构进行监测"
theorem rule_090c60e210c8_46 (f : Key → Fact) :
    evaluate check_090c60e210c8_46 f = .opposed ↔ Opposed check_090c60e210c8_46 f :=
  opposed_iff _ _
example : probes check_090c60e210c8_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十一条（节选）　因防汛、抗旱、水网工程险情、维持生产生活等需要应急调度水资源的，水网工程管理单位应当服从履行统一领导职责或者负责组织处置的人民政府统一调度。
条件义务
-/
def check_c24229e3dc52_21 : Clause := .duty "因防汛、抗旱、水网工程险情、维持生产生活等需要应急调度水资源的" "水网工程管理单位" "服从履行统一领导职责或者负责组织处置的人民政府统一调度"
theorem rule_c24229e3dc52_21 (f : Key → Fact) :
    evaluate check_c24229e3dc52_21 f = .opposed ↔ Opposed check_c24229e3dc52_21 f :=
  opposed_iff _ _
example : probes check_c24229e3dc52_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十四条（节选）　确需变更的，应当按照批准程序办理变更手续。
条件义务
-/
def check_b768892dad70_14 : Clause := .duty "确需变更的" "" "按照批准程序办理变更手续"
theorem rule_b768892dad70_14 (f : Key → Fact) :
    evaluate check_b768892dad70_14 f = .opposed ↔ Opposed check_b768892dad70_14 f :=
  opposed_iff _ _
example : probes check_b768892dad70_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十八条（节选）　因建设损坏或者搬迁水利水电工程、跨河建筑物和其他设施的，建设单位应当按照国家规定给予赔偿或者修复。
条件义务
-/
def check_b768892dad70_18 : Clause := .duty "因建设损坏或者搬迁水利水电工程、跨河建筑物和其他设施的" "建设单位" "按照国家规定给予赔偿或者修复"
theorem rule_b768892dad70_18 (f : Key → Fact) :
    evaluate check_b768892dad70_18 f = .opposed ↔ Opposed check_b768892dad70_18 f :=
  opposed_iff _ _
example : probes check_b768892dad70_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十九条（节选）　渡口涉及两个以上县级行政区域的，应当分别经过所在地县级人民政府批准。
条件义务
-/
def check_b768892dad70_29 : Clause := .duty "渡口涉及两个以上县级行政区域的" "" "分别经过所在地县级人民政府批准"
theorem rule_b768892dad70_29 (f : Key → Fact) :
    evaluate check_b768892dad70_29 f = .opposed ↔ Opposed check_b768892dad70_29 f :=
  opposed_iff _ _
example : probes check_b768892dad70_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第三十二条（节选）　船舶灭失、失踪的，船舶所有人应当到登记机构办理船舶注销登记。
条件义务
-/
def check_b768892dad70_32 : Clause := .duty "船舶灭失、失踪的" "船舶所有人" "到登记机构办理船舶注销登记"
theorem rule_b768892dad70_32 (f : Key → Fact) :
    evaluate check_b768892dad70_32 f = .opposed ↔ Opposed check_b768892dad70_32 f :=
  opposed_iff _ _
example : probes check_b768892dad70_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十五条（节选）　河湖长相关信息发生变更的，应当及时予以更新。
条件义务
-/
def check_9a0e18412545_15 : Clause := .duty "河湖长相关信息发生变更的" "" "及时予以更新"
theorem rule_9a0e18412545_15 (f : Key → Fact) :
    evaluate check_9a0e18412545_15 f = .opposed ↔ Opposed check_9a0e18412545_15 f :=
  opposed_iff _ _
example : probes check_9a0e18412545_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十一条（节选）　接到总河长令、河湖长令的总河长、河湖长以及相关单位应当立即执行，并将执行情况向下令的总河长、副总河长、河湖长报告。
并列义务
-/
def check_9a0e18412545_21 : Clause := .both "接到总河长令、河湖长令的总河长、河湖长以及相关单位" "立即执行" "将执行情况向下令的总河长、副总河长、河湖长报告"
theorem rule_9a0e18412545_21 (f : Key → Fact) :
    evaluate check_9a0e18412545_21 f = .opposed ↔ Opposed check_9a0e18412545_21 f :=
  opposed_iff _ _
example : probes check_9a0e18412545_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十五条（节选）　未经县级以上人民政府水行政主管部门或者流域管理机构审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_01dab53e3469_25 : Clause := .ban "未经县级以上人民政府水行政主管部门或者流域管理机构审查同意的" "建设单位" "开工建设"
theorem rule_01dab53e3469_25 (f : Key → Fact) :
    evaluate check_01dab53e3469_25 f = .opposed ↔ Opposed check_01dab53e3469_25 f :=
  opposed_iff _ _
example : probes check_01dab53e3469_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十七条（节选）　利用堤顶或者戗台兼做道路的，应当采取有效措施确保堤防安全、交通安全。
条件义务
-/
def check_01dab53e3469_27 : Clause := .duty "利用堤顶或者戗台兼做道路的" "" "采取有效措施确保堤防安全、交通安全"
theorem rule_01dab53e3469_27 (f : Key → Fact) :
    evaluate check_01dab53e3469_27 f = .opposed ↔ Opposed check_01dab53e3469_27 f :=
  opposed_iff _ _
example : probes check_01dab53e3469_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十条（节选）　汛期影响防洪安全的，必须服从防汛抗旱指挥机构的紧急处理决定。
条件义务
-/
def check_01dab53e3469_30 : Clause := .duty "汛期影响防洪安全的" "" "服从防汛抗旱指挥机构的紧急处理决定"
theorem rule_01dab53e3469_30 (f : Key → Fact) :
    evaluate check_01dab53e3469_30 f = .opposed ↔ Opposed check_01dab53e3469_30 f :=
  opposed_iff _ _
example : probes check_01dab53e3469_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四十三条（节选）　清淤疏浚、河道整治、航道整治、航道养护、吹填固基等活动涉及采砂的，应当依法进行。
条件义务
-/
def check_01dab53e3469_43 : Clause := .duty "清淤疏浚、河道整治、航道整治、航道养护、吹填固基等活动涉及采砂的" "" "依法进行"
theorem rule_01dab53e3469_43 (f : Key → Fact) :
    evaluate check_01dab53e3469_43 f = .opposed ↔ Opposed check_01dab53e3469_43 f :=
  opposed_iff _ _
example : probes check_01dab53e3469_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第三十五条（节选）　法律援助人员办理法律援助案件过程中需要有关部门和组织提供证据或者相关资料的，有关部门和组织应当予以协助并减免收费。
条件义务
-/
def check_b04da6b8ebff_35 : Clause := .duty "法律援助人员办理法律援助案件过程中需要有关部门和组织提供证据或者相关资料的" "有关部门和组织" "予以协助并减免收费"
theorem rule_b04da6b8ebff_35 (f : Key → Fact) :
    evaluate check_b04da6b8ebff_35 f = .opposed ↔ Opposed check_b04da6b8ebff_35 f :=
  opposed_iff _ _
example : probes check_b04da6b8ebff_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第三十八条（节选）　犯罪嫌疑人、被告人未另行委托辩护人的，公安机关、人民检察院、人民法院应当及时通知法律援助机构另行指派律师为其提供辩护。
条件义务
-/
def check_b04da6b8ebff_38 : Clause := .duty "犯罪嫌疑人、被告人未另行委托辩护人的" "公安机关、人民检察院、人民法院" "及时通知法律援助机构另行指派律师为其提供辩护"
theorem rule_b04da6b8ebff_38 (f : Key → Fact) :
    evaluate check_b04da6b8ebff_38 f = .opposed ↔ Opposed check_b04da6b8ebff_38 f :=
  opposed_iff _ _
example : probes check_b04da6b8ebff_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第十条（节选）　发现计划外怀孕或者计划外生育的，应当及时报告房屋所在地的乡（镇）人民政府或者街道办事处和计划生育行政管理部门。
条件义务
-/
def check_8531d98ee642_10 : Clause := .duty "发现计划外怀孕或者计划外生育的" "" "及时报告房屋所在地的乡（镇）人民政府或者街道办事处和计划生育行政管理部门"
theorem rule_8531d98ee642_10 (f : Key → Fact) :
    evaluate check_8531d98ee642_10 f = .opposed ↔ Opposed check_8531d98ee642_10 f :=
  opposed_iff _ _
example : probes check_8531d98ee642_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二十三条（节选）　不动产登记主管部门核发不动产权属证书的附图涉及测绘地理信息的，应当由具有相应测绘资质的单位测制。
条件义务
-/
def check_6d08c8f9923f_23 : Clause := .duty "不动产登记主管部门核发不动产权属证书的附图涉及测绘地理信息的" "" "由具有相应测绘资质的单位测制"
theorem rule_6d08c8f9923f_23 (f : Key → Fact) :
    evaluate check_6d08c8f9923f_23 f = .opposed ↔ Opposed check_6d08c8f9923f_23 f :=
  opposed_iff _ _
example : probes check_6d08c8f9923f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第二十七条（节选）　省人民政府测绘地理信息主管部门应当及时编制测绘地理信息成果目录，并向社会公布。
并列义务
-/
def check_6d08c8f9923f_27 : Clause := .both "省人民政府测绘地理信息主管部门" "及时编制测绘地理信息成果目录" "向社会公布"
theorem rule_6d08c8f9923f_27 (f : Key → Fact) :
    evaluate check_6d08c8f9923f_27 f = .opposed ↔ Opposed check_6d08c8f9923f_27 f :=
  opposed_iff _ _
example : probes check_6d08c8f9923f_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第三十一条（节选）　省人民政府测绘地理信息主管部门应当向社会公布本行政区域的标准样图，并提供无偿使用。
并列义务
-/
def check_6d08c8f9923f_31 : Clause := .both "省人民政府测绘地理信息主管部门" "向社会公布本行政区域的标准样图" "提供无偿使用"
theorem rule_6d08c8f9923f_31 (f : Key → Fact) :
    evaluate check_6d08c8f9923f_31 f = .opposed ↔ Opposed check_6d08c8f9923f_31 f :=
  opposed_iff _ _
example : probes check_6d08c8f9923f_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第三十六条（节选）　县级以上人民政府有关部门需要永久性测量标志、卫星导航定位基准站和测绘专用仪器计量检定场等信息的，测绘地理信息主管部门应当依法提供。
条件义务
-/
def check_6d08c8f9923f_36 : Clause := .duty "县级以上人民政府有关部门需要永久性测量标志、卫星导航定位基准站和测绘专用仪器计量检定场等信息的" "测绘地理信息主管部门" "依法提供"
theorem rule_6d08c8f9923f_36 (f : Key → Fact) :
    evaluate check_6d08c8f9923f_36 f = .opposed ↔ Opposed check_6d08c8f9923f_36 f :=
  opposed_iff _ _
example : probes check_6d08c8f9923f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十七条（节选）　消费者要求订立书面合同的，应当订立。
条件义务
-/
def check_e9cd50e8c94a_27 : Clause := .duty "消费者要求订立书面合同的" "" "订立"
theorem rule_e9cd50e8c94a_27 (f : Key → Fact) :
    evaluate check_e9cd50e8c94a_27 f = .opposed ↔ Opposed check_e9cd50e8c94a_27 f :=
  opposed_iff _ _
example : probes check_e9cd50e8c94a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十九条（节选）　经营者按照约定交付的成品和资料不符合质量要求或者约定要求的，应当按照消费者要求退还费用或者免费重新拍摄、冲印。
条件义务
-/
def check_e9cd50e8c94a_39 : Clause := .duty "经营者按照约定交付的成品和资料不符合质量要求或者约定要求的" "" "按照消费者要求退还费用或者免费重新拍摄、冲印"
theorem rule_e9cd50e8c94a_39 (f : Key → Fact) :
    evaluate check_e9cd50e8c94a_39 f = .opposed ↔ Opposed check_e9cd50e8c94a_39 f :=
  opposed_iff _ _
example : probes check_e9cd50e8c94a_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十一条（节选）　经公安机关消防机构备案的消防设计需要更改的，建设单位应当将更改后的消防设计文件重新备案。
条件义务
-/
def check_25a3e998ed82_21 : Clause := .duty "经公安机关消防机构备案的消防设计需要更改的" "建设单位" "将更改后的消防设计文件重新备案"
theorem rule_25a3e998ed82_21 (f : Key → Fact) :
    evaluate check_25a3e998ed82_21 f = .opposed ↔ Opposed check_25a3e998ed82_21 f :=
  opposed_iff _ _
example : probes check_25a3e998ed82_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十四条（节选）　对多产权人、多使用人且无统一物业管理或者无专项维修资金的建筑存在重大火灾隐患的，市、县人民政府应当组织或者责成有关部门、单位采取措施予以整改。
条件义务
-/
def check_25a3e998ed82_24 : Clause := .duty "对多产权人、多使用人且无统一物业管理或者无专项维修资金的建筑存在重大火灾隐患的" "市、县人民政府" "组织或者责成有关部门、单位采取措施予以整改"
theorem rule_25a3e998ed82_24 (f : Key → Fact) :
    evaluate check_25a3e998ed82_24 f = .opposed ↔ Opposed check_25a3e998ed82_24 f :=
  opposed_iff _ _
example : probes check_25a3e998ed82_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十二条（节选）　生产、经营清真食品的企业和个人发生出租、出兑、出售等转让行为或者停业、破产的，应当及时交回清真标识。
条件义务
-/
def check_218f4dce1bfa_12 : Clause := .duty "生产、经营清真食品的企业和个人发生出租、出兑、出售等转让行为或者停业、破产的" "" "及时交回清真标识"
theorem rule_218f4dce1bfa_12 (f : Key → Fact) :
    evaluate check_218f4dce1bfa_12 f = .opposed ↔ Opposed check_218f4dce1bfa_12 f :=
  opposed_iff _ _
example : probes check_218f4dce1bfa_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第七条（节选）　单位和个人使用国有水域、滩涂从事养殖生产的，必须申领养殖证。
条件义务
-/
def check_cd30c5ab4628_7 : Clause := .duty "单位和个人使用国有水域、滩涂从事养殖生产的" "" "申领养殖证"
theorem rule_cd30c5ab4628_7 (f : Key → Fact) :
    evaluate check_cd30c5ab4628_7 f = .opposed ↔ Opposed check_cd30c5ab4628_7 f :=
  opposed_iff _ _
example : probes check_cd30c5ab4628_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十七条（节选）　在自然水域和人工增殖水域内从事捕捞作业的，应当向所在地县级以上人民政府渔业行政主管部门申领捕捞许可证。
条件义务
-/
def check_cd30c5ab4628_17 : Clause := .duty "在自然水域和人工增殖水域内从事捕捞作业的" "" "向所在地县级以上人民政府渔业行政主管部门申领捕捞许可证"
theorem rule_cd30c5ab4628_17 (f : Key → Fact) :
    evaluate check_cd30c5ab4628_17 f = .opposed ↔ Opposed check_cd30c5ab4628_17 f :=
  opposed_iff _ _
example : probes check_cd30c5ab4628_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第十六条（节选）　建设项目施工确需临时占用湿地的，应当依照有关法律法规的规定办理。
条件义务
-/
def check_09d8848d4898_16 : Clause := .duty "建设项目施工确需临时占用湿地的" "" "依照有关法律法规的规定办理"
theorem rule_09d8848d4898_16 (f : Key → Fact) :
    evaluate check_09d8848d4898_16 f = .opposed ↔ Opposed check_09d8848d4898_16 f :=
  opposed_iff _ _
example : probes check_09d8848d4898_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第二十六条（节选）　造成损失的，燃气经营企业应当依法承担赔偿责任。
条件义务
-/
def check_9211ee88d043_26 : Clause := .duty "造成损失的" "燃气经营企业" "依法承担赔偿责任"
theorem rule_9211ee88d043_26 (f : Key → Fact) :
    evaluate check_9211ee88d043_26 f = .opposed ↔ Opposed check_9211ee88d043_26 f :=
  opposed_iff _ _
example : probes check_9211ee88d043_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十九条（节选）　已投入使用的设施设备以及相关管线尚未移交专业经营单位维护管理的，物业所在地的县（市、区）人民政府应当组织专业经营单位接收。
条件义务
-/
def check_98bb4f2a7df6_19 : Clause := .duty "已投入使用的设施设备以及相关管线尚未移交专业经营单位维护管理的" "物业所在地的县（市、区）人民政府" "组织专业经营单位接收"
theorem rule_98bb4f2a7df6_19 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_19 f = .opposed ↔ Opposed check_98bb4f2a7df6_19 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第六十五条（节选）　将未达到交付条件的新建物业交付给买受人的，建设单位应当承担前期物业费。
条件义务
-/
def check_98bb4f2a7df6_65 : Clause := .duty "将未达到交付条件的新建物业交付给买受人的" "建设单位" "承担前期物业费"
theorem rule_98bb4f2a7df6_65 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_65 f = .opposed ↔ Opposed check_98bb4f2a7df6_65 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第六十七条（节选）　建设单位未按照约定整改的，物业服务人应当及时向街道办事处、乡镇人民政府报告。
条件义务
-/
def check_98bb4f2a7df6_67 : Clause := .duty "建设单位未按照约定整改的" "物业服务人" "及时向街道办事处、乡镇人民政府报告"
theorem rule_98bb4f2a7df6_67 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_67 f = .opposed ↔ Opposed check_98bb4f2a7df6_67 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十条（节选）　物业服务人应当将与承接查验有关的文件、资料和记录建立物业承接查验档案，并妥善保管。
并列义务
-/
def check_98bb4f2a7df6_70 : Clause := .both "物业服务人" "将与承接查验有关的文件、资料和记录建立物业承接查验档案" "妥善保管"
theorem rule_98bb4f2a7df6_70 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_70 f = .opposed ↔ Opposed check_98bb4f2a7df6_70 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_70 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十四条（节选）　物业服务人将物业管理区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_98bb4f2a7df6_74 : Clause := .duty "物业服务人将物业管理区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_98bb4f2a7df6_74 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_74 f = .opposed ↔ Opposed check_98bb4f2a7df6_74 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十六条（节选）　经业主大会决定或者业主共同决定对物业实施自行管理的，应当对管理负责人、自行管理的内容、标准、费用、责任和期限等事项作出规定。
条件义务
-/
def check_98bb4f2a7df6_86 : Clause := .duty "经业主大会决定或者业主共同决定对物业实施自行管理的" "" "对管理负责人、自行管理的内容、标准、费用、责任和期限等事项作出规定"
theorem rule_98bb4f2a7df6_86 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_86 f = .opposed ↔ Opposed check_98bb4f2a7df6_86 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第九十条（节选）　业主、物业使用人在物业管理区域内饲养犬只等动物的，应当遵守有关法律、法规以及管理规约。
条件义务
-/
def check_98bb4f2a7df6_90 : Clause := .duty "业主、物业使用人在物业管理区域内饲养犬只等动物的" "" "遵守有关法律、法规以及管理规约"
theorem rule_98bb4f2a7df6_90 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_90 f = .opposed ↔ Opposed check_98bb4f2a7df6_90 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_90 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第九十六条（节选）　业主大会选择自行管理专项维修资金的，应当在银行设立专项维修资金账户。
条件义务
-/
def check_98bb4f2a7df6_96 : Clause := .duty "业主大会选择自行管理专项维修资金的" "" "在银行设立专项维修资金账户"
theorem rule_98bb4f2a7df6_96 (f : Key → Fact) :
    evaluate check_98bb4f2a7df6_96 f = .opposed ↔ Opposed check_98bb4f2a7df6_96 f :=
  opposed_iff _ _
example : probes check_98bb4f2a7df6_96 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第四十六条（节选）　确需调整、修改的，应当按照法定程序进行。
条件义务
-/
def check_e8d0998cc9fc_46 : Clause := .duty "确需调整、修改的" "" "按照法定程序进行"
theorem rule_e8d0998cc9fc_46 (f : Key → Fact) :
    evaluate check_e8d0998cc9fc_46 f = .opposed ↔ Opposed check_e8d0998cc9fc_46 f :=
  opposed_iff _ _
example : probes check_e8d0998cc9fc_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十五条（节选）　不符合规范的，县级以上人民政府应当逐步进行改造。
条件义务
-/
def check_b95ea75c776f_15 : Clause := .duty "不符合规范的" "县级以上人民政府" "逐步进行改造"
theorem rule_b95ea75c776f_15 (f : Key → Fact) :
    evaluate check_b95ea75c776f_15 f = .opposed ↔ Opposed check_b95ea75c776f_15 f :=
  opposed_iff _ _
example : probes check_b95ea75c776f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第二十九条（节选）　县级以上人民政府自然资源、交通运输、林业和草原、城市绿化等有关部门实施工程建设、城市绿化、采矿等相关行政许可涉及电力设施的，应当征求同级电力管理部门的意见。
条件义务
-/
def check_d70b7ebaa6e2_29 : Clause := .duty "县级以上人民政府自然资源、交通运输、林业和草原、城市绿化等有关部门实施工程建设、城市绿化、采矿等相关行政许可涉及电力设施的" "" "征求同级电力管理部门的意见"
theorem rule_d70b7ebaa6e2_29 (f : Key → Fact) :
    evaluate check_d70b7ebaa6e2_29 f = .opposed ↔ Opposed check_d70b7ebaa6e2_29 f :=
  opposed_iff _ _
example : probes check_d70b7ebaa6e2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第十四条（节选）　设区的市级人民政府、县级人民政府应当将其确定的畜禽屠宰厂及时向社会公布，并逐级报至省人民政府备案。
并列义务
-/
def check_4345d502c9a6_14 : Clause := .both "设区的市级人民政府、县级人民政府" "将其确定的畜禽屠宰厂及时向社会公布" "逐级报至省人民政府备案"
theorem rule_4345d502c9a6_14 (f : Key → Fact) :
    evaluate check_4345d502c9a6_14 f = .opposed ↔ Opposed check_4345d502c9a6_14 f :=
  opposed_iff _ _
example : probes check_4345d502c9a6_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十一条（节选）　运输超过四小时的，应当采用冷链运输。
条件义务
-/
def check_4345d502c9a6_31 : Clause := .duty "运输超过四小时的" "" "采用冷链运输"
theorem rule_4345d502c9a6_31 (f : Key → Fact) :
    evaluate check_4345d502c9a6_31 f = .opposed ↔ Opposed check_4345d502c9a6_31 f :=
  opposed_iff _ _
example : probes check_4345d502c9a6_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十四条（节选）　展会设立知识产权投诉机构的，展会举办地知识产权管理部门应当派员进驻。
条件义务
-/
def check_ac3a896e93af_44 : Clause := .duty "展会设立知识产权投诉机构的" "展会举办地知识产权管理部门" "派员进驻"
theorem rule_ac3a896e93af_44 (f : Key → Fact) :
    evaluate check_ac3a896e93af_44 f = .opposed ↔ Opposed check_ac3a896e93af_44 f :=
  opposed_iff _ _
example : probes check_ac3a896e93af_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第四十三条（节选）　无采矿许可证的，任何单位和个人不得收购。
条件禁止
-/
def check_14d6367da2ce_43 : Clause := .ban "无采矿许可证的" "任何单位和个人" "收购"
theorem rule_14d6367da2ce_43 (f : Key → Fact) :
    evaluate check_14d6367da2ce_43 f = .opposed ↔ Opposed check_14d6367da2ce_43 f :=
  opposed_iff _ _
example : probes check_14d6367da2ce_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十八条（节选）　因自然灾害等特殊原因需要延期的，应当经原登记机关同意。
条件义务
-/
def check_60f8bc77ca1d_18 : Clause := .duty "因自然灾害等特殊原因需要延期的" "" "经原登记机关同意"
theorem rule_60f8bc77ca1d_18 (f : Key → Fact) :
    evaluate check_60f8bc77ca1d_18 f = .opposed ↔ Opposed check_60f8bc77ca1d_18 f :=
  opposed_iff _ _
example : probes check_60f8bc77ca1d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十八条（节选）　因执行粮食应急处置措施给他人造成损失的，县级以上人民政府应当按照规定予以公平、合理的补偿。
条件义务
-/
def check_48e77c1b2f4f_28 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "县级以上人民政府" "按照规定予以公平、合理的补偿"
theorem rule_48e77c1b2f4f_28 (f : Key → Fact) :
    evaluate check_48e77c1b2f4f_28 f = .opposed ↔ Opposed check_48e77c1b2f4f_28 f :=
  opposed_iff _ _
example : probes check_48e77c1b2f4f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十三条（节选）　确需改变捐赠财产用途的，应当征得捐赠人的书面同意。
条件义务
-/
def check_bdbe34b4f9a2_33 : Clause := .duty "确需改变捐赠财产用途的" "" "征得捐赠人的书面同意"
theorem rule_bdbe34b4f9a2_33 (f : Key → Fact) :
    evaluate check_bdbe34b4f9a2_33 f = .opposed ↔ Opposed check_bdbe34b4f9a2_33 f :=
  opposed_iff _ _
example : probes check_bdbe34b4f9a2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十四条（节选）　从捐赠资金中列支实际成本的，应当在接受捐赠时通过捐赠协议或者募捐公告等方式向捐赠人事前明示。
条件义务
-/
def check_bdbe34b4f9a2_34 : Clause := .duty "从捐赠资金中列支实际成本的" "" "在接受捐赠时通过捐赠协议或者募捐公告等方式向捐赠人事前明示"
theorem rule_bdbe34b4f9a2_34 (f : Key → Fact) :
    evaluate check_bdbe34b4f9a2_34 f = .opposed ↔ Opposed check_bdbe34b4f9a2_34 f :=
  opposed_iff _ _
example : probes check_bdbe34b4f9a2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十条（节选）　民间统计调查组织应当对所提供统计资料的真实性、准确性、完整性和及时性负责，并执行国家有关统计资料保密管理的规定。
并列义务
-/
def check_b0296096f321_20 : Clause := .both "民间统计调查组织" "对所提供统计资料的真实性、准确性、完整性和及时性负责" "执行国家有关统计资料保密管理的规定"
theorem rule_b0296096f321_20 (f : Key → Fact) :
    evaluate check_b0296096f321_20 f = .opposed ↔ Opposed check_b0296096f321_20 f :=
  opposed_iff _ _
example : probes check_b0296096f321_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第十七条（节选）　施工图设计文件变更绿色建筑等级的，应当重新审查。
条件义务
-/
def check_f4c0d6af6ef0_17 : Clause := .duty "施工图设计文件变更绿色建筑等级的" "" "重新审查"
theorem rule_f4c0d6af6ef0_17 (f : Key → Fact) :
    evaluate check_f4c0d6af6ef0_17 f = .opposed ↔ Opposed check_f4c0d6af6ef0_17 f :=
  opposed_iff _ _
example : probes check_f4c0d6af6ef0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第二十一条（节选）　不符合绿色建筑标准的，不得通过竣工验收。
条件禁止
-/
def check_f4c0d6af6ef0_21 : Clause := .ban "不符合绿色建筑标准的" "" "通过竣工验收"
theorem rule_f4c0d6af6ef0_21 (f : Key → Fact) :
    evaluate check_f4c0d6af6ef0_21 f = .opposed ↔ Opposed check_f4c0d6af6ef0_21 f :=
  opposed_iff _ _
example : probes check_f4c0d6af6ef0_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第七条（节选）　需要对物品进行价格鉴证的，应当委托具有法定资格的价格鉴证机构进行鉴证。
条件义务
-/
def check_f01f6b2c7517_7 : Clause := .duty "需要对物品进行价格鉴证的" "" "委托具有法定资格的价格鉴证机构进行鉴证"
theorem rule_f01f6b2c7517_7 (f : Key → Fact) :
    evaluate check_f01f6b2c7517_7 f = .opposed ↔ Opposed check_f01f6b2c7517_7 f :=
  opposed_iff _ _
example : probes check_f01f6b2c7517_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第六条（节选）　县级以上人民政府财政、审计等部门应当加强对老年人事业各项资金使用情况的监督，并按照有关规定向社会公开。
并列义务
-/
def check_d20e77ef9e0b_6 : Clause := .both "县级以上人民政府财政、审计等部门" "加强对老年人事业各项资金使用情况的监督" "按照有关规定向社会公开"
theorem rule_d20e77ef9e0b_6 (f : Key → Fact) :
    evaluate check_d20e77ef9e0b_6 f = .opposed ↔ Opposed check_d20e77ef9e0b_6 f :=
  opposed_iff _ _
example : probes check_d20e77ef9e0b_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第十五条（节选）　需要调整年度用水计划的，应当经下达年度用水计划的有关节约用水主管部门或者节约用水管理机构核准同意。
条件义务
-/
def check_79cf5b887d7a_15 : Clause := .duty "需要调整年度用水计划的" "" "经下达年度用水计划的有关节约用水主管部门或者节约用水管理机构核准同意"
theorem rule_79cf5b887d7a_15 (f : Key → Fact) :
    evaluate check_79cf5b887d7a_15 f = .opposed ↔ Opposed check_79cf5b887d7a_15 f :=
  opposed_iff _ _
example : probes check_79cf5b887d7a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第二十三条（节选）　节水设施需要停止使用的，应当向节约用水管理机构提出书面申请并提交新的节水措施方案。
条件义务
-/
def check_79cf5b887d7a_23 : Clause := .duty "节水设施需要停止使用的" "" "向节约用水管理机构提出书面申请并提交新的节水措施方案"
theorem rule_79cf5b887d7a_23 (f : Key → Fact) :
    evaluate check_79cf5b887d7a_23 f = .opposed ↔ Opposed check_79cf5b887d7a_23 f :=
  opposed_iff _ _
example : probes check_79cf5b887d7a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三十四条（节选）　既有建筑和已建成的住宅小区符合设置再生水利用设施条件的，应当按照有关规定配套建设再生水利用设施。
条件义务
-/
def check_79cf5b887d7a_34 : Clause := .duty "既有建筑和已建成的住宅小区符合设置再生水利用设施条件的" "" "按照有关规定配套建设再生水利用设施"
theorem rule_79cf5b887d7a_34 (f : Key → Fact) :
    evaluate check_79cf5b887d7a_34 f = .opposed ↔ Opposed check_79cf5b887d7a_34 f :=
  opposed_iff _ _
example : probes check_79cf5b887d7a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十七条（节选）　从事规模化养殖畜禽修建工程设施需要使用草原的，应当办理征收、征用或者使用草原审核手续。
条件义务
-/
def check_85509be71e2d_37 : Clause := .duty "从事规模化养殖畜禽修建工程设施需要使用草原的" "" "办理征收、征用或者使用草原审核手续"
theorem rule_85509be71e2d_37 (f : Key → Fact) :
    evaluate check_85509be71e2d_37 f = .opposed ↔ Opposed check_85509be71e2d_37 f :=
  opposed_iff _ _
example : probes check_85509be71e2d_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十一条（节选）　药品经营企业作为申请人申请广告批准文号的，必须征得药品生产企业的同意。
条件义务
-/
def check_2ec210b2fe84_31 : Clause := .duty "药品经营企业作为申请人申请广告批准文号的" "" "征得药品生产企业的同意"
theorem rule_2ec210b2fe84_31 (f : Key → Fact) :
    evaluate check_2ec210b2fe84_31 f = .opposed ↔ Opposed check_2ec210b2fe84_31 f :=
  opposed_iff _ _
example : probes check_2ec210b2fe84_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十一条（节选）　申请人、第三人委托代理人的，应当向行政复议机关提交委托书。
条件义务
-/
def check_f7e7571aa064_11 : Clause := .duty "申请人、第三人委托代理人的" "" "向行政复议机关提交委托书"
theorem rule_f7e7571aa064_11 (f : Key → Fact) :
    evaluate check_f7e7571aa064_11 f = .opposed ↔ Opposed check_f7e7571aa064_11 f :=
  opposed_iff _ _
example : probes check_f7e7571aa064_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十二条（节选）　申请人口头申请行政复议的，应当在笔录上签名或者盖章。
条件义务
-/
def check_f7e7571aa064_12 : Clause := .duty "申请人口头申请行政复议的" "" "在笔录上签名或者盖章"
theorem rule_f7e7571aa064_12 (f : Key → Fact) :
    evaluate check_f7e7571aa064_12 f = .opposed ↔ Opposed check_f7e7571aa064_12 f :=
  opposed_iff _ _
example : probes check_f7e7571aa064_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十八条（节选）　行政复议机关在行政复议事项审查过程中发现其他有受理权的行政复议机关也受理了的，应当告知申请人选择其中一个行政复议机关。
条件义务
-/
def check_f7e7571aa064_18 : Clause := .duty "行政复议机关在行政复议事项审查过程中发现其他有受理权的行政复议机关也受理了的" "" "告知申请人选择其中一个行政复议机关"
theorem rule_f7e7571aa064_18 (f : Key → Fact) :
    evaluate check_f7e7571aa064_18 f = .opposed ↔ Opposed check_f7e7571aa064_18 f :=
  opposed_iff _ _
example : probes check_f7e7571aa064_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十二条（节选）　行政复议事项需要调查的，应当由两名以上行政复议工作人员进行。
条件义务
-/
def check_f7e7571aa064_22 : Clause := .duty "行政复议事项需要调查的" "" "由两名以上行政复议工作人员进行"
theorem rule_f7e7571aa064_22 (f : Key → Fact) :
    evaluate check_f7e7571aa064_22 f = .opposed ↔ Opposed check_f7e7571aa064_22 f :=
  opposed_iff _ _
example : probes check_f7e7571aa064_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十四条（节选）　对物证和现场需要勘验的，应当由两名以上行政复议工作人员进行。
条件义务
-/
def check_f7e7571aa064_24 : Clause := .duty "对物证和现场需要勘验的" "" "由两名以上行政复议工作人员进行"
theorem rule_f7e7571aa064_24 (f : Key → Fact) :
    evaluate check_f7e7571aa064_24 f = .opposed ↔ Opposed check_f7e7571aa064_24 f :=
  opposed_iff _ _
example : probes check_f7e7571aa064_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十五条（节选）　行政执法监督事项涉及有关单位职责和权限的，有关单位应当及时予以协助。
条件义务
-/
def check_bf93147cfd79_25 : Clause := .duty "行政执法监督事项涉及有关单位职责和权限的" "有关单位" "及时予以协助"
theorem rule_bf93147cfd79_25 (f : Key → Fact) :
    evaluate check_bf93147cfd79_25 f = .opposed ↔ Opposed check_bf93147cfd79_25 f :=
  opposed_iff _ _
example : probes check_bf93147cfd79_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十六条（节选）　行政执法监督事项涉及国家秘密、商业秘密或者个人隐私的，行政执法监督机关及其工作人员应当依法予以保密。
条件义务
-/
def check_bf93147cfd79_26 : Clause := .duty "行政执法监督事项涉及国家秘密、商业秘密或者个人隐私的" "行政执法监督机关及其工作人员" "依法予以保密"
theorem rule_bf93147cfd79_26 (f : Key → Fact) :
    evaluate check_bf93147cfd79_26 f = .opposed ↔ Opposed check_bf93147cfd79_26 f :=
  opposed_iff _ _
example : probes check_bf93147cfd79_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十七条（节选）　行政执法监督人员与办理的监督事项有利害关系或者其他关系可能影响公正处理的，应当回避。
条件义务
-/
def check_bf93147cfd79_27 : Clause := .duty "行政执法监督人员与办理的监督事项有利害关系或者其他关系可能影响公正处理的" "" "回避"
theorem rule_bf93147cfd79_27 (f : Key → Fact) :
    evaluate check_bf93147cfd79_27 f = .opposed ↔ Opposed check_bf93147cfd79_27 f :=
  opposed_iff _ _
example : probes check_bf93147cfd79_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第三十一条（节选）　司法行政部门发现行政执法部门的行政执法存在严重问题的，应当对该行政执法部门负责人进行约谈。
条件义务
-/
def check_bf93147cfd79_31 : Clause := .duty "司法行政部门发现行政执法部门的行政执法存在严重问题的" "" "对该行政执法部门负责人进行约谈"
theorem rule_bf93147cfd79_31 (f : Key → Fact) :
    evaluate check_bf93147cfd79_31 f = .opposed ↔ Opposed check_bf93147cfd79_31 f :=
  opposed_iff _ _
example : probes check_bf93147cfd79_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第七条（节选）　未经批准的，不得立项。
条件禁止
-/
def check_2aea0b61f66b_7 : Clause := .ban "未经批准的" "" "立项"
theorem rule_2aea0b61f66b_7 (f : Key → Fact) :
    evaluate check_2aea0b61f66b_7 f = .opposed ↔ Opposed check_2aea0b61f66b_7 f :=
  opposed_iff _ _
example : probes check_2aea0b61f66b_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第二十条（节选）　计量行政部门应当在国家规定的期限内作出处理决定，并将处理决定及时告知当事人。
并列义务
-/
def check_b7724ec948d2_20 : Clause := .both "计量行政部门" "在国家规定的期限内作出处理决定" "将处理决定及时告知当事人"
theorem rule_b7724ec948d2_20 (f : Key → Fact) :
    evaluate check_b7724ec948d2_20 f = .opposed ↔ Opposed check_b7724ec948d2_20 f :=
  opposed_iff _ _
example : probes check_b7724ec948d2_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第三十条（节选）　经采取措施后仍达不到国家污染防治标准的，应当逐步迁出。
条件义务
-/
def check_480a04fad682_30 : Clause := .duty "经采取措施后仍达不到国家污染防治标准的" "" "逐步迁出"
theorem rule_480a04fad682_30 (f : Key → Fact) :
    evaluate check_480a04fad682_30 f = .opposed ↔ Opposed check_480a04fad682_30 f :=
  opposed_iff _ _
example : probes check_480a04fad682_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第十条（节选）　任何组织或者个人发现界标被移动、损毁、遗失的，应当向外事部门、移民管理机构或者边防部队报告。
条件义务
-/
def check_002ece5ef011_10 : Clause := .duty "任何组织或者个人发现界标被移动、损毁、遗失的" "" "向外事部门、移民管理机构或者边防部队报告"
theorem rule_002ece5ef011_10 (f : Key → Fact) :
    evaluate check_002ece5ef011_10 f = .opposed ↔ Opposed check_002ece5ef011_10 f :=
  opposed_iff _ _
example : probes check_002ece5ef011_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第三十二条（节选）　企业事业单位和其他生产经营者应当按照法律法规和国家有关规定设置入河排污口，并按有关规定设置入河排污口固定标志。
并列义务
-/
def check_219ff7648ca9_32 : Clause := .both "企业事业单位和其他生产经营者" "按照法律法规和国家有关规定设置入河排污口" "按有关规定设置入河排污口固定标志"
theorem rule_219ff7648ca9_32 (f : Key → Fact) :
    evaluate check_219ff7648ca9_32 f = .opposed ↔ Opposed check_219ff7648ca9_32 f :=
  opposed_iff _ _
example : probes check_219ff7648ca9_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五十一条（节选）　城镇污水管网能够延伸到农村区域的，应当将农村污水接入城镇污水管网集中处理。
条件义务
-/
def check_219ff7648ca9_51 : Clause := .duty "城镇污水管网能够延伸到农村区域的" "" "将农村污水接入城镇污水管网集中处理"
theorem rule_219ff7648ca9_51 (f : Key → Fact) :
    evaluate check_219ff7648ca9_51 f = .opposed ↔ Opposed check_219ff7648ca9_51 f :=
  opposed_iff _ _
example : probes check_219ff7648ca9_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十八条（节选）　对可能影响通信设施安全运行的，应当与通信主管部门协调解决。
条件义务
-/
def check_f9868d94c22d_28 : Clause := .duty "对可能影响通信设施安全运行的" "" "与通信主管部门协调解决"
theorem rule_f9868d94c22d_28 (f : Key → Fact) :
    evaluate check_f9868d94c22d_28 f = .opposed ↔ Opposed check_f9868d94c22d_28 f :=
  opposed_iff _ _
example : probes check_f9868d94c22d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十一条（节选）　通信设施产权人或者管理人需要进入他人场所对通信设施进行维护管理的，该场所的产权人或者管理人应当提供通行和维护便利。
条件义务
-/
def check_f9868d94c22d_31 : Clause := .duty "通信设施产权人或者管理人需要进入他人场所对通信设施进行维护管理的" "该场所的产权人或者管理人" "提供通行和维护便利"
theorem rule_f9868d94c22d_31 (f : Key → Fact) :
    evaluate check_f9868d94c22d_31 f = .opposed ↔ Opposed check_f9868d94c22d_31 f :=
  opposed_iff _ _
example : probes check_f9868d94c22d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十五条（节选）　新建、改建县乡公路的，应当同时建设乡村客运站点等设施。
条件义务
-/
def check_116a26f32e0c_15 : Clause := .duty "新建、改建县乡公路的" "" "同时建设乡村客运站点等设施"
theorem rule_116a26f32e0c_15 (f : Key → Fact) :
    evaluate check_116a26f32e0c_15 f = .opposed ↔ Opposed check_116a26f32e0c_15 f :=
  opposed_iff _ _
example : probes check_116a26f32e0c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第三十四条（节选）　机动车维修经营者承接特约维修服务的，应当具备汽车整车维修企业开业条件。
条件义务
-/
def check_116a26f32e0c_34 : Clause := .duty "机动车维修经营者承接特约维修服务的" "" "具备汽车整车维修企业开业条件"
theorem rule_116a26f32e0c_34 (f : Key → Fact) :
    evaluate check_116a26f32e0c_34 f = .opposed ↔ Opposed check_116a26f32e0c_34 f :=
  opposed_iff _ _
example : probes check_116a26f32e0c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第四十五条（节选）　省外运输车辆在本省从事驻点运输的，必须接受运输驻在地交通运输主管部门的管理。
条件义务
-/
def check_116a26f32e0c_45 : Clause := .duty "省外运输车辆在本省从事驻点运输的" "" "接受运输驻在地交通运输主管部门的管理"
theorem rule_116a26f32e0c_45 (f : Key → Fact) :
    evaluate check_116a26f32e0c_45 f = .opposed ↔ Opposed check_116a26f32e0c_45 f :=
  opposed_iff _ _
example : probes check_116a26f32e0c_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十六条（节选）　邮政企业变更邮政普遍服务营业场所的名称、营业时间、经营方式、产权性质和地址等信息的，应当向邮政营业场所所在地的市、州邮政管理部门备案并予以公告。
条件义务
-/
def check_efd5e265efff_16 : Clause := .duty "邮政企业变更邮政普遍服务营业场所的名称、营业时间、经营方式、产权性质和地址等信息的" "" "向邮政营业场所所在地的市、州邮政管理部门备案并予以公告"
theorem rule_efd5e265efff_16 (f : Key → Fact) :
    evaluate check_efd5e265efff_16 f = .opposed ↔ Opposed check_efd5e265efff_16 f :=
  opposed_iff _ _
example : probes check_efd5e265efff_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十九条（节选）　标准地名和门牌号码发生变更的，民政部门和公安部门应当及时公布。
条件义务
-/
def check_efd5e265efff_19 : Clause := .duty "标准地名和门牌号码发生变更的" "民政部门和公安部门" "及时公布"
theorem rule_efd5e265efff_19 (f : Key → Fact) :
    evaluate check_efd5e265efff_19 f = .opposed ↔ Opposed check_efd5e265efff_19 f :=
  opposed_iff _ _
example : probes check_efd5e265efff_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十八条（节选）　两个以上经营快递业务的企业使用统一的商标、字号、快递运单及其配套的信息系统的，应当在服务质量、安全保障、业务流程、用户投诉、损失赔偿、生态环保、从业人员权益保障等方面实行统一管理。
条件义务
-/
def check_efd5e265efff_28 : Clause := .duty "两个以上经营快递业务的企业使用统一的商标、字号、快递运单及其配套的信息系统的" "" "在服务质量、安全保障、业务流程、用户投诉、损失赔偿、生态环保、从业人员权益保障等方面实行统一管理"
theorem rule_efd5e265efff_28 (f : Key → Fact) :
    evaluate check_efd5e265efff_28 f = .opposed ↔ Opposed check_efd5e265efff_28 f :=
  opposed_iff _ _
example : probes check_efd5e265efff_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十九条（节选）　道路与高速铁路交叉、并行的，应当提高安全防护设施等级。
条件义务
-/
def check_72b5d14dd88c_19 : Clause := .duty "道路与高速铁路交叉、并行的" "" "提高安全防护设施等级"
theorem rule_72b5d14dd88c_19 (f : Key → Fact) :
    evaluate check_72b5d14dd88c_19 f = .opposed ↔ Opposed check_72b5d14dd88c_19 f :=
  opposed_iff _ _
example : probes check_72b5d14dd88c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十七条（节选）　专用地震监测台网、强震动监测设施中止或者终止运行的，应当报省地震工作主管部门备案。
条件义务
-/
def check_2d817a16367d_17 : Clause := .duty "专用地震监测台网、强震动监测设施中止或者终止运行的" "" "报省地震工作主管部门备案"
theorem rule_2d817a16367d_17 (f : Key → Fact) :
    evaluate check_2d817a16367d_17 f = .opposed ↔ Opposed check_2d817a16367d_17 f :=
  opposed_iff _ _
example : probes check_2d817a16367d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十七条（节选）　设计单位应当按照抗震设防要求和工程建设强制性标准进行抗震设计，并对抗震设计的质量以及出具的施工图设计文件的准确性负责。
并列义务
-/
def check_2d817a16367d_27 : Clause := .both "设计单位" "按照抗震设防要求和工程建设强制性标准进行抗震设计" "对抗震设计的质量以及出具的施工图设计文件的准确性负责"
theorem rule_2d817a16367d_27 (f : Key → Fact) :
    evaluate check_2d817a16367d_27 f = .opposed ↔ Opposed check_2d817a16367d_27 f :=
  opposed_iff _ _
example : probes check_2d817a16367d_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十三条（节选）　食品小作坊、小餐饮店、小食杂店的登记证和食品摊贩的备案卡有效期届满继续生产经营的，应当在有效期届满三十个工作日前向原登记、备案部门提出延续申请。
条件义务
-/
def check_3ca79ad0afe8_13 : Clause := .duty "食品小作坊、小餐饮店、小食杂店的登记证和食品摊贩的备案卡有效期届满继续生产经营的" "" "在有效期届满三十个工作日前向原登记、备案部门提出延续申请"
theorem rule_3ca79ad0afe8_13 (f : Key → Fact) :
    evaluate check_3ca79ad0afe8_13 f = .opposed ↔ Opposed check_3ca79ad0afe8_13 f :=
  opposed_iff _ _
example : probes check_3ca79ad0afe8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第二十九条（节选）　食品小作坊生产经营散装食品的，应当在散装食品的容器、外包装上标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容。
条件义务
-/
def check_3ca79ad0afe8_29 : Clause := .duty "食品小作坊生产经营散装食品的" "" "在散装食品的容器、外包装上标明食品的名称、生产日期或者生产批号、保质期以及生产经营者名称、地址、联系方式等内容"
theorem rule_3ca79ad0afe8_29 (f : Key → Fact) :
    evaluate check_3ca79ad0afe8_29 f = .opposed ↔ Opposed check_3ca79ad0afe8_29 f :=
  opposed_iff _ _
example : probes check_3ca79ad0afe8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第三十七条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩发生食品安全事故的，各级人民政府及其有关部门应当按照法律、法规以及食品安全事故应急预案的规定及时调查、处置。
条件义务
-/
def check_3ca79ad0afe8_37 : Clause := .duty "食品小作坊、小餐饮店、小食杂店和食品摊贩发生食品安全事故的" "各级人民政府及其有关部门" "按照法律、法规以及食品安全事故应急预案的规定及时调查、处置"
theorem rule_3ca79ad0afe8_37 (f : Key → Fact) :
    evaluate check_3ca79ad0afe8_37 f = .opposed ↔ Opposed check_3ca79ad0afe8_37 f :=
  opposed_iff _ _
example : probes check_3ca79ad0afe8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十五条（节选）　未取得矿泉水鉴定证书的，不得以矿泉水的名称进行开发。
条件禁止
-/
def check_c29aecaf7aab_15 : Clause := .ban "未取得矿泉水鉴定证书的" "" "以矿泉水的名称进行开发"
theorem rule_c29aecaf7aab_15 (f : Key → Fact) :
    evaluate check_c29aecaf7aab_15 f = .opposed ↔ Opposed check_c29aecaf7aab_15 f :=
  opposed_iff _ _
example : probes check_c29aecaf7aab_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第九条（节选）　未经验收或者经验收不合格的，不得使用。
条件禁止
-/
def check_b7611b55c640_9 : Clause := .ban "未经验收或者经验收不合格的" "" "使用"
theorem rule_b7611b55c640_9 (f : Key → Fact) :
    evaluate check_b7611b55c640_9 f = .opposed ↔ Opposed check_b7611b55c640_9 f :=
  opposed_iff _ _
example : probes check_b7611b55c640_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十九条（节选）　滞留在高速公路上的车辆或者货物影响高速公路安全畅通的，车辆或者货物实际管理人应当进行转移处理。
条件义务
-/
def check_b7611b55c640_19 : Clause := .duty "滞留在高速公路上的车辆或者货物影响高速公路安全畅通的" "车辆或者货物实际管理人" "进行转移处理"
theorem rule_b7611b55c640_19 (f : Key → Fact) :
    evaluate check_b7611b55c640_19 f = .opposed ↔ Opposed check_b7611b55c640_19 f :=
  opposed_iff _ _
example : probes check_b7611b55c640_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二十八条（节选）　涉及交通安全的，应当通报公安机关交通管理部门。
条件义务
-/
def check_b7611b55c640_28 : Clause := .duty "涉及交通安全的" "" "通报公安机关交通管理部门"
theorem rule_b7611b55c640_28 (f : Key → Fact) :
    evaluate check_b7611b55c640_28 f = .opposed ↔ Opposed check_b7611b55c640_28 f :=
  opposed_iff _ _
example : probes check_b7611b55c640_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
