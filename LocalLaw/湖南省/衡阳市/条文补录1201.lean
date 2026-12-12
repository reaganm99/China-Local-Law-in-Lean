import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十一条（节选）　任何单位和个人在工程建设、农业生产等活动中发现地下文物或者文物遗址的，应当立即停止作业，
立即办理
-/
def check_691de0cbc7a1_21 : Rule := ⟨.time, "任何单位和个人在工程建设、农业生产等活动中发现地下文物或者文物遗址的，", "立即", "停止作业"⟩
theorem rule_691de0cbc7a1_21 (e : Evidence) :
    review check_691de0cbc7a1_21 e = .complete ↔ fulfilled check_691de0cbc7a1_21 e :=
  complete_iff check_691de0cbc7a1_21 e
example : tests check_691de0cbc7a1_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十七条（节选）　市、县（市、区）人民政府自然资源主管部门应当会同相关行政主管部门编制生活垃圾处置场、建筑垃圾资源化利用基地、一般工业固体废物处置场等资源综合利用处理场所专项规划，
会同办理
-/
def check_0fa6217eeb6c_17 : Rule := ⟨.joint, "市、县（市、区）人民政府自然资源主管部门", "会同相关行政主管部门", "编制生活垃圾处置场、建筑垃圾资源化利用基地、一般工业固体废物处置场等资源综合利用处理场所专项规划"⟩
theorem rule_0fa6217eeb6c_17 (e : Evidence) :
    review check_0fa6217eeb6c_17 e = .complete ↔ fulfilled check_0fa6217eeb6c_17 e :=
  complete_iff check_0fa6217eeb6c_17 e
example : tests check_0fa6217eeb6c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第三十四条（节选）　对不属于其职责范围内的事项，应当及时移送其他部门处理。
及时办理
-/
def check_6354d1eb0403_34 : Rule := ⟨.time, "对不属于其职责范围内的事项，", "及时", "移送其他部门处理"⟩
theorem rule_6354d1eb0403_34 (e : Evidence) :
    review check_6354d1eb0403_34 e = .complete ↔ fulfilled check_6354d1eb0403_34 e :=
  complete_iff check_6354d1eb0403_34 e
example : tests check_6354d1eb0403_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第十九条（节选）　任何单位和个人发现森林火灾，应当立即拨打火警电话报警。
立即办理
-/
def check_87b13c36a89b_19 : Rule := ⟨.time, "任何单位和个人发现森林火灾，", "立即", "拨打火警电话报警"⟩
theorem rule_87b13c36a89b_19 (e : Evidence) :
    review check_87b13c36a89b_19 e = .complete ↔ fulfilled check_87b13c36a89b_19 e :=
  complete_iff check_87b13c36a89b_19 e
example : tests check_87b13c36a89b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第二十三条（节选）　森林火灾扑灭后，市、县（市、区）森林防火主管部门应当及时组织人员进行调查和评估，
及时办理
-/
def check_87b13c36a89b_23 : Rule := ⟨.time, "森林火灾扑灭后，市、县（市、区）森林防火主管部门", "及时", "组织人员进行调查和评估"⟩
theorem rule_87b13c36a89b_23 (e : Evidence) :
    review check_87b13c36a89b_23 e = .complete ↔ fulfilled check_87b13c36a89b_23 e :=
  complete_iff check_87b13c36a89b_23 e
example : tests check_87b13c36a89b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十四条（节选）　疾病预防控制机构应当定期开展病媒生物密度和抗药性监测，
周期办理
-/
def check_5f325bef89f7_14 : Rule := ⟨.period, "疾病预防控制机构", "定期", "开展病媒生物密度和抗药性监测"⟩
theorem rule_5f325bef89f7_14 (e : Evidence) :
    review check_5f325bef89f7_14 e = .complete ↔ fulfilled check_5f325bef89f7_14 e :=
  complete_iff check_5f325bef89f7_14 e
example : tests check_5f325bef89f7_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
