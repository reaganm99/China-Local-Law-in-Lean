import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十六条（节选）　跨境服务贸易负面清单按照国家有关规定执行。
单类引用要求核对
-/
def check_908c937e56f6_16 : Rule :=
  ⟨"跨境服务贸易负面清单", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_908c937e56f6_16 (e : Evidence) :
    review check_908c937e56f6_16 e = .conforms ↔ aligned check_908c937e56f6_16 e :=
  aligned_iff check_908c937e56f6_16 e
example : tests check_908c937e56f6_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第七十一条（节选）　国家有关适用于自贸试验区改革试点措施调整，或者国家规定其他区域改革试点措施可以适用于自贸试验区的，按照国家规定执行。
单类引用要求核对
-/
def check_908c937e56f6_71 : Rule :=
  ⟨"国家有关适用于自贸试验区改革试点措施调整，或者国家规定其他区域改革试点措施可以适用于自贸试验区的，", "按照国家规定", .national, none, "执行"⟩
theorem rule_908c937e56f6_71 (e : Evidence) :
    review check_908c937e56f6_71 e = .conforms ↔ aligned check_908c937e56f6_71 e :=
  aligned_iff check_908c937e56f6_71 e
example : tests check_908c937e56f6_71 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第十六条（节选）　夫妻一方为外国人、香港、澳门、台湾同胞的生育以及华侨、归国华侨、出国留学人员的生育，按照国家有关规定执行。
单类引用要求核对
-/
def check_d62b7261030a_16 : Rule :=
  ⟨"夫妻一方为外国人、香港、澳门、台湾同胞的生育以及华侨、归国华侨、出国留学人员的生育，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_d62b7261030a_16 (e : Evidence) :
    review check_d62b7261030a_16 e = .conforms ↔ aligned check_d62b7261030a_16 e :=
  aligned_iff check_d62b7261030a_16 e
example : tests check_d62b7261030a_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第十七条（节选）　登记服务的具体办法由省卫生健康主管部门根据国家相关规定制定。
单类引用要求核对
-/
def check_d62b7261030a_17 : Rule :=
  ⟨"登记服务的具体办法由省卫生健康主管部门", "根据国家相关规定", .national, none, "制定"⟩
theorem rule_d62b7261030a_17 (e : Evidence) :
    review check_d62b7261030a_17 e = .conforms ↔ aligned check_d62b7261030a_17 e :=
  aligned_iff check_d62b7261030a_17 e
example : tests check_d62b7261030a_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十三条（节选）　水泥、预拌混凝土、预拌砂浆生产企业利用粉煤灰、工业尾矿等固体废物达到国家规定要求的，经有关部门认定后，按照国家有关规定享受资源综合利用税收优惠。
单类引用要求核对
-/
def check_dfafabc849dc_13 : Rule :=
  ⟨"水泥、预拌混凝土、预拌砂浆生产企业利用粉煤灰、工业尾矿等固体废物达到国家规定要求的，经有关部门认定后，", "按照国家有关规定", .national, none, "享受资源综合利用税收优惠"⟩
theorem rule_dfafabc849dc_13 (e : Evidence) :
    review check_dfafabc849dc_13 e = .conforms ↔ aligned check_dfafabc849dc_13 e :=
  aligned_iff check_dfafabc849dc_13 e
example : tests check_dfafabc849dc_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十八条（节选）　散装水泥、预拌混凝土和预拌砂浆专用车辆交通规费的缴纳标准，可以根据国家和省有关规定给予优惠。
两类引用要求核对
-/
def check_dfafabc849dc_18 : Rule :=
  ⟨"散装水泥、预拌混凝土和预拌砂浆专用车辆交通规费的缴纳标准，可以", "根据国家和省有关规定", .national, (some .provincial), "给予优惠"⟩
theorem rule_dfafabc849dc_18 (e : Evidence) :
    review check_dfafabc849dc_18 e = .conforms ↔ aligned check_dfafabc849dc_18 e :=
  aligned_iff check_dfafabc849dc_18 e
