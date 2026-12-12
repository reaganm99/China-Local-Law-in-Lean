import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十条（节选）　在自贸试验区按照通关便利、安全高效的原则，
并列原则分项复核
-/
def check_fa197034e485_30 : Rule :=
  ⟨"在自贸试验区", "按照", "通关便利", "安全高效", []⟩
theorem rule_fa197034e485_30 (e : Evidence) :
    review check_fa197034e485_30 e = .met ↔ confirmed check_fa197034e485_30 e :=
  met_iff check_fa197034e485_30 e
example : tests check_fa197034e485_30 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三条（节选）　不动产登记遵循严格管理、稳定连续、方便群众的原则。
多项原则分项复核
-/
def check_33d26e8efb13_3 : Rule :=
  ⟨"不动产登记", "遵循", "严格管理", "稳定连续", ["方便群众"]⟩
theorem rule_33d26e8efb13_3 (e : Evidence) :
    review check_33d26e8efb13_3 e = .met ↔ confirmed check_33d26e8efb13_3 e :=
  met_iff check_33d26e8efb13_3 e
example : tests check_33d26e8efb13_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第四条（节选）　继续教育要以科学的理论为指导，面向现代化、面向世界、面向未来，坚持按需施教、学以致用、讲求实效和创新提高的原则。
多项原则分项复核
-/
def check_3045d1dfb912_4 : Rule :=
  ⟨"继续教育要以科学的理论为指导，面向现代化、面向世界、面向未来，", "坚持", "按需施教", "学以致用", ["讲求实效和创新提高"]⟩
theorem rule_3045d1dfb912_4 (e : Evidence) :
    review check_3045d1dfb912_4 e = .met ↔ confirmed check_3045d1dfb912_4 e :=
  met_iff check_3045d1dfb912_4 e
example : tests check_3045d1dfb912_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十条（节选）　相关区人民政府和乡镇人民政府应当优化本行政区域内乡村发展布局，按照尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则，
多项原则分项复核
-/
def check_a8975c7c9aa4_50 : Rule :=
  ⟨"相关区人民政府和乡镇人民政府应当优化本行政区域内乡村发展布局，", "按照", "尊重农民意愿", "方便群众生产生活", ["保持乡村功能和特色"]⟩
theorem rule_a8975c7c9aa4_50 (e : Evidence) :
    review check_a8975c7c9aa4_50 e = .met ↔ confirmed check_a8975c7c9aa4_50 e :=
  met_iff check_a8975c7c9aa4_50 e
example : tests check_a8975c7c9aa4_50 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第三条（节选）　本市人工影响天气工作应当坚持以人为本、统一领导、科学规范、安全审慎的原则。
多项原则分项复核
-/
def check_f6cb13ad1e55_3 : Rule :=
  ⟨"本市人工影响天气工作应当", "坚持", "以人为本", "统一领导", ["科学规范", "安全审慎"]⟩
theorem rule_f6cb13ad1e55_3 (e : Evidence) :
    review check_f6cb13ad1e55_3 e = .met ↔ confirmed check_f6cb13ad1e55_3 e :=
  met_iff check_f6cb13ad1e55_3 e
example : tests check_f6cb13ad1e55_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二条（节选）　市人大常委会行使任免权，应当贯彻党的干部路线和方针，坚持任人唯贤、德才兼备、以德为先和注重实绩、群众公认的原则，
多项原则分项复核
-/
def check_989fe93b7488_2 : Rule :=
  ⟨"市人大常委会行使任免权，应当贯彻党的干部路线和方针，", "坚持", "任人唯贤", "德才兼备", ["以德为先和注重实绩", "群众公认"]⟩
theorem rule_989fe93b7488_2 (e : Evidence) :
    review check_989fe93b7488_2 e = .met ↔ confirmed check_989fe93b7488_2 e :=
  met_iff check_989fe93b7488_2 e
