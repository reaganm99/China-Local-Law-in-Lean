import Std

/- 《杭州市智慧经济促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2015-10-14，施行日 2015-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市智慧经济促进条例»

/- 原文
第十七条　新建建筑物内的通信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内的通信管道，应当纳入新建建筑物建设项目的设计文件，与建设项目同时施工与验收。
已有建筑物驻地网的新建、改建、扩建，应当对所有通信、广播电视、互联网等业务经营者和其他驻地网建设单位开放，实行平等接入、公平竞争。
通信、广播电视、互联网等业务经营者不得与建设单位、物业服务企业、业主委员会等订立排他性、垄断性协议，或者以其他方式实施排他性、垄断性行为。
-/

/- 第十七条第一款。新建建筑物内的指定信息管线、配线设施和建设项目用地内的通信管道须纳入设计文件，并与项目同时施工和验收 -/
def satisfiesInformationFacilityDuty (coveredFacility includedInDesign
    constructedTogether acceptedTogether : Bool) : Bool :=
  !coveredFacility || (includedInDesign && constructedTogether && acceptedTogether)

theorem separateAcceptanceViolates (includedInDesign : Bool) :
    satisfiesInformationFacilityDuty true includedInDesign true false = false := by
  simp [satisfiesInformationFacilityDuty]

example : satisfiesInformationFacilityDuty true true true true = true := by decide
example : satisfiesInformationFacilityDuty true false true true = false := by decide

/- 原文
第四十六条　市和区、县（市）人民政府应当建设政务大数据平台，整合政务信息资源，构建适应政务大数据管理的资源目录和交换体系，实现资源共享。除法律、法规另有规定外，有关部门不得再单独建设纵向网络和跨部门网络项目，该类项目不得列入财政预算。
市和区、县（市）人民政府及其有关部门在同等条件下，应当优先试用国内首创的拥有自主知识产权或者自主品牌、技术指标达到国内领先水平的智慧应用产品和服务。
-/

/- 第四十六条第二款。市和区县（市）人民政府及其有关部门在同等条件下，应优先试用国内首创且技术指标达到国内领先水平，并拥有自主知识产权或自主品牌的智慧应用产品和服务 -/
def priorityTrialRequired (equalConditions firstDomestic leadingTechnicalIndicators
    ownIP ownBrand : Bool) : Bool :=
  equalConditions && firstDomestic && leadingTechnicalIndicators && (ownIP || ownBrand)

theorem ownBrandQualifiesWithoutOwnIP :
    priorityTrialRequired true true true false true = true := by decide

example : priorityTrialRequired true true true true false = true := by decide
example : priorityTrialRequired true true false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市智慧经济促进条例»
