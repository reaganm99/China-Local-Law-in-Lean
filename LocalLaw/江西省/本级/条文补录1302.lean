import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江西省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa654ac3b78
原文节选
第二十一条（节选）　任何单位或者个人不得克扣、截留、挪用社会科学普及经费和各类组织、个人资助社会科学普及事业的财产；
直接禁止行为
-/
def check_3812f88f3c4d_21 : Rule := ⟨.direct, "任何单位或者个人", "", "克扣、截留、挪用社会科学普及经费和各类组织、个人资助社会科学普及事业的财产"⟩
theorem rule_3812f88f3c4d_21 (e : Evidence) :
    review check_3812f88f3c4d_21 e = .conflict ↔ conflictFacts check_3812f88f3c4d_21 e :=
  conflict_iff check_3812f88f3c4d_21 e
example : tests check_3812f88f3c4d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五条（节选）　地方性法规不得与宪法、法律、行政法规相抵触。
直接禁止行为
-/
def check_797d3d25c0f4_5 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规相抵触"⟩
theorem rule_797d3d25c0f4_5 (e : Evidence) :
    review check_797d3d25c0f4_5 e = .conflict ↔ conflictFacts check_797d3d25c0f4_5 e :=
  conflict_iff check_797d3d25c0f4_5 e
example : tests check_797d3d25c0f4_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十一条（节选）　各级人民政府不得将政府统计机构作为完成地方计划目标责任单位。
直接禁止行为
-/
def check_a56f8a6a5c0d_11 : Rule := ⟨.direct, "各级人民政府", "", "将政府统计机构作为完成地方计划目标责任单位"⟩
theorem rule_a56f8a6a5c0d_11 (e : Evidence) :
    review check_a56f8a6a5c0d_11 e = .conflict ↔ conflictFacts check_a56f8a6a5c0d_11 e :=
  conflict_iff check_a56f8a6a5c0d_11 e
example : tests check_a56f8a6a5c0d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第十七条（节选）　其他社会团体、科研机构不得制发统计调查表。
直接禁止行为
-/
def check_a56f8a6a5c0d_17 : Rule := ⟨.direct, "其他社会团体、科研机构", "", "制发统计调查表"⟩
theorem rule_a56f8a6a5c0d_17 (e : Evidence) :
    review check_a56f8a6a5c0d_17 e = .conflict ↔ conflictFacts check_a56f8a6a5c0d_17 e :=
  conflict_iff check_a56f8a6a5c0d_17 e
example : tests check_a56f8a6a5c0d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第四十七条（节选）　在考核鉴定过程中负有责任的考评人员，不得再从事考核鉴定工作。
直接禁止行为
-/
def check_1ca409835cf5_47 : Rule := ⟨.direct, "在考核鉴定过程中负有责任的考评人员，", "", "再从事考核鉴定工作"⟩
theorem rule_1ca409835cf5_47 (e : Evidence) :
    review check_1ca409835cf5_47 e = .conflict ↔ conflictFacts check_1ca409835cf5_47 e :=
  conflict_iff check_1ca409835cf5_47 e
example : tests check_1ca409835cf5_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十四条（节选）　职工代表大会审议通过、决定的事项不得违反法律、法规的规定。
直接禁止行为
-/
def check_e4717c4274ad_14 : Rule := ⟨.direct, "职工代表大会审议通过、决定的事项", "", "违反法律、法规的规定"⟩
theorem rule_e4717c4274ad_14 (e : Evidence) :
    review check_e4717c4274ad_14 e = .conflict ↔ conflictFacts check_e4717c4274ad_14 e :=
  conflict_iff check_e4717c4274ad_14 e
example : tests check_e4717c4274ad_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第十三条（节选）　禁止擅自制作、伪造、盗用、倒卖计量器具检定、校准的印、证。
擅自行为限制
-/
def check_43fb2cfbb66b_13 : Rule := ⟨.unilateral, "", "擅自", "制作、伪造、盗用、倒卖计量器具检定、校准的印、证"⟩
theorem rule_43fb2cfbb66b_13 (e : Evidence) :
    review check_43fb2cfbb66b_13 e = .conflict ↔ conflictFacts check_43fb2cfbb66b_13 e :=
  conflict_iff check_43fb2cfbb66b_13 e
