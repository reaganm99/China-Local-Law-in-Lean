import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十二条（节选）　海南热带雨林国家公园内的单位、个人以及进入海南热带雨林国家公园的人员，应当遵守法律法规、国家公园保护和管理的规章制度，
规定要求核对
-/
def check_498efbd5e64d_22 : Rule := ⟨.provisions, "海南热带雨林国家公园内的单位、个人以及进入海南热带雨林国家公园的人员，", "遵守", "法律法规、国家公园保护和管理的规章制度", []⟩
theorem rule_498efbd5e64d_22 (e : Evidence) :
    review check_498efbd5e64d_22 e = .unmet ↔ gap check_498efbd5e64d_22 e :=
  gap_iff check_498efbd5e64d_22 e
example : tests check_498efbd5e64d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十五条（节选）　未制定国家标准、行业标准的产品，必须符合保障人体健康和人身、财产安全的要求；
规定要求核对
-/
def check_817c99c75cae_15 : Rule := ⟨.provisions, "未制定国家标准、行业标准的产品，", "符合", "保障人体健康和人身、财产安全的要求", []⟩
theorem rule_817c99c75cae_15 (e : Evidence) :
    review check_817c99c75cae_15 e = .unmet ↔ gap check_817c99c75cae_15 e :=
  gap_iff check_817c99c75cae_15 e
example : tests check_817c99c75cae_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第六条（节选）　公路规划和建设应当坚持节约集约用地、保护环境的原则，
并列原则核对
-/
def check_d41770e9370c_6 : Rule := ⟨.principles, "公路规划和建设", "坚持", "节约集约用地", ["保护环境"]⟩
theorem rule_d41770e9370c_6 (e : Evidence) :
    review check_d41770e9370c_6 e = .unmet ↔ gap check_d41770e9370c_6 e :=
  gap_iff check_d41770e9370c_6 e
example : tests check_d41770e9370c_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第七条（节选）　本省公路规划应当符合国民经济和社会发展规划，
规划方案核对
-/
def check_d41770e9370c_7 : Rule := ⟨.planning, "本省公路规划", "符合", "国民经济和社会发展规划", []⟩
theorem rule_d41770e9370c_7 (e : Evidence) :
    review check_d41770e9370c_7 e = .unmet ↔ gap check_d41770e9370c_7 e :=
  gap_iff check_d41770e9370c_7 e
example : tests check_d41770e9370c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十五条（节选）　新建公路地下空间的开发、利用以及电力、通信等基础设施管线的铺设，应当遵循统筹安排、综合开发、合理利用的原则，
并列原则核对
-/
def check_d41770e9370c_15 : Rule := ⟨.principles, "新建公路地下空间的开发、利用以及电力、通信等基础设施管线的铺设，", "遵循", "统筹安排", ["综合开发", "合理利用"]⟩
theorem rule_d41770e9370c_15 (e : Evidence) :
    review check_d41770e9370c_15 e = .unmet ↔ gap check_d41770e9370c_15 e :=
  gap_iff check_d41770e9370c_15 e
example : tests check_d41770e9370c_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十九条（节选）　新建省道、县道、乡道应当符合技术等级和通行安全要求。
规定要求核对
-/
def check_d41770e9370c_19 : Rule := ⟨.provisions, "新建省道、县道、乡道", "符合", "技术等级和通行安全要求", []⟩
theorem rule_d41770e9370c_19 (e : Evidence) :
    review check_d41770e9370c_19 e = .unmet ↔ gap check_d41770e9370c_19 e :=
  gap_iff check_d41770e9370c_19 e
example : tests check_d41770e9370c_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第三条（节选）　城乡供水应当遵循城乡统筹、安全卫生、节约用水和优先保障生活用水的原则，
并列原则核对
-/
def check_f50b929bac03_3 : Rule := ⟨.principles, "城乡供水", "遵循", "城乡统筹", ["安全卫生", "节约用水和优先保障生活用水"]⟩
theorem rule_f50b929bac03_3 (e : Evidence) :
    review check_f50b929bac03_3 e = .unmet ↔ gap check_f50b929bac03_3 e :=
  gap_iff check_f50b929bac03_3 e
