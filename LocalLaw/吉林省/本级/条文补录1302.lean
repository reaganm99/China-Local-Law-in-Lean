import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第十五条（节选）　不得开发建设瓶组液化石油气供气工程。
直接禁止行为
-/
def check_9211ee88d043_15 : Rule := ⟨.direct, "", "", "开发建设瓶组液化石油气供气工程"⟩
theorem rule_9211ee88d043_15 (e : Evidence) :
    review check_9211ee88d043_15 e = .conflict ↔ conflictFacts check_9211ee88d043_15 e :=
  conflict_iff check_9211ee88d043_15 e
example : tests check_9211ee88d043_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第二十四条（节选）　用户室内装饰、装修不得覆盖燃气设施；
直接禁止行为
-/
def check_9211ee88d043_24 : Rule := ⟨.direct, "用户室内装饰、装修", "", "覆盖燃气设施"⟩
theorem rule_9211ee88d043_24 (e : Evidence) :
    review check_9211ee88d043_24 e = .conflict ↔ conflictFacts check_9211ee88d043_24 e :=
  conflict_iff check_9211ee88d043_24 e
example : tests check_9211ee88d043_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十六条（节选）　科学、合理制定临床用血计划，不得浪费和滥用血液。
直接禁止行为
-/
def check_470db5baf8b0_16 : Rule := ⟨.direct, "科学、合理制定临床用血计划，", "", "浪费和滥用血液"⟩
theorem rule_470db5baf8b0_16 (e : Evidence) :
    review check_470db5baf8b0_16 e = .conflict ↔ conflictFacts check_470db5baf8b0_16 e :=
  conflict_iff check_470db5baf8b0_16 e
example : tests check_470db5baf8b0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第二十七条（节选）　在发电厂、变电站、风力和太阳能等新能源发电场、换流站上空和架空电力线路保护区内不得进行无人驾驶航空器放飞、滑翔伞或者翼装飞行等活动。
直接禁止行为
-/
def check_d70b7ebaa6e2_27 : Rule := ⟨.direct, "在发电厂、变电站、风力和太阳能等新能源发电场、换流站上空和架空电力线路保护区内", "", "进行无人驾驶航空器放飞、滑翔伞或者翼装飞行等活动"⟩
theorem rule_d70b7ebaa6e2_27 (e : Evidence) :
    review check_d70b7ebaa6e2_27 e = .conflict ↔ conflictFacts check_d70b7ebaa6e2_27 e :=
  conflict_iff check_d70b7ebaa6e2_27 e
example : tests check_d70b7ebaa6e2_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十五条（节选）　通信、广播电视等线路设施与电力线路设施之间一般不得相互搭挂、交叉跨越。
直接禁止行为
-/
def check_d70b7ebaa6e2_35 : Rule := ⟨.direct, "通信、广播电视等线路设施与电力线路设施之间一般", "", "相互搭挂、交叉跨越"⟩
theorem rule_d70b7ebaa6e2_35 (e : Evidence) :
    review check_d70b7ebaa6e2_35 e = .conflict ↔ conflictFacts check_d70b7ebaa6e2_35 e :=
  conflict_iff check_d70b7ebaa6e2_35 e
example : tests check_d70b7ebaa6e2_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第二十九条（节选）　禁止为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所。
直接禁止行为
-/
def check_4345d502c9a6_29 : Rule := ⟨.direct, "", "", "为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所"⟩
theorem rule_4345d502c9a6_29 (e : Evidence) :
    review check_4345d502c9a6_29 e = .conflict ↔ conflictFacts check_4345d502c9a6_29 e :=
  conflict_iff check_4345d502c9a6_29 e
example : tests check_4345d502c9a6_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第五十三条（节选）　畜禽屠宰厂被吊销畜禽屠宰证书的，其法定代表人（负责人）、直接负责的主管人员和其他直接责任人员自处罚决定作出之日起五年内不得申请畜禽屠宰证书或者从事畜禽屠宰管理活动；
直接禁止行为
-/
def check_4345d502c9a6_53 : Rule := ⟨.direct, "畜禽屠宰厂被吊销畜禽屠宰证书的，其法定代表人（负责人）、直接负责的主管人员和其他直接责任人员自处罚决定作出之日起五年内", "", "申请畜禽屠宰证书或者从事畜禽屠宰管理活动"⟩
theorem rule_4345d502c9a6_53 (e : Evidence) :
    review check_4345d502c9a6_53 e = .conflict ↔ conflictFacts check_4345d502c9a6_53 e :=
  conflict_iff check_4345d502c9a6_53 e