example : tests check_43fb2cfbb66b_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十八条（节选）　任何单位或者个人不得拒绝、阻碍市场监督执法人员依法进行的计量监督检查；
直接禁止行为
-/
def check_43fb2cfbb66b_28 : Rule := ⟨.direct, "任何单位或者个人", "", "拒绝、阻碍市场监督执法人员依法进行的计量监督检查"⟩
theorem rule_43fb2cfbb66b_28 (e : Evidence) :
    review check_43fb2cfbb66b_28 e = .conflict ↔ conflictFacts check_43fb2cfbb66b_28 e :=
  conflict_iff check_43fb2cfbb66b_28 e
example : tests check_43fb2cfbb66b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十三条（节选）　在距粉煤灰、煤矸石堆存处二十公里范围内，禁止新建、扩建实心粘土砖厂；
直接禁止行为
-/
def check_2df9c29578e6_13 : Rule := ⟨.direct, "在距粉煤灰、煤矸石堆存处二十公里范围内，", "", "新建、扩建实心粘土砖厂"⟩
theorem rule_2df9c29578e6_13 (e : Evidence) :
    review check_2df9c29578e6_13 e = .conflict ↔ conflictFacts check_2df9c29578e6_13 e :=
  conflict_iff check_2df9c29578e6_13 e
example : tests check_2df9c29578e6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第五条（节选）　城镇、乡村建设不得影响水利工程的安全和运行。
直接禁止行为
-/
def check_8b6d3b098901_5 : Rule := ⟨.direct, "城镇、乡村建设", "", "影响水利工程的安全和运行"⟩
theorem rule_8b6d3b098901_5 (e : Evidence) :
    review check_8b6d3b098901_5 e = .conflict ↔ conflictFacts check_8b6d3b098901_5 e :=
  conflict_iff check_8b6d3b098901_5 e
example : tests check_8b6d3b098901_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十五条（节选）　禁止向灌区水利工程渠道水域内倾倒垃圾、丢弃废物。
直接禁止行为
-/
def check_8b6d3b098901_15 : Rule := ⟨.direct, "", "", "向灌区水利工程渠道水域内倾倒垃圾、丢弃废物"⟩
theorem rule_8b6d3b098901_15 (e : Evidence) :
    review check_8b6d3b098901_15 e = .conflict ↔ conflictFacts check_8b6d3b098901_15 e :=
  conflict_iff check_8b6d3b098901_15 e
example : tests check_8b6d3b098901_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第四十二条（节选）　道路运输站（场）经营者不得随意改变站（场）用途和服务功能。
直接禁止行为
-/
def check_27675f8628bd_42 : Rule := ⟨.direct, "道路运输站（场）经营者", "", "随意改变站（场）用途和服务功能"⟩
theorem rule_27675f8628bd_42 (e : Evidence) :
    review check_27675f8628bd_42 e = .conflict ↔ conflictFacts check_27675f8628bd_42 e :=
  conflict_iff check_27675f8628bd_42 e
example : tests check_27675f8628bd_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第六十八条（节选）　班线客运、包车客运、出租汽车和货运经营者发生一次较大道路运输安全事故且负同等以上责任的，县级以上道路运输管理机构一年内不得批准其扩大经营范围、新增客运班线或者车辆。
直接禁止行为
-/
def check_27675f8628bd_68 : Rule := ⟨.direct, "班线客运、包车客运、出租汽车和货运经营者发生一次较大道路运输安全事故且负同等以上责任的，县级以上道路运输管理机构一年内", "", "批准其扩大经营范围、新增客运班线或者车辆"⟩
theorem rule_27675f8628bd_68 (e : Evidence) :
    review check_27675f8628bd_68 e = .conflict ↔ conflictFacts check_27675f8628bd_68 e :=
  conflict_iff check_27675f8628bd_68 e
example : tests check_27675f8628bd_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第八十二条（节选）　被吊销道路运输经营许可证的，自吊销之日起二年内不得申请相应范围的道路运输及相关业务经营许可。
直接禁止行为
-/
def check_27675f8628bd_82 : Rule := ⟨.direct, "被吊销道路运输经营许可证的，自吊销之日起二年内", "", "申请相应范围的道路运输及相关业务经营许可"⟩
theorem rule_27675f8628bd_82 (e : Evidence) :
    review check_27675f8628bd_82 e = .conflict ↔ conflictFacts check_27675f8628bd_82 e :=
  conflict_iff check_27675f8628bd_82 e
