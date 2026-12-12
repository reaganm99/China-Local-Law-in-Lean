import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第六条（节选）　旅游发展规划应当符合城市总体规划和土地利用总体规划，
规划方案核对
-/
def check_81282ad65c31_6 : Rule := ⟨.planning, "旅游发展规划", "符合", "城市总体规划和土地利用总体规划", []⟩
theorem rule_81282ad65c31_6 (e : Evidence) :
    review check_81282ad65c31_6 e = .unmet ↔ gap check_81282ad65c31_6 e :=
  gap_iff check_81282ad65c31_6 e
example : tests check_81282ad65c31_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十六条（节选）　旅游公共交通线路，应当符合旅游发展规划的要求，
规划方案核对
-/
def check_81282ad65c31_16 : Rule := ⟨.planning, "旅游公共交通线路，", "符合", "旅游发展规划的要求", []⟩
theorem rule_81282ad65c31_16 (e : Evidence) :
    review check_81282ad65c31_16 e = .unmet ↔ gap check_81282ad65c31_16 e :=
  gap_iff check_81282ad65c31_16 e
example : tests check_81282ad65c31_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第十七条（节选）　共用服务应当遵循统筹、自愿、有偿、方便和因地、因线、因货制宜的原则。
并列原则核对
-/
def check_970e82d344b8_17 : Rule := ⟨.principles, "共用服务", "遵循", "统筹", ["自愿", "有偿", "方便和因地", "因线", "因货制宜"]⟩
theorem rule_970e82d344b8_17 (e : Evidence) :
    review check_970e82d344b8_17 e = .unmet ↔ gap check_970e82d344b8_17 e :=
  gap_iff check_970e82d344b8_17 e
example : tests check_970e82d344b8_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、保护生态、节约土地、集约发展、先规划后建设和先地下后地上的原则，
并列原则核对
-/
def check_65f26fa73389_5 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "保护生态", "节约土地", "集约发展", "先规划后建设和先地下后地上"]⟩
theorem rule_65f26fa73389_5 (e : Evidence) :
    review check_65f26fa73389_5 e = .unmet ↔ gap check_65f26fa73389_5 e :=
  gap_iff check_65f26fa73389_5 e
example : tests check_65f26fa73389_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第八条（节选）　编制修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_65f26fa73389_8 : Rule := ⟨.planning, "编制修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_65f26fa73389_8 (e : Evidence) :
    review check_65f26fa73389_8 e = .unmet ↔ gap check_65f26fa73389_8 e :=
  gap_iff check_65f26fa73389_8 e
example : tests check_65f26fa73389_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第二十七条（节选）　在历史文化名城、名镇（村）、街区保护规划范围内，进行新建、改建和修缮的，应当符合历史文化名城、名镇（村）、街区专门的详细规划。
规划方案核对
-/
def check_65f26fa73389_27 : Rule := ⟨.planning, "在历史文化名城、名镇（村）、街区保护规划范围内，进行新建、改建和修缮的，", "符合", "历史文化名城、名镇（村）、街区专门的详细规划", []⟩
theorem rule_65f26fa73389_27 (e : Evidence) :
    review check_65f26fa73389_27 e = .unmet ↔ gap check_65f26fa73389_27 e :=
  gap_iff check_65f26fa73389_27 e
example : tests check_65f26fa73389_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第二十一条（节选）　用户使用的结算水表应当符合国家规定的技术标准。
标准规范核对
-/
def check_80292d0d0b18_21 : Rule := ⟨.technical, "用户使用的结算水表", "符合", "国家规定的技术标准", []⟩
theorem rule_80292d0d0b18_21 (e : Evidence) :
    review check_80292d0d0b18_21 e = .unmet ↔ gap check_80292d0d0b18_21 e :=
  gap_iff check_80292d0d0b18_21 e
example : tests check_80292d0d0b18_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第五条（节选）　供热应当遵循科学规划、属地管理、集中供热、安全运行、保证质量、节能环保的原则。
并列原则核对
-/
def check_8169b94bbb00_5 : Rule := ⟨.principles, "供热", "遵循", "科学规划", ["属地管理", "集中供热", "安全运行", "保证质量", "节能环保"]⟩
theorem rule_8169b94bbb00_5 (e : Evidence) :
    review check_8169b94bbb00_5 e = .unmet ↔ gap check_8169b94bbb00_5 e :=
  gap_iff check_8169b94bbb00_5 e
