import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第三条（节选）　专项工作评议应当坚持依法办事、实事求是、客观公正、民主公开、讲求实效的原则。
并列原则核对
-/
def check_015693da6be6_3 : Rule := ⟨.principles, "专项工作评议", "坚持", "依法办事", ["实事求是", "客观公正", "民主公开", "讲求实效"]⟩
theorem rule_015693da6be6_3 (e : Evidence) :
    review check_015693da6be6_3 e = .unmet ↔ gap check_015693da6be6_3 e :=
  gap_iff check_015693da6be6_3 e
example : tests check_015693da6be6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第三条（节选）　优化营商环境应当坚持平等保护、公开公正、诚实守信、廉洁高效的原则，
并列原则核对
-/
def check_dcc6233eef38_3 : Rule := ⟨.principles, "优化营商环境", "坚持", "平等保护", ["公开公正", "诚实守信", "廉洁高效"]⟩
theorem rule_dcc6233eef38_3 (e : Evidence) :
    review check_dcc6233eef38_3 e = .unmet ↔ gap check_dcc6233eef38_3 e :=
  gap_iff check_dcc6233eef38_3 e
example : tests check_dcc6233eef38_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十二条（节选）　公路建设项目交（竣）工验收应当符合国家和自治区交通主管部门规定的验收标准。
标准规范核对
-/
def check_e82a8b2dd0b1_32 : Rule := ⟨.technical, "公路建设项目交（竣）工验收", "符合", "国家和自治区交通主管部门规定的验收标准", []⟩
theorem rule_e82a8b2dd0b1_32 (e : Evidence) :
    review check_e82a8b2dd0b1_32 e = .unmet ↔ gap check_e82a8b2dd0b1_32 e :=
  gap_iff check_e82a8b2dd0b1_32 e
example : tests check_e82a8b2dd0b1_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第十八条（节选）　社区网格划定应当遵循人口规模适度、服务管理方便、资源配置有效、功能相对齐全的原则。
并列原则核对
-/
def check_c4abc0ad9c84_18 : Rule := ⟨.principles, "社区网格划定", "遵循", "人口规模适度", ["服务管理方便", "资源配置有效", "功能相对齐全"]⟩
theorem rule_c4abc0ad9c84_18 (e : Evidence) :
    review check_c4abc0ad9c84_18 e = .unmet ↔ gap check_c4abc0ad9c84_18 e :=
  gap_iff check_c4abc0ad9c84_18 e
example : tests check_c4abc0ad9c84_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十一条（节选）　向大气排放污染物的，应当符合排放标准，
标准规范核对
-/
def check_1c5e40ec8ca9_11 : Rule := ⟨.technical, "向大气排放污染物的，", "符合", "排放标准", []⟩
theorem rule_1c5e40ec8ca9_11 (e : Evidence) :
    review check_1c5e40ec8ca9_11 e = .unmet ↔ gap check_1c5e40ec8ca9_11 e :=
  gap_iff check_1c5e40ec8ca9_11 e
example : tests check_1c5e40ec8ca9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，应当遵守安全生产法律、法规、规章的规定，
规定要求核对
-/
def check_c565314c7ae0_4 : Rule := ⟨.provisions, "生产经营单位是安全生产的责任主体，", "遵守", "安全生产法律、法规、规章的规定", []⟩
theorem rule_c565314c7ae0_4 (e : Evidence) :
    review check_c565314c7ae0_4 e = .unmet ↔ gap check_c565314c7ae0_4 e :=
  gap_iff check_c565314c7ae0_4 e
example : tests check_c565314c7ae0_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十七条（节选）　外国人在自治区内参加宗教活动，应当遵守相关法律、法规、规章，
规定要求核对
-/
def check_72b689561d53_47 : Rule := ⟨.provisions, "外国人在自治区内参加宗教活动，", "遵守", "相关法律、法规、规章", []⟩
theorem rule_72b689561d53_47 (e : Evidence) :
    review check_72b689561d53_47 e = .unmet ↔ gap check_72b689561d53_47 e :=
  gap_iff check_72b689561d53_47 e
