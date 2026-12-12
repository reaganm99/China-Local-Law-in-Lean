import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、因地制宜、合理布局、节约用地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_4a91a1a6dd0d_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["因地制宜", "合理布局", "节约用地", "集约发展和先规划后建设"]⟩
theorem rule_4a91a1a6dd0d_3 (e : Evidence) :
    review check_4a91a1a6dd0d_3 e = .unmet ↔ gap check_4a91a1a6dd0d_3 e :=
  gap_iff check_4a91a1a6dd0d_3 e
example : tests check_4a91a1a6dd0d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三条（节选）　城市供水应当遵循统一规划、科学管理、保障供给、节约用水、确保安全的原则，
并列原则核对
-/
def check_b2664fadfd5f_3 : Rule := ⟨.principles, "城市供水", "遵循", "统一规划", ["科学管理", "保障供给", "节约用水", "确保安全"]⟩
theorem rule_b2664fadfd5f_3 (e : Evidence) :
    review check_b2664fadfd5f_3 e = .unmet ↔ gap check_b2664fadfd5f_3 e :=
  gap_iff check_b2664fadfd5f_3 e
example : tests check_b2664fadfd5f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第三十七条（节选）　城市供水水质应当符合国家有关标准的规定。
规定要求核对
-/
def check_b2664fadfd5f_37 : Rule := ⟨.provisions, "城市供水水质", "符合", "国家有关标准的规定", []⟩
theorem rule_b2664fadfd5f_37 (e : Evidence) :
    review check_b2664fadfd5f_37 e = .unmet ↔ gap check_b2664fadfd5f_37 e :=
  gap_iff check_b2664fadfd5f_37 e
example : tests check_b2664fadfd5f_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第四十一条（节选）　城市供水设施应当符合保障水质安全的要求。
规定要求核对
-/
def check_b2664fadfd5f_41 : Rule := ⟨.provisions, "城市供水设施", "符合", "保障水质安全的要求", []⟩
theorem rule_b2664fadfd5f_41 (e : Evidence) :
    review check_b2664fadfd5f_41 e = .unmet ↔ gap check_b2664fadfd5f_41 e :=
  gap_iff check_b2664fadfd5f_41 e
example : tests check_b2664fadfd5f_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十五条（节选）　在城镇道路两侧建筑物外立面设置、安装防护设施、空调外机、遮阳（雨）篷等，以及敷设管线的，应当符合城市容貌标准。
标准规范核对
-/
def check_3d281de1720f_15 : Rule := ⟨.technical, "在城镇道路两侧建筑物外立面设置、安装防护设施、空调外机、遮阳（雨）篷等，以及敷设管线的，", "符合", "城市容貌标准", []⟩
theorem rule_3d281de1720f_15 (e : Evidence) :
    review check_3d281de1720f_15 e = .unmet ↔ gap check_3d281de1720f_15 e :=
  gap_iff check_3d281de1720f_15 e
example : tests check_3d281de1720f_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第十六条（节选）　新建、改建、扩建耗煤项目应当符合本市煤炭消费总量控制要求，
规定要求核对
-/
def check_68710c08cc61_16 : Rule := ⟨.provisions, "新建、改建、扩建耗煤项目", "符合", "本市煤炭消费总量控制要求", []⟩
theorem rule_68710c08cc61_16 (e : Evidence) :
    review check_68710c08cc61_16 e = .unmet ↔ gap check_68710c08cc61_16 e :=
  gap_iff check_68710c08cc61_16 e
example : tests check_68710c08cc61_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第八条（节选）　从事船舶、海上设施航行、停泊、作业以及其他与海上交通相关活动的单位、个人，应当遵守海上交通安全法律、法规、规章以及强制性标准和技术规范，
标准规范核对
-/
def check_2e3bed6c48d0_8 : Rule := ⟨.technical, "从事船舶、海上设施航行、停泊、作业以及其他与海上交通相关活动的单位、个人，", "遵守", "海上交通安全法律、法规、规章以及强制性标准和技术规范", []⟩
theorem rule_2e3bed6c48d0_8 (e : Evidence) :
    review check_2e3bed6c48d0_8 e = .unmet ↔ gap check_2e3bed6c48d0_8 e :=
  gap_iff check_2e3bed6c48d0_8 e
example : tests check_2e3bed6c48d0_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第四条（节选）　海岸带的保护、利用与管理应当遵循保护优先、科学规划、海陆统筹、绿色发展、综合管理的原则。
并列原则核对
-/
def check_1613ce2759a8_4 : Rule := ⟨.principles, "海岸带的保护、利用与管理", "遵循", "保护优先", ["科学规划", "海陆统筹", "绿色发展", "综合管理"]⟩
theorem rule_1613ce2759a8_4 (e : Evidence) :
    review check_1613ce2759a8_4 e = .unmet ↔ gap check_1613ce2759a8_4 e :=
  gap_iff check_1613ce2759a8_4 e
example : tests check_1613ce2759a8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第四条（节选）　湿地保护应当遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_68bcc2768834_4 : Rule := ⟨.principles, "湿地保护", "遵循", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_68bcc2768834_4 (e : Evidence) :
    review check_68bcc2768834_4 e = .unmet ↔ gap check_68bcc2768834_4 e :=
  gap_iff check_68bcc2768834_4 e
example : tests check_68bcc2768834_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十八条（节选）　生态保护应当坚持全面保护、分级管控的原则，
并列原则核对
-/
def check_5658314f30bb_18 : Rule := ⟨.principles, "生态保护", "坚持", "全面保护", ["分级管控"]⟩
theorem rule_5658314f30bb_18 (e : Evidence) :
    review check_5658314f30bb_18 e = .unmet ↔ gap check_5658314f30bb_18 e :=
  gap_iff check_5658314f30bb_18 e
example : tests check_5658314f30bb_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