example : tests check_dfafabc849dc_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第二十三条（节选）　支持科技企业孵化器、大学科技园、众创空间、高新技术产业开发区、科技城等科技企业孵化机构、科技创新服务平台为科技型中小微企业提供孵化场地、创业辅导、中间试验、研究开发与管理咨询等服务，并按照国家和省有关规定享受优惠政策。
两类引用要求核对
-/
def check_5ba7229fe39b_23 : Rule :=
  ⟨"支持科技企业孵化器、大学科技园、众创空间、高新技术产业开发区、科技城等科技企业孵化机构、科技创新服务平台为科技型中小微企业提供孵化场地、创业辅导、中间试验、研究开发与管理咨询等服务，并", "按照国家和省有关规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_5ba7229fe39b_23 (e : Evidence) :
    review check_5ba7229fe39b_23 e = .conforms ↔ aligned check_5ba7229fe39b_23 e :=
  aligned_iff check_5ba7229fe39b_23 e
example : tests check_5ba7229fe39b_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第八条（节选）　对推进示范区一体化高质量发展作出重大贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_e6b96dfa6709_8 : Rule :=
  ⟨"对推进示范区一体化高质量发展作出重大贡献的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_e6b96dfa6709_8 (e : Evidence) :
    review check_e6b96dfa6709_8 e = .conforms ↔ aligned check_e6b96dfa6709_8 e :=
  aligned_iff check_e6b96dfa6709_8 e
example : tests check_e6b96dfa6709_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十四条（节选）　省人民政府与上海市、江苏省人民政府按照国家规定，联合制定示范区企业投资项目核准目录。
单类引用要求核对
-/
def check_e6b96dfa6709_24 : Rule :=
  ⟨"省人民政府与上海市、江苏省人民政府", "按照国家规定", .national, none, "联合制定示范区企业投资项目核准目录"⟩
theorem rule_e6b96dfa6709_24 (e : Evidence) :
    review check_e6b96dfa6709_24 e = .conforms ↔ aligned check_e6b96dfa6709_24 e :=
  aligned_iff check_e6b96dfa6709_24 e
example : tests check_e6b96dfa6709_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第十五条（节选）　国家级公益林林木抚育和更新采伐按照国家有关规定执行；
单类引用要求核对
-/
def check_2aee70f4b30d_15 : Rule :=
  ⟨"国家级公益林林木抚育和更新采伐", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_2aee70f4b30d_15 (e : Evidence) :
    review check_2aee70f4b30d_15 e = .conforms ↔ aligned check_2aee70f4b30d_15 e :=
  aligned_iff check_2aee70f4b30d_15 e
example : tests check_2aee70f4b30d_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十条（节选）　国道、省道、县道、乡道建设用地依照有关法律、行政法规的规定办理。
两类引用要求核对
-/
def check_d18ec3078464_10 : Rule :=
  ⟨"国道、省道、县道、乡道建设用地", "依照有关法律、行政法规的规定", .laws, (some .administrative), "办理"⟩
theorem rule_d18ec3078464_10 (e : Evidence) :
    review check_d18ec3078464_10 e = .conforms ↔ aligned check_d18ec3078464_10 e :=
  aligned_iff check_d18ec3078464_10 e
example : tests check_d18ec3078464_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十二条（节选）　收费公路车辆通行费应当按照国家和省有关规定计收。
两类引用要求核对
-/
def check_d18ec3078464_42 : Rule :=
  ⟨"收费公路车辆通行费应当", "按照国家和省有关规定", .national, (some .provincial), "计收"⟩
theorem rule_d18ec3078464_42 (e : Evidence) :
    review check_d18ec3078464_42 e = .conforms ↔ aligned check_d18ec3078464_42 e :=
  aligned_iff check_d18ec3078464_42 e
example : tests check_d18ec3078464_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第四十一条（节选）　劳动安全卫生的监督检查，由卫生健康、应急管理、市场监督管理等有关部门依照有关法律、行政法规的规定执行。
两类引用要求核对
-/
def check_6dd90267e2bc_41 : Rule :=
  ⟨"劳动安全卫生的监督检查，由卫生健康、应急管理、市场监督管理等有关部门", "依照有关法律、行政法规的规定", .laws, (some .administrative), "执行"⟩
theorem rule_6dd90267e2bc_41 (e : Evidence) :
    review check_6dd90267e2bc_41 e = .conforms ↔ aligned check_6dd90267e2bc_41 e :=
  aligned_iff check_6dd90267e2bc_41 e
example : tests check_6dd90267e2bc_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十八条（节选）　华侨捐赠保护、受赠管理以及捐赠人、受赠人、受益人的合法权益保护等，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_eeb3a9097f59_18 : Rule :=
  ⟨"华侨捐赠保护、受赠管理以及捐赠人、受赠人、受益人的合法权益保护等，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_eeb3a9097f59_18 (e : Evidence) :
    review check_eeb3a9097f59_18 e = .conforms ↔ aligned check_eeb3a9097f59_18 e :=
  aligned_iff check_eeb3a9097f59_18 e
