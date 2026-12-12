import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十四条（节选）　报请批准的地方性法规，市人民代表大会常务委员会应当在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关材料。
同案两步履行核对
-/
def check_72594047bd5b_54 : Rule :=
  ⟨"报请批准的地方性法规，市人民代表大会常务委员会应当", "在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案", "并", "附地方性法规的文本、说明以及论证情况、听证情况等有关材料", .must⟩
theorem rule_72594047bd5b_54 (e : Evidence) :
    review check_72594047bd5b_54 e = .met ↔ complete check_72594047bd5b_54 e :=
  met_iff check_72594047bd5b_54 e
example : tests check_72594047bd5b_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第十条（节选）　市容环卫行政主管部门和文化广播电视和旅游、教育和体育、卫生健康、司法行政等部门以及机场、车站、公园、旅游景区、风景名胜区等公共场所的经营单位或者管理单位，应当加强市容和环境卫生法律、法规和相关知识的宣传教育，培养和增强公民维护市容和环境卫生的意识。
并列行动分别核对
-/
def check_76429ab315e3_10 : Rule :=
  ⟨"市容环卫行政主管部门和文化广播电视和旅游、教育和体育、卫生健康、司法行政等部门以及机场、车站、公园、旅游景区、风景名胜区等公共场所的经营单位或者管理单位，应当", "加强市容和环境卫生法律、法规和相关知识的宣传教育", "", "培养和增强公民维护市容和环境卫生的意识", .must⟩
theorem rule_76429ab315e3_10 (e : Evidence) :
    review check_76429ab315e3_10 e = .met ↔ complete check_76429ab315e3_10 e :=
  met_iff check_76429ab315e3_10 e
example : tests check_76429ab315e3_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第十九条（节选）　海绵城市设施应当与主体工程同步规划、同步设计、同步建设，并随主体工程同步纳入竣工验收。
同案两步履行核对
-/
def check_660871b695af_19 : Rule :=
  ⟨"海绵城市设施应当", "与主体工程同步规划、同步设计、同步建设", "并", "随主体工程同步纳入竣工验收", .must⟩
theorem rule_660871b695af_19 (e : Evidence) :
    review check_660871b695af_19 e = .met ↔ complete check_660871b695af_19 e :=
  met_iff check_660871b695af_19 e
example : tests check_660871b695af_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