example : tests check_989fe93b7488_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三条（节选）　本市优化营商环境工作，应当坚持改革创新、依法依规、公开公正、廉洁高效、诚实守信、权责一致原则，
多项原则分项复核
-/
def check_f1fa9058ea0b_3 : Rule :=
  ⟨"本市优化营商环境工作，应当", "坚持", "改革创新", "依法依规", ["公开公正", "廉洁高效", "诚实守信", "权责一致"]⟩
theorem rule_f1fa9058ea0b_3 (e : Evidence) :
    review check_f1fa9058ea0b_3 e = .met ↔ confirmed check_f1fa9058ea0b_3 e :=
  met_iff check_f1fa9058ea0b_3 e
example : tests check_f1fa9058ea0b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第三条（节选）　本市会展业发展遵循市场运作、政府引导、公平竞争、行业自律的原则，
多项原则分项复核
-/
def check_cadd6af4b158_3 : Rule :=
  ⟨"本市会展业发展", "遵循", "市场运作", "政府引导", ["公平竞争", "行业自律"]⟩
theorem rule_cadd6af4b158_3 (e : Evidence) :
    review check_cadd6af4b158_3 e = .met ↔ confirmed check_cadd6af4b158_3 e :=
  met_iff check_cadd6af4b158_3 e
example : tests check_cadd6af4b158_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第七条（节选）　任何单位或者个人采集和利用数据应当遵守法律法规规定，遵循合法、正当、必要的原则，
多项原则分项复核
-/
def check_2523c83fab3b_7 : Rule :=
  ⟨"任何单位或者个人采集和利用数据应当遵守法律法规规定，", "遵循", "合法", "正当", ["必要"]⟩
theorem rule_2523c83fab3b_7 (e : Evidence) :
    review check_2523c83fab3b_7 e = .met ↔ confirmed check_2523c83fab3b_7 e :=
  met_iff check_2523c83fab3b_7 e
example : tests check_2523c83fab3b_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三条（节选）　科技成果转化活动应当遵循市场规律和科技创新规律，发挥企业的主体作用，按照自愿、互利、公平、诚信的原则，
多项原则分项复核
-/
def check_6fa23c517bf7_3 : Rule :=
  ⟨"科技成果转化活动应当遵循市场规律和科技创新规律，发挥企业的主体作用，", "按照", "自愿", "互利", ["公平", "诚信"]⟩
theorem rule_6fa23c517bf7_3 (e : Evidence) :
    review check_6fa23c517bf7_3 e = .met ↔ confirmed check_6fa23c517bf7_3 e :=
  met_iff check_6fa23c517bf7_3 e
example : tests check_6fa23c517bf7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十五条（节选）　新建、改建公路时，地下管线应当与公路同步规划、同步设计，并按照先地下、后地上的施工原则，
并列原则分项复核
-/
def check_14204e7dde11_15 : Rule :=
  ⟨"新建、改建公路时，地下管线应当与公路同步规划、同步设计，并", "按照", "先地下", "后地上的施工", []⟩
theorem rule_14204e7dde11_15 (e : Evidence) :
    review check_14204e7dde11_15 e = .met ↔ confirmed check_14204e7dde11_15 e :=
  met_iff check_14204e7dde11_15 e
example : tests check_14204e7dde11_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第三条（节选）　本市对养犬实行养犬人自律、有关部门严格管理、社会公众监督的原则。
多项原则分项复核
-/
def check_47538edad17c_3 : Rule :=
  ⟨"本市对养犬", "实行", "养犬人自律", "有关部门严格管理", ["社会公众监督"]⟩
theorem rule_47538edad17c_3 (e : Evidence) :
    review check_47538edad17c_3 e = .met ↔ confirmed check_47538edad17c_3 e :=
  met_iff check_47538edad17c_3 e
