import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第五条（节选）　村民委员会、居民委员会应当按照有关要求做好农村供水用水相关工作，通过村规民约倡导村民节约用水、规范用水行为。
村居委员会职责
-/
def check_30ee02ec2b22_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "按照有关要求做好农村供水用水相关工作，通过村规民约倡导村民节约用水、规范用水行为", false⟩
theorem rule_30ee02ec2b22_5 (xs : List Entry) :
    review check_30ee02ec2b22_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30ee02ec2b22_5 x :=
  witness _ _
example : tests check_30ee02ec2b22_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第二十三条（节选）　任何单位和个人不得擅自拆卸、启封、围压、堆占用于结算的水表。
普遍禁止
-/
def check_30ee02ec2b22_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆卸、启封、围压、堆占用于结算的水表", true⟩
theorem rule_30ee02ec2b22_23 (xs : List Entry) :
    review check_30ee02ec2b22_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30ee02ec2b22_23 x :=
  witness _ _
example : tests check_30ee02ec2b22_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第十八条（节选）　本市各级人民政府、精神文明建设工作机构应当建立健全文明行为促进与保障工作机制，推进新时代文明实践中心（所、站）建设，健全完善工作机制，组织开展文明创建等实践活动，引导和促进文明行为。
各级职责
-/
def check_a28afd057b94_18 : Rule := ⟨.localLevels, "本市各级人民政府、精神文明建设工作机构", "建立健全文明行为促进与保障工作机制，推进新时代文明实践中心（所、站）建设，健全完善工作机制，组织开展文明创建等实践活动，引导和促进文明行为", false⟩
theorem rule_a28afd057b94_18 (xs : List Entry) :
    review check_a28afd057b94_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a28afd057b94_18 x :=
  witness _ _
example : tests check_a28afd057b94_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三十二条（节选）　任何单位和个人不得擅自在城市道路范围内设置道路停车泊位。
普遍禁止
-/
def check_81c89f070323_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在城市道路范围内设置道路停车泊位", true⟩
theorem rule_81c89f070323_32 (xs : List Entry) :
    review check_81c89f070323_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81c89f070323_32 x :=
  witness _ _
example : tests check_81c89f070323_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第九条（节选）　任何单位和个人不得随意丢弃废旧蓄电池或者以旧充新进行销售。
普遍禁止
-/
def check_9a52990f049d_9 : Rule := ⟨.publicActors, "任何单位和个人", "随意丢弃废旧蓄电池或者以旧充新进行销售", true⟩
theorem rule_9a52990f049d_9 (xs : List Entry) :
    review check_9a52990f049d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a52990f049d_9 x :=
  witness _ _
example : tests check_9a52990f049d_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第七条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_eba5f5834ae0_7 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_eba5f5834ae0_7 (xs : List Entry) :
    review check_eba5f5834ae0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eba5f5834ae0_7 x :=
  witness _ _
example : tests check_eba5f5834ae0_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
