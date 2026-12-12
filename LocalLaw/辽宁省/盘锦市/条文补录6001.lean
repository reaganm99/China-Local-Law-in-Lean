import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第三条（节选）　建设、勘察、设计、施工、监理、工程质量检测、建筑材料、建筑构配件生产、设备供应、预拌混凝土生产等单位应当按照法律法规、工程建设标准和合同约定从事工程建设活动，并依据本条例规定承担工程质量责任。
同案两步履行核对
-/
def check_8dc7d9afe504_3 : Rule :=
  ⟨"建设、勘察、设计、施工、监理、工程质量检测、建筑材料、建筑构配件生产、设备供应、预拌混凝土生产等单位应当", "按照法律法规、工程建设标准和合同约定从事工程建设活动", "并", "依据本条例规定承担工程质量责任", .must⟩
theorem rule_8dc7d9afe504_3 (e : Evidence) :
    review check_8dc7d9afe504_3 e = .met ↔ complete check_8dc7d9afe504_3 e :=
  met_iff check_8dc7d9afe504_3 e
example : tests check_8dc7d9afe504_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第十四条（节选）　湿地保护规划是湿地保护、利用、管理、修复的依据，任何单位和个人应当严格遵守，不得擅自修改。
同案履行及禁止核对
-/
def check_5cacc39e9402_14 : Rule :=
  ⟨"湿地保护规划是湿地保护、利用、管理、修复的依据，任何单位和个人应当", "严格遵守", "不得", "擅自修改", .mustNot⟩
theorem rule_5cacc39e9402_14 (e : Evidence) :
    review check_5cacc39e9402_14 e = .met ↔ complete check_5cacc39e9402_14 e :=
  met_iff check_5cacc39e9402_14 e
example : tests check_5cacc39e9402_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
