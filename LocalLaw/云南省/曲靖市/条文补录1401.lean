import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第十三条（节选）　万峰湖保护范围内的建设项目应当符合万峰湖生态保护与发展规划。
规划方案核对
-/
def check_4495c8815c41_13 : Rule := ⟨.planning, "万峰湖保护范围内的建设项目", "符合", "万峰湖生态保护与发展规划", []⟩
theorem rule_4495c8815c41_13 (e : Evidence) :
    review check_4495c8815c41_13 e = .unmet ↔ gap check_4495c8815c41_13 e :=
  gap_iff check_4495c8815c41_13 e
example : tests check_4495c8815c41_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十九条（节选）　进入施工现场的建筑材料、构配件、设备、预拌混凝土等，应当符合国家、行业规定的质量标准。
标准规范核对
-/
def check_cb872867fa85_19 : Rule := ⟨.technical, "进入施工现场的建筑材料、构配件、设备、预拌混凝土等，", "符合", "国家、行业规定的质量标准", []⟩
theorem rule_cb872867fa85_19 (e : Evidence) :
    review check_cb872867fa85_19 e = .unmet ↔ gap check_cb872867fa85_19 e :=
  gap_iff check_cb872867fa85_19 e
example : tests check_cb872867fa85_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第三十一条（节选）　施工现场用电应当符合国家施工现场临时用电安全技术规范要求，
规定要求核对
-/
def check_cb872867fa85_31 : Rule := ⟨.provisions, "施工现场用电", "符合", "国家施工现场临时用电安全技术规范要求", []⟩
theorem rule_cb872867fa85_31 (e : Evidence) :
    review check_cb872867fa85_31 e = .unmet ↔ gap check_cb872867fa85_31 e :=
  gap_iff check_cb872867fa85_31 e
example : tests check_cb872867fa85_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第四条（节选）　河湖岸线保护管理应当遵循保护优先、科学规划、综合治理、绿色发展的原则，
并列原则核对
-/
def check_619024c77c1d_4 : Rule := ⟨.principles, "河湖岸线保护管理", "遵循", "保护优先", ["科学规划", "综合治理", "绿色发展"]⟩
theorem rule_619024c77c1d_4 (e : Evidence) :
    review check_619024c77c1d_4 e = .unmet ↔ gap check_619024c77c1d_4 e :=
  gap_iff check_619024c77c1d_4 e
example : tests check_619024c77c1d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二十七条（节选）　在河湖岸线保护管理范围内开展水上旅游、水上运动等文体活动，应当符合河湖岸线保护和利用规划以及相关技术规范要求，
规定要求核对
-/
def check_619024c77c1d_27 : Rule := ⟨.provisions, "在河湖岸线保护管理范围内开展水上旅游、水上运动等文体活动，", "符合", "河湖岸线保护和利用规划以及相关技术规范要求", []⟩
theorem rule_619024c77c1d_27 (e : Evidence) :
    review check_619024c77c1d_27 e = .unmet ↔ gap check_619024c77c1d_27 e :=
  gap_iff check_619024c77c1d_27 e
example : tests check_619024c77c1d_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十三条（节选）　红色资源的展览展示应当遵守国家和省、市有关规定，
规定要求核对
-/
def check_aa0101900a5b_23 : Rule := ⟨.provisions, "红色资源的展览展示", "遵守", "国家和省、市有关规定", []⟩
theorem rule_aa0101900a5b_23 (e : Evidence) :
    review check_aa0101900a5b_23 e = .unmet ↔ gap check_aa0101900a5b_23 e :=
  gap_iff check_aa0101900a5b_23 e
example : tests check_aa0101900a5b_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第四条（节选）　集中式饮用水水源地保护，应当坚持科学规划、统筹城乡、综合治理、保护优先、权责统一、确保安全的原则。
并列原则核对
-/
def check_d30f74bd1776_4 : Rule := ⟨.principles, "集中式饮用水水源地保护，", "坚持", "科学规划", ["统筹城乡", "综合治理", "保护优先", "权责统一", "确保安全"]⟩
theorem rule_d30f74bd1776_4 (e : Evidence) :
    review check_d30f74bd1776_4 e = .unmet ↔ gap check_d30f74bd1776_4 e :=
  gap_iff check_d30f74bd1776_4 e
example : tests check_d30f74bd1776_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
