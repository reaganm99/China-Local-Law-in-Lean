import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三条（节选）　振兴中国北方瓷都，应当遵循市场主导、政府引导、创新引领、开放带动、统筹推进、区域协同的原则，
并列原则核对
-/
def check_138f7bc1137a_3 : Rule := ⟨.principles, "振兴中国北方瓷都，", "遵循", "市场主导", ["政府引导", "创新引领", "开放带动", "统筹推进", "区域协同"]⟩
theorem rule_138f7bc1137a_3 (e : Evidence) :
    review check_138f7bc1137a_3 e = .unmet ↔ gap check_138f7bc1137a_3 e :=
  gap_iff check_138f7bc1137a_3 e
example : tests check_138f7bc1137a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十一条（节选）　建设旅游项目，应当符合全域旅游发展规划和环境保护、自然资源保护、文化遗产保护、文物保护等法律、法规规定，
规定要求核对
-/
def check_7d91180beef9_11 : Rule := ⟨.provisions, "建设旅游项目，", "符合", "全域旅游发展规划和环境保护、自然资源保护、文化遗产保护、文物保护等法律、法规规定", []⟩
theorem rule_7d91180beef9_11 (e : Evidence) :
    review check_7d91180beef9_11 e = .unmet ↔ gap check_7d91180beef9_11 e :=
  gap_iff check_7d91180beef9_11 e
example : tests check_7d91180beef9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十六条（节选）　公民进行健身活动，应当遵守公共秩序和健身活动场所的管理制度，
规定要求核对
-/
def check_3a09da08384f_16 : Rule := ⟨.provisions, "公民进行健身活动，", "遵守", "公共秩序和健身活动场所的管理制度", []⟩
theorem rule_3a09da08384f_16 (e : Evidence) :
    review check_3a09da08384f_16 e = .unmet ↔ gap check_3a09da08384f_16 e :=
  gap_iff check_3a09da08384f_16 e
example : tests check_3a09da08384f_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十三条（节选）　公共健身设施的质量应当符合国家标准，
标准规范核对
-/
def check_3a09da08384f_23 : Rule := ⟨.technical, "公共健身设施的质量", "符合", "国家标准", []⟩
theorem rule_3a09da08384f_23 (e : Evidence) :
    review check_3a09da08384f_23 e = .unmet ↔ gap check_3a09da08384f_23 e :=
  gap_iff check_3a09da08384f_23 e
example : tests check_3a09da08384f_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第四条（节选）　农村公路发展应当遵循统筹规划、因地制宜、安全适用、生态环保的原则，
并列原则核对
-/
def check_ac3e881e7463_4 : Rule := ⟨.principles, "农村公路发展", "遵循", "统筹规划", ["因地制宜", "安全适用", "生态环保"]⟩
theorem rule_ac3e881e7463_4 (e : Evidence) :
    review check_ac3e881e7463_4 e = .unmet ↔ gap check_ac3e881e7463_4 e :=
  gap_iff check_ac3e881e7463_4 e
example : tests check_ac3e881e7463_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第三条（节选）　出租汽车管理应当遵循乘客为本、统筹兼顾、安全规范、公平有序的原则。
并列原则核对
-/
def check_339beb2e424b_3 : Rule := ⟨.principles, "出租汽车管理", "遵循", "乘客为本", ["统筹兼顾", "安全规范", "公平有序"]⟩
theorem rule_339beb2e424b_3 (e : Evidence) :
    review check_339beb2e424b_3 e = .unmet ↔ gap check_339beb2e424b_3 e :=
  gap_iff check_339beb2e424b_3 e
example : tests check_339beb2e424b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第十六条（节选）　地名标志的制作应当符合国家标准和有关规定。
规定要求核对
-/
def check_314aa3062457_16 : Rule := ⟨.provisions, "地名标志的制作", "符合", "国家标准和有关规定", []⟩
theorem rule_314aa3062457_16 (e : Evidence) :
    review check_314aa3062457_16 e = .unmet ↔ gap check_314aa3062457_16 e :=
  gap_iff check_314aa3062457_16 e
