import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第七条（节选）　本市培育发展体育文化，弘扬中华体育精神和奥林匹克精神，倡导全龄友好的生活体育，广泛开展体育宣传，营造具有公园城市特色的体育健身社会氛围。
地方行动与政策成效分开记录
-/
def check_96e70077625b_7 : Rule :=
  ⟨"本市", ["培育"], "发展体育文化，弘扬中华体育精神和奥林匹克精神，倡导全龄友好的生活体育，广泛开展体育宣传，营造具有公园城市特色的体育健身社会氛围"⟩
theorem rule_96e70077625b_7 (e : Evidence) (f : String → Fact) :
    ((review check_96e70077625b_7 e).1 = .recorded ↔
      check_96e70077625b_7.verbs ≠ [] ∧ e.scope check_96e70077625b_7.context = .yes ∧
      e.sameSubject check_96e70077625b_7.subject = .yes ∧
      ∀ v ∈ check_96e70077625b_7.verbs, e.measure v check_96e70077625b_7.subject = .yes) ∧
    review check_96e70077625b_7 {e with outcome := f} = ((review check_96e70077625b_7 e).1, f check_96e70077625b_7.subject) :=
  ⟨recorded_iff check_96e70077625b_7 e, outcome_independent check_96e70077625b_7 e f⟩
example : tests check_96e70077625b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十条（节选）　本市坚持简约、安全、精彩办赛，统筹推进办赛、营城、兴业、惠民，积极举办国际、国内重大体育赛事，发展“成都马拉松”、“成都天府绿道国际自行车赛”等自主品牌赛事，高质量建设世界赛事名城。
地方行动与政策成效分开记录
-/
def check_96e70077625b_30 : Rule :=
  ⟨"本市", ["坚持"], "简约、安全、精彩办赛，统筹推进办赛、营城、兴业、惠民，积极举办国际、国内重大体育赛事，发展“成都马拉松”、“成都天府绿道国际自行车赛”等自主品牌赛事，高质量建设世界赛事名城"⟩
theorem rule_96e70077625b_30 (e : Evidence) (f : String → Fact) :
    ((review check_96e70077625b_30 e).1 = .recorded ↔
      check_96e70077625b_30.verbs ≠ [] ∧ e.scope check_96e70077625b_30.context = .yes ∧
      e.sameSubject check_96e70077625b_30.subject = .yes ∧
      ∀ v ∈ check_96e70077625b_30.verbs, e.measure v check_96e70077625b_30.subject = .yes) ∧
    review check_96e70077625b_30 {e with outcome := f} = ((review check_96e70077625b_30 e).1, f check_96e70077625b_30.subject) :=
  ⟨recorded_iff check_96e70077625b_30 e, outcome_independent check_96e70077625b_30 e f⟩
example : tests check_96e70077625b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十六条（节选）　本市支持发展体育制造业，鼓励企业积极研发智能运动装备、新兴运动装备、运动康复器材、运动食品饮料等体育产品。
地方行动与政策成效分开记录
-/
def check_96e70077625b_36 : Rule :=
  ⟨"本市", ["支持"], "发展体育制造业，鼓励企业积极研发智能运动装备、新兴运动装备、运动康复器材、运动食品饮料等体育产品"⟩
theorem rule_96e70077625b_36 (e : Evidence) (f : String → Fact) :
    ((review check_96e70077625b_36 e).1 = .recorded ↔
      check_96e70077625b_36.verbs ≠ [] ∧ e.scope check_96e70077625b_36.context = .yes ∧
      e.sameSubject check_96e70077625b_36.subject = .yes ∧
      ∀ v ∈ check_96e70077625b_36.verbs, e.measure v check_96e70077625b_36.subject = .yes) ∧
    review check_96e70077625b_36 {e with outcome := f} = ((review check_96e70077625b_36 e).1, f check_96e70077625b_36.subject) :=
  ⟨recorded_iff check_96e70077625b_36 e, outcome_independent check_96e70077625b_36 e f⟩
