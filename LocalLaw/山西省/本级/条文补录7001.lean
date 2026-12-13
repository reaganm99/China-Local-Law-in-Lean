import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十三条（节选）　新的一届常务委员会依法选举产生后，应当由主任会议在两个月内提请常务委员会任命副秘书长，工作机构主任、副主任，办事机构主任、副主任和局长、副局长。
事项发生阶段核对
-/
def check_8e9e37f1adf5_23 : Rule :=
  ⟨"新的一届常务委员会依法选举产生", .after, "", .duty, "由主任会议在两个月内提请常务委员会任命副秘书长，工作机构主任、副主任，办事机构主任、副主任和局长、副局长"⟩
theorem rule_8e9e37f1adf5_23 (e : Evidence) :
    (review check_8e9e37f1adf5_23 e = .missing ∨ review check_8e9e37f1adf5_23 e = .prohibited) ↔
    conflict check_8e9e37f1adf5_23 e := conflict_iff check_8e9e37f1adf5_23 e
example : tests check_8e9e37f1adf5_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第二十四条（节选）　在设区的市人民政府公布的采暖供热期内，正常天气条件下、建筑符合居住建筑节能设计标准的规定和室内供暖系统正常运行的，供热单位应当保证住宅热用户室内温度不低于国家现行住宅项目规范的要求。
条件与规范方向核对
-/
def check_e238e6cd1021_24 : Rule :=
  ⟨"在设区的市人民政府公布的采暖供热期内，正常天气条件下、建筑符合居住建筑节能设计标准的规定和室内供暖系统正常运行", .condition, "供热单位", .duty, "保证住宅热用户室内温度不低于国家现行住宅项目规范的要求"⟩
theorem rule_e238e6cd1021_24 (e : Evidence) :
    (review check_e238e6cd1021_24 e = .missing ∨ review check_e238e6cd1021_24 e = .prohibited) ↔
    conflict check_e238e6cd1021_24 e := conflict_iff check_e238e6cd1021_24 e
example : tests check_e238e6cd1021_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第三十七条（节选）　公路管理机构做出超限运输许可决定，需要进行勘测、方案论证的，应当将所需时间书面告知申请人，所需时间不计算在做出许可决定的时限内。
条件与规范方向核对
-/
def check_42190a381f1e_37 : Rule :=
  ⟨"公路管理机构做出超限运输许可决定，需要进行勘测、方案论证", .condition, "", .duty, "将所需时间书面告知申请人，所需时间不计算在做出许可决定的时限内"⟩
theorem rule_42190a381f1e_37 (e : Evidence) :
    (review check_42190a381f1e_37 e = .missing ∨ review check_42190a381f1e_37 e = .prohibited) ↔
    conflict check_42190a381f1e_37 e := conflict_iff check_42190a381f1e_37 e
example : tests check_42190a381f1e_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第四十一条（节选）　超限车辆未经许可擅自在公路上行驶的，公路管理机构应当收取公路损害赔偿费，具体收取办法和标准由省人民政府交通运输主管部门提出意见，报物价、财政部门核定。
条件与规范方向核对
-/
def check_42190a381f1e_41 : Rule :=
  ⟨"超限车辆未经许可擅自在公路上行驶", .condition, "公路管理机构", .duty, "收取公路损害赔偿费，具体收取办法和标准由省人民政府交通运输主管部门提出意见，报物价、财政部门核定"⟩
theorem rule_42190a381f1e_41 (e : Evidence) :
    (review check_42190a381f1e_41 e = .missing ∨ review check_42190a381f1e_41 e = .prohibited) ↔
    conflict check_42190a381f1e_41 e := conflict_iff check_42190a381f1e_41 e
example : tests check_42190a381f1e_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十四条（节选）　处分抵押房地产所得价款不足以支付债务、违约金、赔偿金时，抵押权人有权向债务人追索不足部分。
事项发生阶段核对
-/
def check_f9c337ff9d6b_34 : Rule :=
  ⟨"处分抵押房地产所得价款不足以支付债务、违约金、赔偿金", .during, "抵押权人", .right, "向债务人追索不足部分"⟩
