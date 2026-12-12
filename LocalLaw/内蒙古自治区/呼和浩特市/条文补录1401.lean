import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第九条（节选）　城市景观设计的主要内容和管控要求应当符合相关法律、法规的规定。
规定要求核对
-/
def check_40258fe1ead0_9 : Rule := ⟨.provisions, "城市景观设计的主要内容和管控要求", "符合", "相关法律、法规的规定", []⟩
theorem rule_40258fe1ead0_9 (e : Evidence) :
    review check_40258fe1ead0_9 e = .unmet ↔ gap check_40258fe1ead0_9 e :=
  gap_iff check_40258fe1ead0_9 e
example : tests check_40258fe1ead0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十八条（节选）　在环城水带保护范围内设置水上游乐设施、开展水上运动等活动，应当符合河道保护和相关技术要求，
标准规范核对
-/
def check_40258fe1ead0_18 : Rule := ⟨.technical, "在环城水带保护范围内设置水上游乐设施、开展水上运动等活动，", "符合", "河道保护和相关技术要求", []⟩
theorem rule_40258fe1ead0_18 (e : Evidence) :
    review check_40258fe1ead0_18 e = .unmet ↔ gap check_40258fe1ead0_18 e :=
  gap_iff check_40258fe1ead0_18 e
example : tests check_40258fe1ead0_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第二十条（节选）　进入环城水带的游人应当遵守环城水带管理制度，
规定要求核对
-/
def check_40258fe1ead0_20 : Rule := ⟨.provisions, "进入环城水带的游人", "遵守", "环城水带管理制度", []⟩
theorem rule_40258fe1ead0_20 (e : Evidence) :
    review check_40258fe1ead0_20 e = .unmet ↔ gap check_40258fe1ead0_20 e :=
  gap_iff check_40258fe1ead0_20 e
example : tests check_40258fe1ead0_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三条（节选）　物业管理相关活动应当遵循党建引领、政府组织、属地管理、业主自治、专业服务、诚实守信、行业自律的原则，
并列原则核对
-/
def check_09efb66b2d87_3 : Rule := ⟨.principles, "物业管理相关活动", "遵循", "党建引领", ["政府组织", "属地管理", "业主自治", "专业服务", "诚实守信", "行业自律"]⟩
theorem rule_09efb66b2d87_3 (e : Evidence) :
    review check_09efb66b2d87_3 e = .unmet ↔ gap check_09efb66b2d87_3 e :=
  gap_iff check_09efb66b2d87_3 e
example : tests check_09efb66b2d87_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第十八条（节选）　公路交通标志、标线由公安机关交通管理部门会同交通运输主管部门设置，交通标志、标线的设置应当符合道路交通安全、畅通的要求和国家标准。
标准规范核对
-/
def check_36fb88c595ba_18 : Rule := ⟨.technical, "公路交通标志、标线由公安机关交通管理部门会同交通运输主管部门设置，交通标志、标线的设置", "符合", "道路交通安全、畅通的要求和国家标准", []⟩
theorem rule_36fb88c595ba_18 (e : Evidence) :
    review check_36fb88c595ba_18 e = .unmet ↔ gap check_36fb88c595ba_18 e :=
  gap_iff check_36fb88c595ba_18 e
example : tests check_36fb88c595ba_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十一条（节选）　新建、改建、扩建博物馆应当符合博物馆建筑设计规范等国家标准，
标准规范核对
-/
def check_088866b86a31_11 : Rule := ⟨.technical, "新建、改建、扩建博物馆", "符合", "博物馆建筑设计规范等国家标准", []⟩
theorem rule_088866b86a31_11 (e : Evidence) :
    review check_088866b86a31_11 e = .unmet ↔ gap check_088866b86a31_11 e :=
  gap_iff check_088866b86a31_11 e
