import Std

/- 《河北省促进绿色建筑发展条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-07-30，施行日 2020-07-30
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
-/

namespace LocalLaw.«河北省».«本级».«河北省促进绿色建筑发展条例»

/- 原文
第十八条　房地产开发企业销售商品房，应当在商品房买卖合同、质量保证书和使用说明书中载明绿色建筑等级，以及节能措施、节水设施设备的保修期限、保护要求等内容，并对其真实性、准确性负责。
-/

/- 商品房销售文件披露。用布尔值表示各文件是否载明本条要求的内容，并检查所载内容的真实性和准确性 -/
def art18SaleCompliant (contract warranty manual truthful accurate : Bool) : Bool :=
  contract && warranty && manual && truthful && accurate

theorem art18_manual_required (truthful accurate : Bool) :
    art18SaleCompliant true true false truthful accurate = false := rfl

example : art18SaleCompliant true true true true true = true := rfl
example : art18SaleCompliant true true false true true = false := rfl

/- 原文
第二十条　建筑物所有权人或者使用权人与物业服务企业签订的服务合同，应当载明符合绿色建筑运营要求的物业管理内容。
物业服务企业应当将绿色建筑运营要求纳入物业管理制度，由技术人员或者委托专业服务企业负责节能、节水等设施设备的维护和保养。
-/

/- 物业服务合同、制度和设施养护。检查合同及制度是否纳入对应的绿色建筑运营要求，并检查设施设备养护是否由技术人员或受托专业服务企业负责 -/
def art20PropertyCompliant (contract policy technicians commissionedProfessionals : Bool) : Bool :=
  contract && policy && (technicians || commissionedProfessionals)

theorem art20_maintenance_provider_required (contract policy : Bool) :
    art20PropertyCompliant contract policy false false = false := by
  cases contract <;> cases policy <;> rfl

example : art20PropertyCompliant true true true false = true := rfl
example : art20PropertyCompliant true true false true = true := rfl
example : art20PropertyCompliant true true false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省促进绿色建筑发展条例»