example : tests check_47538edad17c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第三条（节选）　医院安全秩序管理工作应当遵循以人为本、预防为主、综合治理、依法处置的原则。
多项原则分项复核
-/
def check_2fec6f709158_3 : Rule :=
  ⟨"医院安全秩序管理工作应当", "遵循", "以人为本", "预防为主", ["综合治理", "依法处置"]⟩
theorem rule_2fec6f709158_3 (e : Evidence) :
    review check_2fec6f709158_3 e = .met ↔ confirmed check_2fec6f709158_3 e :=
  met_iff check_2fec6f709158_3 e
example : tests check_2fec6f709158_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三十六条（节选）　本市历史文化名城、名镇、名村、街区等的传承利用应当坚持保护第一、合理利用和最小干预原则，
并列原则分项复核
-/
def check_cb0a147a2168_36 : Rule :=
  ⟨"本市历史文化名城、名镇、名村、街区等的传承利用应当", "坚持", "保护第一", "合理利用和最小干预", []⟩
theorem rule_cb0a147a2168_36 (e : Evidence) :
    review check_cb0a147a2168_36 e = .met ↔ confirmed check_cb0a147a2168_36 e :=
  met_iff check_cb0a147a2168_36 e
example : tests check_cb0a147a2168_36 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第四条（节选）　司法鉴定活动应当遵循科学、独立、客观、公正原则，
多项原则分项复核
-/
def check_ee98dc9bc782_4 : Rule :=
  ⟨"司法鉴定活动应当", "遵循", "科学", "独立", ["客观", "公正"]⟩
theorem rule_ee98dc9bc782_4 (e : Evidence) :
    review check_ee98dc9bc782_4 e = .met ↔ confirmed check_ee98dc9bc782_4 e :=
  met_iff check_ee98dc9bc782_4 e
example : tests check_ee98dc9bc782_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第三条（节选）　地方金融监督管理应当遵循积极稳妥、安全审慎的原则，
并列原则分项复核
-/
def check_c6df7d35eabf_3 : Rule :=
  ⟨"地方金融监督管理应当", "遵循", "积极稳妥", "安全审慎", []⟩
theorem rule_c6df7d35eabf_3 (e : Evidence) :
    review check_c6df7d35eabf_3 e = .met ↔ confirmed check_c6df7d35eabf_3 e :=
  met_iff check_c6df7d35eabf_3 e
example : tests check_c6df7d35eabf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第二十条（节选）　地方资产管理公司按照国家规定开展对金融企业不良资产的批量收购、处置等业务，应当遵循市场化、法治化原则，
并列原则分项复核
-/
def check_c6df7d35eabf_20 : Rule :=
  ⟨"地方资产管理公司按照国家规定开展对金融企业不良资产的批量收购、处置等业务，应当", "遵循", "市场化", "法治化", []⟩
theorem rule_c6df7d35eabf_20 (e : Evidence) :
    review check_c6df7d35eabf_20 e = .met ↔ confirmed check_c6df7d35eabf_20 e :=
  met_iff check_c6df7d35eabf_20 e
example : tests check_c6df7d35eabf_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三条（节选）　城镇排水和再生水利用工作应当坚持党的领导，坚持节水优先、空间均衡、系统治理、两手发力的治水思路，坚持以水定城、以水定地、以水定人、以水定产，遵循尊重自然、统筹规划、配套建设、保障安全、综合利用的原则。
多项原则分项复核
-/
def check_4973dc53ebc4_3 : Rule :=
  ⟨"城镇排水和再生水利用工作应当坚持党的领导，坚持节水优先、空间均衡、系统治理、两手发力的治水思路，坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "尊重自然", "统筹规划", ["配套建设", "保障安全", "综合利用"]⟩
theorem rule_4973dc53ebc4_3 (e : Evidence) :
    review check_4973dc53ebc4_3 e = .met ↔ confirmed check_4973dc53ebc4_3 e :=
  met_iff check_4973dc53ebc4_3 e
