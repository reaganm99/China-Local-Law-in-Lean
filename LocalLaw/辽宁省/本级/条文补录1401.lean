import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第十六条（节选）　沿海经济带的各市人民政府及重点区域管理委员会应当遵循廉洁、高效、勤政的原则，
并列原则核对
-/
def check_0021bdbda01c_16 : Rule := ⟨.principles, "沿海经济带的各市人民政府及重点区域管理委员会", "遵循", "廉洁", ["高效", "勤政"]⟩
theorem rule_0021bdbda01c_16 (e : Evidence) :
    review check_0021bdbda01c_16 e = .unmet ↔ gap check_0021bdbda01c_16 e :=
  gap_iff check_0021bdbda01c_16 e
example : tests check_0021bdbda01c_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第四条（节选）　工程运行管理应当遵循统筹兼顾、保障重点、有偿配水、分类供水、优水优用、节水为先、安全高效的原则，
并列原则核对
-/
def check_16a55e2d1ea0_4 : Rule := ⟨.principles, "工程运行管理", "遵循", "统筹兼顾", ["保障重点", "有偿配水", "分类供水", "优水优用", "节水为先", "安全高效"]⟩
theorem rule_16a55e2d1ea0_4 (e : Evidence) :
    review check_16a55e2d1ea0_4 e = .unmet ↔ gap check_16a55e2d1ea0_4 e :=
  gap_iff check_16a55e2d1ea0_4 e
example : tests check_16a55e2d1ea0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第十三条（节选）　建设标准化九年一贯制（寄宿制）学校应当符合省级标准。
标准规范核对
-/
def check_97cce4475a5f_13 : Rule := ⟨.technical, "建设标准化九年一贯制（寄宿制）学校", "符合", "省级标准", []⟩
theorem rule_97cce4475a5f_13 (e : Evidence) :
    review check_97cce4475a5f_13 e = .unmet ↔ gap check_97cce4475a5f_13 e :=
  gap_iff check_97cce4475a5f_13 e
example : tests check_97cce4475a5f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十一条（节选）　举办大型现场招聘会，应当遵守法律、法规和国家有关规定。
规定要求核对
-/
def check_7dddee3249dd_31 : Rule := ⟨.provisions, "举办大型现场招聘会，", "遵守", "法律、法规和国家有关规定", []⟩
theorem rule_7dddee3249dd_31 (e : Evidence) :
    review check_7dddee3249dd_31 e = .unmet ↔ gap check_7dddee3249dd_31 e :=
  gap_iff check_7dddee3249dd_31 e
example : tests check_7dddee3249dd_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十七条（节选）　实行企（厂）务公开应当遵守法律、法规的规定，
规定要求核对
-/
def check_4b53a8c74d37_17 : Rule := ⟨.provisions, "实行企（厂）务公开", "遵守", "法律、法规的规定", []⟩
theorem rule_4b53a8c74d37_17 (e : Evidence) :
    review check_4b53a8c74d37_17 e = .unmet ↔ gap check_4b53a8c74d37_17 e :=
  gap_iff check_4b53a8c74d37_17 e
example : tests check_4b53a8c74d37_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第六条（节选）　公路建设用地规划应当符合土地利用总体规划，
规划方案核对
-/
def check_fd7c93069473_6 : Rule := ⟨.planning, "公路建设用地规划", "符合", "土地利用总体规划", []⟩
theorem rule_fd7c93069473_6 (e : Evidence) :
    review check_fd7c93069473_6 e = .unmet ↔ gap check_fd7c93069473_6 e :=
  gap_iff check_fd7c93069473_6 e
example : tests check_fd7c93069473_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第十二条（节选）　新建公路应当符合国家规定的技术等级的要求。
规定要求核对
-/
def check_fd7c93069473_12 : Rule := ⟨.provisions, "新建公路", "符合", "国家规定的技术等级的要求", []⟩
theorem rule_fd7c93069473_12 (e : Evidence) :
    review check_fd7c93069473_12 e = .unmet ↔ gap check_fd7c93069473_12 e :=
  gap_iff check_fd7c93069473_12 e
example : tests check_fd7c93069473_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第五条（节选）　开展司法鉴定业务应当遵循依法独立、科学规范、客观公正的原则。
并列原则核对
-/
def check_bd4bf52e716e_5 : Rule := ⟨.principles, "开展司法鉴定业务", "遵循", "依法独立", ["科学规范", "客观公正"]⟩
theorem rule_bd4bf52e716e_5 (e : Evidence) :
    review check_bd4bf52e716e_5 e = .unmet ↔ gap check_bd4bf52e716e_5 e :=
  gap_iff check_bd4bf52e716e_5 e
