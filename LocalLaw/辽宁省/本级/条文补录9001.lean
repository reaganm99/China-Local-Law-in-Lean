import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十九条（节选）　居家养老服务主要是政府和社会力量通过上门、远程支持等方式，为老年人在其住所内提供生活照料、康复护理等照护服务以及其他支持性服务。
列明手段与对应事项核对
-/
def check_a83ad8cdf931_19 : Rule :=
  ⟨"居家养老服务主要是政府和社会力量通过", ["上门", "远程支持"], "方式", "为老年人在其住所内提供生活照料、康复护理等照护服务以及其他支持性服务"⟩
theorem rule_a83ad8cdf931_19 (e : Evidence) :
    review check_a83ad8cdf931_19 e = .listed ↔ matched check_a83ad8cdf931_19 e :=
  listed_iff check_a83ad8cdf931_19 e
example : tests check_a83ad8cdf931_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十六条（节选）　农业生产经营组织和农业劳动者应因地制宜地采取粮草间作、秸秆还田、增施有机肥料等措施保养耕地，
列明手段与对应事项核对
-/
def check_fab2807a45f4_26 : Rule :=
  ⟨"农业生产经营组织和农业劳动者应因地制宜地采取", ["粮草间作", "秸秆还田", "增施有机肥料"], "措施", "保养耕地"⟩
theorem rule_fab2807a45f4_26 (e : Evidence) :
    review check_fab2807a45f4_26 e = .listed ↔ matched check_fab2807a45f4_26 e :=
  listed_iff check_fab2807a45f4_26 e
example : tests check_fab2807a45f4_26 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第十三条（节选）　（二）以设计、制作、代理、发布等方式提供广告；
列明手段与对应事项核对
-/
def check_cbac84cf4eac_13 : Rule :=
  ⟨"（二）以", ["设计", "制作", "代理", "发布"], "方式", "提供广告"⟩
theorem rule_cbac84cf4eac_13 (e : Evidence) :
    review check_cbac84cf4eac_13 e = .listed ↔ matched check_cbac84cf4eac_13 e :=
  listed_iff check_cbac84cf4eac_13 e
example : tests check_cbac84cf4eac_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第六条（节选）　省、市、县人民政府应当鼓励和支持学校、居民委员会、村民委员会和社会组织，通过举办家长学校、家长培训班等形式，进行家庭教育指导，
列明手段与对应事项核对
-/
def check_af323d6bc0c2_6 : Rule :=
  ⟨"省、市、县人民政府应当鼓励和支持学校、居民委员会、村民委员会和社会组织，通过", ["举办家长学校", "家长培训班"], "形式", "进行家庭教育指导"⟩
theorem rule_af323d6bc0c2_6 (e : Evidence) :
    review check_af323d6bc0c2_6 e = .listed ↔ matched check_af323d6bc0c2_6 e :=
  listed_iff check_af323d6bc0c2_6 e
example : tests check_af323d6bc0c2_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第六十三条（节选）　（三）巡游车电召服务是指巡游车根据乘客通过电信、互联网等方式提出的服务需求，
列明手段与对应事项核对
-/
def check_88b55be550a7_63 : Rule :=
  ⟨"（三）巡游车电召服务是指巡游车根据乘客通过", ["电信", "互联网"], "方式", "提出的服务需求"⟩
theorem rule_88b55be550a7_63 (e : Evidence) :
    review check_88b55be550a7_63 e = .listed ↔ matched check_88b55be550a7_63 e :=
  listed_iff check_88b55be550a7_63 e
example : tests check_88b55be550a7_63 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十五条（节选）　开发区应当加快产业结构优化，通过优化园区功能、强化产业链条、扶持重大项目、支持科技研发等措施，主动培育战略性新兴产业、先进制造业和现代服务业等，
列明手段与对应事项核对
-/
def check_520b224087ac_15 : Rule :=
  ⟨"开发区应当加快产业结构优化，通过", ["优化园区功能", "强化产业链条", "扶持重大项目", "支持科技研发"], "措施", "主动培育战略性新兴产业、先进制造业和现代服务业等"⟩
theorem rule_520b224087ac_15 (e : Evidence) :
    review check_520b224087ac_15 e = .listed ↔ matched check_520b224087ac_15 e :=
  listed_iff check_520b224087ac_15 e
example : tests check_520b224087ac_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十八条（节选）　鼓励档案馆开发利用馆藏档案，建立各类教育基地，通过开展专题展览、公益讲座、媒体宣传等活动，进行爱国主义、集体主义、中国特色社会主义教育，
列明手段与对应事项核对
-/
def check_d721387f8041_28 : Rule :=
  ⟨"鼓励档案馆开发利用馆藏档案，建立各类教育基地，通过", ["开展专题展览", "公益讲座", "媒体宣传"], "活动", "进行爱国主义、集体主义、中国特色社会主义教育"⟩
theorem rule_d721387f8041_28 (e : Evidence) :
    review check_d721387f8041_28 e = .listed ↔ matched check_d721387f8041_28 e :=
  listed_iff check_d721387f8041_28 e
example : tests check_d721387f8041_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十七条（节选）　城镇建设应当结合城市雨水、污水管网和排水设施改造，采用下凹式绿地、渗透式路面等措施，收集利用雨水，
列明手段与对应事项核对
-/
def check_cb89febb3c18_27 : Rule :=
  ⟨"城镇建设应当结合城市雨水、污水管网和排水设施改造，采用", ["下凹式绿地", "渗透式路面"], "措施", "收集利用雨水"⟩
theorem rule_cb89febb3c18_27 (e : Evidence) :
    review check_cb89febb3c18_27 e = .listed ↔ matched check_cb89febb3c18_27 e :=
  listed_iff check_cb89febb3c18_27 e
example : tests check_cb89febb3c18_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
