import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十六条（节选）　鼓励和支持对历史风貌建筑和历史风貌建筑区进行保护传承、合理利用，发展文化和旅游产业。
政策表述与事项
-/
def check_05671ee0ffd9_46 : Rule := ⟨"", [.encourage, .support], .none, "对历史风貌建筑和历史风貌建筑区进行保护传承、合理利用，发展文化和旅游产业"⟩
theorem rule_05671ee0ffd9_46 (e : Evidence) (cs : List Claim) :
    review check_05671ee0ffd9_46 e cs = .matchesText ↔ applies check_05671ee0ffd9_46 e cs :=
  matches_iff check_05671ee0ffd9_46 e cs
example : tests check_05671ee0ffd9_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十九条（节选）　鼓励和支持依法设立长江文化、红色文化和白酒文化遗产保护的社会基金，捐赠相关文化遗产资料和实物，通过撰写、出版相关文章和著作等方式传播泸州历史文化。
政策表述与事项
-/
def check_7271edafc76c_29 : Rule := ⟨"", [.encourage, .support], .none, "依法设立长江文化、红色文化和白酒文化遗产保护的社会基金，捐赠相关文化遗产资料和实物，通过撰写、出版相关文章和著作等方式传播泸州历史文化"⟩
theorem rule_7271edafc76c_29 (e : Evidence) (cs : List Claim) :
    review check_7271edafc76c_29 e cs = .matchesText ↔ applies check_7271edafc76c_29 e cs :=
  matches_iff check_7271edafc76c_29 e cs
example : tests check_7271edafc76c_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第三十一条（节选）　鼓励和支持公民实施与自身能力相符的见义勇为行为。
政策表述与事项
-/
def check_7271edafc76c_31 : Rule := ⟨"", [.encourage, .support], .none, "公民实施与自身能力相符的见义勇为行为"⟩
theorem rule_7271edafc76c_31 (e : Evidence) (cs : List Claim) :
    review check_7271edafc76c_31 e cs = .matchesText ↔ applies check_7271edafc76c_31 e cs :=
  matches_iff check_7271edafc76c_31 e cs
example : tests check_7271edafc76c_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第十七条（节选）　鼓励采取生活垃圾分类投放积分制、智能回收、监测评价等方式，促进单位、家庭和个人养成分类投放习惯，提高生活垃圾分类投放的准确率。
政策表述与事项
-/
def check_9ddc0d9a03f8_17 : Rule := ⟨"", [.encourage], .none, "采取生活垃圾分类投放积分制、智能回收、监测评价等方式，促进单位、家庭和个人养成分类投放习惯，提高生活垃圾分类投放的准确率"⟩
theorem rule_9ddc0d9a03f8_17 (e : Evidence) (cs : List Claim) :
    review check_9ddc0d9a03f8_17 e cs = .matchesText ↔ applies check_9ddc0d9a03f8_17 e cs :=
  matches_iff check_9ddc0d9a03f8_17 e cs
example : tests check_9ddc0d9a03f8_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第二十五条（节选）　鼓励和支持再生资源回收经营者在居民区、商场、超市等设置回收网点，开展定点回收和上门回收等服务。
政策表述与事项
-/
def check_9ddc0d9a03f8_25 : Rule := ⟨"", [.encourage, .support], .none, "再生资源回收经营者在居民区、商场、超市等设置回收网点，开展定点回收和上门回收等服务"⟩
theorem rule_9ddc0d9a03f8_25 (e : Evidence) (cs : List Claim) :
    review check_9ddc0d9a03f8_25 e cs = .matchesText ↔ applies check_9ddc0d9a03f8_25 e cs :=
  matches_iff check_9ddc0d9a03f8_25 e cs
