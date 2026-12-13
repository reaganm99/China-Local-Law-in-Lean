import Std

/- 《辽宁省清真食品生产经营管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2012-09-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省清真食品生产经营管理条例»

/- 原文
第十九条　民族事务行政主管部门和其他有关行政部门在调查涉嫌违法行为时可以采取下列措施，有关单位和个人应当予以配合：
（一）进入生产经营场所实施现场检查，录制视听资料；
（二）对生产经营的食品进行检验、检测；
（三）询问相关当事人和证人；
（四）查阅、复制与生产经营清真食品有关的进货凭证、出货台账、合同、账册、票证和单据等相关资料；
（五）检查与清真食品生产经营有关的运输车辆和其他设备、工具；
（六）查封、扣押违法生产经营的食品，以及用于违法生产经营的运输车辆和其他设备、工具；
（七）查封违法从事生产经营活动的场所。
-/

/- 第四项查阅、复制业务资料。民族事务行政主管部门调查涉嫌违法行为时可查阅、复制与清真食品生产经营有关的凭证等资料 -/
def recordsReviewAllowed (investigatesSuspectedViolation relevantBusinessRecords : Bool) : Bool :=
  investigatesSuspectedViolation && relevantBusinessRecords

theorem relevantRecordsDuringSuspectedViolationInvestigation :
    recordsReviewAllowed true true = true := by decide

example : recordsReviewAllowed true false = false := by decide
example : recordsReviewAllowed false true = false := by decide

/- 原文
第二十四条　违反本条例，以非清真食品冒充清真食品销售，或者生产经营伪劣清真食品的，由工商、质监、食品药品监管、公安等部门按照国家有关生产、销售伪劣商品的规定处理。
-/

/- 两类违法行为的处理依据。非清真食品冒充清真食品销售，或者生产经营伪劣清真食品的，适用国家有关生产、销售伪劣商品的规定 -/
def counterfeitGoodsRulesApply (sellsAsHalal producesOrMarketsCounterfeitHalal : Bool) : Bool :=
  sellsAsHalal || producesOrMarketsCounterfeitHalal

theorem eitherConductTriggersCounterfeitGoodsRules (a b : Bool) :
    counterfeitGoodsRulesApply a b = true ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> decide

example : counterfeitGoodsRulesApply true false = true := by decide
example : counterfeitGoodsRulesApply false true = true := by decide
example : counterfeitGoodsRulesApply false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省清真食品生产经营管理条例»