example : tests check_8169b94bbb00_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第十条（节选）　城市建筑物、构筑物和城市雕塑应当符合城市容貌标准，
标准规范核对
-/
def check_f03b27fc5762_10 : Rule := ⟨.technical, "城市建筑物、构筑物和城市雕塑", "符合", "城市容貌标准", []⟩
theorem rule_f03b27fc5762_10 (e : Evidence) :
    review check_f03b27fc5762_10 e = .unmet ↔ gap check_f03b27fc5762_10 e :=
  gap_iff check_f03b27fc5762_10 e
example : tests check_f03b27fc5762_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第二十六条（节选）　乘降站点设置应当符合城市规划和交通管理的要求。
规定要求核对
-/
def check_b84f5c8a54a7_26 : Rule := ⟨.provisions, "乘降站点设置", "符合", "城市规划和交通管理的要求", []⟩
theorem rule_b84f5c8a54a7_26 (e : Evidence) :
    review check_b84f5c8a54a7_26 e = .unmet ↔ gap check_b84f5c8a54a7_26 e :=
  gap_iff check_b84f5c8a54a7_26 e
example : tests check_b84f5c8a54a7_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第十三条（节选）　在公共排水设施覆盖范围内，排水户自行建设排水设施的，应当符合该区域排水规划。
规划方案核对
-/
def check_dab99ad0a425_13 : Rule := ⟨.planning, "在公共排水设施覆盖范围内，排水户自行建设排水设施的，", "符合", "该区域排水规划", []⟩
theorem rule_dab99ad0a425_13 (e : Evidence) :
    review check_dab99ad0a425_13 e = .unmet ↔ gap check_dab99ad0a425_13 e :=
  gap_iff check_dab99ad0a425_13 e
example : tests check_dab99ad0a425_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第三十一条（节选）　经污水处理运营单位处理后排入自然水体的尾水，应当符合国家、省、市规定的污水处理出厂水水质排放要求。
规定要求核对
-/
def check_dab99ad0a425_31 : Rule := ⟨.provisions, "经污水处理运营单位处理后排入自然水体的尾水，", "符合", "国家、省、市规定的污水处理出厂水水质排放要求", []⟩
theorem rule_dab99ad0a425_31 (e : Evidence) :
    review check_dab99ad0a425_31 e = .unmet ↔ gap check_dab99ad0a425_31 e :=
  gap_iff check_dab99ad0a425_31 e
example : tests check_dab99ad0a425_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第四条（节选）　政务数据资源共享开放应当遵循统筹规划、统一标准、集约高效、规范有序、保障安全的原则。
并列原则核对
-/
def check_8ba5de0378f8_4 : Rule := ⟨.principles, "政务数据资源共享开放", "遵循", "统筹规划", ["统一标准", "集约高效", "规范有序", "保障安全"]⟩
theorem rule_8ba5de0378f8_4 (e : Evidence) :
    review check_8ba5de0378f8_4 e = .unmet ↔ gap check_8ba5de0378f8_4 e :=
  gap_iff check_8ba5de0378f8_4 e
example : tests check_8ba5de0378f8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第九条（节选）　机动车驾驶人应当遵守交通法律法规规章，
规定要求核对
-/
def check_6ed75a1ca7b4_9 : Rule := ⟨.provisions, "机动车驾驶人", "遵守", "交通法律法规规章", []⟩
theorem rule_6ed75a1ca7b4_9 (e : Evidence) :
    review check_6ed75a1ca7b4_9 e = .unmet ↔ gap check_6ed75a1ca7b4_9 e :=
  gap_iff check_6ed75a1ca7b4_9 e
example : tests check_6ed75a1ca7b4_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第四条（节选）　节能工作应当遵循市场导向、多能互补、技术进步、降耗增效、持续发展、依法管理、有效监督的原则。
并列原则核对
-/
def check_8cf206011961_4 : Rule := ⟨.principles, "节能工作", "遵循", "市场导向", ["多能互补", "技术进步", "降耗增效", "持续发展", "依法管理", "有效监督"]⟩
theorem rule_8cf206011961_4 (e : Evidence) :
    review check_8cf206011961_4 e = .unmet ↔ gap check_8cf206011961_4 e :=
  gap_iff check_8cf206011961_4 e
example : tests check_8cf206011961_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第四条（节选）　非税收入管理应当遵循依法、公开、高效和便民的原则。
并列原则核对
-/
def check_4b58b5f2d0f0_4 : Rule := ⟨.principles, "非税收入管理", "遵循", "依法", ["公开", "高效和便民"]⟩
theorem rule_4b58b5f2d0f0_4 (e : Evidence) :
    review check_4b58b5f2d0f0_4 e = .unmet ↔ gap check_4b58b5f2d0f0_4 e :=
  gap_iff check_4b58b5f2d0f0_4 e
example : tests check_4b58b5f2d0f0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