example : tests check_27675f8628bd_82 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十二条（节选）　快递企业不得将快递服务车辆通行证出租、出借或者挪作他用。
直接禁止行为
-/
def check_16f0dc247c9c_42 : Rule := ⟨.direct, "快递企业", "", "将快递服务车辆通行证出租、出借或者挪作他用"⟩
theorem rule_16f0dc247c9c_42 (e : Evidence) :
    review check_16f0dc247c9c_42 e = .conflict ↔ conflictFacts check_16f0dc247c9c_42 e :=
  conflict_iff check_16f0dc247c9c_42 e
example : tests check_16f0dc247c9c_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文节选
第二十四条（节选）　不得违法改变阳台、露台污水管道等户内污水收集系统。
直接禁止行为
-/
def check_cee3b18c0e6e_24 : Rule := ⟨.direct, "", "", "违法改变阳台、露台污水管道等户内污水收集系统"⟩
theorem rule_cee3b18c0e6e_24 (e : Evidence) :
    review check_cee3b18c0e6e_24 e = .conflict ↔ conflictFacts check_cee3b18c0e6e_24 e :=
  conflict_iff check_cee3b18c0e6e_24 e
example : tests check_cee3b18c0e6e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第九条（节选）　禁止开办年开采量在省人民政府规定的最低开采规模以下的采石场。
直接禁止行为
-/
def check_def7f30fb3e0_9 : Rule := ⟨.direct, "", "", "开办年开采量在省人民政府规定的最低开采规模以下的采石场"⟩
theorem rule_def7f30fb3e0_9 (e : Evidence) :
    review check_def7f30fb3e0_9 e = .conflict ↔ conflictFacts check_def7f30fb3e0_9 e :=
  conflict_iff check_def7f30fb3e0_9 e
example : tests check_def7f30fb3e0_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第五条（节选）　企业规章制度不得与集体合同的规定相抵触。
直接禁止行为
-/
def check_a9f5c93d8fb4_5 : Rule := ⟨.direct, "企业规章制度", "", "与集体合同的规定相抵触"⟩
theorem rule_a9f5c93d8fb4_5 (e : Evidence) :
    review check_a9f5c93d8fb4_5 e = .conflict ↔ conflictFacts check_a9f5c93d8fb4_5 e :=
  conflict_iff check_a9f5c93d8fb4_5 e
example : tests check_a9f5c93d8fb4_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第五条（节选）　禁止生产、进口或者销售排气污染物超过标准的非道路移动机械。
直接禁止行为
-/
def check_272ee52d9bcb_5 : Rule := ⟨.direct, "", "", "生产、进口或者销售排气污染物超过标准的非道路移动机械"⟩
theorem rule_272ee52d9bcb_5 (e : Evidence) :
    review check_272ee52d9bcb_5 e = .conflict ↔ conflictFacts check_272ee52d9bcb_5 e :=
  conflict_iff check_272ee52d9bcb_5 e
example : tests check_272ee52d9bcb_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第三十三条（节选）　食品小摊贩不得在设区的市、县（市）城区的幼儿园、中小学校门外道路两侧一百米范围内经营。
直接禁止行为
-/
def check_b335a1bc4d0c_33 : Rule := ⟨.direct, "食品小摊贩", "", "在设区的市、县（市）城区的幼儿园、中小学校门外道路两侧一百米范围内经营"⟩
theorem rule_b335a1bc4d0c_33 (e : Evidence) :
    review check_b335a1bc4d0c_33 e = .conflict ↔ conflictFacts check_b335a1bc4d0c_33 e :=
  conflict_iff check_b335a1bc4d0c_33 e
example : tests check_b335a1bc4d0c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第九条（节选）　加工碘盐用的碘剂不得转售或者挪作他用。
直接禁止行为
-/
def check_b01f28c022a5_9 : Rule := ⟨.direct, "加工碘盐用的碘剂", "", "转售或者挪作他用"⟩
theorem rule_b01f28c022a5_9 (e : Evidence) :
    review check_b01f28c022a5_9 e = .conflict ↔ conflictFacts check_b01f28c022a5_9 e :=
  conflict_iff check_b01f28c022a5_9 e
