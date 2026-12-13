import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第三十条（节选）　不出示检查通知书和行政执法证件的，被检查对象有权拒绝检查。
条件与规范方向核对
-/
def check_ff2f8f34ec24_30 : Rule :=
  ⟨"不出示检查通知书和行政执法证件", .condition, "被检查对象", .right, "拒绝检查"⟩
theorem rule_ff2f8f34ec24_30 (e : Evidence) :
    (review check_ff2f8f34ec24_30 e = .missing ∨ review check_ff2f8f34ec24_30 e = .prohibited) ↔
    conflict check_ff2f8f34ec24_30 e := conflict_iff check_ff2f8f34ec24_30 e
example : tests check_ff2f8f34ec24_30 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十七条（节选）　鼓励民营经济组织申请组建企业集团，对于符合条件的，应当按照有关规定及时予以办理。
条件与规范方向核对
-/
def check_a9054735f30c_27 : Rule :=
  ⟨"鼓励民营经济组织申请组建企业集团，对于符合条件", .condition, "", .duty, "按照有关规定及时予以办理"⟩
theorem rule_a9054735f30c_27 (e : Evidence) :
    (review check_a9054735f30c_27 e = .missing ∨ review check_a9054735f30c_27 e = .prohibited) ↔
    conflict check_a9054735f30c_27 e := conflict_iff check_a9054735f30c_27 e
example : tests check_a9054735f30c_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第四十四条（节选）　用人单位违反本条例第二十一条第一款规定，不与劳动者订立无固定期限劳动合同的，自应当订立无固定期限劳动合同之日起向劳动者每月支付两倍的工资。
条件与规范方向核对
-/
def check_6b6e6808be09_44 : Rule :=
  ⟨"用人单位违反本条例第二十一条第一款规定，不与劳动者订立无固定期限劳动合同", .condition, "自", .duty, "订立无固定期限劳动合同之日起向劳动者每月支付两倍的工资"⟩
theorem rule_6b6e6808be09_44 (e : Evidence) :
    (review check_6b6e6808be09_44 e = .missing ∨ review check_6b6e6808be09_44 e = .prohibited) ↔
    conflict check_6b6e6808be09_44 e := conflict_iff check_6b6e6808be09_44 e
example : tests check_6b6e6808be09_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十二条（节选）　地下综合管廊建设工程竣工后，地下综合管廊建设单位应当依法组织竣工验收，验收合格后方可投入使用。
事项发生阶段核对
-/
def check_b6de4ce093af_12 : Rule :=
  ⟨"地下综合管廊建设工程竣工", .after, "地下综合管廊建设单位", .duty, "依法组织竣工验收，验收合格后方可投入使用"⟩
theorem rule_b6de4ce093af_12 (e : Evidence) :
    (review check_b6de4ce093af_12 e = .missing ∨ review check_b6de4ce093af_12 e = .prohibited) ↔
    conflict check_b6de4ce093af_12 e := conflict_iff check_b6de4ce093af_12 e
example : tests check_b6de4ce093af_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十八条（节选）　违反本条例第三十一条第一款第一项规定，乘客未购票乘车或者持无效乘车凭证乘车的，城市轨道交通建设运营单位可以要求其补交票款，并按照线网最高票价加收票款；
条件与规范方向核对
-/
def check_e1d4b77b5a38_58 : Rule :=
  ⟨"违反本条例第三十一条第一款第一项规定，乘客未购票乘车或者持无效乘车凭证乘车", .condition, "城市轨道交通建设运营单位", .option, "要求其补交票款，并按照线网最高票价加收票款"⟩
theorem rule_e1d4b77b5a38_58 (e : Evidence) :
    (review check_e1d4b77b5a38_58 e = .missing ∨ review check_e1d4b77b5a38_58 e = .prohibited) ↔
    conflict check_e1d4b77b5a38_58 e := conflict_iff check_e1d4b77b5a38_58 e
example : tests check_e1d4b77b5a38_58 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第三十二条（节选）　市、县（区）土地行政主管部门发现有违反本条例行为的，应当及时依法查处。
条件与规范方向核对
-/
def check_3f953737490f_32 : Rule :=
  ⟨"市、县（区）土地行政主管部门发现有违反本条例行为", .condition, "", .duty, "及时依法查处"⟩
theorem rule_3f953737490f_32 (e : Evidence) :
    (review check_3f953737490f_32 e = .missing ∨ review check_3f953737490f_32 e = .prohibited) ↔
    conflict check_3f953737490f_32 e := conflict_iff check_3f953737490f_32 e