example : tests check_4345d502c9a6_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第七条（节选）　评审机构和专家不得泄露提交评审的有关资料。
直接禁止行为
-/
def check_958672ca2485_7 : Rule := ⟨.direct, "评审机构和专家", "", "泄露提交评审的有关资料"⟩
theorem rule_958672ca2485_7 (e : Evidence) :
    review check_958672ca2485_7 e = .conflict ↔ conflictFacts check_958672ca2485_7 e :=
  conflict_iff check_958672ca2485_7 e
example : tests check_958672ca2485_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十八条（节选）　建设项目未经国务院授权的部门批准，不得压覆已登记的矿产资源储量。
须事先取得批准
-/
def check_958672ca2485_18 : Rule := ⟨.prior .approval, "建设项目未经国务院授权的部门批准，", "未经国务院授权的部门批准", "压覆已登记的矿产资源储量"⟩
theorem rule_958672ca2485_18 (e : Evidence) :
    review check_958672ca2485_18 e = .conflict ↔ conflictFacts check_958672ca2485_18 e :=
  conflict_iff check_958672ca2485_18 e
example : tests check_958672ca2485_18 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第十条（节选）　禁止任何单位和个人无证、越界或非法进入他人依法设定的勘查作业区和矿区范围内勘查、开采矿产资源。
直接禁止行为
-/
def check_14d6367da2ce_10 : Rule := ⟨.direct, "", "", "任何单位和个人无证、越界或非法进入他人依法设定的勘查作业区和矿区范围内勘查、开采矿产资源"⟩
theorem rule_14d6367da2ce_10 (e : Evidence) :
    review check_14d6367da2ce_10 e = .conflict ↔ conflictFacts check_14d6367da2ce_10 e :=
  conflict_iff check_14d6367da2ce_10 e
example : tests check_14d6367da2ce_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十二条（节选）　禁止乱来滥挖或采取破坏性开采方法开采矿产资源。
直接禁止行为
-/
def check_14d6367da2ce_32 : Rule := ⟨.direct, "", "", "乱来滥挖或采取破坏性开采方法开采矿产资源"⟩
theorem rule_14d6367da2ce_32 (e : Evidence) :
    review check_14d6367da2ce_32 e = .conflict ↔ conflictFacts check_14d6367da2ce_32 e :=
  conflict_iff check_14d6367da2ce_32 e
example : tests check_14d6367da2ce_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十二条（节选）　禁止大矿小开、同一矿床多家开采。
直接禁止行为
-/
def check_60f8bc77ca1d_12 : Rule := ⟨.direct, "", "", "大矿小开、同一矿床多家开采"⟩
theorem rule_60f8bc77ca1d_12 (e : Evidence) :
    review check_60f8bc77ca1d_12 e = .conflict ↔ conflictFacts check_60f8bc77ca1d_12 e :=
  conflict_iff check_60f8bc77ca1d_12 e
example : tests check_60f8bc77ca1d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第二十一条（节选）　承储省级政府粮食储备的企业不得从事商业性经营业务。
直接禁止行为
-/
def check_48e77c1b2f4f_21 : Rule := ⟨.direct, "承储省级政府粮食储备的企业", "", "从事商业性经营业务"⟩
theorem rule_48e77c1b2f4f_21 (e : Evidence) :
    review check_48e77c1b2f4f_21 e = .conflict ↔ conflictFacts check_48e77c1b2f4f_21 e :=
  conflict_iff check_48e77c1b2f4f_21 e
example : tests check_48e77c1b2f4f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十四条（节选）　任何组织和个人未经依法授权，不得使用红十字标志和名称。
须事先办理手续
-/
def check_bdbe34b4f9a2_24 : Rule := ⟨.prior .procedure, "任何组织和个人未经依法授权，", "未经依法授权", "使用红十字标志和名称"⟩
theorem rule_bdbe34b4f9a2_24 (e : Evidence) :
    review check_bdbe34b4f9a2_24 e = .conflict ↔ conflictFacts check_bdbe34b4f9a2_24 e :=
  conflict_iff check_bdbe34b4f9a2_24 e
