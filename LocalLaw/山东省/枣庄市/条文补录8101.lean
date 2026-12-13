import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十条（节选）　有关部门应当为市场主体提供用工指导、法律政策咨询、劳动关系协调等服务，
为字限定与同案行为核对
-/
def check_41a42e14d482_20 : Rule :=
  ⟨"有关部门", false, .forParty, "市场主体", "提供", "用工指导、法律政策咨询、劳动关系协调等服务"⟩
theorem rule_41a42e14d482_20 (e : Evidence) :
    review check_41a42e14d482_20 e = .matched ↔ confirmed check_41a42e14d482_20 e :=
  matched_iff check_41a42e14d482_20 e
example : tests check_41a42e14d482_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十八条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的地方性法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_1a1ff0c24bb8_68 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题的地方性法规询问", "进行", "研究予以答复"⟩
theorem rule_1a1ff0c24bb8_68 (e : Evidence) :
    review check_1a1ff0c24bb8_68 e = .matched ↔ confirmed check_1a1ff0c24bb8_68 e :=
  matched_iff check_1a1ff0c24bb8_68 e
example : tests check_1a1ff0c24bb8_68 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十四条（节选）　城市新建、改建、扩建工程项目和开发住宅小区项目的附属绿化工程应当在主体工程建成后六个月内完成。
在字限定与同案行为核对
-/
def check_51c709f4ad2e_14 : Rule :=
  ⟨"城市新建、改建、扩建工程项目和开发住宅小区项目的附属绿化工程", false, .setting, "主体工程建成后六个月内", "完成", ""⟩
theorem rule_51c709f4ad2e_14 (e : Evidence) :
    review check_51c709f4ad2e_14 e = .matched ↔ confirmed check_51c709f4ad2e_14 e :=
  matched_iff check_51c709f4ad2e_14 e
example : tests check_51c709f4ad2e_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十六条（节选）　文化和旅游、自然资源和规划、交通运输、生态环境、城乡水务、城市管理等部门应当对大运河文化遗产实施日常巡查，
对字限定与同案行为核对
-/
def check_fbddfb168f8a_26 : Rule :=
  ⟨"文化和旅游、自然资源和规划、交通运输、生态环境、城乡水务、城市管理等部门", false, .regarding, "大运河文化遗产", "实施", "日常巡查"⟩
theorem rule_fbddfb168f8a_26 (e : Evidence) :
    review check_fbddfb168f8a_26 e = .matched ↔ confirmed check_fbddfb168f8a_26 e :=
  matched_iff check_fbddfb168f8a_26 e
example : tests check_fbddfb168f8a_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十九条（节选）　市、区（市）人民政府应当与大运河沿线相关地市加强跨区域文化遗产挖掘研究合作，
与字限定与同案行为核对
-/
def check_fbddfb168f8a_39 : Rule :=
  ⟨"市、区（市）人民政府", false, .withParty, "大运河沿线相关地市", "加强", "跨区域文化遗产挖掘研究合作"⟩
theorem rule_fbddfb168f8a_39 (e : Evidence) :
    review check_fbddfb168f8a_39 e = .matched ↔ confirmed check_fbddfb168f8a_39 e :=
  matched_iff check_fbddfb168f8a_39 e
example : tests check_fbddfb168f8a_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第四十条（节选）　镇人民政府、街道办事处、村（居）民委员会应当对辖区内的山体进行巡护，
对字限定与同案行为核对
-/
def check_0970d1bafc92_40 : Rule :=
  ⟨"镇人民政府、街道办事处、村（居）民委员会", false, .regarding, "辖区内的山体", "进行", "巡护"⟩
theorem rule_0970d1bafc92_40 (e : Evidence) :
    review check_0970d1bafc92_40 e = .matched ↔ confirmed check_0970d1bafc92_40 e :=
  matched_iff check_0970d1bafc92_40 e
example : tests check_0970d1bafc92_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十五条（节选）　在燃气设施保护范围内，建设单位或者施工单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全的活动，应当与燃气经营企业共同制定燃气设施保护方案，
与字限定与同案行为核对
-/
def check_82a418a2be96_35 : Rule :=
  ⟨"在燃气设施保护范围内，建设单位或者施工单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全的活动，", false, .withParty, "燃气经营企业", "共同", "制定燃气设施保护方案"⟩
theorem rule_82a418a2be96_35 (e : Evidence) :
    review check_82a418a2be96_35 e = .matched ↔ confirmed check_82a418a2be96_35 e :=
  matched_iff check_82a418a2be96_35 e
example : tests check_82a418a2be96_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
