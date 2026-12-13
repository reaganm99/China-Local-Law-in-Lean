import Std

/- 《黄冈市文明行为促进条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2020-12-16，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市文明行为促进条例»

/- 原文
第三十一条　物流配送企业、互联网外卖企业应当建立企业交通安全管理制度，落实道路交通安全防范责任制度，与从业人员签订文明交通承诺书，促进本企业相关人员遵守交通秩序，文明出行。
-/

/- 物流配送、互联网外卖企业。以企业类别为前提，检查交通安全管理制度、防范责任制度和承诺书三项要求。 -/
def Art31Required (logistics takeout : Bool) : Bool :=
  logistics || takeout

def Art31Measures (management prevention commitments : Bool) : Bool :=
  management && prevention && commitments

theorem delivery_missing_commitments (management prevention : Bool) :
    Art31Required true false = true ∧ Art31Measures management prevention false = false := by
  cases management <;> cases prevention <;> decide

example : Art31Required false true && Art31Measures true true true = true := by decide
example : Art31Required true false && Art31Measures true false true = false := by decide

/- 原文
第三十五条　市和县（市、区）人民政府应当通过设立举报电话、电子邮箱、微信公众号和网站等方式建立不文明行为举报机制，对举报的有关事项应当及时依法处理，将处理结果告知举报人，并对举报人身份信息予以保密。
-/

/- 市和县（市、区）人民政府的举报机制。以机制建立、及时依法处理、告知结果、身份保密为四项条件。 -/
def Art35Measures (mechanism timelyLawful notified confidential : Bool) : Bool :=
  mechanism && timelyLawful && notified && confidential

theorem reporting_requires_confidentiality (mechanism : Bool) :
    Art35Measures mechanism true true false = false := by
  cases mechanism <;> decide

example : Art35Measures true true true true = true := by decide
example : Art35Measures true true false true = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市文明行为促进条例»
