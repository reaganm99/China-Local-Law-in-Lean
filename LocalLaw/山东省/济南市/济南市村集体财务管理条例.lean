import Std

/- 《济南市村集体财务管理条例》
济南市人民代表大会常务委员会 · 索引公布日 2000-12-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
-/

namespace LocalLaw.«山东省».«济南市».«济南市村集体财务管理条例»

/- 原文
第三十一条　民主理财小组的职责
（一）检查监督村集体财务计划的执行情况；
（二）检查监督财会人员执行财务制度的情况；
（三）检查监督村集体资金及物资管理的情况；
（四）检查监督财务公开情况，听取和反映村民对财务管理工作的意见和建议；
（五）检查农业承包合同及其他经济合同的执行情况。
-/

/- 全文。民主理财小组检查计划财制资产公开及合同，听取反映村民意见。 -/
def villageFinanceOversight31 (democraticFinanceGroup checksPlan accountingCompliance assets disclosuresAndFeedback contracts : Bool) : Bool := democraticFinanceGroup && (checksPlan || accountingCompliance || assets || disclosuresAndFeedback || contracts)
theorem villageFinanceOversight31Positive : villageFinanceOversight31 true false false false true false = true := rfl
example : villageFinanceOversight31 true false false false true false = true := rfl
example : villageFinanceOversight31 false false false false true false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市村集体财务管理条例»
