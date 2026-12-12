import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十九条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_a86f31bf00d7_69 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_a86f31bf00d7_69 (e : Evidence) :
    review check_a86f31bf00d7_69 e = .unmet ↔ gap check_a86f31bf00d7_69 e :=
  gap_iff check_a86f31bf00d7_69 e
example : tests check_a86f31bf00d7_69 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第三条（节选）　消毒后的公共餐具、饮具应当符合食品安全国家标准及其相关规范。
规定要求核对
-/
def check_b074ccfd5f01_3 : Rule := ⟨.provisions, "消毒后的公共餐具、饮具", "符合", "食品安全国家标准及其相关规范", []⟩
theorem rule_b074ccfd5f01_3 (e : Evidence) :
    review check_b074ccfd5f01_3 e = .unmet ↔ gap check_b074ccfd5f01_3 e :=
  gap_iff check_b074ccfd5f01_3 e
example : tests check_b074ccfd5f01_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第三条（节选）　污水处理应当遵循尊重自然、科学规划、配套建设、保障安全、综合利用、城乡统筹的原则。
并列原则核对
-/
def check_7a56283a42de_3 : Rule := ⟨.principles, "污水处理", "遵循", "尊重自然", ["科学规划", "配套建设", "保障安全", "综合利用", "城乡统筹"]⟩
theorem rule_7a56283a42de_3 (e : Evidence) :
    review check_7a56283a42de_3 e = .unmet ↔ gap check_7a56283a42de_3 e :=
  gap_iff check_7a56283a42de_3 e
example : tests check_7a56283a42de_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十一条（节选）　污水处理工艺、设备应当符合国家和地方有关标准。
标准规范核对
-/
def check_7a56283a42de_11 : Rule := ⟨.technical, "污水处理工艺、设备", "符合", "国家和地方有关标准", []⟩
theorem rule_7a56283a42de_11 (e : Evidence) :
    review check_7a56283a42de_11 e = .unmet ↔ gap check_7a56283a42de_11 e :=
  gap_iff check_7a56283a42de_11 e
example : tests check_7a56283a42de_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十七条（节选）　城市山体的建设项目，应当符合城市绿化规划。
规划方案核对
-/
def check_95a3f9332520_27 : Rule := ⟨.planning, "城市山体的建设项目，", "符合", "城市绿化规划", []⟩
theorem rule_95a3f9332520_27 (e : Evidence) :
    review check_95a3f9332520_27 e = .unmet ↔ gap check_95a3f9332520_27 e :=
  gap_iff check_95a3f9332520_27 e
example : tests check_95a3f9332520_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第十条（节选）　新建、改建、扩建城市建（构）筑物应当符合建筑容貌和色彩规划。
规划方案核对
-/
def check_74345f4028a3_10 : Rule := ⟨.planning, "新建、改建、扩建城市建（构）筑物", "符合", "建筑容貌和色彩规划", []⟩
theorem rule_74345f4028a3_10 (e : Evidence) :
    review check_74345f4028a3_10 e = .unmet ↔ gap check_74345f4028a3_10 e :=
  gap_iff check_74345f4028a3_10 e
example : tests check_74345f4028a3_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十一条（节选）　城市建成区各类公共厕所的设计和建设应当符合城市公共厕所设计标准，
标准规范核对
-/
def check_74345f4028a3_31 : Rule := ⟨.technical, "城市建成区各类公共厕所的设计和建设", "符合", "城市公共厕所设计标准", []⟩
theorem rule_74345f4028a3_31 (e : Evidence) :
    review check_74345f4028a3_31 e = .unmet ↔ gap check_74345f4028a3_31 e :=
  gap_iff check_74345f4028a3_31 e
example : tests check_74345f4028a3_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十条（节选）　海绵城市建设应当符合国家、省、市相关技术标准和规范。
规定要求核对
-/
def check_5e4999fb96d6_10 : Rule := ⟨.provisions, "海绵城市建设", "符合", "国家、省、市相关技术标准和规范", []⟩
theorem rule_5e4999fb96d6_10 (e : Evidence) :
    review check_5e4999fb96d6_10 e = .unmet ↔ gap check_5e4999fb96d6_10 e :=
  gap_iff check_5e4999fb96d6_10 e
example : tests check_5e4999fb96d6_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十条（节选）　红色物质资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_f9e301db3516_20 : Rule := ⟨.principles, "红色物质资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_f9e301db3516_20 (e : Evidence) :
    review check_f9e301db3516_20 e = .unmet ↔ gap check_f9e301db3516_20 e :=
  gap_iff check_f9e301db3516_20 e
example : tests check_f9e301db3516_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十五条（节选）　西溪河岸线合理利用应当符合西溪河岸线保护规划。
规划方案核对
-/
def check_35c5acb87b53_15 : Rule := ⟨.planning, "西溪河岸线合理利用", "符合", "西溪河岸线保护规划", []⟩
theorem rule_35c5acb87b53_15 (e : Evidence) :
    review check_35c5acb87b53_15 e = .unmet ↔ gap check_35c5acb87b53_15 e :=
  gap_iff check_35c5acb87b53_15 e
example : tests check_35c5acb87b53_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十三条（节选）　勘察、设计、施工、监理，以及供水材料和设备的选用应当符合国家和四川省的相关技术标准和规范。
规定要求核对
-/
def check_6d672fd32cbf_23 : Rule := ⟨.provisions, "勘察、设计、施工、监理，以及供水材料和设备的选用", "符合", "国家和四川省的相关技术标准和规范", []⟩
theorem rule_6d672fd32cbf_23 (e : Evidence) :
    review check_6d672fd32cbf_23 e = .unmet ↔ gap check_6d672fd32cbf_23 e :=
  gap_iff check_6d672fd32cbf_23 e
example : tests check_6d672fd32cbf_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十四条（节选）　二次供水设施选址、设计、施工及所用材料，应当符合国家有关规定，
规定要求核对
-/
def check_6d672fd32cbf_24 : Rule := ⟨.provisions, "二次供水设施选址、设计、施工及所用材料，", "符合", "国家有关规定", []⟩
theorem rule_6d672fd32cbf_24 (e : Evidence) :
    review check_6d672fd32cbf_24 e = .unmet ↔ gap check_6d672fd32cbf_24 e :=
  gap_iff check_6d672fd32cbf_24 e
example : tests check_6d672fd32cbf_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三条（节选）　邓小平故里历史文化遗存保护、管理和传承、利用，应当遵循尊重史实、科学规划、分类保护、规范管理、合理利用、永续传承的原则，
并列原则核对
-/
def check_23d23624f703_3 : Rule := ⟨.principles, "邓小平故里历史文化遗存保护、管理和传承、利用，", "遵循", "尊重史实", ["科学规划", "分类保护", "规范管理", "合理利用", "永续传承"]⟩
theorem rule_23d23624f703_3 (e : Evidence) :
    review check_23d23624f703_3 e = .unmet ↔ gap check_23d23624f703_3 e :=
  gap_iff check_23d23624f703_3 e
example : tests check_23d23624f703_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