example : tests check_72b689561d53_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十九条（节选）　宗教活动场所以外的佛塔、玛尼拉康、修行洞窟、玛尼石堆、石刻经文、石刻佛像、经幡点、煨桑设施等宗教标志物，应当符合宗教传统规制和安全要求，
规定要求核对
-/
def check_72b689561d53_69 : Rule := ⟨.provisions, "宗教活动场所以外的佛塔、玛尼拉康、修行洞窟、玛尼石堆、石刻经文、石刻佛像、经幡点、煨桑设施等宗教标志物，", "符合", "宗教传统规制和安全要求", []⟩
theorem rule_72b689561d53_69 (e : Evidence) :
    review check_72b689561d53_69 e = .unmet ↔ gap check_72b689561d53_69 e :=
  gap_iff check_72b689561d53_69 e
example : tests check_72b689561d53_69 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十二条（节选）　科技中介服务机构提供服务，应当遵循公正、客观、诚信的原则，
并列原则核对
-/
def check_62a7c8aac3fc_32 : Rule := ⟨.principles, "科技中介服务机构提供服务，", "遵循", "公正", ["客观", "诚信"]⟩
theorem rule_62a7c8aac3fc_32 (e : Evidence) :
    review check_62a7c8aac3fc_32 e = .unmet ↔ gap check_62a7c8aac3fc_32 e :=
  gap_iff check_62a7c8aac3fc_32 e
example : tests check_62a7c8aac3fc_32 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第八条（节选）　下级国土空间规划应当符合上级国土空间规划，
规划方案核对
-/
def check_b0e19c782bc7_8 : Rule := ⟨.planning, "下级国土空间规划", "符合", "上级国土空间规划", []⟩
theorem rule_b0e19c782bc7_8 (e : Evidence) :
    review check_b0e19c782bc7_8 e = .unmet ↔ gap check_b0e19c782bc7_8 e :=
  gap_iff check_b0e19c782bc7_8 e
example : tests check_b0e19c782bc7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十六条（节选）　建设占用土地，应当符合国土空间规划、土地利用年度计划、用途管制以及节约资源、保护生态环境的要求，
规定要求核对
-/
def check_b0e19c782bc7_26 : Rule := ⟨.provisions, "建设占用土地，", "符合", "国土空间规划、土地利用年度计划、用途管制以及节约资源、保护生态环境的要求", []⟩
theorem rule_b0e19c782bc7_26 (e : Evidence) :
    review check_b0e19c782bc7_26 e = .unmet ↔ gap check_b0e19c782bc7_26 e :=
  gap_iff check_b0e19c782bc7_26 e
example : tests check_b0e19c782bc7_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十八条（节选）　采购的食品应当符合食品安全标准。
标准规范核对
-/
def check_4bf38e4a815f_28 : Rule := ⟨.technical, "采购的食品", "符合", "食品安全标准", []⟩
theorem rule_4bf38e4a815f_28 (e : Evidence) :
    review check_4bf38e4a815f_28 e = .unmet ↔ gap check_4bf38e4a815f_28 e :=
  gap_iff check_4bf38e4a815f_28 e
example : tests check_4bf38e4a815f_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十九条（节选）　造林绿化应当遵守造林技术规程，
标准规范核对
-/
def check_e48b5233847f_29 : Rule := ⟨.technical, "造林绿化", "遵守", "造林技术规程", []⟩
theorem rule_e48b5233847f_29 (e : Evidence) :
    review check_e48b5233847f_29 e = .unmet ↔ gap check_e48b5233847f_29 e :=
  gap_iff check_e48b5233847f_29 e
example : tests check_e48b5233847f_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第四十条（节选）　从事水土保持监测活动应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_e236ca883642_40 : Rule := ⟨.technical, "从事水土保持监测活动", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_e236ca883642_40 (e : Evidence) :
    review check_e236ca883642_40 e = .unmet ↔ gap check_e236ca883642_40 e :=
  gap_iff check_e236ca883642_40 e
