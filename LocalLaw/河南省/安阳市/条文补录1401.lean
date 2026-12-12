import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十一条（节选）　安装空调外机、防盗网等设施设备，应当符合国家和省、市城市容貌标准。
标准规范核对
-/
def check_9c84fe52b9f0_11 : Rule := ⟨.technical, "安装空调外机、防盗网等设施设备，", "符合", "国家和省、市城市容貌标准", []⟩
theorem rule_9c84fe52b9f0_11 (e : Evidence) :
    review check_9c84fe52b9f0_11 e = .unmet ↔ gap check_9c84fe52b9f0_11 e :=
  gap_iff check_9c84fe52b9f0_11 e
example : tests check_9c84fe52b9f0_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十四条（节选）　城市更新项目工程的消防设计、施工应当符合国家工程建设消防技术标准。
标准规范核对
-/
def check_5c2b80da91fe_34 : Rule := ⟨.technical, "城市更新项目工程的消防设计、施工", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_5c2b80da91fe_34 (e : Evidence) :
    review check_5c2b80da91fe_34 e = .unmet ↔ gap check_5c2b80da91fe_34 e :=
  gap_iff check_5c2b80da91fe_34 e
example : tests check_5c2b80da91fe_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第四条（节选）　城市管理综合执法应当遵循合法、合理、公正、公开的原则，
并列原则核对
-/
def check_075d1a84ec31_4 : Rule := ⟨.principles, "城市管理综合执法", "遵循", "合法", ["合理", "公正", "公开"]⟩
theorem rule_075d1a84ec31_4 (e : Evidence) :
    review check_075d1a84ec31_4 e = .unmet ↔ gap check_075d1a84ec31_4 e :=
  gap_iff check_075d1a84ec31_4 e
example : tests check_075d1a84ec31_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第三条（节选）　城市园林绿化应当坚持因地制宜、生态优先、科学规划、严格保护的原则，
并列原则核对
-/
def check_8fc54c951ed8_3 : Rule := ⟨.principles, "城市园林绿化", "坚持", "因地制宜", ["生态优先", "科学规划", "严格保护"]⟩
theorem rule_8fc54c951ed8_3 (e : Evidence) :
    review check_8fc54c951ed8_3 e = .unmet ↔ gap check_8fc54c951ed8_3 e :=
  gap_iff check_8fc54c951ed8_3 e
example : tests check_8fc54c951ed8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第十六条（节选）　建设工程项目附属绿地率应当符合国家和地方相关标准。
标准规范核对
-/
def check_8fc54c951ed8_16 : Rule := ⟨.technical, "建设工程项目附属绿地率", "符合", "国家和地方相关标准", []⟩
theorem rule_8fc54c951ed8_16 (e : Evidence) :
    review check_8fc54c951ed8_16 e = .unmet ↔ gap check_8fc54c951ed8_16 e :=
  gap_iff check_8fc54c951ed8_16 e
example : tests check_8fc54c951ed8_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第十二条（节选）　小型生产经营场所及其所在建筑物的平面布置、防火分区及防火分隔、消防水源、燃气管路等应当符合消防法律法规和消防技术标准的要求。
规定要求核对
-/
def check_ed58b16a7439_12 : Rule := ⟨.provisions, "小型生产经营场所及其所在建筑物的平面布置、防火分区及防火分隔、消防水源、燃气管路等", "符合", "消防法律法规和消防技术标准的要求", []⟩
theorem rule_ed58b16a7439_12 (e : Evidence) :
    review check_ed58b16a7439_12 e = .unmet ↔ gap check_ed58b16a7439_12 e :=
  gap_iff check_ed58b16a7439_12 e
example : tests check_ed58b16a7439_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第四条（节选）　政务服务应当遵循依法诚信、高效便民、公开公正、廉洁规范的原则，
并列原则核对
-/
def check_d835a1b409e5_4 : Rule := ⟨.principles, "政务服务", "遵循", "依法诚信", ["高效便民", "公开公正", "廉洁规范"]⟩
theorem rule_d835a1b409e5_4 (e : Evidence) :
    review check_d835a1b409e5_4 e = .unmet ↔ gap check_d835a1b409e5_4 e :=
  gap_iff check_d835a1b409e5_4 e
example : tests check_d835a1b409e5_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第四条（节选）　红旗渠的保护应当遵循科学规划、严格管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_b7491f1d1ecf_4 : Rule := ⟨.principles, "红旗渠的保护", "遵循", "科学规划", ["严格管理", "有效保护", "合理利用"]⟩
theorem rule_b7491f1d1ecf_4 (e : Evidence) :
    review check_b7491f1d1ecf_4 e = .unmet ↔ gap check_b7491f1d1ecf_4 e :=
  gap_iff check_b7491f1d1ecf_4 e
example : tests check_b7491f1d1ecf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第十二条（节选）　红旗渠的开发、建设和利用应当符合红旗渠保护规划，
规划方案核对
-/
def check_b7491f1d1ecf_12 : Rule := ⟨.planning, "红旗渠的开发、建设和利用", "符合", "红旗渠保护规划", []⟩
theorem rule_b7491f1d1ecf_12 (e : Evidence) :
    review check_b7491f1d1ecf_12 e = .unmet ↔ gap check_b7491f1d1ecf_12 e :=
  gap_iff check_b7491f1d1ecf_12 e
example : tests check_b7491f1d1ecf_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第三条（节选）　燃气管理应当遵循统筹规划、保障供应、规范服务、确保安全的原则。
并列原则核对
-/
def check_d80167cab51c_3 : Rule := ⟨.principles, "燃气管理", "遵循", "统筹规划", ["保障供应", "规范服务", "确保安全"]⟩
theorem rule_d80167cab51c_3 (e : Evidence) :
    review check_d80167cab51c_3 e = .unmet ↔ gap check_d80167cab51c_3 e :=
  gap_iff check_d80167cab51c_3 e
example : tests check_d80167cab51c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
