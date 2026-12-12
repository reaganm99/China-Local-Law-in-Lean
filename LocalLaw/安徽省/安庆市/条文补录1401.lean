import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第十四条（节选）　传统村落保护范围内新建、扩建、改建等建设活动，应当符合村庄规划，
规划方案核对
-/
def check_1e79e6de61e2_14 : Rule := ⟨.planning, "传统村落保护范围内新建、扩建、改建等建设活动，", "符合", "村庄规划", []⟩
theorem rule_1e79e6de61e2_14 (e : Evidence) :
    review check_1e79e6de61e2_14 e = .unmet ↔ gap check_1e79e6de61e2_14 e :=
  gap_iff check_1e79e6de61e2_14 e
example : tests check_1e79e6de61e2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三条（节选）　住宅小区物业管理应当遵循党建引领、政府监管、业主自治、属地管理、专业服务、科技支撑的原则。
并列原则核对
-/
def check_469875f9e9c1_3 : Rule := ⟨.principles, "住宅小区物业管理", "遵循", "党建引领", ["政府监管", "业主自治", "属地管理", "专业服务", "科技支撑"]⟩
theorem rule_469875f9e9c1_3 (e : Evidence) :
    review check_469875f9e9c1_3 e = .unmet ↔ gap check_469875f9e9c1_3 e :=
  gap_iff check_469875f9e9c1_3 e
example : tests check_469875f9e9c1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第三十二条（节选）　运输单位在装卸现场应当遵守所在单位（厂区、货场等场所）的安全规章制度，
规定要求核对
-/
def check_e048c72abd64_32 : Rule := ⟨.provisions, "运输单位在装卸现场", "遵守", "所在单位（厂区、货场等场所）的安全规章制度", []⟩
theorem rule_e048c72abd64_32 (e : Evidence) :
    review check_e048c72abd64_32 e = .unmet ↔ gap check_e048c72abd64_32 e :=
  gap_iff check_e048c72abd64_32 e
example : tests check_e048c72abd64_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第十五条（节选）　城市公厕规划、建设，应当遵循统一规划、合理布局、环境协调的原则。
并列原则核对
-/
def check_574d7433afa3_15 : Rule := ⟨.principles, "城市公厕规划、建设，", "遵循", "统一规划", ["合理布局", "环境协调"]⟩
theorem rule_574d7433afa3_15 (e : Evidence) :
    review check_574d7433afa3_15 e = .unmet ↔ gap check_574d7433afa3_15 e :=
  gap_iff check_574d7433afa3_15 e
example : tests check_574d7433afa3_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十三条（节选）　风景名胜区以及外围保护地带所在地的建设活动，应当符合风景名胜区规划。
规划方案核对
-/
def check_1477b432ceba_23 : Rule := ⟨.planning, "风景名胜区以及外围保护地带所在地的建设活动，", "符合", "风景名胜区规划", []⟩
theorem rule_1477b432ceba_23 (e : Evidence) :
    review check_1477b432ceba_23 e = .unmet ↔ gap check_1477b432ceba_23 e :=
  gap_iff check_1477b432ceba_23 e
example : tests check_1477b432ceba_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第三十七条（节选）　风景名胜区内涉及自然资源保护、利用、管理和文物保护以及自然保护区管理的，还应当执行国家有关法律、法规的规定。
规定要求核对
-/
def check_1477b432ceba_37 : Rule := ⟨.provisions, "风景名胜区内涉及自然资源保护、利用、管理和文物保护以及自然保护区管理的，还", "执行", "国家有关法律、法规的规定", []⟩
theorem rule_1477b432ceba_37 (e : Evidence) :
    review check_1477b432ceba_37 e = .unmet ↔ gap check_1477b432ceba_37 e :=
  gap_iff check_1477b432ceba_37 e
example : tests check_1477b432ceba_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第七条（节选）　机动车船和非道路移动机械所有人、使用人使用的燃料、添加剂等，应当符合国家规定的标准。
标准规范核对
-/
def check_610e69c3c7a6_7 : Rule := ⟨.technical, "机动车船和非道路移动机械所有人、使用人使用的燃料、添加剂等，", "符合", "国家规定的标准", []⟩
theorem rule_610e69c3c7a6_7 (e : Evidence) :
    review check_610e69c3c7a6_7 e = .unmet ↔ gap check_610e69c3c7a6_7 e :=
  gap_iff check_610e69c3c7a6_7 e
example : tests check_610e69c3c7a6_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十六条（节选）　风景区内的单位、居民和进入风景区的其他人员都应当遵守风景区的管理规定，
规定要求核对
-/
def check_d08131d3167d_16 : Rule := ⟨.provisions, "风景区内的单位、居民和进入风景区的其他人员都", "遵守", "风景区的管理规定", []⟩
theorem rule_d08131d3167d_16 (e : Evidence) :
    review check_d08131d3167d_16 e = .unmet ↔ gap check_d08131d3167d_16 e :=
  gap_iff check_d08131d3167d_16 e
example : tests check_d08131d3167d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第三十五条（节选）　风景区内涉及饮用水源地、湿地等自然资源保护、利用、管理和文物保护以及水库、灌区等管理的，还应当执行国家有关法律、法规的规定。
规定要求核对
-/
def check_d08131d3167d_35 : Rule := ⟨.provisions, "风景区内涉及饮用水源地、湿地等自然资源保护、利用、管理和文物保护以及水库、灌区等管理的，还", "执行", "国家有关法律、法规的规定", []⟩
theorem rule_d08131d3167d_35 (e : Evidence) :
    review check_d08131d3167d_35 e = .unmet ↔ gap check_d08131d3167d_35 e :=
  gap_iff check_d08131d3167d_35 e
example : tests check_d08131d3167d_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第十五条（节选）　风景区内历史人文景观的开发、利用和维护，应当遵守文物保护法律法规的规定，
规定要求核对
-/
def check_fd76dc0af5b4_15 : Rule := ⟨.provisions, "风景区内历史人文景观的开发、利用和维护，", "遵守", "文物保护法律法规的规定", []⟩
theorem rule_fd76dc0af5b4_15 (e : Evidence) :
    review check_fd76dc0af5b4_15 e = .unmet ↔ gap check_fd76dc0af5b4_15 e :=
  gap_iff check_fd76dc0af5b4_15 e
example : tests check_fd76dc0af5b4_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