example : tests check_4973dc53ebc4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第三条（节选）　大运河文化遗产的保护、传承和利用应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持保护优先、科学规划、活态传承、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_3456a7933764_3 : Rule :=
  ⟨"大运河文化遗产的保护、传承和利用应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，", "坚持", "保护优先", "科学规划", ["活态传承", "合理利用", "分级管理"]⟩
theorem rule_3456a7933764_3 (e : Evidence) :
    review check_3456a7933764_3 e = .met ↔ confirmed check_3456a7933764_3 e :=
  met_iff check_3456a7933764_3 e
example : tests check_3456a7933764_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第三条（节选）　安全生产工作坚持党政同责、一岗双责、齐抓共管、失职追责的原则。
多项原则分项复核
-/
def check_7628bfb9f148_3 : Rule :=
  ⟨"安全生产工作", "坚持", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_7628bfb9f148_3 (e : Evidence) :
    review check_7628bfb9f148_3 e = .met ↔ confirmed check_7628bfb9f148_3 e :=
  met_iff check_7628bfb9f148_3 e
example : tests check_7628bfb9f148_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_8b3b780d39d7_3 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_8b3b780d39d7_3 (e : Evidence) :
    review check_8b3b780d39d7_3 e = .met ↔ confirmed check_8b3b780d39d7_3 e :=
  met_iff check_8b3b780d39d7_3 e
example : tests check_8b3b780d39d7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第三条（节选）　生产建设活动可能造成水土流失的，实行谁建设谁保护、谁造成水土流失谁治理的原则。
并列原则分项复核
-/
def check_7f837aac0764_3 : Rule :=
  ⟨"生产建设活动可能造成水土流失的，", "实行", "谁建设谁保护", "谁造成水土流失谁治理", []⟩
theorem rule_7f837aac0764_3 (e : Evidence) :
    review check_7f837aac0764_3 e = .met ↔ confirmed check_7f837aac0764_3 e :=
  met_iff check_7f837aac0764_3 e
example : tests check_7f837aac0764_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第三条（节选）　本市市容和环境卫生管理工作，坚持中国共产党的领导，践行人民城市理念，遵循城乡统筹、因地制宜、分级负责、共治共享、绿色低碳、智慧韧性的原则，
多项原则分项复核
-/
def check_d33e5e249ba3_3 : Rule :=
  ⟨"本市市容和环境卫生管理工作，坚持中国共产党的领导，践行人民城市理念，", "遵循", "城乡统筹", "因地制宜", ["分级负责", "共治共享", "绿色低碳", "智慧韧性"]⟩
theorem rule_d33e5e249ba3_3 (e : Evidence) :
    review check_d33e5e249ba3_3 e = .met ↔ confirmed check_d33e5e249ba3_3 e :=
  met_iff check_d33e5e249ba3_3 e
example : tests check_d33e5e249ba3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第三条（节选）　京津冀一卡通服务管理遵循统一组织、协作共享、便民利民、安全高效的基本原则。
多项原则分项复核
-/
def check_40bc20663135_3 : Rule :=
  ⟨"京津冀一卡通服务管理", "遵循", "统一组织", "协作共享", ["便民利民", "安全高效的基本"]⟩
theorem rule_40bc20663135_3 (e : Evidence) :
    review check_40bc20663135_3 e = .met ↔ confirmed check_40bc20663135_3 e :=
  met_iff check_40bc20663135_3 e
example : tests check_40bc20663135_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十四条（节选）　本市按照市场主导、多元开发的原则，
并列原则分项复核
-/
def check_5945dc7423fb_34 : Rule :=
  ⟨"本市", "按照", "市场主导", "多元开发", []⟩
theorem rule_5945dc7423fb_34 (e : Evidence) :
    review check_5945dc7423fb_34 e = .met ↔ confirmed check_5945dc7423fb_34 e :=
  met_iff check_5945dc7423fb_34 e