example : tests check_bdbe34b4f9a2_24 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十一条（节选）　捐赠人不得指定其利害关系人作为受益人。
直接禁止行为
-/
def check_bdbe34b4f9a2_31 : Rule := ⟨.direct, "捐赠人", "", "指定其利害关系人作为受益人"⟩
theorem rule_bdbe34b4f9a2_31 (e : Evidence) :
    review check_bdbe34b4f9a2_31 e = .conflict ↔ conflictFacts check_bdbe34b4f9a2_31 e :=
  conflict_iff check_bdbe34b4f9a2_31 e
example : tests check_bdbe34b4f9a2_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十九条（节选）　红十字会的财产受法律保护，任何组织和个人不得私分、挪用、截留或者侵占。
直接禁止行为
-/
def check_bdbe34b4f9a2_39 : Rule := ⟨.direct, "红十字会的财产受法律保护，任何组织和个人", "", "私分、挪用、截留或者侵占"⟩
theorem rule_bdbe34b4f9a2_39 (e : Evidence) :
    review check_bdbe34b4f9a2_39 e = .conflict ↔ conflictFacts check_bdbe34b4f9a2_39 e :=
  conflict_iff check_bdbe34b4f9a2_39 e
example : tests check_bdbe34b4f9a2_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十四条（节选）　不得随意扩展展陈内容。
直接禁止行为
-/
def check_72d025b3457e_34 : Rule := ⟨.direct, "", "", "随意扩展展陈内容"⟩
theorem rule_72d025b3457e_34 (e : Evidence) :
    review check_72d025b3457e_34 e = .conflict ↔ conflictFacts check_72d025b3457e_34 e :=
  conflict_iff check_72d025b3457e_34 e
example : tests check_72d025b3457e_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第十二条（节选）　下级地方统计调查项目的主要内容不得与上级地方统计调查项目的内容重复、矛盾。
直接禁止行为
-/
def check_b0296096f321_12 : Rule := ⟨.direct, "下级地方统计调查项目的主要内容", "", "与上级地方统计调查项目的内容重复、矛盾"⟩
theorem rule_b0296096f321_12 (e : Evidence) :
    review check_b0296096f321_12 e = .conflict ↔ conflictFacts check_b0296096f321_12 e :=
  conflict_iff check_b0296096f321_12 e
example : tests check_b0296096f321_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十二条（节选）　绿地、绿化设施受法律保护，任何单位和个人不得随意改变用途或侵占、破坏。
直接禁止行为
-/
def check_7d0bac280339_32 : Rule := ⟨.direct, "绿地、绿化设施受法律保护，任何单位和个人", "", "随意改变用途或侵占、破坏"⟩
theorem rule_7d0bac280339_32 (e : Evidence) :
    review check_7d0bac280339_32 e = .conflict ↔ conflictFacts check_7d0bac280339_32 e :=
  conflict_iff check_7d0bac280339_32 e
example : tests check_7d0bac280339_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十四条（节选）　财政部门、执法机关不得以任何形式下达罚没收入指标。
直接禁止行为
-/
def check_f01f6b2c7517_24 : Rule := ⟨.direct, "财政部门、执法机关", "", "以任何形式下达罚没收入指标"⟩
theorem rule_f01f6b2c7517_24 (e : Evidence) :
    review check_f01f6b2c7517_24 e = .conflict ↔ conflictFacts check_f01f6b2c7517_24 e :=
  conflict_iff check_f01f6b2c7517_24 e
example : tests check_f01f6b2c7517_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十一条（节选）　赡养人、扶养人不得以放弃继承权或者老年人离婚、再婚以及其他原因而拒绝履行法定的赡养、扶养义务。
直接禁止行为
-/
def check_d20e77ef9e0b_11 : Rule := ⟨.direct, "赡养人、扶养人", "", "以放弃继承权或者老年人离婚、再婚以及其他原因而拒绝履行法定的赡养、扶养义务"⟩
theorem rule_d20e77ef9e0b_11 (e : Evidence) :
    review check_d20e77ef9e0b_11 e = .conflict ↔ conflictFacts check_d20e77ef9e0b_11 e :=
  conflict_iff check_d20e77ef9e0b_11 e
