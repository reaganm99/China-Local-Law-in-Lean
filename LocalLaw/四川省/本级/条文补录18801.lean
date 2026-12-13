import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三条（节选）　省人民代表大会的代表，由设区的市、自治州的人民代表大会和驻川部队选举产生。
事项与原文指定办理方
-/
def check_9dd5f7b353fc_3 : Rule :=
  ⟨"省人民代表大会的代表，", "由设区的市、自治州的人民代表大会和驻川部队选举产生", .assignment⟩
theorem rule_9dd5f7b353fc_3 (e : Evidence) :
    applyRule check_9dd5f7b353fc_3 e = result check_9dd5f7b353fc_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd5f7b353fc_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd5f7b353fc_3.response = .yes :=
  triggered_iff check_9dd5f7b353fc_3 e
example : tests check_9dd5f7b353fc_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十一条（节选）　高速公路清障施救服务由高速公路经营者组织实施。
事项与原文指定办理方
-/
def check_2767d51d3de0_31 : Rule :=
  ⟨"高速公路清障施救服务", "由高速公路经营者组织实施", .assignment⟩
theorem rule_2767d51d3de0_31 (e : Evidence) :
    applyRule check_2767d51d3de0_31 e = result check_2767d51d3de0_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2767d51d3de0_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2767d51d3de0_31.response = .yes :=
  triggered_iff check_2767d51d3de0_31 e
example : tests check_2767d51d3de0_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十九条（节选）　未按照本实施办法规定公布、调整区片综合地价，不依法实施土地征收，或者严重侵害被征地农民利益的，暂停受理该地区新增建设用地申请，由上级人民政府及其自然资源主管部门对该地区人民政府及其有关部门主要负责人进行约谈，并予以通报。
事项与原文指定办理方
-/
def check_151546df6503_69 : Rule :=
  ⟨"未按照本实施办法规定公布、调整区片综合地价，不依法实施土地征收，或者严重侵害被征地农民利益的，暂停受理该地区新增建设用地申请，", "由上级人民政府及其自然资源主管部门对该地区人民政府及其有关部门主要负责人进行约谈，并予以通报", .assignment⟩
theorem rule_151546df6503_69 (e : Evidence) :
    applyRule check_151546df6503_69 e = result check_151546df6503_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_151546df6503_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_151546df6503_69.response = .yes :=
  triggered_iff check_151546df6503_69 e
example : tests check_151546df6503_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十三条（节选）　对有重大贡献的教师，由县以上地方人民政府给予一次性重奖；
事项与原文指定办理方
-/
def check_76e25cb8a3bc_33 : Rule :=
  ⟨"对有重大贡献的教师，", "由县以上地方人民政府给予一次性重奖", .assignment⟩
theorem rule_76e25cb8a3bc_33 (e : Evidence) :
    applyRule check_76e25cb8a3bc_33 e = result check_76e25cb8a3bc_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76e25cb8a3bc_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76e25cb8a3bc_33.response = .yes :=
  triggered_iff check_76e25cb8a3bc_33 e
example : tests check_76e25cb8a3bc_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十三条（节选）　婚前医学检查的具体办法，由省人民政府按国家有关规定制定并组织实施。
事项与原文指定办理方
-/
def check_9d360930a176_13 : Rule :=
  ⟨"婚前医学检查的具体办法，", "由省人民政府按国家有关规定制定并组织实施", .assignment⟩
theorem rule_9d360930a176_13 (e : Evidence) :
    applyRule check_9d360930a176_13 e = result check_9d360930a176_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d360930a176_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d360930a176_13.response = .yes :=
  triggered_iff check_9d360930a176_13 e
example : tests check_9d360930a176_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十五条（节选）　赔偿金由交通事故发生地道路交通事故社会救助基金管理机构提出并提存保管。
事项与原文指定办理方
-/
def check_89eb25c392be_55 : Rule :=
  ⟨"赔偿金", "由交通事故发生地道路交通事故社会救助基金管理机构提出并提存保管", .assignment⟩
theorem rule_89eb25c392be_55 (e : Evidence) :
    applyRule check_89eb25c392be_55 e = result check_89eb25c392be_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89eb25c392be_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89eb25c392be_55.response = .yes :=
  triggered_iff check_89eb25c392be_55 e
example : tests check_89eb25c392be_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第十一条（节选）　以师承方式学习中医或者经多年实践、医术确有专长的人员，医师资格考核注册管理按照国家有关规定执行，具体实施细则由省人民政府中医药主管部门制定。
事项与原文指定办理方
-/
def check_269e820c5cf3_11 : Rule :=
  ⟨"以师承方式学习中医或者经多年实践、医术确有专长的人员，医师资格考核注册管理按照国家有关规定执行，具体实施细则", "由省人民政府中医药主管部门制定", .assignment⟩
theorem rule_269e820c5cf3_11 (e : Evidence) :
    applyRule check_269e820c5cf3_11 e = result check_269e820c5cf3_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_269e820c5cf3_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_269e820c5cf3_11.response = .yes :=
  triggered_iff check_269e820c5cf3_11 e
