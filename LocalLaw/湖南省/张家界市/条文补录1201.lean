import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十五条（节选）　交通运输主管部门应当会同旅游主管部门加强车站、码头、机场等旅游者集中的场所与主要旅游景区之间的公共交通旅游专线建设，
会同办理
-/
def check_3511dabcf897_35 : Rule := ⟨.joint, "交通运输主管部门", "会同旅游主管部门", "加强车站、码头、机场等旅游者集中的场所与主要旅游景区之间的公共交通旅游专线建设"⟩
theorem rule_3511dabcf897_35 (e : Evidence) :
    review check_3511dabcf897_35 e = .complete ↔ fulfilled check_3511dabcf897_35 e :=
  complete_iff check_3511dabcf897_35 e
example : tests check_3511dabcf897_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十七条（节选）　车站、机场、宾馆酒店、景区、景点等应当根据有关规定建设无障碍设施，
依指定依据办理
-/
def check_3511dabcf897_37 : Rule := ⟨.basis, "车站、机场、宾馆酒店、景区、景点等", "根据有关规定", "建设无障碍设施"⟩
theorem rule_3511dabcf897_37 (e : Evidence) :
    review check_3511dabcf897_37 e = .complete ↔ fulfilled check_3511dabcf897_37 e :=
  complete_iff check_3511dabcf897_37 e
example : tests check_3511dabcf897_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第十六条（节选）　对损害绿化及其设施的行为，应当及时劝阻并报告城镇绿化主管部门。
及时办理
-/
def check_2a96f01a021d_16 : Rule := ⟨.time, "对损害绿化及其设施的行为，", "及时", "劝阻并报告城镇绿化主管部门"⟩
theorem rule_2a96f01a021d_16 (e : Evidence) :
    review check_2a96f01a021d_16 e = .complete ↔ fulfilled check_2a96f01a021d_16 e :=
  complete_iff check_2a96f01a021d_16 e
example : tests check_2a96f01a021d_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第二十二条（节选）　城镇绿化主管部门应当会同相关部门建立工作协调机制，
会同办理
-/
def check_2a96f01a021d_22 : Rule := ⟨.joint, "城镇绿化主管部门", "会同相关部门", "建立工作协调机制"⟩
theorem rule_2a96f01a021d_22 (e : Evidence) :
    review check_2a96f01a021d_22 e = .complete ↔ fulfilled check_2a96f01a021d_22 e :=
  complete_iff check_2a96f01a021d_22 e
example : tests check_2a96f01a021d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十五条（节选）　雾霾等重度污染天气或四级以上大风天气期间，市、区县人民政府应当及时启动应急预案，
及时办理
-/
def check_9cc4ad6b4b80_25 : Rule := ⟨.time, "雾霾等重度污染天气或四级以上大风天气期间，市、区县人民政府", "及时", "启动应急预案"⟩
theorem rule_9cc4ad6b4b80_25 (e : Evidence) :
    review check_9cc4ad6b4b80_25 e = .complete ↔ fulfilled check_9cc4ad6b4b80_25 e :=
  complete_iff check_9cc4ad6b4b80_25 e
example : tests check_9cc4ad6b4b80_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第二条（节选）　发现溶洞天坑资源损毁、污染等异常情况，应当立即向相关部门报告。
立即办理
-/
def check_a98499dcb083_2 : Rule := ⟨.time, "发现溶洞天坑资源损毁、污染等异常情况，", "立即", "向相关部门报告"⟩
theorem rule_a98499dcb083_2 (e : Evidence) :
    review check_a98499dcb083_2 e = .complete ↔ fulfilled check_a98499dcb083_2 e :=
  complete_iff check_a98499dcb083_2 e
example : tests check_a98499dcb083_2 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第七条（节选）　接受举报的部门或单位应当及时进行处理，
及时办理
-/
def check_a98499dcb083_7 : Rule := ⟨.time, "接受举报的部门或单位", "及时", "进行处理"⟩
theorem rule_a98499dcb083_7 (e : Evidence) :
    review check_a98499dcb083_7 e = .complete ↔ fulfilled check_a98499dcb083_7 e :=
  complete_iff check_a98499dcb083_7 e
example : tests check_a98499dcb083_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
