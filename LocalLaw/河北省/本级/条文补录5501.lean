import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第八条（节选）　需要暂时调整或者停止适用有关地方性法规、地方政府规章的，由制定机关依法调整实施或者暂时停止适用。
依法办理主体核对
-/
def check_655c23a0381a_8 : Rule := ⟨"需要暂时调整或者停止适用有关地方性法规、地方政府规章的，", "制定机关", .assigned, "调整实施或者暂时停止适用"⟩
theorem rule_655c23a0381a_8 (e : Evidence) :
    review check_655c23a0381a_8 e = .confirmed ↔ verified check_655c23a0381a_8 e :=
  verified_iff check_655c23a0381a_8 e
example : tests check_655c23a0381a_8 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十一条（节选）　常务委员会受理的公民、法人和其他组织对司法机关和司法人员的申诉、控告或者检举，交由司法机关依法处理。
依法办理主体核对
-/
def check_65abac0ec069_21 : Rule := ⟨"常务委员会受理的公民、法人和其他组织对司法机关和司法人员的申诉、控告或者检举，交", "司法机关", .assigned, "处理"⟩
theorem rule_65abac0ec069_21 (e : Evidence) :
    review check_65abac0ec069_21 e = .confirmed ↔ verified check_65abac0ec069_21 e :=
  verified_iff check_65abac0ec069_21 e
example : tests check_65abac0ec069_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十四条（节选）　拒不改正的，由县级以上人民政府人力资源和社会保障行政部门依法处理，并将处理结果书面答复相关工会。
依法办理主体核对
-/
def check_452f45bcf5e9_54 : Rule := ⟨"拒不改正的，", "县级以上人民政府人力资源和社会保障行政部门", .assigned, "处理，并将处理结果书面答复相关工会"⟩
theorem rule_452f45bcf5e9_54 (e : Evidence) :
    review check_452f45bcf5e9_54 e = .confirmed ↔ verified check_452f45bcf5e9_54 e :=
  verified_iff check_452f45bcf5e9_54 e
example : tests check_452f45bcf5e9_54 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第二十六条（节选）　给他人生产、生活造成损害的，采矿权人应当依法赔偿损失。
依法履行事项核对
-/
def check_a3371e1abf57_26 : Rule := ⟨"给他人生产、生活造成损害的，", "采矿权人", .duty, "赔偿损失"⟩
theorem rule_a3371e1abf57_26 (e : Evidence) :
    review check_a3371e1abf57_26 e = .confirmed ↔ verified check_a3371e1abf57_26 e :=
  verified_iff check_a3371e1abf57_26 e
example : tests check_a3371e1abf57_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十一条（节选）　以金钱、有价证券为给付内容的和解协议、调解协议，债权人可以依法向有管辖权的人民法院申请支付令。
依法许可事项核对
-/
def check_e8c1c5396bf2_51 : Rule := ⟨"以金钱、有价证券为给付内容的和解协议、调解协议，", "债权人", .permission, "向有管辖权的人民法院申请支付令"⟩
theorem rule_e8c1c5396bf2_51 (e : Evidence) :
    review check_e8c1c5396bf2_51 e = .confirmed ↔ verified check_e8c1c5396bf2_51 e :=
  verified_iff check_e8c1c5396bf2_51 e
example : tests check_e8c1c5396bf2_51 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第三条（节选）　归侨、侨眷身份由其常住户口所在地的县级以上人民政府侨务部门依法确认。
依法办理主体核对
-/
def check_5f2a07c0d2c5_3 : Rule := ⟨"归侨、侨眷身份", "其常住户口所在地的县级以上人民政府侨务部门", .assigned, "确认"⟩
theorem rule_5f2a07c0d2c5_3 (e : Evidence) :
    review check_5f2a07c0d2c5_3 e = .confirmed ↔ verified check_5f2a07c0d2c5_3 e :=
  verified_iff check_5f2a07c0d2c5_3 e
example : tests check_5f2a07c0d2c5_3 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十一条（节选）　因未成年人实施第五条所列行为，给国家、集体和他人造成财产损失的，由其监护人依法承担民事责任。
依法办理主体核对
-/
def check_49adac10ca29_21 : Rule := ⟨"因未成年人实施第五条所列行为，给国家、集体和他人造成财产损失的，", "其监护人", .assigned, "承担民事责任"⟩
theorem rule_49adac10ca29_21 (e : Evidence) :
    review check_49adac10ca29_21 e = .confirmed ↔ verified check_49adac10ca29_21 e :=
  verified_iff check_49adac10ca29_21 e