example : tests check_d20e77ef9e0b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十五条（节选）　赡养协议的内容不得违反法律的规定。
直接禁止行为
-/
def check_d20e77ef9e0b_15 : Rule := ⟨.direct, "赡养协议的内容", "", "违反法律的规定"⟩
theorem rule_d20e77ef9e0b_15 (e : Evidence) :
    review check_d20e77ef9e0b_15 e = .conflict ↔ conflictFacts check_d20e77ef9e0b_15 e :=
  conflict_iff check_d20e77ef9e0b_15 e
example : tests check_d20e77ef9e0b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第十八条（节选）　子女或者其他亲属不得干涉老年人的婚姻自由和再婚后的家庭生活。
直接禁止行为
-/
def check_d20e77ef9e0b_18 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人的婚姻自由和再婚后的家庭生活"⟩
theorem rule_d20e77ef9e0b_18 (e : Evidence) :
    review check_d20e77ef9e0b_18 e = .conflict ↔ conflictFacts check_d20e77ef9e0b_18 e :=
  conflict_iff check_d20e77ef9e0b_18 e
example : tests check_d20e77ef9e0b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第三十六条（节选）　养老服务设施用地，非经法定程序不得改变用途。
直接禁止行为
-/
def check_d20e77ef9e0b_36 : Rule := ⟨.direct, "养老服务设施用地，非经法定程序", "", "改变用途"⟩
theorem rule_d20e77ef9e0b_36 (e : Evidence) :
    review check_d20e77ef9e0b_36 e = .conflict ↔ conflictFacts check_d20e77ef9e0b_36 e :=
  conflict_iff check_d20e77ef9e0b_36 e
example : tests check_d20e77ef9e0b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十六条（节选）　禁止任何单位和个人损毁或者非法占用农田基础设施。
直接禁止行为
-/
def check_aed8d7f8c4bc_16 : Rule := ⟨.direct, "", "", "任何单位和个人损毁或者非法占用农田基础设施"⟩
theorem rule_aed8d7f8c4bc_16 (e : Evidence) :
    review check_aed8d7f8c4bc_16 e = .conflict ↔ conflictFacts check_aed8d7f8c4bc_16 e :=
  conflict_iff check_aed8d7f8c4bc_16 e
example : tests check_aed8d7f8c4bc_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十七条（节选）　任何部门、其他组织和个人均不得挪用、克扣职业教育经费。
直接禁止行为
-/
def check_828c7e744b38_27 : Rule := ⟨.direct, "任何部门、其他组织和个人均", "", "挪用、克扣职业教育经费"⟩
theorem rule_828c7e744b38_27 (e : Evidence) :
    review check_828c7e744b38_27 e = .conflict ↔ conflictFacts check_828c7e744b38_27 e :=
  conflict_iff check_828c7e744b38_27 e
example : tests check_828c7e744b38_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十四条（节选）　在自然保护区的缓冲区内禁止开展旅游和生产经营活动。
直接禁止行为
-/
def check_28637dc7c46c_14 : Rule := ⟨.direct, "在自然保护区的缓冲区内", "", "开展旅游和生产经营活动"⟩
theorem rule_28637dc7c46c_14 (e : Evidence) :
    review check_28637dc7c46c_14 e = .conflict ↔ conflictFacts check_28637dc7c46c_14 e :=
  conflict_iff check_28637dc7c46c_14 e
example : tests check_28637dc7c46c_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十六条（节选）　在自然保护区的核心区和缓冲区内不得建设与保护方向不一致的任何设施。
直接禁止行为
-/
def check_28637dc7c46c_16 : Rule := ⟨.direct, "在自然保护区的核心区和缓冲区内", "", "建设与保护方向不一致的任何设施"⟩
theorem rule_28637dc7c46c_16 (e : Evidence) :
    review check_28637dc7c46c_16 e = .conflict ↔ conflictFacts check_28637dc7c46c_16 e :=
  conflict_iff check_28637dc7c46c_16 e