example : tests check_314aa3062457_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第五条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_67ab0d795a1d_5 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_67ab0d795a1d_5 (e : Evidence) :
    review check_67ab0d795a1d_5 e = .unmet ↔ gap check_67ab0d795a1d_5 e :=
  gap_iff check_67ab0d795a1d_5 e
example : tests check_67ab0d795a1d_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二十一条（节选）　城市地下空间的开发利用，应当符合城市规划。
规划方案核对
-/
def check_67ab0d795a1d_21 : Rule := ⟨.planning, "城市地下空间的开发利用，", "符合", "城市规划", []⟩
theorem rule_67ab0d795a1d_21 (e : Evidence) :
    review check_67ab0d795a1d_21 e = .unmet ↔ gap check_67ab0d795a1d_21 e :=
  gap_iff check_67ab0d795a1d_21 e
example : tests check_67ab0d795a1d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第三十二条（节选）　自然保护区、城市水源地、风景名胜区等区域的规划、建设，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_67ab0d795a1d_32 : Rule := ⟨.provisions, "自然保护区、城市水源地、风景名胜区等区域的规划、建设，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_67ab0d795a1d_32 (e : Evidence) :
    review check_67ab0d795a1d_32 e = .unmet ↔ gap check_67ab0d795a1d_32 e :=
  gap_iff check_67ab0d795a1d_32 e
example : tests check_67ab0d795a1d_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第九条（节选）　出厂水、管网水、自建设施供水、二次供水的水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_8f7c494d0a49_9 : Rule := ⟨.technical, "出厂水、管网水、自建设施供水、二次供水的水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_8f7c494d0a49_9 (e : Evidence) :
    review check_8f7c494d0a49_9 e = .unmet ↔ gap check_8f7c494d0a49_9 e :=
  gap_iff check_8f7c494d0a49_9 e
example : tests check_8f7c494d0a49_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十一条（节选）　二次供水管理应当遵循统一规划设计、统一建设标准、统一管理维护的原则。
并列原则核对
-/
def check_8f7c494d0a49_41 : Rule := ⟨.principles, "二次供水管理", "遵循", "统一规划设计", ["统一建设标准", "统一管理维护"]⟩
theorem rule_8f7c494d0a49_41 (e : Evidence) :
    review check_8f7c494d0a49_41 e = .unmet ↔ gap check_8f7c494d0a49_41 e :=
  gap_iff check_8f7c494d0a49_41 e
example : tests check_8f7c494d0a49_41 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十五条（节选）　建设项目绿化工程应当符合城市绿地系统规划，
规划方案核对
-/
def check_5a6112abb562_15 : Rule := ⟨.planning, "建设项目绿化工程", "符合", "城市绿地系统规划", []⟩
theorem rule_5a6112abb562_15 (e : Evidence) :
    review check_5a6112abb562_15 e = .unmet ↔ gap check_5a6112abb562_15 e :=
  gap_iff check_5a6112abb562_15 e
example : tests check_5a6112abb562_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第三条（节选）　截瘫疗养院的保护利用应当坚持保护优先、科学规划、合理利用、严格监管的原则，
并列原则核对
-/
def check_b49eaeb42fd1_3 : Rule := ⟨.principles, "截瘫疗养院的保护利用", "坚持", "保护优先", ["科学规划", "合理利用", "严格监管"]⟩
theorem rule_b49eaeb42fd1_3 (e : Evidence) :
    review check_b49eaeb42fd1_3 e = .unmet ↔ gap check_b49eaeb42fd1_3 e :=
  gap_iff check_b49eaeb42fd1_3 e
example : tests check_b49eaeb42fd1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四条（节选）　房地产交易应当遵循合法、自愿、公平和诚实信用的原则。
并列原则核对
-/
def check_988c0010ec3c_4 : Rule := ⟨.principles, "房地产交易", "遵循", "合法", ["自愿", "公平和诚实信用"]⟩
theorem rule_988c0010ec3c_4 (e : Evidence) :
    review check_988c0010ec3c_4 e = .unmet ↔ gap check_988c0010ec3c_4 e :=
  gap_iff check_988c0010ec3c_4 e