example : tests check_f50b929bac03_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第九条（节选）　城市建筑物、构筑物以及环境卫生、园林绿化、广告标志等公共设施应当符合相关规划和城乡容貌标准，
标准规范核对
-/
def check_062b51c15ee9_9 : Rule := ⟨.technical, "城市建筑物、构筑物以及环境卫生、园林绿化、广告标志等公共设施", "符合", "相关规划和城乡容貌标准", []⟩
theorem rule_062b51c15ee9_9 (e : Evidence) :
    review check_062b51c15ee9_9 e = .unmet ↔ gap check_062b51c15ee9_9 e :=
  gap_iff check_062b51c15ee9_9 e
example : tests check_062b51c15ee9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第五条（节选）　园林绿化应当坚持生态、景观、文化统一协调和节约资源的原则，
并列原则核对
-/
def check_aeadc4615c3a_5 : Rule := ⟨.principles, "园林绿化", "坚持", "生态", ["景观", "文化统一协调和节约资源"]⟩
theorem rule_aeadc4615c3a_5 (e : Evidence) :
    review check_aeadc4615c3a_5 e = .unmet ↔ gap check_aeadc4615c3a_5 e :=
  gap_iff check_aeadc4615c3a_5 e
example : tests check_aeadc4615c3a_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三条（节选）　大数据开发应用应当坚持全省统筹、依法管理、市场主导、创新引领、共享开放、保障安全的原则。
并列原则核对
-/
def check_9693e8ff41f2_3 : Rule := ⟨.principles, "大数据开发应用", "坚持", "全省统筹", ["依法管理", "市场主导", "创新引领", "共享开放", "保障安全"]⟩
theorem rule_9693e8ff41f2_3 (e : Evidence) :
    review check_9693e8ff41f2_3 e = .unmet ↔ gap check_9693e8ff41f2_3 e :=
  gap_iff check_9693e8ff41f2_3 e
example : tests check_9693e8ff41f2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第三条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，
规定要求核对
-/
def check_01f12d90b26e_3 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所和信教公民", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_01f12d90b26e_3 (e : Evidence) :
    review check_01f12d90b26e_3 e = .unmet ↔ gap check_01f12d90b26e_3 e :=
  gap_iff check_01f12d90b26e_3 e
example : tests check_01f12d90b26e_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十六条（节选）　普通话水平测试应当执行国家统一的普通话水平测试管理规定、测试大纲和等级标准。
标准规范核对
-/
def check_93a2bf78f879_16 : Rule := ⟨.technical, "普通话水平测试", "执行", "国家统一的普通话水平测试管理规定、测试大纲和等级标准", []⟩
theorem rule_93a2bf78f879_16 (e : Evidence) :
    review check_93a2bf78f879_16 e = .unmet ↔ gap check_93a2bf78f879_16 e :=
  gap_iff check_93a2bf78f879_16 e
example : tests check_93a2bf78f879_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第三条（节选）　基金会财产的使用和管理应当符合国家有关规定，
规定要求核对
-/
def check_557cbf929148_3 : Rule := ⟨.provisions, "基金会财产的使用和管理", "符合", "国家有关规定", []⟩
theorem rule_557cbf929148_3 (e : Evidence) :
    review check_557cbf929148_3 e = .unmet ↔ gap check_557cbf929148_3 e :=
  gap_iff check_557cbf929148_3 e
example : tests check_557cbf929148_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十一条（节选）　开办托育机构应当符合国家规定的卫生标准和安全标准，
标准规范核对
-/
def check_f3c812443516_21 : Rule := ⟨.technical, "开办托育机构", "符合", "国家规定的卫生标准和安全标准", []⟩
theorem rule_f3c812443516_21 (e : Evidence) :
    review check_f3c812443516_21 e = .unmet ↔ gap check_f3c812443516_21 e :=
  gap_iff check_f3c812443516_21 e
example : tests check_f3c812443516_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第三十条（节选）　从事水土保持方案编制、监测、监理、技术评估的技术服务单位，应当遵守国家有关法律法规、标准、规范，
规定要求核对
-/
def check_1a0fea2e80a9_30 : Rule := ⟨.provisions, "从事水土保持方案编制、监测、监理、技术评估的技术服务单位，", "遵守", "国家有关法律法规、标准、规范", []⟩
theorem rule_1a0fea2e80a9_30 (e : Evidence) :
    review check_1a0fea2e80a9_30 e = .unmet ↔ gap check_1a0fea2e80a9_30 e :=
  gap_iff check_1a0fea2e80a9_30 e
example : tests check_1a0fea2e80a9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第四条（节选）　少数民族文化的保护与开发，应当遵守法律、法规的规定，
规定要求核对
-/
def check_a301548b3d4d_4 : Rule := ⟨.provisions, "少数民族文化的保护与开发，", "遵守", "法律、法规的规定", []⟩
theorem rule_a301548b3d4d_4 (e : Evidence) :
    review check_a301548b3d4d_4 e = .unmet ↔ gap check_a301548b3d4d_4 e :=
  gap_iff check_a301548b3d4d_4 e