example : tests check_e236ca883642_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十八条（节选）　开发、利用水能资源，应当符合流域综合规划和水电、防洪等专业规划，
规划方案核对
-/
def check_2a384ddce6c1_28 : Rule := ⟨.planning, "开发、利用水能资源，", "符合", "流域综合规划和水电、防洪等专业规划", []⟩
theorem rule_2a384ddce6c1_28 (e : Evidence) :
    review check_2a384ddce6c1_28 e = .unmet ↔ gap check_2a384ddce6c1_28 e :=
  gap_iff check_2a384ddce6c1_28 e
example : tests check_2a384ddce6c1_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十四条（节选）　养殖水体、饵料、渔药、渔饲料应当符合国家无公害化渔业养殖标准。
标准规范核对
-/
def check_aa2f8c3a4e9c_14 : Rule := ⟨.technical, "养殖水体、饵料、渔药、渔饲料", "符合", "国家无公害化渔业养殖标准", []⟩
theorem rule_aa2f8c3a4e9c_14 (e : Evidence) :
    review check_aa2f8c3a4e9c_14 e = .unmet ↔ gap check_aa2f8c3a4e9c_14 e :=
  gap_iff check_aa2f8c3a4e9c_14 e
example : tests check_aa2f8c3a4e9c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十条（节选）　从事捕捞的单位和个人，必须遵守国家和自治区有关保护渔业资源的规定，
规定要求核对
-/
def check_aa2f8c3a4e9c_20 : Rule := ⟨.provisions, "从事捕捞的单位和个人，", "遵守", "国家和自治区有关保护渔业资源的规定", []⟩
theorem rule_aa2f8c3a4e9c_20 (e : Evidence) :
    review check_aa2f8c3a4e9c_20 e = .unmet ↔ gap check_aa2f8c3a4e9c_20 e :=
  gap_iff check_aa2f8c3a4e9c_20 e
example : tests check_aa2f8c3a4e9c_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十八条（节选）　医疗机构临床用血应当遵循合理、科学的原则，
并列原则核对
-/
def check_942944ab0fa6_28 : Rule := ⟨.principles, "医疗机构临床用血", "遵循", "合理", ["科学"]⟩
theorem rule_942944ab0fa6_28 (e : Evidence) :
    review check_942944ab0fa6_28 e = .unmet ↔ gap check_942944ab0fa6_28 e :=
  gap_iff check_942944ab0fa6_28 e
example : tests check_942944ab0fa6_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第十四条（节选）　销售的种畜禽应当符合种用标准。
标准规范核对
-/
def check_ba9b2324490a_14 : Rule := ⟨.technical, "销售的种畜禽", "符合", "种用标准", []⟩
theorem rule_ba9b2324490a_14 (e : Evidence) :
    review check_ba9b2324490a_14 e = .unmet ↔ gap check_ba9b2324490a_14 e :=
  gap_iff check_ba9b2324490a_14 e
example : tests check_ba9b2324490a_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十二条（节选）　井下风量、风质、风速和作业环境的气候，必须符合矿山安全规程的规定。
规定要求核对
-/
def check_6dd67b2d6b66_22 : Rule := ⟨.provisions, "井下风量、风质、风速和作业环境的气候，", "符合", "矿山安全规程的规定", []⟩
theorem rule_6dd67b2d6b66_22 (e : Evidence) :
    review check_6dd67b2d6b66_22 e = .unmet ↔ gap check_6dd67b2d6b66_22 e :=
  gap_iff check_6dd67b2d6b66_22 e