example : tests check_28637dc7c46c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第十五条（节选）　药品上市许可持有人、药品生产企业、药品批发企业不得向个人和无药品生产许可证、药品经营许可证、医疗机构执业许可证从事生产、经营的单位提供药品。
直接禁止行为
-/
def check_2ec210b2fe84_15 : Rule := ⟨.direct, "药品上市许可持有人、药品生产企业、药品批发企业", "", "向个人和无药品生产许可证、药品经营许可证、医疗机构执业许可证从事生产、经营的单位提供药品"⟩
theorem rule_2ec210b2fe84_15 (e : Evidence) :
    review check_2ec210b2fe84_15 e = .conflict ↔ conflictFacts check_2ec210b2fe84_15 e :=
  conflict_iff check_2ec210b2fe84_15 e
example : tests check_2ec210b2fe84_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十一条（节选）　禁止任何单位和个人非法收购药品或者收购过期药品。
直接禁止行为
-/
def check_2ec210b2fe84_21 : Rule := ⟨.direct, "", "", "任何单位和个人非法收购药品或者收购过期药品"⟩
theorem rule_2ec210b2fe84_21 (e : Evidence) :
    review check_2ec210b2fe84_21 e = .conflict ↔ conflictFacts check_2ec210b2fe84_21 e :=
  conflict_iff check_2ec210b2fe84_21 e
example : tests check_2ec210b2fe84_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十三条（节选）　乡（镇）卫生院或者社区卫生服务机构不得再委托他人代购药品。
直接禁止行为
-/
def check_2ec210b2fe84_23 : Rule := ⟨.direct, "乡（镇）卫生院或者社区卫生服务机构", "", "再委托他人代购药品"⟩
theorem rule_2ec210b2fe84_23 (e : Evidence) :
    review check_2ec210b2fe84_23 e = .conflict ↔ conflictFacts check_2ec210b2fe84_23 e :=
  conflict_iff check_2ec210b2fe84_23 e
example : tests check_2ec210b2fe84_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第九条（节选）　在生态功能保护区内，不得从事危害生态功能的活动。
直接禁止行为
-/
def check_2aea0b61f66b_9 : Rule := ⟨.direct, "在生态功能保护区内，", "", "从事危害生态功能的活动"⟩
theorem rule_2aea0b61f66b_9 (e : Evidence) :
    review check_2aea0b61f66b_9 e = .conflict ↔ conflictFacts check_2aea0b61f66b_9 e :=
  conflict_iff check_2aea0b61f66b_9 e
example : tests check_2aea0b61f66b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十二条（节选）　禁止毁林毁草开垦耕地、围垦湿地和围湖造田。
直接禁止行为
-/
def check_2aea0b61f66b_12 : Rule := ⟨.direct, "", "", "毁林毁草开垦耕地、围垦湿地和围湖造田"⟩
theorem rule_2aea0b61f66b_12 (e : Evidence) :
    review check_2aea0b61f66b_12 e = .conflict ↔ conflictFacts check_2aea0b61f66b_12 e :=
  conflict_iff check_2aea0b61f66b_12 e
example : tests check_2aea0b61f66b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十四条（节选）　法定计量检定机构（含授权机构）不得伪造计量检定、检测数据；
直接禁止行为
-/
def check_b7724ec948d2_14 : Rule := ⟨.direct, "法定计量检定机构（含授权机构）", "", "伪造计量检定、检测数据"⟩
theorem rule_b7724ec948d2_14 (e : Evidence) :
    review check_b7724ec948d2_14 e = .conflict ↔ conflictFacts check_b7724ec948d2_14 e :=
  conflict_iff check_b7724ec948d2_14 e
example : tests check_b7724ec948d2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第十一条（节选）　禁止在边界通视道内进行耕种、挖掘、修建设施或者其他经济活动。
直接禁止行为
-/
def check_002ece5ef011_11 : Rule := ⟨.direct, "", "", "在边界通视道内进行耕种、挖掘、修建设施或者其他经济活动"⟩
theorem rule_002ece5ef011_11 (e : Evidence) :
    review check_002ece5ef011_11 e = .conflict ↔ conflictFacts check_002ece5ef011_11 e :=
  conflict_iff check_002ece5ef011_11 e
