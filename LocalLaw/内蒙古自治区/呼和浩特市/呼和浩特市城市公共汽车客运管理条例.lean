import Std

/- 《呼和浩特市城市公共汽车客运管理条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128917e9a4826
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市公共汽车客运管理条例»

/- 原文
第十八条　城市公共汽车驾驶员应当依法取得市交通运输行政主管部门核发的驾驶员客运服务资格证后，方可从事公共汽车驾驶活动。
从事公共汽车客运服务的乘务员、调度员经培训考核合格后，方可上岗。
-/

/- 驾驶员、乘务员和调度员的上岗条件。驾驶员须取得客运服务资格证，乘务员和调度员须通过培训考核 -/
inductive BusRole where
  | driver
  | attendant
  | dispatcher

def meetsRoleRequirement (role : BusRole) (certified trained : Bool) : Bool :=
  match role with
  | .driver => certified
  | .attendant | .dispatcher => trained

theorem supportRoleNeedsTraining (role : BusRole) (certified : Bool)
    (h : role = .attendant ∨ role = .dispatcher) :
    meetsRoleRequirement role certified false = false := by
  rcases h with rfl | rfl <;> rfl

example : meetsRoleRequirement .driver true false = true := rfl
example : meetsRoleRequirement .attendant true false = false := rfl

/- 原文
第二十七条　因特殊情况，需要临时变更运营线路或者站点的，经营者应当提前在站点张贴公告和变更线路图，必要时应当通过新闻媒体向社会公告。
-/

/- 特殊情况需要临时变更线路或站点。须提前在站点张贴公告及变更线路图，必要时还须通过新闻媒体公告 -/
def temporaryChangeNotice (notice map mediaNeeded mediaNotice : Bool) : Bool :=
  notice && map && (!mediaNeeded || mediaNotice)

theorem mediaNoticeRequiredWhenNecessary (notice map : Bool) :
    temporaryChangeNotice notice map true false = false := by
  simp [temporaryChangeNotice]

example : temporaryChangeNotice true true false false = true := rfl
example : temporaryChangeNotice true false true true = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市公共汽车客运管理条例»
