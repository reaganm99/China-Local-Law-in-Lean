import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第九条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当会同文化和旅游（文物）、自然资源和规划、农业农村等主管部门做好传统村落的普查工作，
会同办理
-/
def check_1e79e6de61e2_9 : Rule := ⟨.joint, "县（市、区）人民政府住房和城乡建设主管部门", "会同文化和旅游（文物）、自然资源和规划、农业农村等主管部门", "做好传统村落的普查工作"⟩
theorem rule_1e79e6de61e2_9 (e : Evidence) :
    review check_1e79e6de61e2_9 e = .complete ↔ fulfilled check_1e79e6de61e2_9 e :=
  complete_iff check_1e79e6de61e2_9 e
example : tests check_1e79e6de61e2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十六条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治。
立即办理
-/
def check_0c9fa7fb8606_16 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_0c9fa7fb8606_16 (e : Evidence) :
    review check_0c9fa7fb8606_16 e = .complete ↔ fulfilled check_0c9fa7fb8606_16 e :=
  complete_iff check_0c9fa7fb8606_16 e
example : tests check_0c9fa7fb8606_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十七条（节选）　养犬人发现饲养、经营的犬只患有或者疑似患有狂犬病的，应当立即采取隔离控制措施，
立即办理
-/
def check_0c9fa7fb8606_17 : Rule := ⟨.time, "养犬人发现饲养、经营的犬只患有或者疑似患有狂犬病的，", "立即", "采取隔离控制措施"⟩
theorem rule_0c9fa7fb8606_17 (e : Evidence) :
    review check_0c9fa7fb8606_17 e = .complete ↔ fulfilled check_0c9fa7fb8606_17 e :=
  complete_iff check_0c9fa7fb8606_17 e
example : tests check_0c9fa7fb8606_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第五条（节选）　生产、储存、使用、经营、运输危险化学品的单位（以下统称危险化学品单位）应当依照法律法规的规定落实全员安全生产责任制，
依指定依据办理
-/
def check_e048c72abd64_5 : Rule := ⟨.basis, "生产、储存、使用、经营、运输危险化学品的单位（以下统称危险化学品单位）", "依照法律法规的规定", "落实全员安全生产责任制"⟩
theorem rule_e048c72abd64_5 (e : Evidence) :
    review check_e048c72abd64_5 e = .complete ↔ fulfilled check_e048c72abd64_5 e :=
  complete_iff check_e048c72abd64_5 e
example : tests check_e048c72abd64_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第三十条（节选）　市、县（市）公安机关应当会同应急管理、交通运输、生态环境等部门确定本行政区域危险化学品运输车辆限制通行的区域、道路和时间。
会同办理
-/
def check_e048c72abd64_30 : Rule := ⟨.joint, "市、县（市）公安机关", "会同应急管理、交通运输、生态环境等部门", "确定本行政区域危险化学品运输车辆限制通行的区域、道路和时间"⟩
theorem rule_e048c72abd64_30 (e : Evidence) :
    review check_e048c72abd64_30 e = .complete ↔ fulfilled check_e048c72abd64_30 e :=
  complete_iff check_e048c72abd64_30 e
example : tests check_e048c72abd64_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第三十八条（节选）　城市管理部门在日常管理中，发现属于其他部门职责范围内的违法行为，应当及时移送并附已有的相关材料。
及时办理
-/
def check_574d7433afa3_38 : Rule := ⟨.time, "城市管理部门在日常管理中，发现属于其他部门职责范围内的违法行为，", "及时", "移送并附已有的相关材料"⟩
theorem rule_574d7433afa3_38 (e : Evidence) :
    review check_574d7433afa3_38 e = .complete ↔ fulfilled check_574d7433afa3_38 e :=
  complete_iff check_574d7433afa3_38 e
example : tests check_574d7433afa3_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十四条（节选）　编制城乡规划以及有关规划，涉及风景名胜区和外围保护地带的，有关部门应当书面征求管理机构的意见。
书面方式
-/
def check_1477b432ceba_14 : Rule := ⟨.written, "编制城乡规划以及有关规划，涉及风景名胜区和外围保护地带的，有关部门", "书面", "征求管理机构的意见"⟩
theorem rule_1477b432ceba_14 (e : Evidence) :
    review check_1477b432ceba_14 e = .complete ↔ fulfilled check_1477b432ceba_14 e :=
  complete_iff check_1477b432ceba_14 e
example : tests check_1477b432ceba_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十五条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_1477b432ceba_25 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_1477b432ceba_25 (e : Evidence) :
    review check_1477b432ceba_25 e = .complete ↔ fulfilled check_1477b432ceba_25 e :=
  complete_iff check_1477b432ceba_25 e
example : tests check_1477b432ceba_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第六条（节选）　市生态环境部门应当会同有关部门根据规划要求，
会同办理
-/
def check_2460bbe74fb5_6 : Rule := ⟨.joint, "市生态环境部门", "会同有关部门", "根据规划要求"⟩
theorem rule_2460bbe74fb5_6 (e : Evidence) :
    review check_2460bbe74fb5_6 e = .complete ↔ fulfilled check_2460bbe74fb5_6 e :=
  complete_iff check_2460bbe74fb5_6 e
example : tests check_2460bbe74fb5_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第三十条（节选）　市生态环境部门应当会同有关部门对无废城市建设工作开展成效评估。
会同办理
-/
def check_2460bbe74fb5_30 : Rule := ⟨.joint, "市生态环境部门", "会同有关部门", "对无废城市建设工作开展成效评估"⟩
theorem rule_2460bbe74fb5_30 (e : Evidence) :
    review check_2460bbe74fb5_30 e = .complete ↔ fulfilled check_2460bbe74fb5_30 e :=
  complete_iff check_2460bbe74fb5_30 e
example : tests check_2460bbe74fb5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第十九条（节选）　在本市使用的非道路移动机械，应当按照国家有关规定进行编码登记。
依指定依据办理
-/
def check_610e69c3c7a6_19 : Rule := ⟨.basis, "在本市使用的非道路移动机械，", "按照国家有关规定", "进行编码登记"⟩
theorem rule_610e69c3c7a6_19 (e : Evidence) :
    review check_610e69c3c7a6_19 e = .complete ↔ fulfilled check_610e69c3c7a6_19 e :=
  complete_iff check_610e69c3c7a6_19 e
example : tests check_610e69c3c7a6_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十九条（节选）　建设活动结束后，应当及时清理场地，
及时办理
-/
def check_d08131d3167d_19 : Rule := ⟨.time, "建设活动结束后，", "及时", "清理场地"⟩
theorem rule_d08131d3167d_19 (e : Evidence) :
    review check_d08131d3167d_19 e = .complete ↔ fulfilled check_d08131d3167d_19 e :=
  complete_iff check_d08131d3167d_19 e
example : tests check_d08131d3167d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