example : tests check_269e820c5cf3_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十六条（节选）　对违反本条例规定，增加企业负担的行为，由查处机关责令停止、限期将企业所承担的财物支出退还企业，并给予通报批评；
事项与原文指定办理方
-/
def check_7cfa0f38d60f_16 : Rule :=
  ⟨"对违反本条例规定，增加企业负担的行为，", "由查处机关责令停止、限期将企业所承担的财物支出退还企业，并给予通报批评", .assignment⟩
theorem rule_7cfa0f38d60f_16 (e : Evidence) :
    applyRule check_7cfa0f38d60f_16 e = result check_7cfa0f38d60f_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cfa0f38d60f_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cfa0f38d60f_16.response = .yes :=
  triggered_iff check_7cfa0f38d60f_16 e
example : tests check_7cfa0f38d60f_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十六条（节选）　见义勇为保护奖励基金的筹集与使用、管理办法，由省负责社会治安综合治理工作的职能部门会同省财政部门制定。
事项与原文指定办理方
-/
def check_4596a561c399_26 : Rule :=
  ⟨"见义勇为保护奖励基金的筹集与使用、管理办法，", "由省负责社会治安综合治理工作的职能部门会同省财政部门制定", .assignment⟩
theorem rule_4596a561c399_26 (e : Evidence) :
    applyRule check_4596a561c399_26 e = result check_4596a561c399_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4596a561c399_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4596a561c399_26.response = .yes :=
  triggered_iff check_4596a561c399_26 e
example : tests check_4596a561c399_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十八条（节选）　无故不履行城市植树或其他绿化义务，经批评教育不改正的由城市园林绿化行政主管部门或其授权单位责令限期加倍补栽；
事项与原文指定办理方
-/
def check_69c6da57150c_38 : Rule :=
  ⟨"无故不履行城市植树或其他绿化义务，经批评教育不改正的", "由城市园林绿化行政主管部门或其授权单位责令限期加倍补栽", .assignment⟩
theorem rule_69c6da57150c_38 (e : Evidence) :
    applyRule check_69c6da57150c_38 e = result check_69c6da57150c_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69c6da57150c_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69c6da57150c_38.response = .yes :=
  triggered_iff check_69c6da57150c_38 e
example : tests check_69c6da57150c_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第八条（节选）　开展城市管理相对集中行政处罚权工作，由本级人民政府按照有关规定提出申请，逐级上报省人民政府决定。
事项与原文指定办理方
-/
def check_4e3d0b87b23a_8 : Rule :=
  ⟨"开展城市管理相对集中行政处罚权工作，", "由本级人民政府按照有关规定提出申请，逐级上报省人民政府决定", .assignment⟩
theorem rule_4e3d0b87b23a_8 (e : Evidence) :
    applyRule check_4e3d0b87b23a_8 e = result check_4e3d0b87b23a_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e3d0b87b23a_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e3d0b87b23a_8.response = .yes :=
  triggered_iff check_4e3d0b87b23a_8 e
example : tests check_4e3d0b87b23a_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十六条（节选）　具体管理办法由省安全生产监督管理部门会同省财政、税务等部门制定。
事项与原文指定办理方
-/
def check_57de30009e03_16 : Rule :=
  ⟨"具体管理办法", "由省安全生产监督管理部门会同省财政、税务等部门制定", .assignment⟩
theorem rule_57de30009e03_16 (e : Evidence) :
    applyRule check_57de30009e03_16 e = result check_57de30009e03_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57de30009e03_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57de30009e03_16.response = .yes :=
  triggered_iff check_57de30009e03_16 e
example : tests check_57de30009e03_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十五条（节选）　危险作业目录由省安全生产监督管理部门确定并发布。
事项与原文指定办理方
-/
def check_57de30009e03_35 : Rule :=
  ⟨"危险作业目录", "由省安全生产监督管理部门确定并发布", .assignment⟩
theorem rule_57de30009e03_35 (e : Evidence) :
    applyRule check_57de30009e03_35 e = result check_57de30009e03_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57de30009e03_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57de30009e03_35.response = .yes :=
  triggered_iff check_57de30009e03_35 e
example : tests check_57de30009e03_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十四条（节选）　志愿者在志愿服务活动中遭受人身伤害或者死亡的，其医疗费、丧葬费等费用由志愿服务活动的组织者、接受志愿服务的地区、单位负责处理。
事项与原文指定办理方
-/
def check_1daca8618902_34 : Rule :=
  ⟨"志愿者在志愿服务活动中遭受人身伤害或者死亡的，其医疗费、丧葬费等费用", "由志愿服务活动的组织者、接受志愿服务的地区、单位负责处理", .assignment⟩
theorem rule_1daca8618902_34 (e : Evidence) :
    applyRule check_1daca8618902_34 e = result check_1daca8618902_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1daca8618902_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1daca8618902_34.response = .yes :=
  triggered_iff check_1daca8618902_34 e
