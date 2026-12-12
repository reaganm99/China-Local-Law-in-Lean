import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十三条（节选）　鼓励会展企业运用互联网和现代数字技术，采取数字化服务、管理、运营和新媒体营销等措施，推动线上线下有机融合，加强数据安全保护，发展新兴会展业态。
政策表述与事项
-/
def check_3f2aa6336533_13 : Rule := ⟨"", [.encourage], .none, "会展企业运用互联网和现代数字技术，采取数字化服务、管理、运营和新媒体营销等措施，推动线上线下有机融合，加强数据安全保护，发展新兴会展业态"⟩
theorem rule_3f2aa6336533_13 (e : Evidence) (cs : List Claim) :
    review check_3f2aa6336533_13 e cs = .matchesText ↔ applies check_3f2aa6336533_13 e cs :=
  matches_iff check_3f2aa6336533_13 e cs
example : tests check_3f2aa6336533_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第三十九条（节选）　鼓励非居民用户对其用水情况进行水量平衡测试，促进其改进用水工艺，节约用水。
政策表述与事项
-/
def check_d905177eea96_39 : Rule := ⟨"", [.encourage], .none, "非居民用户对其用水情况进行水量平衡测试，促进其改进用水工艺，节约用水"⟩
theorem rule_d905177eea96_39 (e : Evidence) (cs : List Claim) :
    review check_d905177eea96_39 e cs = .matchesText ↔ applies check_d905177eea96_39 e cs :=
  matches_iff check_d905177eea96_39 e cs
example : tests check_d905177eea96_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第二十一条（节选）　鼓励建设单位和管线产权单位进行地下管线资源和地下管线工程档案信息资源协作，实现资源共享。
政策表述与事项
-/
def check_d5d0d0730aab_21 : Rule := ⟨"", [.encourage], .none, "建设单位和管线产权单位进行地下管线资源和地下管线工程档案信息资源协作，实现资源共享"⟩
theorem rule_d5d0d0730aab_21 (e : Evidence) (cs : List Claim) :
    review check_d5d0d0730aab_21 e cs = .matchesText ↔ applies check_d5d0d0730aab_21 e cs :=
  matches_iff check_d5d0d0730aab_21 e cs
example : tests check_d5d0d0730aab_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第七条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
政策表述与事项
-/
def check_74641ee329ee_7 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住，承担照料责任"⟩
theorem rule_74641ee329ee_7 (e : Evidence) (cs : List Claim) :
    review check_74641ee329ee_7 e cs = .matchesText ↔ applies check_74641ee329ee_7 e cs :=
  matches_iff check_74641ee329ee_7 e cs
example : tests check_74641ee329ee_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十条（节选）　鼓励养老机构运营居家养老服务中心（站），为居家老年人提供上门照护、日间照料、短期托养等专业化服务。
政策表述与事项
-/
def check_74641ee329ee_20 : Rule := ⟨"", [.encourage], .none, "养老机构运营居家养老服务中心（站），为居家老年人提供上门照护、日间照料、短期托养等专业化服务"⟩
theorem rule_74641ee329ee_20 (e : Evidence) (cs : List Claim) :
    review check_74641ee329ee_20 e cs = .matchesText ↔ applies check_74641ee329ee_20 e cs :=
  matches_iff check_74641ee329ee_20 e cs
example : tests check_74641ee329ee_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十二条（节选）　鼓励国家机关、人民团体和企业事业单位开放所属场所，为老年人提供就餐、文化等服务。
政策表述与事项
-/
def check_74641ee329ee_22 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体和企业事业单位开放所属场所，为老年人提供就餐、文化等服务"⟩
theorem rule_74641ee329ee_22 (e : Evidence) (cs : List Claim) :
    review check_74641ee329ee_22 e cs = .matchesText ↔ applies check_74641ee329ee_22 e cs :=
  matches_iff check_74641ee329ee_22 e cs
example : tests check_74641ee329ee_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十四条（节选）　支持养老服务与文化、旅游、餐饮、家政、教育、健康等行业融合发展，积极培育和发展健康养老、中医药健康服务、健康医疗旅游文化、健康管理信息化、森林康养等康养产业。
政策表述与事项
-/
def check_74641ee329ee_24 : Rule := ⟨"", [.support], .none, "养老服务与文化、旅游、餐饮、家政、教育、健康等行业融合发展，积极培育和发展健康养老、中医药健康服务、健康医疗旅游文化、健康管理信息化、森林康养等康养产业"⟩
theorem rule_74641ee329ee_24 (e : Evidence) (cs : List Claim) :
    review check_74641ee329ee_24 e cs = .matchesText ↔ applies check_74641ee329ee_24 e cs :=
  matches_iff check_74641ee329ee_24 e cs