example : tests check_5945dc7423fb_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_a01d2347a516_3 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_a01d2347a516_3 (e : Evidence) :
    review check_a01d2347a516_3 e = .met ↔ confirmed check_a01d2347a516_3 e :=
  met_iff check_a01d2347a516_3 e
example : tests check_a01d2347a516_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四条（节选）　本市鼓励、支持公民、法人和非法人组织依法设立或者投资、经营民营经济组织，依法鼓励、支持、引导民营经济高质量发展，坚持平等对待、公平竞争、同等保护、共同发展的原则，
多项原则分项复核
-/
def check_faf73ea8e947_4 : Rule :=
  ⟨"本市鼓励、支持公民、法人和非法人组织依法设立或者投资、经营民营经济组织，依法鼓励、支持、引导民营经济高质量发展，", "坚持", "平等对待", "公平竞争", ["同等保护", "共同发展"]⟩
theorem rule_faf73ea8e947_4 (e : Evidence) :
    review check_faf73ea8e947_4 e = .met ↔ confirmed check_faf73ea8e947_4 e :=
  met_iff check_faf73ea8e947_4 e
example : tests check_faf73ea8e947_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十四条（节选）　本市在国家有关部门和海河流域管理机构的统筹指导下，遵循上蓄、中疏、下排、有效治洪的原则，
多项原则分项复核
-/
def check_1565e1b7abde_54 : Rule :=
  ⟨"本市在国家有关部门和海河流域管理机构的统筹指导下，", "遵循", "上蓄", "中疏", ["下排", "有效治洪"]⟩
theorem rule_1565e1b7abde_54 (e : Evidence) :
    review check_1565e1b7abde_54 e = .met ↔ confirmed check_1565e1b7abde_54 e :=
  met_iff check_1565e1b7abde_54 e
example : tests check_1565e1b7abde_54 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三条（节选）　本市对河道实行统一规划、综合治理、积极保护、合理利用的原则。
多项原则分项复核
-/
def check_f3f9cd133403_3 : Rule :=
  ⟨"本市对河道", "实行", "统一规划", "综合治理", ["积极保护", "合理利用"]⟩
theorem rule_f3f9cd133403_3 (e : Evidence) :
    review check_f3f9cd133403_3 e = .met ↔ confirmed check_f3f9cd133403_3 e :=
  met_iff check_f3f9cd133403_3 e
example : tests check_f3f9cd133403_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第三条（节选）　法律援助工作应当坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_8a4910fa2c92_3 : Rule :=
  ⟨"法律援助工作应当坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_8a4910fa2c92_3 (e : Evidence) :
    review check_8a4910fa2c92_3 e = .met ↔ confirmed check_8a4910fa2c92_3 e :=
  met_iff check_8a4910fa2c92_3 e
example : tests check_8a4910fa2c92_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第三条（节选）　本市燃气管理遵循安全第一、统筹规划、保障供应、规范服务、节能高效的原则。
多项原则分项复核
-/
def check_df29656f29ec_3 : Rule :=
  ⟨"本市燃气管理", "遵循", "安全第一", "统筹规划", ["保障供应", "规范服务", "节能高效"]⟩
theorem rule_df29656f29ec_3 (e : Evidence) :
    review check_df29656f29ec_3 e = .met ↔ confirmed check_df29656f29ec_3 e :=
  met_iff check_df29656f29ec_3 e
example : tests check_df29656f29ec_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第三条（节选）　本市生活垃圾管理坚持减量化、资源化和无害化的原则，
并列原则分项复核
-/
def check_97e8557f0368_3 : Rule :=
  ⟨"本市生活垃圾管理", "坚持", "减量化", "资源化和无害化", []⟩
theorem rule_97e8557f0368_3 (e : Evidence) :
    review check_97e8557f0368_3 e = .met ↔ confirmed check_97e8557f0368_3 e :=
  met_iff check_97e8557f0368_3 e
