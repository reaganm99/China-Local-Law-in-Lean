import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十四条（节选）　附属绿化工程竣工后，住房城乡建设等部门应当通知城市绿化主管部门予以核实，
通知告知要求
-/
def check_669c880f94e6_14 : Rule := ⟨"附属绿化工程竣工后，住房城乡建设等部门", none, "", none, .notify, "通知", "城市绿化主管部门予以核实"⟩
theorem rule_669c880f94e6_14 (e : Evidence) :
    review check_669c880f94e6_14 e = .missing ↔ gap check_669c880f94e6_14 e :=
  gap_iff check_669c880f94e6_14 e
example : tests check_669c880f94e6_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第五条（节选）　河湖长名单应当向社会公布。
公示公开要求
-/
def check_dca7a61bd553_5 : Rule := ⟨"河湖长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_dca7a61bd553_5 (e : Evidence) :
    review check_dca7a61bd553_5 e = .missing ↔ gap check_dca7a61bd553_5 e :=
  gap_iff check_dca7a61bd553_5 e
example : tests check_dca7a61bd553_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