example : tests check_74641ee329ee_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第二十八条（节选）　支持农村地区乡镇卫生院与农村特困人员供养服务机构（敬老院）统筹规划，毗邻建设，或者在农村特困人员供养服务机构（敬老院）设立医疗专区。
政策表述与事项
-/
def check_74641ee329ee_28 : Rule := ⟨"", [.support], .none, "农村地区乡镇卫生院与农村特困人员供养服务机构（敬老院）统筹规划，毗邻建设，或者在农村特困人员供养服务机构（敬老院）设立医疗专区"⟩
theorem rule_74641ee329ee_28 (e : Evidence) (cs : List Claim) :
    review check_74641ee329ee_28 e cs = .matchesText ↔ applies check_74641ee329ee_28 e cs :=
  matches_iff check_74641ee329ee_28 e cs
example : tests check_74641ee329ee_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十五条（节选）　鼓励用人单位在老年人失能或者患病住院治疗期间，给予其独生子女、非独生子女以及其他依法负有赡养、扶养义务的人，工作时段内一定的护理照料时间或者采取弹性工时、线上工作等方式，为照料老年人提供便利。
政策表述与事项
-/
def check_74641ee329ee_35 : Rule := ⟨"", [.encourage], .none, "用人单位在老年人失能或者患病住院治疗期间，给予其独生子女、非独生子女以及其他依法负有赡养、扶养义务的人，工作时段内一定的护理照料时间或者采取弹性工时、线上工作等方式，为照料老年人提供便利"⟩
theorem rule_74641ee329ee_35 (e : Evidence) (cs : List Claim) :
    review check_74641ee329ee_35 e cs = .matchesText ↔ applies check_74641ee329ee_35 e cs :=
  matches_iff check_74641ee329ee_35 e cs
example : tests check_74641ee329ee_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四十一条（节选）　鼓励、支持村民委员会和居民委员会将平安建设有关规定纳入村规民约或者居民公约，建立健全本村、本社区平安建设联防联控工作制度。
政策表述与事项
-/
def check_0031ec4127a1_41 : Rule := ⟨"", [.encourage, .support], .none, "村民委员会和居民委员会将平安建设有关规定纳入村规民约或者居民公约，建立健全本村、本社区平安建设联防联控工作制度"⟩
theorem rule_0031ec4127a1_41 (e : Evidence) (cs : List Claim) :
    review check_0031ec4127a1_41 e cs = .matchesText ↔ applies check_0031ec4127a1_41 e cs :=
  matches_iff check_0031ec4127a1_41 e cs
example : tests check_0031ec4127a1_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十六条（节选）　鼓励和支持公益性社会团体和公益性非营利的事业单位在开展慈善活动时，整合资源，加强协作。
政策表述与事项
-/
def check_34afc8529bbb_16 : Rule := ⟨"", [.encourage, .support], .none, "公益性社会团体和公益性非营利的事业单位在开展慈善活动时，整合资源，加强协作"⟩
theorem rule_34afc8529bbb_16 (e : Evidence) (cs : List Claim) :
    review check_34afc8529bbb_16 e cs = .matchesText ↔ applies check_34afc8529bbb_16 e cs :=
  matches_iff check_34afc8529bbb_16 e cs
example : tests check_34afc8529bbb_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十八条（节选）　鼓励公益性社会团体和公益性非营利的事业单位加强与企业等社会各界的联系，采取冠名等协作方式，开展慈善论坛、晚会、研讨会等慈善文化活动，建设慈善文化培育基地，促进慈善文化的发展。
政策表述与事项
-/
def check_34afc8529bbb_18 : Rule := ⟨"", [.encourage], .none, "公益性社会团体和公益性非营利的事业单位加强与企业等社会各界的联系，采取冠名等协作方式，开展慈善论坛、晚会、研讨会等慈善文化活动，建设慈善文化培育基地，促进慈善文化的发展"⟩
theorem rule_34afc8529bbb_18 (e : Evidence) (cs : List Claim) :
    review check_34afc8529bbb_18 e cs = .matchesText ↔ applies check_34afc8529bbb_18 e cs :=
  matches_iff check_34afc8529bbb_18 e cs
example : tests check_34afc8529bbb_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十五条（节选）　鼓励使用可降解骨灰容器，地上不建墓基，不建设硬质墓穴；
政策表述与事项
-/
def check_7017398b2769_15 : Rule := ⟨"", [.encourage], .none, "使用可降解骨灰容器，地上不建墓基，不建设硬质墓穴"⟩
theorem rule_7017398b2769_15 (e : Evidence) (cs : List Claim) :
    review check_7017398b2769_15 e cs = .matchesText ↔ applies check_7017398b2769_15 e cs :=
  matches_iff check_7017398b2769_15 e cs
example : tests check_7017398b2769_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十九条（节选）　倡导绿色、文明、低碳、安全祭扫。
政策表述与事项
-/
def check_7017398b2769_29 : Rule := ⟨"", [.advocate], .none, "绿色、文明、低碳、安全祭扫"⟩
theorem rule_7017398b2769_29 (e : Evidence) (cs : List Claim) :
    review check_7017398b2769_29 e cs = .matchesText ↔ applies check_7017398b2769_29 e cs :=
  matches_iff check_7017398b2769_29 e cs
