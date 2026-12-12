import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第八条（节选）　养犬人或者犬只管理人未采取安全措施造成犬只伤害他人的，应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_e46247ea50f9_8 : Rule := ⟨.time, "养犬人或者犬只管理人未采取安全措施造成犬只伤害他人的，", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_e46247ea50f9_8 (e : Evidence) :
    review check_e46247ea50f9_8 e = .complete ↔ fulfilled check_e46247ea50f9_8 e :=
  complete_iff check_e46247ea50f9_8 e
example : tests check_e46247ea50f9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第八条（节选）　在本市使用的非道路移动机械应当按照国家和省有关规定进行信息编码登记。
依指定依据办理
-/
def check_df2181ab4a52_8 : Rule := ⟨.basis, "在本市使用的非道路移动机械", "按照国家和省有关规定", "进行信息编码登记"⟩
theorem rule_df2181ab4a52_8 (e : Evidence) :
    review check_df2181ab4a52_8 e = .complete ↔ fulfilled check_df2181ab4a52_8 e :=
  complete_iff check_df2181ab4a52_8 e
example : tests check_df2181ab4a52_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第十三条（节选）　生态环境主管部门应当会同有关部门建立联合执法机制，
会同办理
-/
def check_df2181ab4a52_13 : Rule := ⟨.joint, "生态环境主管部门", "会同有关部门", "建立联合执法机制"⟩
theorem rule_df2181ab4a52_13 (e : Evidence) :
    review check_df2181ab4a52_13 e = .complete ↔ fulfilled check_df2181ab4a52_13 e :=
  complete_iff check_df2181ab4a52_13 e
example : tests check_df2181ab4a52_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第十二条（节选）　市、县（市、区）人民政府文物行政主管部门应当会同相关部门组织开展工业遗产调查。
会同办理
-/
def check_3914d4ff0e53_12 : Rule := ⟨.joint, "市、县（市、区）人民政府文物行政主管部门", "会同相关部门", "组织开展工业遗产调查"⟩
theorem rule_3914d4ff0e53_12 (e : Evidence) :
    review check_3914d4ff0e53_12 e = .complete ↔ fulfilled check_3914d4ff0e53_12 e :=
  complete_iff check_3914d4ff0e53_12 e
example : tests check_3914d4ff0e53_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第十七条（节选）　市、县（市、区）人民政府文物行政主管部门应当会同相关部门编制工业遗产保护专项规划，
会同办理
-/
def check_3914d4ff0e53_17 : Rule := ⟨.joint, "市、县（市、区）人民政府文物行政主管部门", "会同相关部门", "编制工业遗产保护专项规划"⟩
theorem rule_3914d4ff0e53_17 (e : Evidence) :
    review check_3914d4ff0e53_17 e = .complete ↔ fulfilled check_3914d4ff0e53_17 e :=
  complete_iff check_3914d4ff0e53_17 e
example : tests check_3914d4ff0e53_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第十一条（节选）　市精神文明建设工作机构应当会同有关部门建立文明行为激励机制。
会同办理
-/
def check_f4e8343e0238_11 : Rule := ⟨.joint, "市精神文明建设工作机构", "会同有关部门", "建立文明行为激励机制"⟩
theorem rule_f4e8343e0238_11 (e : Evidence) :
    review check_f4e8343e0238_11 e = .complete ↔ fulfilled check_f4e8343e0238_11 e :=
  complete_iff check_f4e8343e0238_11 e
example : tests check_f4e8343e0238_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十六条（节选）　接受投诉或者举报的部门应当及时调查处理，
及时办理
-/
def check_7d8ce92a3769_16 : Rule := ⟨.time, "接受投诉或者举报的部门", "及时", "调查处理"⟩
theorem rule_7d8ce92a3769_16 (e : Evidence) :
    review check_7d8ce92a3769_16 e = .complete ↔ fulfilled check_7d8ce92a3769_16 e :=
  complete_iff check_7d8ce92a3769_16 e
example : tests check_7d8ce92a3769_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十八条（节选）　从事畜禽养殖活动和畜禽养殖废弃物处理活动，应当及时对畜禽粪便、废水等进行收集、贮存、清运，
及时办理
-/
def check_824367abfa9d_18 : Rule := ⟨.time, "从事畜禽养殖活动和畜禽养殖废弃物处理活动，", "及时", "对畜禽粪便、废水等进行收集、贮存、清运"⟩
theorem rule_824367abfa9d_18 (e : Evidence) :
    review check_824367abfa9d_18 e = .complete ↔ fulfilled check_824367abfa9d_18 e :=
  complete_iff check_824367abfa9d_18 e
example : tests check_824367abfa9d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第五条（节选）　市人民政府及其有关部门制定涉及渌水流域治理与保护等行政规范性文件，应当书面征求萍乡市人民政府及其有关部门的意见。
书面方式
-/
def check_2f6d0f1aee5e_5 : Rule := ⟨.written, "市人民政府及其有关部门制定涉及渌水流域治理与保护等行政规范性文件，", "书面", "征求萍乡市人民政府及其有关部门的意见"⟩
theorem rule_2f6d0f1aee5e_5 (e : Evidence) :
    review check_2f6d0f1aee5e_5 e = .complete ↔ fulfilled check_2f6d0f1aee5e_5 e :=
  complete_iff check_2f6d0f1aee5e_5 e
example : tests check_2f6d0f1aee5e_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第十条（节选）　市、县（市、区）人民政府有关部门对萍乡市同级人民政府有关部门书面提出的协助执法请求，应当及时办理并书面告知办理结果。
及时办理
-/
def check_2f6d0f1aee5e_10 : Rule := ⟨.time, "市、县（市、区）人民政府有关部门对萍乡市同级人民政府有关部门书面提出的协助执法请求，", "及时", "办理并书面告知办理结果"⟩
theorem rule_2f6d0f1aee5e_10 (e : Evidence) :
    review check_2f6d0f1aee5e_10 e = .complete ↔ fulfilled check_2f6d0f1aee5e_10 e :=
  complete_iff check_2f6d0f1aee5e_10 e
example : tests check_2f6d0f1aee5e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