example : tests check_96e70077625b_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十条（节选）　本市鼓励人工智能、大数据、物联网、数字技术、信息通信技术等在体育装备制造、体育赛事、场馆管理、运动训练、体育社交传媒、市民健身消费等领域的运用，支持企业、高校、科研院所等搭建科技引领产业创新平台。
地方行动与政策成效分开记录
-/
def check_96e70077625b_40 : Rule :=
  ⟨"本市", ["鼓励"], "人工智能、大数据、物联网、数字技术、信息通信技术等在体育装备制造、体育赛事、场馆管理、运动训练、体育社交传媒、市民健身消费等领域的运用，支持企业、高校、科研院所等搭建科技引领产业创新平台"⟩
theorem rule_96e70077625b_40 (e : Evidence) (f : String → Fact) :
    ((review check_96e70077625b_40 e).1 = .recorded ↔
      check_96e70077625b_40.verbs ≠ [] ∧ e.scope check_96e70077625b_40.context = .yes ∧
      e.sameSubject check_96e70077625b_40.subject = .yes ∧
      ∀ v ∈ check_96e70077625b_40.verbs, e.measure v check_96e70077625b_40.subject = .yes) ∧
    review check_96e70077625b_40 {e with outcome := f} = ((review check_96e70077625b_40 e).1, f check_96e70077625b_40.subject) :=
  ⟨recorded_iff check_96e70077625b_40 e, outcome_independent check_96e70077625b_40 e f⟩
example : tests check_96e70077625b_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第九条（节选）　本市鼓励社会力量采取股份制、股份合作制或者政府和社会资本合作等模式投入养老服务业，促进养老服务业发展。
地方行动与政策成效分开记录
-/
def check_f429f881d0e9_9 : Rule :=
  ⟨"本市", ["鼓励"], "社会力量采取股份制、股份合作制或者政府和社会资本合作等模式投入养老服务业，促进养老服务业发展"⟩
theorem rule_f429f881d0e9_9 (e : Evidence) (f : String → Fact) :
    ((review check_f429f881d0e9_9 e).1 = .recorded ↔
      check_f429f881d0e9_9.verbs ≠ [] ∧ e.scope check_f429f881d0e9_9.context = .yes ∧
      e.sameSubject check_f429f881d0e9_9.subject = .yes ∧
      ∀ v ∈ check_f429f881d0e9_9.verbs, e.measure v check_f429f881d0e9_9.subject = .yes) ∧
    review check_f429f881d0e9_9 {e with outcome := f} = ((review check_f429f881d0e9_9 e).1, f check_f429f881d0e9_9.subject) :=
  ⟨recorded_iff check_f429f881d0e9_9 e, outcome_independent check_f429f881d0e9_9 e f⟩
example : tests check_f429f881d0e9_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十四条（节选）　加强对成都历史城区的传统格局、历史风貌和空间尺度的规划管控，构建传承创新、古今一体、别样精彩的历史文化景观风貌。
地方行动与政策成效分开记录
-/
def check_9bd4cf5abcf3_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对成都历史城区的传统格局、历史风貌和空间尺度的规划管控，构建传承创新、古今一体、别样精彩的历史文化景观风貌"⟩
theorem rule_9bd4cf5abcf3_44 (e : Evidence) (f : String → Fact) :
    ((review check_9bd4cf5abcf3_44 e).1 = .recorded ↔
      check_9bd4cf5abcf3_44.verbs ≠ [] ∧ e.scope check_9bd4cf5abcf3_44.context = .yes ∧
      e.sameSubject check_9bd4cf5abcf3_44.subject = .yes ∧
      ∀ v ∈ check_9bd4cf5abcf3_44.verbs, e.measure v check_9bd4cf5abcf3_44.subject = .yes) ∧
    review check_9bd4cf5abcf3_44 {e with outcome := f} = ((review check_9bd4cf5abcf3_44 e).1, f check_9bd4cf5abcf3_44.subject) :=
  ⟨recorded_iff check_9bd4cf5abcf3_44 e, outcome_independent check_9bd4cf5abcf3_44 e f⟩
