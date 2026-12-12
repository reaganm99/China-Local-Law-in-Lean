import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十三条（节选）　农村人居环境治理基础设施建设，应当符合国家、省相关标准和技术规范。
标准规范核对
-/
def check_9ba7285563b9_13 : Rule := ⟨.technical, "农村人居环境治理基础设施建设，", "符合", "国家、省相关标准和技术规范", []⟩
theorem rule_9ba7285563b9_13 (e : Evidence) :
    review check_9ba7285563b9_13 e = .unmet ↔ gap check_9ba7285563b9_13 e :=
  gap_iff check_9ba7285563b9_13 e
example : tests check_9ba7285563b9_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第三十四条（节选）　户外广告设施、招牌、标牌的设置以及语言文字的使用，应当符合有关法律法规的规定和技术规范。
标准规范核对
-/
def check_9ba7285563b9_34 : Rule := ⟨.technical, "户外广告设施、招牌、标牌的设置以及语言文字的使用，", "符合", "有关法律法规的规定和技术规范", []⟩
theorem rule_9ba7285563b9_34 (e : Evidence) :
    review check_9ba7285563b9_34 e = .unmet ↔ gap check_9ba7285563b9_34 e :=
  gap_iff check_9ba7285563b9_34 e
example : tests check_9ba7285563b9_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第九条（节选）　新建、改建、扩建的城市供热工程，必须符合城市供热专项规划，
规划方案核对
-/
def check_940757cafb8c_9 : Rule := ⟨.planning, "新建、改建、扩建的城市供热工程，", "符合", "城市供热专项规划", []⟩
theorem rule_940757cafb8c_9 (e : Evidence) :
    review check_940757cafb8c_9 e = .unmet ↔ gap check_940757cafb8c_9 e :=
  gap_iff check_940757cafb8c_9 e
example : tests check_940757cafb8c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十七条（节选）　公园和广场建设项目的设计方案必须符合国家强制性标准和规范。
规定要求核对
-/
def check_eabaa9c45c24_17 : Rule := ⟨.provisions, "公园和广场建设项目的设计方案", "符合", "国家强制性标准和规范", []⟩
theorem rule_eabaa9c45c24_17 (e : Evidence) :
    review check_eabaa9c45c24_17 e = .unmet ↔ gap check_eabaa9c45c24_17 e :=
  gap_iff check_eabaa9c45c24_17 e
example : tests check_eabaa9c45c24_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十一条（节选）　城市环境卫生，清扫保洁、清运垃圾粪便、除雪、环境卫生设施建设，应当符合国家和省有关环境卫生质量标准。
标准规范核对
-/
def check_aa906319a45d_21 : Rule := ⟨.technical, "城市环境卫生，清扫保洁、清运垃圾粪便、除雪、环境卫生设施建设，", "符合", "国家和省有关环境卫生质量标准", []⟩
theorem rule_aa906319a45d_21 (e : Evidence) :
    review check_aa906319a45d_21 e = .unmet ↔ gap check_aa906319a45d_21 e :=
  gap_iff check_aa906319a45d_21 e
example : tests check_aa906319a45d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十二条（节选）　建设项目的设计应当遵循相关规范和标准，
标准规范核对
-/
def check_cf90b48eede3_12 : Rule := ⟨.technical, "建设项目的设计", "遵循", "相关规范和标准", []⟩
theorem rule_cf90b48eede3_12 (e : Evidence) :
    review check_cf90b48eede3_12 e = .unmet ↔ gap check_cf90b48eede3_12 e :=
  gap_iff check_cf90b48eede3_12 e
example : tests check_cf90b48eede3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
