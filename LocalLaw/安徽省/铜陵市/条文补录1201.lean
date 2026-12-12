import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第十八条（节选）　供水、供电、供气、排水与污水处理、通信等公用企事业单位应当向社会公开服务标准、资费标准等信息，
社会公开
-/
def check_6de6d2071930_18 : Rule := ⟨.publicNotice, "供水、供电、供气、排水与污水处理、通信等公用企事业单位", "向社会", "公开服务标准、资费标准等信息"⟩
theorem rule_6de6d2071930_18 (e : Evidence) :
    review check_6de6d2071930_18 e = .complete ↔ fulfilled check_6de6d2071930_18 e :=
  complete_iff check_6de6d2071930_18 e
example : tests check_6de6d2071930_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第二十条（节选）　市和县、区人民政府及有关部门应当按照国家有关规定建立健全以信用为基础的分级分类监管制度，
依指定依据办理
-/
def check_6de6d2071930_20 : Rule := ⟨.basis, "市和县、区人民政府及有关部门", "按照国家有关规定", "建立健全以信用为基础的分级分类监管制度"⟩
theorem rule_6de6d2071930_20 (e : Evidence) :
    review check_6de6d2071930_20 e = .complete ↔ fulfilled check_6de6d2071930_20 e :=
  complete_iff check_6de6d2071930_20 e
example : tests check_6de6d2071930_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第十九条（节选）　市特种设备安全监督管理部门应当向社会公开已经备案的维护保养单位相关信息。
社会公开
-/
def check_4863eca0bb04_19 : Rule := ⟨.publicNotice, "市特种设备安全监督管理部门", "向社会", "公开已经备案的维护保养单位相关信息"⟩
theorem rule_4863eca0bb04_19 (e : Evidence) :
    review check_4863eca0bb04_19 e = .complete ↔ fulfilled check_4863eca0bb04_19 e :=
  complete_iff check_4863eca0bb04_19 e
example : tests check_4863eca0bb04_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第十四条（节选）　公安机关收到养犬登记申请，应当及时予以审核。
及时办理
-/
def check_50f446337642_14 : Rule := ⟨.time, "公安机关收到养犬登记申请，", "及时", "予以审核"⟩
theorem rule_50f446337642_14 (e : Evidence) :
    review check_50f446337642_14 e = .complete ↔ fulfilled check_50f446337642_14 e :=
  complete_iff check_50f446337642_14 e
example : tests check_50f446337642_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第十八条（节选）　因犬吠等影响他人正常生活的，养犬人应当及时采取有效措施予以处理。
及时办理
-/
def check_50f446337642_18 : Rule := ⟨.time, "因犬吠等影响他人正常生活的，养犬人", "及时", "采取有效措施予以处理"⟩
theorem rule_50f446337642_18 (e : Evidence) :
    review check_50f446337642_18 e = .complete ↔ fulfilled check_50f446337642_18 e :=
  complete_iff check_50f446337642_18 e
example : tests check_50f446337642_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第二十四条（节选）　养犬人、犬只经营机构、犬只收容场所应当按照国家有关规定做好病死犬只的无害化处理，
依指定依据办理
-/
def check_50f446337642_24 : Rule := ⟨.basis, "养犬人、犬只经营机构、犬只收容场所", "按照国家有关规定", "做好病死犬只的无害化处理"⟩
theorem rule_50f446337642_24 (e : Evidence) :
    review check_50f446337642_24 e = .complete ↔ fulfilled check_50f446337642_24 e :=
  complete_iff check_50f446337642_24 e