example : tests check_eeb3a9097f59_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十七条（节选）　对列入国家和省可再生能源产业发展指导目录的可再生能源开发利用项目，按照国家和省规定享受有关优惠待遇。
两类引用要求核对
-/
def check_b1a3141355f3_37 : Rule :=
  ⟨"对列入国家和省可再生能源产业发展指导目录的可再生能源开发利用项目，", "按照国家和省规定", .national, (some .provincial), "享受有关优惠待遇"⟩
theorem rule_b1a3141355f3_37 (e : Evidence) :
    review check_b1a3141355f3_37 e = .conforms ↔ aligned check_b1a3141355f3_37 e :=
  aligned_iff check_b1a3141355f3_37 e
example : tests check_b1a3141355f3_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第八条（节选）　省人民政府根据国家有关规定，与长江三角洲一体化发展区域有关省、直辖市以及其他相关省、自治区、直辖市，建立固体废物污染联防联控联治机制，推动固体废物防治信息互通共联、利用处置能力协作共享、环境风险协管共防。
单类引用要求核对
-/
def check_309bb9be6370_8 : Rule :=
  ⟨"省人民政府", "根据国家有关规定", .national, none, "与长江三角洲一体化发展区域有关省、直辖市以及其他相关省、自治区、直辖市，建立固体废物污染联防联控联治机制，推动固体废物防治信息互通共联、利用处置能力协作共享、环境风险协管共防"⟩
theorem rule_309bb9be6370_8 (e : Evidence) :
    review check_309bb9be6370_8 e = .conforms ↔ aligned check_309bb9be6370_8 e :=
  aligned_iff check_309bb9be6370_8 e
example : tests check_309bb9be6370_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第三十九条（节选）　工程施工单位、建筑垃圾驳运码头等中转场所应当使用视频监控、号牌识别等物联网监控设备，记录车辆出入、装载以及建筑垃圾种类等信息，并按照省有关规定与省固体废物治理系统联网；
单类引用要求核对
-/
def check_309bb9be6370_39 : Rule :=
  ⟨"工程施工单位、建筑垃圾驳运码头等中转场所应当使用视频监控、号牌识别等物联网监控设备，记录车辆出入、装载以及建筑垃圾种类等信息，并", "按照省有关规定", .provincial, none, "与省固体废物治理系统联网"⟩
theorem rule_309bb9be6370_39 (e : Evidence) :
    review check_309bb9be6370_39 e = .conforms ↔ aligned check_309bb9be6370_39 e :=
  aligned_iff check_309bb9be6370_39 e
example : tests check_309bb9be6370_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十条（节选）　限制在生态保护红线外的生态控制区开展建设活动，具体准入情形依照法律、法规的规定执行。
两类引用要求核对
-/
def check_60cad60d0f0b_30 : Rule :=
  ⟨"限制在生态保护红线外的生态控制区开展建设活动，具体准入情形", "依照法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_60cad60d0f0b_30 (e : Evidence) :
    review check_60cad60d0f0b_30 e = .conforms ↔ aligned check_60cad60d0f0b_30 e :=
  aligned_iff check_60cad60d0f0b_30 e
example : tests check_60cad60d0f0b_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第六十一条（节选）　临时使用土地的期限按照国家有关规定执行。
单类引用要求核对
-/
def check_60cad60d0f0b_61 : Rule :=
  ⟨"临时使用土地的期限", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_60cad60d0f0b_61 (e : Evidence) :
    review check_60cad60d0f0b_61 e = .conforms ↔ aligned check_60cad60d0f0b_61 e :=
  aligned_iff check_60cad60d0f0b_61 e
example : tests check_60cad60d0f0b_61 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第四十条（节选）　整治、修复因生产建设破坏、自然灾害损毁以及受污染的土地的，依照有关法律、行政法规的规定执行。
两类引用要求核对
-/
def check_0c33a0f57465_40 : Rule :=
  ⟨"整治、修复因生产建设破坏、自然灾害损毁以及受污染的土地的，", "依照有关法律、行政法规的规定", .laws, (some .administrative), "执行"⟩