example : tests check_088866b86a31_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第十七条（节选）　地名书写应当符合国家语言文字管理机构公布的规范，
规定要求核对
-/
def check_9eac690d36ba_17 : Rule := ⟨.provisions, "地名书写", "符合", "国家语言文字管理机构公布的规范", []⟩
theorem rule_9eac690d36ba_17 (e : Evidence) :
    review check_9eac690d36ba_17 e = .unmet ↔ gap check_9eac690d36ba_17 e :=
  gap_iff check_9eac690d36ba_17 e
example : tests check_9eac690d36ba_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第二十三条（节选）　地名标志的设计和制作，应当符合国家规定的标准及其他有关技术规范的要求，
规定要求核对
-/
def check_9eac690d36ba_23 : Rule := ⟨.provisions, "地名标志的设计和制作，", "符合", "国家规定的标准及其他有关技术规范的要求", []⟩
theorem rule_9eac690d36ba_23 (e : Evidence) :
    review check_9eac690d36ba_23 e = .unmet ↔ gap check_9eac690d36ba_23 e :=
  gap_iff check_9eac690d36ba_23 e
example : tests check_9eac690d36ba_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十一条（节选）　供水企业使用的净水剂、消毒剂等产品应当符合国家和自治区有关标准。
标准规范核对
-/
def check_b3d531296679_21 : Rule := ⟨.technical, "供水企业使用的净水剂、消毒剂等产品", "符合", "国家和自治区有关标准", []⟩
theorem rule_b3d531296679_21 (e : Evidence) :
    review check_b3d531296679_21 e = .unmet ↔ gap check_b3d531296679_21 e :=
  gap_iff check_b3d531296679_21 e
example : tests check_b3d531296679_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第五条（节选）　供热管理应当遵循统一规划、标准建设、保障安全、保证质量、规范服务、节能环保的原则。
并列原则核对
-/
def check_56ef24c27cfe_5 : Rule := ⟨.principles, "供热管理", "遵循", "统一规划", ["标准建设", "保障安全", "保证质量", "规范服务", "节能环保"]⟩
theorem rule_56ef24c27cfe_5 (e : Evidence) :
    review check_56ef24c27cfe_5 e = .unmet ↔ gap check_56ef24c27cfe_5 e :=
  gap_iff check_56ef24c27cfe_5 e
example : tests check_56ef24c27cfe_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第五条（节选）　城市公共汽车客运应当遵循统筹规划、政府主导、优先发展、政策扶持、特许经营、有序竞争和服务公众的原则。
并列原则核对
-/
def check_207b63113ee8_5 : Rule := ⟨.principles, "城市公共汽车客运", "遵循", "统筹规划", ["政府主导", "优先发展", "政策扶持", "特许经营", "有序竞争和服务公众"]⟩
theorem rule_207b63113ee8_5 (e : Evidence) :
    review check_207b63113ee8_5 e = .unmet ↔ gap check_207b63113ee8_5 e :=
  gap_iff check_207b63113ee8_5 e
example : tests check_207b63113ee8_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第二十三条（节选）　在城市公共汽车车身设置广告，应当符合有关法律法规的规定，
规定要求核对
-/
def check_207b63113ee8_23 : Rule := ⟨.provisions, "在城市公共汽车车身设置广告，", "符合", "有关法律法规的规定", []⟩
theorem rule_207b63113ee8_23 (e : Evidence) :
    review check_207b63113ee8_23 e = .unmet ↔ gap check_207b63113ee8_23 e :=
  gap_iff check_207b63113ee8_23 e
example : tests check_207b63113ee8_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第九条（节选）　城市绿地系统规划应当符合国土空间规划，
规划方案核对
-/
def check_e4c762e9c138_9 : Rule := ⟨.planning, "城市绿地系统规划", "符合", "国土空间规划", []⟩
theorem rule_e4c762e9c138_9 (e : Evidence) :
    review check_e4c762e9c138_9 e = .unmet ↔ gap check_e4c762e9c138_9 e :=
  gap_iff check_e4c762e9c138_9 e
