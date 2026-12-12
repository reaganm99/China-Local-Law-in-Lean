import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十九条（节选）　利用城市公共场地设置的停车泊位，应当免费停放或者合理安排免费停放时间。
免费办理
-/
def check_8af785fc3947_19 : Rule := ⟨.free, "利用城市公共场地设置的停车泊位，", "免费", "停放或者合理安排免费停放时间"⟩
theorem rule_8af785fc3947_19 (e : Evidence) :
    review check_8af785fc3947_19 e = .complete ↔ fulfilled check_8af785fc3947_19 e :=
  complete_iff check_8af785fc3947_19 e
example : tests check_8af785fc3947_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第八条（节选）　在本市使用的非道路移动机械应当按照国家和省有关规定进行信息编码登记。
依指定依据办理
-/
def check_a1b2cdf143f9_8 : Rule := ⟨.basis, "在本市使用的非道路移动机械", "按照国家和省有关规定", "进行信息编码登记"⟩
theorem rule_a1b2cdf143f9_8 (e : Evidence) :
    review check_a1b2cdf143f9_8 e = .complete ↔ fulfilled check_a1b2cdf143f9_8 e :=
  complete_iff check_a1b2cdf143f9_8 e
example : tests check_a1b2cdf143f9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第十三条（节选）　生态环境主管部门应当会同有关部门建立联合执法机制，
会同办理
-/
def check_a1b2cdf143f9_13 : Rule := ⟨.joint, "生态环境主管部门", "会同有关部门", "建立联合执法机制"⟩
theorem rule_a1b2cdf143f9_13 (e : Evidence) :
    review check_a1b2cdf143f9_13 e = .complete ↔ fulfilled check_a1b2cdf143f9_13 e :=
  complete_iff check_a1b2cdf143f9_13 e
example : tests check_a1b2cdf143f9_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第十条（节选）　有关部门对举报、投诉的事项应当及时处理和反馈。
及时办理
-/
def check_14375d131758_10 : Rule := ⟨.time, "有关部门对举报、投诉的事项", "及时", "处理和反馈"⟩
theorem rule_14375d131758_10 (e : Evidence) :
    review check_14375d131758_10 e = .complete ↔ fulfilled check_14375d131758_10 e :=
  complete_iff check_14375d131758_10 e
example : tests check_14375d131758_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第七条（节选）　市、县（区）人民政府以及燃气主管部门应当定期开展燃气法律、法规宣传教育，
周期办理
-/
def check_481862debaf4_7 : Rule := ⟨.period, "市、县（区）人民政府以及燃气主管部门", "定期", "开展燃气法律、法规宣传教育"⟩
theorem rule_481862debaf4_7 (e : Evidence) :
    review check_481862debaf4_7 e = .complete ↔ fulfilled check_481862debaf4_7 e :=
  complete_iff check_481862debaf4_7 e
example : tests check_481862debaf4_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第四十三条（节选）　管道燃气经营者对于停止运行、报废的燃气管道应当及时进行处置，
及时办理
-/
def check_481862debaf4_43 : Rule := ⟨.time, "管道燃气经营者对于停止运行、报废的燃气管道", "及时", "进行处置"⟩
theorem rule_481862debaf4_43 (e : Evidence) :
    review check_481862debaf4_43 e = .complete ↔ fulfilled check_481862debaf4_43 e :=
  complete_iff check_481862debaf4_43 e
example : tests check_481862debaf4_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第五条（节选）　市人民政府及其有关部门制定涉及萍水河流域治理与保护等行政规范性文件，应当书面征求株洲市人民政府及其有关部门的意见。
书面方式
-/
def check_b17670554fed_5 : Rule := ⟨.written, "市人民政府及其有关部门制定涉及萍水河流域治理与保护等行政规范性文件，", "书面", "征求株洲市人民政府及其有关部门的意见"⟩
theorem rule_b17670554fed_5 (e : Evidence) :
    review check_b17670554fed_5 e = .complete ↔ fulfilled check_b17670554fed_5 e :=
  complete_iff check_b17670554fed_5 e
example : tests check_b17670554fed_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第十条（节选）　市、县（区）人民政府有关部门对株洲市同级人民政府有关部门书面提出的协助执法请求，应当及时办理并书面告知办理结果。
及时办理
-/
def check_b17670554fed_10 : Rule := ⟨.time, "市、县（区）人民政府有关部门对株洲市同级人民政府有关部门书面提出的协助执法请求，", "及时", "办理并书面告知办理结果"⟩
theorem rule_b17670554fed_10 (e : Evidence) :
    review check_b17670554fed_10 e = .complete ↔ fulfilled check_b17670554fed_10 e :=
  complete_iff check_b17670554fed_10 e
example : tests check_b17670554fed_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
