import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十二条（节选）　法规草案应当在淮南人大网和《淮南日报》等媒体上公布，
公示公开要求
-/
def check_d12bfe2853d5_32 : Rule := ⟨"法规草案", none, "在淮南人大网和《淮南日报》等媒体上", none, .publish, "公布", ""⟩
theorem rule_d12bfe2853d5_32 (e : Evidence) :
    review check_d12bfe2853d5_32 e = .missing ↔ gap check_d12bfe2853d5_32 e :=
  gap_iff check_d12bfe2853d5_32 e
example : tests check_d12bfe2853d5_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第四十三条（节选）　对市人民代表大会及其常务委员会制定的法规作出的具体应用问题的解释，应当报常务委员会备案。
登记备案要求
-/
def check_d12bfe2853d5_43 : Rule := ⟨"对市人民代表大会及其常务委员会制定的法规作出的具体应用问题的解释，", none, "报常务委员会", none, .register, "备案", ""⟩
theorem rule_d12bfe2853d5_43 (e : Evidence) :
    review check_d12bfe2853d5_43 e = .missing ↔ gap check_d12bfe2853d5_43 e :=
  gap_iff check_d12bfe2853d5_43 e
example : tests check_d12bfe2853d5_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第十条（节选）　首次业主大会会议召开后，业主大会筹备组应当将筹备经费的使用情况在物业管理区域内显著位置向全体业主公布，
公示公开要求
-/
def check_07db8bafcc31_10 : Rule := ⟨"首次业主大会会议召开后，业主大会筹备组", none, "将筹备经费的使用情况在物业管理区域内显著位置", some "向全体业主", .publish, "公布", ""⟩
theorem rule_07db8bafcc31_10 (e : Evidence) :
    review check_07db8bafcc31_10 e = .missing ↔ gap check_07db8bafcc31_10 e :=
  gap_iff check_07db8bafcc31_10 e
example : tests check_07db8bafcc31_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第十四条（节选）　制定地方性法规和政府规章，应当将草案向社会公布，
公示公开要求
-/
def check_ab71613475ed_14 : Rule := ⟨"制定地方性法规和政府规章，", none, "将草案", some "向社会", .publish, "公布", ""⟩
theorem rule_ab71613475ed_14 (e : Evidence) :
    review check_ab71613475ed_14 e = .missing ↔ gap check_ab71613475ed_14 e :=
  gap_iff check_ab71613475ed_14 e
example : tests check_ab71613475ed_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
