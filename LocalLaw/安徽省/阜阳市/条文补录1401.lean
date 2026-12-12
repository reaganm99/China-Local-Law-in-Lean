import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第三条（节选）　地下水保护应当遵循统筹规划、限制开发、逐步退采、防止污染的原则。
并列原则核对
-/
def check_399ec06182be_3 : Rule := ⟨.principles, "地下水保护", "遵循", "统筹规划", ["限制开发", "逐步退采", "防止污染"]⟩
theorem rule_399ec06182be_3 (e : Evidence) :
    review check_399ec06182be_3 e = .unmet ↔ gap check_399ec06182be_3 e :=
  gap_iff check_399ec06182be_3 e
example : tests check_399ec06182be_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第二十条（节选）　在城市建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等，应当符合城市容貌标准。
标准规范核对
-/
def check_9747cfaed074_20 : Rule := ⟨.technical, "在城市建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器等，", "符合", "城市容貌标准", []⟩
theorem rule_9747cfaed074_20 (e : Evidence) :
    review check_9747cfaed074_20 e = .unmet ↔ gap check_9747cfaed074_20 e :=
  gap_iff check_9747cfaed074_20 e
example : tests check_9747cfaed074_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第九条（节选）　燃气设施建设工程的勘察、设计、施工和监理，应当遵守有关法律、法规规定，
规定要求核对
-/
def check_20b1da958355_9 : Rule := ⟨.provisions, "燃气设施建设工程的勘察、设计、施工和监理，", "遵守", "有关法律、法规规定", []⟩
theorem rule_20b1da958355_9 (e : Evidence) :
    review check_20b1da958355_9 e = .unmet ↔ gap check_20b1da958355_9 e :=
  gap_iff check_20b1da958355_9 e
example : tests check_20b1da958355_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三十条（节选）　燃气燃烧器具的安装、维修，应当符合国家有关标准。
标准规范核对
-/
def check_20b1da958355_30 : Rule := ⟨.technical, "燃气燃烧器具的安装、维修，", "符合", "国家有关标准", []⟩
theorem rule_20b1da958355_30 (e : Evidence) :
    review check_20b1da958355_30 e = .unmet ↔ gap check_20b1da958355_30 e :=
  gap_iff check_20b1da958355_30 e
example : tests check_20b1da958355_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十二条（节选）　城镇新建、改建、扩建生活垃圾收集、处置设施应当符合生活垃圾治理规划和国家及省有关技术标准。
标准规范核对
-/
def check_3e9bab3be2d2_12 : Rule := ⟨.technical, "城镇新建、改建、扩建生活垃圾收集、处置设施", "符合", "生活垃圾治理规划和国家及省有关技术标准", []⟩
theorem rule_3e9bab3be2d2_12 (e : Evidence) :
    review check_3e9bab3be2d2_12 e = .unmet ↔ gap check_3e9bab3be2d2_12 e :=
  gap_iff check_3e9bab3be2d2_12 e
example : tests check_3e9bab3be2d2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