example : tests check_a301548b3d4d_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十三条（节选）　基金会财产的使用和管理应当符合国家有关规定，
规定要求核对
-/
def check_6f1dcee04ca7_23 : Rule := ⟨.provisions, "基金会财产的使用和管理", "符合", "国家有关规定", []⟩
theorem rule_6f1dcee04ca7_23 (e : Evidence) :
    review check_6f1dcee04ca7_23 e = .unmet ↔ gap check_6f1dcee04ca7_23 e :=
  gap_iff check_6f1dcee04ca7_23 e
example : tests check_6f1dcee04ca7_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第四条（节选）　政府非税收入管理应当遵循依法、公开、高效和便民的原则。
并列原则核对
-/
def check_0c926f0b3f59_4 : Rule := ⟨.principles, "政府非税收入管理", "遵循", "依法", ["公开", "高效和便民"]⟩
theorem rule_0c926f0b3f59_4 (e : Evidence) :
    review check_0c926f0b3f59_4 e = .unmet ↔ gap check_0c926f0b3f59_4 e :=
  gap_iff check_0c926f0b3f59_4 e
example : tests check_0c926f0b3f59_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第三条（节选）　文明行为促进工作应当坚持个人自律、社会共治、奖惩结合、统筹推进的原则，
并列原则核对
-/
def check_d75aef215379_3 : Rule := ⟨.principles, "文明行为促进工作", "坚持", "个人自律", ["社会共治", "奖惩结合", "统筹推进"]⟩
theorem rule_d75aef215379_3 (e : Evidence) :
    review check_d75aef215379_3 e = .unmet ↔ gap check_d75aef215379_3 e :=
  gap_iff check_d75aef215379_3 e
example : tests check_d75aef215379_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十九条（节选）　文物收藏单位的文物库房和保护设施应当符合国家规范标准，
标准规范核对
-/
def check_de2f62edfbfe_19 : Rule := ⟨.technical, "文物收藏单位的文物库房和保护设施", "符合", "国家规范标准", []⟩
theorem rule_de2f62edfbfe_19 (e : Evidence) :
    review check_de2f62edfbfe_19 e = .unmet ↔ gap check_de2f62edfbfe_19 e :=
  gap_iff check_de2f62edfbfe_19 e
example : tests check_de2f62edfbfe_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第八条（节选）　新建、改建、扩建旅游景区及其配套设施，应当符合省和所在地市、县、自治县的总体规划、旅游发展规划以及旅游景区开发专项规划，
规划方案核对
-/
def check_1b2cdf90fd3b_8 : Rule := ⟨.planning, "新建、改建、扩建旅游景区及其配套设施，", "符合", "省和所在地市、县、自治县的总体规划、旅游发展规划以及旅游景区开发专项规划", []⟩
theorem rule_1b2cdf90fd3b_8 (e : Evidence) :
    review check_1b2cdf90fd3b_8 e = .unmet ↔ gap check_1b2cdf90fd3b_8 e :=
  gap_iff check_1b2cdf90fd3b_8 e
example : tests check_1b2cdf90fd3b_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第九条（节选）　无线电行业协会和依法设立从事无线电检测、技术咨询、培训等业务的技术服务机构应当遵守法律、法规规定，
规定要求核对
-/
def check_f42452526143_9 : Rule := ⟨.provisions, "无线电行业协会和依法设立从事无线电检测、技术咨询、培训等业务的技术服务机构", "遵守", "法律、法规规定", []⟩
theorem rule_f42452526143_9 (e : Evidence) :
    review check_f42452526143_9 e = .unmet ↔ gap check_f42452526143_9 e :=
  gap_iff check_f42452526143_9 e
example : tests check_f42452526143_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十六条（节选）　工业、科学、医疗设备、电气化运输系统、高压电力线、信息技术设备、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，应当符合国家强制性标准、行业标准和无线电管理有关规定，
规定要求核对
-/
def check_f42452526143_36 : Rule := ⟨.provisions, "工业、科学、医疗设备、电气化运输系统、高压电力线、信息技术设备、机动车（船）点火装置以及其他电器装置产生的无线电波辐射，", "符合", "国家强制性标准、行业标准和无线电管理有关规定", []⟩
theorem rule_f42452526143_36 (e : Evidence) :
    review check_f42452526143_36 e = .unmet ↔ gap check_f42452526143_36 e :=
  gap_iff check_f42452526143_36 e