theorem rule_f9c337ff9d6b_34 (e : Evidence) :
    (review check_f9c337ff9d6b_34 e = .missing ∨ review check_f9c337ff9d6b_34 e = .prohibited) ↔
    conflict check_f9c337ff9d6b_34 e := conflict_iff check_f9c337ff9d6b_34 e
example : tests check_f9c337ff9d6b_34 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .exercised, .wrongPhase] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十六条（节选）　对违反劳动法律、法规，侵犯职工合法权益的，工会有权要求有关部门依法查处。
条件与规范方向核对
-/
def check_0fb94d727ff2_16 : Rule :=
  ⟨"对违反劳动法律、法规，侵犯职工合法权益", .condition, "工会", .right, "要求有关部门依法查处"⟩
theorem rule_0fb94d727ff2_16 (e : Evidence) :
    (review check_0fb94d727ff2_16 e = .missing ∨ review check_0fb94d727ff2_16 e = .prohibited) ↔
    conflict check_0fb94d727ff2_16 e := conflict_iff check_0fb94d727ff2_16 e
example : tests check_0fb94d727ff2_16 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十条（节选）　外商投资企业发生伤亡事故时，工会有权参加调查并提出处理建议。
事项发生阶段核对
-/
def check_0fb94d727ff2_20 : Rule :=
  ⟨"外商投资企业发生伤亡事故", .during, "工会", .right, "参加调查并提出处理建议"⟩
theorem rule_0fb94d727ff2_20 (e : Evidence) :
    (review check_0fb94d727ff2_20 e = .missing ∨ review check_0fb94d727ff2_20 e = .prohibited) ↔
    conflict check_0fb94d727ff2_20 e := conflict_iff check_0fb94d727ff2_20 e
example : tests check_0fb94d727ff2_20 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .exercised, .wrongPhase] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第十三条（节选）　承包期内，农村承包经营户分立、合并的，应当在同一集体经济组织内进行，且经具有土地承包经营权的全部家庭成员协商一致，并签订书面协议。
条件与规范方向核对
-/
def check_75338733373c_13 : Rule :=
  ⟨"承包期内，农村承包经营户分立、合并", .condition, "", .duty, "在同一集体经济组织内进行，且经具有土地承包经营权的全部家庭成员协商一致，并签订书面协议"⟩
theorem rule_75338733373c_13 (e : Evidence) :
    (review check_75338733373c_13 e = .missing ∨ review check_75338733373c_13 e = .prohibited) ↔
    conflict check_75338733373c_13 e := conflict_iff check_75338733373c_13 e
example : tests check_75338733373c_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第六条（节选）　常务委员会审议专项工作报告，审查决算草案，审议国民经济和社会发展计划、预算的执行情况报告，审议审计工作报告或者执法检查报告时，人民政府及其有关部门、人民法院或者人民检察院的相关负责人应当到会，听取意见，回答询问。
事项发生阶段核对
-/
def check_3b4db355cb08_6 : Rule :=
  ⟨"常务委员会审议专项工作报告，审查决算草案，审议国民经济和社会发展计划、预算的执行情况报告，审议审计工作报告或者执法检查报告", .during, "人民政府及其有关部门、人民法院或者人民检察院的相关负责人", .duty, "到会，听取意见，回答询问"⟩
theorem rule_3b4db355cb08_6 (e : Evidence) :
    (review check_3b4db355cb08_6 e = .missing ∨ review check_3b4db355cb08_6 e = .prohibited) ↔
    conflict check_3b4db355cb08_6 e := conflict_iff check_3b4db355cb08_6 e
example : tests check_3b4db355cb08_6 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十九条（节选）　中小学教师在山区学校任教，累计教龄男满三十年，女满二十五年，按国家规定退休后，可以回到本省行政区域内的原籍或者其配偶所在地落户。
事项发生阶段核对
-/
def check_5f6d882f3b18_19 : Rule :=
  ⟨"中小学教师在山区学校任教，累计教龄男满三十年，女满二十五年，按国家规定退休", .after, "", .option, "回到本省行政区域内的原籍或者其配偶所在地落户"⟩
theorem rule_5f6d882f3b18_19 (e : Evidence) :
    (review check_5f6d882f3b18_19 e = .missing ∨ review check_5f6d882f3b18_19 e = .prohibited) ↔
    conflict check_5f6d882f3b18_19 e := conflict_iff check_5f6d882f3b18_19 e
