import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十一条（节选）　鼓励龙头企业建立产业链供应链数智化协作平台，共享信息，实现供需数据对接和协同生产。
政策表述与事项
-/
def check_5098b20a3cfb_11 : Rule := ⟨"", [.encourage], .none, "龙头企业建立产业链供应链数智化协作平台，共享信息，实现供需数据对接和协同生产"⟩
theorem rule_5098b20a3cfb_11 (e : Evidence) (cs : List Claim) :
    review check_5098b20a3cfb_11 e cs = .matchesText ↔ applies check_5098b20a3cfb_11 e cs :=
  matches_iff check_5098b20a3cfb_11 e cs
example : tests check_5098b20a3cfb_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十条（节选）　鼓励公民、法人或者其他组织投资、捐资建设城市市容和环境卫生设施，建立多元化的投资融资机制，并依法保障投资者、捐资者的合法权益。
政策表述与事项
-/
def check_cd9587d1fa35_10 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织投资、捐资建设城市市容和环境卫生设施，建立多元化的投资融资机制，并依法保障投资者、捐资者的合法权益"⟩
theorem rule_cd9587d1fa35_10 (e : Evidence) (cs : List Claim) :
    review check_cd9587d1fa35_10 e cs = .matchesText ↔ applies check_cd9587d1fa35_10 e cs :=
  matches_iff check_cd9587d1fa35_10 e cs
example : tests check_cd9587d1fa35_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第三条（节选）　鼓励和支持城市绿化的科学研究，推广应用适宜本市的植物种类。
政策表述与事项
-/
def check_0b0dd09056fd_3 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化的科学研究，推广应用适宜本市的植物种类"⟩
theorem rule_0b0dd09056fd_3 (e : Evidence) (cs : List Claim) :
    review check_0b0dd09056fd_3 e cs = .matchesText ↔ applies check_0b0dd09056fd_3 e cs :=
  matches_iff check_0b0dd09056fd_3 e cs
example : tests check_0b0dd09056fd_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第六条（节选）　鼓励、引导单位和个人以投资捐资、认种认养、志愿服务等方式参与城市绿化工作。
政策表述与事项
-/
def check_0b0dd09056fd_6 : Rule := ⟨"", [.encourage, .guide], .none, "单位和个人以投资捐资、认种认养、志愿服务等方式参与城市绿化工作"⟩
theorem rule_0b0dd09056fd_6 (e : Evidence) (cs : List Claim) :
    review check_0b0dd09056fd_6 e cs = .matchesText ↔ applies check_0b0dd09056fd_6 e cs :=
  matches_iff check_0b0dd09056fd_6 e cs
example : tests check_0b0dd09056fd_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十二条（节选）　鼓励和支持依托历史文化遗址遗迹、传统村落等文化资源，开展客家文化、广府文化、海上丝绸之路文化、侨文化、玉商文化、铜鼓文化、陶瓷文化等本市特色文化研究，推动研究成果在旅游规划、产品开发、服务提升、品牌培育等方面的创新应用。
政策表述与事项
-/
def check_7fd1e2458ee1_12 : Rule := ⟨"", [.encourage, .support], .none, "依托历史文化遗址遗迹、传统村落等文化资源，开展客家文化、广府文化、海上丝绸之路文化、侨文化、玉商文化、铜鼓文化、陶瓷文化等本市特色文化研究，推动研究成果在旅游规划、产品开发、服务提升、品牌培育等方面的创新应用"⟩
theorem rule_7fd1e2458ee1_12 (e : Evidence) (cs : List Claim) :
    review check_7fd1e2458ee1_12 e cs = .matchesText ↔ applies check_7fd1e2458ee1_12 e cs :=
  matches_iff check_7fd1e2458ee1_12 e cs
example : tests check_7fd1e2458ee1_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十六条（节选）　鼓励和支持依托中医药、香料、森林、温泉等地方特色资源，开发中医药保健、药膳食疗、芳香疗养、森林康养、温泉疗愈等康养旅游产品与服务，推动健康养生与旅游业深度融合，培育旅游消费新场景。
政策表述与事项
-/
def check_7fd1e2458ee1_16 : Rule := ⟨"", [.encourage, .support], .none, "依托中医药、香料、森林、温泉等地方特色资源，开发中医药保健、药膳食疗、芳香疗养、森林康养、温泉疗愈等康养旅游产品与服务，推动健康养生与旅游业深度融合，培育旅游消费新场景"⟩
theorem rule_7fd1e2458ee1_16 (e : Evidence) (cs : List Claim) :
    review check_7fd1e2458ee1_16 e cs = .matchesText ↔ applies check_7fd1e2458ee1_16 e cs :=
  matches_iff check_7fd1e2458ee1_16 e cs