theorem rule_0c33a0f57465_40 (e : Evidence) :
    review check_0c33a0f57465_40 e = .conforms ↔ aligned check_0c33a0f57465_40 e :=
  aligned_iff check_0c33a0f57465_40 e
example : tests check_0c33a0f57465_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十六条（节选）　设区的市、县（市、区）人民政府应当自行或者指定有关部门依法管理和处置没收的违法建筑物（构筑物），具体处置规定由设区的市、县（市、区）人民政府依照有关法律、法规规定制定。
两类引用要求核对
-/
def check_e17812b3f9ad_66 : Rule :=
  ⟨"设区的市、县（市、区）人民政府应当自行或者指定有关部门依法管理和处置没收的违法建筑物（构筑物），具体处置规定由设区的市、县（市、区）人民政府", "依照有关法律、法规规定", .laws, (some .regulations), "制定"⟩
theorem rule_e17812b3f9ad_66 (e : Evidence) :
    review check_e17812b3f9ad_66 e = .conforms ↔ aligned check_e17812b3f9ad_66 e :=
  aligned_iff check_e17812b3f9ad_66 e
example : tests check_e17812b3f9ad_66 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十六条（节选）　城镇社区更新应当注重历史文化资源保护，依照有关法律、法规的规定，对不可移动文物、历史建筑、红色资源、古树名木以及具有时代特征、地域特色的场所和建筑等实施保护。
两类引用要求核对
-/
def check_a369c3f6ba6e_26 : Rule :=
  ⟨"城镇社区更新应当注重历史文化资源保护，", "依照有关法律、法规的规定", .laws, (some .regulations), "对不可移动文物、历史建筑、红色资源、古树名木以及具有时代特征、地域特色的场所和建筑等实施保护"⟩
theorem rule_a369c3f6ba6e_26 (e : Evidence) :
    review check_a369c3f6ba6e_26 e = .conforms ↔ aligned check_a369c3f6ba6e_26 e :=
  aligned_iff check_a369c3f6ba6e_26 e
example : tests check_a369c3f6ba6e_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十五条（节选）　省人民政府根据国家有关规定，与长三角区域省、直辖市以及其他相邻省建立大气污染联合防治机制，开展大气污染联合防治，落实大气污染防治目标责任。
单类引用要求核对
-/
def check_54f0da2e9810_45 : Rule :=
  ⟨"省人民政府", "根据国家有关规定", .national, none, "与长三角区域省、直辖市以及其他相邻省建立大气污染联合防治机制，开展大气污染联合防治，落实大气污染防治目标责任"⟩
theorem rule_54f0da2e9810_45 (e : Evidence) :
    review check_54f0da2e9810_45 e = .conforms ↔ aligned check_54f0da2e9810_45 e :=
  aligned_iff check_54f0da2e9810_45 e
example : tests check_54f0da2e9810_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第十条（节选）　存入银行和按照国家规定购买国债的失业保险基金，按照国家规定统一计息办法或者协议利率计息，利息并入失业保险基金。
单类引用要求核对
-/
def check_42b2993ab379_10 : Rule :=
  ⟨"存入银行和", "按照国家规定", .national, none, "购买国债的失业保险基金，按照国家规定统一计息办法或者协议利率计息，利息并入失业保险基金"⟩
theorem rule_42b2993ab379_10 (e : Evidence) :
    review check_42b2993ab379_10 e = .conforms ↔ aligned check_42b2993ab379_10 e :=
  aligned_iff check_42b2993ab379_10 e
example : tests check_42b2993ab379_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十九条（节选）　住房救助的申请、审批程序，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_f99aa438d81a_29 : Rule :=
  ⟨"住房救助的申请、审批程序，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f99aa438d81a_29 (e : Evidence) :
    review check_f99aa438d81a_29 e = .conforms ↔ aligned check_f99aa438d81a_29 e :=
  aligned_iff check_f99aa438d81a_29 e
example : tests check_f99aa438d81a_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十七条（节选）　吸纳就业救助对象的用人单位，按照国家有关规定享受社会保险补贴、税收优惠、信贷支持等就业扶持政策。
单类引用要求核对
-/
def check_f99aa438d81a_37 : Rule :=
  ⟨"吸纳就业救助对象的用人单位，", "按照国家有关规定", .national, none, "享受社会保险补贴、税收优惠、信贷支持等就业扶持政策"⟩
theorem rule_f99aa438d81a_37 (e : Evidence) :
    review check_f99aa438d81a_37 e = .conforms ↔ aligned check_f99aa438d81a_37 e :=
  aligned_iff check_f99aa438d81a_37 e
