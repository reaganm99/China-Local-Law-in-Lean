import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第二十条（节选）　机关、团体、部队、院校、企事业单位和其他组织及个体工商户的名称、字号、标志等牌匾标识，应当符合国家语言文字使用的相关要求，
规定要求核对
-/
def check_c6fdfacb15a4_20 : Rule := ⟨.provisions, "机关、团体、部队、院校、企事业单位和其他组织及个体工商户的名称、字号、标志等牌匾标识，", "符合", "国家语言文字使用的相关要求", []⟩
theorem rule_c6fdfacb15a4_20 (e : Evidence) :
    review check_c6fdfacb15a4_20 e = .unmet ↔ gap check_c6fdfacb15a4_20 e :=
  gap_iff check_c6fdfacb15a4_20 e
example : tests check_c6fdfacb15a4_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第二十九条（节选）　饲养宠物应当遵守相关管理规定，
规定要求核对
-/
def check_c6fdfacb15a4_29 : Rule := ⟨.provisions, "饲养宠物", "遵守", "相关管理规定", []⟩
theorem rule_c6fdfacb15a4_29 (e : Evidence) :
    review check_c6fdfacb15a4_29 e = .unmet ↔ gap check_c6fdfacb15a4_29 e :=
  gap_iff check_c6fdfacb15a4_29 e
example : tests check_c6fdfacb15a4_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十二条（节选）　雅鲁藏布江流域水资源开发利用应当符合水资源保护规划和流域综合规划，
规划方案核对
-/
def check_bca12989c8dc_12 : Rule := ⟨.planning, "雅鲁藏布江流域水资源开发利用", "符合", "水资源保护规划和流域综合规划", []⟩
theorem rule_bca12989c8dc_12 (e : Evidence) :
    review check_bca12989c8dc_12 e = .unmet ↔ gap check_bca12989c8dc_12 e :=
  gap_iff check_bca12989c8dc_12 e
example : tests check_bca12989c8dc_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