example : tests check_6dd67b2d6b66_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十六条（节选）　在草原上开展经营性旅游活动，应当符合有关草原保护、修复、利用规划，
规划方案核对
-/
def check_8d22e6f31869_36 : Rule := ⟨.planning, "在草原上开展经营性旅游活动，", "符合", "有关草原保护、修复、利用规划", []⟩
theorem rule_8d22e6f31869_36 (e : Evidence) :
    review check_8d22e6f31869_36 e = .unmet ↔ gap check_8d22e6f31869_36 e :=
  gap_iff check_8d22e6f31869_36 e
example : tests check_8d22e6f31869_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第十四条（节选）　新建、扩建产业项目应当符合区域主体功能定位和国家产业政策要求，
规定要求核对
-/
def check_ded72bf6e466_14 : Rule := ⟨.provisions, "新建、扩建产业项目", "符合", "区域主体功能定位和国家产业政策要求", []⟩
theorem rule_ded72bf6e466_14 (e : Evidence) :
    review check_ded72bf6e466_14 e = .unmet ↔ gap check_ded72bf6e466_14 e :=
  gap_iff check_ded72bf6e466_14 e
example : tests check_ded72bf6e466_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第五条（节选）　建筑市场活动应当遵循诚实守信、有序竞争、合法合规的原则，
并列原则核对
-/
def check_06ac4c5cfcec_5 : Rule := ⟨.principles, "建筑市场活动", "遵循", "诚实守信", ["有序竞争", "合法合规"]⟩
theorem rule_06ac4c5cfcec_5 (e : Evidence) :
    review check_06ac4c5cfcec_5 e = .unmet ↔ gap check_06ac4c5cfcec_5 e :=
  gap_iff check_06ac4c5cfcec_5 e
example : tests check_06ac4c5cfcec_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十九条（节选）　装饰装修工程使用的建筑材料应当符合室内环境质量标准。
标准规范核对
-/
def check_06ac4c5cfcec_39 : Rule := ⟨.technical, "装饰装修工程使用的建筑材料", "符合", "室内环境质量标准", []⟩
theorem rule_06ac4c5cfcec_39 (e : Evidence) :
    review check_06ac4c5cfcec_39 e = .unmet ↔ gap check_06ac4c5cfcec_39 e :=
  gap_iff check_06ac4c5cfcec_39 e
example : tests check_06ac4c5cfcec_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第十条（节选）　建设单位应当遵守建设工程安全生产法律、法规和工程建设的强制性标准规定，
规定要求核对
-/
def check_0fc350cb0dbe_10 : Rule := ⟨.provisions, "建设单位", "遵守", "建设工程安全生产法律、法规和工程建设的强制性标准规定", []⟩
theorem rule_0fc350cb0dbe_10 (e : Evidence) :
    review check_0fc350cb0dbe_10 e = .unmet ↔ gap check_0fc350cb0dbe_10 e :=
  gap_iff check_0fc350cb0dbe_10 e
example : tests check_0fc350cb0dbe_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第二十九条（节选）　开发旅游资源应当符合旅游发展规划，
规划方案核对
-/
def check_88912db05c36_29 : Rule := ⟨.planning, "开发旅游资源", "符合", "旅游发展规划", []⟩
theorem rule_88912db05c36_29 (e : Evidence) :
    review check_88912db05c36_29 e = .unmet ↔ gap check_88912db05c36_29 e :=
  gap_iff check_88912db05c36_29 e
example : tests check_88912db05c36_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十八条（节选）　工业、科学、医疗设备、电气化运输系统、高压电力线和其他电器装置产生的无线电波辐射，应当符合国家强制性标准、行业标准和无线电管理有关规定，
规定要求核对
-/
def check_0bb85db506d1_38 : Rule := ⟨.provisions, "工业、科学、医疗设备、电气化运输系统、高压电力线和其他电器装置产生的无线电波辐射，", "符合", "国家强制性标准、行业标准和无线电管理有关规定", []⟩
theorem rule_0bb85db506d1_38 (e : Evidence) :
    review check_0bb85db506d1_38 e = .unmet ↔ gap check_0bb85db506d1_38 e :=
  gap_iff check_0bb85db506d1_38 e
