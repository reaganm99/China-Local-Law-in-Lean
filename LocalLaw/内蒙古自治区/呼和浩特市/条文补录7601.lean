import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十一条（节选）　在环城水带保护范围内进行绿化或者种植的，不得影响河势稳定、防洪安全，
禁止行为与对象同案核对
-/
def check_40258fe1ead0_11 : Rule :=
  ⟨"在环城水带保护范围内进行绿化或者种植的，", .ban, none, "影响", "河势稳定、防洪安全"⟩
theorem rule_40258fe1ead0_11 (e : Evidence) :
    review check_40258fe1ead0_11 e = .fulfilled ∨ review check_40258fe1ead0_11 e = .exercised ∨
      review check_40258fe1ead0_11 e = .prohibited ↔ occurred check_40258fe1ead0_11 e :=
  event_iff check_40258fe1ead0_11 e
example : tests check_40258fe1ead0_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十七条（节选）　听取意见可以采取召开座谈、论证、听证和书面征询等形式。
可选行为及其限定核对
-/
def check_6d9f1df4566d_17 : Rule :=
  ⟨"听取意见", .option, none, "采取", "召开座谈、论证、听证和书面征询等形式"⟩
theorem rule_6d9f1df4566d_17 (e : Evidence) :
    review check_6d9f1df4566d_17 e = .fulfilled ∨ review check_6d9f1df4566d_17 e = .exercised ∨
      review check_6d9f1df4566d_17 e = .prohibited ↔ occurred check_6d9f1df4566d_17 e :=
  event_iff check_6d9f1df4566d_17 e
example : tests check_6d9f1df4566d_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第二十一条（节选）　业主大会会议可以采用集体讨论、书面征求意见或者通过互联网等形式召开，
可选行为及其限定核对
-/
def check_09efb66b2d87_21 : Rule :=
  ⟨"业主大会会议", .option, none, "采用", "集体讨论、书面征求意见或者通过互联网等形式召开"⟩
theorem rule_09efb66b2d87_21 (e : Evidence) :
    review check_09efb66b2d87_21 e = .fulfilled ∨ review check_09efb66b2d87_21 e = .exercised ∨
      review check_09efb66b2d87_21 e = .prohibited ↔ occurred check_09efb66b2d87_21 e :=
  event_iff check_09efb66b2d87_21 e
example : tests check_09efb66b2d87_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第八条（节选）　建设集中式再生水利用设施和再生水输配设施，应当做到厂网配套。
正向行为及其限定核对
-/
def check_f939f8f6d0f4_8 : Rule :=
  ⟨"建设集中式再生水利用设施和再生水输配设施，", .duty, none, "做到", "厂网配套"⟩
theorem rule_f939f8f6d0f4_8 (e : Evidence) :
    review check_f939f8f6d0f4_8 e = .fulfilled ∨ review check_f939f8f6d0f4_8 e = .exercised ∨
      review check_f939f8f6d0f4_8 e = .prohibited ↔ occurred check_f939f8f6d0f4_8 e :=
  event_iff check_f939f8f6d0f4_8 e
example : tests check_f939f8f6d0f4_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第二十条（节选）　市和旗县区人民政府地名行政主管部门应当加强标准地名使用管理，
正向行为及其限定核对
-/
def check_9eac690d36ba_20 : Rule :=
  ⟨"市和旗县区人民政府地名行政主管部门", .duty, none, "加强", "标准地名使用管理"⟩
theorem rule_9eac690d36ba_20 (e : Evidence) :
    review check_9eac690d36ba_20 e = .fulfilled ∨ review check_9eac690d36ba_20 e = .exercised ∨
      review check_9eac690d36ba_20 e = .prohibited ↔ occurred check_9eac690d36ba_20 e :=
  event_iff check_9eac690d36ba_20 e
example : tests check_9eac690d36ba_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第五十一条（节选）　二次供水设施工程竣工验收通过后，应当委托具有法定资质的单位进行水质检测，
正向行为及其限定核对
-/
def check_b3d531296679_51 : Rule :=
  ⟨"二次供水设施工程竣工验收通过后，", .duty, none, "委托", "具有法定资质的单位进行水质检测"⟩
theorem rule_b3d531296679_51 (e : Evidence) :
    review check_b3d531296679_51 e = .fulfilled ∨ review check_b3d531296679_51 e = .exercised ∨
      review check_b3d531296679_51 e = .prohibited ↔ occurred check_b3d531296679_51 e :=
  event_iff check_b3d531296679_51 e
example : tests check_b3d531296679_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第二十二条（节选）　供用热合同文本应当使用自治区供热行政主管部门制定、自治区市场监督管理部门监制的标准文本。
正向行为及其限定核对
-/
def check_56ef24c27cfe_22 : Rule :=
  ⟨"供用热合同文本", .duty, none, "使用", "自治区供热行政主管部门制定、自治区市场监督管理部门监制的标准文本"⟩
