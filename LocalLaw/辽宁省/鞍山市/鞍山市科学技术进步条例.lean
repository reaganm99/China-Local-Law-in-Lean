import Std

/- 《鞍山市科学技术进步条例》
鞍山市人民代表大会 · 国家库快照版本 4028abcc61277793016127fb73e73c5e
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市科学技术进步条例»

/- 原文
第三条　本市科学技术进步工作坚持科学发展观，面向经济建设和社会发展，实行自主创新、重点跨越、支撑发展、引领未来的指导方针，鼓励科学技术研究开发，推动应用科学技术改造传统产业，推进农业科学技术进步，发展高新技术产业和社会事业。
-/

/- 科技进步工作的方针。同时实行自主创新、重点跨越、支撑发展、引领未来四项方针。 -/
def scienceGuidelines (innovation breakthroughs support future : Bool) : Bool :=
  innovation && breakthroughs && support && future

theorem futureGuidanceRequired (i b s : Bool) :
    scienceGuidelines i b s false = false := by cases i <;> cases b <;> cases s <;> decide

example : scienceGuidelines true true true true = true := by decide
example : scienceGuidelines true false true true = false := by decide

/- 原文
第二十一条　市人民政府通过设立专利申报补助资金等方式鼓励本市单位、个人申报国内外专利，支持企业单位制定实施知识产权战略。
市人民政府通过设立资助专利技术产业化项目等方式鼓励专利技术的实施。
-/

/- 市人民政府专利申报补助。本市单位和个人申报国内或国外专利均在鼓励范围之内，资金补助为鼓励方式之一。 -/
inductive PatentApplicant where
  | localUnit | localIndividual | outsideCity

inductive PatentFiling where
  | domestic | foreign | none

def encouragedPatentFiling : PatentApplicant → PatentFiling → Bool
  | .outsideCity, _ => false
  | _, .none => false
  | _, _ => true

theorem localIndividualForeignFilingCovered :
    encouragedPatentFiling .localIndividual .foreign = true := rfl

example : encouragedPatentFiling .localUnit .domestic = true := by decide
example : encouragedPatentFiling .outsideCity .foreign = false := by decide

/- 原文
第四十四条　市科技专项资金是政府财政预算安排的引导性资金，应当主要用于下列事项的投入：
（一）对实现国家战略、保障安全、促进本市重点产业和战略性新兴产业发展具有重要作用的科学技术研究开发；
（二）为在本市实施的国家"863"项目、国家工程技术研究中心等国家级和省级重大科学技术项目提供配套支持；
（三）为从事公益性研究的科学技术研究开发机构提供运行保障；
（四）支持建设科学技术基础设施、购置科学技术仪器设备以及建设完善创业孵化服务和研发公共服务平台，开展科技创新活动；
（五）支持科学技术成果和专利的应用转化、关键技术攻关产业化、产学研联盟、国际科技合作、海外学子创业、社会事业、软科学研究和科技型中小企业的技术创新活动；
（六）支持农业新品种、新技术的研究开发及推广应用；
（七）支持科学技术基础研究和科学技术人才培养；
（八）支持科学技术普及；
（九）对符合条件的科技项目予以扶持；
（十）其他与国家、省和本市经济社会发展相关的科学技术进步工作。
县（市）区科技专项资金的使用方向，依据市科技专项资金的投入，结合本地区实际情况确定。
-/

/- 县市区科技专项资金的使用方向。使用方向的确定依据市级专项资金投入，并结合本地区实际情况。 -/
def districtFundingDirection (basedOnCityFunding reflectsLocalConditions : Bool) :
    Bool :=
  basedOnCityFunding && reflectsLocalConditions

theorem cityFundingAloneInsufficient :
    districtFundingDirection true false = false := rfl

example : districtFundingDirection true true = true := by decide
example : districtFundingDirection false true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市科学技术进步条例»