example : tests check_f42452526143_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第九条（节选）　新建、改建、扩建的道路、公共建筑、公共交通设施、居住区等以及城镇的居住建筑应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_a5a87b670d7f_9 : Rule := ⟨.technical, "新建、改建、扩建的道路、公共建筑、公共交通设施、居住区等以及城镇的居住建筑", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_a5a87b670d7f_9 (e : Evidence) :
    review check_a5a87b670d7f_9 e = .unmet ↔ gap check_a5a87b670d7f_9 e :=
  gap_iff check_a5a87b670d7f_9 e
example : tests check_a5a87b670d7f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十四条（节选）　在松涛水库管理和保护范围内，土地和林地的利用应当符合松涛水库生态环境保护规划，
规划方案核对
-/
def check_112288aac7f6_14 : Rule := ⟨.planning, "在松涛水库管理和保护范围内，土地和林地的利用", "符合", "松涛水库生态环境保护规划", []⟩
theorem rule_112288aac7f6_14 (e : Evidence) :
    review check_112288aac7f6_14 e = .unmet ↔ gap check_112288aac7f6_14 e :=
  gap_iff check_112288aac7f6_14 e
example : tests check_112288aac7f6_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十四条（节选）　船舶的污水排放应当符合船舶污染物排放标准。
标准规范核对
-/
def check_112288aac7f6_24 : Rule := ⟨.technical, "船舶的污水排放", "符合", "船舶污染物排放标准", []⟩
theorem rule_112288aac7f6_24 (e : Evidence) :
    review check_112288aac7f6_24 e = .unmet ↔ gap check_112288aac7f6_24 e :=
  gap_iff check_112288aac7f6_24 e
example : tests check_112288aac7f6_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十五条（节选）　在松涛水库从事各种生产、生活活动应当遵守水库安全管理规定，
规定要求核对
-/
def check_112288aac7f6_25 : Rule := ⟨.provisions, "在松涛水库从事各种生产、生活活动", "遵守", "水库安全管理规定", []⟩
theorem rule_112288aac7f6_25 (e : Evidence) :
    review check_112288aac7f6_25 e = .unmet ↔ gap check_112288aac7f6_25 e :=
  gap_iff check_112288aac7f6_25 e
example : tests check_112288aac7f6_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十八条（节选）　单位和个人公布其所有的档案应当遵守国家有关规定，
规定要求核对
-/
def check_68bc4ca3ed03_18 : Rule := ⟨.provisions, "单位和个人公布其所有的档案", "遵守", "国家有关规定", []⟩
theorem rule_68bc4ca3ed03_18 (e : Evidence) :
    review check_68bc4ca3ed03_18 e = .unmet ↔ gap check_68bc4ca3ed03_18 e :=
  gap_iff check_68bc4ca3ed03_18 e
example : tests check_68bc4ca3ed03_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十六条（节选）　建（构）筑物的建设应当符合国家规定的抗风标准。
标准规范核对
-/
def check_8dff7c4621df_16 : Rule := ⟨.technical, "建（构）筑物的建设", "符合", "国家规定的抗风标准", []⟩
theorem rule_8dff7c4621df_16 (e : Evidence) :
    review check_8dff7c4621df_16 e = .unmet ↔ gap check_8dff7c4621df_16 e :=
  gap_iff check_8dff7c4621df_16 e
example : tests check_8dff7c4621df_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十三条（节选）　船舶排放含油污水、生活污水，应当符合船舶污染物排放标准。
标准规范核对
-/
def check_92329498e39f_33 : Rule := ⟨.technical, "船舶排放含油污水、生活污水，", "符合", "船舶污染物排放标准", []⟩
theorem rule_92329498e39f_33 (e : Evidence) :
    review check_92329498e39f_33 e = .unmet ↔ gap check_92329498e39f_33 e :=
  gap_iff check_92329498e39f_33 e
example : tests check_92329498e39f_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第七条（节选）　从事旅游观光、休闲渔业等经营性活动的船舶应当符合相关行业管理规定，
规定要求核对
-/
def check_86af813c2d78_7 : Rule := ⟨.provisions, "从事旅游观光、休闲渔业等经营性活动的船舶", "符合", "相关行业管理规定", []⟩
theorem rule_86af813c2d78_7 (e : Evidence) :
    review check_86af813c2d78_7 e = .unmet ↔ gap check_86af813c2d78_7 e :=
  gap_iff check_86af813c2d78_7 e
