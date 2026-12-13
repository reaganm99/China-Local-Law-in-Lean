import Std

/- 《唐山市节约用水若干规定》
唐山市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市节约用水若干规定»

/- 原文
第十八条　支持培育节水服务产业，提高节水服务产业市场化、专业化、规范化水平，鼓励在煤炭、火力发电、钢铁、化工、造纸等高耗水工业推行合同节水管理，降低用水消耗。
建立健全用水权市场化交易相关制度，完善用水交易机制，鼓励通过自主交易、平台交易和政府回购等方式依法开展流域内、地区间、行业间、用水单位间用水权交易，调节优化用水需求，促进水资源节约保护、优化配置。
-/

/- 第二款明列的用水权交易方式和范围。依法开展且属于明列交易方式及范围时，符合本条明示鼓励情形 -/
def listedWaterTradingEncouraged
    (lawful voluntary platform repurchase withinBasin betweenRegions
     betweenIndustries betweenUsers : Bool) : Bool :=
  lawful && (voluntary || platform || repurchase) &&
    (withinBasin || betweenRegions || betweenIndustries || betweenUsers)

theorem listedWaterTradingEncouragementRequiresLegality
    (voluntary platform repurchase withinBasin betweenRegions betweenIndustries
     betweenUsers : Bool) :
    listedWaterTradingEncouraged false voluntary platform repurchase withinBasin
      betweenRegions betweenIndustries betweenUsers = false := rfl

example : listedWaterTradingEncouraged true false true false false true false false =
    true := by decide
example : listedWaterTradingEncouraged false false true false false true false false =
    false := by decide
example : listedWaterTradingEncouraged true false false false false true false false =
    false := by decide

/- 原文
第十九条　市、县级人民政府各有关部门及其工作人员应当依法履行节约用水监督管理职责，坚持严格规范公正文明执法，发现违法行为依法进行查处，严厉打击非法取用以及污染地下水等行为，未依法履行节约用水监督管理职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，依法依规给予处分；构成犯罪的，依法追究刑事责任。
被监督检查单位或者个人应当配合节约用水监督检查，如实提供有关资料和情况，不得拒绝、拖延或者谎报情况，不得妨碍监督检查人员依法履行职责。阻碍依法履行职责的，依照《中华人民共和国治安管理处罚法》有关规定处罚；构成犯罪的，依法追究刑事责任。
-/

/- 第二款受监督检查单位或个人的配合义务。须配合并如实提供资料和情况，不得拒绝、拖延、谎报或妨碍依法履职 -/
def waterInspectionCooperationCompliant
    (cooperated truthful refused delayed misrepresented obstructed : Bool) : Bool :=
  cooperated && truthful && !refused && !delayed && !misrepresented && !obstructed

theorem waterInspectionCooperationProhibitsDelay (delayed : Bool) :
    waterInspectionCooperationCompliant true true false delayed false false =
      !delayed := by
  cases delayed <;> rfl

example : waterInspectionCooperationCompliant true true false false false false =
    true := by decide
example : waterInspectionCooperationCompliant true true false true false false =
    false := by decide
example : waterInspectionCooperationCompliant true true false false false true =
    false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市节约用水若干规定»