example : tests check_988c0010ec3c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三条（节选）　文明行为促进工作应当坚持系统推进、社会共治、个人自律、奖惩结合的原则，
并列原则核对
-/
def check_0630051f09c8_3 : Rule := ⟨.principles, "文明行为促进工作", "坚持", "系统推进", ["社会共治", "个人自律", "奖惩结合"]⟩
theorem rule_0630051f09c8_3 (e : Evidence) :
    review check_0630051f09c8_3 e = .unmet ↔ gap check_0630051f09c8_3 e :=
  gap_iff check_0630051f09c8_3 e
example : tests check_0630051f09c8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第七条（节选）　水利工程建设应当遵循全面规划、统筹兼顾、确保质量、综合利用、讲求效益的原则。
并列原则核对
-/
def check_1e9999bb8be1_7 : Rule := ⟨.principles, "水利工程建设", "遵循", "全面规划", ["统筹兼顾", "确保质量", "综合利用", "讲求效益"]⟩
theorem rule_1e9999bb8be1_7 (e : Evidence) :
    review check_1e9999bb8be1_7 e = .unmet ↔ gap check_1e9999bb8be1_7 e :=
  gap_iff check_1e9999bb8be1_7 e
example : tests check_1e9999bb8be1_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第九条（节选）　港口建设应当符合港口总体规划。
规划方案核对
-/
def check_931d96bd138a_9 : Rule := ⟨.planning, "港口建设", "符合", "港口总体规划", []⟩
theorem rule_931d96bd138a_9 (e : Evidence) :
    review check_931d96bd138a_9 e = .unmet ↔ gap check_931d96bd138a_9 e :=
  gap_iff check_931d96bd138a_9 e
example : tests check_931d96bd138a_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第二十五条（节选）　食品的包装材料、餐具、饮具和容器应当符合食品安全国家标准。
标准规范核对
-/
def check_7a147b275d23_25 : Rule := ⟨.technical, "食品的包装材料、餐具、饮具和容器", "符合", "食品安全国家标准", []⟩
theorem rule_7a147b275d23_25 (e : Evidence) :
    review check_7a147b275d23_25 e = .unmet ↔ gap check_7a147b275d23_25 e :=
  gap_iff check_7a147b275d23_25 e
example : tests check_7a147b275d23_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第三条（节选）　物业管理应当坚持党建引领、业主自治、社区协调、政府监管、部门协同、行业自律、专业服务、权责一致、公开透明的原则，
并列原则核对
-/
def check_25c00395baee_3 : Rule := ⟨.principles, "物业管理", "坚持", "党建引领", ["业主自治", "社区协调", "政府监管", "部门协同", "行业自律", "专业服务", "权责一致", "公开透明"]⟩
theorem rule_25c00395baee_3 (e : Evidence) :
    review check_25c00395baee_3 e = .unmet ↔ gap check_25c00395baee_3 e :=
  gap_iff check_25c00395baee_3 e
example : tests check_25c00395baee_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十三条（节选）　业主因特殊情况需要将住宅改变为经营性用房的，应当遵守法律、法规以及管理规约的规定，
规定要求核对
-/
def check_25c00395baee_63 : Rule := ⟨.provisions, "业主因特殊情况需要将住宅改变为经营性用房的，", "遵守", "法律、法规以及管理规约的规定", []⟩
theorem rule_25c00395baee_63 (e : Evidence) :
    review check_25c00395baee_63 e = .unmet ↔ gap check_25c00395baee_63 e :=
  gap_iff check_25c00395baee_63 e
example : tests check_25c00395baee_63 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三十九条（节选）　受委托的第三方机构应当遵守环境保护法律、法规和相关技术规范的规定，
规定要求核对
-/
def check_f9474c35c808_39 : Rule := ⟨.provisions, "受委托的第三方机构", "遵守", "环境保护法律、法规和相关技术规范的规定", []⟩
theorem rule_f9474c35c808_39 (e : Evidence) :
    review check_f9474c35c808_39 e = .unmet ↔ gap check_f9474c35c808_39 e :=
  gap_iff check_f9474c35c808_39 e