example : tests check_002ece5ef011_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十九条（节选）　从事施工、生产、种植树木等活动，不得危及已有通信设施的安全或者妨碍线路畅通；
直接禁止行为
-/
def check_f9868d94c22d_29 : Rule := ⟨.direct, "从事施工、生产、种植树木等活动，", "", "危及已有通信设施的安全或者妨碍线路畅通"⟩
theorem rule_f9868d94c22d_29 (e : Evidence) :
    review check_f9868d94c22d_29 e = .conflict ↔ conflictFacts check_f9868d94c22d_29 e :=
  conflict_iff check_f9868d94c22d_29 e
example : tests check_f9868d94c22d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十九条（节选）　包车客运（含非定线旅游客运）车辆，不得沿途招揽旅客。
直接禁止行为
-/
def check_116a26f32e0c_19 : Rule := ⟨.direct, "包车客运（含非定线旅游客运）车辆，", "", "沿途招揽旅客"⟩
theorem rule_116a26f32e0c_19 (e : Evidence) :
    review check_116a26f32e0c_19 e = .conflict ↔ conflictFacts check_116a26f32e0c_19 e :=
  conflict_iff check_116a26f32e0c_19 e
example : tests check_116a26f32e0c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十六条（节选）　禁止在铁路桥下及铁路线路防护网（栏）两侧私搭乱建、堆弃杂物和非法占地经营。
直接禁止行为
-/
def check_72b5d14dd88c_26 : Rule := ⟨.direct, "", "", "在铁路桥下及铁路线路防护网（栏）两侧私搭乱建、堆弃杂物和非法占地经营"⟩
theorem rule_72b5d14dd88c_26 (e : Evidence) :
    review check_72b5d14dd88c_26 e = .conflict ↔ conflictFacts check_72b5d14dd88c_26 e :=
  conflict_iff check_72b5d14dd88c_26 e
example : tests check_72b5d14dd88c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十八条（节选）　任何单位和个人使用的无线电台（站）以及其他仪器、装置，不得干扰铁路运营指挥调度无线电频率的正常使用。
直接禁止行为
-/
def check_72b5d14dd88c_28 : Rule := ⟨.direct, "任何单位和个人使用的无线电台（站）以及其他仪器、装置，", "", "干扰铁路运营指挥调度无线电频率的正常使用"⟩
theorem rule_72b5d14dd88c_28 (e : Evidence) :
    review check_72b5d14dd88c_28 e = .conflict ↔ conflictFacts check_72b5d14dd88c_28 e :=
  conflict_iff check_72b5d14dd88c_28 e
example : tests check_72b5d14dd88c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第十九条（节选）　不得用陆生野生动物及其制品的名称或别称招揽顾客。
直接禁止行为
-/
def check_47e0ed5558c2_19 : Rule := ⟨.direct, "", "", "用陆生野生动物及其制品的名称或别称招揽顾客"⟩
theorem rule_47e0ed5558c2_19 (e : Evidence) :
    review check_47e0ed5558c2_19 e = .conflict ↔ conflictFacts check_47e0ed5558c2_19 e :=
  conflict_iff check_47e0ed5558c2_19 e
example : tests check_47e0ed5558c2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十九条（节选）　严禁盗伐、滥伐森林和林木。
直接禁止行为
-/
def check_97747815740f_19 : Rule := ⟨.direct, "", "", "盗伐、滥伐森林和林木"⟩
theorem rule_97747815740f_19 (e : Evidence) :
    review check_97747815740f_19 e = .conflict ↔ conflictFacts check_97747815740f_19 e :=
  conflict_iff check_97747815740f_19 e
example : tests check_97747815740f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十条（节选）　木材收费单位和个人不得收购没有林木采伐许可证或者其他合法来源证明的木材。
直接禁止行为
-/
def check_97747815740f_20 : Rule := ⟨.direct, "木材收费单位和个人", "", "收购没有林木采伐许可证或者其他合法来源证明的木材"⟩
theorem rule_97747815740f_20 (e : Evidence) :
    review check_97747815740f_20 e = .conflict ↔ conflictFacts check_97747815740f_20 e :=
  conflict_iff check_97747815740f_20 e
