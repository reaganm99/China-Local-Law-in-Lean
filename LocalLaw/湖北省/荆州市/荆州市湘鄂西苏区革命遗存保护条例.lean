import Std

/- 《荆州市湘鄂西苏区革命遗存保护条例》
荆州市人民代表大会常务委员会 · 索引公布日 2021-01-01，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市湘鄂西苏区革命遗存保护条例»

/- 原文
第十四条　保护名录内尚未被公布为文物的革命遗存，市、县两级人民政府可以根据其历史价值和保护现状，认定或者申报相应级别的文物保护单位。
-/

/- 认定或申报文物保护单位的对象。保护名录内尚未公布为文物的革命遗存符合本条的对象条件。 -/
def eligibleSiteForRecognition (listed publishedAsRelic : Bool) : Bool :=
  listed && !publishedAsRelic

theorem publishedSiteOutsideScope (listed : Bool) :
    eligibleSiteForRecognition listed true = false := by cases listed <;> decide

example : eligibleSiteForRecognition true false = true := by decide
example : eligibleSiteForRecognition false false = false := by decide

/- 原文
第十九条　革命遗存应当按照权属类型确定保护管理责任人：
（一）革命遗存属于国有的，使用权人为保护管理责任人；
（二）革命遗存为非国有的，产权所有人为保护管理责任人；
（三）革命遗存产权不明，且暂无使用权人的，由所在地县级文化和旅游部门指定保护管理责任人。
-/

/- 第三项指定保护管理责任人。产权不明且暂无使用权人时，由所在地县级文化和旅游部门指定保护管理责任人。 -/
def countyDesignationRequired (ownershipUnclear existingUser : Bool) : Bool :=
  ownershipUnclear && !existingUser

theorem existingUserBarsDesignation (ownershipUnclear : Bool) :
    countyDesignationRequired ownershipUnclear true = false := by
  cases ownershipUnclear <;> decide

example : countyDesignationRequired true false = true := by decide
example : countyDesignationRequired false false = false := by decide

/- 原文
第二十三条　未被公布为文物和烈士纪念设施的革命遗存的修缮、保养，应当在所在地县级文化和旅游部门的指导下进行，尊重历史，注重保持原貌。
-/

/- 受县级文化和旅游部门指导的修缮保养。革命遗存未公布为文物或烈士纪念设施时，其修缮保养应在所在地县级文化和旅游部门指导下进行。 -/
def countyGuidanceRequired (maintenance publishedRelic publishedMemorial : Bool) : Bool :=
  maintenance && !publishedRelic && !publishedMemorial

theorem publishedMemorialOutsideScope :
    countyGuidanceRequired true false true = false := rfl

example : countyGuidanceRequired true false false = true := by decide
example : countyGuidanceRequired false false false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市湘鄂西苏区革命遗存保护条例»