example : tests check_86af813c2d78_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十七条（节选）　经保护区主管部门批准在海洋自然保护区范围内从事资源开发利用活动的单位和个人，应当遵守保护区的有关管理规定，
规定要求核对
-/
def check_cf28889c0d39_17 : Rule := ⟨.provisions, "经保护区主管部门批准在海洋自然保护区范围内从事资源开发利用活动的单位和个人，", "遵守", "保护区的有关管理规定", []⟩
theorem rule_cf28889c0d39_17 (e : Evidence) :
    review check_cf28889c0d39_17 e = .unmet ↔ gap check_cf28889c0d39_17 e :=
  gap_iff check_cf28889c0d39_17 e
example : tests check_cf28889c0d39_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十六条（节选）　入海排污口的设置，应当执行国家和本省有关规定。
规定要求核对
-/
def check_cf28889c0d39_26 : Rule := ⟨.provisions, "入海排污口的设置，", "执行", "国家和本省有关规定", []⟩
theorem rule_cf28889c0d39_26 (e : Evidence) :
    review check_cf28889c0d39_26 e = .unmet ↔ gap check_cf28889c0d39_26 e :=
  gap_iff check_cf28889c0d39_26 e
example : tests check_cf28889c0d39_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第三条（节选）　行政检查应当遵循职权法定、程序规范、合理适当、公正文明、包容审慎的原则，
并列原则核对
-/
def check_ea681ae97780_3 : Rule := ⟨.principles, "行政检查", "遵循", "职权法定", ["程序规范", "合理适当", "公正文明", "包容审慎"]⟩
theorem rule_ea681ae97780_3 (e : Evidence) :
    review check_ea681ae97780_3 e = .unmet ↔ gap check_ea681ae97780_3 e :=
  gap_iff check_ea681ae97780_3 e
example : tests check_ea681ae97780_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十七条（节选）　在本省生产、销售、使用灭除病媒生物的药械，应当符合国家和本省的有关标准和规定。
规定要求核对
-/
def check_1e8dbf9f5a46_27 : Rule := ⟨.provisions, "在本省生产、销售、使用灭除病媒生物的药械，", "符合", "国家和本省的有关标准和规定", []⟩
theorem rule_1e8dbf9f5a46_27 (e : Evidence) :
    review check_1e8dbf9f5a46_27 e = .unmet ↔ gap check_1e8dbf9f5a46_27 e :=
  gap_iff check_1e8dbf9f5a46_27 e
example : tests check_1e8dbf9f5a46_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第三条（节选）　生态保护红线的划定和管理，应当遵循科学划定、保护优先、功能稳定、刚性控制、分类管控的原则。
并列原则核对
-/
def check_5b94af03ea2b_3 : Rule := ⟨.principles, "生态保护红线的划定和管理，", "遵循", "科学划定", ["保护优先", "功能稳定", "刚性控制", "分类管控"]⟩
theorem rule_5b94af03ea2b_3 (e : Evidence) :
    review check_5b94af03ea2b_3 e = .unmet ↔ gap check_5b94af03ea2b_3 e :=
  gap_iff check_5b94af03ea2b_3 e
example : tests check_5b94af03ea2b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十四条（节选）　生产、销售的生态环境监测设备应当符合法律法规和国家有关标准。
标准规范核对
-/
def check_764739cdae21_14 : Rule := ⟨.technical, "生产、销售的生态环境监测设备", "符合", "法律法规和国家有关标准", []⟩
theorem rule_764739cdae21_14 (e : Evidence) :
    review check_764739cdae21_14 e = .unmet ↔ gap check_764739cdae21_14 e :=
  gap_iff check_764739cdae21_14 e
example : tests check_764739cdae21_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第六条（节选）　电信设施的建设应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_9cae984094d0_6 : Rule := ⟨.provisions, "电信设施的建设", "遵守", "有关法律、法规的规定", []⟩
theorem rule_9cae984094d0_6 (e : Evidence) :
    review check_9cae984094d0_6 e = .unmet ↔ gap check_9cae984094d0_6 e :=
  gap_iff check_9cae984094d0_6 e
example : tests check_9cae984094d0_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十四条（节选）　移动通信基站的电磁辐射应当符合国家防护标准。
标准规范核对
-/
def check_9cae984094d0_14 : Rule := ⟨.technical, "移动通信基站的电磁辐射", "符合", "国家防护标准", []⟩
theorem rule_9cae984094d0_14 (e : Evidence) :
    review check_9cae984094d0_14 e = .unmet ↔ gap check_9cae984094d0_14 e :=
  gap_iff check_9cae984094d0_14 e
