import Std

/- 《深圳市生态公益林条例》
深圳市人民代表大会常务委员会 · 索引公布日 2019-04-12，施行日 2019-04-12
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市生态公益林条例»

/- 原文
第二十一条　市林业主管部门和各区人民政府负责组织、协调所管理的生态公益林林区病虫害的防治工作，负责建立森林病虫害的调查、预测和预报制度。国有林场、集体经济组织、林业工作站及有关经营单位，应当积极配合森林病虫害防治机构开展森林病虫害调查和防治工作。
-/

/- 市林业主管部门与区政府的管理职责。两个主体对各自管理的生态公益林林区负有组织协调职责。 -/
def Article21Rule (managedArea competentAuthority : Bool) : Bool :=
  managedArea && competentAuthority

theorem article21_required : Article21Rule true true = true := rfl

example : Article21Rule true true = true := rfl
example : Article21Rule false true = false := rfl

/- 原文
第二十二条　建设与改造生态公益林应当选用林木良种，按照混交林的标准合理搭配树种，禁止使用带有危险性病虫害的林木种苗进行育苗或者造林；造林设计方案应当具有相应的森林病虫害防治措施；对新造幼龄林、中龄林及其他应当封山育林的地区，由当地区人民政府组织实施。
-/

/- 封山育林组织主体。对位于本地区且应当封山育林的地区，由当地区人民政府组织实施。 -/
def Article22Rule (inDistrict closureRequired : Bool) : Bool :=
  inDistrict && closureRequired

theorem article22_required : Article22Rule true true = true := rfl

example : Article22Rule true true = true := rfl
example : Article22Rule true false = false := rfl

/- 原文
第二十三条　海关应当加强对进境林木种苗、木材和竹材的检疫，防止境外森林病虫害传入；森林病虫害防治机构应当依法对林木种苗、木材和竹材进行产地和调运检疫，一旦发现新传入的危险性病虫害，应当及时采取封锁和扑灭措施。
-/

/- 检疫职责主体与对象。进境林木种苗、木材和竹材由海关负责加强检疫。 -/
def Article23Rule (entry coveredMaterial : Bool) : Bool :=
  entry && coveredMaterial

theorem article23_required : Article23Rule true true = true := rfl

example : Article23Rule true true = true := rfl
example : Article23Rule false true = false := rfl

/- 原文
第二十四条　发生森林病虫害疫情时，各级人民政府和森林病虫害防治机构应当根据疫情危害程度，及时组织有关单位和个人采取扑灭措施，防止疫情蔓延，并按照国家规定逐级上报；使用灭虫剂或者其他药剂的，应当遵守有关规定，防止环境污染，保证人畜安全，减少杀伤有益生物。
-/

/- 疫情逐级报告。发生森林病虫害疫情时，各级人民政府及森林病虫害防治机构应按国家规定逐级上报。 -/
def Article24Rule (outbreak reportingAuthority : Bool) : Bool :=
  outbreak && reportingAuthority

theorem article24_required : Article24Rule true true = true := rfl

example : Article24Rule true true = true := rfl
example : Article24Rule false true = false := rfl

/- 原文
第二十五条　市、区林业主管部门依照法律、法规的规定保护、管理陆生野生动植物资源，其所属的野生动植物保护管理机构依照规定的职能协助主管部门做好陆生野生动植物的保护、管理工作，并接受主管部门的委托对违反规定的行为实施行政处罚。
-/

/- 所属机构受委托实施行政处罚。所属保护管理机构受主管部门委托，对违反规定的行为实施行政处罚。 -/
def Article25Rule (affiliated entrusted violation : Bool) : Bool :=
  affiliated && entrusted && violation

theorem article25_required : Article25Rule true true true = true := rfl

example : Article25Rule true true true = true := rfl
example : Article25Rule true false true = false := rfl

/- 原文
第三十二条　市、区林业主管部门依照本条例规定，责令违法者补种林木或者除治、扑灭森林病虫害，被责令人拒不履行或者履行不符合要求的，由市、区林业主管部门委托相关单位代为履行，所需费用由违法者承担。
-/

/- 补种林木代履行费用。林业主管部门责令违法者补种，拒绝履行或履行不合要求时委托代履行，费用由违法者承担。 -/
def Article32Rule (plantingOrder refusal deficient : Bool) : Bool :=
  plantingOrder && (refusal || deficient)

theorem article32_required : Article32Rule true false true = true := rfl

example : Article32Rule true false true = true := rfl
example : Article32Rule false true true = false := rfl

/- 原文
第三十四条　本条例自2002年10月1[日起]{.mark}施行。
-/

/- 施行日。原文载明自2002年10月1日施行，按年月日顺序编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def Article34OnOrAfterStart (date : Nat) : Bool :=
  20021001 ≤ date

theorem article34_start : Article34OnOrAfterStart 20021001 = true := rfl

example : Article34OnOrAfterStart 20021001 = true := rfl
example : Article34OnOrAfterStart 20020930 = false := rfl

end LocalLaw.«广东省».«深圳市».«深圳市生态公益林条例»
