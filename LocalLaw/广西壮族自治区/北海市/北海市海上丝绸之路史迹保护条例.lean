import Std

/- 《北海市海上丝绸之路史迹保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2019-12-30
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市海上丝绸之路史迹保护条例»

/- 原文
第一条　为了加强北海市海上丝绸之路史迹（以下简称"海丝史迹"）的有效保护和合理利用，继承中华民族优秀的历史文化遗产，弘扬海上丝绸之路精神，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《广西壮族自治区文物保护条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 遗产保护与利用两项立法目的。采用有效保护与合理利用并行的目标条件。 -/
def servesProtectionAndUse (protects usesReasonably : Bool) : Bool :=
  protects && usesReasonably

theorem useAloneMissesHeritagePurpose :
    servesProtectionAndUse false true = false := by decide

example : servesProtectionAndUse true true = true := by decide
example : servesProtectionAndUse true false = false := by decide

/- 原文
第十四条　海丝史迹所在地县（区）人民政府应当依法组织海丝史迹管理机构采取下列保护措施：
（一）在保护范围边界设置保护标志及其说明、界标、标志碑（牌）和其他保护设施，在建设控制地带边界设置界标和标志碑（牌）；
（二）完善文物记录档案，建立健全海丝史迹信息数据库，配置保护设施，加强对出土文物的保护；
（三）建立海丝史迹监测系统，加强日常监测、定期监测和反应性监测，负责对海丝史迹进行巡查，及时制止各种违法行为；
（四）做好安全防范工作，落实防火、防盗、防水、防虫、防坍塌、防台风等安全措施，制定应急预案，及时向有关主管部门报告险情；
（五）完善海丝史迹本体保护措施，整治海丝史迹周边环境；
（六）落实法律、法规和海丝史迹保护规划规定的其他保护措施。
-/

/- 第二项档案、数据库两项措施。所在地县区政府依法组织史迹管理机构完善记录档案并建立健全信息数据库。 -/
def recordMeasuresComplete (archivesImproved databaseEstablishedAndImproved : Bool) : Bool :=
  archivesImproved && databaseEstablishedAndImproved

theorem archivesAloneDoNotCompleteRecordMeasures :
    recordMeasuresComplete true false = false := by decide

example : recordMeasuresComplete true true = true := by decide
example : recordMeasuresComplete false true = false := by decide

/- 原文
第十五条　海丝史迹的保护范围内不得进行与海丝史迹保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在海丝史迹的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证海丝史迹的安全，并依法履行审批手续。
经批准在海丝史迹的建设控制地带内进行的建设工程，应当与海丝史迹周围的环境风貌相协调，不得危及海丝史迹的安全，不得破坏海丝史迹的历史风貌。
-/

/- 保护范围内特殊情形涉建工程的审批。对保护范围内因特殊情况需要的其他建设工程，标记依法履行审批手续的要求。 -/
def specialConstructionApprovalRequired (insideProtectedArea specialNeed : Bool) : Bool :=
  insideProtectedArea && specialNeed

theorem specialWorksInsideRequireApproval :
    specialConstructionApprovalRequired true true = true := by decide

example : specialConstructionApprovalRequired false true = false := by decide
example : specialConstructionApprovalRequired true false = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市海上丝绸之路史迹保护条例»
