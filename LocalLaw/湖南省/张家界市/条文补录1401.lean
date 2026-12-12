import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十三条（节选）　任何单位和个人都应当遵守经依法批准并公布的景区规划，
规划方案核对
-/
def check_3511dabcf897_23 : Rule := ⟨.planning, "任何单位和个人都", "遵守", "经依法批准并公布的景区规划", []⟩
theorem rule_3511dabcf897_23 (e : Evidence) :
    review check_3511dabcf897_23 e = .unmet ↔ gap check_3511dabcf897_23 e :=
  gap_iff check_3511dabcf897_23 e
example : tests check_3511dabcf897_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第三条（节选）　农村村民住房规划建设应当遵循保护耕地、规划管控、风貌协调、高效便民的原则。
并列原则核对
-/
def check_0116f0dbdeb8_3 : Rule := ⟨.principles, "农村村民住房规划建设", "遵循", "保护耕地", ["规划管控", "风貌协调", "高效便民"]⟩
theorem rule_0116f0dbdeb8_3 (e : Evidence) :
    review check_0116f0dbdeb8_3 e = .unmet ↔ gap check_0116f0dbdeb8_3 e :=
  gap_iff check_0116f0dbdeb8_3 e
example : tests check_0116f0dbdeb8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二十二条（节选）　在城镇既有建筑外立面安装太阳能设备、通信电力设备、煤（燃）气管道、遮阳（雨）篷等，应当符合有关规划、安全要求以及设置规范，
规定要求核对
-/
def check_bad13381ab3a_22 : Rule := ⟨.provisions, "在城镇既有建筑外立面安装太阳能设备、通信电力设备、煤（燃）气管道、遮阳（雨）篷等，", "符合", "有关规划、安全要求以及设置规范", []⟩
theorem rule_bad13381ab3a_22 (e : Evidence) :
    review check_bad13381ab3a_22 e = .unmet ↔ gap check_bad13381ab3a_22 e :=
  gap_iff check_bad13381ab3a_22 e
example : tests check_bad13381ab3a_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第四条（节选）　户外广告和招牌设置应当遵循统筹规划、安全规范、文明美观、节能环保的原则。
并列原则核对
-/
def check_e14654e20914_4 : Rule := ⟨.principles, "户外广告和招牌设置", "遵循", "统筹规划", ["安全规范", "文明美观", "节能环保"]⟩
theorem rule_e14654e20914_4 (e : Evidence) :
    review check_e14654e20914_4 e = .unmet ↔ gap check_e14654e20914_4 e :=
  gap_iff check_e14654e20914_4 e
example : tests check_e14654e20914_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第三条（节选）　景区无障碍环境建设应当遵循安全实用、广泛受益的原则。
并列原则核对
-/
def check_50eba88030dc_3 : Rule := ⟨.principles, "景区无障碍环境建设", "遵循", "安全实用", ["广泛受益"]⟩
theorem rule_50eba88030dc_3 (e : Evidence) :
    review check_50eba88030dc_3 e = .unmet ↔ gap check_50eba88030dc_3 e :=
  gap_iff check_50eba88030dc_3 e
example : tests check_50eba88030dc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