example : tests check_50f446337642_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第七条（节选）　站点名称因其对应的单位、建筑、设施变更或者站点区域环境发生重大变化，难以或者不能体现本站区域特征时，交通运输主管部门应当及时重新命名。
及时办理
-/
def check_aac4e6e41bc1_7 : Rule := ⟨.time, "站点名称因其对应的单位、建筑、设施变更或者站点区域环境发生重大变化，难以或者不能体现本站区域特征时，交通运输主管部门", "及时", "重新命名"⟩
theorem rule_aac4e6e41bc1_7 (e : Evidence) :
    review check_aac4e6e41bc1_7 e = .complete ↔ fulfilled check_aac4e6e41bc1_7 e :=
  complete_iff check_aac4e6e41bc1_7 e
example : tests check_aac4e6e41bc1_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第十一条（节选）　临时调整运营线路、站点、时间或者暂停运营的，城市公共汽车客运经营企业应当及时通过网络信息发布、站点张贴公告等方式向社会公告，
及时办理
-/
def check_aac4e6e41bc1_11 : Rule := ⟨.time, "临时调整运营线路、站点、时间或者暂停运营的，城市公共汽车客运经营企业", "及时", "通过网络信息发布、站点张贴公告等方式向社会公告"⟩
theorem rule_aac4e6e41bc1_11 (e : Evidence) :
    review check_aac4e6e41bc1_11 e = .complete ↔ fulfilled check_aac4e6e41bc1_11 e :=
  complete_iff check_aac4e6e41bc1_11 e
example : tests check_aac4e6e41bc1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第二十条（节选）　交通运输主管部门应当会同公安、应急管理等部门建立信息共享、协同监管、联合执法等机制，
会同办理
-/
def check_aac4e6e41bc1_20 : Rule := ⟨.joint, "交通运输主管部门", "会同公安、应急管理等部门", "建立信息共享、协同监管、联合执法等机制"⟩
theorem rule_aac4e6e41bc1_20 (e : Evidence) :
    review check_aac4e6e41bc1_20 e = .complete ↔ fulfilled check_aac4e6e41bc1_20 e :=
  complete_iff check_aac4e6e41bc1_20 e
example : tests check_aac4e6e41bc1_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十八条（节选）　城市绿化工程应当按照有关规定进行招标。
依指定依据办理
-/
def check_118ab32d3244_18 : Rule := ⟨.basis, "城市绿化工程", "按照有关规定", "进行招标"⟩
theorem rule_118ab32d3244_18 (e : Evidence) :
    review check_118ab32d3244_18 e = .complete ↔ fulfilled check_118ab32d3244_18 e :=
  complete_iff check_118ab32d3244_18 e
example : tests check_118ab32d3244_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十三条（节选）　对危害工业遗产保护单位安全、破坏工业遗产保护单位历史风貌和环境风貌的建（构）筑物及其他设施，所在地县、区人民政府应当及时调查处理，
及时办理
-/
def check_6215f8bd69db_23 : Rule := ⟨.time, "对危害工业遗产保护单位安全、破坏工业遗产保护单位历史风貌和环境风貌的建（构）筑物及其他设施，所在地县、区人民政府", "及时", "调查处理"⟩
theorem rule_6215f8bd69db_23 (e : Evidence) :
    review check_6215f8bd69db_23 e = .complete ↔ fulfilled check_6215f8bd69db_23 e :=
  complete_iff check_6215f8bd69db_23 e
example : tests check_6215f8bd69db_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十七条（节选）　在发生危及工业遗产安全的突发事件、自然灾害等情况下，市和县、区人民政府以及工业遗产保护单位保护责任人应当及时采取相应处置措施。
及时办理
-/
def check_6215f8bd69db_27 : Rule := ⟨.time, "在发生危及工业遗产安全的突发事件、自然灾害等情况下，市和县、区人民政府以及工业遗产保护单位保护责任人", "及时", "采取相应处置措施"⟩
theorem rule_6215f8bd69db_27 (e : Evidence) :
    review check_6215f8bd69db_27 e = .complete ↔ fulfilled check_6215f8bd69db_27 e :=
  complete_iff check_6215f8bd69db_27 e
