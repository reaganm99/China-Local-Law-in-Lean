import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十八条（节选）　九洲江流域的屠宰加工厂、病死畜禽无害化处理厂、养殖粪便有机肥厂、垃圾填埋场、生活垃圾收集点的建设，应当符合有关法律法规以及九洲江水质保护的要求。
规定要求核对
-/
def check_5958eb69a7e1_18 : Rule := ⟨.provisions, "九洲江流域的屠宰加工厂、病死畜禽无害化处理厂、养殖粪便有机肥厂、垃圾填埋场、生活垃圾收集点的建设，", "符合", "有关法律法规以及九洲江水质保护的要求", []⟩
theorem rule_5958eb69a7e1_18 (e : Evidence) :
    review check_5958eb69a7e1_18 e = .unmet ↔ gap check_5958eb69a7e1_18 e :=
  gap_iff check_5958eb69a7e1_18 e
example : tests check_5958eb69a7e1_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十九条（节选）　传统村落保护发展规划保护范围内的土地、林地、水域等资源利用和建设活动，应当符合传统村落保护发展规划的要求。
规划方案核对
-/
def check_654e8fc2e62e_19 : Rule := ⟨.planning, "传统村落保护发展规划保护范围内的土地、林地、水域等资源利用和建设活动，", "符合", "传统村落保护发展规划的要求", []⟩
theorem rule_654e8fc2e62e_19 (e : Evidence) :
    review check_654e8fc2e62e_19 e = .unmet ↔ gap check_654e8fc2e62e_19 e :=
  gap_iff check_654e8fc2e62e_19 e
example : tests check_654e8fc2e62e_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第二十条（节选）　城市景观照明应当符合城市容貌标准和夜景照明技术规范，
标准规范核对
-/
def check_cd9587d1fa35_20 : Rule := ⟨.technical, "城市景观照明", "符合", "城市容貌标准和夜景照明技术规范", []⟩
theorem rule_cd9587d1fa35_20 (e : Evidence) :
    review check_cd9587d1fa35_20 e = .unmet ↔ gap check_cd9587d1fa35_20 e :=
  gap_iff check_cd9587d1fa35_20 e
example : tests check_cd9587d1fa35_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第二十一条（节选）　户外广告设施的设置应当符合城市容貌标准。
标准规范核对
-/
def check_cd9587d1fa35_21 : Rule := ⟨.technical, "户外广告设施的设置", "符合", "城市容貌标准", []⟩
theorem rule_cd9587d1fa35_21 (e : Evidence) :
    review check_cd9587d1fa35_21 e = .unmet ↔ gap check_cd9587d1fa35_21 e :=
  gap_iff check_cd9587d1fa35_21 e
example : tests check_cd9587d1fa35_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第二十五条（节选）　城市道路和其他公共场所设置的各种管、线、杆、箱、亭、体育健身器械、城市雕塑等设施，应当符合城市容貌标准，
标准规范核对
-/
def check_cd9587d1fa35_25 : Rule := ⟨.technical, "城市道路和其他公共场所设置的各种管、线、杆、箱、亭、体育健身器械、城市雕塑等设施，", "符合", "城市容貌标准", []⟩
theorem rule_cd9587d1fa35_25 (e : Evidence) :
    review check_cd9587d1fa35_25 e = .unmet ↔ gap check_cd9587d1fa35_25 e :=
  gap_iff check_cd9587d1fa35_25 e
example : tests check_cd9587d1fa35_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第十九条（节选）　苏烟水库饮用水水源保护区水质应当符合国家、自治区规定的水质标准。
标准规范核对
-/
def check_f9cf6eaa915d_19 : Rule := ⟨.technical, "苏烟水库饮用水水源保护区水质", "符合", "国家、自治区规定的水质标准", []⟩
theorem rule_f9cf6eaa915d_19 (e : Evidence) :
    review check_f9cf6eaa915d_19 e = .unmet ↔ gap check_f9cf6eaa915d_19 e :=
  gap_iff check_f9cf6eaa915d_19 e
example : tests check_f9cf6eaa915d_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
