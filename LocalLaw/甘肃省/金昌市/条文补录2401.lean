import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第二十八条（节选）　犬只收容留检场所对依法登记的走失犬只，应当通知犬只饲养人、管理人在七个工作日内认领，
通知告知要求
-/
def check_2f4a81e183ee_28 : Rule := ⟨"犬只收容留检场所对依法登记的走失犬只，", none, "", none, .notify, "通知", "犬只饲养人、管理人在七个工作日内认领"⟩
theorem rule_2f4a81e183ee_28 (e : Evidence) :
    review check_2f4a81e183ee_28 e = .missing ↔ gap check_2f4a81e183ee_28 e :=
  gap_iff check_2f4a81e183ee_28 e
example : tests check_2f4a81e183ee_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第三十二条（节选）　批准举办犬只展览、表演等活动的，组织者应当在活动开始七日前向活动所在地的县（区）城市管理部门备案。
登记备案要求
-/
def check_2f4a81e183ee_32 : Rule := ⟨"批准举办犬只展览、表演等活动的，组织者", none, "在活动开始七日前向活动所在地的县（区）城市管理部门", none, .register, "备案", ""⟩
theorem rule_2f4a81e183ee_32 (e : Evidence) :
    review check_2f4a81e183ee_32 e = .missing ↔ gap check_2f4a81e183ee_32 e :=
  gap_iff check_2f4a81e183ee_32 e
example : tests check_2f4a81e183ee_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