example : tests check_7017398b2769_29 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第三十二条（节选）　鼓励生产企业专门从事特定类别产品的生产，分类完善安全生产管理制度，提高产品工艺水平，促进安全生产和产品质量管理的专业化。
政策表述与事项
-/
def check_414fb8b19e32_32 : Rule := ⟨"", [.encourage], .none, "生产企业专门从事特定类别产品的生产，分类完善安全生产管理制度，提高产品工艺水平，促进安全生产和产品质量管理的专业化"⟩
theorem rule_414fb8b19e32_32 (e : Evidence) (cs : List Claim) :
    review check_414fb8b19e32_32 e cs = .matchesText ↔ applies check_414fb8b19e32_32 e cs :=
  matches_iff check_414fb8b19e32_32 e cs
example : tests check_414fb8b19e32_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十九条（节选）　倡导个人少用或者不用一次性日用品。
政策表述与事项
-/
def check_9a13eacbc090_19 : Rule := ⟨"", [.advocate], .none, "个人少用或者不用一次性日用品"⟩
theorem rule_9a13eacbc090_19 (e : Evidence) (cs : List Claim) :
    review check_9a13eacbc090_19 e cs = .matchesText ↔ applies check_9a13eacbc090_19 e cs :=
  matches_iff check_9a13eacbc090_19 e cs
example : tests check_9a13eacbc090_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十六条（节选）　倡导住宅小区和农村集中居住点管理责任人通过业主网络交流平台、公开栏等方式公开居（村）民生活垃圾分类投放情况。
政策表述与事项
-/
def check_9a13eacbc090_26 : Rule := ⟨"", [.advocate], .none, "住宅小区和农村集中居住点管理责任人通过业主网络交流平台、公开栏等方式公开居（村）民生活垃圾分类投放情况"⟩
theorem rule_9a13eacbc090_26 (e : Evidence) (cs : List Claim) :
    review check_9a13eacbc090_26 e cs = .matchesText ↔ applies check_9a13eacbc090_26 e cs :=
  matches_iff check_9a13eacbc090_26 e cs
example : tests check_9a13eacbc090_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十条（节选）　支持企业、科研机构、高等院校、行业协会等制定或者参与制定自动驾驶汽车相关团体标准和企业标准，参与制定国家标准、行业标准、地方标准。
政策表述与事项
-/
def check_4f34282a3343_10 : Rule := ⟨"", [.support], .none, "企业、科研机构、高等院校、行业协会等制定或者参与制定自动驾驶汽车相关团体标准和企业标准，参与制定国家标准、行业标准、地方标准"⟩
theorem rule_4f34282a3343_10 (e : Evidence) (cs : List Claim) :
    review check_4f34282a3343_10 e cs = .matchesText ↔ applies check_4f34282a3343_10 e cs :=
  matches_iff check_4f34282a3343_10 e cs
example : tests check_4f34282a3343_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十四条（节选）　鼓励通过举办研讨、交流、峰会、论坛等活动，开展自动驾驶汽车领域国内外交流与合作。
政策表述与事项
-/
def check_4f34282a3343_14 : Rule := ⟨"", [.encourage], .none, "通过举办研讨、交流、峰会、论坛等活动，开展自动驾驶汽车领域国内外交流与合作"⟩
theorem rule_4f34282a3343_14 (e : Evidence) (cs : List Claim) :
    review check_4f34282a3343_14 e cs = .matchesText ↔ applies check_4f34282a3343_14 e cs :=
  matches_iff check_4f34282a3343_14 e cs
example : tests check_4f34282a3343_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十五条（节选）　支持开展新业态技能培训，加速培育新兴岗位，促进劳动力市场动态平衡。
政策表述与事项
-/
def check_4f34282a3343_15 : Rule := ⟨"", [.support], .none, "开展新业态技能培训，加速培育新兴岗位，促进劳动力市场动态平衡"⟩
theorem rule_4f34282a3343_15 (e : Evidence) (cs : List Claim) :
    review check_4f34282a3343_15 e cs = .matchesText ↔ applies check_4f34282a3343_15 e cs :=
  matches_iff check_4f34282a3343_15 e cs
example : tests check_4f34282a3343_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十八条（节选）　支持通信运营企业建设适应自动驾驶汽车发展需求的通信网络，保障自动驾驶汽车专用无线电通信频段的安全应用。
政策表述与事项
-/
def check_4f34282a3343_18 : Rule := ⟨"", [.support], .none, "通信运营企业建设适应自动驾驶汽车发展需求的通信网络，保障自动驾驶汽车专用无线电通信频段的安全应用"⟩
theorem rule_4f34282a3343_18 (e : Evidence) (cs : List Claim) :
    review check_4f34282a3343_18 e cs = .matchesText ↔ applies check_4f34282a3343_18 e cs :=
  matches_iff check_4f34282a3343_18 e cs
example : tests check_4f34282a3343_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