example : tests check_e4c762e9c138_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十五条（节选）　城市公园绿地建设应当坚持绿地面积与位置统筹安排、均衡分布的原则。
并列原则核对
-/
def check_e4c762e9c138_15 : Rule := ⟨.principles, "城市公园绿地建设", "坚持", "绿地面积与位置统筹安排", ["均衡分布"]⟩
theorem rule_e4c762e9c138_15 (e : Evidence) :
    review check_e4c762e9c138_15 e = .unmet ↔ gap check_e4c762e9c138_15 e :=
  gap_iff check_e4c762e9c138_15 e
example : tests check_e4c762e9c138_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第二十四条（节选）　对大青山前坡生态保护区域内的自然资源和人文资源进行旅游利用，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_ccca55c5d98f_24 : Rule := ⟨.provisions, "对大青山前坡生态保护区域内的自然资源和人文资源进行旅游利用，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_ccca55c5d98f_24 (e : Evidence) :
    review check_ccca55c5d98f_24 e = .unmet ↔ gap check_ccca55c5d98f_24 e :=
  gap_iff check_ccca55c5d98f_24 e
example : tests check_ccca55c5d98f_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第二十六条（节选）　出租汽车运营中，驾驶员和乘客应当遵守城市管理和环境卫生管理的有关规定，
规定要求核对
-/
def check_36f1bc958b6e_26 : Rule := ⟨.provisions, "出租汽车运营中，驾驶员和乘客", "遵守", "城市管理和环境卫生管理的有关规定", []⟩
theorem rule_36f1bc958b6e_26 (e : Evidence) :
    review check_36f1bc958b6e_26 e = .unmet ↔ gap check_36f1bc958b6e_26 e :=
  gap_iff check_36f1bc958b6e_26 e
example : tests check_36f1bc958b6e_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三条（节选）　村庄、集镇规划建设管理，应当坚持全面规划、合理布局、节约用地的原则，
并列原则核对
-/
def check_5da3b8f500b4_3 : Rule := ⟨.principles, "村庄、集镇规划建设管理，", "坚持", "全面规划", ["合理布局", "节约用地"]⟩
theorem rule_5da3b8f500b4_3 (e : Evidence) :
    review check_5da3b8f500b4_3 e = .unmet ↔ gap check_5da3b8f500b4_3 e :=
  gap_iff check_5da3b8f500b4_3 e
example : tests check_5da3b8f500b4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第六条（节选）　村庄、集镇的规划编制应当符合旗县土地利用总体规划，
规划方案核对
-/
def check_5da3b8f500b4_6 : Rule := ⟨.planning, "村庄、集镇的规划编制", "符合", "旗县土地利用总体规划", []⟩
theorem rule_5da3b8f500b4_6 (e : Evidence) :
    review check_5da3b8f500b4_6 e = .unmet ↔ gap check_5da3b8f500b4_6 e :=
  gap_iff check_5da3b8f500b4_6 e
example : tests check_5da3b8f500b4_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第十七条（节选）　在村庄、集镇规划区域内进行建设，必须符合村庄、集镇规划要求。
规划方案核对
-/
def check_5da3b8f500b4_17 : Rule := ⟨.planning, "在村庄、集镇规划区域内进行建设，", "符合", "村庄、集镇规划要求", []⟩
theorem rule_5da3b8f500b4_17 (e : Evidence) :
    review check_5da3b8f500b4_17 e = .unmet ↔ gap check_5da3b8f500b4_17 e :=
  gap_iff check_5da3b8f500b4_17 e
example : tests check_5da3b8f500b4_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十三条（节选）　运送遗体的殡仪车辆，应当符合国家规定的技术标准，
标准规范核对
-/
def check_8804e5c6d0ff_13 : Rule := ⟨.technical, "运送遗体的殡仪车辆，", "符合", "国家规定的技术标准", []⟩
theorem rule_8804e5c6d0ff_13 (e : Evidence) :
    review check_8804e5c6d0ff_13 e = .unmet ↔ gap check_8804e5c6d0ff_13 e :=
  gap_iff check_8804e5c6d0ff_13 e
