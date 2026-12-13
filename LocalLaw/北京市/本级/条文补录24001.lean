import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第四十三条（节选）　（一）地方气象事业项目，是指市和区人民政府根据本地区经济社会发展的需要建设的气象探测系统、气象通信系统、气象信息处理系统、气象预报系统、气象灾害监测预警系统、气象服务系统、人工影响天气、气候资源开发利用和保护等项目。
地方文件明列术语与完整释义
-/
def check_de0bb4aa3ade_43 : Rule :=
  ⟨"地方气象事业项目", "市和区人民政府根据本地区经济社会发展的需要建设的气象探测系统、气象通信系统、气象信息处理系统、气象预报系统、气象灾害监测预警系统、气象服务系统、人工影响天气、气候资源开发利用和保护等项目"⟩
theorem rule_de0bb4aa3ade_43 (e : Review) :
    assess check_de0bb4aa3ade_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_de0bb4aa3ade_43.term = .yes ∧
      ((e.description check_de0bb4aa3ade_43.meaning = .yes ∧ e.usage check_de0bb4aa3ade_43.term = .no) ∨
       (e.description check_de0bb4aa3ade_43.meaning = .no ∧ e.usage check_de0bb4aa3ade_43.term = .yes)) :=
  conflict_iff check_de0bb4aa3ade_43 e
example : tests check_de0bb4aa3ade_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