example : tests check_9cae984094d0_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四条（节选）　矿产资源勘查开采应当遵循统一规划、分类管理、环境优先、合理布局、有序开发、综合利用的原则，
并列原则核对
-/
def check_06c0be1e6aae_4 : Rule := ⟨.principles, "矿产资源勘查开采", "遵循", "统一规划", ["分类管理", "环境优先", "合理布局", "有序开发", "综合利用"]⟩
theorem rule_06c0be1e6aae_4 (e : Evidence) :
    review check_06c0be1e6aae_4 e = .unmet ↔ gap check_06c0be1e6aae_4 e :=
  gap_iff check_06c0be1e6aae_4 e
example : tests check_06c0be1e6aae_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十条（节选）　勘查、开采矿产资源应当符合环境保护法律、法规的规定，
规定要求核对
-/
def check_06c0be1e6aae_10 : Rule := ⟨.provisions, "勘查、开采矿产资源", "符合", "环境保护法律、法规的规定", []⟩
theorem rule_06c0be1e6aae_10 (e : Evidence) :
    review check_06c0be1e6aae_10 e = .unmet ↔ gap check_06c0be1e6aae_10 e :=
  gap_iff check_06c0be1e6aae_10 e
example : tests check_06c0be1e6aae_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第五十六条（节选）　矿山地质环境保护与土地复垦方案应当符合国家和本省有关技术规范要求。
规定要求核对
-/
def check_06c0be1e6aae_56 : Rule := ⟨.provisions, "矿山地质环境保护与土地复垦方案", "符合", "国家和本省有关技术规范要求", []⟩
theorem rule_06c0be1e6aae_56 (e : Evidence) :
    review check_06c0be1e6aae_56 e = .unmet ↔ gap check_06c0be1e6aae_56 e :=
  gap_iff check_06c0be1e6aae_56 e
example : tests check_06c0be1e6aae_56 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第三条（节选）　社会保障卡一卡通服务管理应当遵循统一组织、强化协作、整合资源、高效便民、保障安全的原则。
并列原则核对
-/
def check_9df6b84a995e_3 : Rule := ⟨.principles, "社会保障卡一卡通服务管理", "遵循", "统一组织", ["强化协作", "整合资源", "高效便民", "保障安全"]⟩
theorem rule_9df6b84a995e_3 (e : Evidence) :
    review check_9df6b84a995e_3 e = .unmet ↔ gap check_9df6b84a995e_3 e :=
  gap_iff check_9df6b84a995e_3 e
example : tests check_9df6b84a995e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十四条（节选）　燃油供应单位供应的燃油和船舶使用的燃油，应当符合国家和本省规定的质量标准。
标准规范核对
-/
def check_3ea86ae5dc84_24 : Rule := ⟨.technical, "燃油供应单位供应的燃油和船舶使用的燃油，", "符合", "国家和本省规定的质量标准", []⟩
theorem rule_3ea86ae5dc84_24 (e : Evidence) :
    review check_3ea86ae5dc84_24 e = .unmet ↔ gap check_3ea86ae5dc84_24 e :=
  gap_iff check_3ea86ae5dc84_24 e
example : tests check_3ea86ae5dc84_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十三条（节选）　计量检定应当坚持就地就近、方便用户的原则。
并列原则核对
-/
def check_80853f44d315_13 : Rule := ⟨.principles, "计量检定", "坚持", "就地就近", ["方便用户"]⟩
theorem rule_80853f44d315_13 (e : Evidence) :
    review check_80853f44d315_13 e = .unmet ↔ gap check_80853f44d315_13 e :=
  gap_iff check_80853f44d315_13 e
example : tests check_80853f44d315_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十九条（节选）　经营国际客船、国际散装液体危险品船运输业务，应当符合国家有关法律法规规定，
规定要求核对
-/
def check_b4a055744cc3_29 : Rule := ⟨.provisions, "经营国际客船、国际散装液体危险品船运输业务，", "符合", "国家有关法律法规规定", []⟩
theorem rule_b4a055744cc3_29 (e : Evidence) :
    review check_b4a055744cc3_29 e = .unmet ↔ gap check_b4a055744cc3_29 e :=
  gap_iff check_b4a055744cc3_29 e
example : tests check_b4a055744cc3_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
