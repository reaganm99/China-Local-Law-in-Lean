import Std

/- 《揭阳市重点流域水环境保护条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2019-01-24，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市重点流域水环境保护条例»

/- 原文
第三十三条　从事河道采砂的单位和个人应当严格按照河道采砂许可证的规定以及河砂开采权出让合同的约定进行采砂，不得实施改变河势、损坏水工程、破坏水生态环境等法律、法规禁止的行为。
-/

/- 河道采砂合规要求。河道采砂应同时遵守许可证和开采权出让合同，并避免法律法规明令禁止的行为。 -/
def riverSandExtractionCompliant (permitFollowed contractFollowed prohibitedConduct : Bool) : Bool :=
  permitFollowed && contractFollowed && !prohibitedConduct

theorem prohibitedConductDefeatsCompliance :
    riverSandExtractionCompliant true true true = false := by decide

example : riverSandExtractionCompliant true true false = true := by decide
example : riverSandExtractionCompliant true false false = false := by decide

/- 原文
第四十六条　违反本条例第十六条第一款规定，建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目的，由有管辖权的县级以上人民政府依法责令关闭。
-/

/- 违法建设项目关闭条件。违反引用条款建设落入本条范围的严重污染水环境项目时，由有管辖权的县级以上政府依法责令关闭。 -/
def closureOrderRequired (violatesArticle16 coveredProject countyLevelOrAbove jurisdiction : Bool) : Bool :=
  violatesArticle16 && coveredProject && countyLevelOrAbove && jurisdiction

theorem closureRequiresJurisdiction :
    closureOrderRequired true true true false = false := by decide

example : closureOrderRequired true true true true = true := by decide
example : closureOrderRequired false true true true = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市重点流域水环境保护条例»
