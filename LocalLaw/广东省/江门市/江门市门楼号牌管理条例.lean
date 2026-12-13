import Std

/- 《江门市门楼号牌管理条例》
江门市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
-/

namespace LocalLaw.«广东省».«江门市».«江门市门楼号牌管理条例»

/- 原文
第六条　公安机关以一定顺序对路、街、巷两侧，相对封闭的住宅区、园区、商业区、办公区，自然村等为单位的建筑物编排门楼号。除历史形成的编号顺序以外，不得重号、跳号。
（一）住宅区、机关、学校、园区、商业区等围闭式建筑群，原则上以主出入口大门编排一个门楼号；该建筑群范围内的建筑物应当以一定顺序编制楼栋号；较大的住宅区、机关、学校、园区、商业区等围闭式建筑群有两个及以上出入门口的，如果有现实需要，可以按照出入门口所在的路、街、巷名称分别编排门楼号，以主要出入口的门牌号为主号；
（二）同一建筑物中具有两个及以上单独出入楼梯口（门口）的应当编排单元号；楼栋内有两个及以上独立房屋的应当编排户（室）号；
（三）农村房屋门楼号以村民小组为单位，依照自然地理环境、房屋建筑布局编号；有道路、街巷地名的应当依据道路、街巷名称编号；原则上一块宅基地编排一个门楼号,独立分户的可以编排户（室）号；
（四）路、街、巷两侧有空地待建设的，应当按规划建设情况预留空号；未预留空号又需要新增号的，可以在现有门牌号下按顺序增加编排附号，附号后不得再增加附号；建筑物翻新、扩建或者改建的，沿用原号。
-/

/- 第一项围闭式建筑群。较大建筑群有至少两个门口且有现实需要时可分别编排 -/
def separateEntranceNumbers (large need : Bool) (entrances : Nat) : Bool :=
  large && need && decide (2 ≤ entrances)

theorem multiple_entrances_threshold (large need : Bool) :
    separateEntranceNumbers large need 1 = false := by
  cases large <;> cases need <;> decide

example : separateEntranceNumbers true true 2 = true := by decide
example : separateEntranceNumbers true false 3 = false := by decide

/- 原文
第八条　经批准建造的建筑物（含临时建筑物），竣工验收后，建设单位、所有权人或者宅基地使用权人可以向建筑物所在地公安机关申请确认门楼号。
预售阶段的商品房（含住宅、商铺、商品厂房等）、需要办理在建工程抵押的建筑物，建设单位或者所有权人应当在建筑物预测绘前向建筑物所在地公安机关申请确认门楼号。
申请确认门楼号需要提交以下材料：
（一）编制门楼号建筑物的建设总平面图；
（二）建设工程规划许可证（临时建设工程规划许可证）。
农村宅基地使用权人需要提交宅基地批准文件或者建筑物所在地镇人民政府、街道办事处（园区）规定的有效证明材料。
-/

/- 第二款。预售商品房或需在建工程抵押的建筑物由建设单位或所有权人在预测绘前申请 -/
def requiresEarlyApplication (presale constructionMortgage : Bool) : Bool :=
  presale || constructionMortgage

theorem early_application_trigger (constructionMortgage : Bool) :
    requiresEarlyApplication true constructionMortgage = true := by rfl

example : requiresEarlyApplication false true = true := by decide
example : requiresEarlyApplication false false = false := by decide

/- 原文
第十条　未经批准已经建成的建筑物，各县（市、区）公安机关根据行政管理和实际情况的需要，可以根据本条例第六条编制临时门楼号。
临时门楼号仅用于标识建筑物地址信息，不作为该建筑物本身合法性的证明以及产权登记信息凭证使用。
-/

/- 第一款。未经批准而已建成的建筑物可依行政管理和实际需要选择编制临时号 -/
def mayAssignTemporaryNumber (built approved needed : Bool) : Bool :=
  built && !approved && needed

theorem temporary_number_requires_construction (approved needed : Bool) :
    mayAssignTemporaryNumber false approved needed = false := by rfl

example : mayAssignTemporaryNumber true false true = true := by decide
example : mayAssignTemporaryNumber true true true = false := by decide

/- 原文
第十二条　因建筑物拆除、灭失或者地名消失等原因需要注销门楼号的，建筑物所有人或者管理人应当到建筑物所在地公安机关申请注销，公安机关在日常工作中经核实也可以主动注销。注销的原门楼号作为预留号或者历史资料保留存档。
-/

/- 首句。需注销时所有人或管理人可以履行申请义务，另有公安核实后主动注销途径 -/
def cancellationRouteApplies (needed ownerOrManager police verified : Bool) : Bool :=
  needed && (ownerOrManager || (police && verified))

theorem authority_cancellation_requires_verification (needed : Bool) :
    cancellationRouteApplies needed false true false = false := by
  cases needed <;> decide

example : cancellationRouteApplies true false true true = true := by decide
example : cancellationRouteApplies true false true false = false := by decide

/- 原文
第十三条　门楼牌设置规范由市公安机关会同有关部门制定，并向社会公布。
-/

/- 设置规范程序。市公安机关会同有关部门制定并向社会公布设置规范 -/
def signStandardsProcedure (cityAuthority jointFormulation published : Bool) : Bool :=
  cityAuthority && jointFormulation && published

theorem published_standard_requires_joint_formulation (cityAuthority : Bool) :
    signStandardsProcedure cityAuthority false true = false := by
  cases cityAuthority <;> decide

example : signStandardsProcedure true true true = true := by decide
example : signStandardsProcedure true true false = false := by decide

/- 原文
第十四条　已确认门楼号的建筑物，由各县(市、区)公安机关按照确认的门楼号设置相应的门楼牌。
-/

/- 设置机关及牌号。门楼号已确认时由县级公安机关依据该号设置门楼牌 -/
def installsConfirmedSign (countyPolice : Bool) (confirmed installed : Option Nat) : Bool :=
  match confirmed with
  | none => true
  | some number => countyPolice && installed == some number

theorem sign_number_must_match_confirmation :
    installsConfirmedSign true (some 1) (some 2) = false := by decide

example : installsConfirmedSign true (some 1) (some 1) = true := by decide
example : installsConfirmedSign false (some 1) (some 1) = false := by decide

/- 原文
第十八条　公安机关设置的门楼牌的制作、安装、日常维护和管理费用，纳入同级政府财政预算予以保障。
因建筑物所有人或者管理人管理不善导致门楼牌损坏、丢失需要补装的，门楼牌制作、安装费用由建筑物所有人或者管理人承担。
-/

/- 第二款。管理不善导致损坏或丢失且需补装时由所有人或管理人承担制作和安装费 -/
def privateReplacementCost (poorManagement damaged lost replacementNeeded : Bool) : Bool :=
  poorManagement && (damaged || lost) && replacementNeeded

theorem replacement_cost_conditions (poorManagement damaged lost : Bool) :
    privateReplacementCost poorManagement damaged lost false = false := by
  cases poorManagement <;> cases damaged <;> cases lost <;> decide

example : privateReplacementCost true false true true = true := by decide
example : privateReplacementCost false false true true = false := by decide

end LocalLaw.«广东省».«江门市».«江门市门楼号牌管理条例»
