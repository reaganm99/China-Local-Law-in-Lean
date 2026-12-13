import Std

/- 《大同市城市市容和环境卫生管理办法》
大同市人民代表大会常务委员会 · 索引公布日 2021-01-18，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
-/

namespace LocalLaw.«山西省».«大同市».«大同市城市市容和环境卫生管理办法»

/- 原文
第二十四条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料瓶、口香糖、包装袋等废弃物；
（三）将责任区内的垃圾等废弃物清扫或者堆放至公共场所；
（四）乱丢电池、荧光管、显示屏等有毒有害物品；
（五）其他影响环境卫生的行为。
对宠物在户外排泄的粪便，饲养者应当立即清除。
-/

/- 宠物饲养者的户外清除义务。宠物在户外排泄粪便时，由饲养者立即清除 -/
def owesImmediatePetCleanup (isKeeper outdoors petDefecated : Bool) : Bool :=
  isKeeper && outdoors && petDefecated

theorem keeperMustClearOutdoorPetFeces (isKeeper outdoors petDefecated : Bool) :
    owesImmediatePetCleanup isKeeper outdoors petDefecated = true ↔
      isKeeper = true ∧ outdoors = true ∧ petDefecated = true := by
  cases isKeeper <;> cases outdoors <;> cases petDefecated <;> decide

example : owesImmediatePetCleanup true true true = true := by decide
example : owesImmediatePetCleanup true false true = false := by decide

/- 原文
第三十二条　城市公共厕所的设置，应当由县（区）人民政府城市市容和环境卫生主管部门根据城市居住人口密度和流动人口数量以及公共场所等特定区域的需要提出建议，并按照国家规定的标准由规划和自然资源、住房和城乡建设部门规划、设计，由城市建设单位建设，移交环境卫生单位管理。
对年久失修或者不符合规定标准的公共厕所，县（区）人民政府城市市容和环境卫生主管部门应当责令产权单位限期改造、修缮。
-/

/- 县区市容环境卫生主管部门的限期整改责令。对年久失修或不符合规定标准的公共厕所，应责令产权单位限期改造、修缮 -/
def mustOrderToiletRemediation (publicToilet longUnrepaired meetsStandard : Bool) : Bool :=
  publicToilet && (longUnrepaired || !meetsStandard)

theorem eitherDefectRequiresRemediationOrder
    (publicToilet longUnrepaired meetsStandard : Bool) :
    mustOrderToiletRemediation publicToilet longUnrepaired meetsStandard = true ↔
      publicToilet = true ∧ (longUnrepaired = true ∨ meetsStandard = false) := by
  cases publicToilet <;> cases longUnrepaired <;> cases meetsStandard <;> decide

example : mustOrderToiletRemediation true false false = true := by decide
example : mustOrderToiletRemediation true true true = true := by decide
example : mustOrderToiletRemediation true false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市城市市容和环境卫生管理办法»
