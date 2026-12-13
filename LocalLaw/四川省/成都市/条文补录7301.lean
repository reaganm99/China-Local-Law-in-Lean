import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二条（节选）　本条例所称公园，是指具有休憩娱乐、游览观赏和防灾避险功能，有较完善的设施和良好的绿化环境，并向公众开放的具有城市公益性基础设施性质的场所。
定义的属类与限定语核对
-/
def check_150ddaea0c1c_2 : Rule :=
  ⟨"公园", "具有休憩娱乐、游览观赏和防灾避险功能，有较完善的设施和良好的绿化环境，并向公众开放的具有城市公益性基础设施性质", "场所", []⟩
theorem rule_150ddaea0c1c_2 (e : Evidence) :
    review check_150ddaea0c1c_2 e = .matched ↔ fits check_150ddaea0c1c_2 e :=
  matched_iff check_150ddaea0c1c_2 e
example : tests check_150ddaea0c1c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三条（节选）　本条例所称历史文化街区，是指经市人民政府确定公布的具有较高历史文化、科学、艺术价值或者较好地体现成都某一历史时期传统风貌、地域文化特征的建筑集中成片，历史遗存较为丰富，传统格局和历史文化风貌保存较为完整的区域。
定义的属类与限定语核对
-/
def check_25e98c4a04dc_3 : Rule :=
  ⟨"历史文化街区", "经市人民政府确定公布的具有较高历史文化、科学、艺术价值或者较好地体现成都某一历史时期传统风貌、地域文化特征的建筑集中成片，历史遗存较为丰富，传统格局和历史文化风貌保存较为完整", "区域", []⟩
theorem rule_25e98c4a04dc_3 (e : Evidence) :
    review check_25e98c4a04dc_3 e = .matched ↔ fits check_25e98c4a04dc_3 e :=
  matched_iff check_25e98c4a04dc_3 e
example : tests check_25e98c4a04dc_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第三条（节选）　本规定所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_986f4c53a5f9_3 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_986f4c53a5f9_3 (e : Evidence) :
    review check_986f4c53a5f9_3 e = .matched ↔ fits check_986f4c53a5f9_3 e :=
  matched_iff check_986f4c53a5f9_3 e
example : tests check_986f4c53a5f9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第三十六条（节选）　本条例所称园林绿地，是指建设用地范围内以自然植被和人工植被为主要存在形态的绿化用地。
定义的属类与限定语核对
-/
def check_09c8087cfe6e_36 : Rule :=
  ⟨"园林绿地", "建设用地范围内以自然植被和人工植被为主要存在形态", "绿化用地", []⟩
theorem rule_09c8087cfe6e_36 (e : Evidence) :
    review check_09c8087cfe6e_36 e = .matched ↔ fits check_09c8087cfe6e_36 e :=
  matched_iff check_09c8087cfe6e_36 e
example : tests check_09c8087cfe6e_36 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第三条（节选）　本条例所称城市管理综合行政执法，是指市和区（市）县城市管理综合行政执法部门依法行使有关部门在城市管理领域的全部或者部分行政处罚权及采取相关的行政检查、行政强制措施的行为。
定义的属类与限定语核对
-/
def check_0828bd8d83dc_3 : Rule :=
  ⟨"城市管理综合行政执法", "市和区（市）县城市管理综合行政执法部门依法行使有关部门在城市管理领域的全部或者部分行政处罚权及采取相关的行政检查、行政强制措施", "行为", []⟩
theorem rule_0828bd8d83dc_3 (e : Evidence) :
    review check_0828bd8d83dc_3 e = .matched ↔ fits check_0828bd8d83dc_3 e :=
  matched_iff check_0828bd8d83dc_3 e
example : tests check_0828bd8d83dc_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第四十六条（节选）　本条例所称市政排水设施，是指主要供公众使用的排水设施。
定义的属类与限定语核对
-/
def check_c61c57343173_46 : Rule :=
  ⟨"市政排水设施", "主要供公众使用", "排水设施", []⟩
theorem rule_c61c57343173_46 (e : Evidence) :
    review check_c61c57343173_46 e = .matched ↔ fits check_c61c57343173_46 e :=
  matched_iff check_c61c57343173_46 e
example : tests check_c61c57343173_46 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第三条（节选）　本条例所称市容管理，是指为了保持城市道路、公共场所、公共设施、城市照明和临街建（构）筑物、广告标志等处所和设施整洁完好所进行的管理活动。
定义的属类与限定语核对
-/
def check_20990d653258_3 : Rule :=
  ⟨"市容管理", "为了保持城市道路、公共场所、公共设施、城市照明和临街建（构）筑物、广告标志等处所和设施整洁完好所进行", "管理活动", []⟩
theorem rule_20990d653258_3 (e : Evidence) :
    review check_20990d653258_3 e = .matched ↔ fits check_20990d653258_3 e :=
  matched_iff check_20990d653258_3 e
example : tests check_20990d653258_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第三条（节选）　本条例所称建设施工现场，是指各类房屋建筑和市政基础设施工程及其附属设施的建造、装修装饰和与其配套的线路、管道、设备的安装等施工活动的场地。
定义的属类与限定语核对
-/
def check_d299359a93b4_3 : Rule :=
  ⟨"建设施工现场", "各类房屋建筑和市政基础设施工程及其附属设施的建造、装修装饰和与其配套的线路、管道、设备的安装等施工活动", "场地", []⟩
theorem rule_d299359a93b4_3 (e : Evidence) :
    review check_d299359a93b4_3 e = .matched ↔ fits check_d299359a93b4_3 e :=
  matched_iff check_d299359a93b4_3 e