example : tests check_bd4bf52e716e_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十八条（节选）　生活垃圾治理规划应当符合国土空间规划，
规划方案核对
-/
def check_4ccffeecb6d9_28 : Rule := ⟨.planning, "生活垃圾治理规划", "符合", "国土空间规划", []⟩
theorem rule_4ccffeecb6d9_28 (e : Evidence) :
    review check_4ccffeecb6d9_28 e = .unmet ↔ gap check_4ccffeecb6d9_28 e :=
  gap_iff check_4ccffeecb6d9_28 e
example : tests check_4ccffeecb6d9_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第六十条（节选）　危险废物综合利用产品应当符合产品标准。
标准规范核对
-/
def check_4ccffeecb6d9_60 : Rule := ⟨.technical, "危险废物综合利用产品", "符合", "产品标准", []⟩
theorem rule_4ccffeecb6d9_60 (e : Evidence) :
    review check_4ccffeecb6d9_60 e = .unmet ↔ gap check_4ccffeecb6d9_60 e :=
  gap_iff check_4ccffeecb6d9_60 e
example : tests check_4ccffeecb6d9_60 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第十条（节选）　开采地下水、地热水、矿泉水，应当遵守国家和省的有关规定，
规定要求核对
-/
def check_cf5fb2bd5728_10 : Rule := ⟨.provisions, "开采地下水、地热水、矿泉水，", "遵守", "国家和省的有关规定", []⟩
theorem rule_cf5fb2bd5728_10 (e : Evidence) :
    review check_cf5fb2bd5728_10 e = .unmet ↔ gap check_cf5fb2bd5728_10 e :=
  gap_iff check_cf5fb2bd5728_10 e
example : tests check_cf5fb2bd5728_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第十五条（节选）　地质灾害治理工程的勘查、设计、施工和监理应当符合国家有关标准和技术规范。
标准规范核对
-/
def check_cf5fb2bd5728_15 : Rule := ⟨.technical, "地质灾害治理工程的勘查、设计、施工和监理", "符合", "国家有关标准和技术规范", []⟩
theorem rule_cf5fb2bd5728_15 (e : Evidence) :
    review check_cf5fb2bd5728_15 e = .unmet ↔ gap check_cf5fb2bd5728_15 e :=
  gap_iff check_cf5fb2bd5728_15 e
example : tests check_cf5fb2bd5728_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三条（节选）　供热应当遵循统一规划、公众利益优先、保障安全和质量、规范服务和管理、集约高效和绿色低碳发展的原则。
并列原则核对
-/
def check_0020b69fd860_3 : Rule := ⟨.principles, "供热", "遵循", "统一规划", ["公众利益优先", "保障安全和质量", "规范服务和管理", "集约高效和绿色低碳发展"]⟩
theorem rule_0020b69fd860_3 (e : Evidence) :
    review check_0020b69fd860_3 e = .unmet ↔ gap check_0020b69fd860_3 e :=
  gap_iff check_0020b69fd860_3 e
example : tests check_0020b69fd860_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十一条（节选）　供热计量和室温调控装置应当符合国家相关标准，
标准规范核对
-/
def check_0020b69fd860_11 : Rule := ⟨.technical, "供热计量和室温调控装置", "符合", "国家相关标准", []⟩
theorem rule_0020b69fd860_11 (e : Evidence) :
    review check_0020b69fd860_11 e = .unmet ↔ gap check_0020b69fd860_11 e :=
  gap_iff check_0020b69fd860_11 e
example : tests check_0020b69fd860_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二十二条（节选）　城市桥梁应当符合规划要求，
规划方案核对
-/
def check_5989b6e871b5_22 : Rule := ⟨.planning, "城市桥梁", "符合", "规划要求", []⟩
theorem rule_5989b6e871b5_22 (e : Evidence) :
    review check_5989b6e871b5_22 e = .unmet ↔ gap check_5989b6e871b5_22 e :=
  gap_iff check_5989b6e871b5_22 e
example : tests check_5989b6e871b5_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第七条（节选）　燃气工作应当遵循统筹规划、配套建设、保障安全、确保供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_94644be9d427_7 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["配套建设", "保障安全", "确保供应", "规范服务", "节能高效"]⟩
theorem rule_94644be9d427_7 (e : Evidence) :
    review check_94644be9d427_7 e = .unmet ↔ gap check_94644be9d427_7 e :=
  gap_iff check_94644be9d427_7 e
