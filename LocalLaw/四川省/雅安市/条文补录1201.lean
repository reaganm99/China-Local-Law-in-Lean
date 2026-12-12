import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十八条（节选）　立法规划和年度立法计划应当书面报送省人民代表大会常务委员会。
书面方式
-/
def check_6a796ffe9ec2_18 : Rule := ⟨.written, "立法规划和年度立法计划", "书面", "报送省人民代表大会常务委员会"⟩
theorem rule_6a796ffe9ec2_18 (e : Evidence) :
    review check_6a796ffe9ec2_18 e = .complete ↔ fulfilled check_6a796ffe9ec2_18 e :=
  complete_iff check_6a796ffe9ec2_18 e
example : tests check_6a796ffe9ec2_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第三十七条（节选）　自主管理委员会决定的事项及其实施情况、财务收支情况、涉及全体居民利益和居民普遍关心的其他事项应当定期向新村聚居点居民公开。
周期办理
-/
def check_4242d7f52e37_37 : Rule := ⟨.period, "自主管理委员会决定的事项及其实施情况、财务收支情况、涉及全体居民利益和居民普遍关心的其他事项", "定期", "向新村聚居点居民公开"⟩
theorem rule_4242d7f52e37_37 (e : Evidence) :
    review check_4242d7f52e37_37 e = .complete ↔ fulfilled check_4242d7f52e37_37 e :=
  complete_iff check_4242d7f52e37_37 e
example : tests check_4242d7f52e37_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二十七条（节选）　村级河（湖）长不履行义务或者履行义务不当的，乡级河长制办公室应当及时提示并督促。
及时办理
-/
def check_8ed7f38ad01a_27 : Rule := ⟨.time, "村级河（湖）长不履行义务或者履行义务不当的，乡级河长制办公室", "及时", "提示并督促"⟩
theorem rule_8ed7f38ad01a_27 (e : Evidence) :
    review check_8ed7f38ad01a_27 e = .complete ↔ fulfilled check_8ed7f38ad01a_27 e :=
  complete_iff check_8ed7f38ad01a_27 e
example : tests check_8ed7f38ad01a_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第五条（节选）　县（区）人民政府应当及时划定自然灾害威胁区域，
及时办理
-/
def check_fadea460627b_5 : Rule := ⟨.time, "县（区）人民政府", "及时", "划定自然灾害威胁区域"⟩
theorem rule_fadea460627b_5 (e : Evidence) :
    review check_fadea460627b_5 e = .complete ↔ fulfilled check_fadea460627b_5 e :=
  complete_iff check_fadea460627b_5 e
example : tests check_fadea460627b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第八条（节选）　县（区）人民政府文化主管部门应当会同农业农村、林业等主管部门开展蒙顶山茶文化资源调查，
会同办理
-/
def check_38cd5cd7c107_8 : Rule := ⟨.joint, "县（区）人民政府文化主管部门", "会同农业农村、林业等主管部门", "开展蒙顶山茶文化资源调查"⟩
theorem rule_38cd5cd7c107_8 (e : Evidence) :
    review check_38cd5cd7c107_8 e = .complete ↔ fulfilled check_38cd5cd7c107_8 e :=
  complete_iff check_38cd5cd7c107_8 e
example : tests check_38cd5cd7c107_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处负责本区域内青衣江流域水环境保护的相关工作，发现有破坏青衣江流域水环境行为，应当及时制止、报告，
及时办理
-/
def check_8eb83104e554_4 : Rule := ⟨.time, "乡（镇）人民政府、街道办事处负责本区域内青衣江流域水环境保护的相关工作，发现有破坏青衣江流域水环境行为，", "及时", "制止、报告"⟩
theorem rule_8eb83104e554_4 (e : Evidence) :
    review check_8eb83104e554_4 e = .complete ↔ fulfilled check_8eb83104e554_4 e :=
  complete_iff check_8eb83104e554_4 e
example : tests check_8eb83104e554_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第二十五条（节选）　河道管理范围内的水电站和船舶应当及时回收残油、废油，
及时办理
-/
def check_8eb83104e554_25 : Rule := ⟨.time, "河道管理范围内的水电站和船舶", "及时", "回收残油、废油"⟩
theorem rule_8eb83104e554_25 (e : Evidence) :
    review check_8eb83104e554_25 e = .complete ↔ fulfilled check_8eb83104e554_25 e :=
  complete_iff check_8eb83104e554_25 e
example : tests check_8eb83104e554_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第五十三条（节选）　对重大环境事件的发生和处理情况应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_8eb83104e554_53 : Rule := ⟨.time, "对重大环境事件的发生和处理情况", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_8eb83104e554_53 (e : Evidence) :
    review check_8eb83104e554_53 e = .complete ↔ fulfilled check_8eb83104e554_53 e :=
  complete_iff check_8eb83104e554_53 e
example : tests check_8eb83104e554_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
