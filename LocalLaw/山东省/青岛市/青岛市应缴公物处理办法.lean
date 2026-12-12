import Std

/- 《青岛市应缴公物处理办法》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市应缴公物处理办法»

/- 原文
第五条　处理应缴公物应当按其性质、价值不同分类处理。进行处理时，有关部门和单位应当将需处理的应缴公物开列清单，经其主管部门审核报财政部门审批。\
-/

/- 应缴公物处理审批程序。按性质和价值分类，开列清单，经主管部门审核后报财政部门审批 -/
def disposalProcedureComplete
    (classifiedByNatureAndValue inventoryPrepared supervisoryReviewed fiscalApproved : Bool) : Bool :=
  classifiedByNatureAndValue && inventoryPrepared && supervisoryReviewed && fiscalApproved

theorem supervisoryReviewDoesNotReplaceFiscalApproval :
    disposalProcedureComplete true true true false = false := by decide

example : disposalProcedureComplete true true true true = true := by decide
example : disposalProcedureComplete true false true true = false := by decide

/- 原文
第六条　处理应缴公物，实行公开拍卖。不宜拍卖的，有关部门和单位可以按规定变价处理，报财政部门备案。
应缴公物的拍卖业务，由市人民政府指定的拍卖人承办。
拍卖应缴公物的具体办法，由青岛市人民政府制定。\
-/

/- 应缴公物处置方式。原则上公开拍卖且由市政府指定的拍卖人承办，不宜拍卖的可以按规定变价处理并报财政部门备案 -/
def disposalMethodCompliant
    (publicAuction designatedAuctioneer unsuitableForAuction saleUnderRules filedWithFinance : Bool) : Bool :=
  if publicAuction then designatedAuctioneer
  else unsuitableForAuction && saleUnderRules && filedWithFinance

theorem saleWithoutAuctionRequiresException
    (designatedAuctioneer unsuitableForAuction saleUnderRules filedWithFinance : Bool) :
    disposalMethodCompliant false designatedAuctioneer unsuitableForAuction saleUnderRules filedWithFinance = true ↔
      unsuitableForAuction = true ∧ saleUnderRules = true ∧ filedWithFinance = true := by
  simp [disposalMethodCompliant, and_assoc]

example : disposalMethodCompliant false false true true true = true := by decide
example : disposalMethodCompliant false false true true false = false := by decide
example : disposalMethodCompliant true false false false false = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市应缴公物处理办法»