example : tests check_7fd1e2458ee1_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十七条（节选）　鼓励和支持依托乡村自然景观、民俗文化、传统农耕等资源，打造乡村旅游重点村、特色小镇，建设乡村旅游休闲度假区、农业观光体验园、民俗文化展示馆等项目，提升乡村旅游的休闲文化体验。
政策表述与事项
-/
def check_7fd1e2458ee1_17 : Rule := ⟨"", [.encourage, .support], .none, "依托乡村自然景观、民俗文化、传统农耕等资源，打造乡村旅游重点村、特色小镇，建设乡村旅游休闲度假区、农业观光体验园、民俗文化展示馆等项目，提升乡村旅游的休闲文化体验"⟩
theorem rule_7fd1e2458ee1_17 (e : Evidence) (cs : List Claim) :
    review check_7fd1e2458ee1_17 e cs = .matchesText ↔ applies check_7fd1e2458ee1_17 e cs :=
  matches_iff check_7fd1e2458ee1_17 e cs
example : tests check_7fd1e2458ee1_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十八条（节选）　鼓励和支持依托传统制造业、特色轻工业等工业资源，建设工业文化主题博物馆、工业文化创意街区，设立体验馆、展示馆，开发工业文化创意产品，推动工业文化与旅游业深度融合。
政策表述与事项
-/
def check_7fd1e2458ee1_18 : Rule := ⟨"", [.encourage, .support], .none, "依托传统制造业、特色轻工业等工业资源，建设工业文化主题博物馆、工业文化创意街区，设立体验馆、展示馆，开发工业文化创意产品，推动工业文化与旅游业深度融合"⟩
theorem rule_7fd1e2458ee1_18 (e : Evidence) (cs : List Claim) :
    review check_7fd1e2458ee1_18 e cs = .matchesText ↔ applies check_7fd1e2458ee1_18 e cs :=
  matches_iff check_7fd1e2458ee1_18 e cs
example : tests check_7fd1e2458ee1_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十五条（节选）　鼓励和支持发展夜间旅游经济，合理利用城市夜间景观、商业设施、特色餐饮等优势要素，规划建设夜间旅游消费集聚区。
政策表述与事项
-/
def check_7fd1e2458ee1_25 : Rule := ⟨"", [.encourage, .support], .none, "发展夜间旅游经济，合理利用城市夜间景观、商业设施、特色餐饮等优势要素，规划建设夜间旅游消费集聚区"⟩
theorem rule_7fd1e2458ee1_25 (e : Evidence) (cs : List Claim) :
    review check_7fd1e2458ee1_25 e cs = .matchesText ↔ applies check_7fd1e2458ee1_25 e cs :=
  matches_iff check_7fd1e2458ee1_25 e cs
example : tests check_7fd1e2458ee1_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十六条（节选）　鼓励和支持运用现代数字技术提升非物质文化遗产展示、影视制作、文艺创作、数字文博、音乐会、实景秀等文化体验，利用网络直播、短视频平台等开展线上旅游展示和宣传推广。
政策表述与事项
-/
def check_7fd1e2458ee1_26 : Rule := ⟨"", [.encourage, .support], .none, "运用现代数字技术提升非物质文化遗产展示、影视制作、文艺创作、数字文博、音乐会、实景秀等文化体验，利用网络直播、短视频平台等开展线上旅游展示和宣传推广"⟩
theorem rule_7fd1e2458ee1_26 (e : Evidence) (cs : List Claim) :
    review check_7fd1e2458ee1_26 e cs = .matchesText ↔ applies check_7fd1e2458ee1_26 e cs :=
  matches_iff check_7fd1e2458ee1_26 e cs
example : tests check_7fd1e2458ee1_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第七条（节选）　鼓励和支持人民团体、社会组织、企业事业单位、个人等社会各方面参与乡村法治宣传、人民调解、平安建设等活动，共同推进法治乡村建设。
政策表述与事项
-/
def check_64aa5dbb1016_7 : Rule := ⟨"", [.encourage, .support], .none, "人民团体、社会组织、企业事业单位、个人等社会各方面参与乡村法治宣传、人民调解、平安建设等活动，共同推进法治乡村建设"⟩
theorem rule_64aa5dbb1016_7 (e : Evidence) (cs : List Claim) :
    review check_64aa5dbb1016_7 e cs = .matchesText ↔ applies check_64aa5dbb1016_7 e cs :=
  matches_iff check_64aa5dbb1016_7 e cs
example : tests check_64aa5dbb1016_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