example : tests check_97e8557f0368_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第四条（节选）　管道保护工作应当坚持安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_90dd59f693af_4 : Rule :=
  ⟨"管道保护工作应当", "坚持", "安全第一", "预防为主", ["综合治理"]⟩
theorem rule_90dd59f693af_4 (e : Evidence) :
    review check_90dd59f693af_4 e = .met ↔ confirmed check_90dd59f693af_4 e :=
  met_iff check_90dd59f693af_4 e
example : tests check_90dd59f693af_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第三十二条（节选）　有关部门根据各自职责，按照管理规范、责权统一、使用便利的原则，
多项原则分项复核
-/
def check_f9fb3963a707_32 : Rule :=
  ⟨"有关部门根据各自职责，", "按照", "管理规范", "责权统一", ["使用便利"]⟩
theorem rule_f9fb3963a707_32 (e : Evidence) :
    review check_f9fb3963a707_32 e = .met ↔ confirmed check_f9fb3963a707_32 e :=
  met_iff check_f9fb3963a707_32 e
example : tests check_f9fb3963a707_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第六十四条（节选）　本市健全有利于创新的科学技术评价制度，按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_31d3ab42cd18_64 : Rule :=
  ⟨"本市健全有利于创新的科学技术评价制度，", "按照", "公开", "公平", ["公正"]⟩
theorem rule_31d3ab42cd18_64 (e : Evidence) :
    review check_31d3ab42cd18_64 e = .met ↔ confirmed check_31d3ab42cd18_64 e :=
  met_iff check_31d3ab42cd18_64 e
example : tests check_31d3ab42cd18_64 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第三十五条（节选）　地方政府粮食储备的轮换应当坚持公开、公平、公正原则，
多项原则分项复核
-/
def check_23a30bbbffe6_35 : Rule :=
  ⟨"地方政府粮食储备的轮换应当", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_23a30bbbffe6_35 (e : Evidence) :
    review check_23a30bbbffe6_35 e = .met ↔ confirmed check_23a30bbbffe6_35 e :=
  met_iff check_23a30bbbffe6_35 e
example : tests check_23a30bbbffe6_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三条（节选）　红色资源的保护与传承实行党委领导、政府负责、部门协同、社会参与的工作机制，遵循科学认定、依法保护、合理利用、赓续传承的原则，
多项原则分项复核
-/
def check_73ae437a02ae_3 : Rule :=
  ⟨"红色资源的保护与传承实行党委领导、政府负责、部门协同、社会参与的工作机制，", "遵循", "科学认定", "依法保护", ["合理利用", "赓续传承"]⟩
theorem rule_73ae437a02ae_3 (e : Evidence) :
    review check_73ae437a02ae_3 e = .met ↔ confirmed check_73ae437a02ae_3 e :=
  met_iff check_73ae437a02ae_3 e
example : tests check_73ae437a02ae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二条（节选）　本市贯彻落实新发展理念，坚持节水优先的方针，实行政府引导、市场调节、公众参与的节约用水机制，遵循统筹规划、总量控制、优化配置、全程管理、因地制宜、注重效率的原则，
多项原则分项复核
-/
def check_4d01c3ceb63c_2 : Rule :=
  ⟨"本市贯彻落实新发展理念，坚持节水优先的方针，实行政府引导、市场调节、公众参与的节约用水机制，", "遵循", "统筹规划", "总量控制", ["优化配置", "全程管理", "因地制宜", "注重效率"]⟩
theorem rule_4d01c3ceb63c_2 (e : Evidence) :
    review check_4d01c3ceb63c_2 e = .met ↔ confirmed check_4d01c3ceb63c_2 e :=
  met_iff check_4d01c3ceb63c_2 e
example : tests check_4d01c3ceb63c_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第三条（节选）　轨道交通运营安全管理应当坚持以人为本、安全第一、统筹协调、预防为主、综合治理的原则。
多项原则分项复核
-/
def check_c1d7edb43805_3 : Rule :=
  ⟨"轨道交通运营安全管理应当", "坚持", "以人为本", "安全第一", ["统筹协调", "预防为主", "综合治理"]⟩