example : tests check_49adac10ca29_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第四条（节选）　自治县的自治机关及其工作部门应当依法合理配备实行区域自治的民族和其他少数民族的领导干部。
依法履行事项核对
-/
def check_5756c71ddf44_4 : Rule := ⟨"", "自治县的自治机关及其工作部门", .duty, "合理配备实行区域自治的民族和其他少数民族的领导干部"⟩
theorem rule_5756c71ddf44_4 (e : Evidence) :
    review check_5756c71ddf44_4 e = .confirmed ↔ verified check_5756c71ddf44_4 e :=
  verified_iff check_5756c71ddf44_4 e
example : tests check_5756c71ddf44_4 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第十四条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_71241f330ea1_14 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_71241f330ea1_14 (e : Evidence) :
    review check_71241f330ea1_14 e = .confirmed ↔ verified check_71241f330ea1_14 e :=
  verified_iff check_71241f330ea1_14 e
example : tests check_71241f330ea1_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第三十二条（节选）　已经享受税收等方面优惠的，由有关部门依法处理。
依法办理主体核对
-/
def check_e3ca36c8df5f_32 : Rule := ⟨"已经享受税收等方面优惠的，", "有关部门", .assigned, "处理"⟩
theorem rule_e3ca36c8df5f_32 (e : Evidence) :
    review check_e3ca36c8df5f_32 e = .confirmed ↔ verified check_e3ca36c8df5f_32 e :=
  verified_iff check_e3ca36c8df5f_32 e
example : tests check_e3ca36c8df5f_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二十条（节选）　用卡场景业务主管部门应当依法为京津冀一卡通应用管理提供信息系统对接和业务数据支持。
依法履行事项核对
-/
def check_e02e09e1c7c2_20 : Rule := ⟨"", "用卡场景业务主管部门", .duty, "为京津冀一卡通应用管理提供信息系统对接和业务数据支持"⟩
theorem rule_e02e09e1c7c2_20 (e : Evidence) :
    review check_e02e09e1c7c2_20 e = .confirmed ↔ verified check_e02e09e1c7c2_20 e :=
  verified_iff check_e02e09e1c7c2_20 e
example : tests check_e02e09e1c7c2_20 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第九条（节选）　市场准入负面清单以外的领域，包括民营经济组织在内的各类经济组织可以依法平等进入。
依法许可事项核对
-/
def check_f6a8a87281b7_9 : Rule := ⟨"市场准入负面清单以外的领域，", "包括民营经济组织在内的各类经济组织", .permission, "平等进入"⟩
theorem rule_f6a8a87281b7_9 (e : Evidence) :
    review check_f6a8a87281b7_9 e = .confirmed ↔ verified check_f6a8a87281b7_9 e :=
  verified_iff check_f6a8a87281b7_9 e
example : tests check_f6a8a87281b7_9 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第六条（节选）　省人民政府及沿海设区的市、县级人民政府应当依法维护海域使用秩序，严格控制改变海域自然属性或者严重影响海洋生态环境的用海项目。
依法履行事项核对
-/
def check_67c069c82dd8_6 : Rule := ⟨"", "省人民政府及沿海设区的市、县级人民政府", .duty, "维护海域使用秩序，严格控制改变海域自然属性或者严重影响海洋生态环境的用海项目"⟩
theorem rule_67c069c82dd8_6 (e : Evidence) :
    review check_67c069c82dd8_6 e = .confirmed ↔ verified check_67c069c82dd8_6 e :=
  verified_iff check_67c069c82dd8_6 e
example : tests check_67c069c82dd8_6 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十八条（节选）　海域使用权期满六十日前，海域使用权人可以依法向原批准用海的人民政府申请续期。
依法许可事项核对
-/
def check_67c069c82dd8_28 : Rule := ⟨"海域使用权期满六十日前，", "海域使用权人", .permission, "向原批准用海的人民政府申请续期"⟩
theorem rule_67c069c82dd8_28 (e : Evidence) :
    review check_67c069c82dd8_28 e = .confirmed ↔ verified check_67c069c82dd8_28 e :=
  verified_iff check_67c069c82dd8_28 e
example : tests check_67c069c82dd8_28 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