example : tests check_94644be9d427_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第四十七条（节选）　改动方案应当符合燃气发展规划，
规划方案核对
-/
def check_94644be9d427_47 : Rule := ⟨.planning, "改动方案", "符合", "燃气发展规划", []⟩
theorem rule_94644be9d427_47 (e : Evidence) :
    review check_94644be9d427_47 e = .unmet ↔ gap check_94644be9d427_47 e :=
  gap_iff check_94644be9d427_47 e
example : tests check_94644be9d427_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第二十条（节选）　绿化工程建设应当符合国家和省有关标准和规范。
规定要求核对
-/
def check_6dc80aa549da_20 : Rule := ⟨.provisions, "绿化工程建设", "符合", "国家和省有关标准和规范", []⟩
theorem rule_6dc80aa549da_20 (e : Evidence) :
    review check_6dc80aa549da_20 e = .unmet ↔ gap check_6dc80aa549da_20 e :=
  gap_iff check_6dc80aa549da_20 e
example : tests check_6dc80aa549da_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第二十三条（节选）　绿地养护应当符合城镇绿化养护技术规范和标准。
标准规范核对
-/
def check_6dc80aa549da_23 : Rule := ⟨.technical, "绿地养护", "符合", "城镇绿化养护技术规范和标准", []⟩
theorem rule_6dc80aa549da_23 (e : Evidence) :
    review check_6dc80aa549da_23 e = .unmet ↔ gap check_6dc80aa549da_23 e :=
  gap_iff check_6dc80aa549da_23 e
example : tests check_6dc80aa549da_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第二十八条（节选）　开发利用绿地地下空间的，应当符合国家有关建设规范，
标准规范核对
-/
def check_6dc80aa549da_28 : Rule := ⟨.technical, "开发利用绿地地下空间的，", "符合", "国家有关建设规范", []⟩
theorem rule_6dc80aa549da_28 (e : Evidence) :
    review check_6dc80aa549da_28 e = .unmet ↔ gap check_6dc80aa549da_28 e :=
  gap_iff check_6dc80aa549da_28 e
example : tests check_6dc80aa549da_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第五条（节选）　自然人、法人和非法人组织采集、汇聚、存储、共享、开发利用数据的，应当遵守法律、法规和有关规定，
规定要求核对
-/
def check_7cf02a14d973_5 : Rule := ⟨.provisions, "自然人、法人和非法人组织采集、汇聚、存储、共享、开发利用数据的，", "遵守", "法律、法规和有关规定", []⟩
theorem rule_7cf02a14d973_5 (e : Evidence) :
    review check_7cf02a14d973_5 e = .unmet ↔ gap check_7cf02a14d973_5 e :=
  gap_iff check_7cf02a14d973_5 e
example : tests check_7cf02a14d973_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十四条（节选）　新建产生大气污染物的工业项目，应当符合大气污染物排放标准，
标准规范核对
-/
def check_c35d5f74b45e_14 : Rule := ⟨.technical, "新建产生大气污染物的工业项目，", "符合", "大气污染物排放标准", []⟩
theorem rule_c35d5f74b45e_14 (e : Evidence) :
    review check_c35d5f74b45e_14 e = .unmet ↔ gap check_c35d5f74b45e_14 e :=
  gap_iff check_c35d5f74b45e_14 e
example : tests check_c35d5f74b45e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十九条（节选）　机动船舶和非道路移动机械排放的大气污染物，应当符合国家规定的排放标准。
标准规范核对
-/
def check_c35d5f74b45e_39 : Rule := ⟨.technical, "机动船舶和非道路移动机械排放的大气污染物，", "符合", "国家规定的排放标准", []⟩
theorem rule_c35d5f74b45e_39 (e : Evidence) :
    review check_c35d5f74b45e_39 e = .unmet ↔ gap check_c35d5f74b45e_39 e :=
  gap_iff check_c35d5f74b45e_39 e
example : tests check_c35d5f74b45e_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第十条（节选）　学生应当遵守学校规章制度，
规定要求核对
-/
def check_343cf70ce6f5_10 : Rule := ⟨.provisions, "学生", "遵守", "学校规章制度", []⟩
theorem rule_343cf70ce6f5_10 (e : Evidence) :
    review check_343cf70ce6f5_10 e = .unmet ↔ gap check_343cf70ce6f5_10 e :=
  gap_iff check_343cf70ce6f5_10 e