example : tests check_8804e5c6d0ff_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十三条（节选）　新建、改建和扩建气象台站和设施，应当符合气象探测环境和设施的保护标准。
标准规范核对
-/
def check_0b71e1d3bd4a_13 : Rule := ⟨.technical, "新建、改建和扩建气象台站和设施，", "符合", "气象探测环境和设施的保护标准", []⟩
theorem rule_0b71e1d3bd4a_13 (e : Evidence) :
    review check_0b71e1d3bd4a_13 e = .unmet ↔ gap check_0b71e1d3bd4a_13 e :=
  gap_iff check_0b71e1d3bd4a_13 e
example : tests check_0b71e1d3bd4a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十三条（节选）　各类建（构）筑物、场所和设施安装的雷电防护装置，应当符合国家有关防雷标准和国务院气象主管机构规定的使用要求，
规定要求核对
-/
def check_0b71e1d3bd4a_23 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装的雷电防护装置，", "符合", "国家有关防雷标准和国务院气象主管机构规定的使用要求", []⟩
theorem rule_0b71e1d3bd4a_23 (e : Evidence) :
    review check_0b71e1d3bd4a_23 e = .unmet ↔ gap check_0b71e1d3bd4a_23 e :=
  gap_iff check_0b71e1d3bd4a_23 e
example : tests check_0b71e1d3bd4a_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二十六条（节选）　从事水土保持监测活动应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_15edd20c3e19_26 : Rule := ⟨.technical, "从事水土保持监测活动", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_15edd20c3e19_26 (e : Evidence) :
    review check_15edd20c3e19_26 e = .unmet ↔ gap check_15edd20c3e19_26 e :=
  gap_iff check_15edd20c3e19_26 e
example : tests check_15edd20c3e19_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第九条（节选）　水资源专项规划应当符合水资源综合规划，
规划方案核对
-/
def check_254c8a2a0995_9 : Rule := ⟨.planning, "水资源专项规划", "符合", "水资源综合规划", []⟩
theorem rule_254c8a2a0995_9 (e : Evidence) :
    review check_254c8a2a0995_9 e = .unmet ↔ gap check_254c8a2a0995_9 e :=
  gap_iff check_254c8a2a0995_9 e
example : tests check_254c8a2a0995_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十条（节选）　城市景观设计的主要内容和管控要求应当符合相关法律、法规的规定。
规定要求核对
-/
def check_81a747b44da5_10 : Rule := ⟨.provisions, "城市景观设计的主要内容和管控要求", "符合", "相关法律、法规的规定", []⟩
theorem rule_81a747b44da5_10 (e : Evidence) :
    review check_81a747b44da5_10 e = .unmet ↔ gap check_81a747b44da5_10 e :=
  gap_iff check_81a747b44da5_10 e
example : tests check_81a747b44da5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十二条（节选）　在文化轴带内进行工程建设的，应当符合相关法律、法规和规划的要求，
规划方案核对
-/
def check_81a747b44da5_12 : Rule := ⟨.planning, "在文化轴带内进行工程建设的，", "符合", "相关法律、法规和规划的要求", []⟩
theorem rule_81a747b44da5_12 (e : Evidence) :
    review check_81a747b44da5_12 e = .unmet ↔ gap check_81a747b44da5_12 e :=
  gap_iff check_81a747b44da5_12 e
example : tests check_81a747b44da5_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十三条（节选）　文化轴带内公共文化设施建设选址应当符合文化轴带建设保护规划要求，
规划方案核对
-/
def check_81a747b44da5_13 : Rule := ⟨.planning, "文化轴带内公共文化设施建设选址", "符合", "文化轴带建设保护规划要求", []⟩
theorem rule_81a747b44da5_13 (e : Evidence) :
    review check_81a747b44da5_13 e = .unmet ↔ gap check_81a747b44da5_13 e :=
  gap_iff check_81a747b44da5_13 e
example : tests check_81a747b44da5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