theorem rule_c1d7edb43805_3 (e : Evidence) :
    review check_c1d7edb43805_3 e = .met ↔ confirmed check_c1d7edb43805_3 e :=
  met_iff check_c1d7edb43805_3 e
example : tests check_c1d7edb43805_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三条（节选）　本市道路交通安全工作，应当遵循安全第一、预防为主、依法治理、便利群众的原则，
多项原则分项复核
-/
def check_a97898b6f428_3 : Rule :=
  ⟨"本市道路交通安全工作，应当", "遵循", "安全第一", "预防为主", ["依法治理", "便利群众"]⟩
theorem rule_a97898b6f428_3 (e : Evidence) :
    review check_a97898b6f428_3 e = .met ↔ confirmed check_a97898b6f428_3 e :=
  met_iff check_a97898b6f428_3 e
example : tests check_a97898b6f428_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第三条（节选）　道路运输管理应当坚持中国共产党的领导，遵循公平、公正、公开、安全、高效、便民的原则，
多项原则分项复核
-/
def check_b31ded5f9ff3_3 : Rule :=
  ⟨"道路运输管理应当坚持中国共产党的领导，", "遵循", "公平", "公正", ["公开", "安全", "高效", "便民"]⟩
theorem rule_b31ded5f9ff3_3 (e : Evidence) :
    review check_b31ded5f9ff3_3 e = .met ↔ confirmed check_b31ded5f9ff3_3 e :=
  met_iff check_b31ded5f9ff3_3 e
example : tests check_b31ded5f9ff3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三条（节选）　本市野生动物保护工作遵循保护优先、规范利用、严格监管、社会共治的原则，
多项原则分项复核
-/
def check_898ca07b41fa_3 : Rule :=
  ⟨"本市野生动物保护工作", "遵循", "保护优先", "规范利用", ["严格监管", "社会共治"]⟩
theorem rule_898ca07b41fa_3 (e : Evidence) :
    review check_898ca07b41fa_3 e = .met ↔ confirmed check_898ca07b41fa_3 e :=
  met_iff check_898ca07b41fa_3 e
example : tests check_898ca07b41fa_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第三条（节选）　长城保护坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循科学规划、原状保护的原则，
并列原则分项复核
-/
def check_64f87b800f49_3 : Rule :=
  ⟨"长城保护坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "科学规划", "原状保护", []⟩
theorem rule_64f87b800f49_3 (e : Evidence) :
    review check_64f87b800f49_3 e = .met ↔ confirmed check_64f87b800f49_3 e :=
  met_iff check_64f87b800f49_3 e
example : tests check_64f87b800f49_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三条（节选）　防洪抗旱工作坚持以人为本、科学防治、全面规划、统筹兼顾、团结协作和局部利益服从全局利益的原则。
多项原则分项复核
-/
def check_9a1738c56eb8_3 : Rule :=
  ⟨"防洪抗旱工作", "坚持", "以人为本", "科学防治", ["全面规划", "统筹兼顾", "团结协作和局部利益服从全局利益"]⟩
theorem rule_9a1738c56eb8_3 (e : Evidence) :
    review check_9a1738c56eb8_3 e = .met ↔ confirmed check_9a1738c56eb8_3 e :=
  met_iff check_9a1738c56eb8_3 e
example : tests check_9a1738c56eb8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第七条（节选）　滨海新区应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_3cc4e70e5bb8_7 : Rule :=
  ⟨"滨海新区应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_3cc4e70e5bb8_7 (e : Evidence) :
    review check_3cc4e70e5bb8_7 e = .met ↔ confirmed check_3cc4e70e5bb8_7 e :=
  met_iff check_3cc4e70e5bb8_7 e
example : tests check_3cc4e70e5bb8_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