example : tests check_0bb85db506d1_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第四条（节选）　气候资源的开发利用和保护应当坚持统筹规划、保护优先、科学开发、合理利用的原则，
并列原则核对
-/
def check_94a51d5fa0e1_4 : Rule := ⟨.principles, "气候资源的开发利用和保护", "坚持", "统筹规划", ["保护优先", "科学开发", "合理利用"]⟩
theorem rule_94a51d5fa0e1_4 (e : Evidence) :
    review check_94a51d5fa0e1_4 e = .unmet ↔ gap check_94a51d5fa0e1_4 e :=
  gap_iff check_94a51d5fa0e1_4 e
example : tests check_94a51d5fa0e1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第十四条（节选）　气候资源监测和资料的收集、审核、处理以及资料的传输、储存应当遵守国家有关技术规范和保密规定。
规定要求核对
-/
def check_94a51d5fa0e1_14 : Rule := ⟨.provisions, "气候资源监测和资料的收集、审核、处理以及资料的传输、储存", "遵守", "国家有关技术规范和保密规定", []⟩
theorem rule_94a51d5fa0e1_14 (e : Evidence) :
    review check_94a51d5fa0e1_14 e = .unmet ↔ gap check_94a51d5fa0e1_14 e :=
  gap_iff check_94a51d5fa0e1_14 e
example : tests check_94a51d5fa0e1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第二十八条（节选）　任何单位和个人开发利用气候资源，应当遵守国家制定的标准、规范和规程，
标准规范核对
-/
def check_94a51d5fa0e1_28 : Rule := ⟨.technical, "任何单位和个人开发利用气候资源，", "遵守", "国家制定的标准、规范和规程", []⟩
theorem rule_94a51d5fa0e1_28 (e : Evidence) :
    review check_94a51d5fa0e1_28 e = .unmet ↔ gap check_94a51d5fa0e1_28 e :=
  gap_iff check_94a51d5fa0e1_28 e
example : tests check_94a51d5fa0e1_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十条（节选）　集体所有的小型水利工程进行承包、租赁、拍卖，应当坚持群众自愿和公开、公正、公平的原则；
并列原则核对
-/
def check_f40b13485c62_30 : Rule := ⟨.principles, "集体所有的小型水利工程进行承包、租赁、拍卖，", "坚持", "群众自愿和公开", ["公正", "公平"]⟩
theorem rule_f40b13485c62_30 (e : Evidence) :
    review check_f40b13485c62_30 e = .unmet ↔ gap check_f40b13485c62_30 e :=
  gap_iff check_f40b13485c62_30 e
example : tests check_f40b13485c62_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第十一条（节选）　卫星导航定位基准站的建设、运行维护和服务应当符合有关法律法规、标准规范和保密规定等要求，
规定要求核对
-/
def check_b60c080c7ac0_11 : Rule := ⟨.provisions, "卫星导航定位基准站的建设、运行维护和服务", "符合", "有关法律法规、标准规范和保密规定等要求", []⟩
theorem rule_b60c080c7ac0_11 (e : Evidence) :
    review check_b60c080c7ac0_11 e = .unmet ↔ gap check_b60c080c7ac0_11 e :=
  gap_iff check_b60c080c7ac0_11 e
example : tests check_b60c080c7ac0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第四条（节选）　涉案财物价格认定应当遵循依法、公正、科学、高效、保密的原则。
并列原则核对
-/
def check_d7f4c34d8333_4 : Rule := ⟨.principles, "涉案财物价格认定", "遵循", "依法", ["公正", "科学", "高效", "保密"]⟩
theorem rule_d7f4c34d8333_4 (e : Evidence) :
    review check_d7f4c34d8333_4 e = .unmet ↔ gap check_d7f4c34d8333_4 e :=
  gap_iff check_d7f4c34d8333_4 e
example : tests check_d7f4c34d8333_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_78fb7a790ec8_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_78fb7a790ec8_3 (e : Evidence) :
    review check_78fb7a790ec8_3 e = .unmet ↔ gap check_78fb7a790ec8_3 e :=
  gap_iff check_78fb7a790ec8_3 e
