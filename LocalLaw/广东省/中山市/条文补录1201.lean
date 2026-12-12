import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第五十六条（节选）　用人单位或者个人在申报人才待遇和奖励时，应当如实提供申报材料，
如实提供
-/
def check_cc1e4a14e134_56 : Rule := ⟨.truthful, "用人单位或者个人在申报人才待遇和奖励时，", "如实", "提供申报材料"⟩
theorem rule_cc1e4a14e134_56 (e : Evidence) :
    review check_cc1e4a14e134_56 e = .complete ↔ fulfilled check_cc1e4a14e134_56 e :=
  complete_iff check_cc1e4a14e134_56 e
example : tests check_cc1e4a14e134_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第二十五条（节选）　市政务服务数据主管部门应当定期对制度落实情况进行抽查。
周期办理
-/
def check_29b4573f3cc0_25 : Rule := ⟨.period, "市政务服务数据主管部门", "定期", "对制度落实情况进行抽查"⟩
theorem rule_29b4573f3cc0_25 (e : Evidence) :
    review check_29b4573f3cc0_25 e = .complete ↔ fulfilled check_29b4573f3cc0_25 e :=
  complete_iff check_29b4573f3cc0_25 e
example : tests check_29b4573f3cc0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第二十二条（节选）　市公安机关交通管理部门应当会同市工业和信息化、自然资源、住房和城乡建设等有关部门建立全市统一的停车信息综合服务平台，
会同办理
-/
def check_f0c272dc9683_22 : Rule := ⟨.joint, "市公安机关交通管理部门", "会同市工业和信息化、自然资源、住房和城乡建设等有关部门", "建立全市统一的停车信息综合服务平台"⟩
theorem rule_f0c272dc9683_22 (e : Evidence) :
    review check_f0c272dc9683_22 e = .complete ↔ fulfilled check_f0c272dc9683_22 e :=
  complete_iff check_f0c272dc9683_22 e
example : tests check_f0c272dc9683_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第七条（节选）　市人民政府及其有关部门编制涉及前山河流域的城镇污水和垃圾处理设施建设、工业污染控制、农业污染控制、水资源保护与水生态修复等专项规划时，应当书面征求珠海市人民政府及其有关部门意见，
书面方式
-/
def check_07cf58786979_7 : Rule := ⟨.written, "市人民政府及其有关部门编制涉及前山河流域的城镇污水和垃圾处理设施建设、工业污染控制、农业污染控制、水资源保护与水生态修复等专项规划时，", "书面", "征求珠海市人民政府及其有关部门意见"⟩
theorem rule_07cf58786979_7 (e : Evidence) :
    review check_07cf58786979_7 e = .complete ↔ fulfilled check_07cf58786979_7 e :=
  complete_iff check_07cf58786979_7 e
example : tests check_07cf58786979_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第十六条（节选）　市人民政府有关部门、镇人民政府对珠海市、区人民政府有关部门书面提出的协助执法请求，应当及时办理并书面告知办理结果。
及时办理
-/
def check_07cf58786979_16 : Rule := ⟨.time, "市人民政府有关部门、镇人民政府对珠海市、区人民政府有关部门书面提出的协助执法请求，", "及时", "办理并书面告知办理结果"⟩
theorem rule_07cf58786979_16 (e : Evidence) :
    review check_07cf58786979_16 e = .complete ↔ fulfilled check_07cf58786979_16 e :=
  complete_iff check_07cf58786979_16 e
example : tests check_07cf58786979_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第十七条（节选）　发生工业危险废物突发环境事件的，产生污染的单位和其他生产经营者应当立即启动突发环境事件应急预案，
立即办理
-/
def check_1d254aee1dd1_17 : Rule := ⟨.time, "发生工业危险废物突发环境事件的，产生污染的单位和其他生产经营者", "立即", "启动突发环境事件应急预案"⟩
theorem rule_1d254aee1dd1_17 (e : Evidence) :
    review check_1d254aee1dd1_17 e = .complete ↔ fulfilled check_1d254aee1dd1_17 e :=
  complete_iff check_1d254aee1dd1_17 e
example : tests check_1d254aee1dd1_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第八条（节选）　城市管理和综合执法部门应当会同有关部门制定市容和环境卫生管理应急预案，
会同办理
-/
def check_1efbe0267573_8 : Rule := ⟨.joint, "城市管理和综合执法部门", "会同有关部门", "制定市容和环境卫生管理应急预案"⟩
theorem rule_1efbe0267573_8 (e : Evidence) :
    review check_1efbe0267573_8 e = .complete ↔ fulfilled check_1efbe0267573_8 e :=
  complete_iff check_1efbe0267573_8 e
example : tests check_1efbe0267573_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十九条（节选）　市生态环境主管部门应当会同有关镇人民政府提出跨镇区河流交接断面的设置或者变更的意见，
会同办理
-/
def check_a0789d8a85d8_29 : Rule := ⟨.joint, "市生态环境主管部门", "会同有关镇人民政府", "提出跨镇区河流交接断面的设置或者变更的意见"⟩
theorem rule_a0789d8a85d8_29 (e : Evidence) :
    review check_a0789d8a85d8_29 e = .complete ↔ fulfilled check_a0789d8a85d8_29 e :=
  complete_iff check_a0789d8a85d8_29 e
example : tests check_a0789d8a85d8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第十条（节选）　因施工作业对电力设施造成损害的，施工作业单位应当立即停止作业并通知电力企业，
立即办理
-/
def check_67ee9cf28507_10 : Rule := ⟨.time, "因施工作业对电力设施造成损害的，施工作业单位", "立即", "停止作业并通知电力企业"⟩
theorem rule_67ee9cf28507_10 (e : Evidence) :
    review check_67ee9cf28507_10 e = .complete ↔ fulfilled check_67ee9cf28507_10 e :=
  complete_iff check_67ee9cf28507_10 e
example : tests check_67ee9cf28507_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