theorem rule_56ef24c27cfe_22 (e : Evidence) :
    review check_56ef24c27cfe_22 e = .fulfilled ∨ review check_56ef24c27cfe_22 e = .exercised ∨
      review check_56ef24c27cfe_22 e = .prohibited ↔ occurred check_56ef24c27cfe_22 e :=
  event_iff check_56ef24c27cfe_22 e
example : tests check_56ef24c27cfe_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十七条（节选）　市人民政府绿化行政主管部门对报审的各类绿化工程设计方案，应当审查绿地面积是否符合规定标准、绿化设计是否符合国家有关园林设计规范。
正向行为及其限定核对
-/
def check_e4c762e9c138_17 : Rule :=
  ⟨"市人民政府绿化行政主管部门对报审的各类绿化工程设计方案，", .duty, none, "审查", "绿地面积是否符合规定标准、绿化设计是否符合国家有关园林设计规范"⟩
theorem rule_e4c762e9c138_17 (e : Evidence) :
    review check_e4c762e9c138_17 e = .fulfilled ∨ review check_e4c762e9c138_17 e = .exercised ∨
      review check_e4c762e9c138_17 e = .prohibited ↔ occurred check_e4c762e9c138_17 e :=
  event_iff check_e4c762e9c138_17 e
example : tests check_e4c762e9c138_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十七条（节选）　城市规划道路用地未经法定程序不得改变使用性质。
禁止行为与对象同案核对
-/
def check_096d2dc21377_17 : Rule :=
  ⟨"城市规划道路用地未经法定程序", .ban, none, "改变", "使用性质"⟩
theorem rule_096d2dc21377_17 (e : Evidence) :
    review check_096d2dc21377_17 e = .fulfilled ∨ review check_096d2dc21377_17 e = .exercised ∨
      review check_096d2dc21377_17 e = .prohibited ↔ occurred check_096d2dc21377_17 e :=
  event_iff check_096d2dc21377_17 e
example : tests check_096d2dc21377_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十四条（节选）　经批准在大青山前坡生态保护区域内建设市政设施、停车场等公益性工程项目的建设单位以及施工单位，应当依法办理环境影响评价、污染防治和水土保持方案、林地以及草原使用、树木砍伐等行政审批手续。
正向行为及其限定核对
-/
def check_ccca55c5d98f_14 : Rule :=
  ⟨"经批准在大青山前坡生态保护区域内建设市政设施、停车场等公益性工程项目的建设单位以及施工单位，", .duty, (some "依法"), "办理", "环境影响评价、污染防治和水土保持方案、林地以及草原使用、树木砍伐等行政审批手续"⟩
theorem rule_ccca55c5d98f_14 (e : Evidence) :
    review check_ccca55c5d98f_14 e = .fulfilled ∨ review check_ccca55c5d98f_14 e = .exercised ∨
      review check_ccca55c5d98f_14 e = .prohibited ↔ occurred check_ccca55c5d98f_14 e :=
  event_iff check_ccca55c5d98f_14 e
example : tests check_ccca55c5d98f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十五条（节选）　在大青山前坡生态保护区域内实施绿地、水体、景观等生态建设的，配套服务设施的建设形态应当符合小体量、园林式的要求，
正向行为及其限定核对
-/
def check_ccca55c5d98f_15 : Rule :=
  ⟨"在大青山前坡生态保护区域内实施绿地、水体、景观等生态建设的，配套服务设施的建设形态", .duty, none, "符合", "小体量、园林式的要求"⟩
theorem rule_ccca55c5d98f_15 (e : Evidence) :
    review check_ccca55c5d98f_15 e = .fulfilled ∨ review check_ccca55c5d98f_15 e = .exercised ∨
      review check_ccca55c5d98f_15 e = .prohibited ↔ occurred check_ccca55c5d98f_15 e :=
  event_iff check_ccca55c5d98f_15 e
example : tests check_ccca55c5d98f_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第二十二条（节选）　大青山前坡生态保护区域内的村镇居民生活优先选择使用清洁能源，旅游景区、农家乐经营集中区及其他单位应当使用清洁能源。
正向行为及其限定核对
-/
def check_ccca55c5d98f_22 : Rule :=
  ⟨"大青山前坡生态保护区域内的村镇居民生活优先选择使用清洁能源，旅游景区、农家乐经营集中区及其他单位", .duty, none, "使用", "清洁能源"⟩
theorem rule_ccca55c5d98f_22 (e : Evidence) :
    review check_ccca55c5d98f_22 e = .fulfilled ∨ review check_ccca55c5d98f_22 e = .exercised ∨
      review check_ccca55c5d98f_22 e = .prohibited ↔ occurred check_ccca55c5d98f_22 e :=
  event_iff check_ccca55c5d98f_22 e