example : tests check_78fb7a790ec8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十六条（节选）　在湿地范围内从事生产经营、旅游、科研教育等利用活动，应当符合湿地保护规划，
规划方案核对
-/
def check_78fb7a790ec8_26 : Rule := ⟨.planning, "在湿地范围内从事生产经营、旅游、科研教育等利用活动，", "符合", "湿地保护规划", []⟩
theorem rule_78fb7a790ec8_26 (e : Evidence) :
    review check_78fb7a790ec8_26 e = .unmet ↔ gap check_78fb7a790ec8_26 e :=
  gap_iff check_78fb7a790ec8_26 e
example : tests check_78fb7a790ec8_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第三条（节选）　登山活动应当坚持安全优先、救援有序、生态保护的原则。
并列原则核对
-/
def check_f134837770a5_3 : Rule := ⟨.principles, "登山活动", "坚持", "安全优先", ["救援有序", "生态保护"]⟩
theorem rule_f134837770a5_3 (e : Evidence) :
    review check_f134837770a5_3 e = .unmet ↔ gap check_f134837770a5_3 e :=
  gap_iff check_f134837770a5_3 e
example : tests check_f134837770a5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十二条（节选）　互联网宗教信息服务内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_40f5add89353_12 : Rule := ⟨.provisions, "互联网宗教信息服务内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_40f5add89353_12 (e : Evidence) :
    review check_40f5add89353_12 e = .unmet ↔ gap check_40f5add89353_12 e :=
  gap_iff check_40f5add89353_12 e
example : tests check_40f5add89353_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二十三条（节选）　进口本行政区域习用的少数民族药药材，尚无国家药品标准的，应当符合自治区药材标准。
标准规范核对
-/
def check_bcd8c72adc58_23 : Rule := ⟨.technical, "进口本行政区域习用的少数民族药药材，尚无国家药品标准的，", "符合", "自治区药材标准", []⟩
theorem rule_bcd8c72adc58_23 (e : Evidence) :
    review check_bcd8c72adc58_23 e = .unmet ↔ gap check_bcd8c72adc58_23 e :=
  gap_iff check_bcd8c72adc58_23 e
example : tests check_bcd8c72adc58_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第三条（节选）　财政部门实施监督应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_0ca0e597db78_3 : Rule := ⟨.principles, "财政部门实施监督", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_0ca0e597db78_3 (e : Evidence) :
    review check_0ca0e597db78_3 e = .unmet ↔ gap check_0ca0e597db78_3 e :=
  gap_iff check_0ca0e597db78_3 e
example : tests check_0ca0e597db78_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三条（节选）　通信设施建设与保护工作，应当遵循统筹规划、合理布局、共建共享、保障安全的原则，
并列原则核对
-/
def check_6c815ebee569_3 : Rule := ⟨.principles, "通信设施建设与保护工作，", "遵循", "统筹规划", ["合理布局", "共建共享", "保障安全"]⟩
theorem rule_6c815ebee569_3 (e : Evidence) :
    review check_6c815ebee569_3 e = .unmet ↔ gap check_6c815ebee569_3 e :=
  gap_iff check_6c815ebee569_3 e
example : tests check_6c815ebee569_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十七条（节选）　施工应当符合相关行业的建设安全要求，
规定要求核对
-/
def check_6c815ebee569_17 : Rule := ⟨.provisions, "施工", "符合", "相关行业的建设安全要求", []⟩
theorem rule_6c815ebee569_17 (e : Evidence) :
    review check_6c815ebee569_17 e = .unmet ↔ gap check_6c815ebee569_17 e :=
  gap_iff check_6c815ebee569_17 e