example : tests check_9ddc0d9a03f8_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十四条（节选）　鼓励有条件的白酒文化生态保护区，在保持白酒历史文化遗产真实性、整体性和传承性的基础上，发展白酒文化产业和特色文化旅游活动。
政策表述与资格
-/
def check_98c468a8704c_34 : Rule := ⟨"", [.encourage], .qualification "有条件的", "白酒文化生态保护区，在保持白酒历史文化遗产真实性、整体性和传承性的基础上，发展白酒文化产业和特色文化旅游活动"⟩
theorem rule_98c468a8704c_34 (e : Evidence) (cs : List Claim) :
    review check_98c468a8704c_34 e cs = .matchesText ↔ applies check_98c468a8704c_34 e cs :=
  matches_iff check_98c468a8704c_34 e cs
example : tests check_98c468a8704c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十八条（节选）　鼓励和支持采用酒镇、酒庄等新形式，传承、创新和发展泸州白酒历史文化。
政策表述与事项
-/
def check_98c468a8704c_38 : Rule := ⟨"", [.encourage, .support], .none, "采用酒镇、酒庄等新形式，传承、创新和发展泸州白酒历史文化"⟩
theorem rule_98c468a8704c_38 (e : Evidence) (cs : List Claim) :
    review check_98c468a8704c_38 e cs = .matchesText ↔ applies check_98c468a8704c_38 e cs :=
  matches_iff check_98c468a8704c_38 e cs
example : tests check_98c468a8704c_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四十条（节选）　鼓励普通高等院校、职业技术学校开设白酒传统酿造技艺特色专业和课程，为发展白酒传统酿造技艺培养人才。
政策表述与事项
-/
def check_98c468a8704c_40 : Rule := ⟨"", [.encourage], .none, "普通高等院校、职业技术学校开设白酒传统酿造技艺特色专业和课程，为发展白酒传统酿造技艺培养人才"⟩
theorem rule_98c468a8704c_40 (e : Evidence) (cs : List Claim) :
    review check_98c468a8704c_40 e cs = .matchesText ↔ applies check_98c468a8704c_40 e cs :=
  matches_iff check_98c468a8704c_40 e cs
example : tests check_98c468a8704c_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四十一条（节选）　鼓励和支持单位和个人从事泸州白酒历史文化遗产的研究、文艺创作，出版相关成果。
政策表述与事项
-/
def check_98c468a8704c_41 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人从事泸州白酒历史文化遗产的研究、文艺创作，出版相关成果"⟩
theorem rule_98c468a8704c_41 (e : Evidence) (cs : List Claim) :
    review check_98c468a8704c_41 e cs = .matchesText ↔ applies check_98c468a8704c_41 e cs :=
  matches_iff check_98c468a8704c_41 e cs
example : tests check_98c468a8704c_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四十二条（节选）　鼓励和支持所有人、管理人和使用人开展白酒历史文化遗产的科学技术研究，进行传播推广和成果转化。
政策表述与事项
-/
def check_98c468a8704c_42 : Rule := ⟨"", [.encourage, .support], .none, "所有人、管理人和使用人开展白酒历史文化遗产的科学技术研究，进行传播推广和成果转化"⟩
theorem rule_98c468a8704c_42 (e : Evidence) (cs : List Claim) :
    review check_98c468a8704c_42 e cs = .matchesText ↔ applies check_98c468a8704c_42 e cs :=
  matches_iff check_98c468a8704c_42 e cs
example : tests check_98c468a8704c_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十条（节选）　鼓励和支持党校（行政学院）、高等院校、哲学社会科学研究机构等开展红色资源理论、应用研究及宣传交流，挖掘阐释红军长征四渡赤水等的精神内涵和时代价值，为传承弘扬红色文化提供理论支撑。
政策表述与事项
-/
def check_4236045c0ac9_30 : Rule := ⟨"", [.encourage, .support], .none, "党校（行政学院）、高等院校、哲学社会科学研究机构等开展红色资源理论、应用研究及宣传交流，挖掘阐释红军长征四渡赤水等的精神内涵和时代价值，为传承弘扬红色文化提供理论支撑"⟩
theorem rule_4236045c0ac9_30 (e : Evidence) (cs : List Claim) :
    review check_4236045c0ac9_30 e cs = .matchesText ↔ applies check_4236045c0ac9_30 e cs :=
  matches_iff check_4236045c0ac9_30 e cs
example : tests check_4236045c0ac9_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
