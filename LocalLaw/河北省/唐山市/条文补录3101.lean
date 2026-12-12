import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十条（节选）　企业投资经营高新技术项目的用地可以采取租赁等方式有偿使用国有土地。
可选办理方式
-/
def check_e5b6c16f48c5_20 : Rule := ⟨"企业投资经营高新技术项目的用地", none, none, .method, "采取", "租赁等方式有偿使用国有土地"⟩
theorem rule_e5b6c16f48c5_20 (e : Evidence) (c : Claim) :
    review check_e5b6c16f48c5_20 e c = .supported ↔ supported check_e5b6c16f48c5_20 e c :=
  supported_iff check_e5b6c16f48c5_20 e c
example : tests check_e5b6c16f48c5_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十五条（节选）　企业依法可以组建协会。
可选组织及规划
-/
def check_e5b6c16f48c5_25 : Rule := ⟨"企业依法", none, none, .organization, "组建", "协会"⟩
theorem rule_e5b6c16f48c5_25 (e : Evidence) (c : Claim) :
    review check_e5b6c16f48c5_25 e c = .supported ↔ supported check_e5b6c16f48c5_25 e c :=
  supported_iff check_e5b6c16f48c5_25 e c
example : tests check_e5b6c16f48c5_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十七条（节选）　市、县（市）区人民政府可以设立企业科技进步奖，
可选组织及规划
-/
def check_e5b6c16f48c5_27 : Rule := ⟨"市、县（市）区人民政府", none, none, .organization, "设立", "企业科技进步奖"⟩
theorem rule_e5b6c16f48c5_27 (e : Evidence) (c : Claim) :
    review check_e5b6c16f48c5_27 e c = .supported ↔ supported check_e5b6c16f48c5_27 e c :=
  supported_iff check_e5b6c16f48c5_27 e c
example : tests check_e5b6c16f48c5_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十五条（节选）　企业、事业单位、社会组织或者个人投资兴建公共健身设施的，可以按照国家的有关规定享受税收优惠，
可选办理方式
-/
def check_3a09da08384f_25 : Rule := ⟨"企业、事业单位、社会组织或者个人投资兴建公共健身设施的，", none, some "按照国家的有关规定", .method, "享受", "税收优惠"⟩
theorem rule_3a09da08384f_25 (e : Evidence) (c : Claim) :
    review check_3a09da08384f_25 e c = .supported ↔ supported check_3a09da08384f_25 e c :=
  supported_iff check_3a09da08384f_25 e c
example : tests check_3a09da08384f_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第三十条（节选）　必要时，可以实行政府指导价。
可选办理方式
-/
def check_339beb2e424b_30 : Rule := ⟨"必要时，", some "必要时", none, .method, "实行", "政府指导价"⟩
theorem rule_339beb2e424b_30 (e : Evidence) (c : Claim) :
    review check_339beb2e424b_30 e c = .supported ↔ supported check_339beb2e424b_30 e c :=
  supported_iff check_339beb2e424b_30 e c
example : tests check_339beb2e424b_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十八条（节选）　专业性较强的法规草案，提案人、起草责任单位可以聘请相关领域的专家参与起草工作，
可选委托、授权及邀请
-/
def check_f42f8f9dbd44_18 : Rule := ⟨"专业性较强的法规草案，提案人、起草责任单位", none, none, .entrust, "聘请", "相关领域的专家参与起草工作"⟩
theorem rule_f42f8f9dbd44_18 (e : Evidence) (c : Claim) :
    review check_f42f8f9dbd44_18 e c = .supported ↔ supported check_f42f8f9dbd44_18 e c :=
  supported_iff check_f42f8f9dbd44_18 e c
example : tests check_f42f8f9dbd44_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十六条（节选）　列入市人大会议议程的法规议案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f42f8f9dbd44_26 : Rule := ⟨"列入市人大会议议程的法规议案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f42f8f9dbd44_26 (e : Evidence) (c : Claim) :
    review check_f42f8f9dbd44_26 e c = .supported ↔ supported check_f42f8f9dbd44_26 e c :=
  supported_iff check_f42f8f9dbd44_26 e c
example : tests check_f42f8f9dbd44_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第二十八条（节选）　法规草案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常委会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f42f8f9dbd44_28 : Rule := ⟨"法规草案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常委会根据代表的意见进一步审议"⟩
theorem rule_f42f8f9dbd44_28 (e : Evidence) (c : Claim) :
    review check_f42f8f9dbd44_28 e c = .supported ↔ supported check_f42f8f9dbd44_28 e c :=
  supported_iff check_f42f8f9dbd44_28 e c
example : tests check_f42f8f9dbd44_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四十二条（节选）　列入市人大常委会会议审议的法规议案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧的，主任会议可以决定搁置审议或者暂不付表决。
可选决策程序
-/
def check_f42f8f9dbd44_42 : Rule := ⟨"列入市人大常委会会议审议的法规议案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧的，主任会议", none, none, .decision, "决定", "搁置审议或者暂不付表决"⟩
theorem rule_f42f8f9dbd44_42 (e : Evidence) (c : Claim) :
    review check_f42f8f9dbd44_42 e c = .supported ↔ supported check_f42f8f9dbd44_42 e c :=
  supported_iff check_f42f8f9dbd44_42 e c
