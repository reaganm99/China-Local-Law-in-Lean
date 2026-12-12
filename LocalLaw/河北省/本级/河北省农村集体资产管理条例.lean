import Std

/- 《河北省农村集体资产管理条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612869a565283b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
-/

namespace LocalLaw.«河北省».«本级».«河北省农村集体资产管理条例»

/- 原文
第十条　对农村集体资产所有权的认定产生纠纷时，除法律、法规另有规定外，由当事人协商解决。协商不成的，由当地人民政府协调处理，也可以直接向人民法院提起诉讼。
-/

/- 集体资产所有权纠纷的起诉路径。无另行规定时，协商不成可选择政府协调或直接起诉 -/
def mayDirectlySueUnderArticle10 (ownershipDispute specialRule negotiationFailed
    _governmentCoordination : Bool) : Bool :=
  ownershipDispute && !specialRule && negotiationFailed

theorem courtRouteIndependentOfCoordination (governmentCoordination : Bool) :
    mayDirectlySueUnderArticle10 true false true governmentCoordination = true := by rfl

example : mayDirectlySueUnderArticle10 true false true false = true := by decide
example : mayDirectlySueUnderArticle10 true true true false = false := by decide

/- 原文
第十七条　农村集体经济组织应当建立集体资产经营制度。集体资产实行承包、租赁经营的，除法律、法规和规章另有规定外，应当采取招标、投标等方式确定经营者。禁止利用职权压价发包、出租集体资产。
农村集体经济组织以集体资产参股、联营和实行股份合作经营前，必须清产核资，清理债权债务，进行资产评估。
-/

/- 集体资产承包、租赁经营者的确定方式。采取承包或租赁经营时，除法律、法规、规章另有规定外，应通过招标投标等方式确定经营者 -/
def selectionProcedureSatisfied (contracted leased specialRule biddingOrSimilar : Bool) : Bool :=
  !((contracted || leased) && !specialRule) || biddingOrSimilar

theorem leaseRequiresSelectionProcedure (contracted biddingOrSimilar : Bool) :
    selectionProcedureSatisfied contracted true false biddingOrSimilar = biddingOrSimilar := by
  simp [selectionProcedureSatisfied]

example : selectionProcedureSatisfied false true true false = true := by decide
example : selectionProcedureSatisfied true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省农村集体资产管理条例»
