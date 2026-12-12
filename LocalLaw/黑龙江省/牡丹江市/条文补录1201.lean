import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第四十七条（节选）　地方性法规公布后，地方性法规文本以及地方性法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和中国人大网、牡丹江人大网以及《牡丹江日报》上刊载。
及时办理
-/
def check_6a4070e826e5_47 : Rule := ⟨.time, "地方性法规公布后，地方性法规文本以及地方性法规草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报和中国人大网、牡丹江人大网以及《牡丹江日报》上刊载"⟩
theorem rule_6a4070e826e5_47 (e : Evidence) :
    review check_6a4070e826e5_47 e = .complete ↔ fulfilled check_6a4070e826e5_47 e :=
  complete_iff check_6a4070e826e5_47 e
example : tests check_6a4070e826e5_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十八条（节选）　市人民政府法制机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_6a4070e826e5_58 : Rule := ⟨.time, "市人民政府法制机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_6a4070e826e5_58 (e : Evidence) :
    review check_6a4070e826e5_58 e = .complete ↔ fulfilled check_6a4070e826e5_58 e :=
  complete_iff check_6a4070e826e5_58 e
example : tests check_6a4070e826e5_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_10f051256158_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_10f051256158_13 (e : Evidence) :
    review check_10f051256158_13 e = .complete ↔ fulfilled check_10f051256158_13 e :=
  complete_iff check_10f051256158_13 e
example : tests check_10f051256158_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十二条（节选）　有关机关应当及时将研究处理情况向常务委员会提出书面报告。
及时办理
-/
def check_10f051256158_32 : Rule := ⟨.time, "有关机关", "及时", "将研究处理情况向常务委员会提出书面报告"⟩
theorem rule_10f051256158_32 (e : Evidence) :
    review check_10f051256158_32 e = .complete ↔ fulfilled check_10f051256158_32 e :=
  complete_iff check_10f051256158_32 e
example : tests check_10f051256158_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第三十四条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_10f051256158_34 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_10f051256158_34 (e : Evidence) :
    review check_10f051256158_34 e = .complete ↔ fulfilled check_10f051256158_34 e :=
  complete_iff check_10f051256158_34 e
example : tests check_10f051256158_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第三十条（节选）　有关的专门委员会的审议意见应当及时印发会议。
及时办理
-/
def check_4644d65bf309_30 : Rule := ⟨.time, "有关的专门委员会的审议意见", "及时", "印发会议"⟩
theorem rule_4644d65bf309_30 (e : Evidence) :
    review check_4644d65bf309_30 e = .complete ↔ fulfilled check_4644d65bf309_30 e :=
  complete_iff check_4644d65bf309_30 e
example : tests check_4644d65bf309_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第三十九条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_4644d65bf309_39 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_4644d65bf309_39 (e : Evidence) :
    review check_4644d65bf309_39 e = .complete ↔ fulfilled check_4644d65bf309_39 e :=
  complete_iff check_4644d65bf309_39 e
example : tests check_4644d65bf309_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第十四条（节选）　业主委员会任期届满前九十日，应当书面告知物业所在地街道办事处、乡镇人民政府。
书面方式
-/
def check_e0f78c6b535f_14 : Rule := ⟨.written, "业主委员会任期届满前九十日，", "书面", "告知物业所在地街道办事处、乡镇人民政府"⟩
theorem rule_e0f78c6b535f_14 (e : Evidence) :
    review check_e0f78c6b535f_14 e = .complete ↔ fulfilled check_e0f78c6b535f_14 e :=
  complete_iff check_e0f78c6b535f_14 e
example : tests check_e0f78c6b535f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十四条（节选）　物业共用部位、共用设施设备保修期满后的维修和更新、改造，应当按照有关规定申请使用住宅专项维修资金。
依指定依据办理
-/
def check_e0f78c6b535f_24 : Rule := ⟨.basis, "物业共用部位、共用设施设备保修期满后的维修和更新、改造，", "按照有关规定", "申请使用住宅专项维修资金"⟩
theorem rule_e0f78c6b535f_24 (e : Evidence) :
    review check_e0f78c6b535f_24 e = .complete ↔ fulfilled check_e0f78c6b535f_24 e :=
  complete_iff check_e0f78c6b535f_24 e
example : tests check_e0f78c6b535f_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十六条（节选）　对物业服务区域内违反有关物业使用和装饰装修、治安、环保、消防等法律法规的行为，物业服务人应当及时采取合理措施制止，
及时办理
-/
def check_e0f78c6b535f_26 : Rule := ⟨.time, "对物业服务区域内违反有关物业使用和装饰装修、治安、环保、消防等法律法规的行为，物业服务人", "及时", "采取合理措施制止"⟩
theorem rule_e0f78c6b535f_26 (e : Evidence) :
    review check_e0f78c6b535f_26 e = .complete ↔ fulfilled check_e0f78c6b535f_26 e :=
  complete_iff check_e0f78c6b535f_26 e
example : tests check_e0f78c6b535f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第八条（节选）　城市绿化行政主管部门应当向社会公布投诉举报方式，
社会公开
-/
def check_cbc12a4c2d66_8 : Rule := ⟨.publicNotice, "城市绿化行政主管部门", "向社会", "公布投诉举报方式"⟩
theorem rule_cbc12a4c2d66_8 (e : Evidence) :
    review check_cbc12a4c2d66_8 e = .complete ↔ fulfilled check_cbc12a4c2d66_8 e :=
  complete_iff check_cbc12a4c2d66_8 e
