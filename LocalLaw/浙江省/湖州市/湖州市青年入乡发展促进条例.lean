import Std

/- 《湖州市青年入乡发展促进条例》
湖州市人民代表大会 · 索引公布日 2026-04-01，施行日 2026-05-20
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市青年入乡发展促进条例»

/- 原文
第十一条　市、区县人民政府应当动态更新科技创新供给、需求等清单。
支持青年科技人才领衔或者参与重大科技任务、关键核心技术攻关，推动创新链、产业链、供应链的重要技术、设备和产品实现突破。支持青年利用智算中心、行业云平台、新型实验室体系等科技基础设施，开展科技研究、开发和应用。
支持青年创办科技服务主体，开发科技服务产品，为企业和社会提供研究开发、技术转移、检验检测认证、创业孵化等专业科技服务和综合科技服务。
-/

/- 第一款所列科技创新清单动态更新。检查所列供给和需求清单是否均安排动态更新 -/
def listedUpdatesCovered (supply demand : Bool) : Bool := supply && demand

theorem updatesCoverSupplyAndDemand (supply demand : Bool) :
    listedUpdatesCovered supply demand = true ↔ supply = true ∧ demand = true := by
  cases supply <;> cases demand <;> decide

example : listedUpdatesCovered true true = true := by decide
example : listedUpdatesCovered true false = false := by decide

/- 原文
第十六条　本市推进教育科技人才一体改革和人才评价体系改革。
市、区县人民政府应当深化高等院校、科研院所、职业学校和企业之间的青年人才“双进双融双聘”机制，实施卓越工程师培育工程，组建现代化产学研联盟，共建创新创业基地、联合实验室、科创平台，支持青年开展基础研究、原始创新、应用开发、成果转化等全链条创新创业。
市、区县人民政府应当探索单独报送、单独标准、单独评审机制，赋予创新型企业更大人才认定自主权。
-/

/- 第三款所列人才认定机制探索。分别检查探索是否涵盖单独报送、单独标准和单独评审 -/
def explorationCovered (reporting standards review : Bool) : Bool :=
  reporting && standards && review

theorem explorationCoversThreeMechanisms (reporting standards review : Bool) :
    explorationCovered reporting standards review = true ↔
    reporting = true ∧ standards = true ∧ review = true := by
  cases reporting <;> cases standards <;> cases review <;> decide

example : explorationCovered true true true = true := by decide
example : explorationCovered true false true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市青年入乡发展促进条例»
