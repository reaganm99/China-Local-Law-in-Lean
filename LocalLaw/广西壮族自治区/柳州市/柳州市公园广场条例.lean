import Std

/- 《柳州市公园广场条例》
柳州市人民代表大会常务委员会 · 索引公布日 2022-04-11，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市公园广场条例»

/- 原文
第二条　本市行政区域内公园广场的规划、建设、管理和服务，适用于本条例。
-/

/- 地域和事项适用范围。公园广场事项位于本市行政区域内时，规划、建设、管理和服务适用本条例。 -/
inductive ParkActivity where
  | planning | construction | management | service | unrelated

def parkOrSquareInScope (insideCity : Bool) (activity : ParkActivity) : Bool :=
  match activity with
  | .planning | .construction | .management | .service => insideCity
  | .unrelated => false

theorem localParkPlanningInScope :
    parkOrSquareInScope true .planning = true := rfl

example : parkOrSquareInScope true .service = true := rfl
example : parkOrSquareInScope false .construction = false := rfl
example : parkOrSquareInScope true .unrelated = false := rfl

/- 原文
第十六条　公园广场管理机构应当规范服务行为，为游人提供方便、舒适的游园服务：
（一）在主要出入口的显著位置设置游览示意图、简介、游客须知、管理机构名称和监督服务电话，主要路口设置导向标识；
（二）对有历史意义和文化内涵的建（构）筑物和园林景观设置介绍牌；
（三）工作人员经培训上岗，言行举止文明规范，有条件的公园广场为游客提供导游讲解服务；
（四）设置橱窗、展牌等科普设施，普及宣传科学知识和社会主义核心价值观；为公益性宣传活动提供宣传栏以及宣传单发放点；
（五）为残疾人、老年人、儿童提供方便服务，保持无障碍设施完好，有条件的应当配备医疗急救设备；
（六）保持公共厕所正常使用和清洁卫生；
（七）法律法规及园林绿化主管部门规定的其他要求。
-/

/- 公园广场入口和主要路口标识。主要出入口的显著位置应有游览示意图、简介、游客须知、管理机构名称和监督服务电话，主要路口应有导向标识。 -/
def parkSignageMet (map intro visitorGuidance agency phone directions : Bool) : Bool :=
  map && intro && visitorGuidance && agency && phone && directions

theorem missingPhoneFailsParkSignage (map intro visitorGuidance agency directions : Bool) :
    parkSignageMet map intro visitorGuidance agency false directions = false := by
  simp [parkSignageMet]

example : parkSignageMet true true true true true true = true := rfl
example : parkSignageMet true true true true true false = false := rfl

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市公园广场条例»