example : tests check_343cf70ce6f5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第十八条（节选）　学校提供给学生的食品、饮用品和药品等，应当符合国家卫生标准和其他有关标准。
标准规范核对
-/
def check_343cf70ce6f5_18 : Rule := ⟨.technical, "学校提供给学生的食品、饮用品和药品等，", "符合", "国家卫生标准和其他有关标准", []⟩
theorem rule_343cf70ce6f5_18 (e : Evidence) :
    review check_343cf70ce6f5_18 e = .unmet ↔ gap check_343cf70ce6f5_18 e :=
  gap_iff check_343cf70ce6f5_18 e
example : tests check_343cf70ce6f5_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第十八条（节选）　宗教活动场所的建设活动应当符合国土空间规划等要求，
规定要求核对
-/
def check_882c7199b59d_18 : Rule := ⟨.provisions, "宗教活动场所的建设活动", "符合", "国土空间规划等要求", []⟩
theorem rule_882c7199b59d_18 (e : Evidence) :
    review check_882c7199b59d_18 e = .unmet ↔ gap check_882c7199b59d_18 e :=
  gap_iff check_882c7199b59d_18 e
example : tests check_882c7199b59d_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第三条（节选）　城市、镇、乡规划区内的建设活动应当符合规划要求。
规划方案核对
-/
def check_13dc0411ae5a_3 : Rule := ⟨.planning, "城市、镇、乡规划区内的建设活动", "符合", "规划要求", []⟩
theorem rule_13dc0411ae5a_3 (e : Evidence) :
    review check_13dc0411ae5a_3 e = .unmet ↔ gap check_13dc0411ae5a_3 e :=
  gap_iff check_13dc0411ae5a_3 e
example : tests check_13dc0411ae5a_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第十一条（节选）　学校、幼儿园和托儿所为未成年人提供饮食、饮水的，应当符合卫生部《学生营养午餐营养供给量》的规定要求，
规定要求核对
-/
def check_af323d6bc0c2_11 : Rule := ⟨.provisions, "学校、幼儿园和托儿所为未成年人提供饮食、饮水的，", "符合", "卫生部《学生营养午餐营养供给量》的规定要求", []⟩
theorem rule_af323d6bc0c2_11 (e : Evidence) :
    review check_af323d6bc0c2_11 e = .unmet ↔ gap check_af323d6bc0c2_11 e :=
  gap_iff check_af323d6bc0c2_11 e
example : tests check_af323d6bc0c2_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十一条（节选）　新建、改建和扩建建筑物、道路、交通设施等，应当符合国家有关无障碍设施工程建设标准，
标准规范核对
-/
def check_2bc7a145b9b5_31 : Rule := ⟨.technical, "新建、改建和扩建建筑物、道路、交通设施等，", "符合", "国家有关无障碍设施工程建设标准", []⟩
theorem rule_2bc7a145b9b5_31 (e : Evidence) :
    review check_2bc7a145b9b5_31 e = .unmet ↔ gap check_2bc7a145b9b5_31 e :=
  gap_iff check_2bc7a145b9b5_31 e
example : tests check_2bc7a145b9b5_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第九条（节选）　开发利用水资源和防治水害，必须符合综合规划和专业规划。
规划方案核对
-/
def check_4f3523a4c652_9 : Rule := ⟨.planning, "开发利用水资源和防治水害，", "符合", "综合规划和专业规划", []⟩
theorem rule_4f3523a4c652_9 (e : Evidence) :
    review check_4f3523a4c652_9 e = .unmet ↔ gap check_4f3523a4c652_9 e :=
  gap_iff check_4f3523a4c652_9 e
example : tests check_4f3523a4c652_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第九条（节选）　矿山设计必须符合矿山安全规程和行业技术规范。
标准规范核对
-/
def check_8b7aaf407bf8_9 : Rule := ⟨.technical, "矿山设计", "符合", "矿山安全规程和行业技术规范", []⟩
theorem rule_8b7aaf407bf8_9 (e : Evidence) :
    review check_8b7aaf407bf8_9 e = .unmet ↔ gap check_8b7aaf407bf8_9 e :=
  gap_iff check_8b7aaf407bf8_9 e
example : tests check_8b7aaf407bf8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第二十条（节选）　跨河、穿河、临河、跨堤、穿堤、临堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施的工程建设方案，应当符合防洪标准和其他有关技术要求，
标准规范核对
-/
def check_74cae7631d21_20 : Rule := ⟨.technical, "跨河、穿河、临河、跨堤、穿堤、临堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施的工程建设方案，", "符合", "防洪标准和其他有关技术要求", []⟩
theorem rule_74cae7631d21_20 (e : Evidence) :
    review check_74cae7631d21_20 e = .unmet ↔ gap check_74cae7631d21_20 e :=
  gap_iff check_74cae7631d21_20 e
