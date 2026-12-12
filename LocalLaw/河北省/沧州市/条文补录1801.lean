import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第十条（节选）　因大型群众性活动等情形出现公共交通客流集中、正常运营服务安排难以满足需求的，城市公共汽车客运经营企业应当按照市、县级人民政府交通运输主管部门的要求，及时采取增开临时班次、缩短发车间隔、延长运营时间等措施，
依明示要求办理
-/
def check_d18274ccfc10_10 : Rule := ⟨"因大型群众性活动等情形出现公共交通客流集中、正常运营服务安排难以满足需求的，城市公共汽车客运经营企业", .instruction, "按照市、县级人民政府交通运输主管部门的要求", "及时采取增开临时班次、缩短发车间隔、延长运营时间等措施"⟩
theorem rule_d18274ccfc10_10 (e : Evidence) :
    review check_d18274ccfc10_10 e = .missing ↔ gap check_d18274ccfc10_10 e :=
  gap_iff check_d18274ccfc10_10 e
example : tests check_d18274ccfc10_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十一条（节选）　爱卫会有关成员单位应当按照职责分工，加强对城乡结合部、城中村、老旧小区、建筑工地、校园周边、农贸市场、背街小巷、公路铁路沿线、旅游景区等区域的环境卫生治理，
依明示要求办理
-/
def check_bb1eab8ac1fa_21 : Rule := ⟨"爱卫会有关成员单位", .instruction, "按照职责分工", "加强对城乡结合部、城中村、老旧小区、建筑工地、校园周边、农贸市场、背街小巷、公路铁路沿线、旅游景区等区域的环境卫生治理"⟩
theorem rule_bb1eab8ac1fa_21 (e : Evidence) :
    review check_bb1eab8ac1fa_21 e = .missing ↔ gap check_bb1eab8ac1fa_21 e :=
  gap_iff check_bb1eab8ac1fa_21 e
example : tests check_bb1eab8ac1fa_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