example : tests check_f99aa438d81a_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十二条（节选）　对生活无着的流浪、乞讨人员，由救助管理机构按照国家和省的有关规定提供临时食宿、急病救治、协助返回等救助。
两类引用要求核对
-/
def check_f99aa438d81a_42 : Rule :=
  ⟨"对生活无着的流浪、乞讨人员，由救助管理机构", "按照国家和省的有关规定", .national, (some .provincial), "提供临时食宿、急病救治、协助返回等救助"⟩
theorem rule_f99aa438d81a_42 (e : Evidence) :
    review check_f99aa438d81a_42 e = .conforms ↔ aligned check_f99aa438d81a_42 e :=
  aligned_iff check_f99aa438d81a_42 e
example : tests check_f99aa438d81a_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第三十四条（节选）　企业开发新技术、新产品、新工艺发生的研究开发费用，按照国家有关规定享受税前列支并加计扣除等税收优惠。
单类引用要求核对
-/
def check_84498656d85e_34 : Rule :=
  ⟨"企业开发新技术、新产品、新工艺发生的研究开发费用，", "按照国家有关规定", .national, none, "享受税前列支并加计扣除等税收优惠"⟩
theorem rule_84498656d85e_34 (e : Evidence) :
    review check_84498656d85e_34 e = .conforms ↔ aligned check_84498656d85e_34 e :=
  aligned_iff check_84498656d85e_34 e
example : tests check_84498656d85e_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第七条（节选）　对在红色资源保护传承工作中作出突出贡献的单位和个人，按照国家和省有关规定给予褒扬激励。
两类引用要求核对
-/
def check_a0a93f3d2fce_7 : Rule :=
  ⟨"对在红色资源保护传承工作中作出突出贡献的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予褒扬激励"⟩
theorem rule_a0a93f3d2fce_7 (e : Evidence) :
    review check_a0a93f3d2fce_7 e = .conforms ↔ aligned check_a0a93f3d2fce_7 e :=
  aligned_iff check_a0a93f3d2fce_7 e
example : tests check_a0a93f3d2fce_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第八条（节选）　本省按照国家规定实施碳排放总量和强度控制制度。
单类引用要求核对
-/
def check_d7b78ac9e847_8 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "实施碳排放总量和强度控制制度"⟩
theorem rule_d7b78ac9e847_8 (e : Evidence) :
    review check_d7b78ac9e847_8 e = .conforms ↔ aligned check_d7b78ac9e847_8 e :=
  aligned_iff check_d7b78ac9e847_8 e
example : tests check_d7b78ac9e847_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十八条（节选）　国家对职工基本养老保险的征缴比例、个人账户记账比例和基本养老金计发标准等有新规定的，按照国家规定执行。
单类引用要求核对
-/
def check_e81b1a594a42_58 : Rule :=
  ⟨"国家对职工基本养老保险的征缴比例、个人账户记账比例和基本养老金计发标准等有新规定的，", "按照国家规定", .national, none, "执行"⟩
theorem rule_e81b1a594a42_58 (e : Evidence) :
    review check_e81b1a594a42_58 e = .conforms ↔ aligned check_e81b1a594a42_58 e :=
  aligned_iff check_e81b1a594a42_58 e
example : tests check_e81b1a594a42_58 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第七条（节选）　进出口商品，出版古籍、文学作品以及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_1bc26374fed5_7 : Rule :=
  ⟨"进出口商品，出版古籍、文学作品以及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1bc26374fed5_7 (e : Evidence) :
    review check_1bc26374fed5_7 e = .conforms ↔ aligned check_1bc26374fed5_7 e :=
  aligned_iff check_1bc26374fed5_7 e
example : tests check_1bc26374fed5_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十三条（节选）　从事出租车客运服务的驾驶人员，应当按照国家有关规定取得从业资格证，并经从业资格注册后方可从事出租车客运服务。
单类引用要求核对
-/
def check_d5b278273081_23 : Rule :=
  ⟨"从事出租车客运服务的驾驶人员，应当", "按照国家有关规定", .national, none, "取得从业资格证，并经从业资格注册后方可从事出租车客运服务"⟩
theorem rule_d5b278273081_23 (e : Evidence) :
    review check_d5b278273081_23 e = .conforms ↔ aligned check_d5b278273081_23 e :=
  aligned_iff check_d5b278273081_23 e