example : tests check_d299359a93b4_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者出于自愿，由志愿者组织和志愿者所实施的非营利性的社会公益行为。
定义的属类与限定语核对
-/
def check_f8cb3d6c8e7b_3 : Rule :=
  ⟨"志愿服务", "志愿者出于自愿，由志愿者组织和志愿者所实施的非营利性", "社会公益行为", []⟩
theorem rule_f8cb3d6c8e7b_3 (e : Evidence) :
    review check_f8cb3d6c8e7b_3 e = .matched ↔ fits check_f8cb3d6c8e7b_3 e :=
  matched_iff check_f8cb3d6c8e7b_3 e
example : tests check_f8cb3d6c8e7b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第四条（节选）　本条例所称志愿者组织是指依法在民政部门登记注册、专门从事志愿服务的公益性社会团体。
定义的属类与限定语核对
-/
def check_f8cb3d6c8e7b_4 : Rule :=
  ⟨"志愿者组织", "依法在民政部门登记注册、专门从事志愿服务", "公益性社会团体", []⟩
theorem rule_f8cb3d6c8e7b_4 (e : Evidence) :
    review check_f8cb3d6c8e7b_4 e = .matched ↔ fits check_f8cb3d6c8e7b_4 e :=
  matched_iff check_f8cb3d6c8e7b_4 e
example : tests check_f8cb3d6c8e7b_4 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第五条（节选）　本条例所称志愿者是指在志愿者组织登记注册并参与志愿服务的自然人。
定义的属类与限定语核对
-/
def check_f8cb3d6c8e7b_5 : Rule :=
  ⟨"志愿者", "在志愿者组织登记注册并参与志愿服务", "自然人", []⟩
theorem rule_f8cb3d6c8e7b_5 (e : Evidence) :
    review check_f8cb3d6c8e7b_5 e = .matched ↔ fits check_f8cb3d6c8e7b_5 e :=
  matched_iff check_f8cb3d6c8e7b_5 e
example : tests check_f8cb3d6c8e7b_5 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三条（节选）　本条例所称法律援助，是指由市和区（市）县人民政府设立的法律援助机构，组织法律援助服务机构以及法律援助人员，为受援人提供无偿法律服务的活动。
定义的属类与限定语核对
-/
def check_05f22fa19209_3 : Rule :=
  ⟨"法律援助", "由市和区（市）县人民政府设立的法律援助机构，组织法律援助服务机构以及法律援助人员，为受援人提供无偿法律服务", "活动", []⟩
theorem rule_05f22fa19209_3 (e : Evidence) :
    review check_05f22fa19209_3 e = .matched ↔ fits check_05f22fa19209_3 e :=
  matched_iff check_05f22fa19209_3 e
example : tests check_05f22fa19209_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第三条（节选）　本规定所称爱国卫生，是指政府领导，全社会参与，旨在强化社会卫生意识，改善城乡卫生条件，控制和消除危害健康因素，提高环境卫生质量、生活卫生质量和人民健康水平的群众性卫生活动。
定义的属类与限定语核对
-/
def check_d5860e7b2867_3 : Rule :=
  ⟨"爱国卫生", "政府领导，全社会参与，旨在强化社会卫生意识，改善城乡卫生条件，控制和消除危害健康因素，提高环境卫生质量、生活卫生质量和人民健康水平", "群众性卫生活动", []⟩
theorem rule_d5860e7b2867_3 (e : Evidence) :
    review check_d5860e7b2867_3 e = .matched ↔ fits check_d5860e7b2867_3 e :=
  matched_iff check_d5860e7b2867_3 e
example : tests check_d5860e7b2867_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第三条（节选）　本条例所称物业管理，是指业主自行管理或者通过选聘物业服务人等方式，对物业管理区域内的建筑物及其附属设施、相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和秩序的活动。
定义的属类与限定语核对
-/
def check_82d30cd49249_3 : Rule :=
  ⟨"物业管理", "业主自行管理或者通过选聘物业服务人等方式，对物业管理区域内的建筑物及其附属设施、相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和秩序", "活动", []⟩
theorem rule_82d30cd49249_3 (e : Evidence) :
    review check_82d30cd49249_3 e = .matched ↔ fits check_82d30cd49249_3 e :=
  matched_iff check_82d30cd49249_3 e
example : tests check_82d30cd49249_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第五十条（节选）　本条例所称高层建筑，是指层数为七层以上的住宅建筑和建筑高度超过二十四米的公共建筑。
定义的属类与限定语核对
-/
def check_ab30fc61aa5b_50 : Rule :=
  ⟨"高层建筑", "层数为七层以上的住宅建筑和建筑高度超过二十四米", "公共建筑", []⟩
theorem rule_ab30fc61aa5b_50 (e : Evidence) :
    review check_ab30fc61aa5b_50 e = .matched ↔ fits check_ab30fc61aa5b_50 e :=
  matched_iff check_ab30fc61aa5b_50 e
example : tests check_ab30fc61aa5b_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三条（节选）　本条例所称社区教育，是指开发、利用各种教育资源，以社区居民为对象，开展的旨在丰富居民精神文化生活，提高居民素质、技能和生活质量，构建和谐社区的教育活动。
定义的属类与限定语核对
-/
def check_946588ca726c_3 : Rule :=
  ⟨"社区教育", "开发、利用各种教育资源，以社区居民为对象，开展的旨在丰富居民精神文化生活，提高居民素质、技能和生活质量，构建和谐社区", "教育活动", []⟩
theorem rule_946588ca726c_3 (e : Evidence) :
    review check_946588ca726c_3 e = .matched ↔ fits check_946588ca726c_3 e :=
  matched_iff check_946588ca726c_3 e
example : tests check_946588ca726c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
