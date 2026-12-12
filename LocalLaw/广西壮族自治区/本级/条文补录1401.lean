import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第三条（节选）　乡村清洁工作应当遵循政府引导、村民主体、多元投入、奖惩结合、因地制宜、务求实效的原则。
并列原则核对
-/
def check_72bb4eca39cd_3 : Rule := ⟨.principles, "乡村清洁工作", "遵循", "政府引导", ["村民主体", "多元投入", "奖惩结合", "因地制宜", "务求实效"]⟩
theorem rule_72bb4eca39cd_3 (e : Evidence) :
    review check_72bb4eca39cd_3 e = .unmet ↔ gap check_72bb4eca39cd_3 e :=
  gap_iff check_72bb4eca39cd_3 e
example : tests check_72bb4eca39cd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十条（节选）　乡村卫生厕所、垃圾和污水处理等乡村清洁设施应当符合国家和自治区的强制性技术规范和标准。
标准规范核对
-/
def check_72bb4eca39cd_10 : Rule := ⟨.technical, "乡村卫生厕所、垃圾和污水处理等乡村清洁设施", "符合", "国家和自治区的强制性技术规范和标准", []⟩
theorem rule_72bb4eca39cd_10 (e : Evidence) :
    review check_72bb4eca39cd_10 e = .unmet ↔ gap check_72bb4eca39cd_10 e :=
  gap_iff check_72bb4eca39cd_10 e
example : tests check_72bb4eca39cd_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第二十四条（节选）　新建、改建、扩建的乡村饮用水工程项目，应当符合国家和自治区有关规定，
规定要求核对
-/
def check_72bb4eca39cd_24 : Rule := ⟨.provisions, "新建、改建、扩建的乡村饮用水工程项目，", "符合", "国家和自治区有关规定", []⟩
theorem rule_72bb4eca39cd_24 (e : Evidence) :
    review check_72bb4eca39cd_24 e = .unmet ↔ gap check_72bb4eca39cd_24 e :=
  gap_iff check_72bb4eca39cd_24 e
example : tests check_72bb4eca39cd_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第十一条（节选）　在平陆运河西津库区平塘江口区域以及钦江入海口区域进行城镇、工业、交通运输、农业等建设，应当符合平陆运河岸线保护利用规划、航道规划和国家规定的技术要求，
标准规范核对
-/
def check_f953ef1d4022_11 : Rule := ⟨.technical, "在平陆运河西津库区平塘江口区域以及钦江入海口区域进行城镇、工业、交通运输、农业等建设，", "符合", "平陆运河岸线保护利用规划、航道规划和国家规定的技术要求", []⟩
theorem rule_f953ef1d4022_11 (e : Evidence) :
    review check_f953ef1d4022_11 e = .unmet ↔ gap check_f953ef1d4022_11 e :=
  gap_iff check_f953ef1d4022_11 e
example : tests check_f953ef1d4022_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第四十八条（节选）　从事网络交易食品配送的网络食品生产经营者、网络食品交易第三方平台提供者、物流配送企业应当遵守有关法律、法规对贮存、运输食品以及餐具、饮具、容器和包装材料的食品安全要求，
规定要求核对
-/
def check_17b6ffb4d880_48 : Rule := ⟨.provisions, "从事网络交易食品配送的网络食品生产经营者、网络食品交易第三方平台提供者、物流配送企业", "遵守", "有关法律、法规对贮存、运输食品以及餐具、饮具、容器和包装材料的食品安全要求", []⟩
theorem rule_17b6ffb4d880_48 (e : Evidence) :
    review check_17b6ffb4d880_48 e = .unmet ↔ gap check_17b6ffb4d880_48 e :=
  gap_iff check_17b6ffb4d880_48 e
example : tests check_17b6ffb4d880_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第二十二条（节选）　饮用水水源保护区水质应当符合国家规定的水质标准。
标准规范核对
-/
def check_7196138b4e4e_22 : Rule := ⟨.technical, "饮用水水源保护区水质", "符合", "国家规定的水质标准", []⟩
theorem rule_7196138b4e4e_22 (e : Evidence) :
    review check_7196138b4e4e_22 e = .unmet ↔ gap check_7196138b4e4e_22 e :=
  gap_iff check_7196138b4e4e_22 e
example : tests check_7196138b4e4e_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
