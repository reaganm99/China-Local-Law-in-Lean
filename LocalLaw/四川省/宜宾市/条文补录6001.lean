import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第三十八条（节选）　提请市人民代表大会常务委员会审议的地方性法规案，应当于常务委员会会议举行十五日前报送市人民代表大会常务委员会，并附法规草案文本和说明及有关资料。
同案两步履行核对
-/
def check_6debdb6cee23_38 : Rule :=
  ⟨"提请市人民代表大会常务委员会审议的地方性法规案，应当", "于常务委员会会议举行十五日前报送市人民代表大会常务委员会", "并", "附法规草案文本和说明及有关资料", .must⟩
theorem rule_6debdb6cee23_38 (e : Evidence) :
    review check_6debdb6cee23_38 e = .met ↔ complete check_6debdb6cee23_38 e :=
  met_iff check_6debdb6cee23_38 e
example : tests check_6debdb6cee23_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三十三条（节选）　地下管线综合管理信息系统和地下管线产权、管理单位信息系统应当采用统一的数据标准，并动态更新。
同案两步履行核对
-/
def check_5791222809b9_33 : Rule :=
  ⟨"地下管线综合管理信息系统和地下管线产权、管理单位信息系统应当", "采用统一的数据标准", "并", "动态更新", .must⟩
theorem rule_5791222809b9_33 (e : Evidence) :
    review check_5791222809b9_33 e = .met ↔ complete check_5791222809b9_33 e :=
  met_iff check_5791222809b9_33 e
example : tests check_5791222809b9_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