example : tests check_6c815ebee569_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十九条（节选）　收购、运输废旧通信设施的单位，应当遵守国家有关废旧金属收购、再生资源回收的规定，
规定要求核对
-/
def check_6c815ebee569_29 : Rule := ⟨.provisions, "收购、运输废旧通信设施的单位，", "遵守", "国家有关废旧金属收购、再生资源回收的规定", []⟩
theorem rule_6c815ebee569_29 (e : Evidence) :
    review check_6c815ebee569_29 e = .unmet ↔ gap check_6c815ebee569_29 e :=
  gap_iff check_6c815ebee569_29 e
example : tests check_6c815ebee569_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十六条（节选）　教练车应当符合国家标准和相应技术要求，
标准规范核对
-/
def check_cd73cbb174f5_26 : Rule := ⟨.technical, "教练车", "符合", "国家标准和相应技术要求", []⟩
theorem rule_cd73cbb174f5_26 (e : Evidence) :
    review check_cd73cbb174f5_26 e = .unmet ↔ gap check_cd73cbb174f5_26 e :=
  gap_iff check_cd73cbb174f5_26 e
example : tests check_cd73cbb174f5_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三十四条（节选）　集镇、村庄、城市居住区以及机关、企业事业单位、社会团体等自建的道路，应当符合道路交通安全的要求。
规定要求核对
-/
def check_cd73cbb174f5_34 : Rule := ⟨.provisions, "集镇、村庄、城市居住区以及机关、企业事业单位、社会团体等自建的道路，", "符合", "道路交通安全的要求", []⟩
theorem rule_cd73cbb174f5_34 (e : Evidence) :
    review check_cd73cbb174f5_34 e = .unmet ↔ gap check_cd73cbb174f5_34 e :=
  gap_iff check_cd73cbb174f5_34 e
example : tests check_cd73cbb174f5_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三条（节选）　道路运输业发展应当遵循统筹规划、安全便捷、节能环保的原则，
并列原则核对
-/
def check_0ee86020247a_3 : Rule := ⟨.principles, "道路运输业发展", "遵循", "统筹规划", ["安全便捷", "节能环保"]⟩
theorem rule_0ee86020247a_3 (e : Evidence) :
    review check_0ee86020247a_3 e = .unmet ↔ gap check_0ee86020247a_3 e :=
  gap_iff check_0ee86020247a_3 e
example : tests check_0ee86020247a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第四条（节选）　道路运输管理应当遵循公平、公正、公开、高效、便民的原则。
并列原则核对
-/
def check_0ee86020247a_4 : Rule := ⟨.principles, "道路运输管理", "遵循", "公平", ["公正", "公开", "高效", "便民"]⟩
theorem rule_0ee86020247a_4 (e : Evidence) :
    review check_0ee86020247a_4 e = .unmet ↔ gap check_0ee86020247a_4 e :=
  gap_iff check_0ee86020247a_4 e
example : tests check_0ee86020247a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十条（节选）　邮政设施的布局和建设应当符合邮政普遍服务标准，
标准规范核对
-/
def check_0d2d1d5d9e34_10 : Rule := ⟨.technical, "邮政设施的布局和建设", "符合", "邮政普遍服务标准", []⟩
theorem rule_0d2d1d5d9e34_10 (e : Evidence) :
    review check_0d2d1d5d9e34_10 e = .unmet ↔ gap check_0d2d1d5d9e34_10 e :=
  gap_iff check_0d2d1d5d9e34_10 e
example : tests check_0d2d1d5d9e34_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十五条（节选）　邮件处理场所的设计和建设，应当符合国家安全机关和海关依法履行职责的要求。
规定要求核对
-/
def check_0d2d1d5d9e34_15 : Rule := ⟨.provisions, "邮件处理场所的设计和建设，", "符合", "国家安全机关和海关依法履行职责的要求", []⟩
theorem rule_0d2d1d5d9e34_15 (e : Evidence) :
    review check_0d2d1d5d9e34_15 e = .unmet ↔ gap check_0d2d1d5d9e34_15 e :=
  gap_iff check_0d2d1d5d9e34_15 e
example : tests check_0d2d1d5d9e34_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
