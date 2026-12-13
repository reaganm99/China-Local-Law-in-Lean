import Std

/- 《四平玉米主食化产业促进条例》
四平市人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
-/

namespace LocalLaw.«吉林省».«四平市».«四平玉米主食化产业促进条例»

/- 原文
第五条　种子生产企业可以根据市场需求，与科研机构、高等院校开展育种联合攻关，繁育专用玉米种子。
鼓励、倡导四平玉米种植者选用专用玉米种子，采用绿色生产技术和全程质量控制技术，提高四平玉米品质。
-/

/- 第一款合作主体。种子生产企业可根据市场需求与科研机构、高等院校开展联合攻关 -/
def listedJointResearchPartner (researchInstitution higherEducationInstitution : Bool) : Bool :=
  researchInstitution || higherEducationInstitution

theorem collegeQualifiesAsPartner (researchInstitution : Bool) :
    listedJointResearchPartner researchInstitution true = true := by
  simp [listedJointResearchPartner]

example : listedJointResearchPartner false true = true := by decide
example : listedJointResearchPartner false false = false := by decide

/- 原文
第十三条　建立健全四平玉米食品安全追溯体系，保障四平玉米及其食品符合国家规定的农产品质量安全标准和食品安全标准：
（一）种植企业、农民专业合作社、农业社会化服务组织应当依据《中华人民共和国农产品质量安全法》有关规定建立玉米种植记录；
（二）食品生产企业应当依据《中华人民共和国食品安全法》有关规定建立食品原料、食品添加剂、食品相关产品进货查验记录制度和食品出厂检验记录制度；
（三）食品经营企业应当依据《中华人民共和国食品安全法》有关规定建立食品进货查验记录制度。
-/

/- 三个分项的记录制度。种植企业等指定主体须建种植记录，食品生产企业须建进货查验和出厂检验记录制度，食品经营企业须建食品进货查验记录制度 -/
inductive CornTraceabilityRole where
  | cultivation | foodProducer | foodOperator

def traceabilityRecordsMet (role : CornTraceabilityRole) (cultivationRecord
    incomingInspection outgoingInspection : Bool) : Bool :=
  match role with
  | .cultivation => cultivationRecord
  | .foodProducer => incomingInspection && outgoingInspection
  | .foodOperator => incomingInspection

theorem producerRequiresOutgoingInspection (cultivation incoming : Bool) :
    traceabilityRecordsMet .foodProducer cultivation incoming false = false := by
  simp [traceabilityRecordsMet]

example : traceabilityRecordsMet .foodProducer false true true = true := by decide
example : traceabilityRecordsMet .foodProducer true true false = false := by decide
example : traceabilityRecordsMet .cultivation true false false = true := by decide
example : traceabilityRecordsMet .foodOperator false false true = false := by decide

end LocalLaw.«吉林省».«四平市».«四平玉米主食化产业促进条例»