example : tests check_b01f28c022a5_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十七条（节选）　禁止非碘盐和不合格碘盐进入缺碘地区食用盐市场。
直接禁止行为
-/
def check_b01f28c022a5_17 : Rule := ⟨.direct, "", "", "非碘盐和不合格碘盐进入缺碘地区食用盐市场"⟩
theorem rule_b01f28c022a5_17 (e : Evidence) :
    review check_b01f28c022a5_17 e = .conflict ↔ conflictFacts check_b01f28c022a5_17 e :=
  conflict_iff check_b01f28c022a5_17 e
example : tests check_b01f28c022a5_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十七条（节选）　对当事人的同一个违法行为，不得给予两次以上罚款的行政处罚。
直接禁止行为
-/
def check_b01f28c022a5_27 : Rule := ⟨.direct, "对当事人的同一个违法行为，", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_b01f28c022a5_27 (e : Evidence) :
    review check_b01f28c022a5_27 e = .conflict ↔ conflictFacts check_b01f28c022a5_27 e :=
  conflict_iff check_b01f28c022a5_27 e
example : tests check_b01f28c022a5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十三条（节选）　对泸溪河水域生态环境有严重影响的建设项目，县级以上人民政府生态环境、水行政主管部门不得为建设单位办理有关审批手续。
直接禁止行为
-/
def check_f49e4e0b1b01_23 : Rule := ⟨.direct, "对泸溪河水域生态环境有严重影响的建设项目，县级以上人民政府生态环境、水行政主管部门", "", "为建设单位办理有关审批手续"⟩
theorem rule_f49e4e0b1b01_23 (e : Evidence) :
    review check_f49e4e0b1b01_23 e = .conflict ↔ conflictFacts check_f49e4e0b1b01_23 e :=
  conflict_iff check_f49e4e0b1b01_23 e
example : tests check_f49e4e0b1b01_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十九条（节选）　禁止新建、改建、扩建化学制浆造纸、印染、制革、电镀等排放含磷、氮、重金属等污染物的企业和项目。
直接禁止行为
-/
def check_ec50cc93b5b7_29 : Rule := ⟨.direct, "", "", "新建、改建、扩建化学制浆造纸、印染、制革、电镀等排放含磷、氮、重金属等污染物的企业和项目"⟩
theorem rule_ec50cc93b5b7_29 (e : Evidence) :
    review check_ec50cc93b5b7_29 e = .conflict ↔ conflictFacts check_ec50cc93b5b7_29 e :=
  conflict_iff check_ec50cc93b5b7_29 e
example : tests check_ec50cc93b5b7_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十一条（节选）　在高效集约发展区内进行开发建设活动，不得影响自然保护区、自然和文化遗产、风景名胜区、森林公园、湿地公园、地质公园以及饮用水源地、水源涵养区的生态环境和安全。
直接禁止行为
-/
def check_ec50cc93b5b7_31 : Rule := ⟨.direct, "在高效集约发展区内进行开发建设活动，", "", "影响自然保护区、自然和文化遗产、风景名胜区、森林公园、湿地公园、地质公园以及饮用水源地、水源涵养区的生态环境和安全"⟩
theorem rule_ec50cc93b5b7_31 (e : Evidence) :
    review check_ec50cc93b5b7_31 e = .conflict ↔ conflictFacts check_ec50cc93b5b7_31 e :=
  conflict_iff check_ec50cc93b5b7_31 e
example : tests check_ec50cc93b5b7_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十七条（节选）　禁止向水体或者其他环境直接排放畜禽粪便、沼液、沼渣等废弃物。
直接禁止行为
-/
def check_ec50cc93b5b7_47 : Rule := ⟨.direct, "", "", "向水体或者其他环境直接排放畜禽粪便、沼液、沼渣等废弃物"⟩
theorem rule_ec50cc93b5b7_47 (e : Evidence) :
    review check_ec50cc93b5b7_47 e = .conflict ↔ conflictFacts check_ec50cc93b5b7_47 e :=
  conflict_iff check_ec50cc93b5b7_47 e
example : tests check_ec50cc93b5b7_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
