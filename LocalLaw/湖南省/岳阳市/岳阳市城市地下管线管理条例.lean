import Std

/- 《岳阳市城市地下管线管理条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2026-02-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市城市地下管线管理条例»

/- 原文
第二条　本市城市规划区内的地下管线的规划、建设、运行、维护和档案信息管理等活动，适用本条例。
本条例所称地下管线，是指建设于地下的供水、排水、燃气、电力、照明、通信、广播电视、公共视频监控、交通信号、热力、工业等公共管线，以及用于集中敷设上述管线的综合管廊、管沟及其附属设施。
居民住宅区、企事业单位等用地红线范围内自用的生产生活地下管线，军事、人民防空等专用地下管线，按照国家有关规定执行。
-/

/- 城市规划区公共地下管线的活动范围。规划区内公共地下管线的规划、建设、运行、维护与档案信息管理纳入条例 -/
inductive PipelineActivity where
  | planning | construction | operation | maintenance | records | unrelated

def pipelineOrdinanceApplies (inPlanningArea publicUnderground : Bool)
    (activity : PipelineActivity) : Bool :=
  match activity with
  | .unrelated => false
  | _ => inPlanningArea && publicUnderground

theorem planningAreaRequired (publicUnderground : Bool) (activity : PipelineActivity) :
    pipelineOrdinanceApplies false publicUnderground activity = false := by
  cases activity <;> rfl

example : pipelineOrdinanceApplies true true .records = true := rfl
example : pipelineOrdinanceApplies true false .planning = false := rfl

/- 原文
第二十二条　任何单位和个人不得实施下列影响地下管线安全运行的行为：
（一）擅自占压地下管线进行建设；
（二）损坏、占用、擅自挪移地下管线；
（三）擅自移动、覆盖、涂改、拆除、损坏地下管线的安全警示标志；
（四）向地下管线排放易燃、易爆、腐蚀性的物质；
（五）在地下管线内堆放影响地下管线安全运行的物质；
（六）擅自接驳地下管线；
（七）混接、错接、漏接排水管网；
（八）其他危及地下管线安全运行、妨碍地下管线正常使用的行为。
-/

/- 擅自接驳地下管线。地下管线接驳未经授权时落入第六项禁止行为 -/
def prohibitedConnection (connects authorized : Bool) : Bool :=
  connects && !authorized

theorem authorizedConnectionOutsideClauseSix (connects : Bool) :
    prohibitedConnection connects true = false := by
  cases connects <;> rfl

example : prohibitedConnection true false = true := rfl
example : prohibitedConnection false false = false := rfl

end LocalLaw.«湖南省».«岳阳市».«岳阳市城市地下管线管理条例»