example : tests check_97747815740f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十六条（节选）　任何组织和个人不得以欺骗、贿赂等不正当手段取得食品小作坊、小餐饮店、小食杂店登记证和食品摊贩备案卡；
直接禁止行为
-/
def check_3ca79ad0afe8_16 : Rule := ⟨.direct, "任何组织和个人", "", "以欺骗、贿赂等不正当手段取得食品小作坊、小餐饮店、小食杂店登记证和食品摊贩备案卡"⟩
theorem rule_3ca79ad0afe8_16 (e : Evidence) :
    review check_3ca79ad0afe8_16 e = .conflict ↔ conflictFacts check_3ca79ad0afe8_16 e :=
  conflict_iff check_3ca79ad0afe8_16 e
example : tests check_3ca79ad0afe8_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十七条（节选）　经鉴定的矿泉水水源不得生产纯净水等非矿泉水饮品。
直接禁止行为
-/
def check_c29aecaf7aab_17 : Rule := ⟨.direct, "经鉴定的矿泉水水源", "", "生产纯净水等非矿泉水饮品"⟩
theorem rule_c29aecaf7aab_17 (e : Evidence) :
    review check_c29aecaf7aab_17 e = .conflict ↔ conflictFacts check_c29aecaf7aab_17 e :=
  conflict_iff check_c29aecaf7aab_17 e
example : tests check_c29aecaf7aab_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十九条（节选）　禁止超量开采或者超范围开采。
直接禁止行为
-/
def check_c29aecaf7aab_19 : Rule := ⟨.direct, "", "", "超量开采或者超范围开采"⟩
theorem rule_c29aecaf7aab_19 (e : Evidence) :
    review check_c29aecaf7aab_19 e = .conflict ↔ conflictFacts check_c29aecaf7aab_19 e :=
  conflict_iff check_c29aecaf7aab_19 e
example : tests check_c29aecaf7aab_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十七条（节选）　禁止在矿泉水水源保护区内从事旅游及其他可能导致矿泉水水源污染的活动。
直接禁止行为
-/
def check_c29aecaf7aab_27 : Rule := ⟨.direct, "", "", "在矿泉水水源保护区内从事旅游及其他可能导致矿泉水水源污染的活动"⟩
theorem rule_c29aecaf7aab_27 (e : Evidence) :
    review check_c29aecaf7aab_27 e = .conflict ↔ conflictFacts check_c29aecaf7aab_27 e :=
  conflict_iff check_c29aecaf7aab_27 e
example : tests check_c29aecaf7aab_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第五条（节选）　禁止任何单位和个人非法在高速公路上设卡、收费、罚款和拦截车辆。
直接禁止行为
-/
def check_b7611b55c640_5 : Rule := ⟨.direct, "", "", "任何单位和个人非法在高速公路上设卡、收费、罚款和拦截车辆"⟩
theorem rule_b7611b55c640_5 (e : Evidence) :
    review check_b7611b55c640_5 e = .conflict ↔ conflictFacts check_b7611b55c640_5 e :=
  conflict_iff check_b7611b55c640_5 e
example : tests check_b7611b55c640_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十六条（节选）　禁止任何人进入保护区的核心区。
直接禁止行为
-/
def check_9c86af92abd7_16 : Rule := ⟨.direct, "", "", "任何人进入保护区的核心区"⟩
theorem rule_9c86af92abd7_16 (e : Evidence) :
    review check_9c86af92abd7_16 e = .conflict ↔ conflictFacts check_9c86af92abd7_16 e :=
  conflict_iff check_9c86af92abd7_16 e
example : tests check_9c86af92abd7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十八条（节选）　严禁开设与保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_9c86af92abd7_18 : Rule := ⟨.direct, "", "", "开设与保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_9c86af92abd7_18 (e : Evidence) :
    review check_9c86af92abd7_18 e = .conflict ↔ conflictFacts check_9c86af92abd7_18 e :=
  conflict_iff check_9c86af92abd7_18 e
example : tests check_9c86af92abd7_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第二十条（节选）　在合同有效期内，企业不得无故辞退职工。
直接禁止行为
-/
def check_5f28983519d0_20 : Rule := ⟨.direct, "在合同有效期内，企业", "", "无故辞退职工"⟩
theorem rule_5f28983519d0_20 (e : Evidence) :
    review check_5f28983519d0_20 e = .conflict ↔ conflictFacts check_5f28983519d0_20 e :=
  conflict_iff check_5f28983519d0_20 e
example : tests check_5f28983519d0_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