example : tests check_5f6d882f3b18_19 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十三条（节选）　集体财务往来较多的，财务收支情况应当每月公布一次；
条件与规范方向核对
-/
def check_496b186005d9_23 : Rule :=
  ⟨"集体财务往来较多", .condition, "财务收支情况", .duty, "每月公布一次"⟩
theorem rule_496b186005d9_23 (e : Evidence) :
    (review check_496b186005d9_23 e = .missing ∨ review check_496b186005d9_23 e = .prohibited) ↔
    conflict check_496b186005d9_23 e := conflict_iff check_496b186005d9_23 e
example : tests check_496b186005d9_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第十三条（节选）　老年人依法立遗嘱处分个人财产或者签订遗赠扶养协议的，赡养人以及其他家庭成员不得干涉。
条件与规范方向核对
-/
def check_d192356ce639_13 : Rule :=
  ⟨"老年人依法立遗嘱处分个人财产或者签订遗赠扶养协议", .condition, "赡养人以及其他家庭成员", .ban, "干涉"⟩
theorem rule_d192356ce639_13 (e : Evidence) :
    (review check_d192356ce639_13 e = .missing ∨ review check_d192356ce639_13 e = .prohibited) ↔
    conflict check_d192356ce639_13 e := conflict_iff check_d192356ce639_13 e
example : tests check_d192356ce639_13 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二十三条（节选）　凡因自卫而击伤、击毙重点保护野生动物的，应当报当地野生动物保护主管部门调查处理，所获野生动物一律上缴。
条件与规范方向核对
-/
def check_d9f667b498b0_23 : Rule :=
  ⟨"凡因自卫而击伤、击毙重点保护野生动物", .condition, "", .duty, "报当地野生动物保护主管部门调查处理，所获野生动物一律上缴"⟩
theorem rule_d9f667b498b0_23 (e : Evidence) :
    (review check_d9f667b498b0_23 e = .missing ∨ review check_d9f667b498b0_23 e = .prohibited) ↔
    conflict check_d9f667b498b0_23 e := conflict_iff check_d9f667b498b0_23 e
example : tests check_d9f667b498b0_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第五条（节选）　工程建设招标项目的审批、核准、备案，招标方案的核准，招标代理机构资质的认定，按照国家有关规定需要履行有关手续的，应当先履行手续，取得批准。
条件与规范方向核对
-/
def check_18b91f7b3923_5 : Rule :=
  ⟨"工程建设招标项目的审批、核准、备案，招标方案的核准，招标代理机构资质的认定，按照国家有关规定需要履行有关手续", .condition, "", .duty, "先履行手续，取得批准"⟩
theorem rule_18b91f7b3923_5 (e : Evidence) :
    (review check_18b91f7b3923_5 e = .missing ∨ review check_18b91f7b3923_5 e = .prohibited) ↔
    conflict check_18b91f7b3923_5 e := conflict_iff check_18b91f7b3923_5 e
example : tests check_18b91f7b3923_5 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十九条（节选）　律师担任诉讼代理人或者辩护人的，其辩论、辩护的权利应当依法保障。
条件与规范方向核对
-/
def check_772230c88c82_19 : Rule :=
  ⟨"律师担任诉讼代理人或者辩护人", .condition, "其辩论、辩护的权利", .duty, "依法保障"⟩
theorem rule_772230c88c82_19 (e : Evidence) :
    (review check_772230c88c82_19 e = .missing ∨ review check_772230c88c82_19 e = .prohibited) ↔
    conflict check_772230c88c82_19 e := conflict_iff check_772230c88c82_19 e
example : tests check_772230c88c82_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十九条（节选）　如遇票数相等，不能确定当选人时，应当在当日或者次日组织再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_f0dd1ae32a6b_29 : Rule :=
  ⟨"如遇票数相等，不能确定当选人", .during, "", .duty, "在当日或者次日组织再次投票，以得票多的当选"⟩
theorem rule_f0dd1ae32a6b_29 (e : Evidence) :
    (review check_f0dd1ae32a6b_29 e = .missing ∨ review check_f0dd1ae32a6b_29 e = .prohibited) ↔
    conflict check_f0dd1ae32a6b_29 e := conflict_iff check_f0dd1ae32a6b_29 e