example : tests check_d5b278273081_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第二十二条（节选）　钱塘江河道管理范围内的水污染防治、水质监测、取退水管理、水土保持、水量调度等，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_8361e885f9b8_22 : Rule :=
  ⟨"钱塘江河道管理范围内的水污染防治、水质监测、取退水管理、水土保持、水量调度等，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_8361e885f9b8_22 (e : Evidence) :
    review check_8361e885f9b8_22 e = .conforms ↔ aligned check_8361e885f9b8_22 e :=
  aligned_iff check_8361e885f9b8_22 e
example : tests check_8361e885f9b8_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十五条（节选）　国家级非物质文化遗产的申报和评定，按照国家有关规定执行。
单类引用要求核对
-/
def check_27d97e437ab1_15 : Rule :=
  ⟨"国家级非物质文化遗产的申报和评定，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_27d97e437ab1_15 (e : Evidence) :
    review check_27d97e437ab1_15 e = .conforms ↔ aligned check_27d97e437ab1_15 e :=
  aligned_iff check_27d97e437ab1_15 e
example : tests check_27d97e437ab1_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十三条（节选）　具体办法按照国家和省有关规定执行。
两类引用要求核对
-/
def check_27d97e437ab1_33 : Rule :=
  ⟨"具体办法", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_27d97e437ab1_33 (e : Evidence) :
    review check_27d97e437ab1_33 e = .conforms ↔ aligned check_27d97e437ab1_33 e :=
  aligned_iff check_27d97e437ab1_33 e
example : tests check_27d97e437ab1_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第九条（节选）　风景名胜区设立的条件、程序、审批主体与权限，按照国家有关规定执行。
单类引用要求核对
-/
def check_5e3d94522811_9 : Rule :=
  ⟨"风景名胜区设立的条件、程序、审批主体与权限，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5e3d94522811_9 (e : Evidence) :
    review check_5e3d94522811_9 e = .conforms ↔ aligned check_5e3d94522811_9 e :=
  aligned_iff check_5e3d94522811_9 e
example : tests check_5e3d94522811_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第四十九条（节选）　风景名胜区内宗教活动场所的管理，依照国家和省有关规定执行。
两类引用要求核对
-/
def check_5e3d94522811_49 : Rule :=
  ⟨"风景名胜区内宗教活动场所的管理，", "依照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_5e3d94522811_49 (e : Evidence) :
    review check_5e3d94522811_49 e = .conforms ↔ aligned check_5e3d94522811_49 e :=
  aligned_iff check_5e3d94522811_49 e
example : tests check_5e3d94522811_49 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十二条（节选）　高新技术企业认定和复审按照国家有关规定执行。
单类引用要求核对
-/
def check_1eb9bd6134b5_12 : Rule :=
  ⟨"高新技术企业认定和复审", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1eb9bd6134b5_12 (e : Evidence) :
    review check_1eb9bd6134b5_12 e = .conforms ↔ aligned check_1eb9bd6134b5_12 e :=
  aligned_iff check_1eb9bd6134b5_12 e
example : tests check_1eb9bd6134b5_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第十三条（节选）　高新技术企业按照国家有关规定，享受税收优惠政策。
单类引用要求核对
-/
def check_1eb9bd6134b5_13 : Rule :=
  ⟨"高新技术企业", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_1eb9bd6134b5_13 (e : Evidence) :
    review check_1eb9bd6134b5_13 e = .conforms ↔ aligned check_1eb9bd6134b5_13 e :=
  aligned_iff check_1eb9bd6134b5_13 e
example : tests check_1eb9bd6134b5_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第二十六条（节选）　省人民政府和宁波市人民政府按照国家规定设立科学技术奖，对在高新技术成果转化、促进高新技术企业和产业化发展工作中作出重大贡献的单位和人员给予奖励。
单类引用要求核对
-/
def check_1eb9bd6134b5_26 : Rule :=
  ⟨"省人民政府和宁波市人民政府", "按照国家规定", .national, none, "设立科学技术奖，对在高新技术成果转化、促进高新技术企业和产业化发展工作中作出重大贡献的单位和人员给予奖励"⟩
theorem rule_1eb9bd6134b5_26 (e : Evidence) :
    review check_1eb9bd6134b5_26 e = .conforms ↔ aligned check_1eb9bd6134b5_26 e :=
  aligned_iff check_1eb9bd6134b5_26 e
example : tests check_1eb9bd6134b5_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