example : tests check_74cae7631d21_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第七条（节选）　市、县旅游发展规划应当符合全省旅游发展规划。
规划方案核对
-/
def check_590508e1bd80_7 : Rule := ⟨.planning, "市、县旅游发展规划", "符合", "全省旅游发展规划", []⟩
theorem rule_590508e1bd80_7 (e : Evidence) :
    review check_590508e1bd80_7 e = .unmet ↔ gap check_590508e1bd80_7 e :=
  gap_iff check_590508e1bd80_7 e
example : tests check_590508e1bd80_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第十八条（节选）　建设旅游基础设施、开发旅游项目，应当符合旅游发展规划，
规划方案核对
-/
def check_590508e1bd80_18 : Rule := ⟨.planning, "建设旅游基础设施、开发旅游项目，", "符合", "旅游发展规划", []⟩
theorem rule_590508e1bd80_18 (e : Evidence) :
    review check_590508e1bd80_18 e = .unmet ↔ gap check_590508e1bd80_18 e :=
  gap_iff check_590508e1bd80_18 e
example : tests check_590508e1bd80_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第二十三条（节选）　国有旅游资源经营权经批准有偿出让的，应当遵循公开、公平、公正和诚实信用的原则，
并列原则核对
-/
def check_590508e1bd80_23 : Rule := ⟨.principles, "国有旅游资源经营权经批准有偿出让的，", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_590508e1bd80_23 (e : Evidence) :
    review check_590508e1bd80_23 e = .unmet ↔ gap check_590508e1bd80_23 e :=
  gap_iff check_590508e1bd80_23 e
example : tests check_590508e1bd80_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三十六条（节选）　经营高空、高速、水上、潜水、探险等高风险旅游项目，应当符合国家有关安全标准，
标准规范核对
-/
def check_590508e1bd80_36 : Rule := ⟨.technical, "经营高空、高速、水上、潜水、探险等高风险旅游项目，", "符合", "国家有关安全标准", []⟩
theorem rule_590508e1bd80_36 (e : Evidence) :
    review check_590508e1bd80_36 e = .unmet ↔ gap check_590508e1bd80_36 e :=
  gap_iff check_590508e1bd80_36 e
example : tests check_590508e1bd80_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第六条（节选）　机动车排放污染物应当执行规定的排放标准。
标准规范核对
-/
def check_0d77b392756f_6 : Rule := ⟨.technical, "机动车排放污染物", "执行", "规定的排放标准", []⟩
theorem rule_0d77b392756f_6 (e : Evidence) :
    review check_0d77b392756f_6 e = .unmet ↔ gap check_0d77b392756f_6 e :=
  gap_iff check_0d77b392756f_6 e
example : tests check_0d77b392756f_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第十一条（节选）　生产、进口、销售的车用燃油、燃气应当符合国家标准。
标准规范核对
-/
def check_0d77b392756f_11 : Rule := ⟨.technical, "生产、进口、销售的车用燃油、燃气", "符合", "国家标准", []⟩
theorem rule_0d77b392756f_11 (e : Evidence) :
    review check_0d77b392756f_11 e = .unmet ↔ gap check_0d77b392756f_11 e :=
  gap_iff check_0d77b392756f_11 e
example : tests check_0d77b392756f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十六条（节选）　公布档案应当遵守有关法律、行政法规的规定，
规定要求核对
-/
def check_d721387f8041_26 : Rule := ⟨.provisions, "公布档案", "遵守", "有关法律、行政法规的规定", []⟩
theorem rule_d721387f8041_26 (e : Evidence) :
    review check_d721387f8041_26 e = .unmet ↔ gap check_d721387f8041_26 e :=
  gap_iff check_d721387f8041_26 e
example : tests check_d721387f8041_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十七条（节选）　档案研究人员研究整理档案，应当遵守档案管理的规定。
规定要求核对
-/
def check_d721387f8041_27 : Rule := ⟨.provisions, "档案研究人员研究整理档案，", "遵守", "档案管理的规定", []⟩
theorem rule_d721387f8041_27 (e : Evidence) :
    review check_d721387f8041_27 e = .unmet ↔ gap check_d721387f8041_27 e :=
  gap_iff check_d721387f8041_27 e