example : tests check_ccca55c5d98f_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十四条（节选）　房屋安全鉴定机构应当具有独立法人资格、专业技术人员、检测仪器设备、办公场地和注册资金，
正向行为及其限定核对
-/
def check_c6254c05db57_14 : Rule :=
  ⟨"房屋安全鉴定机构", .duty, none, "具有", "独立法人资格、专业技术人员、检测仪器设备、办公场地和注册资金"⟩
theorem rule_c6254c05db57_14 (e : Evidence) :
    review check_c6254c05db57_14 e = .fulfilled ∨ review check_c6254c05db57_14 e = .exercised ∨
      review check_c6254c05db57_14 e = .prohibited ↔ occurred check_c6254c05db57_14 e :=
  event_iff check_c6254c05db57_14 e
example : tests check_c6254c05db57_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十条（节选）　旅游经营者，应当依法取得经营资格。
正向行为及其限定核对
-/
def check_664afed4335e_10 : Rule :=
  ⟨"旅游经营者，", .duty, (some "依法"), "取得", "经营资格"⟩
theorem rule_664afed4335e_10 (e : Evidence) :
    review check_664afed4335e_10 e = .fulfilled ∨ review check_664afed4335e_10 e = .exercised ∨
      review check_664afed4335e_10 e = .prohibited ↔ occurred check_664afed4335e_10 e :=
  event_iff check_664afed4335e_10 e
example : tests check_664afed4335e_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十五条（节选）　尚未纳入市、旗县区旅游发展规划，本条例颁布实施之前己经接待旅游者的旅游区(点)，应当接受旅游行政主管部门审查，
正向行为及其限定核对
-/
def check_664afed4335e_15 : Rule :=
  ⟨"尚未纳入市、旗县区旅游发展规划，本条例颁布实施之前己经接待旅游者的旅游区(点)，", .duty, none, "接受", "旅游行政主管部门审查"⟩
theorem rule_664afed4335e_15 (e : Evidence) :
    review check_664afed4335e_15 e = .fulfilled ∨ review check_664afed4335e_15 e = .exercised ∨
      review check_664afed4335e_15 e = .prohibited ↔ occurred check_664afed4335e_15 e :=
  event_iff check_664afed4335e_15 e
example : tests check_664afed4335e_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第十五条（节选）　市和旗县区残疾人联合会应当做好贫困残疾（家庭）大中专及高中生在校就读的专项资助。
正向行为及其限定核对
-/
def check_b0f34160bb11_15 : Rule :=
  ⟨"市和旗县区残疾人联合会", .duty, none, "做好", "贫困残疾（家庭）大中专及高中生在校就读的专项资助"⟩
theorem rule_b0f34160bb11_15 (e : Evidence) :
    review check_b0f34160bb11_15 e = .fulfilled ∨ review check_b0f34160bb11_15 e = .exercised ∨
      review check_b0f34160bb11_15 e = .prohibited ↔ occurred check_b0f34160bb11_15 e :=
  event_iff check_b0f34160bb11_15 e
example : tests check_b0f34160bb11_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十一条（节选）　在公共供水管网覆盖范围内，单位或者个人不得新建自备井。
禁止行为与对象同案核对
-/
def check_254c8a2a0995_21 : Rule :=
  ⟨"在公共供水管网覆盖范围内，单位或者个人", .ban, none, "新建", "自备井"⟩
theorem rule_254c8a2a0995_21 (e : Evidence) :
    review check_254c8a2a0995_21 e = .fulfilled ∨ review check_254c8a2a0995_21 e = .exercised ∨
      review check_254c8a2a0995_21 e = .prohibited ↔ occurred check_254c8a2a0995_21 e :=
  event_iff check_254c8a2a0995_21 e
example : tests check_254c8a2a0995_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第三十四条（节选）　燃气用户应当使用合格的燃气燃烧器具，
正向行为及其限定核对
-/
def check_88d370355f8e_34 : Rule :=
  ⟨"燃气用户", .duty, none, "使用", "合格的燃气燃烧器具"⟩
theorem rule_88d370355f8e_34 (e : Evidence) :
    review check_88d370355f8e_34 e = .fulfilled ∨ review check_88d370355f8e_34 e = .exercised ∨
      review check_88d370355f8e_34 e = .prohibited ↔ occurred check_88d370355f8e_34 e :=
  event_iff check_88d370355f8e_34 e
example : tests check_88d370355f8e_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十九条（节选）　市和旗县区爱卫会应当加强对爱国卫生工作的考核,考核结果作为干部主管部门综合评价领导班子和有关领导干部的参考依据。
正向行为及其限定核对
-/
def check_0efe65f382f1_39 : Rule :=
  ⟨"市和旗县区爱卫会", .duty, none, "加强", "对爱国卫生工作的考核,考核结果作为干部主管部门综合评价领导班子和有关领导干部的参考依据"⟩