example : tests check_f9474c35c808_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三条（节选）　社会信用建设应当遵循党的领导、政府推动、共建共享、依法依规、权益保障的原则。
并列原则核对
-/
def check_a34b40b41280_3 : Rule := ⟨.principles, "社会信用建设", "遵循", "党的领导", ["政府推动", "共建共享", "依法依规", "权益保障"]⟩
theorem rule_a34b40b41280_3 (e : Evidence) :
    review check_a34b40b41280_3 e = .unmet ↔ gap check_a34b40b41280_3 e :=
  gap_iff check_a34b40b41280_3 e
example : tests check_a34b40b41280_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十二条（节选）　社会信用信息系统应当符合国家计算机信息系统安全等级保护要求，
规定要求核对
-/
def check_a34b40b41280_42 : Rule := ⟨.provisions, "社会信用信息系统", "符合", "国家计算机信息系统安全等级保护要求", []⟩
theorem rule_a34b40b41280_42 (e : Evidence) :
    review check_a34b40b41280_42 e = .unmet ↔ gap check_a34b40b41280_42 e :=
  gap_iff check_a34b40b41280_42 e
example : tests check_a34b40b41280_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第六条（节选）　邮政企业提供邮政普遍服务，应当符合邮政普遍服务标准。
标准规范核对
-/
def check_6489091798a8_6 : Rule := ⟨.technical, "邮政企业提供邮政普遍服务，", "符合", "邮政普遍服务标准", []⟩
theorem rule_6489091798a8_6 (e : Evidence) :
    review check_6489091798a8_6 e = .unmet ↔ gap check_6489091798a8_6 e :=
  gap_iff check_6489091798a8_6 e
example : tests check_6489091798a8_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第十一条（节选）　收寄药品应当符合邮政管理部门和市场监督管理部门的有关规定。
规定要求核对
-/
def check_6489091798a8_11 : Rule := ⟨.provisions, "收寄药品", "符合", "邮政管理部门和市场监督管理部门的有关规定", []⟩
theorem rule_6489091798a8_11 (e : Evidence) :
    review check_6489091798a8_11 e = .unmet ↔ gap check_6489091798a8_11 e :=
  gap_iff check_6489091798a8_11 e
example : tests check_6489091798a8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十六条（节选）　新建、改建、扩建建设工程应当符合有关法律法规对抗震设防的规定，
规定要求核对
-/
def check_bd806be771ec_16 : Rule := ⟨.provisions, "新建、改建、扩建建设工程", "符合", "有关法律法规对抗震设防的规定", []⟩
theorem rule_bd806be771ec_16 (e : Evidence) :
    review check_bd806be771ec_16 e = .unmet ↔ gap check_bd806be771ec_16 e :=
  gap_iff check_bd806be771ec_16 e
example : tests check_bd806be771ec_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十一条（节选）　城市建设应当符合防震减灾规划的要求。
规划方案核对
-/
def check_514c960d3cd1_21 : Rule := ⟨.planning, "城市建设", "符合", "防震减灾规划的要求", []⟩
theorem rule_514c960d3cd1_21 (e : Evidence) :
    review check_514c960d3cd1_21 e = .unmet ↔ gap check_514c960d3cd1_21 e :=
  gap_iff check_514c960d3cd1_21 e
example : tests check_514c960d3cd1_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第三条（节选）　集中式饮用水水源地保护管理应当坚持科学规划、保护优先、防治结合、安全第一、综合治理的原则。
并列原则核对
-/
def check_481b91635ff2_3 : Rule := ⟨.principles, "集中式饮用水水源地保护管理", "坚持", "科学规划", ["保护优先", "防治结合", "安全第一", "综合治理"]⟩
theorem rule_481b91635ff2_3 (e : Evidence) :
    review check_481b91635ff2_3 e = .unmet ↔ gap check_481b91635ff2_3 e :=
  gap_iff check_481b91635ff2_3 e
example : tests check_481b91635ff2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