example : tests check_d721387f8041_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十一条（节选）　档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，应当符合国家档案主管部门有关规定，
规定要求核对
-/
def check_d721387f8041_31 : Rule := ⟨.provisions, "档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，", "符合", "国家档案主管部门有关规定", []⟩
theorem rule_d721387f8041_31 (e : Evidence) :
    review check_d721387f8041_31 e = .unmet ↔ gap check_d721387f8041_31 e :=
  gap_iff check_d721387f8041_31 e
example : tests check_d721387f8041_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第九条（节选）　民办学校的名称应当符合有关法律、行政法规的规定，
规定要求核对
-/
def check_91b213a26f54_9 : Rule := ⟨.provisions, "民办学校的名称", "符合", "有关法律、行政法规的规定", []⟩
theorem rule_91b213a26f54_9 (e : Evidence) :
    review check_91b213a26f54_9 e = .unmet ↔ gap check_91b213a26f54_9 e :=
  gap_iff check_91b213a26f54_9 e
example : tests check_91b213a26f54_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第七条（节选）　水利工程建设应当符合国土空间规划、流域综合规划和生态保护规划，
规划方案核对
-/
def check_9e757a629462_7 : Rule := ⟨.planning, "水利工程建设", "符合", "国土空间规划、流域综合规划和生态保护规划", []⟩
theorem rule_9e757a629462_7 (e : Evidence) :
    review check_9e757a629462_7 e = .unmet ↔ gap check_9e757a629462_7 e :=
  gap_iff check_9e757a629462_7 e
example : tests check_9e757a629462_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十二条（节选）　水土保持专项规划应当符合水土保持总体规划，
规划方案核对
-/
def check_f7223c0aa50d_12 : Rule := ⟨.planning, "水土保持专项规划", "符合", "水土保持总体规划", []⟩
theorem rule_f7223c0aa50d_12 (e : Evidence) :
    review check_f7223c0aa50d_12 e = .unmet ↔ gap check_f7223c0aa50d_12 e :=
  gap_iff check_f7223c0aa50d_12 e
example : tests check_f7223c0aa50d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第八条（节选）　因气象、自然资源、生态环境、交通运输等需要设立的专用水文测站，以及市、县人民政府根据经济社会发展需要设立的专用水文测站，应当符合本行政区域水文事业发展规划。
规划方案核对
-/
def check_5448d1d67fce_8 : Rule := ⟨.planning, "因气象、自然资源、生态环境、交通运输等需要设立的专用水文测站，以及市、县人民政府根据经济社会发展需要设立的专用水文测站，", "符合", "本行政区域水文事业发展规划", []⟩
theorem rule_5448d1d67fce_8 (e : Evidence) :
    review check_5448d1d67fce_8 e = .unmet ↔ gap check_5448d1d67fce_8 e :=
  gap_iff check_5448d1d67fce_8 e
example : tests check_5448d1d67fce_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_bf7631348d3d_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_bf7631348d3d_3 (e : Evidence) :
    review check_bf7631348d3d_3 e = .unmet ↔ gap check_bf7631348d3d_3 e :=
  gap_iff check_bf7631348d3d_3 e
example : tests check_bf7631348d3d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第二十八条（节选）　修复湿地应当符合湿地保护的标准和技术规范。
标准规范核对
-/
def check_bf7631348d3d_28 : Rule := ⟨.technical, "修复湿地", "符合", "湿地保护的标准和技术规范", []⟩
theorem rule_bf7631348d3d_28 (e : Evidence) :
    review check_bf7631348d3d_28 e = .unmet ↔ gap check_bf7631348d3d_28 e :=
  gap_iff check_bf7631348d3d_28 e
example : tests check_bf7631348d3d_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第二十条（节选）　现制现售饮用水设备的选址、设计、水源选择、检验人员配备应当符合国家和省有关规定，
规定要求核对
-/
def check_cbdfd8f27e8b_20 : Rule := ⟨.provisions, "现制现售饮用水设备的选址、设计、水源选择、检验人员配备", "符合", "国家和省有关规定", []⟩
theorem rule_cbdfd8f27e8b_20 (e : Evidence) :
    review check_cbdfd8f27e8b_20 e = .unmet ↔ gap check_cbdfd8f27e8b_20 e :=
  gap_iff check_cbdfd8f27e8b_20 e
example : tests check_cbdfd8f27e8b_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四条（节选）　知识产权保护应当遵循全面保护、严格保护、平等保护、依法保护的原则，
并列原则核对
-/
def check_250f920bf3a6_4 : Rule := ⟨.principles, "知识产权保护", "遵循", "全面保护", ["严格保护", "平等保护", "依法保护"]⟩
theorem rule_250f920bf3a6_4 (e : Evidence) :
    review check_250f920bf3a6_4 e = .unmet ↔ gap check_250f920bf3a6_4 e :=
  gap_iff check_250f920bf3a6_4 e
