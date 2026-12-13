import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第六十七条（节选）　本条例所称共用设施设备，是指物业区域内供排水和供气管道、水箱、加压泵、电梯、天线、照明和消防设施、绿地、道路、沟渠、池、井、非经营性车场车库、公益性文体设施和共用设施设备使用的房屋等。
地方文件明列术语与完整释义
-/
def check_5a700e25ed78_67 : Rule :=
  ⟨"共用设施设备", "物业区域内供排水和供气管道、水箱、加压泵、电梯、天线、照明和消防设施、绿地、道路、沟渠、池、井、非经营性车场车库、公益性文体设施和共用设施设备使用的房屋等"⟩
theorem rule_5a700e25ed78_67 (e : Review) :
    assess check_5a700e25ed78_67 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5a700e25ed78_67.term = .yes ∧
      ((e.description check_5a700e25ed78_67.meaning = .yes ∧ e.usage check_5a700e25ed78_67.term = .no) ∨
       (e.description check_5a700e25ed78_67.meaning = .no ∧ e.usage check_5a700e25ed78_67.term = .yes)) :=
  conflict_iff check_5a700e25ed78_67 e
example : tests check_5a700e25ed78_67 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