example : tests check_9bd4cf5abcf3_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第三条（节选）　本市坚持优先发展公共交通，适度发展客运出租汽车的基本原则，实行巡游车和网约车错位发展和差异化经营，为社会公众提供安全、便捷、绿色的运输服务。
地方行动与政策成效分开记录
-/
def check_113683b3c590_3 : Rule :=
  ⟨"本市", ["坚持"], "优先发展公共交通，适度发展客运出租汽车的基本原则，实行巡游车和网约车错位发展和差异化经营，为社会公众提供安全、便捷、绿色的运输服务"⟩
theorem rule_113683b3c590_3 (e : Evidence) (f : String → Fact) :
    ((review check_113683b3c590_3 e).1 = .recorded ↔
      check_113683b3c590_3.verbs ≠ [] ∧ e.scope check_113683b3c590_3.context = .yes ∧
      e.sameSubject check_113683b3c590_3.subject = .yes ∧
      ∀ v ∈ check_113683b3c590_3.verbs, e.measure v check_113683b3c590_3.subject = .yes) ∧
    review check_113683b3c590_3 {e with outcome := f} = ((review check_113683b3c590_3 e).1, f check_113683b3c590_3.subject) :=
  ⟨recorded_iff check_113683b3c590_3 e, outcome_independent check_113683b3c590_3 e f⟩
example : tests check_113683b3c590_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第十四条（节选）　鼓励父母或者其他监护人接受学校和家庭教育机构的指导，学习未成年人安全保护方法，培养未成年人的自我保护意识和应对紧急事件的能力。
地方行动与政策成效分开记录
-/
def check_999769ae7558_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "父母或者其他监护人接受学校和家庭教育机构的指导，学习未成年人安全保护方法，培养未成年人的自我保护意识和应对紧急事件的能力"⟩
theorem rule_999769ae7558_14 (e : Evidence) (f : String → Fact) :
    ((review check_999769ae7558_14 e).1 = .recorded ↔
      check_999769ae7558_14.verbs ≠ [] ∧ e.scope check_999769ae7558_14.context = .yes ∧
      e.sameSubject check_999769ae7558_14.subject = .yes ∧
      ∀ v ∈ check_999769ae7558_14.verbs, e.measure v check_999769ae7558_14.subject = .yes) ∧
    review check_999769ae7558_14 {e with outcome := f} = ((review check_999769ae7558_14 e).1, f check_999769ae7558_14.subject) :=
  ⟨recorded_iff check_999769ae7558_14 e, outcome_independent check_999769ae7558_14 e f⟩
example : tests check_999769ae7558_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五条（节选）　推动物业服务与社区生活服务相融合，实现创新发展、协调发展、绿色发展、开放发展、共享发展，提升物业管理水平，营造全龄友好、幸福和谐的工作和生活环境。
地方行动与政策成效分开记录
-/
def check_82d30cd49249_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "物业服务与社区生活服务相融合，实现创新发展、协调发展、绿色发展、开放发展、共享发展，提升物业管理水平，营造全龄友好、幸福和谐的工作和生活环境"⟩
theorem rule_82d30cd49249_5 (e : Evidence) (f : String → Fact) :
    ((review check_82d30cd49249_5 e).1 = .recorded ↔
      check_82d30cd49249_5.verbs ≠ [] ∧ e.scope check_82d30cd49249_5.context = .yes ∧
      e.sameSubject check_82d30cd49249_5.subject = .yes ∧
      ∀ v ∈ check_82d30cd49249_5.verbs, e.measure v check_82d30cd49249_5.subject = .yes) ∧
    review check_82d30cd49249_5 {e with outcome := f} = ((review check_82d30cd49249_5 e).1, f check_82d30cd49249_5.subject) :=
  ⟨recorded_iff check_82d30cd49249_5 e, outcome_independent check_82d30cd49249_5 e f⟩