example : tests check_250f920bf3a6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第九条（节选）　新建、扩建、改建矿山项目应当符合国家有关生态保护、矿产资源规划以及产业政策等规定。
规定要求核对
-/
def check_df5549b40c7b_9 : Rule := ⟨.provisions, "新建、扩建、改建矿山项目", "符合", "国家有关生态保护、矿产资源规划以及产业政策等规定", []⟩
theorem rule_df5549b40c7b_9 (e : Evidence) :
    review check_df5549b40c7b_9 e = .unmet ↔ gap check_df5549b40c7b_9 e :=
  gap_iff check_df5549b40c7b_9 e
example : tests check_df5549b40c7b_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四条（节选）　社会信用建设工作应当坚持党委领导、政府主导、社会共治、信息共享、奖惩结合的原则。
并列原则核对
-/
def check_3605e77d032a_4 : Rule := ⟨.principles, "社会信用建设工作", "坚持", "党委领导", ["政府主导", "社会共治", "信息共享", "奖惩结合"]⟩
theorem rule_3605e77d032a_4 (e : Evidence) :
    review check_3605e77d032a_4 e = .unmet ↔ gap check_3605e77d032a_4 e :=
  gap_iff check_3605e77d032a_4 e
example : tests check_3605e77d032a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第八条（节选）　归集、采集、披露、使用社会信用信息，应当遵循合法、客观、关联、公正、审慎的原则，
并列原则核对
-/
def check_3605e77d032a_8 : Rule := ⟨.principles, "归集、采集、披露、使用社会信用信息，", "遵循", "合法", ["客观", "关联", "公正", "审慎"]⟩
theorem rule_3605e77d032a_8 (e : Evidence) :
    review check_3605e77d032a_8 e = .unmet ↔ gap check_3605e77d032a_8 e :=
  gap_iff check_3605e77d032a_8 e
example : tests check_3605e77d032a_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第十九条（节选）　全装修成品住房使用的装修材料，应当符合保障人体健康和人身、财产安全的标准。
标准规范核对
-/
def check_bed2fa4b6c06_19 : Rule := ⟨.technical, "全装修成品住房使用的装修材料，", "符合", "保障人体健康和人身、财产安全的标准", []⟩
theorem rule_bed2fa4b6c06_19 (e : Evidence) :
    review check_bed2fa4b6c06_19 e = .unmet ↔ gap check_bed2fa4b6c06_19 e :=
  gap_iff check_bed2fa4b6c06_19 e
example : tests check_bed2fa4b6c06_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十八条（节选）　职业学校、职业培训机构的设立、变更和终止应当符合法律、法规规定，
规定要求核对
-/
def check_b0b24fbeb586_18 : Rule := ⟨.provisions, "职业学校、职业培训机构的设立、变更和终止", "符合", "法律、法规规定", []⟩
theorem rule_b0b24fbeb586_18 (e : Evidence) :
    review check_b0b24fbeb586_18 e = .unmet ↔ gap check_b0b24fbeb586_18 e :=
  gap_iff check_b0b24fbeb586_18 e
example : tests check_b0b24fbeb586_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十条（节选）　职业学校学生应当遵守法律、法规和学生行为规范，
规定要求核对
-/
def check_b0b24fbeb586_30 : Rule := ⟨.provisions, "职业学校学生", "遵守", "法律、法规和学生行为规范", []⟩
theorem rule_b0b24fbeb586_30 (e : Evidence) :
    review check_b0b24fbeb586_30 e = .unmet ↔ gap check_b0b24fbeb586_30 e :=
  gap_iff check_b0b24fbeb586_30 e
example : tests check_b0b24fbeb586_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第三条（节选）　节约用水工作应当坚持统一规划、合理配置、分类指导、集约利用的原则，
并列原则核对
-/
def check_cb89febb3c18_3 : Rule := ⟨.principles, "节约用水工作", "坚持", "统一规划", ["合理配置", "分类指导", "集约利用"]⟩
theorem rule_cb89febb3c18_3 (e : Evidence) :
    review check_cb89febb3c18_3 e = .unmet ↔ gap check_cb89febb3c18_3 e :=
  gap_iff check_cb89febb3c18_3 e
