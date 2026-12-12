import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第二十六条（节选）　工作经费的收支情况，应当每年在住宅小区内显著位置至少公布一次，
逐年办理
-/
def check_e2d60c21cc54_26 : Rule := ⟨.period, "工作经费的收支情况，", "每年", "在住宅小区内显著位置至少公布一次"⟩
theorem rule_e2d60c21cc54_26 (e : Evidence) :
    review check_e2d60c21cc54_26 e = .complete ↔ fulfilled check_e2d60c21cc54_26 e :=
  complete_iff check_e2d60c21cc54_26 e
example : tests check_e2d60c21cc54_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第二十四条（节选）　养犬人、动物诊疗机构发现所养犬只患有狂犬病或者疑似狂犬病的，应当立即向所在地农业农村部门或者动物疫病预防控制机构报告，
立即办理
-/
def check_6274aa828133_24 : Rule := ⟨.time, "养犬人、动物诊疗机构发现所养犬只患有狂犬病或者疑似狂犬病的，", "立即", "向所在地农业农村部门或者动物疫病预防控制机构报告"⟩
theorem rule_6274aa828133_24 (e : Evidence) :
    review check_6274aa828133_24 e = .complete ↔ fulfilled check_6274aa828133_24 e :=
  complete_iff check_6274aa828133_24 e
example : tests check_6274aa828133_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十三条（节选）　主要街道两侧建筑物外立面和重点地区临街建筑物外立面残损、变色、有明显污迹，严重影响城市容貌的，其维护管理责任人应当及时修补、粉刷、清洁。
及时办理
-/
def check_7972b8d2b3c5_13 : Rule := ⟨.time, "主要街道两侧建筑物外立面和重点地区临街建筑物外立面残损、变色、有明显污迹，严重影响城市容貌的，其维护管理责任人", "及时", "修补、粉刷、清洁"⟩
theorem rule_7972b8d2b3c5_13 (e : Evidence) :
    review check_7972b8d2b3c5_13 e = .complete ↔ fulfilled check_7972b8d2b3c5_13 e :=
  complete_iff check_7972b8d2b3c5_13 e
example : tests check_7972b8d2b3c5_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第二十二条（节选）　县级以上人民政府生态环境主管部门应当会同有关部门对沮漳河流域入河排污口进行排查、溯源和监测，
会同办理
-/
def check_5322ac292f95_22 : Rule := ⟨.joint, "县级以上人民政府生态环境主管部门", "会同有关部门", "对沮漳河流域入河排污口进行排查、溯源和监测"⟩
theorem rule_5322ac292f95_22 (e : Evidence) :
    review check_5322ac292f95_22 e = .complete ↔ fulfilled check_5322ac292f95_22 e :=
  complete_iff check_5322ac292f95_22 e
example : tests check_5322ac292f95_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第四十二条（节选）　县级以上人民政府应当定期向本级人民代表大会常务委员会报告沮漳河流域保护工作情况，
周期办理
-/
def check_5322ac292f95_42 : Rule := ⟨.period, "县级以上人民政府", "定期", "向本级人民代表大会常务委员会报告沮漳河流域保护工作情况"⟩
theorem rule_5322ac292f95_42 (e : Evidence) :
    review check_5322ac292f95_42 e = .complete ↔ fulfilled check_5322ac292f95_42 e :=
  complete_iff check_5322ac292f95_42 e
example : tests check_5322ac292f95_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