example : tests check_82d30cd49249_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十条（节选）　本市实行生活垃圾分类投放管理责任人（以下简称“管理责任人”）制度。
地方行动与政策成效分开记录
-/
def check_2a90d6335968_30 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人（以下简称“管理责任人”）制度"⟩
theorem rule_2a90d6335968_30 (e : Evidence) (f : String → Fact) :
    ((review check_2a90d6335968_30 e).1 = .recorded ↔
      check_2a90d6335968_30.verbs ≠ [] ∧ e.scope check_2a90d6335968_30.context = .yes ∧
      e.sameSubject check_2a90d6335968_30.subject = .yes ∧
      ∀ v ∈ check_2a90d6335968_30.verbs, e.measure v check_2a90d6335968_30.subject = .yes) ∧
    review check_2a90d6335968_30 {e with outcome := f} = ((review check_2a90d6335968_30 e).1, f check_2a90d6335968_30.subject) :=
  ⟨recorded_iff check_2a90d6335968_30 e, outcome_independent check_2a90d6335968_30 e f⟩
example : tests check_2a90d6335968_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三十二条（节选）　鼓励引进和发展文化创意、生活体验等定制化、精细化服务项目，推动居民生活消费方式由生存型、传统型、物质型向发展型、现代型、服务型转变。
地方行动与政策成效分开记录
-/
def check_67152250d4cb_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "引进和发展文化创意、生活体验等定制化、精细化服务项目，推动居民生活消费方式由生存型、传统型、物质型向发展型、现代型、服务型转变"⟩
theorem rule_67152250d4cb_32 (e : Evidence) (f : String → Fact) :
    ((review check_67152250d4cb_32 e).1 = .recorded ↔
      check_67152250d4cb_32.verbs ≠ [] ∧ e.scope check_67152250d4cb_32.context = .yes ∧
      e.sameSubject check_67152250d4cb_32.subject = .yes ∧
      ∀ v ∈ check_67152250d4cb_32.verbs, e.measure v check_67152250d4cb_32.subject = .yes) ∧
    review check_67152250d4cb_32 {e with outcome := f} = ((review check_67152250d4cb_32 e).1, f check_67152250d4cb_32.subject) :=
  ⟨recorded_iff check_67152250d4cb_32 e, outcome_independent check_67152250d4cb_32 e f⟩
example : tests check_67152250d4cb_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第四条（节选）　本市坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，推进科技创新中心建设。
地方行动与政策成效分开记录
-/
def check_74e310a9e7a9_4 : Rule :=
  ⟨"本市", ["坚持"], "面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，推进科技创新中心建设"⟩
