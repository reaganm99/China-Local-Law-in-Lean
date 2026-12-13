import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十八条（节选）　养老服务机构从业人员不得有下列行为：（一）谩骂、歧视、侮辱、殴打、虐待老年人；（二）骗取、强行索要、盗窃或者故意损毁老年人的财物；（三）泄露在服务活动中知悉的老年人及相关人员的个人信息和隐私；（四）诱导、欺骗老年人消费和投资；（五）其他违反法律、法规、公序良俗和职业道德的行为。
列举禁令的行为命中
-/
def check_c051385cd0d4_28 : Rule :=
  ⟨"养老服务机构从业人员不得有下列行为：", .prohibited, ["谩骂、歧视、侮辱、殴打、虐待老年人", "骗取、强行索要、盗窃或者故意损毁老年人的财物", "泄露在服务活动中知悉的老年人及相关人员的个人信息和隐私", "诱导、欺骗老年人消费和投资", "其他违反法律、法规、公序良俗和职业道德的行为"]⟩
theorem rule_c051385cd0d4_28 (e : Evidence) :
    confirmed check_c051385cd0d4_28 e = true ↔ e.sameCase = true ∧ e.common check_c051385cd0d4_28.head = .yes ∧
      (∃ s ∈ check_c051385cd0d4_28.items, matched check_c051385cd0d4_28 e s = true) ∧
      (requiresAll check_c051385cd0d4_28.mode = true → ∀ s ∈ check_c051385cd0d4_28.items, accounted check_c051385cd0d4_28 e s = true) :=
  confirmed_iff check_c051385cd0d4_28 e
set_option maxRecDepth 4096 in
example : tests check_c051385cd0d4_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第十五条（节选）　携犬出户的，应当遵守下列规定：（一）为犬只佩戴犬牌，使用长度1.5米以下犬绳（链）牵领；（二）遇到行人、车辆提前收紧犬绳，并主动避让；（三）携犬乘坐电梯等密闭空间或者上下楼梯时，采取为犬只佩戴嘴（脖）套、怀抱犬只等安全措施；（四）遛犬即时自行清除犬粪；（五）不得携犬乘坐公共交通工具，乘坐出租汽车的，事先征得驾驶员和同乘人员同意；（六）法律、法规的其他规定。
逐项要求的履行记录
-/
def check_448475a3e855_15 : Rule :=
  ⟨"携犬出户的，应当遵守下列规定：", .duty, ["为犬只佩戴犬牌，使用长度1.5米以下犬绳（链）牵领", "遇到行人、车辆提前收紧犬绳，并主动避让", "携犬乘坐电梯等密闭空间或者上下楼梯时，采取为犬只佩戴嘴（脖）套、怀抱犬只等安全措施", "遛犬即时自行清除犬粪", "不得携犬乘坐公共交通工具，乘坐出租汽车的，事先征得驾驶员和同乘人员同意", "法律、法规的其他规定"]⟩
theorem rule_448475a3e855_15 (e : Evidence) :
    confirmed check_448475a3e855_15 e = true ↔ e.sameCase = true ∧ e.common check_448475a3e855_15.head = .yes ∧
      (∃ s ∈ check_448475a3e855_15.items, matched check_448475a3e855_15 e s = true) ∧
      (requiresAll check_448475a3e855_15.mode = true → ∀ s ∈ check_448475a3e855_15.items, accounted check_448475a3e855_15 e s = true) :=
  confirmed_iff check_448475a3e855_15 e
set_option maxRecDepth 4096 in
example : tests check_448475a3e855_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第十四条（节选）　倡导、鼓励下列家庭文明行为：（一）家庭成员之间相互尊重，彼此关爱，和谐共处；（二）孝敬父母，尊重长辈，经常陪伴、关心、看望、照料老人；（三）父母及其他监护人履行好对未成年人的教育义务，关爱未成年人身心健康；（四）勤以持家，俭以养德，培育良好家风。
列举事项的分项归属
-/
def check_118e54c98881_14 : Rule :=
  ⟨"倡导、鼓励下列家庭文明行为：", .candidate, ["家庭成员之间相互尊重，彼此关爱，和谐共处", "孝敬父母，尊重长辈，经常陪伴、关心、看望、照料老人", "父母及其他监护人履行好对未成年人的教育义务，关爱未成年人身心健康", "勤以持家，俭以养德，培育良好家风"]⟩
theorem rule_118e54c98881_14 (e : Evidence) :
    confirmed check_118e54c98881_14 e = true ↔ e.sameCase = true ∧ e.common check_118e54c98881_14.head = .yes ∧
      (∃ s ∈ check_118e54c98881_14.items, matched check_118e54c98881_14 e s = true) ∧
      (requiresAll check_118e54c98881_14.mode = true → ∀ s ∈ check_118e54c98881_14.items, accounted check_118e54c98881_14 e s = true) :=
  confirmed_iff check_118e54c98881_14 e
set_option maxRecDepth 4096 in
example : tests check_118e54c98881_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
