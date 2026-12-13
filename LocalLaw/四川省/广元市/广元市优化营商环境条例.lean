import Std

/- 《广元市优化营商环境条例》
广元市人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
-/

namespace LocalLaw.«四川省».«广元市».«广元市优化营商环境条例»

/- 原文
第六条　加强与省内外其他城市优化营商环境工作合作交流，推动市场规则衔接、政务服务协作、资质互认和执法协同，促进市场要素自由流动，提升区域整体营商环境水平。
-/

/- 跨城市营商环境合作。推动规则衔接、政务服务协作、资质互认和执法协同 -/
def cityCooperation (rules services recognition enforcement : Bool) : Bool := rules && services && recognition && enforcement

theorem cityCooperationConditions (rules services recognition enforcement : Bool) :
    cityCooperation rules services recognition enforcement = (rules && services && recognition && enforcement) := rfl

example : cityCooperation true true true true = true := by decide
example : cityCooperation true true false true = false := by decide

/- 原文
第十六条　加强知识产权全链条保护，开展专利、商标、著作权、地理标志等知识产权培育和运用，健全知识产权公共服务体系，畅通知识产权保护的举报、投诉、维权渠道，依法打击侵犯知识产权的违法行为。
-/

/- 知识产权保护渠道。畅通举报、投诉和维权渠道 -/
def ipChannels (report complaint rights : Bool) : Bool := report && complaint && rights

theorem ipChannelsConditions (report complaint rights : Bool) :
    ipChannels report complaint rights = (report && complaint && rights) := rfl

example : ipChannels true true true = true := by decide
example : ipChannels true false true = false := by decide

/- 原文
第四十五条　发挥政协委员、民主党派、工商联、无党派人士、新闻媒体、行业协会商会、市场主体和群众监督作用，对营商环境进行社会监督。
-/

/- 社会监督参与者类别。政协委员、民主党派、工商联、无党派人士、新闻媒体、行业协会商会、市场主体和群众参与社会监督 -/
def listedSupervisor (adviser party federation independent media association business resident : Bool) : Bool := adviser || party || federation || independent || media || association || business || resident

theorem listedSupervisorConditions (adviser party federation independent media association business resident : Bool) :
    listedSupervisor adviser party federation independent media association business resident = (adviser || party || federation || independent || media || association || business || resident) := rfl

example : listedSupervisor false false false false false false false true = true := by decide
example : listedSupervisor false false false false false false false false = false := by decide

/- 原文
第四十九条　市、县（区）人民政府及其有关部门在优化营商环境中探索创新出现偏差失误或者未能实现预期目标，但未违反法律、法规的强制性规定，符合国家、省、市确定的发展改革方向，且勤勉尽责、未谋取私利的，可以予以免除责任或者减轻责任。
-/

/- 市、县（区）政府及有关部门的创新容错。创新出现偏差失误或未达到预期目标，符合强制规定及改革方向，且勤勉无私利时，可以免责或减责 -/
def reliefEligible (deviation missedGoal lawful aligned diligent noPrivateGain : Bool) : Bool := (deviation || missedGoal) && lawful && aligned && diligent && noPrivateGain

theorem reliefEligibleConditions (deviation missedGoal lawful aligned diligent noPrivateGain : Bool) :
    reliefEligible deviation missedGoal lawful aligned diligent noPrivateGain = ((deviation || missedGoal) && lawful && aligned && diligent && noPrivateGain) := rfl

example : reliefEligible false true true true true true = true := by decide
example : reliefEligible true false true true true false = false := by decide

end LocalLaw.«四川省».«广元市».«广元市优化营商环境条例»
