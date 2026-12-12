import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十条（节选）　重点公园和历史文化名园内文物保护单位的维护、修缮以及历史文化遗址、遗迹的保护等工作，应当遵守国家、自治区和本市有关文物保护的法律、法规。
遵守执行核对
-/
def check_136b1c01fea5_20 : Rule := ⟨"重点公园和历史文化名园内文物保护单位的维护、修缮以及历史文化遗址、遗迹的保护等工作，", none, .observe, "国家、自治区和本市有关文物保护的法律、法规",
    "国家、自治区和本市有关文物保护的法律、法规", [], none⟩
theorem rule_136b1c01fea5_20 (e : Evidence) :
    review check_136b1c01fea5_20 e = .unmet ↔ gap check_136b1c01fea5_20 e :=
  gap_iff check_136b1c01fea5_20 e
example : tests check_136b1c01fea5_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设，必须遵守本条例。
遵守执行核对
-/
def check_1b8f1ea5abd0_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行各项建设，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1b8f1ea5abd0_2 (e : Evidence) :
    review check_1b8f1ea5abd0_2 e = .unmet ↔ gap check_1b8f1ea5abd0_2 e :=
  gap_iff check_1b8f1ea5abd0_2 e
example : tests check_1b8f1ea5abd0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第二条（节选）　在本市行政区域内从事城市供热的规划、建设、经营、管理活动的单位、个人和热用户应当遵守本条例。
遵守执行核对
-/
def check_7643bc850a98_2 : Rule := ⟨"在本市行政区域内从事城市供热的规划、建设、经营、管理活动的单位、个人和热用户", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7643bc850a98_2 (e : Evidence) :
    review check_7643bc850a98_2 e = .unmet ↔ gap check_7643bc850a98_2 e :=
  gap_iff check_7643bc850a98_2 e
example : tests check_7643bc850a98_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十八条（节选）　城市道路照明设施附近的树木，距带电物体的安全距离应当符合国家规定。
符合要求核对
-/
def check_bf4c1a855f11_28 : Rule := ⟨"城市道路照明设施附近的树木，距带电物体的安全距离", none, .matchRule, "国家规定",
    "国家规定", [], none⟩
theorem rule_bf4c1a855f11_28 (e : Evidence) :
    review check_bf4c1a855f11_28 e = .unmet ↔ gap check_bf4c1a855f11_28 e :=
  gap_iff check_bf4c1a855f11_28 e
example : tests check_bf4c1a855f11_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第七条（节选）　新建、改建、扩建建设项目，应当符合建筑外墙外保温工程防火技术规程的要求。
符合要求核对
-/
def check_7a9044e63150_7 : Rule := ⟨"新建、改建、扩建建设项目，", none, .matchRule, "建筑外墙外保温工程防火技术规程的要求",
    "建筑外墙外保温工程防火技术规程的要求", [], none⟩
theorem rule_7a9044e63150_7 (e : Evidence) :
    review check_7a9044e63150_7 e = .unmet ↔ gap check_7a9044e63150_7 e :=
  gap_iff check_7a9044e63150_7 e
example : tests check_7a9044e63150_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十六条（节选）　施工图设计文件审查机构应当按照建筑节能标准对施工图设计文件进行审查；
依规办理核对
-/
def check_7a9044e63150_16 : Rule := ⟨"施工图设计文件审查机构", none, .applyRule, "建筑节能标准",
    "建筑节能标准", [], some "对施工图设计文件进行审查"⟩
theorem rule_7a9044e63150_16 (e : Evidence) :
    review check_7a9044e63150_16 e = .unmet ↔ gap check_7a9044e63150_16 e :=
  gap_iff check_7a9044e63150_16 e
example : tests check_7a9044e63150_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第二条（节选）　在本市行政区域内从事房地产经纪活动，应当遵守本条例。
遵守执行核对
-/
def check_8ceb8cde86d1_2 : Rule := ⟨"在本市行政区域内从事房地产经纪活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8ceb8cde86d1_2 (e : Evidence) :
    review check_8ceb8cde86d1_2 e = .unmet ↔ gap check_8ceb8cde86d1_2 e :=
  gap_iff check_8ceb8cde86d1_2 e
example : tests check_8ceb8cde86d1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十三条（节选）　实施封井或者回填，应当符合国家有关技术标准。
符合要求核对
-/
def check_7a952116babf_23 : Rule := ⟨"实施封井或者回填，", none, .matchRule, "国家有关技术标准",
    "国家有关技术标准", [], none⟩
theorem rule_7a952116babf_23 (e : Evidence) :
    review check_7a952116babf_23 e = .unmet ↔ gap check_7a952116babf_23 e :=
  gap_iff check_7a952116babf_23 e
example : tests check_7a952116babf_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十四条（节选）　开发区内从事投资、生产、经营、管理、服务等活动的企业、事业单位及个人，应当遵守法律、法规。
遵守执行核对
-/
def check_d8d1d272783e_14 : Rule := ⟨"开发区内从事投资、生产、经营、管理、服务等活动的企业、事业单位及个人，", none, .observe, "法律、法规",
    "法律、法规", [], none⟩
theorem rule_d8d1d272783e_14 (e : Evidence) :
    review check_d8d1d272783e_14 e = .unmet ↔ gap check_d8d1d272783e_14 e :=
  gap_iff check_d8d1d272783e_14 e
example : tests check_d8d1d272783e_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