example : tests check_cbc12a4c2d66_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十条（节选）　城市绿地系统规划经依法批准后，应当及时向社会公布，
及时办理
-/
def check_cbc12a4c2d66_10 : Rule := ⟨.time, "城市绿地系统规划经依法批准后，", "及时", "向社会公布"⟩
theorem rule_cbc12a4c2d66_10 (e : Evidence) :
    review check_cbc12a4c2d66_10 e = .complete ↔ fulfilled check_cbc12a4c2d66_10 e :=
  complete_iff check_cbc12a4c2d66_10 e
example : tests check_cbc12a4c2d66_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第二十五条（节选）　城市建设中同一个工程项目需要移植、砍伐五十株以上的树木，或者五株以上胸径超过十五厘米的树木，市自然资源主管部门应当会同市城市绿化行政主管部门组织论证并征求公众意见，
会同办理
-/
def check_cbc12a4c2d66_25 : Rule := ⟨.joint, "城市建设中同一个工程项目需要移植、砍伐五十株以上的树木，或者五株以上胸径超过十五厘米的树木，市自然资源主管部门", "会同市城市绿化行政主管部门", "组织论证并征求公众意见"⟩
theorem rule_cbc12a4c2d66_25 (e : Evidence) :
    review check_cbc12a4c2d66_25 e = .complete ↔ fulfilled check_cbc12a4c2d66_25 e :=
  complete_iff check_cbc12a4c2d66_25 e
example : tests check_cbc12a4c2d66_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第二十一条（节选）　对不听劝阻或者制止无效的违法不文明行为，服务企业、经营管理单位应当及时报告有关部门并协助取证。
及时办理
-/
def check_dddb7f1c173c_21 : Rule := ⟨.time, "对不听劝阻或者制止无效的违法不文明行为，服务企业、经营管理单位", "及时", "报告有关部门并协助取证"⟩
theorem rule_dddb7f1c173c_21 (e : Evidence) :
    review check_dddb7f1c173c_21 e = .complete ↔ fulfilled check_dddb7f1c173c_21 e :=
  complete_iff check_dddb7f1c173c_21 e
example : tests check_dddb7f1c173c_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第二十二条（节选）　接到投诉、举报的部门应当及时依法处理。
及时办理
-/
def check_dddb7f1c173c_22 : Rule := ⟨.time, "接到投诉、举报的部门", "及时", "依法处理"⟩
theorem rule_dddb7f1c173c_22 (e : Evidence) :
    review check_dddb7f1c173c_22 e = .complete ↔ fulfilled check_dddb7f1c173c_22 e :=
  complete_iff check_dddb7f1c173c_22 e
example : tests check_dddb7f1c173c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十三条（节选）　市、县级人民政府文化行政主管部门应当会同有关部门对红色文化遗存保护状况进行定期检查，
会同办理
-/
def check_a2f0d393d55a_23 : Rule := ⟨.joint, "市、县级人民政府文化行政主管部门", "会同有关部门", "对红色文化遗存保护状况进行定期检查"⟩
theorem rule_a2f0d393d55a_23 (e : Evidence) :
    review check_a2f0d393d55a_23 e = .complete ↔ fulfilled check_a2f0d393d55a_23 e :=
  complete_iff check_a2f0d393d55a_23 e
example : tests check_a2f0d393d55a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第十五条（节选）　餐厨废弃物收运、处置企业应当按照国家有关规定制定突发环境事件应急预案，
依指定依据办理
-/
def check_124fd57301a6_15 : Rule := ⟨.basis, "餐厨废弃物收运、处置企业", "按照国家有关规定", "制定突发环境事件应急预案"⟩
theorem rule_124fd57301a6_15 (e : Evidence) :
    review check_124fd57301a6_15 e = .complete ↔ fulfilled check_124fd57301a6_15 e :=
  complete_iff check_124fd57301a6_15 e
example : tests check_124fd57301a6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十一条（节选）　镜泊湖水域的船舶应当按照国家规定配备相应的防污设备和器材，
依指定依据办理
-/
def check_e1e2cd7aaa95_11 : Rule := ⟨.basis, "镜泊湖水域的船舶", "按照国家规定", "配备相应的防污设备和器材"⟩
theorem rule_e1e2cd7aaa95_11 (e : Evidence) :
    review check_e1e2cd7aaa95_11 e = .complete ↔ fulfilled check_e1e2cd7aaa95_11 e :=
  complete_iff check_e1e2cd7aaa95_11 e
example : tests check_e1e2cd7aaa95_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第十五条（节选）　牡丹江市、宁安市人民政府应当按照有关规定组织生态环境、水行政、农业农村、住房城乡建设等主管部门和镜泊湖风景名胜区管理机构，
依指定依据办理
-/
def check_7621443fc67e_15 : Rule := ⟨.basis, "牡丹江市、宁安市人民政府", "按照有关规定", "组织生态环境、水行政、农业农村、住房城乡建设等主管部门和镜泊湖风景名胜区管理机构"⟩
theorem rule_7621443fc67e_15 (e : Evidence) :
    review check_7621443fc67e_15 e = .complete ↔ fulfilled check_7621443fc67e_15 e :=
  complete_iff check_7621443fc67e_15 e
example : tests check_7621443fc67e_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