example : tests check_6215f8bd69db_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十二条（节选）　可能发生重污染天气时，市人民政府应当及时启动应急方案，
及时办理
-/
def check_94eb813a40e6_12 : Rule := ⟨.time, "可能发生重污染天气时，市人民政府", "及时", "启动应急方案"⟩
theorem rule_94eb813a40e6_12 (e : Evidence) :
    review check_94eb813a40e6_12 e = .complete ↔ fulfilled check_94eb813a40e6_12 e :=
  complete_iff check_94eb813a40e6_12 e
example : tests check_94eb813a40e6_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第二十六条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_94eb813a40e6_26 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_94eb813a40e6_26 (e : Evidence) :
    review check_94eb813a40e6_26 e = .complete ↔ fulfilled check_94eb813a40e6_26 e :=
  complete_iff check_94eb813a40e6_26 e
example : tests check_94eb813a40e6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十条（节选）　符合条件的车站、医院、商场、景点等公共场所和女职工集中的国家机关、企事业单位，应当按照有关规定配备独立的母婴室。
依指定依据办理
-/
def check_96e99a09e514_20 : Rule := ⟨.basis, "符合条件的车站、医院、商场、景点等公共场所和女职工集中的国家机关、企事业单位，", "按照有关规定", "配备独立的母婴室"⟩
theorem rule_96e99a09e514_20 (e : Evidence) :
    review check_96e99a09e514_20 e = .complete ↔ fulfilled check_96e99a09e514_20 e :=
  complete_iff check_96e99a09e514_20 e
example : tests check_96e99a09e514_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第十八条（节选）　在日常监管活动中，发现正在运行的非道路移动机械排放黑烟等明显不符合国家标准大气污染物的，应当及时报告生态环境主管部门。
及时办理
-/
def check_d9ed3b481b33_18 : Rule := ⟨.time, "在日常监管活动中，发现正在运行的非道路移动机械排放黑烟等明显不符合国家标准大气污染物的，", "及时", "报告生态环境主管部门"⟩
theorem rule_d9ed3b481b33_18 (e : Evidence) :
    review check_d9ed3b481b33_18 e = .complete ↔ fulfilled check_d9ed3b481b33_18 e :=
  complete_iff check_d9ed3b481b33_18 e
example : tests check_d9ed3b481b33_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第二十条（节选）　生态环境主管部门应当会同市场监督管理部门建立联合检查机制，
会同办理
-/
def check_d9ed3b481b33_20 : Rule := ⟨.joint, "生态环境主管部门", "会同市场监督管理部门", "建立联合检查机制"⟩
theorem rule_d9ed3b481b33_20 (e : Evidence) :
    review check_d9ed3b481b33_20 e = .complete ↔ fulfilled check_d9ed3b481b33_20 e :=
  complete_iff check_d9ed3b481b33_20 e
example : tests check_d9ed3b481b33_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十七条（节选）　投诉或者举报的受理部门应当及时调查和依法处理，
及时办理
-/
def check_31ab88d00845_37 : Rule := ⟨.time, "投诉或者举报的受理部门", "及时", "调查和依法处理"⟩
theorem rule_31ab88d00845_37 (e : Evidence) :
    review check_31ab88d00845_37 e = .complete ↔ fulfilled check_31ab88d00845_37 e :=
  complete_iff check_31ab88d00845_37 e
example : tests check_31ab88d00845_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第十二条（节选）　城市管理部门应当定期对相关信息和数据进行分析，
周期办理
-/
def check_0a50ec50996c_12 : Rule := ⟨.period, "城市管理部门", "定期", "对相关信息和数据进行分析"⟩
theorem rule_0a50ec50996c_12 (e : Evidence) :
    review check_0a50ec50996c_12 e = .complete ↔ fulfilled check_0a50ec50996c_12 e :=
  complete_iff check_0a50ec50996c_12 e
example : tests check_0a50ec50996c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