theorem rule_0efe65f382f1_39 (e : Evidence) :
    review check_0efe65f382f1_39 e = .fulfilled ∨ review check_0efe65f382f1_39 e = .exercised ∨
      review check_0efe65f382f1_39 e = .prohibited ↔ occurred check_0efe65f382f1_39 e :=
  event_iff check_0efe65f382f1_39 e
example : tests check_0efe65f382f1_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第二十四条（节选）　市、有关旗县区人民政府及其发展改革等部门应当优化营商环境，
正向行为及其限定核对
-/
def check_e636eba15350_24 : Rule :=
  ⟨"市、有关旗县区人民政府及其发展改革等部门", .duty, none, "优化", "营商环境"⟩
theorem rule_e636eba15350_24 (e : Evidence) :
    review check_e636eba15350_24 e = .fulfilled ∨ review check_e636eba15350_24 e = .exercised ∨
      review check_e636eba15350_24 e = .prohibited ↔ occurred check_e636eba15350_24 e :=
  event_iff check_e636eba15350_24 e
example : tests check_e636eba15350_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十四条（节选）　市、旗县区财政性科学技术资金的投入和落实情况应当纳入市、旗县区人民政府年度考核范围。
正向行为及其限定核对
-/
def check_adc4bb2b4d44_24 : Rule :=
  ⟨"市、旗县区财政性科学技术资金的投入和落实情况", .duty, none, "纳入", "市、旗县区人民政府年度考核范围"⟩
theorem rule_adc4bb2b4d44_24 (e : Evidence) :
    review check_adc4bb2b4d44_24 e = .fulfilled ∨ review check_adc4bb2b4d44_24 e = .exercised ∨
      review check_adc4bb2b4d44_24 e = .prohibited ↔ occurred check_adc4bb2b4d44_24 e :=
  event_iff check_adc4bb2b4d44_24 e
example : tests check_adc4bb2b4d44_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十六条（节选）　新建住宅应当安装分户计量水表，
正向行为及其限定核对
-/
def check_f1a076bad943_16 : Rule :=
  ⟨"新建住宅", .duty, none, "安装", "分户计量水表"⟩
theorem rule_f1a076bad943_16 (e : Evidence) :
    review check_f1a076bad943_16 e = .fulfilled ∨ review check_f1a076bad943_16 e = .exercised ∨
      review check_f1a076bad943_16 e = .prohibited ↔ occurred check_f1a076bad943_16 e :=
  event_iff check_f1a076bad943_16 e
example : tests check_f1a076bad943_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十九条（节选）　街道办事处应当贯彻落实全过程人民民主要求，
正向行为及其限定核对
-/
def check_f0d140b1bfe4_29 : Rule :=
  ⟨"街道办事处", .duty, none, "贯彻", "落实全过程人民民主要求"⟩
theorem rule_f0d140b1bfe4_29 (e : Evidence) :
    review check_f0d140b1bfe4_29 e = .fulfilled ∨ review check_f0d140b1bfe4_29 e = .exercised ∨
      review check_f0d140b1bfe4_29 e = .prohibited ↔ occurred check_f0d140b1bfe4_29 e :=
  event_iff check_f0d140b1bfe4_29 e
example : tests check_f0d140b1bfe4_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十九条（节选）　开发区应当发展科技服务、现代物流、信息服务、商务服务、现代金融等生产性服务业，
正向行为及其限定核对
-/
def check_0cf026b22bab_29 : Rule :=
  ⟨"开发区", .duty, none, "发展", "科技服务、现代物流、信息服务、商务服务、现代金融等生产性服务业"⟩
theorem rule_0cf026b22bab_29 (e : Evidence) :
    review check_0cf026b22bab_29 e = .fulfilled ∨ review check_0cf026b22bab_29 e = .exercised ∨
      review check_0cf026b22bab_29 e = .prohibited ↔ occurred check_0cf026b22bab_29 e :=
  event_iff check_0cf026b22bab_29 e
example : tests check_0cf026b22bab_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十条（节选）　管委会应当优化营商环境，
正向行为及其限定核对
-/
def check_0cf026b22bab_40 : Rule :=
  ⟨"管委会", .duty, none, "优化", "营商环境"⟩
theorem rule_0cf026b22bab_40 (e : Evidence) :
    review check_0cf026b22bab_40 e = .fulfilled ∨ review check_0cf026b22bab_40 e = .exercised ∨
      review check_0cf026b22bab_40 e = .prohibited ↔ occurred check_0cf026b22bab_40 e :=
  event_iff check_0cf026b22bab_40 e
example : tests check_0cf026b22bab_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