theorem rule_74e310a9e7a9_4 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_4 e).1 = .recorded ↔
      check_74e310a9e7a9_4.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_4.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_4.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_4.verbs, e.measure v check_74e310a9e7a9_4.subject = .yes) ∧
    review check_74e310a9e7a9_4 {e with outcome := f} = ((review check_74e310a9e7a9_4 e).1, f check_74e310a9e7a9_4.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_4 e, outcome_independent check_74e310a9e7a9_4 e f⟩
example : tests check_74e310a9e7a9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十四条（节选）　本市建立高等院校、科研院所与产业功能区企业对接平台，收集发布科技创新成果清单和技术创新需求清单，推动形成优势互补、成果共享、风险共担的产学研用对接合作机制。
地方行动与政策成效分开记录
-/
def check_74e310a9e7a9_24 : Rule :=
  ⟨"本市", ["建立"], "高等院校、科研院所与产业功能区企业对接平台，收集发布科技创新成果清单和技术创新需求清单，推动形成优势互补、成果共享、风险共担的产学研用对接合作机制"⟩
theorem rule_74e310a9e7a9_24 (e : Evidence) (f : String → Fact) :
    ((review check_74e310a9e7a9_24 e).1 = .recorded ↔
      check_74e310a9e7a9_24.verbs ≠ [] ∧ e.scope check_74e310a9e7a9_24.context = .yes ∧
      e.sameSubject check_74e310a9e7a9_24.subject = .yes ∧
      ∀ v ∈ check_74e310a9e7a9_24.verbs, e.measure v check_74e310a9e7a9_24.subject = .yes) ∧
    review check_74e310a9e7a9_24 {e with outcome := f} = ((review check_74e310a9e7a9_24 e).1, f check_74e310a9e7a9_24.subject) :=
  ⟨recorded_iff check_74e310a9e7a9_24 e, outcome_independent check_74e310a9e7a9_24 e f⟩
example : tests check_74e310a9e7a9_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十五条（节选）　本市积极推广太阳能、生物质能、地热能、空气源与地源热泵等可再生能源利用技术，以及围护结构保温隔热、雨水集蓄利用、再生水利用等节能、节水技术应用，推广适宜本地区的楼宇智能化产品、室内环境产品、透水产品、高效节能照明产品等绿色产品。
地方行动与政策成效分开记录
-/
def check_f0914e60044f_35 : Rule :=
  ⟨"本市积极", ["推广"], "太阳能、生物质能、地热能、空气源与地源热泵等可再生能源利用技术，以及围护结构保温隔热、雨水集蓄利用、再生水利用等节能、节水技术应用，推广适宜本地区的楼宇智能化产品、室内环境产品、透水产品、高效节能照明产品等绿色产品"⟩
theorem rule_f0914e60044f_35 (e : Evidence) (f : String → Fact) :
    ((review check_f0914e60044f_35 e).1 = .recorded ↔
      check_f0914e60044f_35.verbs ≠ [] ∧ e.scope check_f0914e60044f_35.context = .yes ∧
      e.sameSubject check_f0914e60044f_35.subject = .yes ∧
      ∀ v ∈ check_f0914e60044f_35.verbs, e.measure v check_f0914e60044f_35.subject = .yes) ∧
    review check_f0914e60044f_35 {e with outcome := f} = ((review check_f0914e60044f_35 e).1, f check_f0914e60044f_35.subject) :=
  ⟨recorded_iff check_f0914e60044f_35 e, outcome_independent check_f0914e60044f_35 e f⟩
example : tests check_f0914e60044f_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第四十五条（节选）　本市鼓励职业院校与国外职业教育机构合作，引进先进的职业教育理念、标准、课程，开展联合办学、教师交流、学生交换，培养国际化技术技能人才。
地方行动与政策成效分开记录
-/
def check_76cf1a8fa0d1_45 : Rule :=
  ⟨"本市", ["鼓励"], "职业院校与国外职业教育机构合作，引进先进的职业教育理念、标准、课程，开展联合办学、教师交流、学生交换，培养国际化技术技能人才"⟩
theorem rule_76cf1a8fa0d1_45 (e : Evidence) (f : String → Fact) :
    ((review check_76cf1a8fa0d1_45 e).1 = .recorded ↔
      check_76cf1a8fa0d1_45.verbs ≠ [] ∧ e.scope check_76cf1a8fa0d1_45.context = .yes ∧
      e.sameSubject check_76cf1a8fa0d1_45.subject = .yes ∧
      ∀ v ∈ check_76cf1a8fa0d1_45.verbs, e.measure v check_76cf1a8fa0d1_45.subject = .yes) ∧
    review check_76cf1a8fa0d1_45 {e with outcome := f} = ((review check_76cf1a8fa0d1_45 e).1, f check_76cf1a8fa0d1_45.subject) :=
  ⟨recorded_iff check_76cf1a8fa0d1_45 e, outcome_independent check_76cf1a8fa0d1_45 e f⟩
example : tests check_76cf1a8fa0d1_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十七条（节选）　本市实行食用农产品质量安全市场准入制度。
地方行动与政策成效分开记录
-/
def check_1c42001855f0_17 : Rule :=
  ⟨"本市", ["实行"], "食用农产品质量安全市场准入制度"⟩
theorem rule_1c42001855f0_17 (e : Evidence) (f : String → Fact) :
    ((review check_1c42001855f0_17 e).1 = .recorded ↔
      check_1c42001855f0_17.verbs ≠ [] ∧ e.scope check_1c42001855f0_17.context = .yes ∧
      e.sameSubject check_1c42001855f0_17.subject = .yes ∧
      ∀ v ∈ check_1c42001855f0_17.verbs, e.measure v check_1c42001855f0_17.subject = .yes) ∧
    review check_1c42001855f0_17 {e with outcome := f} = ((review check_1c42001855f0_17 e).1, f check_1c42001855f0_17.subject) :=
  ⟨recorded_iff check_1c42001855f0_17 e, outcome_independent check_1c42001855f0_17 e f⟩
example : tests check_1c42001855f0_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
