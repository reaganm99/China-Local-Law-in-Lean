import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三条（节选）　历史文化街区和历史建筑的保护管理，应当遵循科学规划、严格保护、抢救优先、合理利用的原则，
并列原则核对
-/
def check_998ca2410280_3 : Rule := ⟨.principles, "历史文化街区和历史建筑的保护管理，", "遵循", "科学规划", ["严格保护", "抢救优先", "合理利用"]⟩
theorem rule_998ca2410280_3 (e : Evidence) :
    review check_998ca2410280_3 e = .unmet ↔ gap check_998ca2410280_3 e :=
  gap_iff check_998ca2410280_3 e
example : tests check_998ca2410280_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十八条（节选）　历史文化街区保护范围内的道路、供水、排水、供电、环卫、消防等基础设施配置以及建筑间距、绿化、通风采光等相关建设标准应当符合国家和省有关标准、规范。
规定要求核对
-/
def check_998ca2410280_28 : Rule := ⟨.provisions, "历史文化街区保护范围内的道路、供水、排水、供电、环卫、消防等基础设施配置以及建筑间距、绿化、通风采光等相关建设标准", "符合", "国家和省有关标准、规范", []⟩
theorem rule_998ca2410280_28 (e : Evidence) :
    review check_998ca2410280_28 e = .unmet ↔ gap check_998ca2410280_28 e :=
  gap_iff check_998ca2410280_28 e
example : tests check_998ca2410280_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第三条（节选）　市场主体服务应当遵循依法规范、公开透明、诚实守信、便捷高效的原则，
并列原则核对
-/
def check_72e00d8bb50e_3 : Rule := ⟨.principles, "市场主体服务", "遵循", "依法规范", ["公开透明", "诚实守信", "便捷高效"]⟩
theorem rule_72e00d8bb50e_3 (e : Evidence) :
    review check_72e00d8bb50e_3 e = .unmet ↔ gap check_72e00d8bb50e_3 e :=
  gap_iff check_72e00d8bb50e_3 e
example : tests check_72e00d8bb50e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第十三条（节选）　批发市场内的建筑物应当符合国家工程建设消防技术标准，
标准规范核对
-/
def check_19ca93178b8b_13 : Rule := ⟨.technical, "批发市场内的建筑物", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_19ca93178b8b_13 (e : Evidence) :
    review check_19ca93178b8b_13 e = .unmet ↔ gap check_19ca93178b8b_13 e :=
  gap_iff check_19ca93178b8b_13 e
example : tests check_19ca93178b8b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第三条（节选）　排水应当遵循科学规划、配套建设、雨污分流、综合利用的原则。
并列原则核对
-/
def check_a285240b510d_3 : Rule := ⟨.principles, "排水", "遵循", "科学规划", ["配套建设", "雨污分流", "综合利用"]⟩
theorem rule_a285240b510d_3 (e : Evidence) :
    review check_a285240b510d_3 e = .unmet ↔ gap check_a285240b510d_3 e :=
  gap_iff check_a285240b510d_3 e
example : tests check_a285240b510d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第七条（节选）　在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的个人，应当遵守法律、法规和文明行为规范，
规定要求核对
-/
def check_8449a2a20fc1_7 : Rule := ⟨.provisions, "在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的个人，", "遵守", "法律、法规和文明行为规范", []⟩
theorem rule_8449a2a20fc1_7 (e : Evidence) :
    review check_8449a2a20fc1_7 e = .unmet ↔ gap check_8449a2a20fc1_7 e :=
  gap_iff check_8449a2a20fc1_7 e
example : tests check_8449a2a20fc1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第二十八条（节选）　残疾人就业保障金的征收、使用和管理应当符合国家的有关规定。
规定要求核对
-/
def check_ad368ed28607_28 : Rule := ⟨.provisions, "残疾人就业保障金的征收、使用和管理", "符合", "国家的有关规定", []⟩
theorem rule_ad368ed28607_28 (e : Evidence) :
    review check_ad368ed28607_28 e = .unmet ↔ gap check_ad368ed28607_28 e :=
  gap_iff check_ad368ed28607_28 e
example : tests check_ad368ed28607_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
