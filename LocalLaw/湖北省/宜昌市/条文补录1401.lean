import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十一条（节选）　在建筑物外立面安装防盗防护设施、空调外机、遮阳棚、排气排烟设施、太阳能设施、封闭阳台和管线设施，实施绿化等，应当符合本市城市容貌标准，
标准规范核对
-/
def check_7972b8d2b3c5_11 : Rule := ⟨.technical, "在建筑物外立面安装防盗防护设施、空调外机、遮阳棚、排气排烟设施、太阳能设施、封闭阳台和管线设施，实施绿化等，", "符合", "本市城市容貌标准", []⟩
theorem rule_7972b8d2b3c5_11 (e : Evidence) :
    review check_7972b8d2b3c5_11 e = .unmet ↔ gap check_7972b8d2b3c5_11 e :=
  gap_iff check_7972b8d2b3c5_11 e
example : tests check_7972b8d2b3c5_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十条（节选）　在城区滨江区域进行开发建设等活动，应当遵循临江见江、前低后高、错落有致、不遮山挡水的原则，
并列原则核对
-/
def check_6fdaed2cfb66_20 : Rule := ⟨.principles, "在城区滨江区域进行开发建设等活动，", "遵循", "临江见江", ["前低后高", "错落有致", "不遮山挡水"]⟩
theorem rule_6fdaed2cfb66_20 (e : Evidence) :
    review check_6fdaed2cfb66_20 e = .unmet ↔ gap check_6fdaed2cfb66_20 e :=
  gap_iff check_6fdaed2cfb66_20 e
example : tests check_6fdaed2cfb66_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第十七条（节选）　驾驶电动自行车，应当遵守有关法律、行政法规和湖北省地方性法规关于非机动车道路通行的规定。
规定要求核对
-/
def check_86e94c4effaf_17 : Rule := ⟨.provisions, "驾驶电动自行车，", "遵守", "有关法律、行政法规和湖北省地方性法规关于非机动车道路通行的规定", []⟩
theorem rule_86e94c4effaf_17 (e : Evidence) :
    review check_86e94c4effaf_17 e = .unmet ↔ gap check_86e94c4effaf_17 e :=
  gap_iff check_86e94c4effaf_17 e
example : tests check_86e94c4effaf_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
