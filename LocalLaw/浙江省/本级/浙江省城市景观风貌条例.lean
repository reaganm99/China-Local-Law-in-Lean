import Std

/- 《浙江省城市景观风貌条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
-/

namespace LocalLaw.«浙江省».«本级».«浙江省城市景观风貌条例»

/- 原文
第二十条　公共环境艺术品的配置应当弘扬社会主义核心价值观，体现人文精神和艺术品位。本条例第十八条第一款规定的建设项目，建设单位应当就公共环境艺术品配置方案征求专家和社会公众意见。
-/

/- 建设单位征求意见的要求。对于第十八条第一款规定的建设项目，配置方案应征求专家及社会公众两方意见。 -/
def meetsArtConsultationDuty (coveredProject consultedExperts consultedPublic : Bool) : Bool :=
  !coveredProject || (consultedExperts && consultedPublic)

theorem expertsAloneInsufficient : meetsArtConsultationDuty true true false = false := by
  decide

example : meetsArtConsultationDuty true true true = true := by decide
example : meetsArtConsultationDuty true false true = false := by decide
example : meetsArtConsultationDuty false false false = true := by decide

/- 原文
第二十四条　公共环境艺术品应当设置铭牌，载明创作人、建设单位、建设日期。
公共环境艺术品的所有权人或者管理人，负责公共环境艺术品的维护，保证其完好、整洁。
-/

/- 第一款铭牌内容。公共环境艺术品的铭牌须同时载明创作人、建设单位及建设日期。 -/
def meetsPublicArtPlaqueDuty (hasPlaque hasCreator hasBuilder hasBuildDate : Bool) : Bool :=
  hasPlaque && hasCreator && hasBuilder && hasBuildDate

theorem dateRequiredOnPlaque (dateRecorded : Bool) :
    meetsPublicArtPlaqueDuty true true true dateRecorded = dateRecorded := by
  rfl

example : meetsPublicArtPlaqueDuty true true true true = true := by decide
example : meetsPublicArtPlaqueDuty true true true false = false := by decide
example : meetsPublicArtPlaqueDuty false true true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省城市景观风貌条例»
