import Std

/- 《南通市文明行为促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-01-25，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
-/

namespace LocalLaw.«江苏省».«南通市».«南通市文明行为促进条例»

/- 原文
第十八条　厉行节约、反对浪费，鼓励按需适量点餐或者取餐，践行“光盘行动”。
推进文明健康用餐，拒食野味，使用公筷公勺，推行分餐制。
餐饮经营者应当在显著位置张贴节约、文明健康用餐提示，采取措施防止食品浪费，提供公筷公勺和打包服务。
-/

/- 餐饮经营者。分开记录显著提示、防浪费措施、公筷公勺和打包服务四项要求 -/
def diningCompliance (notice prevention utensils takeaway : Bool) : Bool :=
  notice && prevention && utensils && takeaway

theorem diningCompliance_givenServices (notice : Bool) :
    diningCompliance notice true true true = notice := by
  cases notice <;> decide

example : diningCompliance true true true true = true := by decide
example : diningCompliance true true true false = false := by decide

/- 原文
第二十四条　市、县（市、区）人民政府及其有关部门应当建立健全不文明行为的投诉、举报制度，向社会公布投诉、举报电话以及其他监督方式，依法及时受理、查处不文明行为，并对举报人、投诉人的个人信息予以保密。
-/

/- 投诉举报制度。记录制度建立健全、监督渠道公开、及时受理查处及个人信息保密 -/
def complaintCompliance (system disclosure timelyHandling confidentiality : Bool) : Bool :=
  system && disclosure && timelyHandling && confidentiality

theorem complaintCompliance_givenProcedure (confidentiality : Bool) :
    complaintCompliance true true true confidentiality = confidentiality := by
  cases confidentiality <;> decide

example : complaintCompliance true true true true = true := by decide
example : complaintCompliance true true true false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市文明行为促进条例»
