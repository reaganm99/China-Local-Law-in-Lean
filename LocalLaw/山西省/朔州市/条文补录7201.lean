import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第四条（节选）　养犬管理实行分区域管理制度。
制度运行与推行核对
-/
def check_764cad82d8c7_4 : Rule :=
  ⟨"养犬管理", .stated, "", .operate, none, "分区域管理制度"⟩
theorem rule_764cad82d8c7_4 (e : Evidence) :
    review check_764cad82d8c7_4 e = .matched ↔ confirmed check_764cad82d8c7_4 e :=
  matched_iff check_764cad82d8c7_4 e
example : tests check_764cad82d8c7_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第六条（节选）　市人民政府生态环境主管部门对本行政区域内的扬尘污染防治工作实施统一监督管理，
制度运行与推行核对
-/
def check_3aa44e4adc25_6 : Rule :=
  ⟨"市人民政府生态环境主管部门对本行政区域内的扬尘污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_3aa44e4adc25_6 (e : Evidence) :
    review check_3aa44e4adc25_6 e = .matched ↔ confirmed check_3aa44e4adc25_6 e :=
  matched_iff check_3aa44e4adc25_6 e
example : tests check_3aa44e4adc25_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