example : tests check_f0dd1ae32a6b_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十八条（节选）　如遇票数相等，不能确定当选人时，应当在当日或者次日就得票数相等的人组织再次投票，以得票多的当选。
事项发生阶段核对
-/
def check_f0dd1ae32a6b_38 : Rule :=
  ⟨"如遇票数相等，不能确定当选人", .during, "", .duty, "在当日或者次日就得票数相等的人组织再次投票，以得票多的当选"⟩
theorem rule_f0dd1ae32a6b_38 (e : Evidence) :
    (review check_f0dd1ae32a6b_38 e = .missing ∨ review check_f0dd1ae32a6b_38 e = .prohibited) ↔
    conflict check_f0dd1ae32a6b_38 e := conflict_iff check_f0dd1ae32a6b_38 e
example : tests check_f0dd1ae32a6b_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四十八条（节选）　罢免要求未能通过的，六个月内不得以同一事实和理由再次提出罢免要求。
条件与规范方向核对
-/
def check_f0dd1ae32a6b_48 : Rule :=
  ⟨"罢免要求未能通过", .condition, "六个月内", .ban, "以同一事实和理由再次提出罢免要求"⟩
theorem rule_f0dd1ae32a6b_48 (e : Evidence) :
    (review check_f0dd1ae32a6b_48 e = .missing ∨ review check_f0dd1ae32a6b_48 e = .prohibited) ↔
    conflict check_f0dd1ae32a6b_48 e := conflict_iff check_f0dd1ae32a6b_48 e
example : tests check_f0dd1ae32a6b_48 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《山西省永久性生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
原文节选
第三十一条（节选）　因自然或者人为因素，致使永久性生态公益林受到毁坏的，县级人民政府林业主管部门和国有林经营管理单位应当尽快采取补救措施，恢复森林植被。
条件与规范方向核对
-/
def check_52ff6c746df4_31 : Rule :=
  ⟨"因自然或者人为因素，致使永久性生态公益林受到毁坏", .condition, "县级人民政府林业主管部门和国有林经营管理单位", .duty, "尽快采取补救措施，恢复森林植被"⟩
theorem rule_52ff6c746df4_31 (e : Evidence) :
    (review check_52ff6c746df4_31 e = .missing ∨ review check_52ff6c746df4_31 e = .prohibited) ↔
    conflict check_52ff6c746df4_31 e := conflict_iff check_52ff6c746df4_31 e
example : tests check_52ff6c746df4_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第三十条（节选）　国家机关、国有公司、企业、事业单位、人民团体发生重大职务犯罪案件的，当年不得被评为文明和谐单位。
条件与规范方向核对
-/
def check_cbf45a24c78a_30 : Rule :=
  ⟨"国家机关、国有公司、企业、事业单位、人民团体发生重大职务犯罪案件", .condition, "当年", .ban, "被评为文明和谐单位"⟩
theorem rule_cbf45a24c78a_30 (e : Evidence) :
    (review check_cbf45a24c78a_30 e = .missing ∨ review check_cbf45a24c78a_30 e = .prohibited) ↔
    conflict check_cbf45a24c78a_30 e := conflict_iff check_cbf45a24c78a_30 e
example : tests check_cbf45a24c78a_30 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十条（节选）　在风景名胜区内进行工程建设，需要申请使用土地的，建设单位或者个人应当持有关批准文件，向建设（规划）行政主管部门委托的风景名胜区管理机构申请领取风景名胜区建设用地规划许可证。
条件与规范方向核对
-/
def check_3b799e172a21_30 : Rule :=
  ⟨"在风景名胜区内进行工程建设，需要申请使用土地", .condition, "建设单位或者个人", .duty, "持有关批准文件，向建设（规划）行政主管部门委托的风景名胜区管理机构申请领取风景名胜区建设用地规划许可证"⟩
theorem rule_3b799e172a21_30 (e : Evidence) :
    (review check_3b799e172a21_30 e = .missing ∨ review check_3b799e172a21_30 e = .prohibited) ↔
    conflict check_3b799e172a21_30 e := conflict_iff check_3b799e172a21_30 e
example : tests check_3b799e172a21_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