example : tests check_f42f8f9dbd44_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四十三条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规草案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f42f8f9dbd44_43 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规草案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f42f8f9dbd44_43 (e : Evidence) (c : Claim) :
    review check_f42f8f9dbd44_43 e c = .supported ↔ supported check_f42f8f9dbd44_43 e c :=
  supported_iff check_f42f8f9dbd44_43 e c
example : tests check_f42f8f9dbd44_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二十五条（节选）　市、县（市）人民政府城乡规划主管部门，可以按照城乡规划组织编制重点地区、重点项目的城市设计，
可选组织及规划
-/
def check_67ab0d795a1d_25 : Rule := ⟨"市、县（市）人民政府城乡规划主管部门，", none, some "按照城乡规划", .organization, "组织编制", "重点地区、重点项目的城市设计"⟩
theorem rule_67ab0d795a1d_25 (e : Evidence) (c : Claim) :
    review check_67ab0d795a1d_25 e c = .supported ↔ supported check_67ab0d795a1d_25 e c :=
  supported_iff check_67ab0d795a1d_25 e c
example : tests check_67ab0d795a1d_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十一条（节选）　市及各县（市）区可以依法成立志愿者协会（含各类专业性志愿者协会）。
可选组织及规划
-/
def check_871dc37d252a_11 : Rule := ⟨"市及各县（市）区", none, some "依法", .organization, "成立", "志愿者协会（含各类专业性志愿者协会）"⟩
theorem rule_871dc37d252a_11 (e : Evidence) (c : Claim) :
    review check_871dc37d252a_11 e c = .supported ↔ supported check_871dc37d252a_11 e c :=
  supported_iff check_871dc37d252a_11 e c
example : tests check_871dc37d252a_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十八条（节选）　市及各县（市）区可以依法申请设立志愿服务基金会，
可选申请及提议
-/
def check_871dc37d252a_28 : Rule := ⟨"市及各县（市）区", none, some "依法", .request, "申请", "设立志愿服务基金会"⟩
theorem rule_871dc37d252a_28 (e : Evidence) (c : Claim) :
    review check_871dc37d252a_28 e c = .supported ↔ supported check_871dc37d252a_28 e c :=
  supported_iff check_871dc37d252a_28 e c
example : tests check_871dc37d252a_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第四十四条（节选）　业主或者业主大会可以委托物业服务人提供物业服务。
可选委托、授权及邀请
-/
def check_25c00395baee_44 : Rule := ⟨"业主或者业主大会", none, none, .entrust, "委托", "物业服务人提供物业服务"⟩
theorem rule_25c00395baee_44 (e : Evidence) (c : Claim) :
    review check_25c00395baee_44 e c = .supported ↔ supported check_25c00395baee_44 e c :=
  supported_iff check_25c00395baee_44 e c
example : tests check_25c00395baee_44 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十七条（节选）　占用业主共有的道路或者其他场地设置的车位，物业服务人可以根据业主大会的决定收取停车费、停车服务费，
可选办理方式
-/
def check_25c00395baee_67 : Rule := ⟨"占用业主共有的道路或者其他场地设置的车位，物业服务人", none, some "根据业主大会的决定", .method, "收取", "停车费、停车服务费"⟩
theorem rule_25c00395baee_67 (e : Evidence) (c : Claim) :
    review check_25c00395baee_67 e c = .supported ↔ supported check_25c00395baee_67 e c :=
  supported_iff check_25c00395baee_67 e c
example : tests check_25c00395baee_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十一条（节选）　可能造成较大影响的自然灾害发生前，自然灾害风险监测预警部门根据掌握的重大自然灾害风险情况，可以提请本级自然灾害专项指挥机构及时开展会商。
可选议事与提交程序
-/
def check_bd806be771ec_31 : Rule := ⟨"可能造成较大影响的自然灾害发生前，自然灾害风险监测预警部门根据掌握的重大自然灾害风险情况，", none, none, .convene, "提请", "本级自然灾害专项指挥机构及时开展会商"⟩
theorem rule_bd806be771ec_31 (e : Evidence) (c : Claim) :
    review check_bd806be771ec_31 e c = .supported ↔ supported check_bd806be771ec_31 e c :=
  supported_iff check_bd806be771ec_31 e c
example : tests check_bd806be771ec_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十二条（节选）　国家机关、人民团体、具有行政管理职能或者从事公益服务的事业单位，可以通过购买服务的方式将预防未成年人犯罪工作中的公共服务委托社会力量承担，
可选办理方式
-/
def check_81ba530044de_12 : Rule := ⟨"国家机关、人民团体、具有行政管理职能或者从事公益服务的事业单位，", none, none, .method, "通过", "购买服务的方式将预防未成年人犯罪工作中的公共服务委托社会力量承担"⟩
theorem rule_81ba530044de_12 (e : Evidence) (c : Claim) :
    review check_81ba530044de_12 e c = .supported ↔ supported check_81ba530044de_12 e c :=
  supported_iff check_81ba530044de_12 e c
example : tests check_81ba530044de_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
