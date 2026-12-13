import Std

/- 《福州市海上丝绸之路史迹保护条例》
福州市人民代表大会常务委员会 · 索引公布日 2018-08-10，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
-/

namespace LocalLaw.«福建省».«福州市».«福州市海上丝绸之路史迹保护条例»

/- 原文
第一条　为了加强福州市海上丝绸之路史迹(以下简称"海丝史迹")的保护，促进海丝史迹的合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《福建省文物保护管理条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例同时以史迹保护和合理利用为目标 -/
def heritagePurposeCovered (protects reasonablyUses : Bool) : Bool :=
  protects && reasonablyUses

theorem heritagePurposeIncludesReasonableUse {protects reasonablyUses : Bool}
    (h : heritagePurposeCovered protects reasonablyUses = true) : reasonablyUses = true := by
  cases protects <;> cases reasonablyUses <;> simp_all [heritagePurposeCovered]

example : heritagePurposeCovered true true = true := rfl
example : heritagePurposeCovered true false = false := rfl

/- 原文
第四条　市、[县（市、区）人民政府]{.mark}负责本行政区域内海丝史迹保护工作，建立联席会议制度，统筹、协调、解决海丝史迹保护的重大事项及相关工作。
-/

/- 联席会议制度。市、县级政府均对所辖区域承担史迹保护职责并建立联席会议制度 -/
inductive HeritageAuthority where
  | municipal | countyLevel | other

def mustEstablishJointMeeting (authority : HeritageAuthority) (inJurisdiction : Bool) : Bool :=
  match authority with
  | .municipal | .countyLevel => inJurisdiction
  | .other => false

theorem countyEstablishesJointMeeting : mustEstablishJointMeeting .countyLevel true = true := rfl

example : mustEstablishJointMeeting .municipal true = true := rfl
example : mustEstablishJointMeeting .countyLevel false = false := rfl

/- 原文
第十五条　海丝史迹保护规划应当分类划定海丝史迹的保护区域：
（一）对列入世界文化遗产名录和中国世界文化遗产预备名单的，应当划定遗产区和缓冲区，并设立界碑（桩）；
（二）对未列入世界文化遗产名录或者中国世界文化遗产预备名单，但属于文物保护单位的，应当划定保护范围和建设控制地带；
（三）对不属于文物保护单位，但列入不可移动文物登记点和历史建筑、传统风貌建筑的，应当划定保护范围。
-/

/- 分类划定保护区域。保护规划按各项所列的史迹类别要求划界并在适用时设立界碑或界桩 -/
inductive HeritagePlanningClass where
  | listedHeritage | protectedMonument | registeredSiteOrBuilding

def protectionPlanComplete (category : HeritagePlanningClass)
    (heritageArea bufferArea markers protectionArea constructionControlArea : Bool) : Bool :=
  match category with
  | .listedHeritage => heritageArea && bufferArea && markers
  | .protectedMonument => protectionArea && constructionControlArea
  | .registeredSiteOrBuilding => protectionArea

theorem listedHeritageRequiresMarkers (heritageArea bufferArea protectionArea controlArea : Bool) :
    protectionPlanComplete .listedHeritage heritageArea bufferArea false protectionArea controlArea = false := by
  simp [protectionPlanComplete]

example : protectionPlanComplete .protectedMonument false false false true true = true := rfl
example : protectionPlanComplete .protectedMonument false false false true false = false := rfl
example : protectionPlanComplete .registeredSiteOrBuilding false false false true false = true := rfl

end LocalLaw.«福建省».«福州市».«福州市海上丝绸之路史迹保护条例»