example : tests check_3f953737490f_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十九条（节选）　用人单位违反本条例第十六条的规定，工会劳动法律监督员因依法履行职责其工资、职务、职级等待遇受到影响的，上级工会应当督促其所在单位及时改正并足额补偿其所受经济损失。
条件与规范方向核对
-/
def check_d12ec12d1618_19 : Rule :=
  ⟨"用人单位违反本条例第十六条的规定，工会劳动法律监督员因依法履行职责其工资、职务、职级等待遇受到影响", .condition, "上级工会", .duty, "督促其所在单位及时改正并足额补偿其所受经济损失"⟩
theorem rule_d12ec12d1618_19 (e : Evidence) :
    (review check_d12ec12d1618_19 e = .missing ∨ review check_d12ec12d1618_19 e = .prohibited) ↔
    conflict check_d12ec12d1618_19 e := conflict_iff check_d12ec12d1618_19 e
example : tests check_d12ec12d1618_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第三十一条（节选）　违反本条例第十九条规定，志愿者在参加志愿服务组织安排的志愿服务过程中，因志愿服务组织或者志愿服务对象过错受到人身或者财产等损害的，志愿服务组织或者志愿服务对象应当依法承担责任。
条件与规范方向核对
-/
def check_badc40058ed6_31 : Rule :=
  ⟨"违反本条例第十九条规定，志愿者在参加志愿服务组织安排的志愿服务过程中，因志愿服务组织或者志愿服务对象过错受到人身或者财产等损害", .condition, "志愿服务组织或者志愿服务对象", .duty, "依法承担责任"⟩
theorem rule_badc40058ed6_31 (e : Evidence) :
    (review check_badc40058ed6_31 e = .missing ∨ review check_badc40058ed6_31 e = .prohibited) ↔
    conflict check_badc40058ed6_31 e := conflict_iff check_badc40058ed6_31 e
example : tests check_badc40058ed6_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第二十条（节选）　市、县（市）区人民政府、各部门、各单位在制定计划，检查计划执行情况，考核经济效益、社会效益和工作成绩以及进行奖励和惩罚时，需要使用和公布统计资料的，应当以本条例规定的统计机构提供或统计负责人核准的统计资料为准。
条件与规范方向核对
-/
def check_5a98621ecafb_20 : Rule :=
  ⟨"市、县（市）区人民政府、各部门、各单位在制定计划，检查计划执行情况，考核经济效益、社会效益和工作成绩以及进行奖励和惩罚时，需要使用和公布统计资料", .condition, "", .duty, "以本条例规定的统计机构提供或统计负责人核准的统计资料为准"⟩
theorem rule_5a98621ecafb_20 (e : Evidence) :
    (review check_5a98621ecafb_20 e = .missing ∨ review check_5a98621ecafb_20 e = .prohibited) ↔
    conflict check_5a98621ecafb_20 e := conflict_iff check_5a98621ecafb_20 e
example : tests check_5a98621ecafb_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十一条（节选）　抗震设防不符合要求的，建设工程不得投入使用。
条件与规范方向核对
-/
def check_4c977261ece8_21 : Rule :=
  ⟨"抗震设防不符合要求", .condition, "建设工程", .ban, "投入使用"⟩
theorem rule_4c977261ece8_21 (e : Evidence) :
    (review check_4c977261ece8_21 e = .missing ∨ review check_4c977261ece8_21 e = .prohibited) ↔
    conflict check_4c977261ece8_21 e := conflict_iff check_4c977261ece8_21 e
example : tests check_4c977261ece8_21 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十一条（节选）　不符合相关标准的电动自行车，已按照有关规定在本市取得临时通行标识的，以及在外地取得临时通行标识且在有效期内的，超过本市规定临时通行期限的，不得上道路行驶。
条件与规范方向核对
-/
def check_a761f4bb454d_11 : Rule :=
  ⟨"不符合相关标准的电动自行车，已按照有关规定在本市取得临时通行标识的，以及在外地取得临时通行标识且在有效期内的，超过本市规定临时通行期限", .condition, "", .ban, "上道路行驶"⟩
theorem rule_a761f4bb454d_11 (e : Evidence) :
    (review check_a761f4bb454d_11 e = .missing ∨ review check_a761f4bb454d_11 e = .prohibited) ↔
    conflict check_a761f4bb454d_11 e := conflict_iff check_a761f4bb454d_11 e
example : tests check_a761f4bb454d_11 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