example : tests check_cb89febb3c18_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十二条（节选）　建筑物新建、改造和装修的设计、施工、验收，应当执行国家有关建筑节能的标准，
标准规范核对
-/
def check_4aae65160395_22 : Rule := ⟨.technical, "建筑物新建、改造和装修的设计、施工、验收，", "执行", "国家有关建筑节能的标准", []⟩
theorem rule_4aae65160395_22 (e : Evidence) :
    review check_4aae65160395_22 e = .unmet ↔ gap check_4aae65160395_22 e :=
  gap_iff check_4aae65160395_22 e
example : tests check_4aae65160395_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第八条（节选）　企业生产、销售的货运车辆应当符合国家机动车安全技术标准有关车辆外廓尺寸、轴荷、质量限值等规定，
规定要求核对
-/
def check_1d06e046d1dc_8 : Rule := ⟨.provisions, "企业生产、销售的货运车辆", "符合", "国家机动车安全技术标准有关车辆外廓尺寸、轴荷、质量限值等规定", []⟩
theorem rule_1d06e046d1dc_8 (e : Evidence) :
    review check_1d06e046d1dc_8 e = .unmet ↔ gap check_1d06e046d1dc_8 e :=
  gap_iff check_1d06e046d1dc_8 e
example : tests check_1d06e046d1dc_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第二十条（节选）　从事旅游观光、休闲渔业等经营性活动的船舶应当符合相关行业管理规定。
规定要求核对
-/
def check_3f707828146f_20 : Rule := ⟨.provisions, "从事旅游观光、休闲渔业等经营性活动的船舶", "符合", "相关行业管理规定", []⟩
theorem rule_3f707828146f_20 (e : Evidence) :
    review check_3f707828146f_20 e = .unmet ↔ gap check_3f707828146f_20 e :=
  gap_iff check_3f707828146f_20 e
example : tests check_3f707828146f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三十八条（节选）　站场的设置应当符合道路运输网络规划要求。
规划方案核对
-/
def check_6d5bdf5144eb_38 : Rule := ⟨.planning, "站场的设置", "符合", "道路运输网络规划要求", []⟩
theorem rule_6d5bdf5144eb_38 (e : Evidence) :
    review check_6d5bdf5144eb_38 e = .unmet ↔ gap check_6d5bdf5144eb_38 e :=
  gap_iff check_6d5bdf5144eb_38 e
example : tests check_6d5bdf5144eb_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十七条（节选）　铁路线路安全保护区的具体划定和公告，应当遵守国家有关规定。
规定要求核对
-/
def check_6c13638bc8ac_17 : Rule := ⟨.provisions, "铁路线路安全保护区的具体划定和公告，", "遵守", "国家有关规定", []⟩
theorem rule_6c13638bc8ac_17 (e : Evidence) :
    review check_6c13638bc8ac_17 e = .unmet ↔ gap check_6c13638bc8ac_17 e :=
  gap_iff check_6c13638bc8ac_17 e
example : tests check_6c13638bc8ac_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第四条（节选）　防范和处置金融风险应当坚持稳定大局、压实责任、分类施策、守住底线的原则，
并列原则核对
-/
def check_319c27a2b260_4 : Rule := ⟨.principles, "防范和处置金融风险", "坚持", "稳定大局", ["压实责任", "分类施策", "守住底线"]⟩
theorem rule_319c27a2b260_4 (e : Evidence) :
    review check_319c27a2b260_4 e = .unmet ↔ gap check_319c27a2b260_4 e :=
  gap_iff check_319c27a2b260_4 e
example : tests check_319c27a2b260_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三条（节选）　全省高速公路的管理，必须坚持集中、统一、高效、特管的原则。
并列原则核对
-/
def check_8f1a263e830b_3 : Rule := ⟨.principles, "全省高速公路的管理，", "坚持", "集中", ["统一", "高效", "特管"]⟩
theorem rule_8f1a263e830b_3 (e : Evidence) :
    review check_8f1a263e830b_3 e = .unmet ↔ gap check_8f1a263e830b_3 e :=
  gap_iff check_8f1a263e830b_3 e
example : tests check_8f1a263e830b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十六条（节选）　在高速公路上行驶的车辆，必须符合国家规定的机动车运行安全技术标准，
标准规范核对
-/
def check_8f1a263e830b_16 : Rule := ⟨.technical, "在高速公路上行驶的车辆，", "符合", "国家规定的机动车运行安全技术标准", []⟩
theorem rule_8f1a263e830b_16 (e : Evidence) :
    review check_8f1a263e830b_16 e = .unmet ↔ gap check_8f1a263e830b_16 e :=
  gap_iff check_8f1a263e830b_16 e
example : tests check_8f1a263e830b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