example : tests check_1daca8618902_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十条（节选）　四川省的地方标准由省标准化行政主管部门按照统一计划、统一审批、统一编号、统一发布的原则进行管理并按规定报国务院标准化行政主管部门备案。
事项与原文指定办理方
-/
def check_69bcf05b0150_10 : Rule :=
  ⟨"四川省的地方标准", "由省标准化行政主管部门按照统一计划、统一审批、统一编号、统一发布的原则进行管理并按规定报国务院标准化行政主管部门备案", .assignment⟩
theorem rule_69bcf05b0150_10 (e : Evidence) :
    applyRule check_69bcf05b0150_10 e = result check_69bcf05b0150_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69bcf05b0150_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69bcf05b0150_10.response = .yes :=
  triggered_iff check_69bcf05b0150_10 e
example : tests check_69bcf05b0150_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十四条（节选）　对在生产、销售和服务活动中违反《中华人民共和国标准化法》、《中华人民共和国标准化法实施条例》和本条例的单位和个人，由县级以上标准化行政主管部门或者有关行政主管部门在各自职责范围内依法处理。
事项与原文指定办理方
-/
def check_69bcf05b0150_24 : Rule :=
  ⟨"对在生产、销售和服务活动中违反《中华人民共和国标准化法》、《中华人民共和国标准化法实施条例》和本条例的单位和个人，", "由县级以上标准化行政主管部门或者有关行政主管部门在各自职责范围内依法处理", .assignment⟩
theorem rule_69bcf05b0150_24 (e : Evidence) :
    applyRule check_69bcf05b0150_24 e = result check_69bcf05b0150_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69bcf05b0150_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69bcf05b0150_24.response = .yes :=
  triggered_iff check_69bcf05b0150_24 e
example : tests check_69bcf05b0150_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第三十六条（节选）　社区戒毒、社区康复人员在社区戒毒、社区康复期间，逃避或者拒绝接受检测三次以上，擅自离开社区戒毒、社区康复执行地所在县（市、区）三次以上或者累计超过三十日的，属于严重违反社区戒毒、社区康复协议，由县级以上公安机关作出强制隔离戒毒决定。
事项与原文指定办理方
-/
def check_7458e3c7f8a3_36 : Rule :=
  ⟨"社区戒毒、社区康复人员在社区戒毒、社区康复期间，逃避或者拒绝接受检测三次以上，擅自离开社区戒毒、社区康复执行地所在县（市、区）三次以上或者累计超过三十日的，属于严重违反社区戒毒、社区康复协议，", "由县级以上公安机关作出强制隔离戒毒决定", .assignment⟩
theorem rule_7458e3c7f8a3_36 (e : Evidence) :
    applyRule check_7458e3c7f8a3_36 e = result check_7458e3c7f8a3_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7458e3c7f8a3_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7458e3c7f8a3_36.response = .yes :=
  triggered_iff check_7458e3c7f8a3_36 e
example : tests check_7458e3c7f8a3_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第三条（节选）　本条例由各级公安机关实施监督。
事项与原文指定办理方
-/
def check_98b3c83a6de2_3 : Rule :=
  ⟨"本条例", "由各级公安机关实施监督", .assignment⟩
theorem rule_98b3c83a6de2_3 (e : Evidence) :
    applyRule check_98b3c83a6de2_3 e = result check_98b3c83a6de2_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98b3c83a6de2_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98b3c83a6de2_3.response = .yes :=
  triggered_iff check_98b3c83a6de2_3 e
example : tests check_98b3c83a6de2_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第五条（节选）　职工代表由职工民主选举产生，实行常任制，可连选连任，任期与职工代表大会届期一致。
事项与原文指定办理方
-/
def check_74559b725473_5 : Rule :=
  ⟨"职工代表", "由职工民主选举产生，实行常任制，可连选连任，任期与职工代表大会届期一致", .assignment⟩
theorem rule_74559b725473_5 (e : Evidence) :
    applyRule check_74559b725473_5 e = result check_74559b725473_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74559b725473_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74559b725473_5.response = .yes :=
  triggered_iff check_74559b725473_5 e
example : tests check_74559b725473_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第三十条（节选）　本条例规定的赔偿、没收、罚款，由县级以上人民政府有关部门按照职责分工依法决定。
事项与原文指定办理方
-/
def check_7a3dcbde77b3_30 : Rule :=
  ⟨"本条例规定的赔偿、没收、罚款，", "由县级以上人民政府有关部门按照职责分工依法决定", .assignment⟩
theorem rule_7a3dcbde77b3_30 (e : Evidence) :
    applyRule check_7a3dcbde77b3_30 e = result check_7a3dcbde77b3_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a3dcbde77b3_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a3dcbde77b3_30.response = .yes :=
  triggered_iff check_7a3dcbde77b3_30 e
example : tests check_7a3dcbde77b3_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
