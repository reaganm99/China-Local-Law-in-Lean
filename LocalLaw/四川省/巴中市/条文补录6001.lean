import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十九条（节选）　在春节、国庆节、全国生态日以及其他重大节庆期间，乡镇人民政府（街道办事处）应当开展乡村清洁集中宣传活动，组织村（居）民委员会、相关单位、村（居）民开展环境卫生集中清扫行动。
并列行动分别核对
-/
def check_d3b3ec594ca7_29 : Rule :=
  ⟨"在春节、国庆节、全国生态日以及其他重大节庆期间，乡镇人民政府（街道办事处）应当", "开展乡村清洁集中宣传活动", "", "组织村（居）民委员会、相关单位、村（居）民开展环境卫生集中清扫行动", .must⟩
theorem rule_d3b3ec594ca7_29 (e : Evidence) :
    review check_d3b3ec594ca7_29 e = .met ↔ complete check_d3b3ec594ca7_29 e :=
  met_iff check_d3b3ec594ca7_29 e
example : tests check_d3b3ec594ca7_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十八条（节选）　提请常务委员会审议的地方性法规案，应当于常务委员会会议举行十五日前报送常务委员会，并附法规草案文本、说明以及论证情况、听证情况等有关资料。
同案两步履行核对
-/
def check_a86a5b2b49ea_38 : Rule :=
  ⟨"提请常务委员会审议的地方性法规案，应当", "于常务委员会会议举行十五日前报送常务委员会", "并", "附法规草案文本、说明以及论证情况、听证情况等有关资料", .must⟩
theorem rule_a86a5b2b49ea_38 (e : Evidence) :
    review check_a86a5b2b49ea_38 e = .met ↔ complete check_a86a5b2b49ea_38 e :=
  met_iff check_a86a5b2b49ea_38 e
example : tests check_a86a5b2b49ea_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第九条（节选）　污水处理规划确定的污水处理设施和污泥处置设施建设用地及防护间距应当在国土空间规划中予以预留和控制，不得擅自改变用途。
同案履行及禁止核对
-/
def check_fde7b61664bb_9 : Rule :=
  ⟨"污水处理规划确定的污水处理设施和污泥处置设施建设用地及防护间距应当", "在国土空间规划中予以预留和控制", "不得", "擅自改变用途", .mustNot⟩
theorem rule_fde7b61664bb_9 (e : Evidence) :
    review check_fde7b61664bb_9 e = .met ↔ complete check_fde7b61664bb_9 e :=
  met_iff check_fde7b61664bb_9 e
example : tests check_fde7b61664bb_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十七条（节选）　广场、公园、停车场、车站、市场等露天公共场所的经营管理单位，以及国道、省道、县道道路两侧从事餐饮、住宿、修理等行业的经营者，应当对城乡环境综合治理责任区及时清扫保洁，并采取洒水、冲洗或者其他适宜的防尘措施。
同案两步履行核对
-/
def check_8e7a61b3b04c_27 : Rule :=
  ⟨"广场、公园、停车场、车站、市场等露天公共场所的经营管理单位，以及国道、省道、县道道路两侧从事餐饮、住宿、修理等行业的经营者，应当", "对城乡环境综合治理责任区及时清扫保洁", "并", "采取洒水、冲洗或者其他适宜的防尘措施", .must⟩
theorem rule_8e7a61b3b04c_27 (e : Evidence) :
    review check_8e7a61b3b04c_27 e = .met ↔ complete check_8e7a61b3b04c_27 e :=
  met_iff check_8e7a61b3b04c_27 e
example : tests check_8e7a61b3b04c_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
